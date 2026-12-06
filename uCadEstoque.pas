unit uCadEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Grids, Vcl.DBGrids, uBiblio, Vcl.DBCtrls;

type
  TfrmCadEstoque = class(TForm)
    pnlCadastro: TPanel;
    btnGravar: TButton;
    pnlPesquisa: TPanel;
    btnPesquisa: TSpeedButton;
    rgPesquisa: TRadioGroup;
    edtPesquisa: TEdit;
    grid: TDBGrid;
    qry: TFDQuery;
    ds: TDataSource;
    qry_produto: TFDQuery;
    qry_produtoID: TIntegerField;
    ds_qry_produto: TDataSource;
    qry_produtoCOD_PORTAL: TIntegerField;
    qry_produtoDESCRICAO: TStringField;
    lblfisico: TLabel;
    DBTextfisico: TDBText;
    lblReservado: TLabel;
    DBTextReservado: TDBText;
    Label1: TLabel;
    DBTextDisponivel: TDBText;
    DBGrid1: TDBGrid;
    lblMovimentacao: TLabel;
    ds_qry_movimentacao: TDataSource;
    qry_movimentacao: TFDQuery;
    qry_movimentacaoID: TIntegerField;
    qry_movimentacaoPRODUTO_ID: TIntegerField;
    qry_movimentacaoDESCRICAO: TStringField;
    qry_movimentacaoDATA_HORA: TSQLTimeStampField;
    qry_movimentacaoTIPO: TStringField;
    qry_movimentacaoQUANTIDADE: TIntegerField;
    qry_movimentacaoMOTIVO: TStringField;
    qry_movimentacaoFISICO_ANTERIOR: TIntegerField;
    qry_movimentacaoFISICO_POSTERIOR: TIntegerField;
    btnNovo: TButton;
    lblTipo: TLabel;
    CBoxTipo: TComboBox;
    lblQtde: TLabel;
    edtQtde: TEdit;
    Label2: TLabel;
    edtMotivo: TEdit;
    qryPRODUTO_ID: TIntegerField;
    qryQTD_FISICA: TIntegerField;
    qryQTD_RESERVADA: TIntegerField;
    qryDISPONIVEL: TLargeintField;
    procedure btnPesquisaClick(Sender: TObject);
    procedure Pesquisa(aTpPesquisa: integer; aTexto: string);
    procedure edtPesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure rgPesquisaClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure HabilitaCadastro(aAtiva: boolean = true);
    procedure btnGravarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AtualizaPesquisa;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    Tp_acao : TP_acao_db;
  end;

var
  frmCadEstoque: TfrmCadEstoque;


implementation

{$R *.dfm}

uses uDm;

procedure TfrmCadEstoque.AtualizaPesquisa;
begin
  qry_produto.Close;
  qry.Close;
  qry_movimentacao.close;

  qry_produto.Open();
  qry.Open();
  qry_movimentacao.Open();
end;

procedure TfrmCadEstoque.btnGravarClick(Sender: TObject);
var
  sMsg: string;
begin
  if CBoxTipo.ItemIndex = -1 then
    Mensagem('Tipo é obrigatório!', CBoxTipo);

  if trim(edtQtde.Text) = EmptyStr then
    Mensagem('Quantidade é obrigatório!', edtQtde)
  else
    if StrToInt(edtQtde.Text) <= 0 then
      Mensagem('Quantidade deve ser um número maior que zero!', edtQtde);

  if CBoxTipo.Items[CBoxTipo.ItemIndex] = 'SAIDA' then
    if StrToInt(edtQtde.Text) > qryDISPONIVEL.AsInteger then
      begin
        sMsg := 'Quantidade da saída maior que o disponível!' + #13#13;
        sMsg := sMsg + 'Qtde Saída: ' + edtQtde.Text + #13;
        sMsg := sMsg + 'Saldo Disponível: ' + qryDISPONIVEL.AsString;
        HabilitaCadastro(false);
        Mensagem(sMsg, edtQtde);
      end;

  if trim(edtMotivo.Text) = EmptyStr then
    Mensagem('Motivo é obrigatório!', edtMotivo);

  if GravaMovimentacaoEstoque(
                            qryPRODUTO_ID.AsInteger,
                            CBoxTipo.Items[CBoxTipo.ItemIndex],
                            strtoint(edtQtde.Text),
                            qryQTD_FISICA.AsInteger,
                            edtMotivo.Text
                          ) then
    Mensagem('Estoque Atualizado!', false);
  AtualizaPesquisa;
  HabilitaCadastro(false);
end;

procedure TfrmCadEstoque.btnNovoClick(Sender: TObject);
begin
  if not qry_produto.Active then
    Mensagem('Obrigatório pesquisar um produto!');

  Tp_acao := TADB_Novo;
  HabilitaCadastro();
  SetarFoco(CBoxTipo);
end;

procedure TfrmCadEstoque.btnPesquisaClick(Sender: TObject);
begin
  Pesquisa(rgPesquisa.ItemIndex, edtPesquisa.Text);
end;

procedure TfrmCadEstoque.edtPesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    Pesquisa(rgPesquisa.ItemIndex, edtPesquisa.Text);
end;

procedure TfrmCadEstoque.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qry_produto.Close;
  qry.Close;
  qry_movimentacao.close;

  rgPesquisa.ItemIndex := -1;
  edtPesquisa.Clear;
end;

procedure TfrmCadEstoque.FormShow(Sender: TObject);
begin
  HabilitaCadastro(false);
end;

procedure TfrmCadEstoque.HabilitaCadastro(aAtiva: boolean);
begin
  CBoxTipo.Enabled := aAtiva;
  edtQtde.Enabled := aAtiva;
  edtMotivo.Enabled := aAtiva;
  btnGravar.Enabled := aAtiva;
  btnNovo.Enabled := not aAtiva;

  if not aAtiva then
    begin
      CBoxTipo.ItemIndex := -1;
      edtQtde.Clear;
      edtMotivo.Clear;
    end;
end;

procedure TfrmCadEstoque.Pesquisa(aTpPesquisa: integer; aTexto: string);
begin
  qry_produto.Close;
  qry_produto.SQL.Clear;
  qry_produto.SQL.Add('	SELECT	');
  qry_produto.SQL.Add('	    P.ID,	');
  qry_produto.SQL.Add('	    P.COD_PORTAL,	');
  qry_produto.SQL.Add('	    P.DESCRICAO	');
  qry_produto.SQL.Add('	FROM	');
  qry_produto.SQL.Add('	    PRODUTO P	');
  qry_produto.SQL.Add('	WHERE	');
  qry_produto.SQL.Add('	    1 = 1	');

  if trim(edtPesquisa.Text) <> EmptyStr then
    begin
      case aTpPesquisa of
        0: qry_produto.SQL.Add('    AND P.ID LIKE ' + QuotedStr(aTexto) );
        1: qry_produto.SQL.Add('    AND P.COD_PORTAL LIKE ' + QuotedStr(aTexto) );
        2: qry_produto.SQL.Add('    AND UPPER(P.DESCRICAO) LIKE ' + QuotedStr('%' + UpperCase(edtPesquisa.Text) + '%') );
      end;
    end;

  qry_produto.SQL.Add(' ORDER BY');
  qry_produto.SQL.Add('    P.ID,');
  qry_produto.SQL.Add('    P.COD_PORTAL,');
  qry_produto.SQL.Add('    P.DESCRICAO');

  qry_produto.Open();
  qry.Open();
  qry_movimentacao.Open();
end;

procedure TfrmCadEstoque.rgPesquisaClick(Sender: TObject);
begin
 SetarFoco(edtPesquisa);
end;

end.
