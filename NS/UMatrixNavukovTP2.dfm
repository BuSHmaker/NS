object fmMatrixNavukTP2: TfmMatrixNavukTP2
  Left = 177
  Top = 152
  Width = 838
  Height = 480
  Caption = #1052#1072#1090#1088#1080#1094#1072' '#1085#1072#1074#1099#1082#1086' '#1058#1055' ('#1095#1072#1089#1090#1100' 2)'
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
  object cxGrid1: TcxGrid
    Left = 0
    Top = 25
    Width = 830
    Height = 422
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object cxGrid1DBBandedTableView2: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMatrixTP2
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Bands = <
        item
        end
        item
          Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081
        end
        item
          Caption = #1058#1077#1082#1091#1097#1080#1081
        end>
      object cxGrid1DBBandedTableView2DBBandedGroupAgent: TcxGridDBBandedColumn
        Caption = #1043#1088#1091#1087#1087#1072
        DataBinding.FieldName = 'GroupAgent'
        Visible = False
        GroupIndex = 0
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedAgent: TcxGridDBBandedColumn
        Caption = #1040#1075#1077#1085#1090
        DataBinding.FieldName = 'NameAgent'
        Visible = False
        GroupIndex = 1
        Options.Editing = False
        SortIndex = 1
        SortOrder = soDescending
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedNavuk: TcxGridDBBandedColumn
        Caption = #1053#1072#1074#1099#1082#1080
        DataBinding.FieldName = 'NameNavuk'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 341
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedPredPlan: TcxGridDBBandedColumn
        Caption = #1055#1083#1072#1085
        DataBinding.FieldName = 'PredMarkPlan'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 117
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedPredFact: TcxGridDBBandedColumn
        Caption = #1060#1072#1082#1090
        DataBinding.FieldName = 'PredMarkFact'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 99
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedTekPlan: TcxGridDBBandedColumn
        Caption = #1055#1083#1072#1085
        DataBinding.FieldName = 'CurrMarkPlan'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxGrid1DBBandedTableView2DBBandedTekPlanPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        Width = 108
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView2DBBandedTekFact: TcxGridDBBandedColumn
        Caption = #1060#1072#1082#1090
        DataBinding.FieldName = 'CurrMarkFact'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 102
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      Caption = #1087#1088#1087#1088#1087
      GridView = cxGrid1DBBandedTableView2
    end
  end
  object clbGroupsAgent: TCheckListBox
    Left = 768
    Top = 217
    Width = 198
    Height = 198
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 16
    ParentFont = False
    TabOrder = 1
    Visible = False
    OnExit = clbGroupsAgentExit
    OnKeyDown = clbGroupsAgentKeyDown
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 830
    Height = 25
    ButtonWidth = 35
    Caption = 'ToolBar1'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Images = dmDataModule.ImageList1
    ParentFont = False
    TabOrder = 2
    object cbMonth: TComboBox
      Left = 0
      Top = 0
      Width = 145
      Height = 21
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 13
      ParentFont = False
      TabOrder = 2
      OnChange = cbMonthChange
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
    object RxSpinEdit1: TRxSpinEdit
      Left = 145
      Top = 0
      Width = 65
      Height = 22
      Value = 2007.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object ComboEdit1: TComboEdit
      Left = 210
      Top = 0
      Width = 201
      Height = 22
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000750A0000750A00000001000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A60000000000FFFFFF00BE04020047814300BE04020034BD0000CC0A0100BE04
        0200FCF11200340100005CF212004827EC009FDC44005CF212004827EC000C56
        4300340100005CF212004827EC00CF804300340100005CF212004827EC007200
        74005C00690063006F005C006B00640065005C006800690063006F006C006F00
        72005C00310036007800310036005C0061006300740069006F006E0073005C00
        3100750070006100720072006F0077002E006700690066000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000F212007BCA
        440084000000B009F9004827EC00011A41006C0AE900E9FE4100F1FE410024F2
        12007BCA44003401000052000000000000000000000038A0ED00E9FE4100F1FE
        41004827EC008C0AE900CF7C430054F21200E67C4300EE7C4300C15EF400BF06
        01001000000010000000B30B050000000000B896ED006CF21200B69F44003401
        0000CC0A0100BE040200320D10008CF21200B03EE1008004010034010000CC0A
        0100BE040200B009F900CDABBA00B0F212006964E100B009F900800401003401
        0000CC0A0100BE040200000000000CF41200D0F21200E564E100BB04FF008004
        010034010000CC0A0100BE04020000000000ECF21200DE6DB500BB04FF008004
        010034010000CC0A0100BE04020048F31200DD6CB5008004010034010000CC0A
        0100BE040200EF6CB5000CF412000000000068141400CC0A0100320D1000C66D
        B50000000000BB04FF000CF41200010000000CF312001CC00000D0F312004623
        BB00586DB500FFFFFF006CF31200BC6DB500681414008004010034010000CC0A
        0100BE0402000CF41200E0C76200000000000000000000000000840000000100
        0000BE040200DCF31200001EF400CC0A01000200000000000000000000000000
        0000CC2716000000000041000000820000000000000002000000A87016000000
        00000CF41200855AE1000000000068141400CC0A01002CF41200030000002CF4
        120020F412007163F40018000000AB55F400640D050054000000B4F71200AC33
        F400640D050054000000B4F7120060A0ED00F4F71200B896ED00000000000000
        000038A0ED00000000002800000000000000A4A0A000808080000000FF0000FF
        000000FFFF00FF000000FF00FF00FFFF0000FFFFFF004932C0000B0B0B0B0B0B
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B00000B0B0B0B0B0B0B0B0B0B0B0B0B
        000000000B0B0B0B0B0B0B0B0B0B0B0000000000000B0B0B0B0B0B0B0B0B0000
        0000000000000B0B0B0B0B0B0B000000000000000000000B0B0B0B0B00000000
        00000000000000000B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B}
      NumGlyphs = 1
      TabOrder = 0
      OnButtonClick = ComboEdit1ButtonClick
    end
    object ToolButton2: TToolButton
      Left = 411
      Top = 0
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnClick = ToolButton2Click
    end
    object ToolButton1: TToolButton
      Left = 446
      Top = 0
      Caption = #1054#1090#1095#1077#1090
      ImageIndex = 0
      OnClick = ToolButton1Click
    end
    object ToolButton3: TToolButton
      Left = 481
      Top = 0
      Caption = 'ToolButton3'
      ImageIndex = 33
      OnClick = ToolButton3Click
    end
  end
  object qrGroupsotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select GroupSotrudNo, GroupSotrudName From GroupSotrud'
      '%Where')
    Macros = <
      item
        DataType = ftString
        Name = 'Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 192
    Top = 232
    object qrGroupsotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object qrGroupsotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object dsMatrixTP2: TDataSource
    DataSet = spMatrixTP2
    Left = 88
    Top = 248
  end
  object spMatrixTP2: TStoredProc
    DatabaseName = 'Base'
    Filter = '( NameAgent='#39#1047#1091#1073#1077#1085#1082#1086' '#1042#1080#1090#1072#1083#1080#1081#39') or (NameAgent='#39#1052#1072#1088#1082#1086#1074' '#1055#1072#1074#1077#1083#39')'
    StoredProcName = 'dbo.MatrixNavukTP2'
    Left = 24
    Top = 256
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
        Value = '11.10.2007'
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(1)'
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39402.629745138900000000
    ReportOptions.LastChange = 39443.613489548610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 392
    Top = 136
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
      VGuides.Strings = (
        '340,1577'
        '434,64595'
        '529,1342'
        '623,62245')
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."GroupAgent"'
        object Memo13: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."GroupAgent"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 313.700990000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."NameAgent"'
        object Memo15: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Color = 14211288
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NameAgent"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 355.275820000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'NameNavuk'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NameNavuk"]')
        end
        object Memo10: TfrxMemoView
          Left = 340.157700000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PredMarkPlan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."PredMarkPlan"]')
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 434.645950000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PredMarkFact'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."PredMarkFact"]')
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 529.134199999999900000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CurrMarkPlan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."CurrMarkPlan"]')
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CurrMarkFact'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."CurrMarkFact"]')
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        Height = 49.133890000000000000
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Width = 340.157700000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1030#1057#8249#1056#1108#1056#1105' '#1056#1118#1056#1119)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 340.157700000000000000
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 529.134200000000000000
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 340.157700000000000000
          Top = 22.677179999999990000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 434.645950000000000000
          Top = 22.677179999999990000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 529.134200000000000000
          Top = 22.677179999999990000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 623.622450000000000000
          Top = 22.677179999999990000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 396.850650000000000000
        Width = 718.110700000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 442.205010000000000000
        Width = 718.110700000000000000
      end
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#8218#1057#1026#1056#1105#1057#8224#1056#176' '#1056#1029#1056#176#1056#1030#1057#8249#1056#1108#1056#1109#1056#1030' '#1056#1118#1056#1119'  '#1056#183#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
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
        object Memo17: TfrxMemoView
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
        object Memo18: TfrxMemoView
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
        object Memo19: TfrxMemoView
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
        object Memo20: TfrxMemoView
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
        object Memo21: TfrxMemoView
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
        object Memo22: TfrxMemoView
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
        object Memo23: TfrxMemoView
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
        object Memo1: TfrxMemoView
          Left = 461.102660000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Month]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = spPrintMatrixTP2
    Left = 456
    Top = 136
  end
  object spPrintMatrixTP2: TStoredProc
    DatabaseName = 'Base'
    FilterOptions = [foNoPartialCompare]
    StoredProcName = 'dbo.MatrixNavukTP2'
    Left = 32
    Top = 200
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
        Value = '01.01.2007'
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spPrintMatrixTP2GroupAgent: TStringField
      FieldName = 'GroupAgent'
      FixedChar = True
      Size = 100
    end
    object spPrintMatrixTP2NameAgent: TStringField
      FieldName = 'NameAgent'
      FixedChar = True
      Size = 150
    end
    object spPrintMatrixTP2NameNavuk: TStringField
      FieldName = 'NameNavuk'
      FixedChar = True
      Size = 255
    end
    object spPrintMatrixTP2PredMarkPlan: TBCDField
      FieldName = 'PredMarkPlan'
      Precision = 32
      Size = 2
    end
    object spPrintMatrixTP2PredMarkFact: TBCDField
      FieldName = 'PredMarkFact'
      Precision = 32
      Size = 2
    end
    object spPrintMatrixTP2CurrMarkPlan: TBCDField
      FieldName = 'CurrMarkPlan'
      Precision = 32
      Size = 2
    end
    object spPrintMatrixTP2CurrMarkFact: TBCDField
      FieldName = 'CurrMarkFact'
      Precision = 32
      Size = 2
    end
  end
end
