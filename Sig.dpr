program Sig;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {frmPrincipal},
  uDm in 'uDm.pas' {DM: TDataModule},
  uClasses in 'uClasses.pas',
  uBiblio in 'uBiblio.pas',
  uCadEstoque in 'uCadEstoque.pas' {frmCadEstoque},
  uImportacao in 'uImportacao.pas' {frmImportacao},
  uViewPedido in 'uViewPedido.pas' {frmViewPedido},
  uCadCliente in 'uCadCliente.pas' {frmCadCliente},
  uAtualizaBanco in 'uAtualizaBanco.pas',
  uSimulador in 'uSimulador.pas' {frmSimulador};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TfrmCadEstoque, frmCadEstoque);
  Application.CreateForm(TfrmImportacao, frmImportacao);
  Application.CreateForm(TfrmViewPedido, frmViewPedido);
  Application.CreateForm(TfrmCadCliente, frmCadCliente);
  Application.CreateForm(TfrmSimulador, frmSimulador);
  Application.Run;
end.
