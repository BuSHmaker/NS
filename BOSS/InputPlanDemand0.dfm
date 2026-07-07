object fmInputPlanDemand: TfmInputPlanDemand
  Left = 306
  Top = 195
  Width = 696
  Height = 480
  Caption = #1055#1083#1072#1085#1099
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 684
      end>
    Ctl3D = False
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 671
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object seYear: TRxSpinEdit
        Left = 0
        Top = 0
        Width = 60
        Height = 22
        Value = 2006.000000000000000000
        TabOrder = 3
      end
      object cbMonth: TComboBox
        Left = 60
        Top = 0
        Width = 85
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 2
        Items.Strings = (
          #1103#1085#1074#1072#1088#1100
          #1092#1077#1074#1088#1072#1083#1100
          #1084#1072#1088#1090
          #1072#1087#1088#1077#1083#1100
          #1084#1072#1081
          #1080#1102#1085#1100
          #1080#1102#1083#1100
          #1072#1074#1075#1091#1089#1090
          #1089#1077#1085#1090#1103#1073#1088#1100
          #1086#1082#1090#1103#1073#1088#1100
          #1085#1086#1103#1073#1088#1100
          #1076#1077#1082#1072#1073#1088#1100)
      end
      object chCBPoints: TcxCheckComboBox
        Left = 145
        Top = 0
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 189
        Properties.Items = <
          item
            Description = 'd'
            ShortDescription = 'dd'
          end>
        TabOrder = 0
        OnKeyPress = chCBPointsKeyPress
        Width = 224
      end
      object Label1: TLabel
        Left = 369
        Top = 0
        Width = 57
        Height = 22
        AutoSize = False
        Caption = #1055#1088#1080#1093#1086#1076#1085#1099#1077
      end
      object chCBVidNaklP: TcxCheckComboBox
        Left = 426
        Top = 0
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 46
        Properties.Items = <
          item
            Description = #1050#1072#1089#1089#1072
            ShortDescription = #1050#1072#1089#1089#1072
            Tag = 1
          end
          item
            Description = #1041#1072#1085#1082
            ShortDescription = #1041#1072#1085#1082
            Tag = 2
          end
          item
            Description = #1050#1040#1057#1057#1040
            ShortDescription = #1050#1040#1057#1057#1040
            Tag = 3
          end
          item
            Description = #1041#1091#1093
            ShortDescription = #1041#1091#1093
            Tag = 4
          end>
        TabOrder = 1
        OnKeyPress = chCBPointsKeyPress
        Width = 143
      end
      object ToolButton1: TToolButton
        Left = 569
        Top = 0
        Action = acExecute
      end
      object ToolButton2: TToolButton
        Left = 592
        Top = 0
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 615
        Top = 0
        Action = acExit
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 61
    Width = 688
    Height = 385
    Align = alClient
    PopupMenu = PopupMenu1
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = AcActSverkiExecute
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsInputPlanDemand
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
        end>
      DataController.Summary.SummaryGroups = <
        item
          Links = <>
          SummaryItems = <>
        end
        item
          Links = <>
          SummaryItems = <>
        end>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 45
      object cxGrid1DBTableView1CompanyName: TcxGridDBColumn
        DataBinding.FieldName = 'CompanyName'
      end
      object cxGrid1DBTableView1PointName: TcxGridDBColumn
        DataBinding.FieldName = 'PointName'
      end
      object cxGrid1DBTableView1NameTovar: TcxGridDBColumn
        DataBinding.FieldName = 'NameTovar'
      end
      object cxGrid1DBTableView1BarCode: TcxGridDBColumn
        DataBinding.FieldName = 'BarCode'
      end
      object cxGrid1DBTableView1PriceIn: TcxGridDBColumn
        DataBinding.FieldName = 'PriceIn'
      end
      object cxGrid1DBTableView1Liters: TcxGridDBColumn
        DataBinding.FieldName = 'Liters'
      end
      object cxGrid1DBTableView1PointNo: TcxGridDBColumn
        DataBinding.FieldName = 'PointNo'
      end
      object cxGrid1DBTableView1OstKol: TcxGridDBColumn
        DataBinding.FieldName = 'OstKol'
      end
      object cxGrid1DBTableView1OstDal: TcxGridDBColumn
        DataBinding.FieldName = 'OstDal'
      end
      object cxGrid1DBTableView1OstSum: TcxGridDBColumn
        DataBinding.FieldName = 'OstSum'
      end
      object cxGrid1DBTableView1SaleKol: TcxGridDBColumn
        DataBinding.FieldName = 'SaleKol'
      end
      object cxGrid1DBTableView1SaleDal: TcxGridDBColumn
        DataBinding.FieldName = 'SaleDal'
      end
      object cxGrid1DBTableView1SaleSum: TcxGridDBColumn
        DataBinding.FieldName = 'SaleSum'
      end
      object cxGrid1DBTableView1BuyPredKol: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPredKol'
      end
      object cxGrid1DBTableView1BuyPredSum: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPredSum'
      end
      object cxGrid1DBTableView1BuyPredDal: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPredDal'
      end
      object cxGrid1DBTableView1BuyCurKol: TcxGridDBColumn
        DataBinding.FieldName = 'BuyCurKol'
      end
      object cxGrid1DBTableView1BuyCurSum: TcxGridDBColumn
        DataBinding.FieldName = 'BuyCurSum'
      end
      object cxGrid1DBTableView1BuyCurDal: TcxGridDBColumn
        DataBinding.FieldName = 'BuyCurDal'
      end
      object cxGrid1DBTableView1DemandNotPrihKol: TcxGridDBColumn
        DataBinding.FieldName = 'DemandNotPrihKol'
      end
      object cxGrid1DBTableView1DemandNotPrihSum: TcxGridDBColumn
        DataBinding.FieldName = 'DemandNotPrihSum'
      end
      object cxGrid1DBTableView1DemandNotPrihDal: TcxGridDBColumn
        DataBinding.FieldName = 'DemandNotPrihDal'
      end
      object cxGrid1DBTableView1BuyPlanKol: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPlanKol'
      end
      object cxGrid1DBTableView1BuyPlanSum: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPlanSum'
      end
      object cxGrid1DBTableView1BuyPlanDal: TcxGridDBColumn
        DataBinding.FieldName = 'BuyPlanDal'
      end
      object cxGrid1DBTableView1SumBuyPlanKol: TcxGridDBColumn
        DataBinding.FieldName = 'SumBuyPlanKol'
      end
      object cxGrid1DBTableView1SumBuyPlanSum: TcxGridDBColumn
        DataBinding.FieldName = 'SumBuyPlanSum'
      end
      object cxGrid1DBTableView1SumBuyPlanDal: TcxGridDBColumn
        DataBinding.FieldName = 'SumBuyPlanDal'
      end
    end
    object cxGrid1DBBandedTableView1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsInputPlanDemand
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'OstKol'
          Column = cxGrid1DBBandedTableView1OstKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'OstDal'
          Column = cxGrid1DBBandedTableView1OstDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'OstSum'
          Column = cxGrid1DBBandedTableView1OstSum
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SaleKol'
          Column = cxGrid1DBBandedTableView1SaleKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SaleDal'
          Column = cxGrid1DBBandedTableView1SaleDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SaleSum'
          Column = cxGrid1DBBandedTableView1SaleSum
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyCurKol'
          Column = cxGrid1DBBandedTableView1BuyCurKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyCurDal'
          Column = cxGrid1DBBandedTableView1BuyCurDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyCurSum'
          Column = cxGrid1DBBandedTableView1BuyCurSum
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPredKol'
          Column = cxGrid1DBBandedTableView1BuyPredKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPredDal'
          Column = cxGrid1DBBandedTableView1BuyPredDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPredSum'
          Column = cxGrid1DBBandedTableView1BuyPredSum
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPlanKol'
          Column = cxGrid1DBBandedTableView1BuyPlanKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPlanDal'
          Column = cxGrid1DBBandedTableView1BuyPlanDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'BuyPlanSum'
          Column = cxGrid1DBBandedTableView1BuyPlanSum
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'DemandNotPrihKol'
          Column = cxGrid1DBBandedTableView1DemandNotPrihKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'DemandNotPrihDal'
          Column = cxGrid1DBBandedTableView1DemandNotPrihDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'DemandNotPrihSum'
          Column = cxGrid1DBBandedTableView1DemandNotPrihSum
        end
        item
          Format = ',0.00'
          Column = cxGrid1DBBandedTableView1PercentUP
        end
        item
          Format = ',0.00'
          Column = cxGrid1DBBandedTableView1PercentExec
        end>
      DataController.Summary.SummaryGroups = <
        item
          Links = <
            item
            end
            item
              Column = cxGrid1DBBandedTableView1CompanyName
            end
            item
              Column = cxGrid1DBBandedTableView1PointName
            end
            item
              Column = cxGrid1DBBandedTableView1NameTovar
            end>
          SummaryItems = <
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'OstKol'
              Column = cxGrid1DBBandedTableView1OstKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'OstDal'
              Column = cxGrid1DBBandedTableView1OstDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'OstSum'
              Column = cxGrid1DBBandedTableView1OstSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SaleKol'
              Column = cxGrid1DBBandedTableView1SaleKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SaleDal'
              Column = cxGrid1DBBandedTableView1SaleDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'SaleSum'
              Column = cxGrid1DBBandedTableView1SaleSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyCurKol'
              Column = cxGrid1DBBandedTableView1BuyCurKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyCurDal'
              Column = cxGrid1DBBandedTableView1BuyCurDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyCurSum'
              Column = cxGrid1DBBandedTableView1BuyCurSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPlanKol'
              Column = cxGrid1DBBandedTableView1BuyPlanKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPlanDal'
              Column = cxGrid1DBBandedTableView1BuyPlanDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPlanSum'
              Column = cxGrid1DBBandedTableView1BuyPlanSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPredKol'
              Column = cxGrid1DBBandedTableView1BuyPredKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPredDal'
              Column = cxGrid1DBBandedTableView1BuyPredDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'BuyPredSum'
              Column = cxGrid1DBBandedTableView1BuyPredSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DemandNotPrihKol'
              Column = cxGrid1DBBandedTableView1DemandNotPrihKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DemandNotPrihDal'
              Column = cxGrid1DBBandedTableView1DemandNotPrihDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'DemandNotPrihSum'
              Column = cxGrid1DBBandedTableView1DemandNotPrihSum
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
            end>
        end>
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfVisibleWhenExpanded
      Styles.Footer = dmDataModule.cxStyle4
      Styles.Group = dmDataModule.cxStyle3
      Bands = <
        item
          Width = 215
        end
        item
          Caption = #1054#1089#1090#1072#1090#1082#1080
        end
        item
          Caption = #1055#1088#1086#1076#1072#1078#1080
        end
        item
          Caption = #1047#1072#1082#1091#1087#1082#1080
        end
        item
          Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1077
          Position.BandIndex = 3
          Position.ColIndex = 1
        end
        item
          Caption = #1055#1083#1072#1085
          Position.BandIndex = 3
          Position.ColIndex = 2
        end
        item
          Caption = #1058#1077#1082#1091#1097#1080#1077
          Position.BandIndex = 3
          Position.ColIndex = 0
        end
        item
          Caption = #1053#1077' '#1074#1099#1087#1086#1083#1085#1077#1085#1085#1099#1077
          Position.BandIndex = 3
          Position.ColIndex = 3
        end
        item
          Caption = '% '#1087#1088#1080#1088#1086#1089#1090#1072
        end
        item
          Caption = '% '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1103
        end>
      object cxGrid1DBBandedTableView1CompanyName: TcxGridDBBandedColumn
        Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
        DataBinding.FieldName = 'CompanyName'
        Visible = False
        GroupIndex = 0
        Width = 90
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PointName: TcxGridDBBandedColumn
        Caption = #1060#1080#1083#1080#1072#1083#1099
        DataBinding.FieldName = 'PointName'
        Visible = False
        GroupIndex = 1
        Width = 90
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1NameTovar: TcxGridDBBandedColumn
        Caption = #1058#1086#1074#1072#1088
        DataBinding.FieldName = 'NameTovar'
        Width = 120
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1OstKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'OstKol'
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1OstDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'OstDal'
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1OstSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'OstSum'
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1SaleKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'SaleKol'
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1SaleDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'SaleDal'
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1SaleSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'SaleSum'
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPredKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'BuyPredKol'
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPredDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'BuyPredDal'
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPredSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'BuyPredSum'
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPlanKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'BuyPlanKol'
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPlanDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'BuyPlanDal'
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyPlanSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'BuyPlanSum'
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyCurKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'BuyCurKol'
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyCurDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'BuyCurDal'
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1BuyCurSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'BuyCurSum'
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1DemandNotPrihKol: TcxGridDBBandedColumn
        Caption = #1050#1086#1083'-'#1074#1086
        DataBinding.FieldName = 'DemandNotPrihKol'
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1DemandNotPrihDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'DemandNotPrihDal'
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1DemandNotPrihSum: TcxGridDBBandedColumn
        Caption = #1057#1091#1084#1084#1072
        DataBinding.FieldName = 'DemandNotPrihSum'
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PercentUP: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PercentUp'
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
        IsCaptionAssigned = True
      end
      object cxGrid1DBBandedTableView1PercentExec: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PercentExec'
        Position.BandIndex = 9
        Position.ColIndex = 0
        Position.RowIndex = 0
        IsCaptionAssigned = True
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBBandedTableView1
    end
  end
  object CoolBar2: TCoolBar
    Left = 0
    Top = 28
    Width = 688
    Height = 33
    AutoSize = True
    Bands = <
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 29
        Width = 684
      end>
    object ToolBar2: TToolBar
      Left = 9
      Top = 0
      Width = 671
      Height = 29
      ButtonHeight = 21
      Caption = 'ToolBar2'
      TabOrder = 0
      object chCBPost: TcxCheckComboBox
        Left = 0
        Top = 2
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 46
        Properties.Items = <
          item
            Description = #1050#1072#1089#1089#1072
            ShortDescription = #1050#1072#1089#1089#1072
            Tag = 1
          end
          item
            Description = #1041#1072#1085#1082
            ShortDescription = #1041#1072#1085#1082
            Tag = 2
          end
          item
            Description = #1050#1040#1057#1057#1040
            ShortDescription = #1050#1040#1057#1057#1040
            Tag = 3
          end
          item
            Description = #1041#1091#1093
            ShortDescription = #1041#1091#1093
            Tag = 4
          end>
        TabOrder = 1
        OnKeyPress = chCBPointsKeyPress
        Width = 425
      end
      object Label2: TLabel
        Left = 425
        Top = 2
        Width = 56
        Height = 21
        AutoSize = False
        Caption = #1056#1072#1089#1093#1086#1076#1085#1099#1077
      end
      object chCBVidNaklR: TcxCheckComboBox
        Left = 481
        Top = 2
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 189
        Properties.Items = <
          item
            Description = 'd'
            ShortDescription = 'dd'
          end>
        TabOrder = 0
        OnKeyPress = chCBPointsKeyPress
        Width = 178
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 96
    Top = 104
    object acExecute: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = acExecuteExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
  object spInputPlanDemand: TStoredProc
    CachedUpdates = True
    BeforePost = spInputPlanDemandBeforePost
    OnCalcFields = spInputPlanDemandCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanDemand'
    UpdateObject = upInputPlanDemand
    Left = 96
    Top = 160
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DatePlan'
        ParamType = ptInput
        Value = 38718d
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@VidNaklP'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@OKPOs'
        ParamType = ptInput
        Value = '('#39'555555555'#39')'
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = '#Tovar.CompanyName, #Tmp.PointNo, #Tovar.NameTovar'
      end>
    object spInputPlanDemandBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spInputPlanDemandPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spInputPlanDemandNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spInputPlanDemandLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spInputPlanDemandPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spInputPlanDemandOstKol: TBCDField
      FieldName = 'OstKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandOstDal: TBCDField
      FieldName = 'OstDal'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandOstSum: TBCDField
      FieldName = 'OstSum'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandSaleKol: TBCDField
      FieldName = 'SaleKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandSaleDal: TBCDField
      FieldName = 'SaleDal'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandSaleSum: TBCDField
      FieldName = 'SaleSum'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyPredKol: TBCDField
      FieldName = 'BuyPredKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyPredSum: TBCDField
      FieldName = 'BuyPredSum'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyPredDal: TBCDField
      FieldName = 'BuyPredDal'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyCurKol: TBCDField
      FieldName = 'BuyCurKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyCurSum: TBCDField
      FieldName = 'BuyCurSum'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyCurDal: TBCDField
      FieldName = 'BuyCurDal'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandDemandNotPrihKol: TBCDField
      FieldName = 'DemandNotPrihKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandDemandNotPrihSum: TBCDField
      FieldName = 'DemandNotPrihSum'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandDemandNotPrihDal: TBCDField
      FieldName = 'DemandNotPrihDal'
      Precision = 32
      Size = 3
    end
    object spInputPlanDemandBuyPlanKol: TBCDField
      FieldName = 'BuyPlanKol'
      OnChange = spInputPlanDemandBuyPlanKolChange
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandBuyPlanSum: TBCDField
      FieldName = 'BuyPlanSum'
      OnChange = spInputPlanDemandBuyPlanSumChange
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandBuyPlanDal: TBCDField
      FieldName = 'BuyPlanDal'
      OnChange = spInputPlanDemandBuyPlanDalChange
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandSumBuyPlanKol: TBCDField
      FieldName = 'SumBuyPlanKol'
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandSumBuyPlanSum: TBCDField
      FieldName = 'SumBuyPlanSum'
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandSumBuyPlanDal: TBCDField
      FieldName = 'SumBuyPlanDal'
      Precision = 18
      Size = 3
    end
    object spInputPlanDemandPercentExec: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentExec'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spInputPlanDemandPercentUp: TBCDField
      FieldName = 'PercentUp'
      OnChange = spInputPlanDemandPercentUpChange
      Precision = 32
      Size = 16
    end
  end
  object quPoints: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select PointNo, PointName from Points')
    Left = 40
    Top = 136
    object quPointsPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Points.PointNo'
    end
    object quPointsPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
  end
  object dsInputPlanDemand: TDataSource
    DataSet = spInputPlanDemand
    Left = 88
    Top = 208
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38948.512783669000000000
    ReportOptions.LastChange = 39049.691434097220000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 184
    Top = 176
    Datasets = <
      item
        DataSet = frxDBInputPlanDemand
        DataSetName = 'frxDBInputPlanDemand'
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
      VGuides.Strings = (
        '226,7718'
        '264,5671'
        '298,58287'
        '347,71676'
        '997,79592')
      object ReportTitle1: TfrxReportTitle
        Height = 185.196970000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 15.118120000000000000
          Width = 1028.032160000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 11.338590000000000000
          Top = 86.929190000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#164#1056#1105#1056#187#1056#1105#1056#176#1056#187#1057#8249':')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Align = baWidth
          Top = 113.385900000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Points]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 11.338590000000000000
          Top = 136.063080000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108#1056#1105)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baWidth
          Top = 158.740260000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Posts]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 11.338590000000000000
          Top = 34.015770000000010000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111#1057#8249' '#1057#1026#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1056#1029#1057#8249#1057#8230' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1057#8230':')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 11.338590000000000000
          Top = 60.472480000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111#1057#8249' '#1056#1111#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1029#1057#8249#1057#8230' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1057#8230':')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 222.992270000000000000
          Top = 34.015770000000010000
          Width = 812.598950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[VidNaklRs]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 222.992270000000000000
          Top = 60.472480000000000000
          Width = 812.598950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[VidNaklPs]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 79.370130000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
          Width = 226.771800000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 226.771800000000000000
          Top = 3.779529999999994000
          Width = 120.944881890000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 226.771800000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 264.567100000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 298.582870000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 347.716760000000000000
          Top = 3.779529999999994000
          Width = 120.944881890000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 347.716760000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 385.512060000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 419.527830000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 468.661720000000000000
          Top = 22.677179999999990000
          Width = 120.944881890000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 468.661720000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 506.457020000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 540.472790000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 468.661720000000000000
          Top = 3.779529999999994000
          Width = 483.779761890000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1057#1107#1056#1111#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 589.606680000000000000
          Top = 22.677179999999990000
          Width = 120.944881890000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 589.606680000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 627.401980000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 661.417750000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 710.551640000000000000
          Top = 22.677179999999990000
          Width = 120.944881890000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 710.551640000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 748.346940000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 782.362710000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 831.496600000000000000
          Top = 22.677179999999990000
          Width = 120.944881890000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1030#1057#8249#1056#1111#1056#1109#1056#187#1056#1029#1056#181#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 831.496600000000000000
          Top = 45.354360000000010000
          Width = 37.795275590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 869.291900000000000000
          Top = 45.354360000000010000
          Width = 34.015718740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 903.307670000000000000
          Top = 45.354360000000010000
          Width = 49.133838740000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 952.441560000000000000
          Top = 3.779529999999994000
          Width = 45.354281890000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '
            #1056#1111#1057#1026#1056#1105'-'
            #1057#1026#1056#1109#1057#1027'-'
            #1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 997.795920000000000000
          Top = 3.779529999999994000
          Width = 45.354281890000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1030#1057#8249'-'
            #1056#1111#1056#1109#1056#187'-'
            #1056#1029#1056#181'-'
            #1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 457.323130000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBInputPlanDemand
        DataSetName = 'frxDBInputPlanDemand'
        RowCount = 0
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 226.771800000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."OstKol"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."NameTovar"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 264.567151260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."OstDal"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 298.582870000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."OstSum"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 347.716760000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."SaleKol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 385.512111260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."SaleDal"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 419.527830000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."SaleSum"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 468.661720000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyPredKol"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 506.457071260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyPredDal"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 540.472790000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyPredSum"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 589.606680000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyPlanKol"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 627.402031260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyPlanDal"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 661.417750000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."SumBuyPlanSum"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."DemandNotPrihKol"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 869.291951260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."DemandNotPrihDal"]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 903.307670000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."DemandNotPrihSum"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 710.551640000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyCurKol"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 748.346991260000000000
          Width = 34.015718740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyCurDal"]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 782.362710000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."BuyCurSum"]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 952.441611260000000000
          Width = 45.354308740000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."PercentUp"]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 997.795920000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."PercentExec"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 608.504330000000000000
        Width = 1046.929810000000000000
        object Memo68: TfrxMemoView
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 226.771800000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 264.567151260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 298.582870000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 347.716760000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          Left = 385.512111260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          Left = 419.527830000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          Left = 468.661720000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo107: TfrxMemoView
          Left = 506.457071260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          Left = 540.472790000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          Left = 589.606680000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          Left = 627.402031260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo111: TfrxMemoView
          Left = 661.417750000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo112: TfrxMemoView
          Left = 710.551640000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo113: TfrxMemoView
          Left = 748.346991260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo114: TfrxMemoView
          Left = 782.362710000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo115: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo116: TfrxMemoView
          Left = 869.291951260000000000
          Width = 34.015718740000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo117: TfrxMemoView
          Left = 903.307670000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo120: TfrxMemoView
          Left = 952.441560000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)/SUM(<frxDBI' +
              'nputPlanDemand."BuyPredSum">,MasterData1),0)]')
          ParentFont = False
        end
        object Memo123: TfrxMemoView
          Left = 997.795920000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)/SUM(<frxDBIn' +
              'putPlanDemand."BuyPlanSum">,MasterData1),0)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 366.614410000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBInputPlanDemand."CompanyName"'
        object Memo30: TfrxMemoView
          Left = 3.779530000000000000
          Width = 827.717070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 411.968770000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBInputPlanDemand."PointNo"'
        object Memo31: TfrxMemoView
          Left = 15.118120000000000000
          Width = 831.496600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBInputPlanDemand."PointName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 15.118110240000000000
        Top = 532.913730000000000000
        Width = 1046.929810000000000000
        object Memo11: TfrxMemoView
          Left = 226.771800000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 264.567151260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 298.582870000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 347.716760000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 385.512111260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 419.527830000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 468.661720000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Left = 506.457071260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 540.472790000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          Left = 589.606680000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 627.402031260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 661.417750000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 710.551640000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 748.346991260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 782.362710000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 869.291951260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 903.307670000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo118: TfrxMemoView
          Left = 952.441560000000000000
          Width = 45.354360000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)/SUM(<frxDBI' +
              'nputPlanDemand."BuyPredSum">,MasterData1),0)]')
          ParentFont = False
        end
        object Memo121: TfrxMemoView
          Left = 997.795920000000000000
          Width = 45.354360000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)/SUM(<frxDBIn' +
              'putPlanDemand."BuyPlanSum">,MasterData1),0)]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Width = 226.771800000000000000
          Height = 15.118110240000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1035':')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 15.118120000000000000
        Top = 495.118430000000000000
        Width = 1046.929810000000000000
        object Memo9: TfrxMemoView
          Width = 226.771800000000000000
          Height = 15.118110240000000000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#8222#1056#1105#1056#187#1056#1105#1056#176#1056#187#1057#1107':')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          Left = 226.771800000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          Left = 264.567151260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          Left = 298.582870000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."OstSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Left = 347.716760000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          Left = 385.512111260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          Left = 419.527830000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."SaleSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          Left = 468.661720000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          Left = 506.457071260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          Left = 540.472790000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          Left = 589.606680000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          Left = 627.402031260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          Left = 661.417750000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          Left = 710.551640000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          Left = 748.346991260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          Left = 782.362710000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          Left = 869.291951260000000000
          Width = 34.015718740000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihDal">,MasterData1)]')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          Left = 903.307670000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBInputPlanDemand."DemandNotPrihSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo119: TfrxMemoView
          Left = 952.441560000000000000
          Width = 45.354360000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPredSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)/SUM(<frxDBI' +
              'nputPlanDemand."BuyPredSum">,MasterData1),0)]')
          ParentFont = False
        end
        object Memo122: TfrxMemoView
          Left = 997.795920000000000000
          Width = 45.354360000000000000
          Height = 15.118110236220500000
          DataSet = frxDBInputPlanDemand
          DataSetName = 'frxDBInputPlanDemand'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBInputPlanDemand."BuyPlanSum">,MasterData1)>0,100*' +
              'SUM(<frxDBInputPlanDemand."BuyCurSum">,MasterData1)/SUM(<frxDBIn' +
              'putPlanDemand."BuyPlanSum">,MasterData1),0)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBInputPlanDemand: TfrxDBDataset
    UserName = 'frxDBInputPlanDemand'
    CloseDataSource = False
    DataSet = spInputPlanDemand
    Left = 280
    Top = 192
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 216
    object N1: TMenuItem
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      Hint = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      ImageIndex = 6
      OnClick = AcActSverkiExecute
    end
  end
  object upInputPlanDemand: TUpdateSQL
    ModifySQL.Strings = (
      'update PlanDemandDetail'
      'set'
      '  PlanNo = :PlanNo,'
      '  BarCode = :BarCode,'
      '  PlanKol = :PlanKol,'
      '  PlanDal = :PlanDal,'
      '  PlanSum = :PlanSum'
      'where'
      '  PlanNo = :OLD_PlanNo')
    InsertSQL.Strings = (
      'insert into PlanDemandDetail'
      '  (PlanNo, BarCode, PlanKol, PlanDal, PlanSum)'
      'values'
      '  (:PlanNo, :BarCode, :PlanKol, :PlanDal, :PlanSum)')
    DeleteSQL.Strings = (
      'delete from PlanDemandDetail'
      'where'
      '  PlanNo = :OLD_PlanNo')
    Left = 88
    Top = 272
  end
  object quPlanDemand: TQuery
    CachedUpdates = True
    BeforePost = quPlanDemandBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT PlanNo, DatePlan, CompanyName, PointNo, '
      '              PlanKol, PlanDal, PlanSum '
      'FROM PlanDemand'
      'WHERE  DatePlan = :DatePlan  AND'
      '              CompanyName = :CompanyName AND'
      '              PointNo  = :PointNo')
    UpdateObject = upPlanDemand
    Left = 456
    Top = 200
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CompanyName'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end>
    object quPlanDemandPlanNo: TIntegerField
      FieldName = 'PlanNo'
      Origin = 'BASE.PlanDemand.PlanNo'
    end
    object quPlanDemandDatePlan: TDateTimeField
      FieldName = 'DatePlan'
      Origin = 'BASE.PlanDemand.DatePlan'
    end
    object quPlanDemandCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.PlanDemand.CompanyName'
      FixedChar = True
    end
    object quPlanDemandPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.PlanDemand.PointNo'
    end
    object quPlanDemandPlanKol: TBCDField
      FieldName = 'PlanKol'
      Origin = 'BASE.PlanDemand.PlanKol'
      Precision = 18
      Size = 3
    end
    object quPlanDemandPlanDal: TBCDField
      FieldName = 'PlanDal'
      Origin = 'BASE.PlanDemand.PlanDal'
      Precision = 18
      Size = 3
    end
    object quPlanDemandPlanSum: TBCDField
      FieldName = 'PlanSum'
      Origin = 'BASE.PlanDemand.PlanSum'
      Precision = 18
      Size = 3
    end
  end
  object upPlanDemand: TUpdateSQL
    ModifySQL.Strings = (
      'update PlanDemand'
      'set'
      '  PlanNo = :PlanNo,'
      '  DatePlan = :DatePlan,'
      '  CompanyName = :CompanyName,'
      '  PointNo = :PointNo,'
      '  PlanKol = :PlanKol,'
      '  PlanDal = :PlanDal,'
      '  PlanSum = :PlanSum'
      'where'
      '  PlanNo = :OLD_PlanNo')
    InsertSQL.Strings = (
      'insert into PlanDemand'
      
        '  (PlanNo, DatePlan, CompanyName, PointNo, PlanKol, PlanDal, Pla' +
        'nSum)'
      'values'
      
        '  (:PlanNo, :DatePlan, :CompanyName, :PointNo, :PlanKol, :PlanDa' +
        'l, :PlanSum)')
    DeleteSQL.Strings = (
      'delete from PlanDemand'
      'where'
      '  PlanNo = :OLD_PlanNo')
    Left = 456
    Top = 256
  end
  object quPlanDemandDetail: TQuery
    CachedUpdates = True
    BeforePost = quPlanDemandDetailBeforePost
    BeforeDelete = quPlanDemandDetailBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT PlanNo, BarCode, PlanKol, PlanDal, PlanSum '
      'FROM PlanDemandDetail'
      'WHERE PlanNo = :PlanNo AND'
      '             BarCode=:BarCode')
    UpdateObject = upPlanDemandDetail
    Left = 560
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PlanNo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'BarCode'
        ParamType = ptInput
      end>
    object quPlanDemandDetailPlanNo: TIntegerField
      FieldName = 'PlanNo'
      Origin = 'BASE.PlanDemandDetail.PlanNo'
    end
    object quPlanDemandDetailBarCode: TStringField
      FieldName = 'BarCode'
      Origin = 'BASE.PlanDemandDetail.BarCode'
      FixedChar = True
    end
    object quPlanDemandDetailPlanKol: TBCDField
      FieldName = 'PlanKol'
      Origin = 'BASE.PlanDemandDetail.PlanKol'
      Precision = 18
      Size = 3
    end
    object quPlanDemandDetailPlanDal: TBCDField
      FieldName = 'PlanDal'
      Origin = 'BASE.PlanDemandDetail.PlanDal'
      Precision = 18
      Size = 3
    end
    object quPlanDemandDetailPlanSum: TBCDField
      FieldName = 'PlanSum'
      Origin = 'BASE.PlanDemandDetail.PlanSum'
      Precision = 18
      Size = 3
    end
  end
  object upPlanDemandDetail: TUpdateSQL
    ModifySQL.Strings = (
      'update PlanDemandDetail'
      'set'
      '  PlanNo = :PlanNo,'
      '  BarCode = :BarCode,'
      '  PlanKol = :PlanKol,'
      '  PlanDal = :PlanDal,'
      '  PlanSum = :PlanSum'
      'where'
      '  PlanNo = :OLD_PlanNo and'
      '  BarCode = :OLD_BarCode')
    InsertSQL.Strings = (
      'insert into PlanDemandDetail'
      '  (PlanNo, BarCode, PlanKol, PlanDal, PlanSum)'
      'values'
      '  (:PlanNo, :BarCode, :PlanKol, :PlanDal, :PlanSum)')
    DeleteSQL.Strings = (
      'delete from PlanDemandDetail'
      'where'
      '  PlanNo = :OLD_PlanNo and'
      '  BarCode = :OLD_BarCode')
    Left = 560
    Top = 264
  end
end
