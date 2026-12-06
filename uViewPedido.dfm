object frmViewPedido: TfrmViewPedido
  Left = 0
  Top = 0
  Caption = 'Pedido'
  ClientHeight = 584
  ClientWidth = 788
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 8
    Top = 79
    Width = 777
    Height = 504
    TabOrder = 0
    object DBTextcodpedido: TDBText
      Left = 104
      Top = 16
      Width = 65
      Height = 17
      DataField = 'CODPEDIDO'
      DataSource = ds_qry_pedido
    end
    object lblCodPedido: TLabel
      Left = 16
      Top = 16
      Width = 82
      Height = 13
      Caption = 'C'#243'digo Pedido:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 179
      Top = 16
      Width = 119
      Height = 13
      Caption = 'C'#243'digo Pedido Portal:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextcodportal: TDBText
      Left = 305
      Top = 16
      Width = 65
      Height = 17
      DataField = 'COD_PORTAL'
      DataSource = ds_qry_pedido
    end
    object lblCodCliente: TLabel
      Left = 16
      Top = 35
      Width = 83
      Height = 13
      Caption = 'C'#243'digo Cliente:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextCodCliente: TDBText
      Left = 104
      Top = 35
      Width = 65
      Height = 17
      DataField = 'CODCLIENTE'
      DataSource = ds_qry_pedido
    end
    object lblcodClientePortal: TLabel
      Left = 179
      Top = 35
      Width = 120
      Height = 13
      Caption = 'C'#243'digo Cliente Portal:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextCodclienteportal: TDBText
      Left = 305
      Top = 35
      Width = 65
      Height = 17
      DataField = 'CODCLIENTEPORTAL'
      DataSource = ds_qry_pedido
    end
    object lblNomeCliente: TLabel
      Left = 379
      Top = 35
      Width = 35
      Height = 13
      Caption = 'Nome:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextNomeCliente: TDBText
      Left = 420
      Top = 35
      Width = 358
      Height = 17
      DataField = 'NOMECLIENTE'
      DataSource = ds_qry_pedido
    end
    object DBTextTotal: TDBText
      Left = 127
      Top = 65
      Width = 65
      Height = 17
      DataField = 'VALORTOTALPEDIDO'
      DataSource = ds_qry_pedido
    end
    object lblTotal: TLabel
      Left = 16
      Top = 65
      Width = 105
      Height = 13
      Caption = 'Valor Total Pedido:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBGrid1: TDBGrid
      Left = 5
      Top = 84
      Width = 767
      Height = 413
      DataSource = ds_qry_pedido
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'PRODUTO_ID'
          Title.Caption = 'Cod Produto'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CODPRODUTOPORTAL'
          Title.Caption = 'Cod Prod Portal'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOMEPRODUTO'
          Title.Caption = 'Descri'#231#227'o'
          Width = 300
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QUANTIDADE'
          Title.Caption = 'Qtde'
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRECO_UNITARIO'
          Title.Caption = 'Pre'#231'o Un'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TOTAL_LIQUIDO'
          Title.Caption = 'Total'
          Width = 100
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 777
    Height = 65
    TabOrder = 1
    object btnPesquisa: TSpeedButton
      Left = 744
      Top = 22
      Width = 23
      Height = 22
      Hint = 'Pesquisar'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C30E0000C30E00000000000000000000F6F6F6F6F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F7F7F7F4F4F4F5F5F5F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F3F3F3FFFFFFFCFCFCF5F5
        F5F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F7F7F7F6F6F6F3F3F3F2F2F2F4
        F4F4F2F2F3FFFFFFD0D0D0DEDDDEFBFBFBF5F5F5F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F5F5F5F6F6F6FFFFFFFFFFFFFFFFFFFFFFFFB4B4B500000039393CFFFF
        FFF4F4F4F6F6F6F6F6F6F6F6F6F6F6F6F5F5F5FBFBFAFEFEFEADAEAE7E7E80B6
        B6B7B0B0B00000000000009A9A9BFFFFFFF4F4F4F6F6F6F6F6F6F6F6F6F5F5F5
        F9F9F9F0F0F03A3A3D3233356B6C6D3A3A3D0000000000019A9A9BFFFFFFF4F4
        F4F6F6F6F6F6F6F6F6F6F6F6F6F3F3F3FFFFFF58585A5E5E61FFFFFFFFFFFFFF
        FFFF606063454547FFFFFFF1F1F2F6F6F6F6F6F6F6F6F6F6F6F6F5F5F5F9F9F9
        EBEBEB2F2F32BFBFC0D5D5D5FDFDFDFBFBFBDEDEDE2F2F31EDEDEDF8F8F8F6F6
        F6F6F6F6F6F6F6F6F6F6F5F5F5FAFAFAE4E4E53C3C3F909091262629E5E5E5F8
        F8F8E5E5E52F3031EAEAEBF9F9F9F5F5F5F6F6F6F6F6F6F6F6F6F6F6F6F3F3F3
        FFFFFF47474A78787A818182565658FFFFFF7070724B4C4EFFFFFFF3F3F3F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F4F4F5FCFCFCE0E0E128282B58585B8787884A
        4A4D27272AE2E2E2FCFCFCF5F5F5F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F4F4F4FEFEFEF0F0F0848486606062888889F1F1F1FEFEFEF4F4F4F7F7F7F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F7F7F7F4F4F4F9F9F9FFFFFFFFFFFFFF
        FFFFF8F8F8F4F4F4F7F7F7F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F6F5F5F5F2F2F3F2F2F2F2F2F3F5F5F5F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6
        F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPesquisaClick
    end
    object lblEdt_CodPedido: TLabeledEdit
      Left = 16
      Top = 23
      Width = 719
      Height = 21
      EditLabel.Width = 167
      EditLabel.Height = 13
      EditLabel.Caption = 'Informe o n'#250'mero do Pedido Portal'
      NumbersOnly = True
      TabOrder = 0
      OnKeyPress = lblEdt_CodPedidoKeyPress
    end
  end
  object ds_qry_pedido: TDataSource
    DataSet = qry_pedido
    Left = 80
    Top = 439
  end
  object qry_pedido: TFDQuery
    Connection = DM.Conexao
    SQL.Strings = (
      'SELECT'
      '    P.ID AS CODPEDIDO,'
      '    P.COD_PORTAL,'
      '    P.TOTAL_LIQUIDO AS VALORTOTALPEDIDO,'
      '    C.ID AS CODCLIENTE,'
      '    C.COD_PORTAL AS CODCLIENTEPORTAL,'
      '    C.NOME AS NOMECLIENTE,'
      '    PI.PRODUTO_ID,'
      '    PR.COD_PORTAL AS CODPRODUTOPORTAL,'
      '    PR.DESCRICAO AS NOMEPRODUTO,'
      '    PI.QUANTIDADE,'
      '    PI.PRECO_UNITARIO,'
      '    PI.TOTAL_LIQUIDO'
      'FROM'
      '    PEDIDO P'
      '    INNER JOIN CLIENTE C ON P.CLIENTE_ID = C.ID'
      '    INNER JOIN PEDIDO_ITEM PI ON P.ID = PI.PEDIDO_ID'
      '    INNER JOIN PRODUTO PR ON PI.PRODUTO_ID = PR.ID'
      'WHERE'
      '    P.COD_PORTAL = :CODPEDIDOPORTAL'
      'ORDER BY'
      '    PI.SEQUENCIA')
    Left = 80
    Top = 376
    ParamData = <
      item
        Name = 'CODPEDIDOPORTAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qry_pedidoCODPEDIDO: TIntegerField
      FieldName = 'CODPEDIDO'
      Origin = 'ID'
      Required = True
    end
    object qry_pedidoCOD_PORTAL: TIntegerField
      FieldName = 'COD_PORTAL'
      Origin = 'COD_PORTAL'
      Required = True
    end
    object qry_pedidoVALORTOTALPEDIDO: TFMTBCDField
      FieldName = 'VALORTOTALPEDIDO'
      Origin = 'TOTAL_LIQUIDO'
      Required = True
      Precision = 18
      Size = 2
    end
    object qry_pedidoCODCLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CODCLIENTE'
      Origin = 'ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry_pedidoCODCLIENTEPORTAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CODCLIENTEPORTAL'
      Origin = 'COD_PORTAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry_pedidoNOMECLIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOMECLIENTE'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qry_pedidoPRODUTO_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRODUTO_ID'
      Origin = 'PRODUTO_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry_pedidoCODPRODUTOPORTAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CODPRODUTOPORTAL'
      Origin = 'COD_PORTAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry_pedidoNOMEPRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOMEPRODUTO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object qry_pedidoQUANTIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry_pedidoPRECO_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRECO_UNITARIO'
      Origin = 'PRECO_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object qry_pedidoTOTAL_LIQUIDO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_LIQUIDO'
      Origin = 'TOTAL_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
end
