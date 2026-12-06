object frmSimulador: TfrmSimulador
  Left = 0
  Top = 0
  Caption = 'Simular Erros http - dummyjson'
  ClientHeight = 201
  ClientWidth = 447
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
  object rdg: TRadioGroup
    Left = 8
    Top = 8
    Width = 431
    Height = 137
    Caption = 'Op'#231#245'es'
    Items.Strings = (
      'Nenhum'
      '401'
      '404'
      '503')
    TabOrder = 0
    OnClick = rdgClick
  end
  object lblEditSimular: TLabeledEdit
    Left = 8
    Top = 172
    Width = 297
    Height = 21
    EditLabel.Width = 66
    EditLabel.Height = 13
    EditLabel.Caption = 'Erro a Simular'
    ReadOnly = True
    TabOrder = 1
  end
  object btnGravar: TButton
    Left = 316
    Top = 168
    Width = 123
    Height = 25
    Caption = 'Gravar'
    TabOrder = 2
    OnClick = btnGravarClick
  end
end
