object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 347
  Width = 459
  object MemTablePedido: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 384
    Top = 16
    object MemTablePedidoID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object MemTablePedidoID_PEDIDO: TStringField
      FieldName = 'ID_PEDIDO'
    end
    object MemTablePedidoID_PRODUTO: TIntegerField
      FieldName = 'ID_PRODUTO'
    end
    object MemTablePedidoQTDE: TIntegerField
      FieldName = 'QTDE'
    end
    object MemTablePedidoPRECO: TFloatField
      FieldName = 'PRECO'
    end
    object MemTablePedidoVALORTOTAL: TFloatField
      FieldName = 'VALORTOTAL'
    end
  end
  object DSMemTablePedido: TDataSource
    DataSet = MemTablePedido
    Left = 387
    Top = 80
  end
  object Conexao: TFDConnection
    Params.Strings = (
      'Database=C:\Projetos Delphi\Sig\BANCO.FDB'
      'User_Name=sysdba'
      'Password=masterkey'
      'Server=localhost'
      'Port=3050'
      'DriverID=FB')
    LoginPrompt = False
    Left = 56
    Top = 56
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 144
    Top = 56
  end
  object trs: TFDTransaction
    Connection = Conexao
    Left = 48
    Top = 128
  end
  object dsMemTableResumoPedido: TDataSource
    DataSet = MemTableResumoPedido
    Left = 363
    Top = 224
  end
  object MemTableResumoPedido: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 360
    Top = 160
    object MemTableResumoPedidoID_PRODUTO: TIntegerField
      FieldName = 'ID_PRODUTO'
      KeyFields = 'ID_PRODUTO'
    end
    object MemTableResumoPedidoQTDE_TOTAL: TIntegerField
      FieldName = 'QTDE_TOTAL'
    end
  end
end
