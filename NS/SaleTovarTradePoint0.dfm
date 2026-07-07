object fmSaleTovarTradePoint: TfmSaleTovarTradePoint
  Left = 120
  Top = 127
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084' '#1087#1086' '#1090#1086#1074#1072#1088#1072#1084
  ClientHeight = 817
  ClientWidth = 998
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 673
    Height = 751
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 0
    object Panel2: TPanel
      Left = 2
      Top = 19
      Width = 303
      Height = 730
      Align = alLeft
      TabOrder = 0
      object GroupBox5: TGroupBox
        Left = 1
        Top = 639
        Width = 301
        Height = 90
        Align = alBottom
        Caption = #1058#1080#1087
        TabOrder = 0
        object cbBigKassa: TCheckBox
          Left = 20
          Top = 59
          Width = 90
          Height = 21
          Caption = #1050#1040#1057#1057#1040
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
        object cbKassa: TCheckBox
          Left = 20
          Top = 20
          Width = 80
          Height = 21
          Caption = #1082#1072#1089#1089#1072
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object cbBank: TCheckBox
          Left = 20
          Top = 39
          Width = 90
          Height = 21
          Caption = #1041#1072#1085#1082
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
        end
      end
      object GroupBox6: TGroupBox
        Left = 1
        Top = 61
        Width = 301
        Height = 164
        Align = alTop
        Caption = #1060#1080#1083#1080#1072#1083#1099
        TabOrder = 1
        object CheckListBox1: TCheckListBox
          Left = 2
          Top = 19
          Width = 297
          Height = 143
          Align = alClient
          ItemHeight = 17
          TabOrder = 0
        end
        object clbPoints: TCheckListBox
          Left = 2
          Top = 19
          Width = 297
          Height = 143
          Align = alClient
          Enabled = False
          ItemHeight = 17
          TabOrder = 1
        end
      end
      object GroupBox7: TGroupBox
        Left = 1
        Top = 225
        Width = 301
        Height = 365
        Align = alClient
        Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
        TabOrder = 2
        object clbColnPrice: TCheckListBox
          Left = 2
          Top = 19
          Width = 297
          Height = 344
          Align = alClient
          ItemHeight = 17
          TabOrder = 0
          OnKeyDown = clbColnPriceKeyDown
        end
      end
      object GroupBox4: TGroupBox
        Left = 1
        Top = 1
        Width = 301
        Height = 60
        Align = alTop
        Caption = #1055#1077#1088#1080#1086#1076
        TabOrder = 3
        object Label1: TLabel
          Left = 10
          Top = 25
          Width = 9
          Height = 16
          Caption = #1089
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 148
          Top = 25
          Width = 19
          Height = 16
          Caption = #1087#1086
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DateTimePicker2: TDateTimePicker
          Left = 175
          Top = 20
          Width = 114
          Height = 24
          Date = 39115.000000000000000000
          Time = 39115.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object DateTimePicker1: TDateTimePicker
          Left = 24
          Top = 20
          Width = 114
          Height = 24
          Date = 42265.000000000000000000
          Time = 42265.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
      end
      object GroupBox12: TGroupBox
        Left = 1
        Top = 590
        Width = 301
        Height = 49
        Align = alBottom
        TabOrder = 4
        object cxChCBVidNaklR: TcxCheckComboBox
          Left = 2
          Top = 24
          Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
          Properties.Items = <>
          TabOrder = 0
          Width = 285
        end
      end
    end
    object Panel3: TPanel
      Left = 305
      Top = 19
      Width = 366
      Height = 730
      Align = alClient
      TabOrder = 1
      object GroupBox9: TGroupBox
        Left = 1
        Top = 225
        Width = 364
        Height = 504
        Align = alClient
        Caption = #1058#1055
        TabOrder = 0
        object clbSotrud: TCheckListBox
          Left = 2
          Top = 19
          Width = 360
          Height = 483
          Align = alClient
          HeaderColor = clMenuText
          HeaderBackgroundColor = clMoneyGreen
          ItemHeight = 17
          TabOrder = 0
          OnKeyDown = clbSotrudKeyDown
        end
      end
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 364
        Height = 224
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object GroupBox3: TGroupBox
          Left = 1
          Top = 1
          Width = 176
          Height = 70
          Caption = #1042#1099#1074#1086#1076#1080#1090#1100' '#1087#1088#1086#1076#1072#1078#1080' '#1087#1086' '
          TabOrder = 0
          object rbKol: TRadioButton
            Left = 20
            Top = 20
            Width = 139
            Height = 21
            Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1091
            TabOrder = 0
          end
          object rbSumma: TRadioButton
            Left = 20
            Top = 39
            Width = 139
            Height = 21
            Caption = #1057#1091#1084#1084#1077
            TabOrder = 1
          end
        end
        object GroupBox10: TGroupBox
          Left = 180
          Top = 1
          Width = 197
          Height = 70
          Caption = #1042#1099#1074#1086#1076#1080#1090#1100' '#1058#1058':'
          TabOrder = 1
          object rbAllTP: TRadioButton
            Left = 10
            Top = 20
            Width = 119
            Height = 21
            Caption = #1042#1089#1077
            TabOrder = 0
          end
          object rbSaleTP: TRadioButton
            Left = 10
            Top = 39
            Width = 159
            Height = 21
            Caption = #1058#1086#1083#1100#1082#1086' '#1089' '#1087#1088#1086#1076#1072#1078#1072#1084#1080
            TabOrder = 1
          end
        end
        object GroupBox11: TGroupBox
          Left = 4
          Top = 74
          Width = 176
          Height = 71
          Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
          TabOrder = 2
          object cbWorkTP: TCheckBox
            Left = 10
            Top = 20
            Width = 119
            Height = 21
            Caption = #1056#1072#1073#1086#1095#1080#1077
            TabOrder = 0
          end
          object cbNotWorkTP: TCheckBox
            Left = 10
            Top = 47
            Width = 119
            Height = 21
            Caption = #1053#1077' '#1088#1072#1073#1086#1095#1080#1077
            TabOrder = 1
          end
        end
        object GroupBox8: TGroupBox
          Left = 0
          Top = 154
          Width = 364
          Height = 70
          Align = alBottom
          Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1080
          TabOrder = 3
          object rbAllSotrud: TRadioButton
            Left = 20
            Top = 20
            Width = 139
            Height = 21
            Caption = #1042#1089#1077
            TabOrder = 0
            OnClick = rbAllSotrudClick
          end
          object rbSelectSotrud: TRadioButton
            Left = 20
            Top = 39
            Width = 139
            Height = 21
            Caption = #1042#1099#1073#1086#1088#1086#1095#1085#1086
            TabOrder = 1
            OnClick = rbSelectSotrudClick
          end
        end
        object GroupBox13: TGroupBox
          Left = 184
          Top = 74
          Width = 185
          Height = 71
          Caption = #1058#1086#1074#1072#1088#1099
          TabOrder = 4
          object rbAllTovar: TRadioButton
            Left = 10
            Top = 20
            Width = 119
            Height = 21
            Caption = #1042#1089#1077
            TabOrder = 0
          end
          object rbSaleTovar: TRadioButton
            Left = 10
            Top = 39
            Width = 159
            Height = 21
            Caption = #1058#1086#1083#1100#1082#1086' '#1089' '#1087#1088#1086#1076#1072#1078#1072#1084#1080
            TabOrder = 1
          end
        end
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 673
    Top = 35
    Width = 325
    Height = 751
    Align = alClient
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 19
      Width = 321
      Height = 730
      Align = alClient
      ItemHeight = 17
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 998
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
      ImageIndex = 22
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 786
    Width = 998
    Height = 31
    Align = alBottom
    TabOrder = 3
    object StatusBar2: TStatusBar
      Left = 1
      Top = 1
      Width = 199
      Height = 29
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
      Left = 200
      Top = 1
      Width = 797
      Height = 29
      Align = alRight
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 1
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
      'where %_where'
      'ORDER BY CompanyName')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 776
    Top = 136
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
    Left = 96
    Top = 360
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
      'FROM  VidNaklR'
      'ORDER BY VidNaklNo')
    Macros = <>
    Left = 96
    Top = 440
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select E.EmployeeNo, E.LastName'
      
        'from Sotrud S join PTP.dbo.Employee E on S.EmployeeNo = E.Employ' +
        'eeNo'
      'where %_where'
      ' %_union')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_union'
        ParamType = ptInput
      end>
    Left = 784
    Top = 232
    object quSotrudEmployeeNo: TIntegerField
      FieldName = 'EmployeeNo'
      Origin = 'BASE.Employee.EmployeeNo'
    end
    object quSotrudLastName: TStringField
      FieldName = 'LastName'
      Origin = 'BASE.Employee.LastName'
      FixedChar = True
      Size = 150
    end
  end
  object SaveDialogForExcel: TSaveDialog
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xlsx|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 784
    Top = 392
  end
  object spSaleTovarTradePoint: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'SaleTovarTradePointNS'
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
        Value = Null
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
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
        Name = '@AllPoint'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end
      item
        Name = '@WorkTp'
        Attributes = [paNullable]
        DataType = ftString
        Size = 5
        Value = Null
      end
      item
        Name = '@AllTovar'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Left = 784
    Top = 304
  end
end
