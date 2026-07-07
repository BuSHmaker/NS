object fmFuel: TfmFuel
  Left = 149
  Top = 231
  Width = 473
  Height = 384
  Caption = #1058#1080#1087' '#1090#1086#1087#1083#1080#1074#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 50
    Width = 465
    Height = 301
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 463
      Height = 299
      Align = alClient
      DataSource = dsFuel
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'TipFuelNo'
          Title.Caption = #1050#1086#1076
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TipFuel'
          Title.Caption = #1058#1080#1087' '#1090#1086#1087#1083#1080#1074#1072
          Width = 173
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Koef'
          Title.Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090
          Width = 117
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Price'
          Title.Caption = #1062#1077#1085#1072', '#1075#1088#1085'.'
          Width = 70
          Visible = True
        end>
    end
  end
  object ControlBar1: TControlBar
    Left = 0
    Top = 0
    Width = 465
    Height = 50
    Align = alTop
    AutoSize = True
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 11
      Top = 2
      Width = 448
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 48
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object dsFuel: TDataSource
    DataSet = quFuel
    Left = 80
    Top = 168
  end
  object quFuel: TQuery
    CachedUpdates = True
    BeforePost = quFuelBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from TipFuel')
    UpdateObject = UpdateSQLFuel
    Left = 136
    Top = 144
    object quFuelTipFuelNo: TSmallintField
      FieldName = 'TipFuelNo'
      Origin = 'BASE.TipFuel.TipFuelNo'
    end
    object quFuelTipFuel: TStringField
      FieldName = 'TipFuel'
      Origin = 'BASE.TipFuel.TipFuel'
      FixedChar = True
      Size = 25
    end
    object quFuelKoef: TBCDField
      FieldName = 'Koef'
      Origin = 'BASE.TipFuel.Koef'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object quFuelPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.TipFuel.Price'
      Precision = 18
      Size = 3
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 112
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
  end
  object UpdateSQLFuel: TUpdateSQL
    ModifySQL.Strings = (
      'update TipFuel'
      'set'
      '  TipFuel = :TipFuel,'
      '  Koef = :Koef,'
      '  Price = :Price'
      'where'
      '  TipFuelNo = :OLD_TipFuelNo')
    InsertSQL.Strings = (
      'insert into TipFuel'
      '  (TipFuel, Koef, Price)'
      'values'
      '  (:TipFuel, :Koef, :Price)')
    DeleteSQL.Strings = (
      'delete from TipFuel'
      'where'
      '  TipFuelNo = :OLD_TipFuelNo')
    Left = 144
    Top = 198
  end
end
