unit uPrincipal;

interface

uses
  Vcl.Forms, Vcl.Menus, System.Classes;

type
  TfrmPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    Cliente1: TMenuItem;
    Pedido1: TMenuItem;
    Pedido2: TMenuItem;
    VisualizarPedido1: TMenuItem;
    Estoque1: TMenuItem;
    Pesquisar1: TMenuItem;
    Utilitarios1: TMenuItem;
    Simularerroshttpdummyjson1: TMenuItem;
    procedure Pedido1Click(Sender: TObject);
    procedure Cliente1Click(Sender: TObject);
    procedure VisualizarPedido1Click(Sender: TObject);
    procedure Pesquisar1Click(Sender: TObject);
    procedure Simularerroshttpdummyjson1Click(Sender: TObject);
  private
    { Private declarations }
  public

  end;

var
  frmPrincipal: TfrmPrincipal;

implementation


{$R *.dfm}

uses uImportacao, uCadCliente, System.SysUtils, uViewPedido, uCadEstoque,
  uSimulador;



{ TForm1 }

procedure TfrmPrincipal.Cliente1Click(Sender: TObject);
begin
  frmCadCliente.sCodClientePortal := EmptyStr;
  frmCadCliente.pnlPesquisa.Enabled := true;
  frmCadCliente.lblEdt_CodCliente.Enabled := false;
  frmCadCliente.lblEdt_CodClientePortal.Enabled := false;
  frmCadCliente.lblEdt_Nome.Enabled := false;
  frmCadCliente.btnNovo.Visible := true;
  frmCadCliente.ShowModal;
end;

procedure TfrmPrincipal.Pedido1Click(Sender: TObject);
begin
  frmImportacao.showmodal;
end;

procedure TfrmPrincipal.Pesquisar1Click(Sender: TObject);
begin
  frmCadEstoque.ShowModal;
end;

procedure TfrmPrincipal.Simularerroshttpdummyjson1Click(Sender: TObject);
begin
  frmSimulador.ShowModal;
end;

procedure TfrmPrincipal.VisualizarPedido1Click(Sender: TObject);
begin
  frmViewPedido.ShowModal;
end;

end.
