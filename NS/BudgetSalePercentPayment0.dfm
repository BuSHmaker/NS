object fmBudgetSalePercentPayment: TfmBudgetSalePercentPayment
  Left = 38
  Top = 145
  Width = 762
  Height = 425
  Caption = #1055#1083#1072#1085#1086#1074#1099#1077' '#1087#1088#1086#1094#1077#1085#1090#1099' '#1085#1077#1087#1086#1075#1072#1096#1077#1085#1085#1099#1093' '#1086#1089#1090#1072#1090#1082#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 29
    Width = 754
    Height = 362
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 752
      Height = 360
      Align = alClient
      DataSource = dsBudget_Sale_PercentPayment
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      FooterRowCount = 1
      FrozenCols = 1
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      Columns = <
        item
          EditButtons = <>
          FieldName = 'MonthString'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1052#1077#1089#1103#1094
          Width = 89
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM1'
          Footer.FieldName = 'PercentBankrollsM1'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1103#1085#1074#1072#1088#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM1'
          Footer.FieldName = 'PercentBarterM1'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1103#1085#1074#1072#1088#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM2'
          Footer.FieldName = 'PercentBankrollsM2'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1092#1077#1074#1088#1072#1083#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM2'
          Footer.FieldName = 'PercentBarterM2'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1092#1077#1074#1088#1072#1083#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM3'
          Footer.FieldName = 'PercentBankrollsM3'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1084#1072#1088#1090'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM3'
          Footer.FieldName = 'PercentBarterM3'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1084#1072#1088#1090'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM4'
          Footer.FieldName = 'PercentBankrollsM4'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1072#1087#1088#1077#1083#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM4'
          Footer.FieldName = 'PercentBarterM4'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1072#1087#1088#1077#1083#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM5'
          Footer.FieldName = 'PercentBankrollsM5'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1084#1072#1081'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM5'
          Footer.FieldName = 'PercentBarterM5'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1084#1072#1081'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM6'
          Footer.FieldName = 'PercentBankrollsM6'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1080#1102#1085#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM6'
          Footer.FieldName = 'PercentBarterM6'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1080#1102#1085#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM7'
          Footer.FieldName = 'PercentBankrollsM7'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1080#1102#1083#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM7'
          Footer.FieldName = 'PercentBarterM7'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1080#1102#1083#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM8'
          Footer.FieldName = 'PercentBankrollsM8'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1072#1074#1075#1091#1089#1090'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM8'
          Footer.FieldName = 'PercentBarterM8'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1072#1074#1075#1091#1089#1090'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM9'
          Footer.FieldName = 'PercentBankrollsM9'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1089#1077#1085#1090#1103#1073#1088#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM9'
          Footer.FieldName = 'PercentBarterM9'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1089#1077#1085#1090#1103#1073#1088#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM10'
          Footer.FieldName = 'PercentBankrollsM10'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1086#1082#1090#1103#1073#1088#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM10'
          Footer.FieldName = 'PercentBarterM10'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1086#1082#1090#1103#1073#1088#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM11'
          Footer.FieldName = 'PercentBankrollsM11'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1085#1086#1103#1073#1088#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM11'
          Footer.FieldName = 'PercentBarterM11'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1085#1086#1103#1073#1088#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBankrollsM12'
          Footer.FieldName = 'PercentBankrollsM12'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1076#1077#1082#1072#1073#1088#1100'|'#1044#1057
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end
        item
          EditButtons = <>
          FieldName = 'PercentBarterM12'
          Footer.FieldName = 'PercentBarterM12'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1076#1077#1082#1072#1073#1088#1100'|'#1042#1047
          Width = 25
          OnUpdateData = DBGridEh1Columns1UpdateData
        end>
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 754
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 750
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 737
      Height = 25
      ButtonWidth = 32
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object RxseYear: TRxSpinEdit
        Left = 0
        Top = 0
        Width = 73
        Height = 22
        Value = 2006.000000000000000000
        TabOrder = 0
        OnChange = acOpenExecute
      end
      object ToolButton2: TToolButton
        Left = 73
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 81
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 344
    Top = 88
    object acExit: TAction
      Caption = 'acExit'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acOpen: TAction
      Caption = 'acOpen'
      ImageIndex = 37
      ShortCut = 16466
      OnExecute = acOpenExecute
    end
  end
  object dsBudget_Sale_PercentPayment: TDataSource
    DataSet = spBudget_Sale_PercentPayment
    Left = 160
    Top = 128
  end
  object spBudget_Sale_PercentPayment: TStoredProc
    CachedUpdates = True
    BeforePost = spBudget_Sale_PercentPaymentBeforePost
    OnCalcFields = spBudget_Sale_PercentPaymentCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Budget_Sale_PercentPayment'
    UpdateObject = UpdateSQLBudget_Sale_PercentPayment
    Left = 312
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
        Value = '2006'
      end>
    object spBudget_Sale_PercentPaymentMonthNo: TSmallintField
      FieldName = 'MonthNo'
    end
    object spBudget_Sale_PercentPaymentYearNo: TSmallintField
      FieldName = 'YearNo'
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM1: TBCDField
      FieldName = 'PercentBankrollsM1'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM1: TBCDField
      FieldName = 'PercentBarterM1'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM2: TBCDField
      FieldName = 'PercentBankrollsM2'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM2: TBCDField
      FieldName = 'PercentBarterM2'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM3: TBCDField
      FieldName = 'PercentBankrollsM3'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM3: TBCDField
      FieldName = 'PercentBarterM3'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM4: TBCDField
      FieldName = 'PercentBankrollsM4'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM4: TBCDField
      FieldName = 'PercentBarterM4'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM5: TBCDField
      FieldName = 'PercentBankrollsM5'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM5: TBCDField
      FieldName = 'PercentBarterM5'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM6: TBCDField
      FieldName = 'PercentBankrollsM6'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM6: TBCDField
      FieldName = 'PercentBarterM6'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM7: TBCDField
      FieldName = 'PercentBankrollsM7'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM7: TBCDField
      FieldName = 'PercentBarterM7'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM8: TBCDField
      FieldName = 'PercentBankrollsM8'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM8: TBCDField
      FieldName = 'PercentBarterM8'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM9: TBCDField
      FieldName = 'PercentBankrollsM9'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM9: TBCDField
      FieldName = 'PercentBarterM9'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM10: TBCDField
      FieldName = 'PercentBankrollsM10'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM10: TBCDField
      FieldName = 'PercentBarterM10'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM11: TBCDField
      FieldName = 'PercentBankrollsM11'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM11: TBCDField
      FieldName = 'PercentBarterM11'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBankrollsM12: TBCDField
      FieldName = 'PercentBankrollsM12'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentPercentBarterM12: TBCDField
      FieldName = 'PercentBarterM12'
      Precision = 18
      Size = 2
    end
    object spBudget_Sale_PercentPaymentMonthString: TStringField
      FieldKind = fkCalculated
      FieldName = 'MonthString'
      Size = 15
      Calculated = True
    end
  end
  object UpdateSQLBudget_Sale_PercentPayment: TUpdateSQL
    Left = 320
    Top = 237
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 472
    Top = 181
  end
end
