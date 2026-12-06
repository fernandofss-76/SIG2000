object frmCadEstoque: TfrmCadEstoque
  Left = 0
  Top = 0
  Caption = 'Estoque'
  ClientHeight = 566
  ClientWidth = 736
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
  object pnlCadastro: TPanel
    Left = 8
    Top = 415
    Width = 721
    Height = 146
    TabOrder = 0
    object lblTipo: TLabel
      Left = 16
      Top = 16
      Width = 20
      Height = 13
      Caption = 'Tipo'
    end
    object lblQtde: TLabel
      Left = 179
      Top = 16
      Width = 56
      Height = 13
      Caption = 'Quantidade'
    end
    object Label2: TLabel
      Left = 16
      Top = 64
      Width = 32
      Height = 13
      Caption = 'Motivo'
    end
    object btnGravar: TButton
      Left = 590
      Top = 110
      Width = 123
      Height = 25
      Caption = 'Gravar'
      Enabled = False
      TabOrder = 0
      OnClick = btnGravarClick
    end
    object btnNovo: TButton
      Left = 461
      Top = 110
      Width = 123
      Height = 25
      Caption = 'Novo'
      TabOrder = 1
      OnClick = btnNovoClick
    end
    object CBoxTipo: TComboBox
      Left = 16
      Top = 35
      Width = 145
      Height = 21
      TabOrder = 2
      Items.Strings = (
        'ENTRADA'
        'SAIDA')
    end
    object edtQtde: TEdit
      Left = 179
      Top = 35
      Width = 121
      Height = 21
      NumbersOnly = True
      TabOrder = 3
    end
    object edtMotivo: TEdit
      Left = 16
      Top = 83
      Width = 697
      Height = 21
      TabOrder = 4
    end
  end
  object pnlPesquisa: TPanel
    Left = 8
    Top = 8
    Width = 721
    Height = 401
    TabOrder = 1
    object btnPesquisa: TSpeedButton
      Left = 690
      Top = 25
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
    object lblfisico: TLabel
      Left = 16
      Top = 179
      Width = 82
      Height = 13
      Caption = 'Estoque F'#237'sico:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextfisico: TDBText
      Left = 134
      Top = 179
      Width = 65
      Height = 17
      DataField = 'QTD_FISICA'
      DataSource = ds
    end
    object lblReservado: TLabel
      Left = 16
      Top = 198
      Width = 112
      Height = 13
      Caption = 'Estoque Reservado:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextReservado: TDBText
      Left = 134
      Top = 198
      Width = 65
      Height = 17
      DataField = 'QTD_RESERVADA'
      DataSource = ds
    end
    object Label1: TLabel
      Left = 16
      Top = 217
      Width = 109
      Height = 13
      Caption = 'Estoque Dispon'#237'vel:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextDisponivel: TDBText
      Left = 134
      Top = 217
      Width = 65
      Height = 17
      DataField = 'DISPONIVEL'
      DataSource = ds
    end
    object lblMovimentacao: TLabel
      Left = 16
      Top = 245
      Width = 132
      Height = 13
      Caption = 'Movimenta'#231#227'o Estoque'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rgPesquisa: TRadioGroup
      Left = 16
      Top = 12
      Width = 265
      Height = 35
      Caption = 'Pesquisa'
      Columns = 3
      Items.Strings = (
        'C'#243'digo'
        'C'#243'digo Portal'
        'Descri'#231#227'o')
      TabOrder = 0
      OnClick = rgPesquisaClick
    end
    object edtPesquisa: TEdit
      Left = 287
      Top = 24
      Width = 397
      Height = 21
      TabOrder = 1
      OnKeyPress = edtPesquisaKeyPress
    end
    object grid: TDBGrid
      Left = 16
      Top = 53
      Width = 697
      Height = 120
      DataSource = ds_qry_produto
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'COD_PORTAL'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Width = 360
          Visible = True
        end>
    end
    object DBGrid1: TDBGrid
      Left = 16
      Top = 264
      Width = 697
      Height = 120
      DataSource = ds_qry_movimentacao
      TabOrder = 3
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Title.Caption = 'Descri'#231#227'o'
          Width = 200
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DATA_HORA'
          Title.Caption = 'Data'
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TIPO'
          Title.Caption = 'Tipo'
          Width = 50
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
          FieldName = 'FISICO_ANTERIOR'
          Title.Caption = 'F'#237'sico Ant'
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FISICO_POSTERIOR'
          Title.Caption = 'F'#237'sico Post'
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MOTIVO'
          Title.Caption = 'Motivo'
          Width = 300
          Visible = True
        end>
    end
  end
  object qry: TFDQuery
    MasterSource = ds_qry_produto
    MasterFields = 'ID'
    Connection = DM.Conexao
    SQL.Strings = (
      'SELECT'
      '    E.PRODUTO_ID,'
      '    E.QTD_FISICA,'
      '    E.QTD_RESERVADA,'
      '    (E.QTD_FISICA - E.QTD_RESERVADA) AS DISPONIVEL'
      'FROM'
      '    ESTOQUE E'
      'where'
      '    E.PRODUTO_ID = :ID')
    Left = 64
    Top = 128
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryPRODUTO_ID: TIntegerField
      FieldName = 'PRODUTO_ID'
      Origin = 'PRODUTO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryQTD_FISICA: TIntegerField
      FieldName = 'QTD_FISICA'
      Origin = 'QTD_FISICA'
      Required = True
    end
    object qryQTD_RESERVADA: TIntegerField
      FieldName = 'QTD_RESERVADA'
      Origin = 'QTD_RESERVADA'
      Required = True
    end
    object qryDISPONIVEL: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'DISPONIVEL'
      Origin = 'DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object ds: TDataSource
    DataSet = qry
    Left = 104
    Top = 128
  end
  object qry_produto: TFDQuery
    Connection = DM.Conexao
    SQL.Strings = (
      'SELECT'
      '    P.ID,'
      '    P.COD_PORTAL,'
      '    P.DESCRICAO'
      'FROM'
      '    PRODUTO P'
      'WHERE'
      '    1 = 1')
    Left = 368
    Top = 128
    object qry_produtoID: TIntegerField
      DisplayLabel = 'Cod Produto'
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_produtoCOD_PORTAL: TIntegerField
      DisplayLabel = 'Cod Produto Portal'
      FieldName = 'COD_PORTAL'
      Origin = 'COD_PORTAL'
      Required = True
    end
    object qry_produtoDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Required = True
      Size = 120
    end
  end
  object ds_qry_produto: TDataSource
    DataSet = qry_produto
    Left = 456
    Top = 128
  end
  object ds_qry_movimentacao: TDataSource
    DataSet = qry_movimentacao
    Left = 280
    Top = 88
  end
  object qry_movimentacao: TFDQuery
    MasterSource = ds_qry_produto
    MasterFields = 'ID'
    Connection = DM.Conexao
    SQL.Strings = (
      'SELECT'
      '    M.ID,'
      '    M.PRODUTO_ID,'
      '    p.descricao,'
      '    M.DATA_HORA,'
      '    M.TIPO,'
      '    M.QUANTIDADE,'
      '    M.MOTIVO,'
      '    M.FISICO_ANTERIOR,'
      '    M.FISICO_POSTERIOR'
      'FROM'
      '    MOVIMENTO_ESTOQUE M'
      '    inner join produto p on m.produto_id = p.id'
      'where'
      '    M.PRODUTO_ID = :ID')
    Left = 208
    Top = 136
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qry_movimentacaoID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qry_movimentacaoPRODUTO_ID: TIntegerField
      FieldName = 'PRODUTO_ID'
      Origin = 'PRODUTO_ID'
      Required = True
    end
    object qry_movimentacaoDESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object qry_movimentacaoDATA_HORA: TSQLTimeStampField
      FieldName = 'DATA_HORA'
      Origin = 'DATA_HORA'
      Required = True
    end
    object qry_movimentacaoTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      Size = 7
    end
    object qry_movimentacaoQUANTIDADE: TIntegerField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Required = True
    end
    object qry_movimentacaoMOTIVO: TStringField
      FieldName = 'MOTIVO'
      Origin = 'MOTIVO'
      Required = True
      Size = 200
    end
    object qry_movimentacaoFISICO_ANTERIOR: TIntegerField
      FieldName = 'FISICO_ANTERIOR'
      Origin = 'FISICO_ANTERIOR'
      Required = True
    end
    object qry_movimentacaoFISICO_POSTERIOR: TIntegerField
      FieldName = 'FISICO_POSTERIOR'
      Origin = 'FISICO_POSTERIOR'
      Required = True
    end
  end
end
