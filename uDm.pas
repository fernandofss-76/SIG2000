unit uDm;

interface

uses
  System.SysUtils, System.Classes, REST.Types, REST.Client,
  REST.Authenticator.Simple, Data.Bind.Components, Data.Bind.ObjectScope,
  REST.Authenticator.Basic, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait,
  FireDAC.Phys.IBBase, Winapi.Windows, FireDAC.DApt,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Comp.Script;

type
  TDM = class(TDataModule)
    MemTablePedido: TFDMemTable;
    MemTablePedidoID_PEDIDO: TStringField;
    MemTablePedidoID_PRODUTO: TIntegerField;
    MemTablePedidoQTDE: TIntegerField;
    MemTablePedidoPRECO: TFloatField;
    MemTablePedidoVALORTOTAL: TFloatField;
    DSMemTablePedido: TDataSource;
    Conexao: TFDConnection;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    MemTablePedidoID_CLIENTE: TIntegerField;
    trs: TFDTransaction;
    dsMemTableResumoPedido: TDataSource;
    MemTableResumoPedido: TFDMemTable;
    MemTableResumoPedidoID_PRODUTO: TIntegerField;
    MemTableResumoPedidoQTDE_TOTAL: TIntegerField;
    function Conectar(): boolean;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    sErroDummyjson : string;

  end;

var
  DM: TDM;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses uBiblio, uAtualizaBanco;

{$R *.dfm}

{ TDM }

function TDM.Conectar: boolean;
var
  sCaminho : string;
  sBanco : string;
begin
  Result := False;

  try
    sCaminho := CaminhoAplicacao;
    sBanco := 'BANCO.FDB';

    Conexao.Close;
    Conexao.Params.Clear;
    Conexao.Params.Add('Database=' + sCaminho + sBanco);
    Conexao.Params.Add('User_Name=sysdba');
    Conexao.Params.Add('Password=masterkey');
    Conexao.Params.Add('Server=localhost');
    Conexao.Params.Add('Port=3050');
    Conexao.Params.Add('DriverID=FB');
    Conexao.Open();

    Result := true;
  except
    Result := false;
    Mensagem('Erro ao conectar com o Banco de Dados!' + #13#13 + 'Caminho do Banco:' + #13 + sCaminho + sBanco, false);
    ExitProcess(0);
  end;
end;

procedure TDM.DataModuleCreate(Sender: TObject);
var
  oAtualizacao : TAtualizaDB;
begin
  Conectar;

  sErroDummyjson := EmptyStr;

  oAtualizacao := TAtualizaDB.Create;
  try
    oAtualizacao.Atualizar;
  finally
    FreeAndNil(oAtualizacao);
  end;
end;

end.
