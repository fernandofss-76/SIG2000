unit uAtualizaBanco;

interface

uses
  FireDAC.Comp.Client, System.SysUtils;

type
  TAtualizaDB = class
  private
    procedure CriaTRG_IMPORTACAO_TENTATIVA_BI;
    procedure CriaTRG_MOVIMENTO_ESTOQUE_BI;
    procedure CriaTRG_PEDIDO_BI;
  public
    constructor Create();
    destructor Destroy; override;

    function Atualizar () : boolean;
  end;

implementation



{ TAtualizaDB }

uses uDm, uBiblio;

function TAtualizaDB.Atualizar: boolean;
begin
  if not ExisteTrigger('IMPORTACAO_TENTATIVA_BI') then
    CriaTRG_IMPORTACAO_TENTATIVA_BI;
  if not ExisteTrigger('MOVIMENTO_ESTOQUE_BI') then
    CriaTRG_MOVIMENTO_ESTOQUE_BI;
  if not ExisteTrigger('PEDIDO_BI') then
    CriaTRG_PEDIDO_BI;
end;

constructor TAtualizaDB.Create;
begin

end;

procedure TAtualizaDB.CriaTRG_MOVIMENTO_ESTOQUE_BI;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	CREATE OR ALTER TRIGGER MOVIMENTO_ESTOQUE_BI FOR MOVIMENTO_ESTOQUE	');
    qry.SQL.Add('	ACTIVE BEFORE INSERT POSITION 0	');
    qry.SQL.Add('	AS	');
    qry.SQL.Add('	BEGIN	');
    qry.SQL.Add('	  IF (NEW.ID IS NULL) THEN	');
    qry.SQL.Add('	    NEW.ID = GEN_ID(GEN_MOVIMENTO,1);	');
    qry.SQL.Add('	END	');


    qry.ExecSQL();
  finally
    FreeAndNil(qry);
  end;

end;

procedure TAtualizaDB.CriaTRG_PEDIDO_BI;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	CREATE OR ALTER TRIGGER PEDIDO_BI FOR PEDIDO	');
    qry.SQL.Add('	ACTIVE BEFORE INSERT POSITION 0	');
    qry.SQL.Add('	AS	');
    qry.SQL.Add('	BEGIN	');
    qry.SQL.Add('	  IF (NEW.ID IS NULL) THEN	');
    qry.SQL.Add('	    NEW.ID = GEN_ID(GEN_PEDIDO,1);	');
    qry.SQL.Add('	END	');

    qry.ExecSQL();
  finally
    FreeAndNil(qry);
  end;

end;

procedure TAtualizaDB.CriaTRG_IMPORTACAO_TENTATIVA_BI;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);

  try
    qry.Connection := dm.Conexao;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('	CREATE OR ALTER TRIGGER IMPORTACAO_TENTATIVA_BI FOR IMPORTACAO_TENTATIVA	');
    qry.SQL.Add('	ACTIVE BEFORE INSERT POSITION 0	');
    qry.SQL.Add('	AS	');
    qry.SQL.Add('	BEGIN	');
    qry.SQL.Add('	  IF (NEW.ID IS NULL) THEN	');
    qry.SQL.Add('	    NEW.ID = GEN_ID(GEN_TENTATIVA,1);	');
    qry.SQL.Add('	END	');

    qry.ExecSQL();
  finally
    FreeAndNil(qry);
  end;

end;

destructor TAtualizaDB.Destroy;
begin

  inherited;
end;

end.
