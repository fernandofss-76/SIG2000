unit uBiblio;

interface

uses
  Vcl.Dialogs, FireDAC.Comp.Client;

type
  TP_erro = (
              TE_IMPORTADO,
              TE_JA_IMPORTADO,
              TE_NAO_ENCONTRADO,
              TE_FALHA_AUTENTICACAO,
              TE_FALHA_API,
              TE_REJEITADO_CADASTRO,
              TE_ESTOQUE_INSUFICIENTE,
              TE_FALHA_GRAVACAO,
              TE_CODIGO_INVALIDO
              );

  TP_acao_db = (
                    TADB_Novo,
                    TADB_Alteracao,
                    TADB_Exclusao
               );

function Reconectar:boolean;
procedure SetarFoco(aObj: TObject);
procedure Mensagem(aTexto: string; aAbort: boolean = true); overload;
procedure Mensagem(aTexto: string; aObj: TObject; aAbort: boolean = true); overload;
function MsgPergunta(aTexto:string):boolean;
procedure MsgErro(aTP_erro: TP_erro; sTxtAdicional: string = ''); overload;
procedure MsgErro(aTP_erro: TP_erro; aObj: TObject; sTxtAdicional: string = ''); overload;
function TP_erroToStr(aTP_erro: TP_erro): string;
function CaminhoAplicacao : string;
function GravaTentativaImportacao(aCodPedidoPortal: integer; aInicio: tdate; aStatus: TP_erro; aMensagem: string = ''; aReprocessamentoID_ORIGEM: integer = 0 ): boolean;
function ExistePedidoPortal(aCodPedidoPortal: integer): boolean;
function ExisteClientePortal(aCodClientePortal: integer): boolean;
function ExisteCliente(aCodCliente: integer): boolean;
function CodClienteLivre(): integer;
function CodClientePortalToCodCliente(aCodClientePortal:integer): integer;
function GravaCliente(aCodClientePortal, aCodCliente, aNome: string) : boolean;
function ExisteProdutoPortal(aCodProdutoPortal: integer): boolean;
function CodProdutoPortalToCodProduto(aCodProdutoPortal:integer): integer;
function SaldoDisponivelProduto(aCodProduto: integer) : integer;
function AtualizarReserva(aTransation: TFDTransaction; aCodProduto, aQtdeReservar: integer) : integer;
function AtualizarFisico(aTransation: TFDTransaction; aCodProduto, aQtdeFisico: integer) : integer;
function GravaPedido(aCodPedidoPortal, aCodClientePortal: integer; aTotal: Double; aInicio: TDateTime; aIdOrigem: integer) : boolean;
function GravaMovimentacaoEstoque(aCodProduto: integer; aTipo: string; aQtde, aFisicoAnt: integer; aMotivo:string) : boolean;
function ExisteTrigger(aTrigger: string):boolean;


implementation

uses
  System.SysUtils, Vcl.Controls, Vcl.Forms,
  uDm;

function Reconectar:boolean;
begin
  dm.Conexao.Close;
  dm.Conexao.Open();
end;

procedure SetarFoco(aObj: TObject);
var
  oObj : TWinControl;
begin
  if not (aObj is TWinControl) then
    Exit;

  oObj := TWinControl(aObj);

  if oObj.CanFocus then
    oObj.SetFocus;
end;

procedure Mensagem(aTexto: string; aAbort: boolean = true); overload;
begin
  //showmessage(aTexto);
  messagedlg(aTexto, mtInformation, [mbOK], 0);

  if aAbort then
    abort;
end;

procedure Mensagem(aTexto: string; aObj: TObject; aAbort: boolean = true); overload;
begin
  SetarFoco(aObj);

  Mensagem(aTexto, aAbort);
end;

function MsgPergunta(aTexto:string):boolean;
begin
  Result := false;

  if messagedlg(aTexto, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    Result := true;

end;

procedure MsgErro(aTP_erro: TP_erro; sTxtAdicional: string = ''); overload;
begin
  case aTP_erro of
    TE_IMPORTADO: Mensagem('Venda e reservas confirmadas. Identifique a venda.');
    TE_JA_IMPORTADO: Mensagem('O número externo já está gravado.' + #13 + 'Código Pedigo do Portal = ' + sTxtAdicional);
    TE_NAO_ENCONTRADO: Mensagem('A consulta retornou 404. Informe o número consultado.');
    TE_FALHA_AUTENTICACAO: Mensagem('O login ou a recuperação da sessão falhou. Informe a etapa.');
    TE_FALHA_API: Mensagem('Timeout, indisponibilidade ou resposta inválida. Informe a causa disponível.');
    TE_REJEITADO_CADASTRO: Mensagem('Cliente ou produto sem correspondência.' + #13 + sTxtAdicional);
    TE_ESTOQUE_INSUFICIENTE: Mensagem('Estoque Insuficiente.' + #13 + sTxtAdicional);
    TE_FALHA_GRAVACAO: Mensagem('Houve erro no banco. Identifique a operação que falhou.');
    TE_CODIGO_INVALIDO: Mensagem('Código inválido!');
  end;
end;

procedure MsgErro(aTP_erro: TP_erro; aObj: TObject; sTxtAdicional: string = ''); overload;
begin
  SetarFoco(aObj);

  MsgErro(aTP_erro, sTxtAdicional);
end;

function TP_erroToStr(aTP_erro: TP_erro): string;
begin
  case aTP_erro of
    TE_IMPORTADO            : 	Result := 'IMPORTADO';
    TE_JA_IMPORTADO         : 	Result := 'JA_IMPORTADO';
    TE_NAO_ENCONTRADO       : 	Result := 'NAO_ENCONTRADO';
    TE_FALHA_AUTENTICACAO   : 	Result := 'FALHA_AUTENTICACAO';
    TE_FALHA_API            : 	Result := 'FALHA_API';
    TE_REJEITADO_CADASTRO   : 	Result := 'REJEITADO_CADASTRO';
    TE_ESTOQUE_INSUFICIENTE : 	Result := 'ESTOQUE_INSUFICIENTE';
    TE_FALHA_GRAVACAO       : 	Result := 'FALHA_GRAVACAO';
  end;
end;

function CaminhoAplicacao : string;
begin
  Result := ExtractFilePath(Application.ExeName);
end;

function GravaTentativaImportacao(aCodPedidoPortal: integer; aInicio: tdate; aStatus: TP_erro; aMensagem: string = ''; aReprocessamentoID_ORIGEM: integer = 0 ): boolean;
var
  qry : TFDQuery;
begin
  Result := true;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	INSERT INTO	');
    qry.SQL.Add('	    IMPORTACAO_TENTATIVA	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    COD_PEDIDO_PORTAL,	');
    qry.SQL.Add('	    INICIO,	');
    qry.SQL.Add('	    FIM,	');
    qry.SQL.Add('	    STATUS,	');
    qry.SQL.Add('	    MENSAGEM,	');
    qry.SQL.Add('	    TENTATIVA_ORIGEM_ID	');
    qry.SQL.Add('	)	');
    qry.SQL.Add('	VALUES	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    :COD_PEDIDO_PORTAL,	');
    qry.SQL.Add('	    :INICIO,	');
    qry.SQL.Add('	    :FIM,	');
    qry.SQL.Add('	    :STATUS,	');
    qry.SQL.Add('	    :MENSAGEM,	');
    qry.SQL.Add('	    :TENTATIVA_ORIGEM_ID	');
    qry.SQL.Add('	)	');

    qry.ParamByName('COD_PEDIDO_PORTAL').AsInteger := aCodPedidoPortal;
    qry.ParamByName('INICIO').AsDateTime := aInicio;
    qry.ParamByName('FIM').AsDateTime := now;
    qry.ParamByName('STATUS').AsString := TP_erroToStr(aStatus);
    qry.ParamByName('MENSAGEM').AsString := aMensagem;

    if aReprocessamentoID_ORIGEM = 0 then
      qry.ParamByName('TENTATIVA_ORIGEM_ID').Clear()
    else
      qry.ParamByName('TENTATIVA_ORIGEM_ID').AsInteger := aReprocessamentoID_ORIGEM;

    try
      qry.ExecSQL;
    except
      Result := false;
    end;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function ExistePedidoPortal(aCodPedidoPortal: integer): boolean;
var
  qry : TFDQuery;
begin
  Result := false;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COUNT(P.COD_PORTAL) AS QTDE	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    PEDIDO P	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    P.COD_PORTAL = :COD_PORTAL	');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodPedidoPortal;
    qry.open;

    Result := qry.FieldByName('QTDE').AsInteger > 0;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function ExisteClientePortal(aCodClientePortal: integer): boolean;
var
  qry : TFDQuery;
begin
  Result := false;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COUNT(C.COD_PORTAL) AS QTDE	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    CLIENTE C	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    C.COD_PORTAL = :COD_PORTAL	');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodClientePortal;
    qry.open;

    Result := qry.FieldByName('QTDE').AsInteger > 0;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function ExisteCliente(aCodCliente: integer): boolean;
var
  qry : TFDQuery;
begin
  Result := false;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COUNT(C.ID) AS QTDE	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    CLIENTE C	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    C.ID = :ID	');

    qry.ParamByName('ID').AsInteger := aCodCliente;
    qry.open;

    Result := qry.FieldByName('QTDE').AsInteger > 0;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function CodClienteLivre(): integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COALESCE(MAX(C.ID),0) AS ULTIMO	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    CLIENTE C	');
    qry.open;

    Result := qry.FieldByName('ULTIMO').AsInteger + 1;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function CodClientePortalToCodCliente(aCodClientePortal:integer): integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    C.ID	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    CLIENTE C	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    C.COD_PORTAL = :COD_PORTAL	');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodClientePortal;
    qry.open;

    Result := qry.FieldByName('ID').AsInteger;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function GravaCliente(aCodClientePortal, aCodCliente, aNome: string) : boolean;
var
  qry : TFDQuery;
begin
  Result := true;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	UPDATE OR INSERT INTO	');
    qry.SQL.Add('	CLIENTE	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    ID,	');
    qry.SQL.Add('	    COD_PORTAL,	');
    qry.SQL.Add('	    NOME	');
    qry.SQL.Add('	)	');
    qry.SQL.Add('	VALUES	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    :ID,	');
    qry.SQL.Add('	    :COD_PORTAL,	');
    qry.SQL.Add('	    :NOME	');
    qry.SQL.Add('	)	');
    qry.SQL.Add(' MATCHING (ID);');

    qry.ParamByName('ID').AsInteger         := StrToInt(aCodCliente);
    qry.ParamByName('COD_PORTAL').AsInteger := StrToInt(aCodClientePortal);
    qry.ParamByName('NOME').AsString        := aNome;

    try
      qry.ExecSQL;
    except
      Result := false;
      Mensagem('Erro ao gravar cadastro Cliente!');
    end;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function ExisteProdutoPortal(aCodProdutoPortal: integer): boolean;
var
  qry : TFDQuery;
begin
  Result := false;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COUNT(P.COD_PORTAL) AS QTDE	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    PRODUTO P	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    P.COD_PORTAL = :COD_PORTAL	');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodProdutoPortal;
    qry.open;

    Result := qry.FieldByName('QTDE').AsInteger > 0;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function CodProdutoPortalToCodProduto(aCodProdutoPortal:integer): integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    P.ID	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    PRODUTO P	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    P.COD_PORTAL = :COD_PORTAL	');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodProdutoPortal;
    qry.open;

    Result := qry.FieldByName('ID').AsInteger;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function SaldoDisponivelProduto(aCodProduto: integer) : integer;
var
  qry : TFDQuery;
begin

    qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    E.PRODUTO_ID,	');
    qry.SQL.Add('	    COALESCE(E.QTD_FISICA, 0) AS QTD_FISICA,	');
    qry.SQL.Add('	    COALESCE(E.QTD_RESERVADA, 0) AS QTD_RESERVADA,	');
    qry.SQL.Add('	    (COALESCE(E.QTD_FISICA,0) - COALESCE(E.QTD_RESERVADA,0)) AS SALDODISPONIVEL	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    ESTOQUE E	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    E.PRODUTO_ID = :PRODUTO_ID	');

    qry.ParamByName('PRODUTO_ID').AsInteger := aCodProduto;
    qry.open;

    Result := qry.FieldByName('SALDODISPONIVEL').AsInteger;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function AtualizarReserva(aTransation: TFDTransaction; aCodProduto, aQtdeReservar: integer) : integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;
    qry.Transaction := aTransation;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	UPDATE	');
    qry.SQL.Add('	    ESTOQUE E	');
    qry.SQL.Add('	SET	');
    qry.SQL.Add('	    E.QTD_RESERVADA = (E.QTD_RESERVADA + :QTD_RESERVADA)	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    PRODUTO_ID = :PRODUTO_ID	');
    qry.SQL.Add('	    AND (coalesce(E.qtd_fisica,0) - coalesce(E.qtd_reservada,0)) >= :QTD_RESERVADA ');

    qry.ParamByName('PRODUTO_ID').AsInteger    := aCodProduto;
    qry.ParamByName('QTD_RESERVADA').AsInteger := aQtdeReservar;
    qry.ExecSQL;

    if qry.RowsAffected = 0 then
      raise Exception.Create('Não foi possivel atualizar reserva!');

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function AtualizarFisico(aTransation: TFDTransaction; aCodProduto, aQtdeFisico: integer) : integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;
    qry.Transaction := aTransation;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	UPDATE	');
    qry.SQL.Add('	    ESTOQUE E	');
    qry.SQL.Add('	SET	');
    qry.SQL.Add('	    E.QTD_FISICA = (E.QTD_FISICA + :QTD_FISICA)	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    PRODUTO_ID = :PRODUTO_ID	');

    qry.ParamByName('PRODUTO_ID').AsInteger    := aCodProduto;
    qry.ParamByName('QTD_FISICA').AsInteger    := aQtdeFisico;
    qry.ExecSQL;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;

function GravaPedido(aCodPedidoPortal, aCodClientePortal: integer; aTotal: Double; aInicio: TDateTime; aIdOrigem: integer) : boolean;
var
  qry,
  qry_item : TFDQuery;
  trs_temp : TFDTransaction;
  iIdPedido,
  iSequencial : integer;

  procedure GravaPedidoItem(aIdPedido, aSequencial, aCodProdutoPortal, aQtde: integer; aPreco, aTotal: Double);
  begin
    qry_item.Close;
    qry_item.ParamByName('PEDIDO_ID').AsInteger := aIdPedido;
    qry_item.ParamByName('SEQUENCIA').AsInteger := aSequencial;
    qry_item.ParamByName('PRODUTO_ID').AsInteger := CodProdutoPortalToCodProduto(aCodProdutoPortal);
    qry_item.ParamByName('QUANTIDADE').AsInteger := aQtde;
    qry_item.ParamByName('PRECO_UNITARIO').AsFloat := aPreco;
    qry_item.ParamByName('TOTAL_LIQUIDO').AsFloat := aTotal;
    qry_item.ExecSQL;

    AtualizarReserva(trs_temp, CodProdutoPortalToCodProduto(aCodProdutoPortal), aQtde);
  end;
begin
  Result := true;

  qry      := TFDQuery.Create(nil);
  qry_item := TFDQuery.Create(nil);
  trs_temp := TFDTransaction.create(nil);

  try
    trs_temp.Connection := dm.Conexao;

    trs_temp.Options.AutoStart := False;
    trs_temp.Options.AutoStop := False;

    qry.Connection       := dm.Conexao;
    qry_item.Connection  := dm.Conexao;
    qry.Transaction      := trs_temp;
    qry_item.Transaction := trs_temp;

    trs_temp.StartTransaction;

    qry_item.Close;
    qry_item.SQL.Clear;
    qry_item.SQL.Add('	INSERT INTO	');
    qry_item.SQL.Add('	PEDIDO_ITEM	');
    qry_item.SQL.Add('	(	');
    qry_item.SQL.Add('	    PEDIDO_ID,	');
    qry_item.SQL.Add('	    SEQUENCIA,	');
    qry_item.SQL.Add('	    PRODUTO_ID,	');
    qry_item.SQL.Add('	    QUANTIDADE,	');
    qry_item.SQL.Add('	    PRECO_UNITARIO,	');
    qry_item.SQL.Add('	    TOTAL_LIQUIDO	');
    qry_item.SQL.Add('	)	');
    qry_item.SQL.Add('	VALUES	');
    qry_item.SQL.Add('	(	');
    qry_item.SQL.Add('	    :PEDIDO_ID,	');
    qry_item.SQL.Add('	    :SEQUENCIA,	');
    qry_item.SQL.Add('	    :PRODUTO_ID,	');
    qry_item.SQL.Add('	    :QUANTIDADE,	');
    qry_item.SQL.Add('	    :PRECO_UNITARIO,	');
    qry_item.SQL.Add('	    :TOTAL_LIQUIDO	');
    qry_item.SQL.Add('	)	');

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	INSERT INTO	');
    qry.SQL.Add('	PEDIDO	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    COD_PORTAL,	');
    qry.SQL.Add('	    CLIENTE_ID,	');
    qry.SQL.Add('	    DATA_IMPORTACAO,	');
    qry.SQL.Add('	    TOTAL_LIQUIDO	');
    qry.SQL.Add('	)	');
    qry.SQL.Add('	VALUES	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    :COD_PORTAL,	');
    qry.SQL.Add('	    :CLIENTE_ID,	');
    qry.SQL.Add('	    :DATA_IMPORTACAO,	');
    qry.SQL.Add('	    :TOTAL_LIQUIDO	');
    qry.SQL.Add('	)	');
    qry.SQL.Add('RETURNING ID');

    qry.ParamByName('COD_PORTAL').AsInteger := aCodPedidoPortal;
    qry.ParamByName('CLIENTE_ID').AsInteger := CodClientePortalToCodCliente(aCodClientePortal);
    qry.ParamByName('DATA_IMPORTACAO').AsDateTime := Now;
    qry.ParamByName('TOTAL_LIQUIDO').AsFloat := aTotal;

    try
      qry.Open;
      iIdPedido := qry.FieldByName('ID').AsInteger;

      iSequencial := 1;
      dm.MemTablePedido.First;

      while not dm.MemTablePedido.Eof do
        begin
          GravaPedidoItem(
                          iIdPedido,
                          iSequencial,
                          dm.MemTablePedidoID_PRODUTO.AsInteger,
                          dm.MemTablePedidoQTDE.AsInteger,
                          dm.MemTablePedidoPRECO.AsFloat,
                          dm.MemTablePedidoVALORTOTAL.AsFloat
                          );

          dm.MemTablePedido.Next;
          inc(iSequencial);
        end;

      trs_temp.Commit;
    except
        if trs_temp.Active then
          trs_temp.Rollback;
      Result := false;
      GravaTentativaImportacao(aCodPedidoPortal, aInicio, TE_FALHA_GRAVACAO, '', aIdOrigem);
    end;

  finally
    qry.Close;
    FreeAndNil(qry);
    qry_item.Close;
    FreeAndNil(qry_item);
    FreeAndNil(trs_temp);

    Reconectar;
  end;
end;

function GravaMovimentacaoEstoque(aCodProduto: integer; aTipo: string; aQtde, aFisicoAnt: integer; aMotivo:string) : boolean;
var
  qry : TFDQuery;
  trs_estoque : TFDTransaction;
  iQtdeTipo : integer;
begin
  Result := true;

  qry         := TFDQuery.Create(nil);
  trs_estoque := TFDTransaction.create(nil);

  trs_estoque.Connection := dm.Conexao;

  trs_estoque.Options.AutoStart := False;
  trs_estoque.Options.AutoStop := False;

  qry.Connection       := dm.Conexao;
  qry.Transaction      := trs_estoque;

  trs_estoque.StartTransaction;

  try
    if UpperCase(aTipo) = 'ENTRADA' then
      iQtdeTipo := aQtde
    else
      iQtdeTipo := (aQtde * -1);

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	insert into	');
    qry.SQL.Add('	MOVIMENTO_ESTOQUE	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    PRODUTO_ID,	');
    qry.SQL.Add('	    DATA_HORA,	');
    qry.SQL.Add('	    TIPO,	');
    qry.SQL.Add('	    QUANTIDADE,	');
    qry.SQL.Add('	    MOTIVO,	');
    qry.SQL.Add('	    FISICO_ANTERIOR,	');
    qry.SQL.Add('	    FISICO_POSTERIOR	');
    qry.SQL.Add('	)	');
    qry.SQL.Add('	values	');
    qry.SQL.Add('	(	');
    qry.SQL.Add('	    :PRODUTO_ID,	');
    qry.SQL.Add('	    :DATA_HORA,	');
    qry.SQL.Add('	    :TIPO,	');
    qry.SQL.Add('	    :QUANTIDADE,	');
    qry.SQL.Add('	    :MOTIVO,	');
    qry.SQL.Add('	    :FISICO_ANTERIOR,	');
    qry.SQL.Add('	    :FISICO_POSTERIOR	');
    qry.SQL.Add('	)	');

    qry.ParamByName('PRODUTO_ID').AsInteger       := aCodProduto;
    qry.ParamByName('DATA_HORA').AsDateTime       := now;
    qry.ParamByName('TIPO').AsString              := aTipo;
    qry.ParamByName('QUANTIDADE').AsInteger       := aQtde;
    qry.ParamByName('MOTIVO').AsString            := aMotivo;
    qry.ParamByName('FISICO_ANTERIOR').AsInteger  := aFisicoAnt;
    qry.ParamByName('FISICO_POSTERIOR').AsInteger := aFisicoAnt + iQtdeTipo;

    try
      qry.ExecSQL;

      AtualizarFisico(trs_estoque, aCodProduto, iQtdeTipo);

      trs_estoque.Commit;

    except
       if trs_estoque.Active then
          trs_estoque.Rollback;
      Result := false;
      Mensagem('Erro ao gravar Movimentação Estoque!');
    end;

  finally
    qry.Close;
    FreeAndNil(qry);
    FreeAndNil(trs_estoque);

    Reconectar;
  end;

end;

function ExisteTrigger(aTrigger: string):boolean;
var
  qry : TFDQuery;
begin
  result := false;
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	SELECT	');
    qry.SQL.Add('	    COUNT(*) AS QTDE	');
    qry.SQL.Add('	FROM	');
    qry.SQL.Add('	    RDB$TRIGGERS	');
    qry.SQL.Add('	WHERE	');
    qry.SQL.Add('	    TRIM(RDB$TRIGGER_NAME) = :NOME_TRIGGER');
    qry.SQL.Add('	    AND COALESCE(RDB$SYSTEM_FLAG, 0) = 0	');

    qry.ParamByName('NOME_TRIGGER').AsString := aTrigger;

    qry.Open;

    Result := qry.FieldByName('QTDE').AsInteger > 0;

  finally
    qry.Close;
    FreeAndNil(qry);
  end;

end;



end.
