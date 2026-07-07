object fmMatrixOnDate: TfmMatrixOnDate
  Left = 203
  Top = 132
  Width = 696
  Height = 480
  Caption = #1052#1072#1090#1088#1080#1094#1072' '#1040#1075#1077#1085#1090#1072' '#1087#1086' '#1076#1072#1090#1072#1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 688
    Height = 415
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
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    UseMultiTitle = True
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 38
    ButtonHeight = 36
    ButtonWidth = 50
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
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 35
      OnClick = ToolButton1Click
    end
  end
  object mdDateOnAgent: TRxMemoryData
    FieldDefs = <>
    Left = 488
    Top = 128
  end
  object QSDataOnAgent: TRxQuery
    Active = True
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk,'
      '         AVG(convert(float,MN.Mark))Mark '
      
        ' from MatrixNavuk as MN,Matrix as M, Sotrud as S, NavukiTP as NT' +
        'P'
      ' Where (MN.MatrixNo=M.MatrixNo) and'
      '       (s.SotrudName = :NameAgent) and'
      '       (S.SotrudNo=M.SotrudNo) and'
      '       (NTP.NavukNo=MN.NavukNo) '
      'group by M.SotrudNo,'
      '        S. SotrudName,'
      '        M.DateMatrix,'
      '        NTP.NameNavuk'
      'order by  M.DateMatrix ')
    Macros = <>
    Left = 128
    Top = 144
    ParamData = <
      item
        DataType = ftString
        Name = 'NameAgent'
        ParamType = ptInput
      end>
  end
  object DataSource1: TDataSource
    DataSet = mdDateOnAgent
    Left = 248
    Top = 168
  end
  object frxDBAgentdata: TfrxDBDataset
    UserName = 'frxDBAgentdata'
    CloseDataSource = False
    DataSet = QSDataOnAgent
    Left = 368
    Top = 176
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39174.689062025500000000
    ReportOptions.LastChange = 39174.708550752310000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 192
    Top = 240
    Datasets = <
      item
        DataSet = frxDBAgentdata
        DataSetName = 'frxDBAgentdata'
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
        Height = 222.992270000000000000
        Top = 22.677180000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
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
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1110#1056#1105#1056#1109#1056#1029'__________________________________')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 49.133890000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034':')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 94.488250000000000000
          Top = 49.133890000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1118#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1056#8470' '#1056#176#1056#1110#1056#181#1056#1029#1057#8218)
        end
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Top = 75.590600000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#164#1056#152#1056#1115)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 98.267779999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
        CellFields.Strings = (
          'Mark')
        ColumnFields.Strings = (
          'DateMatrix')
        DataSet = frxDBAgentdata
        DataSetName = 'frxDBAgentdata'
        RowFields.Strings = (
          'NameNavuk')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D2239332220546F703D22333222
          2057696474683D22373522204865696768743D2232322220416C6C6F77457870
          72657373696F6E733D2246616C73652220446973706C6179466F726D61742E44
          6563696D616C536570617261746F723D222C2220446973706C6179466F726D61
          742E466F726D61745374723D2225322E32662220446973706C6179466F726D61
          742E4B696E643D22666B4E756D6572696322204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268615269
          67687422205374796C653D2263656C6C222056416C69676E3D22766143656E74
          65722220546578743D22302C3030222F3E3C2F63656C6C6D656D6F733E3C636F
          6C756D6E6D656D6F733E3C546672784D656D6F56696577204E616D653D222220
          5461673D2231303022204C6566743D2239332220546F703D2231302220576964
          74683D22373522204865696768743D2232322220416C6C6F7745787072657373
          696F6E733D2246616C73652220466F6E742E436861727365743D22312220466F
          6E742E436F6C6F723D22302220466F6E742E4865696768743D222D3133222046
          6F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D22312220
          4672616D652E5479703D2231352220476170583D22332220476170593D223322
          2048416C69676E3D22686143656E7465722220506172656E74466F6E743D2246
          616C736522205374796C653D22636F6C756D6E222056416C69676E3D22766143
          656E7465722220546578743D22222F3E3C2F636F6C756D6E6D656D6F733E3C63
          6F6C756D6E746F74616C6D656D6F733E3C546672784D656D6F56696577204E61
          6D653D2222205461673D2233303022204C6566743D22302220546F703D223022
          2057696474683D223022204865696768743D2230222056697369626C653D2246
          616C73652220416C6C6F7745787072657373696F6E733D2246616C7365222046
          6F6E742E436861727365743D22312220466F6E742E436F6C6F723D2230222046
          6F6E742E4865696768743D222D31332220466F6E742E4E616D653D2241726961
          6C2220466F6E742E5374796C653D223122204672616D652E5479703D22313522
          20476170583D22332220476170593D2233222048416C69676E3D22686143656E
          7465722220506172656E74466F6E743D2246616C736522205374796C653D2263
          6F6C6772616E64222056416C69676E3D22766143656E7465722220546578743D
          224772616E6420546F74616C222F3E3C2F636F6C756D6E746F74616C6D656D6F
          733E3C726F776D656D6F733E3C546672784D656D6F56696577204E616D653D22
          22205461673D2232303022204C6566743D2231302220546F703D223332222057
          696474683D22383322204865696768743D2232322220416C6C6F774578707265
          7373696F6E733D2246616C73652220466F6E742E436861727365743D22312220
          466F6E742E436F6C6F723D22302220466F6E742E4865696768743D222D313322
          20466F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D2231
          22204672616D652E5479703D2231352220476170583D22332220476170593D22
          33222048416C69676E3D22686143656E7465722220506172656E74466F6E743D
          2246616C736522205374796C653D22726F77222056416C69676E3D2276614365
          6E7465722220546578743D22222F3E3C2F726F776D656D6F733E3C726F77746F
          74616C6D656D6F733E3C546672784D656D6F56696577204E616D653D22222054
          61673D2234303022204C6566743D2231302220546F703D223332222057696474
          683D22383122204865696768743D223232222056697369626C653D2246616C73
          652220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E74
          2E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E74
          2E4865696768743D222D31332220466F6E742E4E616D653D22417269616C2220
          466F6E742E5374796C653D223122204672616D652E5479703D22313522204761
          70583D22332220476170593D2233222048416C69676E3D22686143656E746572
          2220506172656E74466F6E743D2246616C736522205374796C653D22726F7767
          72616E64222056416C69676E3D22766143656E7465722220546578743D224772
          616E6420546F74616C222F3E3C2F726F77746F74616C6D656D6F733E3C63656C
          6C66756E6374696F6E733E3C6974656D20312F3E3C2F63656C6C66756E637469
          6F6E733E3C636F6C756D6E736F72743E3C6974656D20302F3E3C2F636F6C756D
          6E736F72743E3C726F77736F72743E3C6974656D20302F3E3C2F726F77736F72
          743E3C2F63726F73733E}
      end
    end
  end
end
