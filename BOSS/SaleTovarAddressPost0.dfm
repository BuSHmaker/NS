object fmSaleTovarAddressPost: TfmSaleTovarAddressPost
  Left = 100
  Top = 179
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1072#1076#1088#1077#1089#1072#1084' '#1087#1086' '#1090#1086#1074#1072#1088#1072#1084
  ClientHeight = 573
  ClientWidth = 740
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 280
    Height = 515
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 0
    object GroupBox4: TGroupBox
      Left = 2
      Top = 15
      Width = 276
      Height = 45
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 12
        Top = 19
        Width = 8
        Height = 13
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 128
        Top = 19
        Width = 15
        Height = 13
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker2: TDateTimePicker
        Left = 151
        Top = 15
        Width = 98
        Height = 21
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object DateTimePicker1: TDateTimePicker
        Left = 23
        Top = 15
        Width = 99
        Height = 21
        Date = 42265.000000000000000000
        Time = 42265.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
    end
    object GroupBox5: TGroupBox
      Left = 2
      Top = 444
      Width = 276
      Height = 69
      Align = alBottom
      Caption = #1058#1080#1087
      TabOrder = 1
      object cbBigKassa: TCheckBox
        Left = 15
        Top = 45
        Width = 69
        Height = 16
        Caption = #1050#1040#1057#1057#1040
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object cbKassa: TCheckBox
        Left = 15
        Top = 15
        Width = 61
        Height = 16
        Caption = #1082#1072#1089#1089#1072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object cbBank: TCheckBox
        Left = 15
        Top = 30
        Width = 69
        Height = 16
        Caption = #1041#1072#1085#1082
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 60
      Width = 276
      Height = 114
      Align = alTop
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 2
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 97
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 97
        OnClickCheck = clbPointsClickCheck
        Align = alClient
        ItemHeight = 13
        TabOrder = 1
      end
    end
    object GroupBox7: TGroupBox
      Left = 2
      Top = 174
      Width = 276
      Height = 215
      Align = alClient
      Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
      TabOrder = 3
      object clbColnPrice: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 198
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
        OnKeyDown = clbColnPriceKeyDown
      end
    end
    object GroupBox11: TGroupBox
      Left = 2
      Top = 389
      Width = 276
      Height = 55
      Align = alBottom
      TabOrder = 4
      DesignSize = (
        276
        55)
      object cxChCBVidNaklR: TcxCheckComboBox
        Left = 9
        Top = 31
        Anchors = [akLeft, akTop, akBottom]
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.Items = <>
        TabOrder = 0
        Width = 256
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 519
    Top = 35
    Width = 221
    Height = 515
    Align = alClient
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 15
      Width = 217
      Height = 498
      Align = alClient
      ItemHeight = 13
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 740
    Height = 35
    ButtonHeight = 33
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      DropdownMenu = PopupMenu1
      ImageIndex = 21
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 62
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 550
    Width = 740
    Height = 23
    Align = alBottom
    TabOrder = 3
    object StatusBar2: TStatusBar
      Left = 1
      Top = 1
      Width = 152
      Height = 21
      Align = alClient
      Panels = <
        item
          Width = 200
        end
        item
          Width = 50
        end>
    end
    object ProgressBar1: TProgressBar
      Left = 153
      Top = 1
      Width = 586
      Height = 21
      Align = alRight
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 280
    Top = 35
    Width = 239
    Height = 515
    Align = alLeft
    BevelOuter = bvNone
    Caption = 'Panel2'
    TabOrder = 4
    object GroupBox3: TGroupBox
      Left = 0
      Top = 0
      Width = 239
      Height = 69
      Align = alTop
      Caption = #1042#1099#1074#1086#1076#1080#1090#1100' '#1087#1088#1086#1076#1072#1078#1080' '#1087#1086' '
      TabOrder = 0
      object rbKol: TRadioButton
        Left = 15
        Top = 15
        Width = 107
        Height = 16
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1091
        TabOrder = 0
      end
      object rbSumma: TRadioButton
        Left = 15
        Top = 30
        Width = 107
        Height = 16
        Caption = #1057#1091#1084#1084#1077
        TabOrder = 1
      end
      object rbDal: TRadioButton
        Left = 15
        Top = 45
        Width = 107
        Height = 16
        Caption = #1042' '#1076#1072#1083#1072#1093
        TabOrder = 2
      end
    end
    object GroupBox10: TGroupBox
      Left = 0
      Top = 69
      Width = 239
      Height = 30
      Align = alTop
      TabOrder = 1
      object cbByDate: TCheckBox
        Left = 15
        Top = 9
        Width = 159
        Height = 16
        Caption = #1055#1086' '#1076#1072#1090#1072#1084' '#1086#1090#1075#1088#1091#1079#1082#1080
        TabOrder = 0
      end
    end
    object GroupBox8: TGroupBox
      Left = 0
      Top = 99
      Width = 239
      Height = 54
      Align = alTop
      Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1080
      TabOrder = 2
      object rbAllSotrud: TRadioButton
        Left = 15
        Top = 15
        Width = 107
        Height = 16
        Caption = #1042#1089#1077
        TabOrder = 0
        OnClick = rbAllSotrudClick
      end
      object rbSelectSotrud: TRadioButton
        Left = 15
        Top = 30
        Width = 107
        Height = 16
        Caption = #1042#1099#1073#1086#1088#1086#1095#1085#1086
        TabOrder = 1
        OnClick = rbSelectSotrudClick
      end
    end
    object GroupBox9: TGroupBox
      Left = 0
      Top = 153
      Width = 239
      Height = 362
      Align = alClient
      Caption = #1058#1055
      TabOrder = 3
      object clbSotrud: TCheckListBox
        Left = 2
        Top = 15
        Width = 235
        Height = 345
        Align = alClient
        HeaderColor = clMenuText
        HeaderBackgroundColor = clMoneyGreen
        ItemHeight = 13
        TabOrder = 0
        OnKeyDown = clbSotrudKeyDown
      end
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 136
    Top = 120
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1 '
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 592
    Top = 104
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyCompanyName1: TStringField
      FieldName = 'CompanyName1'
      FixedChar = True
    end
  end
  object quColnPrice: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ColnPriceNo, ColnPriceName, Order_'
      'from ColnPrice'
      'Union ALL'
      'select -2,'#39#1042#1093#1086#1076#1085#1072#1103'+2'#39', 1000'
      'order by Order_')
    Left = 128
    Top = 264
    object quColnPriceColnPriceNo: TIntegerField
      FieldName = 'ColnPriceNo'
    end
    object quColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object quColnPriceOrder_: TIntegerField
      FieldName = 'Order_'
    end
  end
  object quVidNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT *'
      'FROM  %_From'
      'ORDER BY VidNaklNo')
    Macros = <
      item
        DataType = ftString
        Name = '_From'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 200
    Top = 320
  end
  object quSotrud: TRxQuery
    AfterOpen = quSotrudAfterOpen
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Sotrud.PointNo,PointName,SotrudNo, LTRIM(SotrudName) Sot' +
        'rudName'
      
        'from Sotrud inner join Points on (Sotrud.PointNo = Points.PointN' +
        'o)'
      'where %where'
      'order by Sotrud.PointNo, Sotrudname')
    Macros = <
      item
        DataType = ftString
        Name = 'where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 376
    Top = 264
    object quSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
      Origin = 'BASE.Sotrud.SotrudNo'
    end
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSotrudPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Sotrud.PointNo'
    end
    object quSotrudPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
  end
  object SaveDialogForExcel: TSaveDialog
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xlsx|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 368
    Top = 384
  end
  object spSaleTovarAddressPost: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'SaleTovarAddressPost'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
        Value = Null
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@Company'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@ColnPrice'
        Attributes = [paNullable]
        DataType = ftString
        Size = 500
        Value = Null
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@TipData'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@ByDate'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 608
    Top = 352
  end
  object PopupMenu1: TPopupMenu
    Left = 64
    Top = 328
    object N11: TMenuItem
      Caption = #1055#1086' '#1090#1086#1074#1072#1088#1072#1084' ('#1092#1086#1088#1084#1072' 1)'
      OnClick = N11Click
    end
    object N21: TMenuItem
      Caption = #1055#1086' '#1090#1086#1074#1072#1088#1072#1084' ('#1092#1086#1088#1084#1072' 2)'
      OnClick = N21Click
    end
    object N31: TMenuItem
      Caption = #1055#1086' '#1090#1086#1074#1072#1088#1072#1084' ('#1092#1086#1088#1084#1072' 3)'
      OnClick = N31Click
    end
    object N1: TMenuItem
      Caption = #1055#1086' '#1090#1086#1074#1072#1088#1072#1084', '#1082#1075' ('#1060#1088#1077#1096')'
      OnClick = N1Click
    end
    object N13: TMenuItem
      Caption = '-'
    end
    object N12: TMenuItem
      Caption = #1055#1086' '#1073#1088#1077#1085#1076#1072#1084' ('#1092#1086#1088#1084#1072' 1)'
      OnClick = N12Click
    end
    object N22: TMenuItem
      Caption = #1055#1086' '#1073#1088#1077#1085#1076#1072#1084' ('#1092#1086#1088#1084#1072' 2)'
      OnClick = N22Click
    end
  end
  object spSaleCompanyAddressPost: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'SaleCompanyAddressPost'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
        Value = Null
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@Company'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@ColnPrice'
        Attributes = [paNullable]
        DataType = ftString
        Size = 500
        Value = Null
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@TipData'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@ByDate'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 600
    Top = 432
  end
  object spSaleDateTovarAddressPost_1: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'spSaleDateTovarAddressPost_1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
        Value = ''
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@Company'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@ColnPrice'
        Attributes = [paNullable]
        DataType = ftString
        Size = 500
        Value = Null
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@TipData'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@ByDate'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 608
    Top = 264
  end
  object spSaleDateTovarAddressPost_Fresh: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'SaleTovarAddressPost_Fresh'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
        Value = ''
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
      end
      item
        Name = '@Company'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
      end
      item
        Name = '@ColnPrice'
        Attributes = [paNullable]
        DataType = ftString
        Size = 500
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@TipData'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
      end
      item
        Name = '@ByDate'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 608
    Top = 200
  end
end
