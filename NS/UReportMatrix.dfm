object fmReportMatrix: TfmReportMatrix
  Left = 467
  Top = 277
  Width = 267
  Height = 394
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
    Top = 0
    Width = 318
    Height = 385
    TabOrder = 0
    object DateTimePicker1: TDateTimePicker
      Left = 10
      Top = 30
      Width = 119
      Height = 24
      Date = 39176.613556342590000000
      Time = 39176.613556342590000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object DateTimePicker2: TDateTimePicker
      Left = 167
      Top = 30
      Width = 120
      Height = 24
      Date = 39176.613634456020000000
      Time = 39176.613634456020000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object RadioGroup1: TRadioGroup
      Left = 14
      Top = 59
      Width = 294
      Height = 102
      TabOrder = 2
    end
    object Button1: TButton
      Left = 28
      Top = 108
      Width = 267
      Height = 31
      Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1040#1075#1077#1085#1090#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = Button1Click
    end
    object RadioButton1: TRadioButton
      Left = 20
      Top = 79
      Width = 178
      Height = 21
      Caption = #1055#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      TabStop = True
    end
    object RadioGroup2: TRadioGroup
      Left = 16
      Top = 167
      Width = 292
      Height = 126
      TabOrder = 5
    end
    object RadioButton2: TRadioButton
      Left = 25
      Top = 187
      Width = 208
      Height = 21
      Caption = #1055#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1072#1075#1077#1085#1090#1072#1084
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object RadioGroup3: TRadioGroup
      Left = 17
      Top = 292
      Width = 288
      Height = 86
      TabOrder = 7
    end
    object Button2: TButton
      Left = 27
      Top = 342
      Width = 267
      Height = 31
      Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1040#1075#1077#1085#1090#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = Button2Click
    end
    object RadioButton3: TRadioButton
      Left = 23
      Top = 314
      Width = 267
      Height = 21
      Caption = #1055#1086' '#1076#1072#1090#1077' '#1080' '#1072#1075#1077#1085#1090#1091
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object CheckBoxGroup: TCheckListBox
      Left = 20
      Top = 210
      Width = 277
      Height = 73
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 16
      ParentFont = False
      TabOrder = 10
      OnKeyDown = CheckBoxGroupKeyDown
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 394
    Width = 316
    Height = 50
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 53
      Top = 14
      Width = 92
      Height = 30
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
      Left = 167
      Top = 14
      Width = 100
      Height = 30
      Cancel = True
      Caption = #1047#1072#1082#1088#1099#1090#1100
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
  object frxReport1: TfrxReport
    Version = '3.20'
    DataSet = fmOrderM.frxDBDataset1
    DataSetName = 'frxDBDataset1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39167.731348969900000000
    ReportOptions.LastChange = 39440.449010428240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Cross1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '    If Memo.Text = '#39#39' Then'
      '       memo.Text:='#39'0,00'#39';'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 40
    Top = 64
    Datasets = <
      item
        DataSet = frxDBSetRep1
        DataSetName = 'frxDBSetRep1'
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
        Height = 166.299320000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Width = 1046.929810000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 30.236240000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1110#1056#1105#1056#1109#1056#1029)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 52.913420000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#164#1056#152#1056#1115' '#1056#1118#1056#1106)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 60.472480000000000000
          Top = 52.913420000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[FIO]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 79.370129999999900000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#181)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 98.267780000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Top = 117.165430000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 136.063080000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 302.362400000000000000
          Top = 79.370129999999900000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 302.362400000000000000
          Top = 98.267779999999900000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Top = 117.165430000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 302.362400000000000000
          Top = 136.063080000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 374.173470000000000000
          Top = 75.590599999999900000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 419.527830000000000000
          Top = 75.590599999999900000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DataM]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 377.953000000000000000
          Top = 136.063080000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034' '#1057#1027#1057#1107#1056#1111#1056#181#1057#1026#1056#1030#1056#176#1056#8470#1056#183#1056#181#1057#1026#1056#176)
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = 548.031850000000000000
          Top = 151.181200000000000000
          Width = 158.740260000000000000
          Frame.Typ = [ftTop]
        end
      end
      object DBCross1: TfrxDBCrossView
        Left = 3.779530000000000000
        Top = 253.228510000000000000
        Width = 1043.150280000000000000
        Height = 249.448980000000000000
        DownThenAcross = False
        RepeatHeaders = False
        RowLevels = 2
        ShowColumnTotal = False
        ShowRowTotal = False
        OnPrintCell = 'DBCross1OnPrintCell'
        CellFields.Strings = (
          'Mark')
        ColumnFields.Strings = (
          'NameNavuk')
        DataSet = frxDBSetRep1
        DataSetName = 'frxDBSetRep1'
        RowFields.Strings = (
          'Name'
          'address')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D223130322220546F703D223835
          222057696474683D22333222204865696768743D2232322220416C6C6F774578
          7072657373696F6E733D2246616C73652220446973706C6179466F726D61742E
          446563696D616C536570617261746F723D222C2220446973706C6179466F726D
          61742E466F726D61745374723D2225322E3232662220446973706C6179466F72
          6D61742E4B696E643D22666B4E756D657269632220466F6E742E436861727365
          743D22312220466F6E742E436F6C6F723D222D31363737373230382220466F6E
          742E4865696768743D222D31332220466F6E742E4E616D653D22417269616C22
          20466F6E742E5374796C653D223022204672616D652E5479703D223135222047
          6170583D22332220476170593D22332220506172656E74466F6E743D2246616C
          736522205374796C653D2263656C6C222056416C69676E3D22766143656E7465
          722220546578743D22302C3030222F3E3C2F63656C6C6D656D6F733E3C636F6C
          756D6E6D656D6F733E3C546672784D656D6F56696577204E616D653D22222054
          61673D2231303022204C6566743D223130322220546F703D2231302220576964
          74683D22333222204865696768743D2237352220416C6C6F7745787072657373
          696F6E733D2246616C73652220466F6E742E436861727365743D223230342220
          466F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D313222
          20466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D2231
          22204672616D652E5479703D2231352220476170583D22332220476170593D22
          332220506172656E74466F6E743D2246616C73652220526F746174696F6E3D22
          393022205374796C653D22636F6C756D6E222056416C69676E3D22766143656E
          7465722220546578743D22222F3E3C2F636F6C756D6E6D656D6F733E3C636F6C
          756D6E746F74616C6D656D6F733E3C546672784D656D6F56696577204E616D65
          3D2222205461673D2233303022204C6566743D223138362220546F703D223130
          222057696474683D22383122204865696768743D223232222056697369626C65
          3D2246616C73652220416C6C6F7745787072657373696F6E733D2246616C7365
          2220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D2230
          2220466F6E742E4865696768743D222D31332220466F6E742E4E616D653D2241
          7269616C2220466F6E742E5374796C653D223122204672616D652E5479703D22
          31352220476170583D22332220476170593D2233222048416C69676E3D226861
          43656E7465722220506172656E74466F6E743D2246616C736522205374796C65
          3D22636F6C6772616E64222056416C69676E3D22766143656E74657222205465
          78743D224772616E6420546F74616C222F3E3C2F636F6C756D6E746F74616C6D
          656D6F733E3C726F776D656D6F733E3C546672784D656D6F56696577204E616D
          653D2222205461673D2232303022204C6566743D2231302220546F703D223835
          222057696474683D22333922204865696768743D2232322220416C6C6F774578
          7072657373696F6E733D2246616C73652220466F6E742E436861727365743D22
          312220466F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D
          31322220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C65
          3D223122204672616D652E5479703D2231352220476170583D22332220476170
          593D22332220506172656E74466F6E743D2246616C736522205374796C653D22
          726F77222056416C69676E3D22766143656E7465722220546578743D22222F3E
          3C546672784D656D6F56696577204E616D653D2222205461673D223230312220
          4C6566743D2234392220546F703D223835222057696474683D22353322204865
          696768743D2232322220416C6C6F7745787072657373696F6E733D2246616C73
          652220466F6E742E436861727365743D22312220466F6E742E436F6C6F723D22
          302220466F6E742E4865696768743D222D31322220466F6E742E4E616D653D22
          417269616C2220466F6E742E5374796C653D223122204672616D652E5479703D
          2231352220476170583D22332220476170593D22332220506172656E74466F6E
          743D2246616C736522205374796C653D22726F77222056416C69676E3D227661
          43656E7465722220546578743D22222F3E3C2F726F776D656D6F733E3C726F77
          746F74616C6D656D6F733E3C546672784D656D6F56696577204E616D653D2222
          205461673D2234303022204C6566743D2231302220546F703D22393022205769
          6474683D22383122204865696768743D223232222056697369626C653D224661
          6C73652220416C6C6F7745787072657373696F6E733D2246616C73652220466F
          6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F
          6E742E4865696768743D222D31332220466F6E742E4E616D653D22417269616C
          2220466F6E742E5374796C653D223122204672616D652E5479703D2231352220
          476170583D22332220476170593D2233222048416C69676E3D22686143656E74
          65722220506172656E74466F6E743D2246616C736522205374796C653D22726F
          776772616E64222056416C69676E3D22766143656E7465722220546578743D22
          4772616E6420546F74616C222F3E3C546672784D656D6F56696577204E616D65
          3D2222205461673D2234303122204C6566743D2234312220546F703D22393022
          2057696474683D22333922204865696768743D223232222056697369626C653D
          2246616C73652220416C6C6F7745787072657373696F6E733D2246616C736522
          20466F6E742E436861727365743D22312220466F6E742E436F6C6F723D223022
          20466F6E742E4865696768743D222D31332220466F6E742E4E616D653D224172
          69616C2220466F6E742E5374796C653D223122204672616D652E5479703D2231
          352220476170583D22332220476170593D2233222048416C69676E3D22686143
          656E7465722220506172656E74466F6E743D2246616C736522205374796C653D
          22726F77746F74616C222056416C69676E3D22766143656E7465722220546578
          743D22546F74616C222F3E3C2F726F77746F74616C6D656D6F733E3C63656C6C
          66756E6374696F6E733E3C6974656D20312F3E3C2F63656C6C66756E6374696F
          6E733E3C636F6C756D6E736F72743E3C6974656D20322F3E3C2F636F6C756D6E
          736F72743E3C726F77736F72743E3C6974656D20322F3E3C6974656D20322F3E
          3C2F726F77736F72743E3C2F63726F73733E}
      end
    end
  end
  object frxDBSetRep1: TfrxDBDataset
    UserName = 'frxDBSetRep1'
    CloseDataSource = False
    DataSet = QRep1
    Left = 104
    Top = 96
  end
  object frxCrossObject1: TfrxCrossObject
    Left = 192
    Top = 72
  end
  object QRep1: TRxQuery
    ObjectView = True
    DatabaseName = 'Base'
    SQL.Strings = (
      '%Drop'
      ''
      'Create Table  #Tmp'
      '             (Name nvarchar(100),'
      '              address nvarchar(100),'
      '              NameNavuk nvarchar(100),'
      '              Mark decimal(18,3)'
      '               ) '
      'Insert Into #Tmp(Name,address,NameNavuk,Mark)'
      
        'Select P.Name, AP.address,TP.NameNavuk, Avg(Convert(float,(MN.Ma' +
        'rk)) )Mark'
      'From matrixnavuk as MN, '
      '     Post as P,'
      '     AddressPost as AP,'
      '     NavukiTP as TP'
      ''
      'Where  (MN.matrixNo in (Select MatrixNo From Matrix '
      '       where (datematrix>=:DateBegin) and'
      '              (datematrix<=:DateEnd) and'
      '               (SotrudNo=:Sotrud))) and'
      '       (P.PostNo=MN.PostNo) and'
      '       (AP.addressNo=MN.AddressNo) and'
      '        (AP.PostNo=MN.PostNo) and'
      '       (TP.NavukNo=Mn.navukNo)  and'
      '       (MN.Mark>0) '
      
        'group by   P.Name, AP.address,TP.NameNavuk , TP.OrderNo --,MN.Ma' +
        'rk'
      'order by TP.OrderNo'
      ''
      'Insert Into #Tmp(Name,address,NameNavuk,Mark)'
      
        'Select P.Name, AP.address,TP.NameNavuk, Avg(Convert(float,(MN.Ma' +
        'rk)) )Mark'
      'From matrixnavuk as MN, '
      '     Post as P,'
      '     AddressPost as AP,'
      '     NavukiTP as TP'
      ''
      'Where  (MN.matrixNo in (Select MatrixNo From Matrix '
      '       where (datematrix>=:DateBegin) and'
      '              (datematrix<=:DateEnd) and'
      '               (SotrudNo=:Sotrud))) and'
      '       (P.PostNo=MN.PostNo) and'
      '       (AP.addressNo=MN.AddressNo) and'
      '        (AP.PostNo=MN.PostNo) and'
      '       (TP.NavukNo=Mn.navukNo) and  '
      '        TP.NameNavuk not in (Select NameNavuk From #Tmp)'
      
        'group by   P.Name, AP.address,TP.NameNavuk , TP.OrderNo --,MN.Ma' +
        'rk'
      'order by TP.OrderNo'
      'Select Name,address,NameNavuk,Mark From #Tmp'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Drop'
        ParamType = ptInput
        Value = ''
      end>
    Left = 136
    Top = 152
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '03.04.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '03.04.2007'
      end
      item
        DataType = ftInteger
        Name = 'Sotrud'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Sotrud'
        ParamType = ptInput
      end>
    object QRep1Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 200
    end
    object QRep1address: TStringField
      FieldName = 'address'
      FixedChar = True
      Size = 200
    end
    object QRep1NameNavuk: TStringField
      FieldName = 'NameNavuk'
      FixedChar = True
      Size = 200
    end
    object QRep1Mark: TBCDField
      FieldName = 'Mark'
      Precision = 18
      Size = 3
    end
  end
  object QRep3: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      '%Drop'
      ' Create Table #Tmp3'
      '             (SotrudNo int,'
      '              SotrudName nvarchar(100),'
      '              DateMatrix smalldatetime,'
      '              NameNavuk nvarchar(100),'
      '              Mark decimal(18,3)'
      '               )'
      
        'Insert into #Tmp3(SotrudNo,SotrudName,DateMatrix,NameNavuk,Mark ' +
        ')'
      'Select M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk,'
      '         AVG(convert(float,MN.Mark))Mark '
      
        ' from MatrixNavuk as MN,Matrix as M, Sotrud as S, NavukiTP as NT' +
        'P'
      ' Where (MN.MatrixNo=M.MatrixNo) and'
      '       (s.SotrudName = :NameAgent) and'
      '       (S.SotrudNo=M.SotrudNo) and'
      '       (NTP.NavukNo=MN.NavukNo)  and'
      '       (M.DateMatrix>=:DateBegin) and'
      '       (M.DateMatrix<=:DateEnd) and'
      '        (MN.Mark > 0)'
      'group by M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk, NTP.OrderNo'
      'order by  NTP.OrderNo  --,  M.DateMatrix '
      ''
      
        'Insert into #Tmp3(SotrudNo,SotrudName,DateMatrix,NameNavuk,Mark ' +
        ')'
      'Select M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk,'
      '         AVG(convert(float,MN.Mark))Mark '
      
        ' from MatrixNavuk as MN,Matrix as M, Sotrud as S, NavukiTP as NT' +
        'P'
      ' Where (MN.MatrixNo=M.MatrixNo) and'
      '       (s.SotrudName = :NameAgent) and'
      '       (S.SotrudNo=M.SotrudNo) and'
      '       (NTP.NavukNo=MN.NavukNo)  and'
      '       (M.DateMatrix>=:DateBegin) and'
      '       (M.DateMatrix<=:DateEnd) and'
      '        NTP.NameNavuk not in (Select NameNavuk from #Tmp3)'
      'group by M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk, NTP.OrderNo'
      'order by  NTP.OrderNo  '
      ''
      'Select SotrudNo,SotrudName,DateMatrix,NameNavuk,Mark from #Tmp3')
    Macros = <
      item
        DataType = ftString
        Name = 'Drop'
        ParamType = ptInput
        Value = ''
      end>
    Left = 72
    Top = 216
    ParamData = <
      item
        DataType = ftString
        Name = 'NameAgent'
        ParamType = ptInput
        Value = 'gterterterte'
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'NameAgent'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object QRep3SotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object QRep3SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 200
    end
    object QRep3DateMatrix: TDateTimeField
      FieldName = 'DateMatrix'
    end
    object QRep3NameNavuk: TStringField
      FieldName = 'NameNavuk'
      FixedChar = True
      Size = 200
    end
    object QRep3Mark: TBCDField
      FieldName = 'Mark'
      Precision = 18
      Size = 3
    end
  end
  object frxDBSetRep3: TfrxDBDataset
    UserName = 'frxDBSetRep3'
    CloseDataSource = False
    DataSet = QRep3
    Left = 168
    Top = 96
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39174.689062025500000000
    ReportOptions.LastChange = 39427.752993391200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '      If Memo.Text = '#39#39' Then'
      '       memo.Text:='#39'0,00'#39';'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 117
    Top = 40
    Datasets = <
      item
        DataSet = frxDBSetRep1
        DataSetName = 'frxDBSetRep1'
      end
      item
        DataSet = frxDBSetRep3
        DataSetName = 'frxDBSetRep3'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 200.315090000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Top = 30.236240000000000000
          Width = 336.378170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1110#1056#1105#1056#1109#1056#1029'__________________________________')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 49.133889999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034':')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 94.488250000000000000
          Top = 49.133889999999990000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1118#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1056#8470' '#1056#176#1056#1110#1056#181#1056#1029#1057#8218)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Top = 75.590600000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#164#1056#152#1056#1115)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 98.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8224#1056#181#1056#1029#1056#1108#1056#1105)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Top = 120.944960000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#181)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 139.842610000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Top = 158.740260000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 3.779530000000000000
          Top = 177.637910000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 306.141930000000000000
          Top = 120.944960000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 306.141930000000000000
          Top = 139.842610000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 306.141930000000000000
          Top = 158.740260000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 306.141930000000000000
          Top = 177.637910000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 49.133890000000000000
          Top = 75.590600000000000000
          Width = 665.197280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[FIO]')
          ParentFont = False
        end
      end
      object DBCross1: TfrxDBCrossView
        Top = 260.787570000000000000
        Width = 718.110700000000000000
        Height = 377.953000000000000000
        DownThenAcross = False
        ShowColumnTotal = False
        ShowRowTotal = False
        OnPrintCell = 'DBCross1OnPrintCell'
        CellFields.Strings = (
          'Mark')
        ColumnFields.Strings = (
          'DateMatrix')
        DataSet = frxDBSetRep3
        DataSetName = 'frxDBSetRep3'
        RowFields.Strings = (
          'NameNavuk')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D2237382220546F703D22333222
          2057696474683D22373522204865696768743D2232322220416C6C6F77457870
          72657373696F6E733D2246616C73652220446973706C6179466F726D61742E44
          6563696D616C536570617261746F723D222C2220446973706C6179466F726D61
          742E466F726D61745374723D2225322E3232662220446973706C6179466F726D
          61742E4B696E643D22666B4E756D6572696322204672616D652E5479703D2231
          352220476170583D22332220476170593D2233222048416C69676E3D22686152
          6967687422205374796C653D2263656C6C222056416C69676E3D22766143656E
          7465722220546578743D22302C3030222F3E3C2F63656C6C6D656D6F733E3C63
          6F6C756D6E6D656D6F733E3C546672784D656D6F56696577204E616D653D2222
          205461673D2231303022204C6566743D2237382220546F703D22313022205769
          6474683D22373522204865696768743D2232322220416C6C6F77457870726573
          73696F6E733D2246616C73652220466F6E742E436861727365743D2231222046
          6F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D31332220
          466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D223122
          204672616D652E5479703D2231352220476170583D22332220476170593D2233
          222048416C69676E3D22686143656E7465722220506172656E74466F6E743D22
          46616C736522205374796C653D22636F6C756D6E222056416C69676E3D227661
          43656E7465722220546578743D22222F3E3C2F636F6C756D6E6D656D6F733E3C
          636F6C756D6E746F74616C6D656D6F733E3C546672784D656D6F56696577204E
          616D653D2222205461673D2233303022204C6566743D22302220546F703D2230
          222057696474683D223022204865696768743D2230222056697369626C653D22
          46616C73652220416C6C6F7745787072657373696F6E733D2246616C73652220
          466F6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220
          466F6E742E4865696768743D222D31332220466F6E742E4E616D653D22417269
          616C2220466F6E742E5374796C653D223122204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268614365
          6E7465722220506172656E74466F6E743D2246616C736522205374796C653D22
          636F6C6772616E64222056416C69676E3D22766143656E746572222054657874
          3D224772616E6420546F74616C222F3E3C2F636F6C756D6E746F74616C6D656D
          6F733E3C726F776D656D6F733E3C546672784D656D6F56696577204E616D653D
          2222205461673D2232303022204C6566743D2231302220546F703D2233322220
          57696474683D22363822204865696768743D2232322220416C6C6F7745787072
          657373696F6E733D2246616C73652220466F6E742E436861727365743D223122
          20466F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D3131
          2220466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D22
          3122204672616D652E5479703D2231352220476170583D22332220476170593D
          2233222048416C69676E3D22686143656E7465722220506172656E74466F6E74
          3D2246616C736522205374796C653D22726F77222056416C69676E3D22766143
          656E7465722220546578743D22222F3E3C2F726F776D656D6F733E3C726F7774
          6F74616C6D656D6F733E3C546672784D656D6F56696577204E616D653D222220
          5461673D2234303022204C6566743D2231302220546F703D2233322220576964
          74683D22383122204865696768743D223232222056697369626C653D2246616C
          73652220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E
          742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E
          742E4865696768743D222D31332220466F6E742E4E616D653D22417269616C22
          20466F6E742E5374796C653D223122204672616D652E5479703D223135222047
          6170583D22332220476170593D2233222048416C69676E3D22686143656E7465
          722220506172656E74466F6E743D2246616C736522205374796C653D22726F77
          6772616E64222056416C69676E3D22766143656E7465722220546578743D2247
          72616E6420546F74616C222F3E3C2F726F77746F74616C6D656D6F733E3C6365
          6C6C66756E6374696F6E733E3C6974656D20312F3E3C2F63656C6C66756E6374
          696F6E733E3C636F6C756D6E736F72743E3C6974656D20302F3E3C2F636F6C75
          6D6E736F72743E3C726F77736F72743E3C6974656D20322F3E3C2F726F77736F
          72743E3C2F63726F73733E}
      end
    end
  end
  object QGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select  GroupSotrudNo, GroupSotrudName From GroupSotrud'
      'where  (GroupSotrudNo in %Group )'
      'order by GroupSotrudName ')
    Macros = <
      item
        DataType = ftString
        Name = 'Group'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 24
    Top = 128
    object QGroupGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object QGroupGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object QRep2: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      '%Drop'
      'Create  Table  #Tmp2'
      '             (Sotrudname nvarchar(100),'
      '              NameNavuk nvarchar(100),'
      '              Mark decimal(18,3)'
      '               )'
      'Insert Into #Tmp2 (Sotrudname, NameNavuk, Mark)'
      'Select S.Sotrudname,'
      '       TP.NameNavuk,'
      '    AVG(convert(float,MN.Mark))Mark '
      'From Sotrud as S, Matrixnavuk as MN, Matrix as M, NavukiTP as TP'
      'where (S.GroupNo in (%Group)) and'
      '      (M.SotrudNo = (S.SotrudNo)) and'
      '      (MN.MatrixNo=M.MatrixNo) and'
      '      (M.DateMatrix>=:DateBegin) and'
      '      (M.DateMatrix<=:DateEnd) and'
      '      (TP.NavukNo=MN.NavukNo)  and'
      '     (MN.Mark > 0) and'
      '     (TP.Ispolzyetsja=1)'
      'group by  S.Sotrudname,'
      '         TP.NameNavuk,TP.OrderNo'
      'order by  TP.OrderNo'
      ''
      'Insert Into #Tmp2 (Sotrudname, NameNavuk, Mark)'
      'Select S.Sotrudname,'
      '       TP.NameNavuk,'
      '    AVG(convert(float,MN.Mark))Mark '
      'From Sotrud as S, Matrixnavuk as MN, Matrix as M, NavukiTP as TP'
      'where (S.GroupNo in (%Group)) and'
      '      (M.SotrudNo = (S.SotrudNo)) and'
      '      (MN.MatrixNo=M.MatrixNo) and'
      '      (M.DateMatrix>=:DateBegin) and'
      '      (M.DateMatrix<=:DateEnd) and'
      '      (TP.NavukNo=MN.NavukNo)  and'
      '     (TP.Ispolzyetsja=1) and'
      '     TP.NameNavuk not in (Select NameNavuk From #Tmp2)'
      'group by  S.Sotrudname,'
      '         TP.NameNavuk,TP.OrderNo'
      'order by  TP.OrderNo'
      ''
      'Select Sotrudname,  NameNavuk, Mark From #Tmp2')
    Macros = <
      item
        DataType = ftString
        Name = 'Drop'
        ParamType = ptInput
        Value = ''
      end
      item
        DataType = ftString
        Name = 'Group'
        ParamType = ptInput
        Value = '2'
      end>
    Left = 88
    Top = 168
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '03.04.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '03.04.2007'
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object QRep2Sotrudname: TStringField
      FieldName = 'Sotrudname'
      FixedChar = True
      Size = 200
    end
    object QRep2NameNavuk: TStringField
      FieldName = 'NameNavuk'
      FixedChar = True
      Size = 200
    end
    object QRep2Mark: TBCDField
      FieldName = 'Mark'
      Precision = 18
      Size = 3
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39174.758146828700000000
    ReportOptions.LastChange = 39427.752680185180000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DBCross1OnPrintCell(Memo: TfrxMemoView; RowIndex, Colu' +
        'mnIndex, CellIndex: Integer; RowValues, ColumnValues, Value: Var' +
        'iant);'
      'begin'
      '      If Memo.Text = '#39#39' Then'
      '       memo.Text:='#39'0,00'#39';'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 200
    Top = 184
    Datasets = <
      item
        DataSet = frxDBDSetRep2
        DataSetName = 'frxDBDSetRep2'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 173.858380000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Top = 11.338590000000000000
          Width = 718.110700000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 41.574830000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1110#1056#1105#1056#1109#1056#1029)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 64.252010000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1169#1056#181#1056#187' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 90.708720000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1056#1111#1057#1026#1056#1105' '#1056#1108#1056#176#1056#182#1056#1169#1056#1109#1056#1112' '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#181)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 109.606370000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1109' (80% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Top = 128.504020000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1169#1056#1108#1056#1109' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108' (30% '#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1056#1109#1056#1030')')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 147.401670000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#181' '#1056#1105#1057#1027#1056#1111#1056#1109#1056#187#1057#1034#1056#183#1057#1107#1056#181#1057#8218' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 302.362400000000000000
          Top = 90.708720000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 302.362400000000000000
          Top = 109.606370000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Top = 128.504020000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 302.362400000000000000
          Top = 147.401670000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 374.173470000000000000
          Top = 86.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 419.527830000000000000
          Top = 86.929190000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DataM]')
          ParentFont = False
        end
      end
      object DBCross1: TfrxDBCrossView
        Top = 207.874150000000000000
        Width = 714.331170000000000000
        Height = 302.362400000000000000
        DownThenAcross = False
        ShowColumnTotal = False
        ShowRowTotal = False
        OnPrintCell = 'DBCross1OnPrintCell'
        CellFields.Strings = (
          'Mark')
        ColumnFields.Strings = (
          'NameNavuk')
        DataSet = frxDBDSetRep2
        DataSetName = 'frxDBDSetRep2'
        RowFields.Strings = (
          'Sotrudname')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D2237392220546F703D22393322
          2057696474683D22333222204865696768743D2232322220416C6C6F77457870
          72657373696F6E733D2246616C73652220446973706C6179466F726D61742E44
          6563696D616C536570617261746F723D222C2220446973706C6179466F726D61
          742E466F726D61745374723D2225322E3232662220446973706C6179466F726D
          61742E4B696E643D22666B4E756D6572696322204672616D652E5479703D2231
          352220476170583D22332220476170593D2233222048416C69676E3D22686152
          6967687422205374796C653D2263656C6C222056416C69676E3D22766143656E
          7465722220546578743D22302C3030222F3E3C2F63656C6C6D656D6F733E3C63
          6F6C756D6E6D656D6F733E3C546672784D656D6F56696577204E616D653D2222
          205461673D2231303022204C6566743D2237392220546F703D22313022205769
          6474683D22333222204865696768743D2238332220416C6C6F77457870726573
          73696F6E733D2246616C73652220466F6E742E436861727365743D2231222046
          6F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D31332220
          466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D223122
          204672616D652E5479703D2231352220476170583D22332220476170593D2233
          222048416C69676E3D22686143656E7465722220506172656E74466F6E743D22
          46616C73652220526F746174696F6E3D22393022205374796C653D22636F6C75
          6D6E222056416C69676E3D22766143656E7465722220546578743D22222F3E3C
          2F636F6C756D6E6D656D6F733E3C636F6C756D6E746F74616C6D656D6F733E3C
          546672784D656D6F56696577204E616D653D2222205461673D2233303022204C
          6566743D22302220546F703D2230222057696474683D22302220486569676874
          3D2230222056697369626C653D2246616C73652220416C6C6F77457870726573
          73696F6E733D2246616C73652220466F6E742E436861727365743D2231222046
          6F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D31332220
          466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D223122
          204672616D652E5479703D2231352220476170583D22332220476170593D2233
          222048416C69676E3D22686143656E7465722220506172656E74466F6E743D22
          46616C736522205374796C653D22636F6C6772616E64222056416C69676E3D22
          766143656E7465722220546578743D224772616E6420546F74616C222F3E3C2F
          636F6C756D6E746F74616C6D656D6F733E3C726F776D656D6F733E3C54667278
          4D656D6F56696577204E616D653D2222205461673D2232303022204C6566743D
          2231302220546F703D223933222057696474683D22363922204865696768743D
          2232322220416C6C6F7745787072657373696F6E733D2246616C73652220466F
          6E742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F
          6E742E4865696768743D222D31312220466F6E742E4E616D653D22417269616C
          2220466F6E742E5374796C653D223122204672616D652E5479703D2231352220
          476170583D22332220476170593D2233222048416C69676E3D22686143656E74
          65722220506172656E74466F6E743D2246616C736522205374796C653D22726F
          77222056416C69676E3D22766143656E7465722220546578743D22222F3E3C2F
          726F776D656D6F733E3C726F77746F74616C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222205461673D2234303022204C6566743D223022
          20546F703D2230222057696474683D223022204865696768743D223022205669
          7369626C653D2246616C73652220416C6C6F7745787072657373696F6E733D22
          46616C73652220466F6E742E436861727365743D22312220466F6E742E436F6C
          6F723D22302220466F6E742E4865696768743D222D31332220466F6E742E4E61
          6D653D22417269616C2220466F6E742E5374796C653D223122204672616D652E
          5479703D2231352220476170583D22332220476170593D2233222048416C6967
          6E3D22686143656E7465722220506172656E74466F6E743D2246616C73652220
          5374796C653D22726F776772616E64222056416C69676E3D22766143656E7465
          722220546578743D224772616E6420546F74616C222F3E3C2F726F77746F7461
          6C6D656D6F733E3C63656C6C66756E6374696F6E733E3C6974656D20312F3E3C
          2F63656C6C66756E6374696F6E733E3C636F6C756D6E736F72743E3C6974656D
          20322F3E3C2F636F6C756D6E736F72743E3C726F77736F72743E3C6974656D20
          302F3E3C2F726F77736F72743E3C2F63726F73733E}
      end
    end
  end
  object frxDBDSetRep2: TfrxDBDataset
    UserName = 'frxDBDSetRep2'
    CloseDataSource = False
    DataSet = QRep2
    Left = 144
    Top = 200
  end
  object QEnabelGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Groups From Users where UserNo=:UserNo')
    Macros = <>
    Left = 32
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'UserNo'
        ParamType = ptInput
        Value = '27'
      end>
    object QEnabelGroupGroups: TStringField
      FieldName = 'Groups'
      Origin = 'BASE.Users.Groups'
      FixedChar = True
      Size = 150
    end
  end
  object QGroupNo: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select GroupSotrudNo from GroupSotrud'
      '%Where')
    Macros = <
      item
        DataType = ftString
        Name = 'Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 200
    Top = 144
  end
end
