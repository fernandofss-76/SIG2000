unit uImportacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Grids, Vcl.DBGrids;

type
  TfrmImportacao = class(TForm)
    Panel2: TPanel;
    btnReprocessar: TButton;
    DBGrid1: TDBGrid;
    ds_qry_importacoes: TDataSource;
    qry_importacoes: TFDQuery;
    qry_importacoesID: TIntegerField;
    qry_importacoesCOD_PEDIDO_PORTAL: TIntegerField;
    qry_importacoesINICIO: TSQLTimeStampField;
    qry_importacoesFIM: TSQLTimeStampField;
    qry_importacoesMENSAGEM: TStringField;
    qry_importacoesSTATUS: TStringField;
    qry_importacoesTENTATIVA_ORIGEM_ID: TIntegerField;
    Panel1: TPanel;
    btnConsultar: TButton;
    lblEdt_CodPedido: TLabeledEdit;
    procedure btnConsultarClick(Sender: TObject);
    procedure btnReprocessarClick(Sender: TObject);
    procedure ProcessarPedido(aCodPedidoPortal: integer; aStatusReprocessamento: string = ''; aIdOrigem: integer = 0);
    procedure AtualizaImportacoes;
    procedure FormShow(Sender: TObject);
    procedure lblEdt_CodPedidoKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmImportacao: TfrmImportacao;

implementation

{$R *.dfm}

uses uBiblio, uClasses, System.JSON, uDm;

procedure TfrmImportacao.AtualizaImportacoes;
begin
    qry_importacoes.Close;
    qry_importacoes.Open();
end;

procedure TfrmImportacao.btnConsultarClick(Sender: TObject);
begin
  if trim(lblEdt_CodPedido.Text) = EmptyStr then
    MsgErro(TE_CODIGO_INVALIDO, lblEdt_CodPedido);

  ProcessarPedido(StrToInt(lblEdt_CodPedido.Text));
end;

procedure TfrmImportacao.btnReprocessarClick(Sender: TObject);
begin
  lblEdt_CodPedido.Clear;
  ProcessarPedido(qry_importacoesCOD_PEDIDO_PORTAL.AsInteger, qry_importacoesSTATUS.AsString, qry_importacoesID.AsInteger);
end;

procedure TfrmImportacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qry_importacoes.Close;
  lblEdt_CodPedido.Clear;
end;

procedure TfrmImportacao.FormShow(Sender: TObject);
begin
 AtualizaImportacoes;
end;

procedure TfrmImportacao.lblEdt_CodPedidoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    btnConsultar.Click;
end;

procedure TfrmImportacao.ProcessarPedido(aCodPedidoPortal: integer;  aStatusReprocessamento: string; aIdOrigem: integer);
var
  oAPI : TDummyJson;
  iStatusAutenticacao : integer;
  Json: TJSONObject;
  sTexto : string;
begin
  oAPI := TDummyJson.Create;

  oAPI.pIdOrigemRep := aIdOrigem;

  try
    if ExistePedidoPortal(aCodPedidoPortal) then
      begin
        GravaTentativaImportacao(aCodPedidoPortal, oAPI.pInicio, TE_JA_IMPORTADO);
        if aIdOrigem = 0 then
          MsgErro(TE_JA_IMPORTADO, lblEdt_CodPedido, aCodPedidoPortal.ToString)
        else
          MsgErro(TE_JA_IMPORTADO, aCodPedidoPortal.ToString);
      end;

    oAPI.Autenticar(iStatusAutenticacao);
    Json := oAPI.ConsultarVenda(aCodPedidoPortal.ToString, iStatusAutenticacao, sTexto);

    if iStatusAutenticacao = 401 then
      begin
        oAPI.AtualizaToken;
        oAPI.Autenticar(iStatusAutenticacao);
        Json := oAPI.ConsultarVenda(aCodPedidoPortal.ToString, iStatusAutenticacao, sTexto);
      end;

    if iStatusAutenticacao = 200 then
      oAPI.CarregaProdutosVenda(sTexto)
    else
      if iStatusAutenticacao = 401 then
        GravaTentativaImportacao(aCodPedidoPortal, oAPI.pInicio, TE_FALHA_AUTENTICACAO,'', aIdOrigem)
      else
        if iStatusAutenticacao = 404 then
          GravaTentativaImportacao(aCodPedidoPortal, oAPI.pInicio, TE_NAO_ENCONTRADO,'', aIdOrigem)
        else
          if iStatusAutenticacao = 503 then
            GravaTentativaImportacao(aCodPedidoPortal, oAPI.pInicio, TE_FALHA_API,'', aIdOrigem);

  finally
    oAPI.Destroy;
    AtualizaImportacoes;
  end;

end;

end.
