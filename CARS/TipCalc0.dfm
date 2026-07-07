object fmTipCalc: TfmTipCalc
  Left = 143
  Top = 219
  Width = 493
  Height = 493
  Caption = #1058#1080#1087' '#1088#1072#1089#1095#1077#1090#1072' '#1086#1087#1083#1072#1090#1099' '#1093#1086#1076#1082#1080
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
    Width = 485
    Height = 410
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 483
      Height = 408
      Align = alClient
      DataSource = dsTipCalc
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'TipCalcNo'
          Title.Caption = #1050#1086#1076
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TipCalc'
          Title.Caption = #1058#1080#1087' '#1088#1072#1089#1095#1077#1090#1072' '#1086#1087#1083#1072#1090#1099' '#1093#1086#1076#1082#1080
          Width = 280
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Kcountry'
          Title.Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090
          Width = 100
          Visible = True
        end>
    end
  end
  object ControlBar1: TControlBar
    Left = 0
    Top = 0
    Width = 485
    Height = 50
    Align = alTop
    AutoSize = True
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 14
      Top = 2
      Width = 465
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
  object dsTipCalc: TDataSource
    DataSet = quTipCalc
    Left = 80
    Top = 168
  end
  object quTipCalc: TQuery
    CachedUpdates = True
    BeforePost = quTipCalcBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from TipCalc')
    UpdateObject = UpdateSQLTipCalc
    Left = 136
    Top = 136
    object quTipCalcTipCalcNo: TIntegerField
      FieldName = 'TipCalcNo'
      Origin = 'BASE.TipCalc.TipCalcNo'
    end
    object quTipCalcTipCalc: TStringField
      FieldName = 'TipCalc'
      Origin = 'BASE.TipCalc.TipCalc'
      FixedChar = True
      Size = 50
    end
    object quTipCalcKcountry: TBCDField
      FieldName = 'Kcountry'
      Origin = 'BASE.TipCalc.Kcountry'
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
  object UpdateSQLTipCalc: TUpdateSQL
    ModifySQL.Strings = (
      'update TipCalc'
      'set'
      '  TipCalcNo = :TipCalcNo,'
      '  TipCalc = :TipCalc,'
      '  Kcountry = :Kcountry'
      'where'
      '  TipCalcNo = :OLD_TipCalcNo')
    InsertSQL.Strings = (
      'insert into TipCalc'
      '  (TipCalcNo, TipCalc, Kcountry)'
      'values'
      '  (:TipCalcNo, :TipCalc, :Kcountry)')
    DeleteSQL.Strings = (
      'delete from TipCalc'
      'where'
      '  TipCalcNo = :OLD_TipCalcNo')
    Left = 144
    Top = 198
  end
end
