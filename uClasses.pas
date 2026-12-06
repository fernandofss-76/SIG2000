unit uClasses;

interface

uses
  dialogs, System.SysUtils, System.Classes, System.JSON, System.Net.HttpClient,
  System.Net.URLClient, System.IOUtils;

type
  TDummyJson = class
    private
      fURLBase      : string;
      fHttp         : THTTPClient;
      fSenha        : string;
      fUsuario      : string;
      fAccessToken  : string;
      fRefreshToken : string;
      fInicio       : TDateTime;
      fIdOrigemRep  : integer;
    public
      constructor Create();
      destructor Destroy; override;

      function Autenticar(var aStatus: integer): TJSONObject;
      function AtualizaToken: TJSONObject;
      function ConsultarVenda(aId: string; var aStatus: integer; var aTexto: string): TJSONObject;
      function CarregaProdutosVenda(aJson : string): boolean;

    property pURLBase      : string    read fURLBase      write fURLBase;
    property pUsuario      : string    read fUsuario      write fUsuario;
    property pSenha        : string    read fSenha        write fSenha;
    property pAccessToken  : string    read fAccessToken  write fAccessToken;
    property pRefreshToken : string    read fRefreshToken write fRefreshToken;
    property pInicio       : Tdatetime read fInicio       write fInicio;
    property pIdOrigemRep  : integer   read fIdOrigemRep  write fIdOrigemRep;

  end;

implementation

{ TDummyJson }

uses uDm, uBiblio, uCadCliente, uViewPedido;

function TDummyJson.AtualizaToken: TJSONObject;
var
  nHeaders: TNetHeaders;
  JsonTemp: TJSONObject;
  JsonValue: TJSONValue;
  sBody: TStringStream;
  hResponse: IHTTPResponse;
  sTexto: string;
begin
  JsonTemp := TJSONObject.Create;
  try
    JsonTemp.AddPair('refreshToken', pRefreshToken);
    JsonTemp.AddPair('expiresInMins', TJSONNumber.Create('30'));

    sBody := TStringStream.Create(JsonTemp.ToJSON, TEncoding.UTF8);
    try
      hResponse := FHttp.Post(pURLBase + '/auth/refresh', sBody, nil, nHeaders);
    finally
      sBody.Free;
    end;

    sTexto := hResponse.ContentAsString(TEncoding.UTF8);

    if (hResponse.StatusCode = 200)then
    begin
      JsonValue := TJSONObject.ParseJSONValue(sTexto);
      try
        if (JsonTemp is TJSONObject) then
          begin
            pAccessToken  := JsonValue.GetValue<string>('accessToken', '');
            pRefreshToken := JsonValue.GetValue<string>('refreshToken', '');
          end
        else
          pAccessToken := EmptyStr;
      finally
        JsonValue.Free;
      end;
    end;

  finally
    JsonTemp.Free;
  end;

end;

function TDummyJson.Autenticar(var aStatus: integer): TJSONObject;
var
  nHeaders: TNetHeaders;
  JsonTemp: TJSONObject;
  JsonValue: TJSONValue;
  sBody: TStringStream;
  hResponse: IHTTPResponse;
  sTexto: string;
begin
  JsonTemp := TJSONObject.Create;
  try
    JsonTemp.AddPair('username', pUsuario);
    JsonTemp.AddPair('password', pSenha);
    JsonTemp.AddPair('expiresInMins', TJSONNumber.Create('30'));

    sBody := TStringStream.Create(JsonTemp.ToJSON, TEncoding.UTF8);
    try
      hResponse := FHttp.Post(pURLBase + '/auth/login', sBody, nil, nHeaders);
    finally
      sBody.Free;
    end;

    sTexto := hResponse.ContentAsString(TEncoding.UTF8);

    if (hResponse.StatusCode = 200)then
    begin
      JsonValue := TJSONObject.ParseJSONValue(sTexto);
      try
        if (JsonTemp is TJSONObject) then
          begin
            pAccessToken  := JsonValue.GetValue<string>('accessToken', '');
            pRefreshToken := JsonValue.GetValue<string>('refreshToken', '');
          end
        else
          pAccessToken := EmptyStr;
      finally
        JsonValue.Free;
      end;
    end;

  finally
    aStatus := hResponse.StatusCode;
    JsonTemp.Free;
  end;
end;

function TDummyJson.CarregaProdutosVenda(aJson: string): boolean;
var
  JsonRaiz: TJSONValue;
  Obj, Produto: TJSONObject;
  Produtos: TJSONArray;
  Item: TJSONValue;

  iCodCliente,
  iCodPedido,
  iCodProduto,
  iQtdeProduto,
  iQtdeDisponivel : integer;
  sPrecoProduto,
  sValorTotalProduto,
  sValorTotalPedido : string;
  bErroProduto : boolean;
  sMsg,
  sMsgCodProdutos,
  sErroSaldo : string;

begin
  bErroProduto    := false;
  sMsgCodProdutos := EmptyStr;

  dm.MemTablePedido.Close;
  dm.MemTablePedido.Open;
  dm.MemTablePedido.EmptyDataSet;

  dm.MemTableResumoPedido.Close;
  dm.MemTableResumoPedido.Open;
  dm.MemTableResumoPedido.EmptyDataSet;

  JsonRaiz := TJSONObject.ParseJSONValue(aJson);
  Obj := JsonRaiz as TJSONObject;

  iCodPedido  := Obj.GetValue<Integer>('id');
  iCodCliente := Obj.GetValue<Integer>('userId');

  sValorTotalPedido := Obj.GetValue<string>('discountedTotal');
  sValorTotalPedido := StringReplace(sValorTotalPedido, '.', ',', [rfReplaceAll]);

  if not ExisteClientePortal(iCodCliente) then
    begin
      GravaTentativaImportacao(iCodPedido, pInicio, TE_REJEITADO_CADASTRO, 'Código do Cliente Portal: ' + icodcliente.ToString);
      sMsg := 'Cliente sem correspondência.';
      sMsg := sMsg + #13;
      sMsg := sMsg + 'Código Pedigo do Portal: ' + icodPedido.ToString;
      sMsg := sMsg + #13 + 'Código do Cliente Portal: ' + icodcliente.ToString;
      sMsg := sMsg + #13#13 + 'Deseja cadastar o Cliente agora?';
      if MsgPergunta(sMsg) then
        begin
          frmCadCliente.sCodClientePortal := icodcliente.ToString;
          frmCadCliente.lblEdt_CodClientePortal.ReadOnly := true;
          frmCadCliente.pnlPesquisa.Enabled := false;
          frmCadCliente.btnGravar.Enabled := true;
          frmCadCliente.btnNovo.Visible := false;
          frmCadCliente.lblEdt_Nome.Enabled := true;
          frmCadCliente.ShowModal;
          abort
        end
      else
        abort;
    end;

  Produtos := Obj.GetValue<TJSONArray>('products');

  try
    for Item in Produtos do
      begin
        Produto := Item as TJSONObject;

        iCodProduto        := Item.GetValue<integer>('id');

        if not ExisteProdutoPortal(iCodProduto) then
          begin
            bErroProduto := true;
            sMsgCodProdutos := sMsgCodProdutos + icodproduto.ToString + ' ';
          end;

        iQtdeProduto       := Item.GetValue<integer>('quantity');
        sPrecoProduto      := Item.GetValue<string>('price');
        sPrecoProduto      := StringReplace(sPrecoProduto, '.', ',', [rfReplaceAll]);
        sValorTotalProduto := Item.GetValue<string>('discountedTotal');
        sValorTotalProduto := StringReplace(sValorTotalProduto, '.', ',', [rfReplaceAll]);

        dm.MemTablePedido.Insert;
        dm.MemTablePedidoID_CLIENTE.AsInteger := iCodCliente;
        dm.MemTablePedidoID_PEDIDO.AsInteger  := iCodPedido;
        dm.MemTablePedidoID_PRODUTO.AsInteger := iCodProduto;
        dm.MemTablePedidoQTDE.AsInteger       := iQtdeProduto;
        dm.MemTablePedidoPRECO.AsString       := sPrecoProduto;
        dm.MemTablePedidoVALORTOTAL.AsString  := sValorTotalProduto;
        dm.MemTablePedido.Post;

        if dm.MemTableResumoPedido.Locate('ID_PRODUTO', iCodProduto, []) then
          begin
            dm.MemTableResumoPedido.Edit;
            dm.MemTableResumoPedidoQTDE_TOTAL.AsInteger := dm.MemTableResumoPedidoQTDE_TOTAL.AsInteger + iQtdeProduto;
            dm.MemTableResumoPedido.Post;
          end
        else
          begin
            dm.MemTableResumoPedido.Insert;
            dm.MemTableResumoPedidoID_PRODUTO.AsInteger := iCodProduto;
            dm.MemTableResumoPedidoQTDE_TOTAL.AsInteger := iQtdeProduto;
            dm.MemTableResumoPedido.Post;
          end;
      end;

    if bErroProduto then
      begin
        GravaTentativaImportacao(iCodPedido, pInicio, TE_REJEITADO_CADASTRO, 'Código(s) do(s) Produto(s) Portal: ' + sMsgCodProdutos);
        MsgErro(TE_REJEITADO_CADASTRO, 'Código Pedigo do Portal: ' + icodPedido.ToString + #13 + 'Código(s) do(s) Produto(s) Portal: ' + sMsgCodProdutos);
      end;

    dm.MemTableResumoPedido.First;
    sErroSaldo := EmptyStr;

    while not dm.MemTableResumoPedido.Eof do
      begin
        iQtdeDisponivel := SaldoDisponivelProduto(CodProdutoPortalToCodProduto(dm.MemTableResumoPedidoID_PRODUTO.AsInteger));
        if iQtdeDisponivel < dm.MemTableResumoPedidoQTDE_TOTAL.AsInteger then
          begin
            sErroSaldo := sErroSaldo + 'COD PRODUTO PORTAL: ' + dm.MemTableResumoPedidoID_PRODUTO.AsString;
            sErroSaldo := sErroSaldo + ' QTDE PEDIDO: ' + dm.MemTableResumoPedidoQTDE_TOTAL.AsString;
            sErroSaldo := sErroSaldo + ' DISPONIVEL: ' + IntToStr(iQtdeDisponivel) + #13;
          end;

        dm.MemTableResumoPedido.Next;
      end;

    if sErroSaldo <> EmptyStr then
      begin
        GravaTentativaImportacao(iCodPedido, pInicio, TE_ESTOQUE_INSUFICIENTE, sErroSaldo);
        MsgErro(TE_ESTOQUE_INSUFICIENTE, sErroSaldo);
      end;

    if GravaPedido(iCodPedido, iCodCliente, StrToFloat(sValorTotalPedido), pInicio, pIdOrigemRep) then
      begin
        GravaTentativaImportacao(iCodPedido, pInicio, TE_IMPORTADO, '', pIdOrigemRep);
        frmViewPedido.lblEdt_CodPedido.Text := IntToStr(iCodPedido);
        frmViewPedido.ShowModal;
      end
    else
      GravaTentativaImportacao(iCodPedido, pInicio, TE_FALHA_GRAVACAO, '', pIdOrigemRep);

  finally
    JsonRaiz.Free;
  end;
end;

function TDummyJson.ConsultarVenda(aId: string; var aStatus: integer; var aTexto: string): TJSONObject;
var
  hResponse: IHTTPResponse;
  nHeaders: TNetHeaders;
  sTexto : string;
  ListaJson : TStringList;
  JsonValue: TJSONValue;
  sCaminho : string;
begin
  ListaJson := TStringList.Create;

  sCaminho := CaminhoAplicacao + 'Json_log';
  TDirectory.CreateDirectory(sCaminho);

  nHeaders := [TNameValuePair.Create('Authorization', 'Bearer ' + pAccessToken)];

  if dm.sErroDummyjson = EmptyStr then
    hResponse := FHttp.Get(pURLBase + '/auth/carts/' + aId + '', nil, nHeaders)
  else
    hResponse := FHttp.Get(pURLBase + dm.sErroDummyjson, nil, nHeaders);

  sTexto := hResponse.ContentAsString(TEncoding.UTF8);

  ListaJson.Clear;
  ListaJson.Text := sTexto;
  ListaJson.SaveToFile(sCaminho + '\Vendas_' + FormatDateTime('yyyymmdd_hhnnsszzz', now) + '.json' );

  try
    if (hResponse.StatusCode = 200) then
      begin
        JsonValue := TJSONObject.ParseJSONValue(sTexto);
        Result := TJSONObject(JsonValue);
        JsonValue.Free;
      end;
  finally
    aStatus := hResponse.StatusCode;
    aTexto := sTexto;
    ListaJson.Free;
  end;


end;

constructor TDummyJson.Create;
begin
  pURLBase          := 'https://dummyjson.com';
  pUsuario          := 'emilys';
  pSenha            := 'emilyspass';
  FHttp             := THTTPClient.Create;
  FHttp.ContentType := 'application/json';
  FHttp.Accept      := 'application/json';
  pInicio           := now;
end;

destructor TDummyJson.Destroy;
begin
  FHttp.Free;
  inherited;
end;

end.
