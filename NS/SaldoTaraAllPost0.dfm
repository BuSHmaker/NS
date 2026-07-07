object fmSaldoTaraAllPost: TfmSaldoTaraAllPost
  Left = 159
  Top = 193
  Width = 724
  Height = 447
  Caption = #1057#1072#1083#1100#1076#1086' '#1087#1086' '#1090#1072#1088#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 716
    Height = 35
    ButtonHeight = 33
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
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
      ImageIndex = 0
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 64
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 356
    Height = 379
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 2
      Top = 18
      Width = 352
      Height = 60
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 16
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
        Left = 167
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
      object DateTimePicker1: TDateTimePicker
        Left = 30
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 197
        Top = 20
        Width = 129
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
    end
    object GroupBox2: TGroupBox
      Left = 2
      Top = 78
      Width = 352
      Height = 100
      Align = alTop
      Caption = #1058#1080#1087' '#1090#1072#1088#1099
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object cbReturn: TCheckBox
        Left = 20
        Top = 30
        Width = 119
        Height = 20
        Caption = #1042#1086#1079#1074#1088#1072#1090#1085#1072#1103
        TabOrder = 0
      end
      object cbSale: TCheckBox
        Left = 20
        Top = 59
        Width = 119
        Height = 21
        Caption = #1055#1088#1086#1076#1072#1078#1085#1072#1103
        TabOrder = 1
      end
    end
    object GroupBox3: TGroupBox
      Left = 2
      Top = 189
      Width = 352
      Height = 188
      Align = alBottom
      Caption = #1055#1086#1082#1072#1079#1099#1074#1072#1090#1100' '#1074' '#1086#1090#1095#1077#1090#1077
      TabOrder = 2
      object cbSaldoBegin: TCheckBox
        Left = 20
        Top = 30
        Width = 188
        Height = 20
        Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1085#1072#1095#1072#1083#1086
        TabOrder = 0
      end
      object cbMotion: TCheckBox
        Left = 20
        Top = 59
        Width = 188
        Height = 21
        Caption = #1044#1074#1080#1078#1077#1085#1080#1077' '#1079#1072' '#1087#1077#1088#1080#1086#1076
        TabOrder = 1
      end
      object cbSaldoEnd: TCheckBox
        Left = 20
        Top = 89
        Width = 168
        Height = 21
        Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1082#1086#1085#1077#1094
        Checked = True
        Enabled = False
        State = cbChecked
        TabOrder = 2
      end
      object cbSaldoNotZero: TCheckBox
        Left = 39
        Top = 128
        Width = 169
        Height = 41
        Caption = #1043#1076#1077' '#1082#1086#1085#1077#1095#1085#1086#1077' '#1089#1072#1083#1100#1076#1086' '#1085#1077' '#1088#1072#1074#1085#1086' '#1085#1091#1083#1102
        TabOrder = 3
        WordWrap = True
      end
    end
  end
  object GroupBox5: TGroupBox
    Left = 356
    Top = 35
    Width = 360
    Height = 379
    Align = alClient
    Caption = #1058#1072#1088#1072
    TabOrder = 2
    object DBGridEh1: TDBGridEh
      Left = 2
      Top = 18
      Width = 356
      Height = 359
      Align = alClient
      DataSource = dsTara
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'TaraNo'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1050#1086#1076
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -15
          Title.Font.Name = 'MS Sans Serif'
          Title.Font.Style = []
          Width = 43
        end
        item
          EditButtons = <>
          FieldName = 'NameTara'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -15
          Title.Font.Name = 'MS Sans Serif'
          Title.Font.Style = []
          Width = 227
        end
        item
          EditButtons = <>
          FieldName = 'CheckTara'
          Footers = <>
          Title.Caption = ' '
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -15
          Title.Font.Name = 'MS Sans Serif'
          Title.Font.Style = []
          Width = 41
        end>
    end
  end
  object quTara: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TaraNo, NameTara,'
      
        '          Case TipTaraNo WHEN 3 THEN CONVERT(bit,1) ELSE CONVERT' +
        '(bit,0) End CheckTara'
      'from Tara'
      'order by TipTaraNo')
    UpdateObject = UpdateSQL1
    Macros = <>
    Left = 368
    Top = 136
    object quTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraCheckTara: TBooleanField
      FieldName = 'CheckTara'
    end
  end
  object dsTara: TDataSource
    DataSet = quTara
    Left = 368
    Top = 192
  end
  object UpdateSQL1: TUpdateSQL
    Left = 376
    Top = 256
  end
  object PopupMenu1: TPopupMenu
    Left = 248
    Top = 192
    object N1: TMenuItem
      Caption = #1055#1086' '#1082#1083#1080#1077#1085#1090#1072#1084
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1055#1086' '#1072#1076#1088#1077#1089#1072#1084' '#1082#1083#1080#1077#1085#1090#1086#1074
      OnClick = N2Click
    end
  end
  object spTaraFullSaldo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TaraFullSaldo_AllPosts2'
    Left = 480
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@TipTara'
        ParamType = ptInput
        Value = '00'
      end
      item
        DataType = ftString
        Name = '@Tara'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftBoolean
        Name = '@SaldoBegin'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftBoolean
        Name = '@SaldoEnd'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftBoolean
        Name = '@Motion'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftBoolean
        Name = '@OnlyNotZeroSaldoEnd'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42830.434155752310000000
    ReportOptions.LastChange = 42831.427102303240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 488
    Top = 304
    Datasets = <
      item
        DataSet = frxDBTaraFullSaldo
        DataSetName = 'frxDBTaraFullSaldo'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 3.000000000000000000
      RightMargin = 3.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object DBCross1: TfrxDBCrossView
        Width = 94.488250000000000000
        Height = 18.897650000000000000
        ColumnLevels = 2
        DownThenAcross = False
        MaxWidth = 400
        RowLevels = 2
        ShowColumnTotal = False
        CellFields.Strings = (
          'Kol')
        ColumnFields.Strings = (
          'ColumnName'
          'NameTara')
        DataSet = frxDBTaraFullSaldo
        DataSetName = 'frxDBTaraFullSaldo'
        RowFields.Strings = (
          'PostName'
          'Address')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D223133342220546F703D223830
          222057696474683D22373622204865696768743D2231392220416C6C6F774578
          7072657373696F6E733D2246616C73652220466F6E742E436861727365743D22
          312220466F6E742E436F6C6F723D222D31363737373230382220466F6E742E48
          65696768743D222D31312220466F6E742E4E616D653D22417269616C2220466F
          6E742E5374796C653D223022204672616D652E5479703D223135222047617058
          3D22332220476170593D2233222048416C69676E3D2268615269676874222050
          6172656E74466F6E743D2246616C736522205374796C653D2263656C6C222056
          416C69676E3D22766143656E7465722220546578743D2230222F3E3C2F63656C
          6C6D656D6F733E3C636F6C756D6E6D656D6F733E3C546672784D656D6F566965
          77204E616D653D2222205461673D2231303022204C6566743D22313334222054
          6F703D223130222057696474683D22373622204865696768743D223139222041
          6C6C6F7745787072657373696F6E733D2246616C73652220466F6E742E436861
          727365743D22312220466F6E742E436F6C6F723D222D31363737373230382220
          466F6E742E4865696768743D222D31312220466F6E742E4E616D653D22417269
          616C2220466F6E742E5374796C653D223122204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268614365
          6E7465722220506172656E74466F6E743D2246616C736522205374796C653D22
          636F6C756D6E222056416C69676E3D22766143656E7465722220546578743D22
          222F3E3C546672784D656D6F56696577204E616D653D2222205461673D223130
          3122204C6566743D223133342220546F703D223239222057696474683D223736
          22204865696768743D2235312220416C6C6F7745787072657373696F6E733D22
          46616C73652220466F6E742E436861727365743D22312220466F6E742E436F6C
          6F723D222D31363737373230382220466F6E742E4865696768743D222D392220
          466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D223122
          204672616D652E5479703D2231352220476170583D22332220476170593D2233
          222048416C69676E3D22686143656E7465722220506172656E74466F6E743D22
          46616C73652220526F746174696F6E3D22393022205374796C653D22636F6C75
          6D6E222056416C69676E3D22766143656E7465722220546578743D22222F3E3C
          2F636F6C756D6E6D656D6F733E3C636F6C756D6E746F74616C6D656D6F733E3C
          546672784D656D6F56696577204E616D653D2222205461673D2233303022204C
          6566743D223134332220546F703D223130222057696474683D22383122204865
          696768743D223737222056697369626C653D2246616C73652220416C6C6F7745
          787072657373696F6E733D2246616C73652220436F6C6F723D22313530303038
          30342220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D
          222D31363737373230382220466F6E742E4865696768743D222D31332220466F
          6E742E4E616D653D22417269616C2220466F6E742E5374796C653D2231222046
          72616D652E5479703D2231352220476170583D22332220476170593D22332220
          48416C69676E3D22686143656E7465722220506172656E74466F6E743D224661
          6C736522205374796C653D22636F6C6772616E64222056416C69676E3D227661
          43656E7465722220546578743D224772616E6420546F74616C222F3E3C546672
          784D656D6F56696577204E616D653D2222205461673D2233303122204C656674
          3D223134392220546F703D223332222057696474683D22333822204865696768
          743D223232222056697369626C653D2246616C73652220416C6C6F7745787072
          657373696F6E733D2246616C73652220436F6C6F723D22313537393033323022
          20466F6E742E436861727365743D22312220466F6E742E436F6C6F723D222D31
          363737373230382220466F6E742E4865696768743D222D31332220466F6E742E
          4E616D653D22417269616C2220466F6E742E5374796C653D223122204672616D
          652E5479703D2231352220476170583D22332220476170593D2233222048416C
          69676E3D22686143656E7465722220506172656E74466F6E743D2246616C7365
          22205374796C653D22636F6C746F74616C222056416C69676E3D22766143656E
          7465722220546578743D22546F74616C222F3E3C2F636F6C756D6E746F74616C
          6D656D6F733E3C726F776D656D6F733E3C546672784D656D6F56696577204E61
          6D653D2222205461673D2232303022204C6566743D2231302220546F703D2238
          30222057696474683D22353922204865696768743D2233382220416C6C6F7745
          787072657373696F6E733D2246616C73652220466F6E742E436861727365743D
          22312220466F6E742E436F6C6F723D222D31363737373230382220466F6E742E
          4865696768743D222D31312220466F6E742E4E616D653D22417269616C222046
          6F6E742E5374796C653D223122204672616D652E5479703D2231352220476170
          583D22332220476170593D22332220506172656E74466F6E743D2246616C7365
          22205374796C653D22726F77222056416C69676E3D22766143656E7465722220
          546578743D22222F3E3C546672784D656D6F56696577204E616D653D22222054
          61673D2232303122204C6566743D2236392220546F703D223830222057696474
          683D22363522204865696768743D2231392220416C6C6F774578707265737369
          6F6E733D2246616C73652220466F6E742E436861727365743D22312220466F6E
          742E436F6C6F723D22302220466F6E742E4865696768743D222D392220466F6E
          742E4E616D653D22417269616C2220466F6E742E5374796C653D223022204672
          616D652E5479703D2231352220476170583D22332220476170593D2233222050
          6172656E74466F6E743D2246616C736522205374796C653D22726F7722205641
          6C69676E3D22766143656E7465722220546578743D22222F3E3C2F726F776D65
          6D6F733E3C726F77746F74616C6D656D6F733E3C546672784D656D6F56696577
          204E616D653D2222205461673D2234303022204C6566743D2231302220546F70
          3D22313138222057696474683D2231323422204865696768743D223232222041
          6C6C6F7745787072657373696F6E733D2246616C73652220436F6C6F723D2231
          353030303830342220466F6E742E436861727365743D22312220466F6E742E43
          6F6C6F723D222D31363737373230382220466F6E742E4865696768743D222D31
          332220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D
          223122204672616D652E5479703D2231352220476170583D2233222047617059
          3D2233222048416C69676E3D22686143656E7465722220506172656E74466F6E
          743D2246616C736522205374796C653D22726F776772616E64222056416C6967
          6E3D22766143656E7465722220546578743D22D098D182D0BED0B3D0BE222F3E
          3C546672784D656D6F56696577204E616D653D2222205461673D223430312220
          4C6566743D2236392220546F703D223939222057696474683D22363522204865
          696768743D2231392220416C6C6F7745787072657373696F6E733D2246616C73
          652220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D22
          302220466F6E742E4865696768743D222D31312220466F6E742E4E616D653D22
          417269616C2220466F6E742E5374796C653D223122204672616D652E5479703D
          2231352220476170583D22332220476170593D2233222048416C69676E3D2268
          6143656E7465722220506172656E74466F6E743D2246616C736522205374796C
          653D22726F77746F74616C222056416C69676E3D22766143656E746572222054
          6578743D22D09FD0BE20D0BAD0BBD0B8D0B5D0BDD182D183222F3E3C2F726F77
          746F74616C6D656D6F733E3C63656C6C66756E6374696F6E733E3C6974656D20
          312F3E3C2F63656C6C66756E6374696F6E733E3C636F6C756D6E736F72743E3C
          6974656D20302F3E3C6974656D20302F3E3C2F636F6C756D6E736F72743E3C72
          6F77736F72743E3C6974656D20302F3E3C6974656D20302F3E3C2F726F77736F
          72743E3C2F63726F73733E}
      end
    end
  end
  object frxDBTaraFullSaldo: TfrxDBDataset
    UserName = 'frxDBTaraFullSaldo'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PostName=PostName'
      'Address=Address'
      'ColumnName=ColumnName'
      'NameTara=NameTara'
      'Kol=Kol')
    DataSource = dsTaraFullSaldo
    Left = 488
    Top = 240
  end
  object dsTaraFullSaldo: TDataSource
    DataSet = spTaraFullSaldo
    Left = 480
    Top = 184
  end
end
