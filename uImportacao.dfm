object frmImportacao: TfrmImportacao
  Left = 0
  Top = 0
  Caption = 'Importa'#231#227'o'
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
    Top = 95
    Width = 777
    Height = 486
    TabOrder = 0
    object btnReprocessar: TButton
      Left = 646
      Top = 457
      Width = 123
      Height = 25
      Caption = 'Reprocessar Pedido'
      TabOrder = 0
      OnClick = btnReprocessarClick
    end
    object DBGrid1: TDBGrid
      Left = 2
      Top = 8
      Width = 767
      Height = 443
      DataSource = ds_qry_importacoes
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 777
    Height = 81
    TabOrder = 1
    object btnConsultar: TButton
      Left = 640
      Top = 49
      Width = 123
      Height = 25
      Caption = 'Consultar Pedido'
      TabOrder = 0
      OnClick = btnConsultarClick
    end
    object lblEdt_CodPedido: TLabeledEdit
      Left = 16
      Top = 21
      Width = 747
      Height = 21
      EditLabel.Width = 190
      EditLabel.Height = 13
      EditLabel.Caption = 'Informe o n'#250'mero do Pedido a Importar'
      TabOrder = 1
      OnKeyPress = lblEdt_CodPedidoKeyPress
    end
  end
  object ds_qry_importacoes: TDataSource
    DataSet = qry_importacoes
    Left = 80
    Top = 439
  end
  object qry_importacoes: TFDQuery
    Connection = DM.Conexao
    SQL.Strings = (
      'select'
      '    i.id,'
      '    i.cod_pedido_portal,'
      '    i.inicio,'
      '    i.fim,'
      '    i.status,'
      '    i.mensagem,'
      '    i.tentativa_origem_id'
      'from'
      '    IMPORTACAO_TENTATIVA i'
      'order by'
      '    i.id desc')
    Left = 80
    Top = 376
    object qry_importacoesID: TIntegerField
      DisplayWidth = 10
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_importacoesCOD_PEDIDO_PORTAL: TIntegerField
      DisplayLabel = 'COD PORTAL'
      FieldName = 'COD_PEDIDO_PORTAL'
      Origin = 'COD_PEDIDO_PORTAL'
      Required = True
    end
    object qry_importacoesINICIO: TSQLTimeStampField
      DisplayWidth = 18
      FieldName = 'INICIO'
      Origin = 'INICIO'
      Required = True
    end
    object qry_importacoesFIM: TSQLTimeStampField
      Alignment = taRightJustify
      DisplayWidth = 18
      FieldName = 'FIM'
      Origin = 'FIM'
    end
    object qry_importacoesMENSAGEM: TStringField
      DisplayWidth = 25
      FieldName = 'MENSAGEM'
      Origin = 'MENSAGEM'
      Size = 500
    end
    object qry_importacoesSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
      Size = 24
    end
    object qry_importacoesTENTATIVA_ORIGEM_ID: TIntegerField
      DisplayLabel = 'ID ORIGEM'
      DisplayWidth = 7
      FieldName = 'TENTATIVA_ORIGEM_ID'
      Origin = 'TENTATIVA_ORIGEM_ID'
    end
  end
end
