object dm: Tdm
  OldCreateOrder = False
  Height = 271
  Width = 415
  object FDConnection1: TFDConnection
    Params.Strings = (
      'DriverID=SQLite')
    LoginPrompt = False
    Left = 56
    Top = 32
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    Left = 56
    Top = 104
  end
  object FDTable1: TFDTable
    Connection = FDConnection1
    Left = 176
    Top = 104
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 296
    Top = 32
  end
end
