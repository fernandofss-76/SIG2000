unit uSimulador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmSimulador = class(TForm)
    rdg: TRadioGroup;
    lblEditSimular: TLabeledEdit;
    btnGravar: TButton;
    procedure FormShow(Sender: TObject);
    procedure rdgClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSimulador: TfrmSimulador;

implementation

{$R *.dfm}

uses uDm, uBiblio;

procedure TfrmSimulador.btnGravarClick(Sender: TObject);
begin
  case rdg.ItemIndex of
    0: dm.sErroDummyjson := EmptyStr;
    1: dm.sErroDummyjson := '/http/401';
    2: dm.sErroDummyjson := '/http/404';
    3: dm.sErroDummyjson := '/http/503';
  end;

  Mensagem('Simulação de Erro gravada com sucesso!', False);
  close;
end;

procedure TfrmSimulador.FormShow(Sender: TObject);
begin
  lblEditSimular.Text := dm.sErroDummyjson;
end;

procedure TfrmSimulador.rdgClick(Sender: TObject);
begin
  case rdg.ItemIndex of
    0: lblEditSimular.Text := EmptyStr;
    1: lblEditSimular.Text := '/http/401';
    2: lblEditSimular.Text := '/http/404';
    3: lblEditSimular.Text := '/http/503';
  end;
end;

end.
