object frmCadCliente: TfrmCadCliente
  Left = 0
  Top = 0
  Caption = 'Cadastro - Cliente'
  ClientHeight = 405
  ClientWidth = 613
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlCadastro: TPanel
    Left = 8
    Top = 206
    Width = 601
    Height = 193
    TabOrder = 0
    object SpeedButton1: TSpeedButton
      Left = 562
      Top = 78
      Width = 23
      Height = 22
      Hint = 'Adiciona o pr'#243'ximo C'#243'digo dispon'#237'vel'
      Caption = '+'
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object btnGravar: TButton
      Left = 462
      Top = 154
      Width = 123
      Height = 25
      Caption = 'Gravar'
      Enabled = False
      TabOrder = 0
      OnClick = btnGravarClick
    end
    object lblEdt_CodClientePortal: TLabeledEdit
      Left = 16
      Top = 31
      Width = 569
      Height = 21
      EditLabel.Width = 100
      EditLabel.Height = 13
      EditLabel.Caption = 'C'#243'digo Cliente Portal'
      NumbersOnly = True
      TabOrder = 1
    end
    object lblEdt_CodCliente: TLabeledEdit
      Left = 16
      Top = 79
      Width = 540
      Height = 21
      EditLabel.Width = 69
      EditLabel.Height = 13
      EditLabel.Caption = 'C'#243'digo Cliente'
      TabOrder = 2
    end
    object lblEdt_Nome: TLabeledEdit
      Left = 16
      Top = 127
      Width = 569
      Height = 21
      EditLabel.Width = 27
      EditLabel.Height = 13
      EditLabel.Caption = 'Nome'
      MaxLength = 100
      TabOrder = 3
    end
    object btnNovo: TButton
      Left = 333
      Top = 154
      Width = 123
      Height = 25
      Caption = 'Novo'
      TabOrder = 4
      OnClick = btnNovoClick
    end
  end
  object pnlPesquisa: TPanel
    Left = 8
    Top = 8
    Width = 601
    Height = 193
    TabOrder = 1
    object btnPesquisa: TSpeedButton
      Left = 562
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
    object rgPesquisa: TRadioGroup
      Left = 16
      Top = 14
      Width = 265
      Height = 35
      Caption = 'Pesquisa'
      Columns = 3
      Items.Strings = (
        'C'#243'digo'
        'C'#243'digo Portal'
        'Nome')
      TabOrder = 0
    end
    object edtPesquisa: TEdit
      Left = 287
      Top = 24
      Width = 269
      Height = 25
      TabOrder = 1
      OnKeyPress = edtPesquisaKeyPress
    end
    object grid: TDBGrid
      Left = 16
      Top = 62
      Width = 569
      Height = 120
      DataSource = ds
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnDblClick = gridDblClick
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
          FieldName = 'NOME'
          Visible = True
        end>
    end
  end
  object qry: TFDQuery
    Connection = DM.Conexao
    SQL.Strings = (
      'SELECT'
      '    C.ID,'
      '    C.COD_PORTAL,'
      '    C.NOME'
      'FROM'
      '    CLIENTE C')
    Left = 368
    Top = 104
    object qryID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryCOD_PORTAL: TIntegerField
      DisplayLabel = 'C'#243'digo Portal'
      FieldName = 'COD_PORTAL'
      Origin = 'COD_PORTAL'
      Required = True
    end
    object qryNOME: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 65
      FieldName = 'NOME'
      Origin = 'NOME'
      Required = True
      Size = 100
    end
  end
  object ds: TDataSource
    DataSet = qry
    Left = 432
    Top = 104
  end
end
