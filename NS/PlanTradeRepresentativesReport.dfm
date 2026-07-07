object fmPlanTradeRepresentativesReport: TfmPlanTradeRepresentativesReport
  Left = 41
  Top = 193
  BorderStyle = bsSingle
  Caption = #1040#1085#1072#1083#1080#1079' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1103' '#1087#1083#1072#1085#1086#1074' '#1090#1086#1088#1075#1086#1074#1099#1084#1080' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1103#1084#1080
  ClientHeight = 546
  ClientWidth = 798
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 798
    Height = 294
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 794
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 213
        Width = 794
      end
      item
        Control = ToolBar3
        ImageIndex = -1
        MinHeight = 49
        Width = 794
      end>
    Ctl3D = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 781
      Height = 24
      AutoSize = True
      ButtonHeight = 24
      ButtonWidth = 28
      Caption = 'z'
      Ctl3D = True
      EdgeBorders = []
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object MBox: TComboBox
        Left = 0
        Top = 1
        Width = 145
        Height = 21
        Style = csDropDownList
        Ctl3D = True
        DropDownCount = 12
        ItemHeight = 13
        ParentCtl3D = False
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
      object YEdit: TRxSpinEdit
        Left = 145
        Top = 0
        Width = 65
        Height = 24
        MaxValue = 2026.000000000000000000
        MinValue = 2004.000000000000000000
        Value = 2005.000000000000000000
        TabOrder = 1
      end
      object ToolButton5: TToolButton
        Left = 210
        Top = 0
        Width = 36
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 246
        Top = 0
        Hint = #1055#1086#1083#1091#1095#1080#1090#1100'/'#1086#1073#1085#1086#1074#1080#1090#1100' '#1076#1072#1085#1085#1099#1077
        Action = AcExecute
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 274
        Top = 0
        Hint = #1044#1077#1090#1072#1083#1080
        Action = acDetails
        Enabled = False
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 302
        Top = 0
        Hint = #1054#1089#1090#1072#1090#1082#1080' '#1087#1086' '#1090#1086#1095#1082#1077
        Action = acOstatok
        Enabled = False
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton12: TToolButton
        Left = 330
        Top = 0
        Hint = #1092#1086#1090#1086
        Action = acFoto
        Enabled = False
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton13: TToolButton
        Left = 358
        Top = 0
        Hint = #1044#1086#1083#1075#1080' '#1087#1086' '#1090#1086#1095#1082#1077
        Action = acDolg
        Enabled = False
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 386
        Top = 0
        Caption = 'AcPrint'
        DropdownMenu = PopupMenu1
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton3: TToolButton
        Left = 429
        Top = 0
        Hint = #1042#1099#1093#1086#1076
        Action = AcExit
        ParentShowHint = False
        ShowHint = True
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 781
      Height = 213
      AutoSize = True
      ButtonHeight = 67
      Caption = 'ToolBar2'
      EdgeBorders = []
      TabOrder = 1
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 2
        Caption = #1043#1088#1091#1087#1087#1099' '#1090#1086#1088#1075#1086#1074#1099#1093' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1077#1081
        Style.BorderStyle = ebsNone
        TabOrder = 2
        Height = 67
        Width = 233
        object ccbGroup: TcxCheckComboBox
          Left = 8
          Top = 16
          Properties.EmptySelectionText = ' '
          Properties.DropDownRows = 16
          Properties.Items = <>
          Properties.OnChange = ccbGroupPropertiesChange
          TabOrder = 0
          Width = 209
        end
      end
      object ToolButton8: TToolButton
        Left = 233
        Top = 2
        Width = 8
        Caption = 'ToolButton8'
        Style = tbsSeparator
      end
      object cxGroupBox2: TcxGroupBox
        Left = 241
        Top = 2
        Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1080
        Style.BorderStyle = ebsNone
        TabOrder = 3
        Height = 67
        Width = 240
        object ccbSotrud: TcxCheckComboBox
          Left = 8
          Top = 16
          Properties.EmptySelectionText = ' '
          Properties.DropDownRows = 16
          Properties.Items = <>
          TabOrder = 0
          OnKeyDown = ccbSotrudKeyDown
          Width = 225
        end
      end
      object ToolButton11: TToolButton
        Left = 481
        Top = 2
        Width = 8
        Caption = 'ToolButton11'
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 0
        Top = 2
        Width = 8
        Caption = 'ToolButton7'
        Wrap = True
        Style = tbsSeparator
      end
      object cxGroupBox3: TcxGroupBox
        Left = 0
        Top = 74
        Caption = #1042#1080#1076#1099' '#1088#1072#1089#1093#1086#1076#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        Style.BorderStyle = ebsNone
        TabOrder = 4
        Height = 67
        Width = 377
        object ccbVidNaklR: TcxCheckComboBox
          Left = 8
          Top = 18
          Properties.ShowEmptyText = False
          Properties.Items = <>
          TabOrder = 0
          Width = 329
        end
      end
      object ToolButton14: TToolButton
        Left = 0
        Top = 74
        Width = 8
        Caption = 'ToolButton14'
        ImageIndex = 0
        Wrap = True
        Style = tbsSeparator
      end
      object GroupBox2: TGroupBox
        Left = 0
        Top = 146
        Width = 337
        Height = 67
        Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
        TabOrder = 0
        object Label3: TLabel
          Left = 224
          Top = 40
          Width = 4
          Height = 16
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object dtOutletsFrom: TcxDateEdit
          Left = 121
          Top = 40
          Enabled = False
          TabOrder = 0
          Width = 100
        end
        object dtOutletsTo: TcxDateEdit
          Left = 232
          Top = 40
          Enabled = False
          TabOrder = 1
          Width = 100
        end
        object RadioButton3: TRadioButton
          Left = 8
          Top = 22
          Width = 49
          Height = 17
          Caption = #1074#1089#1077
          Checked = True
          TabOrder = 2
          TabStop = True
          OnClick = RadioButton3Click
        end
        object RadioButton4: TRadioButton
          Left = 8
          Top = 40
          Width = 113
          Height = 17
          Caption = #1074' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1080': '
          TabOrder = 3
          OnClick = RadioButton4Click
        end
      end
      object ToolButton9: TToolButton
        Left = 337
        Top = 146
        Width = 8
        Caption = 'ToolButton9'
        Style = tbsSeparator
      end
      object GroupBox1: TGroupBox
        Left = 345
        Top = 146
        Width = 322
        Height = 67
        Caption = #1060#1072#1082#1090' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
        TabOrder = 1
        object Label1: TLabel
          Left = 8
          Top = 16
          Width = 6
          Height = 13
          Caption = #1089
        end
        object Label2: TLabel
          Left = 4
          Top = 40
          Width = 12
          Height = 13
          Caption = #1087#1086
        end
        object dtVisitFrom: TcxDateEdit
          Left = 24
          Top = 16
          TabOrder = 0
          Width = 100
        end
        object dtVisitTo: TcxDateEdit
          Left = 24
          Top = 40
          TabOrder = 1
          Width = 100
        end
        object RadioButton1: TRadioButton
          Left = 128
          Top = 16
          Width = 193
          Height = 17
          Caption = #1087#1086' '#1088#1072#1089#1093#1086#1076#1085#1099#1084' '#1085#1072#1082#1083#1072#1076#1085#1099#1084
          Checked = True
          TabOrder = 2
          TabStop = True
        end
        object RadioButton2: TRadioButton
          Left = 128
          Top = 40
          Width = 113
          Height = 17
          Caption = #1087#1086' '#1079#1072#1082#1072#1079#1072#1084
          TabOrder = 3
        end
      end
    end
    object ToolBar3: TToolBar
      Left = 9
      Top = 241
      Width = 781
      Height = 49
      AutoSize = True
      ButtonHeight = 21
      Caption = 'ToolBar3'
      EdgeBorders = []
      TabOrder = 2
      object cxCheckBox1: TcxCheckBox
        Left = 0
        Top = 2
        Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1084#1077#1089#1103#1094
        State = cbsChecked
        TabOrder = 0
        OnClick = cxCheckBox1Click
        Width = 137
      end
      object cxCheckBox2: TcxCheckBox
        Left = 137
        Top = 2
        Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1084#1077#1089#1103#1094
        TabOrder = 1
        OnClick = cxCheckBox2Click
        Width = 136
      end
      object cxCheckBox3: TcxCheckBox
        Left = 273
        Top = 2
        Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1084#1077#1089#1103#1094
        TabOrder = 2
        OnClick = cxCheckBox3Click
        Width = 176
      end
      object ToolButton10: TToolButton
        Left = 0
        Top = 2
        Width = 8
        Caption = 'ToolButton10'
        Wrap = True
        Style = tbsSeparator
      end
      object cxCheckBox4: TcxCheckBox
        Left = 0
        Top = 28
        Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
        TabOrder = 3
        OnClick = cxCheckBox4Click
        Width = 168
      end
      object cxCheckBox5: TcxCheckBox
        Left = 168
        Top = 28
        Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
        TabOrder = 4
        OnClick = cxCheckBox5Click
        Width = 168
      end
      object cxCheckBox6: TcxCheckBox
        Left = 336
        Top = 28
        Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
        TabOrder = 5
        OnClick = cxCheckBox6Click
        Width = 200
      end
    end
  end
  object grMain: TcxGrid
    Left = 0
    Top = 294
    Width = 798
    Height = 252
    Align = alClient
    TabOrder = 1
    object grMainView: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = grMainViewCellDblClick
      DataController.DataSource = dsPlanTR
      DataController.Summary.DefaultGroupSummaryItems.BeginText = '('#1090#1086#1095#1077#1082':'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntDalMonthFact
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntDalMonthPlan
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntDalVisitFact
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntDalVisitPlan
        end
        item
          Format = ',0.'
          Kind = skSum
          Column = grMainViewCntMonthFact
        end
        item
          Format = ',0.'
          Kind = skSum
          Column = grMainViewCntMonthPlan
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntVisitFact
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewCntVisitPlan
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewSumVisitPlan
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewSumMonthFact
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewSumMonthPlan
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntDalMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntDalVisitRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntVisitRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewSumMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewSumVisitRate
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = grMainViewSumVisitFact
        end>
      DataController.Summary.SummaryGroups = <
        item
          Links = <
            item
              Column = grMainViewGroupSotrudName
            end
            item
              Column = grMainViewSotrudName
            end>
          SummaryItems = <
            item
              Format = ',0.'
              Kind = skSum
              Position = spFooter
              FieldName = 'KolP'
              Column = grMainViewCntMonthPlan
            end
            item
              Format = ',0.'
              Kind = skSum
              Position = spFooter
              FieldName = 'KolF'
              Column = grMainViewCntMonthFact
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SummaP'
              Column = grMainViewSumMonthPlan
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SummaF'
              Column = grMainViewSumMonthFact
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DalP'
              Column = grMainViewCntDalMonthPlan
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DalF'
              Column = grMainViewCntDalMonthFact
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'KolPV'
              Column = grMainViewCntVisitPlan
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'KolFV'
              Column = grMainViewCntVisitFact
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SummaPV'
              Column = grMainViewSumVisitPlan
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SummaFV'
              Column = grMainViewSumVisitFact
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DalPV'
              Column = grMainViewCntDalVisitPlan
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DalFV'
              Column = grMainViewCntDalVisitFact
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewCntMonthRate
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewSumMonthRate
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewCntDalMonthRate
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewCntVisitRate
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewSumVisitRate
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = grMainViewCntDalVisitRate
            end
            item
              Format = '0'
              Kind = skCount
              Column = grMainViewTraidPoint
            end>
        end>
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.NestedBands = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderEndEllipsis = True
      OptionsView.Indicator = True
      Styles.Footer = cxStyle1
      Styles.Group = cxStyle2
      Bands = <
        item
          Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
          Hidden = True
          Options.HoldOwnColumnsOnly = True
          Width = 450
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 210
        end
        item
          Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 210
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 210
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 210
        end
        item
          Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 210
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 210
        end>
      object grMainViewGroupSotrudName: TcxGridDBBandedColumn
        Caption = #1043#1088#1091#1087#1087#1072' '#1072#1075#1077#1085#1090#1086#1074
        DataBinding.FieldName = 'GroupSotrudName'
        Visible = False
        GroupIndex = 0
        Options.Editing = False
        SortIndex = 1
        SortOrder = soAscending
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewSotrudName: TcxGridDBBandedColumn
        Caption = #1040#1075#1077#1085#1090
        DataBinding.FieldName = 'SotrudName'
        Visible = False
        GroupIndex = 1
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewTraidPoint: TcxGridDBBandedColumn
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        DataBinding.FieldName = 'TradePointName'
        Options.Editing = False
        Options.CellMerging = True
        Width = 210
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewPlanVisitCnt: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'. '#1087#1086#1089#1077#1097#1077#1085#1080#1081' '#1087#1083#1072#1085
        DataBinding.FieldName = 'P_Cnt'
        Options.Editing = False
        Width = 25
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object grMainViewCntMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerKol'
        Options.Editing = False
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'KolP'
        Options.Editing = False
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'KolF'
        Options.Editing = False
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewSumMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerSumma'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewSumMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'SummaP'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Width = 80
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewSumMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'SummaF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 80
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'Perdal'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'DalP'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 80
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'DalF'
        Options.Editing = False
        Width = 80
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerKolV'
        Options.Editing = False
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'KolPV'
        Options.Editing = False
        Width = 80
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'KolFV'
        Options.Editing = False
        Width = 80
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewSumVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerSummaV'
        Options.Editing = False
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewSumVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'SummaPV'
        Width = 80
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewSumVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'SummaFV'
        Width = 80
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerDalV'
        Options.Editing = False
        Styles.Content = cxStyle3
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'DalPV'
        Width = 80
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'DalFV'
        Width = 80
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object grMainLevel1: TcxGridLevel
      GridView = grMainView
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 784
    object AcExecute: TAction
      Caption = 'AcExecute'
      ImageIndex = 37
      ShortCut = 116
      OnExecute = AcExecuteExecute
    end
    object AcPrint: TAction
      Caption = 'AcPrint'
      ImageIndex = 0
    end
    object AcExit: TAction
      Caption = 'AcExit'
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object acDetails: TAction
      Caption = 'acDetails'
      ImageIndex = 1
      ShortCut = 114
      OnExecute = acDetailsExecute
    end
    object acOstatok: TAction
      Caption = #1054#1089#1090#1072#1090#1082#1080' '#1082#1083#1080#1077#1085#1090#1072
      ImageIndex = 45
      ShortCut = 115
      OnExecute = acOstatokExecute
    end
    object acFoto: TAction
      Caption = #1060#1086#1090#1086
      ImageIndex = 49
      OnExecute = acFotoExecute
    end
    object acDolg: TAction
      Caption = #1044#1086#1083#1075#1080
      ImageIndex = 51
      OnExecute = acDolgExecute
    end
  end
  object quVidNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select VidNaklNo, VidNaklName from vidNaklR')
    Left = 32
    Top = 384
    object quVidNaklRNo: TSmallintField
      FieldName = 'VidNaklNo'
    end
    object quVidNaklRName: TStringField
      FieldName = 'VidNaklName'
      FixedChar = True
      Size = 50
    end
  end
  object quSotrud: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    Filtered = True
    SQL.Strings = (
      'select SotrudNo,SotrudName,GroupNo,NotWork,EmployeeNo '
      'from Sotrud '
      'where %_where'
      'order by SotrudName')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 120
    Top = 320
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
    object quSotrudGroupNo: TSmallintField
      FieldName = 'GroupNo'
      Origin = 'BASE.Sotrud.GroupNo'
    end
    object quSotrudNotWork: TBooleanField
      FieldName = 'NotWork'
      Origin = 'BASE.Sotrud.NotWork'
    end
    object quSotrudEmployeeNo: TSmallintField
      FieldName = 'EmployeeNo'
      Origin = 'BASE.Sotrud.EmployeeNo'
    end
  end
  object dsPlanTR: TDataSource
    DataSet = spPlanTR
    Left = 296
    Top = 368
  end
  object cxGridViewRepository1: TcxGridViewRepository
    Left = 800
    Top = 264
  end
  object quGroupSotrud: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    Filtered = True
    SQL.Strings = (
      'select GroupSotrudNo, GroupSotrudName,GroupEmployeeNo '
      'from GroupSotrud'
      'where %_where'
      'order by GroupSotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 32
    Top = 320
    object quGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quGroupSotrudGroupEmployeeNo: TSmallintField
      FieldName = 'GroupEmployeeNo'
      Origin = 'BASE.GroupSotrud.GroupEmployeeNo'
    end
  end
  object spPlanTR: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = spPlanTRAfterOpen
    AfterClose = spPlanTRAfterClose
    OnCalcFields = spPlanTRCalcFields
    ProcedureName = 'PlanTradeRepresentatives'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@DatePlan'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 4000
        Value = '(0)'
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 50
        Value = '(1)'
      end
      item
        Name = '@AllPoints'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = True
      end
      item
        Name = '@TPFrom'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@TPTo'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@VisitByNaklR'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end
      item
        Name = '@VisitFrom'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@VisitTo'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@Mode'
        Attributes = [paNullable]
        DataType = ftSmallint
        Value = 0
      end>
    Left = 296
    Top = 312
    object spPlanTRGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Size = 50
    end
    object spPlanTRSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object spPlanTRSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 30
    end
    object spPlanTRTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
    end
    object spPlanTRTradePointName: TStringField
      FieldName = 'TradePointName'
      ReadOnly = True
      Size = 100
    end
    object spPlanTRKolP: TBCDField
      FieldName = 'KolP'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRSummaP: TBCDField
      FieldName = 'SummaP'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDalP: TBCDField
      FieldName = 'DalP'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRKolF: TBCDField
      FieldName = 'KolF'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRSummaF: TBCDField
      FieldName = 'SummaF'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDalF: TBCDField
      FieldName = 'DalF'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRKolFV: TBCDField
      FieldName = 'KolFV'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRSummaFV: TBCDField
      FieldName = 'SummaFV'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDalFV: TBCDField
      FieldName = 'DalFV'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRP_Cnt: TIntegerField
      FieldName = 'P_Cnt'
      ReadOnly = True
    end
    object spPlanTRPerKol: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerKol'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRPerSumma: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerSumma'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRPerdal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerDal'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRKolPV: TBCDField
      FieldKind = fkCalculated
      FieldName = 'KolPV'
      DisplayFormat = '0.00'
      Size = 0
      Calculated = True
    end
    object spPlanTRPerKolV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerKolV'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRSummaPV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaPV'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spPlanTRPerSummaV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerSummaV'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDalPV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'DalPV'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spPlanTRPerDalV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerDalV'
      DisplayFormat = '0.0'
      Calculated = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 688
    Top = 264
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCaptionText
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = 16776176
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
  end
  object spPlanTRDetail: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = spPlanTRDetailCalcFields
    ProcedureName = 'PlanTradeRepresentatives'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@DatePlan'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@Sotrud'
        Attributes = [paNullable]
        DataType = ftString
        Size = 4000
        Value = '(0)'
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 50
        Value = '(1)'
      end
      item
        Name = '@AllPoints'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = True
      end
      item
        Name = '@TPFrom'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@TPTo'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@VisitByNaklR'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end
      item
        Name = '@VisitFrom'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@VisitTo'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 42217d
      end
      item
        Name = '@Mode'
        Attributes = [paNullable]
        DataType = ftSmallint
        Value = 0
      end>
    Left = 400
    Top = 312
    object spPlanTRDetailPerKol: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerKol'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailPerSumma: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerSumma'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailPerDal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerDal'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailKolPV: TBCDField
      FieldKind = fkCalculated
      FieldName = 'KolPV'
      DisplayFormat = '0.00'
      Size = 0
      Calculated = True
    end
    object spPlanTRDetailPerKolV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerKolV'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailSummaPV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaPV'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spPlanTRDetailPerSummaV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerSummaV'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailDalPV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'DalPV'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spPlanTRDetailPerDalV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PerDalV'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spPlanTRDetailCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spPlanTRDetailNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object spPlanTRDetailGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Size = 50
    end
    object spPlanTRDetailSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object spPlanTRDetailSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 30
    end
    object spPlanTRDetailTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
    end
    object spPlanTRDetailTradePointName: TStringField
      FieldName = 'TradePointName'
      ReadOnly = True
      Size = 100
    end
    object spPlanTRDetailKolP: TBCDField
      FieldName = 'KolP'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRDetailSummaP: TBCDField
      FieldName = 'SummaP'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailDalP: TBCDField
      FieldName = 'DalP'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailKolF: TBCDField
      FieldName = 'KolF'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRDetailSummaF: TBCDField
      FieldName = 'SummaF'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailDalF: TBCDField
      FieldName = 'DalF'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailKolFV: TBCDField
      FieldName = 'KolFV'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spPlanTRDetailSummaFV: TBCDField
      FieldName = 'SummaFV'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailDalFV: TBCDField
      FieldName = 'DalFV'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spPlanTRDetailP_Cnt: TIntegerField
      FieldName = 'P_Cnt'
      ReadOnly = True
    end
  end
  object dsPlanTRDetail: TDataSource
    DataSet = spPlanTRDetail
    Left = 400
    Top = 368
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42283.547827615740000000
    ReportOptions.LastChange = 42283.630988113430000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 608
    Top = 256
    Datasets = <
      item
        DataSet = frxDBPlanDet
        DataSetName = 'frxDBPlanDet'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        DataSet = frxDBPlanDet
        DataSetName = 'frxDBPlanDet'
        RowCount = 0
        object Memo3: TfrxMemoView
          Width = 377.953000000000000000
          Height = 15.118120000000000000
          DataField = 'NameTovar'
          DataSet = frxDBPlanDet
          DataSetName = 'frxDBPlanDet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanDet."NameTovar"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 377.953000000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDet."PerKol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 415.748300000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDet."KolP"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 498.897960000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDet."KolF"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 582.047620000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDet."SummaP"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 668.976810000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDet."SummaF"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 154.960730000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBPlanDet."SotrudName">'
        object Memo1: TfrxMemoView
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPlanDet."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 200.315090000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBPlanDet."TradePointName">'
        object Memo2: TfrxMemoView
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanDet."TradePointName"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 64.252010000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Width = 377.953000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 377.953000000000000000
          Width = 204.094620000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KolName]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 377.953000000000000000
          Top = 15.118120000000010000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 415.748300000000000000
          Top = 15.118120000000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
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
        end
        object Memo8: TfrxMemoView
          Left = 498.897960000000000000
          Top = 15.118120000000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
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
        end
        object Memo10: TfrxMemoView
          Left = 582.047620000000000000
          Top = 15.118120000000010000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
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
        end
        object Memo11: TfrxMemoView
          Left = 668.976810000000000000
          Top = 15.118120000000010000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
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
        end
        object Memo12: TfrxMemoView
          Left = 582.047620000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 15.118120000000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          Left = 377.953000000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDet."KolP">,MasterData1) > 0,SUM(<frxDBPlanDe' +
              't."KolF">,MasterData1)  /  SUM(<frxDBPlanDet."KolP">,MasterData1' +
              ') *100 , 0)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 415.748300000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolP">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 498.897960000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolF">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 582.047620000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaP">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 668.976810000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaF">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Width = 377.953000000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' '#1056#1111#1056#1109' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#181':    ')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Left = 377.953000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDet."KolP">,MasterData1) > 0,SUM(<frxDBPlanDe' +
              't."KolF">,MasterData1)  /  SUM(<frxDBPlanDet."KolP">,MasterData1' +
              ') *100 , 0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 415.748300000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 498.897960000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 582.047620000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 668.976810000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108#1057#1107':       ')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 26.456710000000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          Left = 377.953000000000000000
          Top = 3.779530000000022000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDet."KolP">,MasterData1) > 0,SUM(<frxDBPlanDe' +
              't."KolF">,MasterData1)  /  SUM(<frxDBPlanDet."KolP">,MasterData1' +
              ') *100 , 0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 415.748300000000000000
          Top = 3.779530000000022000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 498.897960000000000000
          Top = 3.779530000000022000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."KolF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 582.047620000000000000
          Top = 3.779530000000022000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 668.976810000000000000
          Top = 3.779530000000022000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlan
          DataSetName = 'frxDBPlan'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanDet."SummaF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Top = 3.779530000000022000
          Width = 377.953000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' :       ')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBPlan: TfrxDBDataset
    UserName = 'frxDBPlan'
    CloseDataSource = False
    DataSet = spPlanTR
    Left = 608
    Top = 304
  end
  object frxDBPlanDet: TfrxDBDataset
    UserName = 'frxDBPlanDet'
    CloseDataSource = False
    DataSet = spPlanTRDetail
    Left = 608
    Top = 360
  end
  object PopupMenu1: TPopupMenu
    Left = 208
    Top = 328
    object N1: TMenuItem
      Caption = #1055#1077#1095#1072#1090#1100' '#1087#1086' '#1090#1086#1095#1082#1072#1084
      ImageIndex = 0
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1055#1077#1095#1072#1090#1100' '#1087#1086' '#1090#1086#1074#1072#1088#1072#1084
      ImageIndex = 0
      OnClick = N2Click
    end
  end
end
