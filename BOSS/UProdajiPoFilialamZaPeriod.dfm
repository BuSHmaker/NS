object fmProdajiPoFilialam_zaperiod: TfmProdajiPoFilialam_zaperiod
  Left = 36
  Top = 121
  Width = 963
  Height = 480
  Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1072#1084' '#1079#1072' '#1087#1077#1088#1080#1086#1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Gauge1: TGauge
    Left = 360
    Top = 368
    Width = 100
    Height = 100
    ForeColor = clBlue
    Progress = 0
    Visible = False
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 955
    Height = 39
    ButtonHeight = 36
    ButtonWidth = 69
    Caption = 'ToolBar1'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Images = dmDataModule.ImageList1
    ParentFont = False
    ShowCaptions = True
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 0
      Top = 0
      Width = 289
      Height = 36
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object CEPeriod: TComboEdit
        Left = 4
        Top = 13
        Width = 173
        Height = 21
        Glyph.Data = {
          76020000424D760200000000000036000000280000000C0000000C0000000100
          2000000000004002000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D40000000000C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400000000000000
          000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D4000000000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
          0000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400}
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = CEPeriodButtonClick
      end
      object SpinEdit1: TSpinEdit
        Left = 207
        Top = 12
        Width = 78
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 2007
        OnChange = SpinEdit1Change
      end
    end
    object GroupBox2: TGroupBox
      Left = 289
      Top = 0
      Width = 185
      Height = 36
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CEFilial: TComboEdit
        Left = 5
        Top = 12
        Width = 175
        Height = 21
        Glyph.Data = {
          76020000424D760200000000000036000000280000000C0000000C0000000100
          2000000000004002000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D40000000000C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400000000000000
          000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D4000000000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
          0000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400}
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = CEFilialButtonClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 474
      Top = 0
      Width = 185
      Height = 36
      Caption = #1042#1080#1076' '#1085#1072#1082#1083#1072#1076#1085#1086#1081':'
      TabOrder = 2
      object CEVidNakl: TComboEdit
        Left = 6
        Top = 12
        Width = 171
        Height = 21
        Glyph.Data = {
          76020000424D760200000000000036000000280000000C0000000C0000000100
          2000000000004002000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D40000000000C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400000000000000
          000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D4000000000000000000000000000000000000000000C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
          0000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
          D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400}
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = CEVidNaklButtonClick
      end
    end
    object ToolButton5: TToolButton
      Left = 659
      Top = 0
      Width = 9
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton1: TToolButton
      Left = 668
      Top = 0
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      ImageIndex = 1
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 737
      Top = 0
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 806
      Top = 0
      Width = 11
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 817
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton4Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 39
    Width = 955
    Height = 395
    Align = alClient
    DataSource = DataSource1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    ReadOnly = True
    SortLocal = True
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    UseMultiTitle = True
  end
  object CLBPeriod: TCheckListBox
    Left = 192
    Top = 136
    Width = 145
    Height = 161
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 13
    Items.Strings = (
      #1071#1085#1074#1072#1088#1100
      #1060#1077#1074#1088#1072#1083#1100
      #1052#1072#1088#1090
      #1040#1087#1088#1077#1083#1100
      #1052#1072#1081
      #1048#1102#1085#1100
      #1048#1102#1083#1100
      #1040#1074#1075#1091#1089#1090
      #1057#1077#1085#1090#1103#1073#1088#1100
      #1054#1082#1090#1103#1073#1088#1100
      #1053#1086#1103#1073#1088#1100
      #1044#1077#1082#1072#1073#1088#1100)
    ParentFont = False
    TabOrder = 2
    Visible = False
    OnExit = CLBPeriodExit
    OnKeyDown = CLBPeriodKeyDown
  end
  object CLBFilials: TCheckListBox
    Left = 400
    Top = 136
    Width = 153
    Height = 153
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 13
    ParentFont = False
    TabOrder = 3
    Visible = False
    OnExit = CLBFilialsExit
    OnKeyDown = CLBFilialsKeyDown
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 434
    Width = 955
    Height = 19
    Panels = <
      item
        Width = 1030
      end>
  end
  object CLBVidNakl: TCheckListBox
    Left = 728
    Top = 128
    Width = 153
    Height = 81
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 13
    ParentFont = False
    TabOrder = 5
    Visible = False
    OnExit = CLBVidNaklExit
    OnKeyDown = CLBVidNaklKeyDown
  end
  object Memo1: TMemo
    Left = 360
    Top = 328
    Width = 537
    Height = 89
    TabOrder = 6
    Visible = False
  end
  object QFilials: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * From Points'
      'where  pointname<>'#39#1041#1086#1089#1089#39)
    Macros = <>
    Left = 48
    Top = 112
  end
  object mdGridProdaji: TRxMemoryData
    FieldDefs = <>
    Left = 648
    Top = 104
  end
  object QDB: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Select DataBaseName, PointName From points where PointNo in  %PO' +
        ' and DataBaseName is not null')
    Macros = <
      item
        DataType = ftString
        Name = 'PO'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 632
    Top = 216
  end
  object DataSource1: TDataSource
    DataSet = mdGridProdaji
    Left = 568
    Top = 280
  end
  object QStructur: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      '--Drop Table  #Tmp'
      'Create table #Tmp  %Temp'
      'select * from #Tmp')
    Macros = <
      item
        DataType = ftString
        Name = 'Temp'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 400
    Top = 64
  end
  object QDelStructur: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Drop table #Tmp'
      'Select * From Users')
    Macros = <>
    Left = 512
    Top = 72
  end
  object spPrdaji: TStoredProc
    ObjectView = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ProdajiPoFilialsOnPeriod'
    Left = 240
    Top = 320
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
        Value = '02.02.2007'
      end
      item
        DataType = ftString
        Name = '@Filials'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spPrdajiTitle: TStringField
      FieldName = 'Title'
      FixedChar = True
      Size = 30
    end
    object spPrdajiBrend: TStringField
      FieldName = 'Brend'
      FixedChar = True
      Size = 100
    end
    object spPrdajiPlan_P: TBCDField
      FieldName = 'Plan_P'
      Precision = 18
      Size = 3
    end
    object spPrdajiFact_P: TBCDField
      FieldName = 'Fact_P'
      Precision = 18
      Size = 3
    end
    object spPrdajiPlan_T: TBCDField
      FieldName = 'Plan_T'
      Precision = 18
      Size = 3
    end
    object spPrdajiFact_T: TBCDField
      FieldName = 'Fact_T'
      Precision = 18
      Size = 3
    end
    object spPrdajiProdaj_all: TBCDField
      FieldName = 'Prodaj_all'
      Precision = 18
      Size = 3
    end
    object spPrdajiTochek_all: TBCDField
      FieldName = 'Tochek_all'
      Precision = 18
      Size = 3
    end
  end
  object QSTochki: TRxQuery
    DatabaseName = 'Base'
    Constrained = True
    SQL.Strings = (
      ' Create Table #Tmp'
      '             (Brend nvarchar(250),'
      '               Count  int) '
      ''
      ''
      '%SQL'
      ''
      ''
      ''
      'Select  Brend, Sum( Count) Count from #Tmp'
      'group by  Brend'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'SQL'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 96
    Top = 224
  end
  object QDrop: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Drop Table #Tmp'
      'Select *  From Points')
    Macros = <>
    Left = 128
    Top = 128
  end
end
