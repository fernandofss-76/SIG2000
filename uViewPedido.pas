unit uViewPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Grids, Vcl.DBGrids, Vcl.Buttons, Vcl.DBCtrls;

type
  TfrmViewPedido = class(TForm)
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    ds_qry_pedido: TDataSource;
    qry_pedido: TFDQuery;
    Panel1: TPanel;
    lblEdt_CodPedido: TLabeledEdit;
    btnPesquisa: TSpeedButton;
    qry_pedidoCODPEDIDO: TIntegerField;
    qry_pedidoCOD_PORTAL: TIntegerField;
    qry_pedidoVALORTOTALPEDIDO: TFMTBCDField;
    qry_pedidoCODCLIENTE: TIntegerField;
    qry_pedidoCODCLIENTEPORTAL: TIntegerField;
    qry_pedidoNOMECLIENTE: TStringField;
    qry_pedidoPRODUTO_ID: TIntegerField;
    qry_pedidoCODPRODUTOPORTAL: TIntegerField;
    qry_pedidoNOMEPRODUTO: TStringField;
    qry_pedidoQUANTIDADE: TIntegerField;
    qry_pedidoPRECO_UNITARIO: TFMTBCDField;
    qry_pedidoTOTAL_LIQUIDO: TFMTBCDField;
    DBTextcodpedido: TDBText;
    lblCodPedido: TLabel;
    Label1: TLabel;
    DBTextcodportal: TDBText;
    lblCodCliente: TLabel;
    DBTextCodCliente: TDBText;
    lblcodClientePortal: TLabel;
    DBTextCodclienteportal: TDBText;
    lblNomeCliente: TLabel;
    DBTextNomeCliente: TDBText;
    DBTextTotal: TDBText;
    lblTotal: TLabel;
    procedure lblEdt_CodPedidoKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesquisaClick(Sender: TObject);
    procedure Pesquisa(aTexto: string);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public

  end;

var
  frmViewPedido: TfrmViewPedido;

implementation

{$R *.dfm}

uses uBiblio;



procedure TfrmViewPedido.btnPesquisaClick(Sender: TObject);
begin
  Pesquisa(lblEdt_CodPedido.Text);
end;

procedure TfrmViewPedido.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qry_pedido.Close;
  lblEdt_CodPedido.Clear;
end;

procedure TfrmViewPedido.FormShow(Sender: TObject);
begin
  if lblEdt_CodPedido.Text <> EmptyStr then
    Pesquisa(lblEdt_CodPedido.Text);
  SetarFoco(lblEdt_CodPedido);
end;

procedure TfrmViewPedido.lblEdt_CodPedidoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
    Pesquisa(lblEdt_CodPedido.Text);
end;

procedure TfrmViewPedido.Pesquisa(aTexto: string);
begin
  qry_pedido.Close;
  qry_pedido.SQL.Clear;
  qry_pedido.SQL.Add('	SELECT	');
  qry_pedido.SQL.Add('	    P.ID AS CODPEDIDO,	');
  qry_pedido.SQL.Add('	    P.COD_PORTAL,	');
  qry_pedido.SQL.Add('	    P.TOTAL_LIQUIDO AS VALORTOTALPEDIDO,	');
  qry_pedido.SQL.Add('	    C.ID AS CODCLIENTE,	');
  qry_pedido.SQL.Add('	    C.COD_PORTAL AS CODCLIENTEPORTAL,	');
  qry_pedido.SQL.Add('	    C.NOME AS NOMECLIENTE,	');
  qry_pedido.SQL.Add('	    PI.PRODUTO_ID,	');
  qry_pedido.SQL.Add('	    PR.COD_PORTAL AS CODPRODUTOPORTAL,	');
  qry_pedido.SQL.Add('	    PR.DESCRICAO AS NOMEPRODUTO,	');
  qry_pedido.SQL.Add('	    PI.QUANTIDADE,	');
  qry_pedido.SQL.Add('	    PI.PRECO_UNITARIO,	');
  qry_pedido.SQL.Add('	    PI.TOTAL_LIQUIDO	');
  qry_pedido.SQL.Add('	FROM	');
  qry_pedido.SQL.Add('	    PEDIDO P	');
  qry_pedido.SQL.Add('	    INNER JOIN CLIENTE C ON P.CLIENTE_ID = C.ID	');
  qry_pedido.SQL.Add('	    INNER JOIN PEDIDO_ITEM PI ON P.ID = PI.PEDIDO_ID	');
  qry_pedido.SQL.Add('	    INNER JOIN PRODUTO PR ON PI.PRODUTO_ID = PR.ID	');
  qry_pedido.SQL.Add('	WHERE	');
  qry_pedido.SQL.Add('	    P.COD_PORTAL = :CODPEDIDOPORTAL	');
  qry_pedido.SQL.Add('	ORDER BY	');
  qry_pedido.SQL.Add('	    PI.SEQUENCIA	');

  qry_pedido.ParamByName('CODPEDIDOPORTAL').AsString := aTexto;

  qry_pedido.Open();
end;

end.
