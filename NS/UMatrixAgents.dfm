object fmMatrixAgents: TfmMatrixAgents
  Left = 163
  Top = 131
  Width = 774
  Height = 480
  Caption = #1052#1072#1090#1088#1080#1094#1072'  '#1087#1086' '#1072#1075#1077#1085#1090#1072#1084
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 766
    Height = 29
    Caption = 'ToolBar1'
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object DateTimePicker1: TDateTimePicker
      Left = 0
      Top = 2
      Width = 105
      Height = 22
      Date = 39169.406970300920000000
      Time = 39169.406970300920000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object DateTimePicker2: TDateTimePicker
      Left = 105
      Top = 2
      Width = 96
      Height = 22
      Date = 39169.407048611110000000
      Time = 39169.407048611110000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object cbGroupSotrud: TComboEdit
      Left = 201
      Top = 2
      Width = 304
      Height = 22
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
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
      ButtonWidth = 16
      NumGlyphs = 1
      ParentFont = False
      TabOrder = 2
      OnButtonClick = cbGroupSotrudButtonClick
    end
    object ToolButton1: TToolButton
      Left = 505
      Top = 2
      Caption = 'ToolButton1'
      ImageIndex = 1
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 528
      Top = 2
      Caption = 'ToolButton2'
      ImageIndex = 0
      OnClick = ToolButton2Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 29
    Width = 766
    Height = 424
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
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
  end
  object CLBox: TCheckListBox
    Left = 488
    Top = 152
    Width = 121
    Height = 97
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 13
    Items.Strings = (
      'dgdfgdfgdfgd'
      'gfgfhfghfghfg'
      'gfhfghgfhgfh'
      'tyjgjgtjtyjtytyj')
    ParentFont = False
    TabOrder = 2
    Visible = False
    OnExit = CLBoxExit
    OnKeyDown = CLBoxKeyDown
  end
  object QSNavuki: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select * from NavukiTP'
      'where  Ispolzyetsja <> 0')
    Macros = <>
    Left = 88
    Top = 168
  end
  object mdDataA: TRxMemoryData
    FieldDefs = <>
    Left = 368
    Top = 200
    object mdDataAFIO: TStringField
      FieldName = 'FIO'
      Size = 250
    end
    object mdDataAField1: TFloatField
      FieldName = '1'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField2: TFloatField
      FieldName = '2'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField3: TFloatField
      FieldName = '3'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAFloatField4: TFloatField
      FieldName = '4'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField5: TFloatField
      FieldName = '5'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField6: TFloatField
      FieldName = '6'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField7: TFloatField
      FieldName = '7'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField8: TFloatField
      FieldName = '8'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField9: TFloatField
      FieldName = '9'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField10: TFloatField
      FieldName = '10'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField11: TFloatField
      FieldName = '11'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField12: TFloatField
      FieldName = '12'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField13: TFloatField
      FieldName = '13'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField14: TFloatField
      FieldName = '14'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField15: TFloatField
      FieldName = '15'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField16: TFloatField
      FieldName = '16'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField17: TFloatField
      FieldName = '17'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField18: TFloatField
      FieldName = '18'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField19: TFloatField
      FieldName = '19'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField20: TFloatField
      FieldName = '20'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField21: TFloatField
      FieldName = '21'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField22: TFloatField
      FieldName = '22'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField23: TFloatField
      FieldName = '23'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField24: TFloatField
      FieldName = '24'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField25: TFloatField
      FieldName = '25'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField26: TFloatField
      FieldName = '26'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField27: TFloatField
      FieldName = '27'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField28: TFloatField
      FieldName = '28'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField29: TFloatField
      FieldName = '29'
      DisplayFormat = '#,##0.00'
    end
    object mdDataAField30: TFloatField
      FieldName = '30'
      DisplayFormat = '#,##0.00'
    end
  end
  object QSDataAgent: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select S.Sotrudname,'
      '       MN.NavukNo,'
      '    AVG(convert(float,MN.Mark))Mark '
      'From Sotrud as S, Matrixnavuk as MN, Matrix as M'
      'where (S.GroupNo in (%Group)) and'
      '      (M.SotrudNo = (S.SotrudNo)) and'
      '      (MN.MatrixNo=M.MatrixNo) and'
      '      (M.DateMatrix>=:DateBegin) and'
      '      (M.DateMatrix<=:DateEnd) '
      'group by  S.Sotrudname,'
      '       MN.NavukNo'
      'order by S.Sotrudname'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Group'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 280
    Top = 224
    ParamData = <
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
  end
  object DataSource1: TDataSource
    DataSet = mdDataA
    Left = 256
    Top = 104
  end
  object QSGroupSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select  GroupSotrudNo, GroupSotrudName From GroupSotrud')
    Macros = <>
    Left = 184
    Top = 272
    object QSGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object QSGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object QReport: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select S.Sotrudname,'
      '       TP.NameNavuk,'
      '    AVG(convert(float,MN.Mark))Mark '
      'From Sotrud as S, Matrixnavuk as MN, Matrix as M, NavukiTP as TP'
      'where (S.GroupNo in (%Group)) and'
      '      (M.SotrudNo = (S.SotrudNo)) and'
      '      (MN.MatrixNo=M.MatrixNo) and'
      '      (M.DateMatrix>=:DateBegin) and'
      '      (M.DateMatrix<=:DateEnd) and'
      '      (TP.NavukNo=MN.NavukNo) '
      'group by  S.Sotrudname,'
      '         TP.NameNavuk'
      'order by S.Sotrudname')
    Macros = <
      item
        DataType = ftString
        Name = 'Group'
        ParamType = ptInput
        Value = '1'
      end>
    Left = 440
    Top = 352
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '04.02.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '04.02.2007'
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39174.758146828700000000
    ReportOptions.LastChange = 39174.765993564810000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 120
    Top = 80
    Datasets = <
      item
        DataSet = frxDBDatasetFIO
        DataSetName = 'frxDBDatasetFIO'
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
        Top = 22.677180000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Top = 11.338590000000000000
          Width = 718.110700000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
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
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1110#1056#1105#1056#1109#1056#1029)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 64.252010000000010000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Font.Height = -13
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
          Top = 86.929190000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Font.Height = -13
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
        CellFields.Strings = (
          'Mark')
        ColumnFields.Strings = (
          'NameNavuk')
        DataSet = frxDBDatasetFIO
        DataSetName = 'frxDBDatasetFIO'
        RowFields.Strings = (
          'Sotrudname')
        Memos = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E3C63726F73733E3C63656C6C6D656D6F733E3C546672784D656D
          6F56696577204E616D653D2222204C6566743D2239342220546F703D22393322
          2057696474683D22333222204865696768743D2232322220416C6C6F77457870
          72657373696F6E733D2246616C73652220446973706C6179466F726D61742E44
          6563696D616C536570617261746F723D222C2220446973706C6179466F726D61
          742E466F726D61745374723D2225322E32662220446973706C6179466F726D61
          742E4B696E643D22666B4E756D6572696322204672616D652E5479703D223135
          2220476170583D22332220476170593D2233222048416C69676E3D2268615269
          67687422205374796C653D2263656C6C222056416C69676E3D22766143656E74
          65722220546578743D22302C3030222F3E3C2F63656C6C6D656D6F733E3C636F
          6C756D6E6D656D6F733E3C546672784D656D6F56696577204E616D653D222220
          5461673D2231303022204C6566743D2239342220546F703D2231302220576964
          74683D22333222204865696768743D2238332220416C6C6F7745787072657373
          696F6E733D2246616C73652220466F6E742E436861727365743D22312220466F
          6E742E436F6C6F723D22302220466F6E742E4865696768743D222D3133222046
          6F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D22312220
          4672616D652E5479703D2231352220476170583D22332220476170593D223322
          2048416C69676E3D22686143656E7465722220506172656E74466F6E743D2246
          616C73652220526F746174696F6E3D22393022205374796C653D22636F6C756D
          6E222056416C69676E3D22766143656E7465722220546578743D22222F3E3C2F
          636F6C756D6E6D656D6F733E3C636F6C756D6E746F74616C6D656D6F733E3C54
          6672784D656D6F56696577204E616D653D2222205461673D2233303022204C65
          66743D22302220546F703D2230222057696474683D223022204865696768743D
          2230222056697369626C653D2246616C73652220416C6C6F7745787072657373
          696F6E733D2246616C73652220466F6E742E436861727365743D22312220466F
          6E742E436F6C6F723D22302220466F6E742E4865696768743D222D3133222046
          6F6E742E4E616D653D22417269616C2220466F6E742E5374796C653D22312220
          4672616D652E5479703D2231352220476170583D22332220476170593D223322
          2048416C69676E3D22686143656E7465722220506172656E74466F6E743D2246
          616C736522205374796C653D22636F6C6772616E64222056416C69676E3D2276
          6143656E7465722220546578743D224772616E6420546F74616C222F3E3C2F63
          6F6C756D6E746F74616C6D656D6F733E3C726F776D656D6F733E3C546672784D
          656D6F56696577204E616D653D2222205461673D2232303022204C6566743D22
          31302220546F703D223933222057696474683D22383422204865696768743D22
          32322220416C6C6F7745787072657373696F6E733D2246616C73652220466F6E
          742E436861727365743D22312220466F6E742E436F6C6F723D22302220466F6E
          742E4865696768743D222D31332220466F6E742E4E616D653D22417269616C22
          20466F6E742E5374796C653D223122204672616D652E5479703D223135222047
          6170583D22332220476170593D2233222048416C69676E3D22686143656E7465
          722220506172656E74466F6E743D2246616C736522205374796C653D22726F77
          222056416C69676E3D22766143656E7465722220546578743D22222F3E3C2F72
          6F776D656D6F733E3C726F77746F74616C6D656D6F733E3C546672784D656D6F
          56696577204E616D653D2222205461673D2234303022204C6566743D22302220
          546F703D2230222057696474683D223022204865696768743D22302220566973
          69626C653D2246616C73652220416C6C6F7745787072657373696F6E733D2246
          616C73652220466F6E742E436861727365743D22312220466F6E742E436F6C6F
          723D22302220466F6E742E4865696768743D222D31332220466F6E742E4E616D
          653D22417269616C2220466F6E742E5374796C653D223122204672616D652E54
          79703D2231352220476170583D22332220476170593D2233222048416C69676E
          3D22686143656E7465722220506172656E74466F6E743D2246616C7365222053
          74796C653D22726F776772616E64222056416C69676E3D22766143656E746572
          2220546578743D224772616E6420546F74616C222F3E3C2F726F77746F74616C
          6D656D6F733E3C63656C6C66756E6374696F6E733E3C6974656D20312F3E3C2F
          63656C6C66756E6374696F6E733E3C636F6C756D6E736F72743E3C6974656D20
          302F3E3C2F636F6C756D6E736F72743E3C726F77736F72743E3C6974656D2030
          2F3E3C2F726F77736F72743E3C2F63726F73733E}
      end
    end
  end
  object frxDBDatasetFIO: TfrxDBDataset
    UserName = 'frxDBDatasetFIO'
    CloseDataSource = False
    DataSet = QReport
    Left = 424
    Top = 120
  end
end
