unit uCadCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Grids, Vcl.DBGrids, uBiblio;

type
  TfrmCadCliente = class(TForm)
    pnlCadastro: TPanel;
    btnGravar: TButton;
    lblEdt_CodClientePortal: TLabeledEdit;
    lblEdt_CodCliente: TLabeledEdit;
    lblEdt_Nome: TLabeledEdit;
    SpeedButton1: TSpeedButton;
    pnlPesquisa: TPanel;
    btnPesquisa: TSpeedButton;
    rgPesquisa: TRadioGroup;
    edtPesquisa: TEdit;
    grid: TDBGrid;
    qry: TFDQuery;
    ds: TDataSource;
    qryID: TIntegerField;
    qryCOD_PORTAL: TIntegerField;
    qryNOME: TStringField;
    btnNovo: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnPesquisaClick(Sender: TObject);
    procedure Pesquisa(aTpPesquisa: integer; aTexto: string);
    procedure edtPesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure gridDblClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sCodClientePortal : string;
    Tp_acao : TP_acao_db;
  end;

var
  frmCadCliente: TfrmCadCliente;


implementation

{$R *.dfm}

uses uDm;

procedure TfrmCadCliente.btnGravarClick(Sender: TObject);
var
  sMsg : string;
begin
  if Tp_acao <> TADB_Alteracao then
    begin
      if trim(lblEdt_CodCliente.Text) = EmptyStr then
        Mensagem('Código do Cliente inválido!', lblEdt_CodCliente)
      else
        if ExisteCliente(StrToIntDef(lblEdt_CodCliente.Text,0)) then
          Mensagem('Código do Cliente já utilizado!', lblEdt_CodCliente);

      if trim(lblEdt_CodClientePortal.Text) = EmptyStr then
        Mensagem('Código do Cliente Portal inválido!', lblEdt_CodClientePortal)
      else
        if ExisteClientePortal(StrToIntDef(lblEdt_CodClientePortal.Text,0)) then
          Mensagem('Código do Cliente Portal já utilizado!', lblEdt_CodClientePortal);
    end;

  if trim(lblEdt_Nome.Text) = EmptyStr then
    Mensagem('Nome é obrigatório!', lblEdt_CodCliente);

  if GravaCliente(lblEdt_CodClientePortal.Text, lblEdt_CodCliente.Text, lblEdt_Nome.Text) then
    begin
      lblEdt_CodCliente.Enabled := true;
      lblEdt_CodClientePortal.Enabled := true;

      btnGravar.Enabled := false;

      if Tp_acao =  TADB_Alteracao then
        sMsg := 'alterado'
      else
        sMsg := 'realizado';

      Mensagem('Cadastro Cliente ' + sMsg + ' com sucesso!', false);
      if sCodClientePortal <> EmptyStr then
        close
      else
        begin
          qry.close;
          qry.Open();

          lblEdt_CodCliente.Clear;
          lblEdt_CodClientePortal.Clear;
          lblEdt_Nome.Clear;

          lblEdt_CodCliente.Enabled := false;
          lblEdt_CodClientePortal.Enabled := false;
          lblEdt_Nome.Enabled := false;

          btnNovo.Enabled := true;
        end;
    end;
end;

procedure TfrmCadCliente.btnNovoClick(Sender: TObject);
begin
  Tp_acao := TADB_Novo;
  btnGravar.Enabled := true;
  frmCadCliente.lblEdt_CodCliente.Enabled := true;
  frmCadCliente.lblEdt_CodClientePortal.Enabled := true;
  frmCadCliente.lblEdt_Nome.Enabled := true;
  SetarFoco(lblEdt_CodClientePortal);
end;

procedure TfrmCadCliente.btnPesquisaClick(Sender: TObject);
begin
  Pesquisa(rgPesquisa.ItemIndex, edtPesquisa.Text);
end;

procedure TfrmCadCliente.gridDblClick(Sender: TObject);
begin
  Tp_acao := TADB_Alteracao;
  lblEdt_CodCliente.Text       := qryID.AsString;
  lblEdt_CodClientePortal.Text := qryCOD_PORTAL.AsString;
  lblEdt_Nome.Text             := qryNOME.AsString;

  lblEdt_CodCliente.Enabled := false;
  lblEdt_CodClientePortal.Enabled := false;
  lblEdt_Nome.Enabled := true;
  btnGravar.Enabled := true;
  btnNovo.Enabled := false;

  SetarFoco(lblEdt_Nome);
end;

procedure TfrmCadCliente.edtPesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    Pesquisa(rgPesquisa.ItemIndex, edtPesquisa.Text);
end;

procedure TfrmCadCliente.FormShow(Sender: TObject);
begin
  lblEdt_CodClientePortal.Text := sCodClientePortal;
end;

procedure TfrmCadCliente.Pesquisa(aTpPesquisa: integer; aTexto: string);
begin
  qry.Close;
  qry.SQL.Clear;
  qry.SQL.Add(' SELECT');
  qry.SQL.Add('    C.ID,');
  qry.SQL.Add('    C.COD_PORTAL,');
  qry.SQL.Add('    C.NOME');
  qry.SQL.Add(' FROM');
  qry.SQL.Add('    CLIENTE C');
  qry.SQL.Add(' WHERE');
  qry.SQL.Add('    1 = 1');

  if trim(edtPesquisa.Text) <> EmptyStr then
    begin
      case aTpPesquisa of
        0: qry.SQL.Add('    AND C.ID LIKE ' + QuotedStr(aTexto) );
        1: qry.SQL.Add('    AND C.COD_PORTAL LIKE ' + QuotedStr(aTexto) );
        2: qry.SQL.Add('    AND UPPER(C.NOME) LIKE ' + QuotedStr('%' + UpperCase(edtPesquisa.Text) + '%') );
      end;
    end;

  qry.SQL.Add(' ORDER BY');
  qry.SQL.Add('    C.ID,');
  qry.SQL.Add('    C.COD_PORTAL,');
  qry.SQL.Add('    C.NOME');

  qry.Open();
end;

procedure TfrmCadCliente.SpeedButton1Click(Sender: TObject);
begin
  lblEdt_CodCliente.Text := IntToStr(CodClienteLivre);
end;

end.
