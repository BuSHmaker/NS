object fmInputPlanCompany2: TfmInputPlanCompany2
  Left = 98
  Top = 204
  Width = 865
  Height = 500
  Caption = #1055#1083#1072#1085' '#1087#1086' '#1041#1088#1077#1085#1076#1072#1084' 2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 16
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 857
    Height = 30
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 26
        Width = 853
      end>
    Ctl3D = False
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 840
      Height = 26
      AutoSize = True
      ButtonHeight = 24
      Caption = 'ToolBar1'
      Ctl3D = True
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        840
        24)
      object MBox: TComboBox
        Left = 0
        Top = 0
        Width = 145
        Height = 24
        Style = csDropDownList
        Ctl3D = True
        DropDownCount = 12
        ItemHeight = 16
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
      object ComboEdit1: TComboEdit
        Left = 210
        Top = 0
        Width = 239
        Height = 24
        Hint = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1103
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
      object cxChCBVidNaklR: TcxCheckComboBox
        Left = 449
        Top = 0
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.Items = <>
        TabOrder = 3
        Width = 285
      end
      object ToolButton1: TToolButton
        Left = 734
        Top = 0
        Action = AcExecute
      end
      object ToolButton2: TToolButton
        Left = 757
        Top = 0
        Caption = 'AcPrint'
        DropdownMenu = PopupMenu1
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton3: TToolButton
        Left = 797
        Top = 0
        Action = AcExit
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 30
    Width = 857
    Height = 437
    Align = alClient
    PopupMenu = PopupMenu2
    TabOrder = 0
    object cxGrid1DBBandedTableView1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsInputPlanSotrudCompany
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PredSumma'
          Column = cxGrid1DBBandedTableView1PredSumma
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PredKol'
          Column = cxGrid1DBBandedTableView1PredKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PredKolPoint'
          Column = cxGrid1DBBandedTableView1PredKolPoint
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PredKolPos'
          Column = cxGrid1DBBandedTableView1PredKolPos
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PlanSumma'
          Column = cxGrid1DBBandedTableView1PlanSumma
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PlanKol'
          Column = cxGrid1DBBandedTableView1PlanKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PlanKolPoint'
          Column = cxGrid1DBBandedTableView1PlanKolPoint
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PlanKolPos'
          Column = cxGrid1DBBandedTableView1PlanKolPos
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'CurrSumma'
          Column = cxGrid1DBBandedTableView1CurrSumma
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'CurrKol'
          Column = cxGrid1DBBandedTableView1CurrKol
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'CurrKolPoint'
          Column = cxGrid1DBBandedTableView1CurrKolPoint
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'CurrKolPos'
          Column = cxGrid1DBBandedTableView1CurrKolPos
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'CurrDall'
          Column = cxGrid1DBBandedTableView1CurrDall
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PlanDall'
          Column = cxGrid1DBBandedTableView1PlanDal
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'PredDall'
          Column = cxGrid1DBBandedTableView1PredDall
        end>
      DataController.Summary.SummaryGroups = <
        item
          Links = <
            item
              Column = cxGrid1DBBandedTableView1SotrudName
            end
            item
              Column = cxGrid1DBBandedTableView1CompanyGroupName
            end
            item
              Column = cxGrid1DBBandedTableView1GroupSotrudName
            end>
          SummaryItems = <
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PredSumma'
              Column = cxGrid1DBBandedTableView1PredSumma
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'CurrKol'
              Column = cxGrid1DBBandedTableView1CurrKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'CurrKolPoint'
              Column = cxGrid1DBBandedTableView1CurrKolPoint
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'CurrKolPos'
              Column = cxGrid1DBBandedTableView1CurrKolPos
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'CurrSumma'
              Column = cxGrid1DBBandedTableView1CurrSumma
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PlanKol'
              Column = cxGrid1DBBandedTableView1PlanKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PlanKolPoint'
              Column = cxGrid1DBBandedTableView1PlanKolPoint
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PlanKolPos'
              Column = cxGrid1DBBandedTableView1PlanKolPos
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PlanSumma'
              Column = cxGrid1DBBandedTableView1PlanSumma
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PredKol'
              Column = cxGrid1DBBandedTableView1PredKol
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PredKolPoint'
              Column = cxGrid1DBBandedTableView1PredKolPoint
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PredKolPos'
              Column = cxGrid1DBBandedTableView1PredKolPos
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'CurrDall'
              Column = cxGrid1DBBandedTableView1CurrDall
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PlanDall'
              Column = cxGrid1DBBandedTableView1PlanDal
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              FieldName = 'PredDall'
              Column = cxGrid1DBBandedTableView1PredDall
            end>
        end>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderEndEllipsis = True
      OptionsView.Indicator = True
      Styles.Footer = cxStyle2
      Styles.Group = cxStyle1
      Bands = <
        item
          Width = 196
        end
        item
          Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081
          Width = 355
        end
        item
          Caption = #1055#1083#1072#1085
          Width = 355
        end
        item
          Caption = #1058#1077#1082#1091#1097#1080#1081
          Width = 380
        end>
      object cxGrid1DBBandedTableView1SotrudName: TcxGridDBBandedColumn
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
      object cxGrid1DBBandedTableView1GroupSotrudName: TcxGridDBBandedColumn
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
      object cxGrid1DBBandedTableView1CompanyGroupName: TcxGridDBBandedColumn
        Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        DataBinding.FieldName = 'CompanyGroupName'
        Options.Editing = False
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 1
      end
      object cxGrid1DBBandedTableView1PredSumma: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PredSumma'
        Options.Editing = False
        Width = 77
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PredKol: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PredKol'
        Options.Editing = False
        Width = 82
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PredDall: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'PredDall'
        Options.Editing = False
        Width = 77
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PredKolPos: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PredKolPos'
        Options.Editing = False
        Width = 57
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PredKolPoint: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PredKolPoint'
        Options.Editing = False
        Width = 57
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PlanSumma: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PlanSumma'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Properties.OnButtonClick = cxGrid1DBBandedTableView1PlanKolPosPropertiesButtonClick
        Width = 78
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PlanDal: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'PlanDall'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Properties.OnButtonClick = cxGrid1DBBandedTableView1PlanKolPosPropertiesButtonClick
        Width = 77
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PlanKol: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PlanKol'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 87
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PlanKolPos: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PlanKolPos'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Properties.OnButtonClick = cxGrid1DBBandedTableView1PlanKolPosPropertiesButtonClick
        Width = 57
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1PlanKolPoint: TcxGridDBBandedColumn
        DataBinding.FieldName = 'PlanKolPoint'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 57
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1CurrSumma: TcxGridDBBandedColumn
        DataBinding.FieldName = 'CurrSumma'
        Options.Editing = False
        Width = 97
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1CurrDall: TcxGridDBBandedColumn
        Caption = #1044#1072#1083
        DataBinding.FieldName = 'CurrDall'
        Options.Editing = False
        Width = 77
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1CurrKol: TcxGridDBBandedColumn
        DataBinding.FieldName = 'CurrKol'
        Options.Editing = False
        SortIndex = 2
        SortOrder = soDescending
        Width = 100
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1CurrKolPos: TcxGridDBBandedColumn
        DataBinding.FieldName = 'CurrKolPos'
        Options.Editing = False
        Width = 57
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object cxGrid1DBBandedTableView1CurrKolPoint: TcxGridDBBandedColumn
        DataBinding.FieldName = 'CurrKolPoint'
        Options.Editing = False
        Width = 57
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBBandedTableView1
    end
  end
  object clbPoints: TCheckListBox
    Left = 345
    Top = 167
    Width = 149
    Height = 120
    ItemHeight = 16
    TabOrder = 2
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 648
    Top = 128
    object AcExecute: TAction
      Caption = 'AcExecute'
      ImageIndex = 1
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
  end
  object spInputPlanSotrudCompany: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanSotrudCompany'
    Left = 88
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
        Name = '@DatePlan'
        ParamType = ptInput
        Value = '06.01.2007'
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
      end>
    object spInputPlanSotrudCompanySotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spInputPlanSotrudCompanyCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object spInputPlanSotrudCompanySotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spInputPlanSotrudCompanyCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      FixedChar = True
      Size = 50
    end
    object spInputPlanSotrudCompanyGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object spInputPlanSotrudCompanyGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object spInputPlanSotrudCompanyPredSumma: TBCDField
      FieldName = 'PredSumma'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyPredKol: TBCDField
      FieldName = 'PredKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyPredKolPos: TBCDField
      FieldName = 'PredKolPos'
      Precision = 32
      Size = 6
    end
    object spInputPlanSotrudCompanyPredKolPoint: TBCDField
      FieldName = 'PredKolPoint'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyPlanSumma: TBCDField
      FieldName = 'PlanSumma'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyPlanKol: TBCDField
      FieldName = 'PlanKol'
      Precision = 32
      Size = 6
    end
    object spInputPlanSotrudCompanyPlanKolPos: TBCDField
      FieldName = 'PlanKolPos'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyPlanKolPoint: TBCDField
      FieldName = 'PlanKolPoint'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyCurrSumma: TBCDField
      FieldName = 'CurrSumma'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyCurrKol: TBCDField
      FieldName = 'CurrKol'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyCurrKolPos: TBCDField
      FieldName = 'CurrKolPos'
      Precision = 32
      Size = 6
    end
    object spInputPlanSotrudCompanyCurrKolPoint: TBCDField
      FieldName = 'CurrKolPoint'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyCurrPoint_: TSmallintField
      FieldName = 'CurrPoint_'
    end
    object spInputPlanSotrudCompanyPredPoint_: TSmallintField
      FieldName = 'PredPoint_'
    end
    object spInputPlanSotrudCompanyCurrKolPoint_Group: TBCDField
      FieldName = 'CurrKolPoint_Group'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyPlanSummaSupervisor: TBCDField
      FieldName = 'PlanSummaSupervisor'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyPredDall: TBCDField
      FieldName = 'PredDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyPlanDall: TBCDField
      FieldName = 'PlanDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
    object spInputPlanSotrudCompanyCurrDall: TBCDField
      FieldName = 'CurrDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
  end
  object dsInputPlanSotrudCompany: TDataSource
    DataSet = mdPrint
    Left = 88
    Top = 168
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 648
    Top = 24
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
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38902.615739224500000000
    ReportOptions.LastChange = 39575.516398923610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'VAR S,KP,S2,KP2,S3,KP3,PD,CD,PD2,CD2,PD3,CD3,:CURRENCY;'
      ''
      'procedure Memo3OnAfterData(Sender: TfrxComponent);'
      'begin'
      ' //S:=Memo3.Value;'
      'end;'
      ''
      'procedure Memo5OnAfterData(Sender: TfrxComponent);'
      'begin'
      '// KP:=Memo5.Value;'
      'end;'
      ''
      'procedure Memo40OnAfterData(Sender: TfrxComponent);'
      'begin'
      '// S2:=Memo40.Value;'
      'end;'
      ''
      'procedure Memo42OnAfterData(Sender: TfrxComponent);'
      'begin'
      ' // KP2:=Memo42.Value;'
      'end;'
      ''
      'procedure Memo53OnAfterData(Sender: TfrxComponent);'
      'begin'
      ' //S3:=Memo53.Value;'
      'end;'
      ''
      'procedure Memo55OnAfterData(Sender: TfrxComponent);'
      'begin'
      '// KP3:=Memo55.Value;'
      'end;'
      ''
      'procedure Memo8OnAfterData(Sender: TfrxComponent);'
      'begin'
      '   If Memo8.Value =Null Then'
      '  begin'
      '     PD:=0;'
      '  end'
      '     else'
      '         begin'
      '          PD:=Memo8.Value;'
      '         end;'
      ''
      'end;'
      ''
      'procedure Memo12OnAfterData(Sender: TfrxComponent);'
      'begin'
      '    If Memo12.Value = Null Then'
      '     begin'
      '     CD:=0;'
      '     end'
      '        else'
      '            begin'
      '             CD:=Memo12.Value;'
      '            end;'
      ''
      'end;'
      ''
      'procedure Memo33OnAfterData(Sender: TfrxComponent);'
      'begin'
      '  If Memo33.Value = Null Then'
      '     begin'
      '     PD2:=0;'
      '     end'
      '        else'
      '           begin'
      '           PD2:=Memo33.Value;'
      '           end;'
      ''
      'end;'
      ''
      'procedure Memo37OnAfterData(Sender: TfrxComponent);'
      'begin'
      '   If Memo37.Value = Null Then'
      '    begin'
      '     CD2:=0;'
      '    end'
      '       else'
      '          begin'
      '            CD2:=Memo37.Value;'
      '          end;'
      '    //CD2:=Memo37.Value;'
      ''
      'end;'
      ''
      'procedure Memo46OnAfterData(Sender: TfrxComponent);'
      'begin'
      '   If Memo46.Value = Null Then'
      '    begin'
      '     PD3:=0;'
      '    end'
      '       else'
      '           begin'
      '            PD3:=Memo46.Value;'
      '           end;'
      '   // PD3:=Memo46.Value;'
      ''
      'end;'
      ''
      'procedure Memo50OnAfterData(Sender: TfrxComponent);'
      'begin'
      '   If Memo50.Value = Null Then'
      '     begin'
      '     CD3:=0;'
      '    end'
      '       else'
      '           begin'
      '             CD3:=Memo50.Value;'
      '           end;'
      '    //CD3:=Memo50.Value;'
      ''
      'end;'
      ''
      'procedure Memo8OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      ''
      'end;'
      ''
      
        'procedure Memo12OnPreviewClick(Sender: TfrxView; Button: TMouseB' +
        'utton; Shift: Integer; var Modified: Boolean);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo12OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      ''
      'end;'
      ''
      'procedure Memo33OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo37OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo46OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo50OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 72
    Top = 224
    Datasets = <
      item
        DataSet = frInputPlanSotrudCompany
        DataSetName = 'frInputPlanSotrudCompany'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      VGuides.Strings = (
        '616,06339'
        '343,93723'
        '404,40971'
        '430,86642')
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo62: TfrxMemoView
          Left = 3.779530000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Title1]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        DataSet = frInputPlanSotrudCompany
        DataSetName = 'frInputPlanSotrudCompany'
        RowCount = 0
        Stretched = True
        object Memo2: TfrxMemoView
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."CompanyGroupName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 98.267780000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PlanSumma'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."PlanSumma"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 162.519790000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          OnAfterData = 'Memo8OnAfterData'
          OnBeforePrint = 'Memo8OnBeforePrint'
          StretchMode = smMaxHeight
          DataField = 'PlanDall'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."PlanDall"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 219.212774170000000000
          Width = 26.456675830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PlanKolPos'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."PlanKolPos"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 245.669450000000000000
          Width = 37.795265830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PlanKolPoint'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."PlanKolPoint"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 283.464750000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CurrSumma'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."CurrSumma"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo12OnAfterData'
          OnBeforePrint = 'Memo12OnBeforePrint'
          OnPreviewClick = 'Memo12OnPreviewClick'
          StretchMode = smMaxHeight
          DataField = 'CurrDall'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."CurrDall"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 404.409710000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CurrKolPos'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."CurrKolPos"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 430.866420000000000000
          Width = 37.795265830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frInputPlanSotrudCompany."CurrKolPoint"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 468.661754170000000000
          Width = 45.354325830000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo3OnAfterData'
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frInputPlanSotrudCompany."PlanSumma"> > 0,(<frInputPlanSot' +
              'rudCompany."CurrSumma">/<frInputPlanSotrudCompany."PlanSumma">)*' +
              '100,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 514.016114170000000000
          Width = 49.133855830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frInputPlanSotrudCompany."PlanKolPos"> > 0,(<frInputPlanSo' +
              'trudCompany."CurrKolPos">/<frInputPlanSotrudCompany."PlanKolPos"' +
              '>)*100,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 563.149970000000000000
          Width = 52.913385830000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo5OnAfterData'
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frInputPlanSotrudCompany."PlanKolPoint"> > 0,(<frInputPlan' +
              'SotrudCompany."CurrKolPoint">/<frInputPlanSotrudCompany."PlanKol' +
              'Point">)*100,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 616.063390000000000000
          Width = 45.354325830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[IIF((<PD> > 0),((<CD>/<PD>)*100),0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 661.417750000000000000
          Width = 49.133855830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(((<KolDay> >0) and ((<frInputPlanSotrudCompany."PlanSumma">' +
              '-<frInputPlanSotrudCompany."CurrSumma">)>0)),(<frInputPlanSotrud' +
              'Company."PlanSumma">-<frInputPlanSotrudCompany."CurrSumma">)/<Ko' +
              'lDay>,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 710.551640000000000000
          Width = 41.574795830000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(((<KolDay> >0) AND ((<frInputPlanSotrudCompany."PlanDall">-' +
              '<frInputPlanSotrudCompany."CurrDall">) >0)) ,(<frInputPlanSotrud' +
              'Company."PlanDall">-<frInputPlanSotrudCompany."CurrDall">)/<KolD' +
              'ay>,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = 'frInputPlanSotrudCompany."SotrudName"'
        StartNewPage = True
        object Memo1: TfrxMemoView
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              '[frInputPlanSotrudCompany."SotrudName"] ('#1056#1108#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1057#8218 +
              #1056#1109#1057#8225#1056#181#1056#1108' - [KolToch])')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 60.472480000000000000
        Top = 64.252010000000000000
        Width = 755.906000000000000000
        object Memo15: TfrxMemoView
          Top = 3.779529999999994000
          Width = 98.267780000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 98.267780000000000000
          Top = 22.677180000000010000
          Width = 64.252010000000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 162.519824170000000000
          Top = 22.677180000000010000
          Width = 56.692915830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 219.212774170000000000
          Top = 22.677180000000010000
          Width = 26.456675830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 245.669450000000000000
          Top = 22.677180000000010000
          Width = 37.795265830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110'. '#1057#8218#1056#1109#1057#8225'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 283.464750000000000000
          Top = 22.677180000000010000
          Width = 60.472445830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 343.937230000000000000
          Top = 22.677180000000010000
          Width = 60.472445830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 404.409744170000000000
          Top = 22.677180000000010000
          Width = 26.456675830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 430.866420000000000000
          Top = 22.677180000000010000
          Width = 37.795265830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110'. '#1057#8218#1056#1109#1057#8225'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 468.661754170000000000
          Top = 22.677180000000010000
          Width = 45.354325830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 514.016114170000000000
          Top = 22.677180000000010000
          Width = 49.133855830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 563.150004170000000000
          Top = 22.677180000000010000
          Width = 52.913385830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110'.'#1057#8218#1056#1109#1057#8225'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 616.063390000000000000
          Top = 22.677180000000010000
          Width = 45.354325830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 98.267780000000000000
          Top = 3.779529999999994000
          Width = 185.196935830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 283.464750000000000000
          Top = 3.779529999999994000
          Width = 185.196935830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 468.661754170000000000
          Top = 3.779529999999994000
          Width = 192.755995830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#8217#1057#8249#1056#1111#1056#1109#1056#187#1056#1029#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 661.417750000000000000
          Top = 3.779529999999994000
          Width = 90.708685830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1109#1056#177#1057#8230'. '#1056#1030' '#1056#1169#1056#181#1056#1029#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 661.417750000000000000
          Top = 22.677180000000010000
          Width = 49.133855830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Left = 710.551640000000000000
          Top = 22.677180000000010000
          Width = 41.574795830000000000
          Height = 37.795300000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo31: TfrxMemoView
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1057#1027#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108#1057#1107':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 98.267780000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 162.519790000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          OnAfterData = 'Memo33OnAfterData'
          OnBeforePrint = 'Memo33OnBeforePrint'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanDall">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 219.212774170000000000
          Width = 26.456675830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 245.669450000000000000
          Width = 37.795265830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 283.464750000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrSumma">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo37OnAfterData'
          OnBeforePrint = 'Memo37OnBeforePrint'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrDall">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 404.409710000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 430.866420000000000000
          Width = 37.795265830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrKolPoint">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 468.661754170000000000
          Width = 45.354325830000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo40OnAfterData'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)> <' +
              '> 0,(<SUM(<frInputPlanSotrudCompany."CurrSumma">,MasterData1)>/<' +
              'SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)>)*100,0)' +
              ']')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 514.016114170000000000
          Width = 49.133855830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanKolPos">,MasterData1)> ' +
              '<> 0,(<SUM(<frInputPlanSotrudCompany."CurrKolPos">,MasterData1)>' +
              '/<SUM(<frInputPlanSotrudCompany."PlanKolPos">,MasterData1)>)*100' +
              ',0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 563.149970000000000000
          Width = 52.913385830000000000
          Height = 18.897650000000000000
          OnAfterData = 'Memo42OnAfterData'
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)' +
              '> <> 0,(<SUM(<frInputPlanSotrudCompany."CurrKolPoint">,MasterDat' +
              'a1)>/<SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)' +
              '>)*100,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 616.063390000000000000
          Width = 45.354325830000000000
          Height = 18.897650000000000000
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[IIF((<PD2> > 0),((<CD2>/<PD2>)*100),0)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 26.456710000000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        object Memo44: TfrxMemoView
          Top = 3.779530000000022000
          Width = 98.267780000000000000
          Height = 22.677180000000000000
          Color = 15790320
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 98.267780000000000000
          Top = 3.779530000000022000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 162.519790000000000000
          Top = 3.779530000000022000
          Width = 56.692950000000010000
          Height = 22.677180000000000000
          OnAfterData = 'Memo46OnAfterData'
          OnBeforePrint = 'Memo46OnBeforePrint'
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanDall">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 219.212774170000000000
          Top = 3.779530000000022000
          Width = 26.456675830000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 245.669450000000000000
          Top = 3.779530000000022000
          Width = 37.795265830000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 283.464750000000000000
          Top = 3.779530000000022000
          Width = 60.472480000000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrSumma">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 343.937230000000000000
          Top = 3.779530000000022000
          Width = 60.472480000000000000
          Height = 22.677180000000000000
          OnAfterData = 'Memo50OnAfterData'
          OnBeforePrint = 'Memo50OnBeforePrint'
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrDall">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 404.409710000000000000
          Top = 3.779530000000022000
          Width = 26.456710000000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 430.866420000000000000
          Top = 3.779530000000022000
          Width = 37.795265830000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frInputPlanSotrudCompany."CurrKolPoint">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 468.661754170000000000
          Top = 3.779530000000022000
          Width = 45.354325830000000000
          Height = 22.677180000000000000
          OnAfterData = 'Memo53OnAfterData'
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)> <' +
              '> 0,(<SUM(<frInputPlanSotrudCompany."CurrSumma">,MasterData1)>/<' +
              'SUM(<frInputPlanSotrudCompany."PlanSumma">,MasterData1)>)*100,0)' +
              ']')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 514.016114170000000000
          Top = 3.779530000000022000
          Width = 49.133855830000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanKolPos">,MasterData1)> ' +
              '<> 0,(<SUM(<frInputPlanSotrudCompany."CurrKolPos">,MasterData1)>' +
              '/<SUM(<frInputPlanSotrudCompany."PlanKolPos">,MasterData1)>)*100' +
              ',0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 563.149970000000000000
          Top = 3.779530000000022000
          Width = 52.913385830000000000
          Height = 22.677180000000000000
          OnAfterData = 'Memo55OnAfterData'
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)' +
              '> <> 0,(<SUM(<frInputPlanSotrudCompany."CurrKolPoint">,MasterDat' +
              'a1)>/<SUM(<frInputPlanSotrudCompany."PlanKolPoint">,MasterData1)' +
              '>)*100,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 616.063390000000000000
          Top = 3.779530000000022000
          Width = 45.354325830000000000
          Height = 22.677180000000000000
          Color = 15790320
          DataSet = frInputPlanSotrudCompany
          DataSetName = 'frInputPlanSotrudCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[IIF((<PD3> > 0),((<CD3>/<PD3>)*100),0)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frInputPlanSotrudCompany: TfrxDBDataset
    UserName = 'frInputPlanSotrudCompany'
    CloseDataSource = False
    DataSet = mdPrint
    Left = 168
    Top = 264
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 528
    Top = 128
  end
  object qGroupSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      '')
    Macros = <>
    Left = 216
    Top = 120
    object qGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object qGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object qGroups: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Groups'
      'FROM Users'
      'Where UserNo=:UserNo')
    Left = 216
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'UserNo'
        ParamType = ptInput
        Value = 0
      end>
    object qGroupsGroups: TStringField
      FieldName = 'Groups'
      Origin = 'BASE.Users.Groups'
      FixedChar = True
      Size = 150
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 496
    Top = 40
    object N1: TMenuItem
      Caption = #1055#1086' '#1072#1075#1077#1085#1090#1072#1084
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1055#1086' '#1075#1088#1091#1087#1087#1072#1084
      OnClick = N2Click
    end
    object N5: TMenuItem
      Caption = #1055#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #1087#1086' '#1072#1075#1077#1085#1090#1072#1084' ('#1044#1072#1083#1099')'
      OnClick = N6Click
    end
    object N7: TMenuItem
      Caption = #1087#1086' '#1075#1088#1091#1087#1087#1072#1084' ('#1044#1072#1083#1099')'
      OnClick = N7Click
    end
  end
  object mdPrint: TRxMemoryData
    Active = True
    FieldDefs = <
      item
        Name = 'PredDall'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'PlanDall'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'CurrDall'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'SotrudNo'
        DataType = ftSmallint
      end
      item
        Name = 'CompanyGroupNo'
        DataType = ftSmallint
      end
      item
        Name = 'SotrudName'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'CompanyGroupName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PredSumma'
        DataType = ftBCD
        Precision = 32
        Size = 2
      end
      item
        Name = 'PredKol'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'PredKolPos'
        DataType = ftBCD
        Precision = 32
        Size = 6
      end
      item
        Name = 'PredKolPoint'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'PlanSumma'
        DataType = ftBCD
        Precision = 32
        Size = 2
      end
      item
        Name = 'PlanKol'
        DataType = ftBCD
        Precision = 32
        Size = 6
      end
      item
        Name = 'PlanKolPos'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'PlanKolPoint'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'CurrSumma'
        DataType = ftBCD
        Precision = 32
        Size = 2
      end
      item
        Name = 'CurrKol'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'CurrKolPos'
        DataType = ftBCD
        Precision = 32
        Size = 6
      end
      item
        Name = 'CurrKolPoint'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'GroupSotrudNo'
        DataType = ftSmallint
      end
      item
        Name = 'GroupSotrudName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PlanSummaSupervisor'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'CurrPoint_'
        DataType = ftInteger
      end
      item
        Name = 'PredPoint_'
        DataType = ftInteger
      end>
    Left = 80
    Top = 280
    object mdPrintPredDall: TBCDField
      FieldName = 'PredDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
    object mdPrintPlanDall: TBCDField
      FieldName = 'PlanDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
    object mdPrintCurrDall: TBCDField
      FieldName = 'CurrDall'
      DisplayFormat = '0.000##'
      Precision = 32
      Size = 3
    end
    object mdPrintSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Visible = False
    end
    object mdPrintCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
      Visible = False
    end
    object mdPrintSotrudName: TStringField
      DisplayLabel = #1057#1086#1090#1088#1091#1076#1085#1080#1082
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object mdPrintCompanyGroupName: TStringField
      DisplayLabel = #1041#1088#1077#1085#1076
      FieldName = 'CompanyGroupName'
      FixedChar = True
      Size = 50
    end
    object mdPrintPredSumma: TBCDField
      DisplayLabel = #1057#1091#1084#1084#1072
      FieldName = 'PredSumma'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 2
    end
    object mdPrintPredKol: TBCDField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
      FieldName = 'PredKol'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintPredKolPos: TBCDField
      DisplayLabel = #1055#1086#1079#1080#1094#1080#1081
      FieldName = 'PredKolPos'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 6
    end
    object mdPrintPredKolPoint: TBCDField
      DisplayLabel = #1058#1086#1095#1077#1082
      FieldName = 'PredKolPoint'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintPlanSumma: TBCDField
      DisplayLabel = #1057#1091#1084#1084#1072
      FieldName = 'PlanSumma'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 2
    end
    object mdPrintPlanKol: TBCDField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
      FieldName = 'PlanKol'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 6
    end
    object mdPrintPlanKolPos: TBCDField
      DisplayLabel = #1055#1086#1079#1080#1094#1080#1081
      FieldName = 'PlanKolPos'
      OnChange = mdPrintPlanKolPosChange
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintPlanKolPoint: TBCDField
      DisplayLabel = #1058#1086#1095#1077#1082
      FieldName = 'PlanKolPoint'
      OnChange = mdPrintPlanKolPointChange
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintCurrSumma: TBCDField
      DisplayLabel = #1057#1091#1084#1084#1072
      FieldName = 'CurrSumma'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 2
    end
    object mdPrintCurrKol: TBCDField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
      FieldName = 'CurrKol'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintCurrKolPos: TBCDField
      DisplayLabel = #1055#1086#1079#1080#1094#1080#1081
      FieldName = 'CurrKolPos'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 6
    end
    object mdPrintCurrKolPoint: TBCDField
      DisplayLabel = #1058#1086#1095#1077#1082
      FieldName = 'CurrKolPoint'
      DisplayFormat = ',0.00'
      Precision = 32
      Size = 3
    end
    object mdPrintGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object mdPrintGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object mdPrintPlanSummaSupervisor: TBCDField
      FieldName = 'PlanSummaSupervisor'
      OnChange = mdPrintPlanSummaSupervisorChange
      DisplayFormat = '0.00'
      Size = 2
    end
    object mdPrintCurrPoint_: TIntegerField
      FieldName = 'CurrPoint_'
    end
    object mdPrintPredPoint_: TIntegerField
      FieldName = 'PredPoint_'
    end
  end
  object quCountPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT AddressPostToSotrud.SotrudNo, Count(AddressPostToSotrud.A' +
        'ddressNo) C'
      'FROM AddressPost,AddressPostToSotrud'
      'WHERE AddressPost.NotWork = 0 and'
      '      AddressPost.PostNo=AddressPostToSotrud.PostNo and'
      '      AddressPost.AddressNo=AddressPostToSotrud.AddressNo'
      'GROUP BY SotrudNo')
    Left = 216
    Top = 224
    object quCountPointSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.AddressPost.SotrudNo'
    end
    object quCountPointC: TIntegerField
      FieldName = 'C'
      Origin = 'BASE.AddressPost.AddressNo'
    end
  end
  object quUpdatePlanSotrudCompany: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists (select * from PlanSotrudCompany where DatePlan=:DateP' +
        'lan and SotrudNo=:SotrudNo and CompanyGroupNo=:CompanyGroupNo)'
      ' begin'
      '  update PlanSotrudCompany set SummaSupervisor=:SummaSupervisor'
      '  where DatePlan=:DatePlan and'
      '        SotrudNo=:SotrudNo and'
      '        CompanyGroupNo=:CompanyGroupNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanSotrudCompany'
      
        '   (DatePlan,SotrudNo,CompanyGroupNo,SummaSupervisor,KolPoint,Ko' +
        'lPos,Summa)'
      '  values'
      '   (:DatePlan,:SotrudNo,:CompanyGroupNo,:SummaSupervisor,0,0,0)'
      ' end'
      ''
      ' '
      ' ')
    Left = 384
    Top = 240
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SummaSupervisor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SummaSupervisor'
        ParamType = ptUnknown
      end>
  end
  object quUpdatePlanSotrudCompanyKolPos: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists (select * from PlanSotrudCompany where DatePlan=:DateP' +
        'lan and SotrudNo=:SotrudNo and CompanyGroupNo=:CompanyGroupNo)'
      ' begin'
      '  update PlanSotrudCompany set KolPos=:KolPos'
      '  where DatePlan=:DatePlan and'
      '        SotrudNo=:SotrudNo and'
      '        CompanyGroupNo=:CompanyGroupNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanSotrudCompany'
      '   (DatePlan,SotrudNo,CompanyGroupNo,KolPos,Summa,KolPoint)'
      '  values'
      '   (:DatePlan,:SotrudNo,:CompanyGroupNo,:KolPos,0,0)'
      ' end'
      ' ')
    Left = 384
    Top = 288
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPos'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPos'
        ParamType = ptUnknown
      end>
  end
  object quUpdatePlanSotrudCompanyKolPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists (select * from PlanSotrudCompany where DatePlan=:DateP' +
        'lan and SotrudNo=:SotrudNo and CompanyGroupNo=:CompanyGroupNo)'
      ' begin'
      '  update PlanSotrudCompany set KolPoint=:KolPoint'
      '  where DatePlan=:DatePlan and'
      '        SotrudNo=:SotrudNo and'
      '        CompanyGroupNo=:CompanyGroupNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanSotrudCompany'
      '   (DatePlan,SotrudNo,CompanyGroupNo,KolPoint,Summa,KolPos)'
      '  values'
      '   (:DatePlan,:SotrudNo,:CompanyGroupNo,:KolPoint,0,0)'
      ' end'
      ' '
      ' '
      ' ')
    Left = 384
    Top = 336
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPoint'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPoint'
        ParamType = ptUnknown
      end>
  end
  object PopupMenu2: TPopupMenu
    Left = 400
    Top = 176
    object N3: TMenuItem
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1089#1090#1088#1086#1082#1091' '#1087#1083#1072#1085#1072
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1073#1088#1077#1085#1076
      OnClick = N4Click
    end
  end
  object qWork: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 208
    Top = 312
  end
  object qWork2: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 208
    Top = 360
  end
  object dsPrint: TDataSource
    DataSet = mdPrint
    Left = 80
    Top = 336
  end
  object spPlanSotrudCompanyDetailReport: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSotrudCompanyDetailReport'
    Left = 576
    Top = 192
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
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
      end>
    object spPlanSotrudCompanyDetailReportName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spPlanSotrudCompanyDetailReportAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spPlanSotrudCompanyDetailReportCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      FixedChar = True
      Size = 50
    end
    object spPlanSotrudCompanyDetailReportSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spPlanSotrudCompanyDetailReportKolPosPlan: TIntegerField
      FieldName = 'KolPosPlan'
    end
    object spPlanSotrudCompanyDetailReportSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      Precision = 32
      Size = 2
    end
    object spPlanSotrudCompanyDetailReportKolPosCurr: TIntegerField
      FieldName = 'KolPosCurr'
    end
    object spPlanSotrudCompanyDetailReportTipAddrName: TStringField
      FieldName = 'TipAddrName'
      FixedChar = True
      Size = 50
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39016.506747685200000000
    ReportOptions.LastChange = 39024.526051250000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 568
    Top = 280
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
      object ReportTitle1: TfrxReportTitle
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Top = 26.456710000000000000
          Width = 468.661720000000000000
          Height = 37.795300000000000000
          Color = 13421772
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#176#1057#1039' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 593.386210000000000000
          Top = 26.456710000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Color = 13421772
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 532.913730000000000000
          Top = 45.354360000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Color = 13421772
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
        object Memo17: TfrxMemoView
          Left = 593.386210000000000000
          Top = 45.354360000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Color = 13421772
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
        object Memo18: TfrxMemoView
          Left = 657.638220000000000000
          Top = 45.354360000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Color = 13421772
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
        object Memo4: TfrxMemoView
          Left = 468.661720000000000000
          Top = 26.456710000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Color = 13421772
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
        object Memo6: TfrxMemoView
          Left = 468.661720000000000000
          Top = 45.354360000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Color = 13421772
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
        object Memo19: TfrxMemoView
          Width = 661.417750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
        object Memo3: TfrxMemoView
          Left = 468.661720000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaPlan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPlan"]')
        end
        object Memo5: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'KolPosPlan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."KolPosPlan"]')
        end
        object Memo7: TfrxMemoView
          Left = 593.386210000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaCurr'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaCurr"]')
        end
        object Memo8: TfrxMemoView
          Left = 657.638220000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'KolPosCurr'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."KolPosCurr"]')
        end
        object Memo21: TfrxMemoView
          Left = -0.000000000000231815
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CompanyGroupName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."CompanyGroupName"]')
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 468.661720000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaPlan">)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 593.386210000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaCurr">)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo13: TfrxMemoView
          Left = 657.638220000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."TipAddrName"'
        object Memo20: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DataField = 'TipAddrName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."TipAddrName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        Condition = '<frxDBDataset1."Name">+<frxDBDataset1."Address">'
        object Memo22: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[<frxDBDataset1."Name">] [<frxDBDataset1."Address">]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'Address=Address'
      'CompanyGroupName=CompanyGroupName'
      'SummaPlan=SummaPlan'
      'KolPosPlan=KolPosPlan'
      'SummaCurr=SummaCurr'
      'KolPosCurr=KolPosCurr'
      'TipAddrName=TipAddrName')
    DataSet = spPlanSotrudCompanyDetailReport
    Left = 680
    Top = 288
  end
  object quVidNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT *'
      'FROM  VidNaklR'
      'ORDER BY VidNaklNo')
    Macros = <>
    Left = 760
    Top = 208
  end
end
