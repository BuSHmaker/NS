object fmSelectGroup: TfmSelectGroup
  Left = 381
  Top = 167
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  ClientHeight = 231
  ClientWidth = 703
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 0
    Top = 185
    Width = 703
    Height = 46
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 482
      Top = 11
      Width = 93
      Height = 31
      Caption = 'OK'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 581
      Top = 11
      Width = 92
      Height = 31
      Cancel = True
      Caption = #1054#1090#1084#1077#1085#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 346
    Height = 185
    Align = alLeft
    Caption = #1043#1088#1091#1087#1087#1099' '#1040#1075#1077#1085#1090#1086#1074':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object CLBGroups: TCheckListBox
      Left = 2
      Top = 18
      Width = 342
      Height = 165
      Align = alClient
      ItemHeight = 16
      TabOrder = 0
      OnKeyDown = CLBGroupsKeyDown
    end
  end
  object PageControl1: TPageControl
    Left = 345
    Top = 0
    Width = 355
    Height = 183
    ActivePage = TabSheet1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object TabSheet1: TTabSheet
      Caption = #1055#1086' '#1085#1077#1076#1077#1083#1103#1084
      object Label5: TLabel
        Left = 0
        Top = 30
        Width = 15
        Height = 16
        Caption = #1057':'
      end
      object Label6: TLabel
        Left = 167
        Top = 30
        Width = 25
        Height = 16
        Caption = #1055#1086':'
      end
      object DateTimePicker1: TDateTimePicker
        Left = 0
        Top = 49
        Width = 129
        Height = 24
        Date = 39450.394820740740000000
        Time = 39450.394820740740000000
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 167
        Top = 49
        Width = 149
        Height = 24
        Date = 39450.394937928240000000
        Time = 39450.394937928240000000
        TabOrder = 1
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1055#1086' '#1084#1077#1089#1103#1094#1072#1084
      ImageIndex = 1
      object Label3: TLabel
        Left = 0
        Top = 30
        Width = 15
        Height = 16
        Caption = #1057':'
      end
      object Label4: TLabel
        Left = 187
        Top = 30
        Width = 25
        Height = 16
        Caption = #1055#1086':'
      end
      object ComboBox3: TComboBox
        Left = 0
        Top = 49
        Width = 100
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 0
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
      end
      object ComboBox4: TComboBox
        Left = 177
        Top = 49
        Width = 100
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 1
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
      end
      object SpinEdit3: TSpinEdit
        Left = 98
        Top = 49
        Width = 71
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 2
        Value = 2008
      end
      object SpinEdit4: TSpinEdit
        Left = 276
        Top = 49
        Width = 70
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 3
        Value = 2008
      end
    end
    object TabSheet3: TTabSheet
      Caption = #1055#1086' '#1075#1086#1076#1072#1084
      ImageIndex = 2
      object Label1: TLabel
        Left = 39
        Top = 30
        Width = 15
        Height = 16
        Caption = #1057':'
      end
      object Label2: TLabel
        Left = 187
        Top = 30
        Width = 25
        Height = 16
        Caption = #1055#1086':'
      end
      object SpinEdit1: TSpinEdit
        Left = 39
        Top = 49
        Width = 100
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 0
        Value = 2007
      end
      object SpinEdit2: TSpinEdit
        Left = 187
        Top = 49
        Width = 100
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 2007
      end
    end
  end
  object qrGroups: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select  GroupSotrudNo, GroupSotrudName From GroupSotrud'
      '%Where'
      'order by GroupSotrudName')
    Macros = <
      item
        DataType = ftString
        Name = 'Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 8
    Top = 16
    object qrGroupsGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object qrGroupsGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39408.477736064800000000
    ReportOptions.LastChange = 39464.753662106480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '     If Memo.Text='#39#39' Then'
      '     Memo.Text:='#39'0,00'#39';'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 16
    Top = 144
    Datasets = <
      item
        DataSet = frxDBDataset_GroupsYear
        DataSetName = 'frxDBDataset_GroupsYear'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030' '#1056#1118#1056#1119'  '#1056#1111#1056#1109' '#1056#1110#1056#1109#1056#1169#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Top = 37.795300000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105 +
              #1057#8218#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 56.692949999999990000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 75.590600000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 94.488250000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 283.464750000000000000
          Top = 37.795300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 283.464750000000000000
          Top = 56.692949999999990000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 283.464750000000000000
          Top = 75.590600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 283.464750000000000000
          Top = 94.488250000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object DBCross1: TfrxDBCrossView
        Left = 7.559060000000000000
        Top = 154.960730000000000000
        Width = 884.410020000000000000
        Height = 22.677180000000000000
        ColumnLevels = 2
        DownThenAcross = False
        MaxWidth = 500
        RowLevels = 3
        ShowColumnTotal = False
        ShowRowTotal = False
        CellFields.Strings = (
          'PredMarkPlan')
        ColumnFields.Strings = (
          'DatePlan'
          'T1')
        DataSet = frxDBDataset_GroupsYear
        DataSetName = 'frxDBDataset_GroupsYear'
        RowFields.Strings = (
          'GroupAgent'
          'NameAgent'
          'NameNavuk')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D223131332220546F703D223438
          222057696474683D22353222204865696768743D2236382220416C6C6F774578
          7072657373696F6E733D2246616C73652220446973706C6179466F726D61742E
          446563696D616C536570617261746F723D222C2220446973706C6179466F726D
          61742E466F726D61745374723D2225322E32662220446973706C6179466F726D
          61742E4B696E643D22666B4E756D657269632220466F6E742E43686172736574
          3D22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D
          222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E537479
          6C653D223022204672616D652E5479703D2231352220476170583D2233222047
          6170593D2233222048416C69676E3D22686152696768742220506172656E7446
          6F6E743D2246616C736522205374796C653D2263656C6C222056416C69676E3D
          22766143656E7465722220546578743D22302C3030222F3E3C2F63656C6C6D65
          6D6F733E3C636F6C756D6E6D656D6F733E3C546672784D656D6F56696577204E
          616D653D2222205461673D2231303022204C6566743D223131332220546F703D
          223130222057696474683D22353222204865696768743D2231392220416C6C6F
          7745787072657373696F6E733D2246616C73652220466F6E742E436861727365
          743D22312220466F6E742E436F6C6F723D22302220466F6E742E486569676874
          3D222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E5374
          796C653D223122204672616D652E5479703D2231352220476170583D22332220
          476170593D2233222048416C69676E3D22686143656E7465722220506172656E
          74466F6E743D2246616C736522205374796C653D22636F6C756D6E222056416C
          69676E3D22766143656E7465722220546578743D22222F3E3C546672784D656D
          6F56696577204E616D653D2222205461673D2231303122204C6566743D223131
          332220546F703D223239222057696474683D22353222204865696768743D2231
          392220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E74
          2E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E74
          2E4865696768743D222D31312220466F6E742E4E616D653D22417269616C2220
          466F6E742E5374796C653D223122204672616D652E5479703D22313522204761
          70583D22332220476170593D2233222048416C69676E3D22686143656E746572
          2220506172656E74466F6E743D2246616C736522205374796C653D22636F6C75
          6D6E222056416C69676E3D22766143656E7465722220546578743D22222F3E3C
          2F636F6C756D6E6D656D6F733E3C636F6C756D6E746F74616C6D656D6F733E3C
          546672784D656D6F56696577204E616D653D2222205461673D2233303022204C
          6566743D223330362220546F703D223130222057696474683D22383122204865
          696768743D223434222056697369626C653D2246616C73652220416C6C6F7745
          787072657373696F6E733D2246616C73652220466F6E742E436861727365743D
          22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D22
          2D31332220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C
          653D223122204672616D652E5479703D2231352220476170583D223322204761
          70593D2233222048416C69676E3D22686143656E7465722220506172656E7446
          6F6E743D2246616C736522205374796C653D22636F6C6772616E64222056416C
          69676E3D22766143656E7465722220546578743D224772616E6420546F74616C
          222F3E3C546672784D656D6F56696577204E616D653D2222205461673D223330
          3122204C6566743D223236372220546F703D223332222057696474683D223339
          22204865696768743D223232222056697369626C653D2246616C73652220416C
          6C6F7745787072657373696F6E733D2246616C73652220466F6E742E43686172
          7365743D22312220466F6E742E436F6C6F723D22302220466F6E742E48656967
          68743D222D31332220466F6E742E4E616D653D22417269616C2220466F6E742E
          5374796C653D223122204672616D652E5479703D2231352220476170583D2233
          2220476170593D2233222048416C69676E3D22686143656E7465722220506172
          656E74466F6E743D2246616C736522205374796C653D22636F6C746F74616C22
          2056416C69676E3D22766143656E7465722220546578743D22546F74616C222F
          3E3C2F636F6C756D6E746F74616C6D656D6F733E3C726F776D656D6F733E3C54
          6672784D656D6F56696577204E616D653D2222205461673D2232303022204C65
          66743D2231302220546F703D223438222057696474683D223139222048656967
          68743D2236382220416C6C6F7745787072657373696F6E733D2246616C736522
          20466F6E742E436861727365743D22312220466F6E742E436F6C6F723D223022
          20466F6E742E4865696768743D222D31312220466F6E742E4E616D653D224172
          69616C2220466F6E742E5374796C653D223122204672616D652E5479703D2231
          352220476170583D22332220476170593D2233222048416C69676E3D22686143
          656E7465722220506172656E74466F6E743D2246616C73652220526F74617469
          6F6E3D2232373022205374796C653D22726F77222056416C69676E3D22766143
          656E7465722220546578743D22222F3E3C546672784D656D6F56696577204E61
          6D653D2222205461673D2232303122204C6566743D2232392220546F703D2234
          38222057696474683D22313922204865696768743D2236382220416C6C6F7745
          787072657373696F6E733D2246616C73652220466F6E742E436861727365743D
          22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D22
          2D31312220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C
          653D223122204672616D652E5479703D2231352220476170583D223322204761
          70593D2233222048416C69676E3D22686143656E7465722220506172656E7446
          6F6E743D2246616C73652220526F746174696F6E3D2232373022205374796C65
          3D22726F77222056416C69676E3D22766143656E7465722220546578743D2222
          2F3E3C546672784D656D6F56696577204E616D653D2222205461673D22323032
          22204C6566743D2234382220546F703D223438222057696474683D2236352220
          4865696768743D2236382220416C6C6F7745787072657373696F6E733D224661
          6C73652220466F6E742E436861727365743D22312220466F6E742E436F6C6F72
          3D22302220466F6E742E4865696768743D222D31312220466F6E742E4E616D65
          3D22417269616C2220466F6E742E5374796C653D223022204672616D652E5479
          703D2231352220476170583D22332220476170593D22332220506172656E7446
          6F6E743D2246616C736522205374796C653D22726F77222056416C69676E3D22
          766143656E7465722220546578743D22222F3E3C2F726F776D656D6F733E3C72
          6F77746F74616C6D656D6F733E3C546672784D656D6F56696577204E616D653D
          2222205461673D2234303022204C6566743D2231302220546F703D2231323022
          2057696474683D2232333522204865696768743D223232222056697369626C65
          3D2246616C73652220416C6C6F7745787072657373696F6E733D2246616C7365
          2220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D2230
          2220466F6E742E4865696768743D222D31332220466F6E742E4E616D653D2241
          7269616C2220466F6E742E5374796C653D223122204672616D652E5479703D22
          31352220476170583D22332220476170593D2233222048416C69676E3D226861
          43656E7465722220506172656E74466F6E743D2246616C736522205374796C65
          3D22726F776772616E64222056416C69676E3D22766143656E74657222205465
          78743D224772616E6420546F74616C222F3E3C546672784D656D6F5669657720
          4E616D653D2222205461673D2234303122204C6566743D2238382220546F703D
          223736222057696474683D2231353722204865696768743D2232322220566973
          69626C653D2246616C73652220416C6C6F7745787072657373696F6E733D2246
          616C73652220466F6E742E436861727365743D22312220466F6E742E436F6C6F
          723D22302220466F6E742E4865696768743D222D31332220466F6E742E4E616D
          653D22417269616C2220466F6E742E5374796C653D223122204672616D652E54
          79703D2231352220476170583D22332220476170593D2233222048416C69676E
          3D22686143656E7465722220506172656E74466F6E743D2246616C7365222053
          74796C653D22726F77746F74616C222056416C69676E3D22766143656E746572
          2220546578743D22546F74616C222F3E3C546672784D656D6F56696577204E61
          6D653D2222205461673D2234303222204C6566743D223136352220546F703D22
          3736222057696474683D22383022204865696768743D22323222205669736962
          6C653D2246616C73652220416C6C6F7745787072657373696F6E733D2246616C
          73652220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D
          22302220466F6E742E4865696768743D222D31332220466F6E742E4E616D653D
          22417269616C2220466F6E742E5374796C653D223122204672616D652E547970
          3D2231352220476170583D22332220476170593D2233222048416C69676E3D22
          686143656E7465722220506172656E74466F6E743D2246616C73652220537479
          6C653D22726F77746F74616C222056416C69676E3D22766143656E7465722220
          546578743D22546F74616C222F3E3C2F726F77746F74616C6D656D6F733E3C63
          656C6C66756E6374696F6E733E3C6974656D20312F3E3C2F63656C6C66756E63
          74696F6E733E3C636F6C756D6E736F72743E3C6974656D20302F3E3C6974656D
          20302F3E3C2F636F6C756D6E736F72743E3C726F77736F72743E3C6974656D20
          322F3E3C6974656D20302F3E3C6974656D20322F3E3C2F726F77736F72743E3C
          2F63726F73733E}
      end
    end
  end
  object frxDBDataset_GroupsYear: TfrxDBDataset
    UserName = 'frxDBDataset_GroupsYear'
    CloseDataSource = False
    DataSet = mdYear
    Left = 56
    Top = 80
  end
  object spPrint: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrintMatrixNavukTP2'
    Left = 56
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateStart'
        ParamType = ptInput
        Value = '01.11.2007'
      end
      item
        DataType = ftDateTime
        Name = '@DateStop'
        ParamType = ptInput
        Value = '14.01.2008'
      end
      item
        DataType = ftInteger
        Name = '@State'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(10)'
      end>
    object spPrintDatePlan: TDateTimeField
      FieldName = 'DatePlan'
    end
    object spPrintGroupAgent: TStringField
      FieldName = 'GroupAgent'
      FixedChar = True
      Size = 100
    end
    object spPrintNameAgent: TStringField
      FieldName = 'NameAgent'
      FixedChar = True
      Size = 150
    end
    object spPrintNameNavuk: TStringField
      FieldName = 'NameNavuk'
      FixedChar = True
      Size = 255
    end
    object spPrintCurrMarkPlan: TBCDField
      FieldName = 'CurrMarkPlan'
      Precision = 18
      Size = 2
    end
    object spPrintCurrMarkFact: TBCDField
      FieldName = 'CurrMarkFact'
      Precision = 18
      Size = 2
    end
  end
  object mdYear: TRxMemoryData
    FieldDefs = <
      item
        Name = 'DatePlan'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'GroupAgent'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'NameAgent'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'NameNavuk'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'T1'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PredMarkPlan'
        DataType = ftFloat
      end>
    Left = 336
    Top = 88
    object mdYearDatePlan: TStringField
      FieldName = 'DatePlan'
      Size = 10
    end
    object mdYearGroupAgent: TStringField
      FieldName = 'GroupAgent'
      Size = 150
    end
    object mdYearNameAgent: TStringField
      FieldName = 'NameAgent'
      Size = 100
    end
    object mdYearNameNavuk: TStringField
      FieldName = 'NameNavuk'
      Size = 150
    end
    object mdYearT1: TStringField
      FieldName = 'T1'
    end
    object mdYearPredMarkPlan: TFloatField
      FieldName = 'PredMarkPlan'
      DisplayFormat = '0.00#.##'
    end
  end
  object mdMonth: TRxMemoryData
    FieldDefs = <
      item
        Name = 'DatePlan'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'GroupAgent'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'NameAgent'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'NameNavuk'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'T1'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PredMarkPlan'
        DataType = ftFloat
      end>
    Left = 288
    Top = 88
    object mdMonthDatePlan: TStringField
      FieldName = 'DatePlan'
      Size = 50
    end
    object mdMonthGroupAgent: TStringField
      FieldName = 'GroupAgent'
      Size = 150
    end
    object mdMonthNameAgent: TStringField
      FieldName = 'NameAgent'
      Size = 100
    end
    object mdMonthNameNavuk: TStringField
      FieldName = 'NameNavuk'
      Size = 150
    end
    object mdMonthT1: TStringField
      FieldName = 'T1'
    end
    object mdMonthPredMarkPlan: TFloatField
      DisplayWidth = 3
      FieldName = 'PredMarkPlan'
      DisplayFormat = '0.00#.##'
      currency = True
    end
  end
  object frxDBDataset_GroupsMonth: TfrxDBDataset
    UserName = 'frxDBDataset_GroupsMonth'
    CloseDataSource = False
    DataSet = mdMonth
    Left = 192
    Top = 80
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39412.517149398110000000
    ReportOptions.LastChange = 39464.755664317130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '  If Memo.Text='#39' '#39' Then'
      '     Memo.Text:='#39'0,00'#39';'
      ''
      'end;'
      ''
      'procedure DBCross1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 64
    Top = 144
    Datasets = <
      item
        DataSet = frxDBDataset_GroupsMonth
        DataSetName = 'frxDBDataset_GroupsMonth'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030' '#1056#1118#1056#1119'  '#1056#1111#1056#1109' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Top = 37.795300000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105 +
              #1057#8218#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 56.692949999999990000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 75.590600000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 94.488250000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 283.464750000000000000
          Top = 37.795300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 283.464750000000000000
          Top = 56.692949999999990000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 283.464750000000000000
          Top = 75.590600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 283.464750000000000000
          Top = 94.488250000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object DBCross1: TfrxDBCrossView
        Left = 3.779530000000000000
        Top = 162.519790000000000000
        Width = 1043.150280000000000000
        Height = 18.897650000000000000
        ColumnLevels = 2
        DownThenAcross = False
        MaxWidth = 500
        RowLevels = 3
        ShowColumnTotal = False
        ShowRowTotal = False
        CellFields.Strings = (
          'PredMarkPlan')
        ColumnFields.Strings = (
          'DatePlan'
          'T1')
        DataSet = frxDBDataset_GroupsMonth
        DataSetName = 'frxDBDataset_GroupsMonth'
        RowFields.Strings = (
          'GroupAgent'
          'NameAgent'
          'NameNavuk')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D223131332220546F703D223438
          222057696474683D22353222204865696768743D2236342220416C6C6F774578
          7072657373696F6E733D2246616C73652220446973706C6179466F726D61742E
          446563696D616C536570617261746F723D222C2220446973706C6179466F726D
          61742E466F726D61745374723D2225322E32662220446973706C6179466F726D
          61742E4B696E643D22666B4E756D657269632220466F6E742E43686172736574
          3D22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D
          222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E537479
          6C653D223022204672616D652E5479703D2231352220476170583D2233222047
          6170593D2233222048416C69676E3D22686152696768742220506172656E7446
          6F6E743D2246616C736522205374796C653D2263656C6C222056416C69676E3D
          22766143656E7465722220546578743D22302C3030222F3E3C2F63656C6C6D65
          6D6F733E3C636F6C756D6E6D656D6F733E3C546672784D656D6F56696577204E
          616D653D2222205461673D2231303022204C6566743D223131332220546F703D
          223130222057696474683D22353222204865696768743D2231392220416C6C6F
          7745787072657373696F6E733D2246616C73652220466F6E742E436861727365
          743D22312220466F6E742E436F6C6F723D22302220466F6E742E486569676874
          3D222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E5374
          796C653D223122204672616D652E5479703D2231352220476170583D22332220
          476170593D2233222048416C69676E3D22686143656E7465722220506172656E
          74466F6E743D2246616C736522205374796C653D22636F6C756D6E222056416C
          69676E3D22766143656E7465722220546578743D22222F3E3C546672784D656D
          6F56696577204E616D653D2222205461673D2231303122204C6566743D223131
          332220546F703D223239222057696474683D22353222204865696768743D2231
          392220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E74
          2E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E74
          2E4865696768743D222D31312220466F6E742E4E616D653D22417269616C2220
          466F6E742E5374796C653D223122204672616D652E5479703D22313522204761
          70583D22332220476170593D2233222048416C69676E3D22686143656E746572
          2220506172656E74466F6E743D2246616C736522205374796C653D22636F6C75
          6D6E222056416C69676E3D22766143656E7465722220546578743D22222F3E3C
          2F636F6C756D6E6D656D6F733E3C636F6C756D6E746F74616C6D656D6F733E3C
          546672784D656D6F56696577204E616D653D2222205461673D2233303022204C
          6566743D223330362220546F703D223130222057696474683D22383122204865
          696768743D223434222056697369626C653D2246616C73652220416C6C6F7745
          787072657373696F6E733D2246616C73652220466F6E742E436861727365743D
          22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D22
          2D31332220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C
          653D223122204672616D652E5479703D2231352220476170583D223322204761
          70593D2233222048416C69676E3D22686143656E7465722220506172656E7446
          6F6E743D2246616C736522205374796C653D22636F6C6772616E64222056416C
          69676E3D22766143656E7465722220546578743D224772616E6420546F74616C
          222F3E3C546672784D656D6F56696577204E616D653D2222205461673D223330
          3122204C6566743D22302220546F703D2230222057696474683D223022204865
          696768743D2230222056697369626C653D2246616C73652220416C6C6F774578
          7072657373696F6E733D2246616C73652220466F6E742E436861727365743D22
          312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D
          31332220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C65
          3D223122204672616D652E5479703D2231352220476170583D22332220476170
          593D2233222048416C69676E3D22686143656E7465722220506172656E74466F
          6E743D2246616C736522205374796C653D22636F6C746F74616C222056416C69
          676E3D22766143656E7465722220546578743D22546F74616C222F3E3C2F636F
          6C756D6E746F74616C6D656D6F733E3C726F776D656D6F733E3C546672784D65
          6D6F56696577204E616D653D2222205461673D2232303022204C6566743D2231
          302220546F703D223438222057696474683D22313922204865696768743D2236
          342220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E74
          2E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E74
          2E4865696768743D222D31312220466F6E742E4E616D653D22417269616C2220
          466F6E742E5374796C653D223022204672616D652E5479703D22313522204761
          70583D22332220476170593D2233222048416C69676E3D22686143656E746572
          2220506172656E74466F6E743D2246616C73652220526F746174696F6E3D2239
          3022205374796C653D22726F77222056416C69676E3D22766143656E74657222
          20546578743D22222F3E3C546672784D656D6F56696577204E616D653D222220
          5461673D2232303122204C6566743D2232392220546F703D2234382220576964
          74683D22313922204865696768743D2236342220416C6C6F7745787072657373
          696F6E733D2246616C73652220466F6E742E436861727365743D22312220466F
          6E742E436F6C6F723D22302220466F6E742E4865696768743D222D3131222046
          6F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D22302220
          4672616D652E5479703D2231352220476170583D22332220476170593D223322
          2048416C69676E3D22686143656E7465722220506172656E74466F6E743D2246
          616C73652220526F746174696F6E3D22393022205374796C653D22726F772220
          56416C69676E3D22766143656E7465722220546578743D22222F3E3C54667278
          4D656D6F56696577204E616D653D2222205461673D2232303222204C6566743D
          2234382220546F703D223438222057696474683D22363522204865696768743D
          2236342220416C6C6F7745787072657373696F6E733D2246616C73652220466F
          6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F
          6E742E4865696768743D222D31312220466F6E742E4E616D653D22417269616C
          2220466F6E742E5374796C653D223022204672616D652E5479703D2231352220
          476170583D22332220476170593D22332220506172656E74466F6E743D224661
          6C736522205374796C653D22726F77222056416C69676E3D22766143656E7465
          722220546578743D22222F3E3C2F726F776D656D6F733E3C726F77746F74616C
          6D656D6F733E3C546672784D656D6F56696577204E616D653D2222205461673D
          2234303022204C6566743D2231302220546F703D223736222057696474683D22
          32333522204865696768743D223232222056697369626C653D2246616C736522
          20416C6C6F7745787072657373696F6E733D2246616C73652220466F6E742E43
          6861727365743D22312220466F6E742E436F6C6F723D22302220466F6E742E48
          65696768743D222D31332220466F6E742E4E616D653D22417269616C2220466F
          6E742E5374796C653D223122204672616D652E5479703D223135222047617058
          3D22332220476170593D2233222048416C69676E3D22686143656E7465722220
          506172656E74466F6E743D2246616C736522205374796C653D22726F77677261
          6E64222056416C69676E3D22766143656E7465722220546578743D224772616E
          6420546F74616C222F3E3C546672784D656D6F56696577204E616D653D222220
          5461673D2234303122204C6566743D2238382220546F703D2239382220576964
          74683D2231353722204865696768743D223232222056697369626C653D224661
          6C73652220416C6C6F7745787072657373696F6E733D2246616C73652220466F
          6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F
          6E742E4865696768743D222D31332220466F6E742E4E616D653D22417269616C
          2220466F6E742E5374796C653D223122204672616D652E5479703D2231352220
          476170583D22332220476170593D2233222048416C69676E3D22686143656E74
          65722220506172656E74466F6E743D2246616C736522205374796C653D22726F
          77746F74616C222056416C69676E3D22766143656E7465722220546578743D22
          546F74616C222F3E3C546672784D656D6F56696577204E616D653D2222205461
          673D2234303222204C6566743D223136352220546F703D223736222057696474
          683D22383022204865696768743D223232222056697369626C653D2246616C73
          652220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E74
          2E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E74
          2E4865696768743D222D31332220466F6E742E4E616D653D22417269616C2220
          466F6E742E5374796C653D223122204672616D652E5479703D22313522204761
          70583D22332220476170593D2233222048416C69676E3D22686143656E746572
          2220506172656E74466F6E743D2246616C736522205374796C653D22726F7774
          6F74616C222056416C69676E3D22766143656E7465722220546578743D22546F
          74616C222F3E3C2F726F77746F74616C6D656D6F733E3C63656C6C66756E6374
          696F6E733E3C6974656D20302F3E3C2F63656C6C66756E6374696F6E733E3C63
          6F6C756D6E736F72743E3C6974656D20322F3E3C6974656D20302F3E3C2F636F
          6C756D6E736F72743E3C726F77736F72743E3C6974656D20322F3E3C6974656D
          20302F3E3C6974656D20322F3E3C2F726F77736F72743E3C2F63726F73733E}
      end
    end
  end
  object mdWeek: TRxMemoryData
    FieldDefs = <
      item
        Name = 'DatePlan'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'GroupAgent'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'NameAgent'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'NameNavuk'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'T1'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PredMarkPlan'
        DataType = ftFloat
      end>
    Left = 384
    Top = 88
    object mdWeekDatePlan: TStringField
      FieldName = 'DatePlan'
      Size = 50
    end
    object mdWeekGroupAgent: TStringField
      FieldName = 'GroupAgent'
      Size = 150
    end
    object mdWeekNameAgent: TStringField
      FieldName = 'NameAgent'
      Size = 100
    end
    object mdWeekNameNavuk: TStringField
      FieldName = 'NameNavuk'
      Size = 500
    end
    object mdWeekT1: TStringField
      FieldName = 'T1'
    end
    object mdWeekPredMarkPlan: TFloatField
      FieldName = 'PredMarkPlan'
      DisplayFormat = '0.00#.##'
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39414.483002963000000000
    ReportOptions.LastChange = 39464.720229386580000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '    If Memo.Text = '#39#39' Then'
      '     Memo.Text:='#39'0.00'#39';'
      ''
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 128
    Top = 144
    Datasets = <
      item
        DataSet = dsWeek
        DataSetName = 'dsWeek'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030' '#1056#1118#1056#1119'  '#1056#1111#1056#1109' '#1056#1029#1056#181#1056#1169#1056#181#1056#187#1057#1039#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Top = 37.795300000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105 +
              #1057#8218#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 56.692949999999990000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 75.590600000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109 +
              #1056#1030')')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 94.488250000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 283.464750000000000000
          Top = 37.795300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 283.464750000000000000
          Top = 56.692949999999990000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 283.464750000000000000
          Top = 75.590600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 283.464750000000000000
          Top = 94.488250000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object DBCross1: TfrxDBCrossView
        Left = 3.779530000000000000
        Top = 151.181200000000000000
        Width = 1039.370750000000000000
        Height = 128.504020000000000000
        ColumnLevels = 2
        DownThenAcross = False
        MaxWidth = 500
        RowLevels = 3
        ShowColumnTotal = False
        ShowRowTotal = False
        CellFields.Strings = (
          'PredMarkPlan')
        ColumnFields.Strings = (
          'DatePlan'
          'T1')
        DataSet = dsWeek
        DataSetName = 'dsWeek'
        RowFields.Strings = (
          'GroupAgent'
          'NameAgent'
          'NameNavuk')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D223131332220546F703D223831
          222057696474683D22323722204865696768743D2236382220416C6C6F774578
          7072657373696F6E733D2246616C73652220446973706C6179466F726D61742E
          446563696D616C536570617261746F723D222C2220446973706C6179466F726D
          61742E466F726D61745374723D2225322E32662220446973706C6179466F726D
          61742E4B696E643D22666B4E756D657269632220466F6E742E43686172736574
          3D22312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D
          222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E537479
          6C653D223022204672616D652E5479703D2231352220476170583D2233222047
          6170593D2233222048416C69676E3D22686152696768742220506172656E7446
          6F6E743D2246616C736522205374796C653D2263656C6C222056416C69676E3D
          22766143656E7465722220546578743D22302C3030222F3E3C2F63656C6C6D65
          6D6F733E3C636F6C756D6E6D656D6F733E3C546672784D656D6F56696577204E
          616D653D2222205461673D2231303022204C6566743D223131332220546F703D
          223130222057696474683D22323722204865696768743D2235322220416C6C6F
          7745787072657373696F6E733D2246616C73652220466F6E742E436861727365
          743D22312220466F6E742E436F6C6F723D22302220466F6E742E486569676874
          3D222D31312220466F6E742E4E616D653D22417269616C2220466F6E742E5374
          796C653D223122204672616D652E5479703D2231352220476170583D22332220
          476170593D2233222048416C69676E3D22686143656E7465722220506172656E
          74466F6E743D2246616C73652220526F746174696F6E3D22393022205374796C
          653D22636F6C756D6E222056416C69676E3D22766143656E7465722220546578
          743D22222F3E3C546672784D656D6F56696577204E616D653D2222205461673D
          2231303122204C6566743D223131332220546F703D223632222057696474683D
          22323722204865696768743D2231392220416C6C6F7745787072657373696F6E
          733D2246616C73652220466F6E742E436861727365743D22312220466F6E742E
          436F6C6F723D22302220466F6E742E4865696768743D222D31312220466F6E74
          2E4E616D653D22417269616C2220466F6E742E5374796C653D22312220467261
          6D652E5479703D2231352220476170583D22332220476170593D223322204841
          6C69676E3D22686143656E7465722220506172656E74466F6E743D2246616C73
          6522205374796C653D22636F6C756D6E222056416C69676E3D22766143656E74
          65722220546578743D22222F3E3C2F636F6C756D6E6D656D6F733E3C636F6C75
          6D6E746F74616C6D656D6F733E3C546672784D656D6F56696577204E616D653D
          2222205461673D2233303022204C6566743D223134302220546F703D22313022
          2057696474683D22383122204865696768743D223731222056697369626C653D
          2246616C73652220416C6C6F7745787072657373696F6E733D2246616C736522
          20466F6E742E436861727365743D22312220466F6E742E436F6C6F723D223022
          20466F6E742E4865696768743D222D31332220466F6E742E4E616D653D224172
          69616C2220466F6E742E5374796C653D223122204672616D652E5479703D2231
          352220476170583D22332220476170593D2233222048416C69676E3D22686143
          656E7465722220506172656E74466F6E743D2246616C736522205374796C653D
          22636F6C6772616E64222056416C69676E3D22766143656E7465722220546578
          743D224772616E6420546F74616C222F3E3C546672784D656D6F56696577204E
          616D653D2222205461673D2233303122204C6566743D22302220546F703D2230
          222057696474683D223022204865696768743D2230222056697369626C653D22
          46616C73652220416C6C6F7745787072657373696F6E733D2246616C73652220
          466F6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220
          466F6E742E4865696768743D222D31332220466F6E742E4E616D653D22417269
          616C2220466F6E742E5374796C653D223122204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268614365
          6E7465722220506172656E74466F6E743D2246616C736522205374796C653D22
          636F6C746F74616C222056416C69676E3D22766143656E746572222054657874
          3D22546F74616C222F3E3C2F636F6C756D6E746F74616C6D656D6F733E3C726F
          776D656D6F733E3C546672784D656D6F56696577204E616D653D222220546167
          3D2232303022204C6566743D2231302220546F703D223831222057696474683D
          22313922204865696768743D2236382220416C6C6F7745787072657373696F6E
          733D2246616C73652220466F6E742E436861727365743D22312220466F6E742E
          436F6C6F723D22302220466F6E742E4865696768743D222D31312220466F6E74
          2E4E616D653D22417269616C2220466F6E742E5374796C653D22312220467261
          6D652E5479703D2231352220476170583D22332220476170593D223322204841
          6C69676E3D22686143656E7465722220506172656E74466F6E743D2246616C73
          652220526F746174696F6E3D22393022205374796C653D22726F77222056416C
          69676E3D22766143656E7465722220546578743D22222F3E3C546672784D656D
          6F56696577204E616D653D2222205461673D2232303122204C6566743D223239
          2220546F703D223831222057696474683D22313922204865696768743D223638
          2220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E742E
          436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E742E
          4865696768743D222D31312220466F6E742E4E616D653D22417269616C222046
          6F6E742E5374796C653D223122204672616D652E5479703D2231352220476170
          583D22332220476170593D2233222048416C69676E3D22686143656E74657222
          20506172656E74466F6E743D2246616C73652220526F746174696F6E3D223930
          22205374796C653D22726F77222056416C69676E3D22766143656E7465722220
          546578743D22222F3E3C546672784D656D6F56696577204E616D653D22222054
          61673D2232303222204C6566743D2234382220546F703D223831222057696474
          683D22363522204865696768743D2236382220416C6C6F774578707265737369
          6F6E733D2246616C73652220466F6E742E436861727365743D22312220466F6E
          742E436F6C6F723D22302220466F6E742E4865696768743D222D31312220466F
          6E742E4E616D653D22417269616C2220466F6E742E5374796C653D2230222046
          72616D652E5479703D2231352220476170583D22332220476170593D22332220
          506172656E74466F6E743D2246616C736522205374796C653D22726F77222056
          416C69676E3D22766143656E7465722220546578743D22222F3E3C2F726F776D
          656D6F733E3C726F77746F74616C6D656D6F733E3C546672784D656D6F566965
          77204E616D653D2222205461673D2234303022204C6566743D2231302220546F
          703D223736222057696474683D2232333522204865696768743D223232222056
          697369626C653D2246616C73652220416C6C6F7745787072657373696F6E733D
          2246616C73652220466F6E742E436861727365743D22312220466F6E742E436F
          6C6F723D22302220466F6E742E4865696768743D222D31332220466F6E742E4E
          616D653D22417269616C2220466F6E742E5374796C653D223122204672616D65
          2E5479703D2231352220476170583D22332220476170593D2233222048416C69
          676E3D22686143656E7465722220506172656E74466F6E743D2246616C736522
          205374796C653D22726F776772616E64222056416C69676E3D22766143656E74
          65722220546578743D224772616E6420546F74616C222F3E3C546672784D656D
          6F56696577204E616D653D2222205461673D2234303122204C6566743D223022
          20546F703D2230222057696474683D223022204865696768743D223022205669
          7369626C653D2246616C73652220416C6C6F7745787072657373696F6E733D22
          46616C73652220466F6E742E436861727365743D22312220466F6E742E436F6C
          6F723D22302220466F6E742E4865696768743D222D31332220466F6E742E4E61
          6D653D22417269616C2220466F6E742E5374796C653D223122204672616D652E
          5479703D2231352220476170583D22332220476170593D2233222048416C6967
          6E3D22686143656E7465722220506172656E74466F6E743D2246616C73652220
          5374796C653D22726F77746F74616C222056416C69676E3D22766143656E7465
          722220546578743D22546F74616C222F3E3C546672784D656D6F56696577204E
          616D653D2222205461673D2234303222204C6566743D22302220546F703D2230
          222057696474683D223022204865696768743D2230222056697369626C653D22
          46616C73652220416C6C6F7745787072657373696F6E733D2246616C73652220
          466F6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220
          466F6E742E4865696768743D222D31332220466F6E742E4E616D653D22417269
          616C2220466F6E742E5374796C653D223122204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268614365
          6E7465722220506172656E74466F6E743D2246616C736522205374796C653D22
          726F77746F74616C222056416C69676E3D22766143656E746572222054657874
          3D22546F74616C222F3E3C2F726F77746F74616C6D656D6F733E3C63656C6C66
          756E6374696F6E733E3C6974656D20342F3E3C2F63656C6C66756E6374696F6E
          733E3C636F6C756D6E736F72743E3C6974656D20322F3E3C6974656D20302F3E
          3C2F636F6C756D6E736F72743E3C726F77736F72743E3C6974656D20322F3E3C
          6974656D20302F3E3C6974656D20322F3E3C2F726F77736F72743E3C2F63726F
          73733E}
      end
    end
  end
  object dsWeek: TfrxDBDataset
    UserName = 'dsWeek'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DatePlan=DatePlan'
      'GroupAgent=GroupAgent'
      'NameAgent=NameAgent'
      'NameNavuk=NameNavuk'
      'T1=T1'
      'PredMarkPlan=PredMarkPlan')
    DataSet = mdWeek
    Left = 128
    Top = 32
  end
  object mdWork: TRxMemoryData
    FieldDefs = <>
    Left = 484
    Top = 96
    object mdWorkDatePlan: TStringField
      FieldName = 'DatePlan'
      Size = 50
    end
    object mdWorkGroupAgent: TStringField
      FieldName = 'GroupAgent'
      Size = 150
    end
    object mdWorkNameAgent: TStringField
      FieldName = 'NameAgent'
      Size = 100
    end
    object mdWorkNameNavuk: TStringField
      FieldName = 'NameNavuk'
      Size = 150
    end
    object mdWorkT1: TStringField
      FieldName = 'T1'
    end
    object mdWorkPredMarkPlan: TFloatField
      FieldName = 'PredMarkPlan'
      DisplayFormat = '0.00#.##'
    end
  end
end
