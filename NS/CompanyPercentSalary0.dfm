object fmCompanyPercentSalary: TfmCompanyPercentSalary
  Left = 75
  Top = 34
  Width = 871
  Height = 687
  Caption = #1055#1088#1086#1094#1077#1085#1090' '#1079#1072#1088#1087#1083#1072#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 863
    Height = 613
    Align = alClient
    DataSource = dsCompanyPercentSalary
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Width = 49
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 178
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 863
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 859
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 846
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 641
    Width = 863
    Height = 19
    Panels = <>
  end
  object quCompanyPercentSalary: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyNo,'
      '       Company.CompanyName,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=0)' +
        ' as ColnPriceNo0,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=1)' +
        ' as ColnPriceNo1,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=2)' +
        ' as ColnPriceNo2,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=3)' +
        ' as ColnPriceNo3,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=4)' +
        ' as ColnPriceNo4,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=5)' +
        ' as ColnPriceNo5,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=6)' +
        ' as ColnPriceNo6,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=7)' +
        ' as ColnPriceNo7,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=8)' +
        ' as ColnPriceNo8,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=9)' +
        ' as ColnPriceNo9,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=10' +
        ') as ColnPriceNo10,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=11' +
        ') as ColnPriceNo11,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=12' +
        ') as ColnPriceNo12,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=13' +
        ') as ColnPriceNo13,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=14' +
        ') as ColnPriceNo14,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=15' +
        ') as ColnPriceNo15,'
      
        '       (SELECT PercentSalary FROM CompanyPercentSalary WHERE Com' +
        'panyPercentSalary.CompanyNo=Company.CompanyNo and ColnPriceNo=16' +
        ') as ColnPriceNo16'
      ''
      ''
      'from Company'
      'order by Company.CompanyName')
    UpdateObject = UpdateSQL1
    Macros = <>
    Left = 240
    Top = 216
    object quCompanyPercentSalaryCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyPercentSalaryCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quCompanyPercentSalaryColnPriceNo0: TBCDField
      FieldName = 'ColnPriceNo0'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo1: TBCDField
      FieldName = 'ColnPriceNo1'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo2: TBCDField
      FieldName = 'ColnPriceNo2'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo3: TBCDField
      FieldName = 'ColnPriceNo3'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo4: TBCDField
      FieldName = 'ColnPriceNo4'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo5: TBCDField
      FieldName = 'ColnPriceNo5'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo6: TBCDField
      FieldName = 'ColnPriceNo6'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo7: TBCDField
      FieldName = 'ColnPriceNo7'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo8: TBCDField
      FieldName = 'ColnPriceNo8'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo9: TBCDField
      FieldName = 'ColnPriceNo9'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo10: TBCDField
      FieldName = 'ColnPriceNo10'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo11: TBCDField
      FieldName = 'ColnPriceNo11'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo12: TBCDField
      FieldName = 'ColnPriceNo12'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo13: TBCDField
      FieldName = 'ColnPriceNo13'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo14: TBCDField
      FieldName = 'ColnPriceNo14'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo15: TBCDField
      FieldName = 'ColnPriceNo15'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyPercentSalaryColnPriceNo16: TBCDField
      FieldName = 'ColnPriceNo16'
      OnChange = quCompanyPercentSalaryColnPriceNo0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsCompanyPercentSalary: TDataSource
    DataSet = quCompanyPercentSalary
    Left = 240
    Top = 272
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 112
    Top = 280
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
  object quUpdateCompanyPercentSalary: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from CompanyPercentSalary where CompanyNo=:Co' +
        'mpanyNo and ColnPriceNo=:ColnPriceNo)'
      ' begin'
      '   update CompanyPercentSalary'
      '    set PercentSalary=:PercentSalary'
      '   where CompanyNo=:CompanyNo and'
      '         ColnPriceNo=:ColnPriceNo'
      ' end'
      'else'
      ' begin'
      '  insert into CompanyPercentSalary'
      '   (CompanyNo,ColnPriceNo,PercentSalary)'
      '  values'
      '   (:CompanyNo,:ColnPriceNo,:PercentSalary)'
      ' end')
    Left = 240
    Top = 336
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ColnPriceNo'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'PercentSalary'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ColnPriceNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ColnPriceNo'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'PercentSalary'
        ParamType = ptInput
      end>
  end
  object UpdateSQL1: TUpdateSQL
    Left = 352
    Top = 312
  end
end
