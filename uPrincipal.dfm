object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Teste Sig - Fernando da Silva Santos'
  ClientHeight = 589
  ClientWidth = 793
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 416
    Top = 312
    object Cadastro1: TMenuItem
      Caption = 'Cadastro'
      object Cliente1: TMenuItem
        Caption = 'Cliente'
        OnClick = Cliente1Click
      end
    end
    object Pedido2: TMenuItem
      Caption = 'Pedido'
      object Pedido1: TMenuItem
        Caption = 'Importa'#231#227'o'
        OnClick = Pedido1Click
      end
      object VisualizarPedido1: TMenuItem
        Caption = 'Pesquisar'
        OnClick = VisualizarPedido1Click
      end
    end
    object Estoque1: TMenuItem
      Caption = 'Estoque'
      object Pesquisar1: TMenuItem
        Caption = 'Pesquisar'
        OnClick = Pesquisar1Click
      end
    end
    object Utilitarios1: TMenuItem
      Caption = 'Utilit'#225'rios'
      object Simularerroshttpdummyjson1: TMenuItem
        Caption = 'Simular erros http - dummyjson'
        OnClick = Simularerroshttpdummyjson1Click
      end
    end
  end
end
