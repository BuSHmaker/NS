object fmEditDemand: TfmEditDemand
  Left = 36
  Top = 176
  Width = 976
  Height = 609
  Caption = #1047#1072#1082#1091#1087#1082#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 960
    Height = 90
    Align = alTop
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 15
      Top = 8
      Width = 11
      Height = 13
      Caption = #8470
    end
    object Label2: TLabel
      Left = 113
      Top = 8
      Width = 58
      Height = 13
      Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
    end
    object Label3: TLabel
      Left = 369
      Top = 8
      Width = 76
      Height = 13
      Caption = #1044#1072#1090#1072' '#1087#1086#1089#1090#1072#1074#1082#1080
    end
    object Label4: TLabel
      Left = 241
      Top = 45
      Width = 109
      Height = 13
      Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1086#1087#1083#1072#1090#1099', '#1076#1085'.'
    end
    object Label11: TLabel
      Left = 15
      Top = 45
      Width = 44
      Height = 13
      Caption = #1044#1086#1075#1086#1074#1086#1088
    end
    object Label5: TLabel
      Left = 369
      Top = 44
      Width = 43
      Height = 13
      Caption = #1057#1087#1088#1072#1074#1082#1072
    end
    object Label7: TLabel
      Left = 482
      Top = 8
      Width = 80
      Height = 13
      Caption = #1044#1072#1090#1072' '#1076#1083#1103' '#1087#1083#1072#1085#1072
    end
    object deNom: TDBEdit
      Left = 15
      Top = 23
      Width = 84
      Height = 21
      DataField = 'Nom'
      DataSource = fmDemand.dsSelectListDemand
      TabOrder = 0
    end
    object dePost: TDBEdit
      Left = 113
      Top = 23
      Width = 242
      Height = 21
      DataField = 'Name'
      DataSource = fmDemand.dsSelectListDemand
      TabOrder = 1
      OnDblClick = dePostDblClick
      OnEnter = dePostEnter
      OnKeyDown = dePostKeyDown
    end
    object deDateNakl: TDBDateEdit
      Left = 369
      Top = 23
      Width = 99
      Height = 19
      DataField = 'DateNakl'
      DataSource = fmDemand.dsSelectListDemand
      DialogTitle = #1042#1099#1073#1077#1088#1080#1090#1077' '#1076#1072#1090#1091
      ButtonWidth = 20
      NumGlyphs = 2
      TabOrder = 2
      OnExit = deDateNaklExit
    end
    object cbContract: TRxDBComboBox
      Left = 15
      Top = 60
      Width = 212
      Height = 21
      Style = csDropDownList
      DataField = 'ContractNo'
      DataSource = fmDemand.dsSelectListDemand
      EnableValues = True
      ItemHeight = 13
      TabOrder = 4
    end
    object deSpravka: TDBEdit
      Left = 369
      Top = 58
      Width = 211
      Height = 21
      DataField = 'Spravka'
      DataSource = fmDemand.dsSelectListDemand
      TabOrder = 6
    end
    object deDateForPlan: TDBDateEdit
      Left = 482
      Top = 23
      Width = 98
      Height = 19
      DataField = 'DateForPlan'
      DataSource = fmDemand.dsSelectListDemand
      DialogTitle = #1042#1099#1073#1077#1088#1080#1090#1077' '#1076#1072#1090#1091
      ButtonWidth = 20
      NumGlyphs = 2
      TabOrder = 3
    end
    object RxDBCalcEdit1: TRxDBCalcEdit
      Left = 241
      Top = 60
      Width = 106
      Height = 20
      DataField = 'DelayDay'
      DataSource = fmDemand.dsSelectListDemand
      ButtonWidth = 19
      NumGlyphs = 2
      TabOrder = 5
    end
    object ControlBar1: TControlBar
      Left = 83
      Top = 135
      Width = 94
      Height = 48
      TabOrder = 7
    end
    object gbPlan: TGroupBox
      Left = 587
      Top = 0
      Width = 148
      Height = 85
      Caption = #1055#1083#1072#1085
      TabOrder = 8
      Visible = False
      object Label8: TLabel
        Left = 8
        Top = 15
        Width = 34
        Height = 13
        Caption = #1057#1091#1084#1084#1072
      end
      object Label9: TLabel
        Left = 5
        Top = 37
        Width = 23
        Height = 13
        Caption = '% '#1076#1086
      end
      object Label12: TLabel
        Left = 8
        Top = 60
        Width = 32
        Height = 13
        Caption = #1042' '#1087#1091#1090#1080
      end
      object Label13: TLabel
        Left = 65
        Top = 37
        Width = 41
        Height = 13
        Caption = '% '#1087#1086#1089#1083#1077
      end
      object DBEdit1: TDBEdit
        Left = 47
        Top = 12
        Width = 91
        Height = 21
        DataField = 'SumPlan'
        DataSource = dsGetPlanDemand
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 28
        Top = 35
        Width = 35
        Height = 21
        DataField = 'PercentPlanBefore'
        DataSource = dsGetPlanDemand
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit3: TDBEdit
        Left = 45
        Top = 57
        Width = 93
        Height = 21
        DataField = 'SumNotPrih'
        DataSource = dsGetPlanDemand
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Left = 106
        Top = 35
        Width = 34
        Height = 21
        DataField = 'PercentPlanAfter'
        DataSource = dsGetPlanDemand
        ReadOnly = True
        TabOrder = 3
      end
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 960
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 956
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 943
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 48
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      Transparent = False
      object ToolButton11: TToolButton
        Left = 0
        Top = 0
        Caption = #1060#1080#1083#1080#1072#1083
        DropdownMenu = PopupMenuR
        ImageIndex = 6
        PopupMenu = PopupMenuR
        Style = tbsDropDown
      end
      object ToolButton1: TToolButton
        Left = 63
        Top = 0
        Caption = #1058#1086#1074#1072#1088
        DropdownMenu = PopupMenuD
        ImageIndex = 18
        PopupMenu = PopupMenuD
        Style = tbsDropDown
      end
      object ToolButton8: TToolButton
        Left = 126
        Top = 0
        Width = 7
        Caption = 'ToolButton8'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object ToolButton10: TToolButton
        Left = 133
        Top = 0
        Action = acPrint
      end
      object ToolButton2: TToolButton
        Left = 181
        Top = 0
        Action = acPlan
      end
      object ToolButton7: TToolButton
        Left = 229
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 237
        Top = 0
        Action = acExit
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 132
    Width = 960
    Height = 143
    Align = alTop
    TabOrder = 1
    object Label10: TLabel
      Left = 632
      Top = 53
      Width = 38
      Height = 13
      Caption = 'Label10'
    end
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 958
      Height = 141
      Align = alClient
      DataSource = dsDemandR
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      FooterRowCount = 1
      ParentShowHint = False
      PopupMenu = PopupMenuR
      ShowHint = True
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      TitleImages = dmDataModule.ImageList1
      UseMultiTitle = True
      OnDblClick = acAddDemandRExecute
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'OrderNo'
          Footers = <>
          Title.Caption = #8470#8470' '#1087'/'#1087
          Title.TitleButton = True
          Width = 34
        end
        item
          EditButtons = <>
          FieldName = 'SenderGrantee'
          Footers = <>
          Title.Caption = #1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100'/'#1087#1086#1083#1091#1095#1072#1090#1077#1083#1100
          Visible = False
          Width = 130
        end
        item
          EditButtons = <>
          FieldName = 'PointName'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.Value = #1042#1057#1045#1043#1054':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          Title.Caption = #1060#1080#1083#1080#1072#1083
          Title.TitleButton = True
          Width = 145
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeBegin'
          Footers = <>
          Title.Caption = #1044#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1087#1086#1089#1090#1072#1074#1082#1080'|'#1053#1072#1095#1072#1083#1086
          Title.TitleButton = True
          Width = 83
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeEnd'
          Footers = <>
          Title.Caption = #1044#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1087#1086#1089#1090#1072#1074#1082#1080'|'#1054#1082#1086#1085#1095#1072#1085#1080#1077
          Title.TitleButton = True
          Width = 84
        end
        item
          EditButtons = <>
          FieldName = 'lcDateTimeFact'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1044#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1087#1086#1089#1090#1072#1074#1082#1080'|'#1060#1072#1082#1090
          Title.TitleButton = True
          Width = 90
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footer.FieldName = 'Summa'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1057#1091#1084#1084#1072
          Title.TitleButton = True
          ToolTips = True
          Width = 61
        end
        item
          EditButtons = <>
          FieldName = 'Saved'
          Footers = <>
          Title.ImageIndex = 15
          Title.TitleButton = True
          Width = 44
        end
        item
          EditButtons = <>
          FieldName = 'lcNom'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#8470
          Width = 55
        end
        item
          EditButtons = <>
          FieldName = 'lcDateNakl'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1072#1090#1072
          Width = 57
        end
        item
          EditButtons = <>
          FieldName = 'lcDateInsert'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1057#1086#1079#1076#1072#1085#1072'|'#1044#1072#1090#1072
          Width = 122
        end
        item
          EditButtons = <>
          FieldName = 'lcUserName'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1057#1086#1079#1076#1072#1085#1072'|'#1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
          Width = 136
        end
        item
          EditButtons = <>
          FieldName = 'lcSumma'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1057#1091#1084#1084#1072
          Width = 69
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 275
    Width = 960
    Height = 276
    Align = alClient
    TabOrder = 2
    object DBGridEh2: TDBGridEh
      Left = 1
      Top = 31
      Width = 958
      Height = 244
      Align = alClient
      DataSource = dsSelectDemandTovar
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      FooterRowCount = 1
      PopupMenu = PopupMenuD
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = acAddDemandDExecute
      OnKeyDown = DBGridEh2KeyDown
      OnTitleBtnClick = DBGridEh2TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'PrihNo'
          Footers = <>
          ReadOnly = True
          Title.Caption = #8470' '#1087'/'#1087
          Title.TitleButton = True
          Width = 37
        end
        item
          EditButtons = <>
          FieldName = 'BarCode'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
          Title.TitleButton = True
          Width = 92
        end
        item
          EditButtons = <>
          FieldName = 'NameTovar'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.Value = #1048#1090#1086#1075#1086' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1091':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Title.TitleButton = True
          Width = 283
        end
        item
          EditButtons = <>
          FieldName = 'CompanyName'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
          Title.TitleButton = True
          Width = 108
        end
        item
          EditButtons = <>
          FieldName = 'ZakazWeight'
          Footer.FieldName = 'ZakazWeight'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1042#1077#1089', '#1082#1075
          Width = 51
        end
        item
          EditButtons = <>
          FieldName = 'Kol'
          Footer.FieldName = 'Kol'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'Microsoft Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1096#1090'.'
          Width = 56
        end
        item
          EditButtons = <>
          FieldName = 'ZakazPak'
          Footer.FieldName = 'ZakazPak'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1103#1097'.'
          Width = 47
        end
        item
          EditButtons = <>
          FieldName = 'ZakazPalet'
          Footer.FieldName = 'ZakazPalet'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'Microsoft Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1087#1072#1083#1077#1090
          Width = 47
        end
        item
          DisplayFormat = '0.0000'
          EditButtons = <>
          FieldName = 'Price'
          Footers = <>
          Title.Caption = #1062#1077#1085#1072
          Width = 65
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footer.DisplayFormat = '0.00'
          Footer.FieldName = 'Summa'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1057#1091#1084#1084#1072
          Width = 91
        end
        item
          DisplayFormat = '0.0000'
          EditButtons = <>
          FieldName = 'SummaWithOutNDS'
          Footer.DisplayFormat = '0.0000'
          Footer.FieldName = 'SummaWithOutNDS'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1057#1091#1084#1084#1072' '#1073#1077#1079' '#1053#1044#1057
          Width = 85
        end
        item
          DisplayFormat = '0.0000'
          EditButtons = <>
          FieldName = 'ZakazVolume'
          Footer.DisplayFormat = '0.0000'
          Footer.FieldName = 'ZakazVolume'
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'MS Sans Serif'
          Footer.Font.Style = [fsBold]
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1054#1073#1098#1077#1084', '#1084' '#1082#1091#1073'.'
          Width = 69
        end>
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 958
      Height = 30
      Align = alTop
      TabOrder = 1
      object DBText1: TDBText
        Left = 60
        Top = 8
        Width = 280
        Height = 16
        DataField = 'PointName'
        DataSource = dsDemandR
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 8
        Top = 8
        Width = 46
        Height = 13
        Caption = #1047#1072#1082#1072#1079' '#1085#1072
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 551
    Width = 960
    Height = 19
    Panels = <
      item
        Text = #1054#1073#1097#1080#1081' '#1074#1077#1089':'
        Width = 150
      end
      item
        Text = #1042#1089#1077#1075#1086' '#1103#1097#1080#1082#1086#1074':'
        Width = 150
      end
      item
        Text = #1042#1089#1077#1075#1086' '#1086#1073#1098#1077#1084':'
        Width = 150
      end
      item
        Text = #1047#1072#1082#1091#1087#1082#1072' '#1089#1086#1079#1076#1072#1085#1072':'
        Width = 300
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 736
    Top = 8
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAddDemandR: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1092#1080#1083#1080#1072#1083
      ImageIndex = 16
      ShortCut = 16449
      OnExecute = acAddDemandRExecute
    end
    object acDelDemandR: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1092#1080#1083#1080#1072#1083
      ImageIndex = 17
      ShortCut = 16452
      OnExecute = acDelDemandRExecute
    end
    object acAddDemandD: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1074#1072#1088
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acAddDemandDExecute
    end
    object acDelDemandD: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1090#1086#1074#1072#1088
      ImageIndex = 4
      OnExecute = acDelDemandDExecute
    end
    object acExitNoSave: TAction
      Caption = #1042#1099#1093#1086#1076' '#1073#1077#1079' '#1079#1072#1087#1080#1089#1080
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = acExitNoSaveExecute
    end
    object acSaveToFilials: TAction
      Caption = #1047#1072#1087#1080#1089#1100' '#1085#1072' '#1092#1080#1083#1080#1072#1083#1099
      ImageIndex = 13
      ShortCut = 16467
      OnExecute = acSaveToFilialsExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acPlan: TAction
      Caption = #1055#1083#1072#1085
      ImageIndex = 20
      ShortCut = 16471
      OnExecute = acPlanExecute
    end
    object acRefreshDemandR: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRefreshDemandRExecute
    end
  end
  object quContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo,NomContract,NameContract,'
      
        '       CONVERT(VarChar(50),NameContract+'#39' '#8470#39'+NomContract+'#39' '#1086#1090'  '#39 +
        '+CONVERT(VarChar(10),DateContract,104)) FullNameContract, DelayD' +
        'ay'
      'from Contracts'
      'where OKPO=:OKPO'
      'order by DateContract DESC'
      ' '
      ' '
      ' '
      ' ')
    Left = 256
    Top = 169
    ParamData = <
      item
        DataType = ftString
        Name = 'OKPO'
        ParamType = ptInput
      end>
    object quContractsContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.Contracts.ContractNo'
    end
    object quContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quContractsFullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 50
    end
    object quContractsDelayDay: TSmallintField
      FieldName = 'DelayDay'
    end
  end
  object quDemandR: TRxQuery
    CachedUpdates = True
    AfterOpen = quDemandRAfterOpen
    BeforePost = quDemandRBeforePost
    BeforeDelete = quDemandRBeforeDelete
    OnNewRecord = quDemandRNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT DemandR.NaklNo, DemandR.PointNo,'
      '       DemandR.DateTimeBegin, DemandR.DateTimeEnd,'
      '       DemandR.DateTimeFact, DemandR.NaklPNo, DemandR.OrderNo,'
      '       DemandR.Summa, DemandR.Saved, Points.PointName,'
      '       CASE WHEN OrderNo = 1'
      '             THEN '#39#1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100#39
      '            WHEN OrderNo = 2'
      '             THEN '#39#1055#1086#1083#1091#1095#1072#1090#1077#1083#1100#39
      '            ELSE '#39#39' '
      '       END SenderGrantee'
      'FROM DemandR, Points'
      'WHERE DemandR.PointNo = Points.PointNo    AND'
      '      DemandR.NaklNo  = :NaklNo'
      'ORDER BY %_OrderBY')
    UpdateObject = upDemandR
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBY'
        ParamType = ptInput
        Value = 'DemandR.OrderNo'
      end>
    Left = 200
    Top = 145
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quDemandRNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.DemandR.NaklNo'
    end
    object quDemandRPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.DemandR.PointNo'
    end
    object quDemandRDateTimeBegin: TDateTimeField
      FieldName = 'DateTimeBegin'
      Origin = 'DemandR.DateTimeBegin'
      DisplayFormat = 'dd.mm.yy hh:mm'
      EditMask = '!99/99/0099 90:00;1;_'
    end
    object quDemandRDateTimeEnd: TDateTimeField
      FieldName = 'DateTimeEnd'
      Origin = 'DemandR.DateTimeEnd'
      DisplayFormat = 'dd.mm.yy hh:mm'
      EditMask = '!99/99/0099 90:00;1;_'
    end
    object quDemandRDateTimeFact: TDateTimeField
      FieldName = 'DateTimeFact'
      Origin = 'DemandR.DateTimeFact'
      DisplayFormat = 'dd.mm.yy hh:mm'
      EditMask = '!99/99/0099 90:00;1;_'
    end
    object quDemandRNaklPNo: TIntegerField
      FieldName = 'NaklPNo'
      Origin = 'BASE.DemandR.NaklPNo'
    end
    object quDemandRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'DemandR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDemandRSaved: TBooleanField
      FieldName = 'Saved'
      Origin = 'DemandR.Saved'
    end
    object quDemandRPointName: TStringField
      FieldName = 'PointName'
      Origin = 'Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quDemandROrderNo: TSmallintField
      FieldName = 'OrderNo'
      Origin = 'DemandR.OrderNo'
    end
    object quDemandRSenderGrantee: TStringField
      FieldName = 'SenderGrantee'
      Origin = 'DemandR.OrderNo'
      FixedChar = True
      Size = 11
    end
    object quDemandRlcNaklPNo: TIntegerField
      FieldKind = fkLookup
      FieldName = 'lcNaklPNo'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'NaklPNo'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object quDemandRlcNom: TIntegerField
      FieldKind = fkLookup
      FieldName = 'lcNom'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'Nom'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object quDemandRlcDateNakl: TDateField
      FieldKind = fkLookup
      FieldName = 'lcDateNakl'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'DateNakl'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object quDemandRlcSumma: TCurrencyField
      FieldKind = fkLookup
      FieldName = 'lcSumma'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'Summa'
      KeyFields = 'PointNo'
      DisplayFormat = '0.00'
      Lookup = True
    end
    object quDemandRlcDateInsert: TDateTimeField
      FieldKind = fkLookup
      FieldName = 'lcDateInsert'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'DateInsert'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object quDemandRlcDateTimeFact: TDateTimeField
      FieldKind = fkLookup
      FieldName = 'lcDateTimeFact'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'DateTimeFact'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object quDemandRlcUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'lcUserName'
      LookupDataSet = spSelectNaklPForDemand
      LookupKeyFields = 'PointNo'
      LookupResultField = 'UserName'
      KeyFields = 'PointNo'
      Lookup = True
    end
  end
  object dsDemandR: TDataSource
    DataSet = quDemandR
    OnDataChange = dsDemandRDataChange
    Left = 200
    Top = 193
  end
  object upDemandR: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandR'
      'set'
      '  NaklNo = :NaklNo,'
      '  PointNo = :PointNo,'
      '  DateTimeBegin = :DateTimeBegin,'
      '  DateTimeEnd = :DateTimeEnd,'
      '  DateTimeFact = :DateTimeFact,'
      '  NaklPNo = :NaklPNo,'
      '  Saved = :Saved,'
      '  OrderNo = :OrderNo'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PointNo = :OLD_PointNo')
    InsertSQL.Strings = (
      'insert into DemandR'
      
        '  (NaklNo, PointNo, DateTimeBegin, DateTimeEnd, DateTimeFact, Na' +
        'klPNo, '
      '   Saved, OrderNo)'
      'values'
      
        '  (:NaklNo, :PointNo, :DateTimeBegin, :DateTimeEnd, :DateTimeFac' +
        't, :NaklPNo, '
      '   :Saved, :OrderNo)')
    DeleteSQL.Strings = (
      'delete from DemandR'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PointNo = :OLD_PointNo')
    Left = 200
    Top = 241
  end
  object PopupMenuR: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 840
    Top = 177
    object N1: TMenuItem
      Action = acAddDemandR
    end
    object N4: TMenuItem
      Action = acDelDemandR
    end
    object acSaveToFilials1: TMenuItem
      Action = acSaveToFilials
    end
    object N2: TMenuItem
      Action = acRefreshDemandR
    end
  end
  object spSelectDemandTovar: TStoredProc
    CachedUpdates = True
    BeforePost = spSelectDemandTovarBeforePost
    AfterPost = spSelectDemandTovarAfterPost
    BeforeDelete = spSelectDemandTovarBeforeDelete
    OnCalcFields = spSelectDemandTovarCalcFields
    AutoRefresh = True
    DatabaseName = 'Base'
    Filtered = True
    OnFilterRecord = spSelectDemandTovarFilterRecord
    StoredProcName = 'dbo.SelectDemandTovar'
    UpdateObject = upSelectDemandTovar
    Left = 304
    Top = 377
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end>
    object spSelectDemandTovarNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spSelectDemandTovarPrihNo: TSmallintField
      FieldName = 'PrihNo'
      Origin = '#Tmp.PrihNo'
    end
    object spSelectDemandTovarPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spSelectDemandTovarBarCode: TStringField
      FieldName = 'BarCode'
      Origin = '#Tmp.BarCode'
      FixedChar = True
      Size = 30
    end
    object spSelectDemandTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = '#Tmp.TovarName'
      FixedChar = True
      Size = 50
    end
    object spSelectDemandTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = '#Tmp.CompanyName'
      FixedChar = True
    end
    object spSelectDemandTovarPrice: TBCDField
      FieldName = 'Price'
      Origin = '#Tmp.Price'
      Precision = 18
      Size = 6
    end
    object spSelectDemandTovarKol: TBCDField
      FieldName = 'Kol'
      Origin = '#Tmp.Kol'
      Precision = 18
      Size = 3
    end
    object spSelectDemandTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object spSelectDemandTovarKolPerPak: TSmallintField
      FieldName = 'KolPerPak'
    end
    object spSelectDemandTovarSumma: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spSelectDemandTovarWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object spSelectDemandTovarZakazPak: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ZakazPak'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spSelectDemandTovarZakazWeight: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ZakazWeight'
      DisplayFormat = '0.0'
      Calculated = True
    end
    object spSelectDemandTovarPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spSelectDemandTovarSummaWithOutNDS: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOutNDS'
      Calculated = True
    end
    object spSelectDemandTovarVolume: TFloatField
      FieldName = 'Volume'
      Origin = '#Tmp.Volume'
    end
    object spSelectDemandTovarZakazVolume: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZakazVolume'
      Calculated = True
    end
    object spSelectDemandTovarKolPakOnTray: TSmallintField
      FieldName = 'KolPakOnTray'
    end
    object spSelectDemandTovarZakazPalet: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ZakazPalet'
      DisplayFormat = '0.0'
      Calculated = True
    end
  end
  object dsSelectDemandTovar: TDataSource
    DataSet = spSelectDemandTovar
    Left = 304
    Top = 417
  end
  object upSelectDemandTovar: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandD'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  PointNo = :PointNo,'
      '  BarCode = :BarCode,'
      '  Price = :Price,'
      '  Kol = :Kol'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo and'
      '  PointNo = :OLD_PointNo')
    InsertSQL.Strings = (
      'insert into DemandD'
      '  (NaklNo, PrihNo, PointNo, BarCode, Price, Kol)'
      'values'
      '  (:NaklNo, :PrihNo, :PointNo, :BarCode, :Price, :Kol)')
    DeleteSQL.Strings = (
      'delete from DemandD'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo and'
      '  PointNo = :OLD_PointNo')
    Left = 304
    Top = 464
  end
  object PopupMenuD: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 704
    Top = 393
    object N5: TMenuItem
      Action = acAddDemandD
    end
    object N6: TMenuItem
      Action = acDelDemandD
      ShortCut = 46
    end
  end
  object quGetSumDamandR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Summa'
      'FROM DemandR'
      'WHERE PointNo = :PointNo AND'
      '      NaklNo = :NaklNo ')
    Left = 152
    Top = 465
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PointNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quGetSumDamandRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.DemandR.Summa'
      Precision = 18
      Size = 2
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521628055500000000
    ReportOptions.LastChange = 39084.559462314820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 528
    Top = 495
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBdsDemandM'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBdsSelectDemandTovar'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBdsSelectDemandTovar'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NaklNo=NaklNo'
      'PrihNo=PrihNo'
      'PointNo=PointNo'
      'BarCode=BarCode'
      'NameTovar=NameTovar'
      'CompanyName=CompanyName'
      'Price=Price'
      'Kol=Kol'
      'EdIzm=EdIzm'
      'KolPerPak=KolPerPak'
      'Summa=Summa'
      'Weight=Weight'
      'ZakazPak=ZakazPak'
      'ZakazWeight=ZakazWeight'
      'PointName=PointName')
    DataSet = spSelectDemandTovar
    Left = 528
    Top = 391
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBdsDemandM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OKPO=OKPO'
      'Name=Name'
      'NameLong=NameLong'
      'NaklNo=NaklNo'
      'DateNakl=DateNakl'
      'Nom=Nom'
      'Summa=Summa'
      'UserNo=UserNo'
      'DateInsert=DateInsert'
      'DateNeedOplat=DateNeedOplat'
      'ContractNo=ContractNo'
      'TipTara=TipTara'
      'Locked=Locked'
      'UserNoLocked=UserNoLocked'
      'DateTimeLastUpdate=DateTimeLastUpdate'
      'UserNoLastUpdate=UserNoLastUpdate'
      'Spravka=Spravka'
      'DateForPlan=DateForPlan'
      'PointList=PointList'
      'ServiceNo=ServiceNo')
    DataSet = fmDemand.spSelectListDemand
    Left = 528
    Top = 439
  end
  object spGetPlanDemand: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetPlanDemand'
    Left = 792
    Top = 82
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
        Value = '1'
      end>
    object spGetPlanDemandSumPlan: TBCDField
      FieldName = 'SumPlan'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object spGetPlanDemandSumPrih: TBCDField
      FieldName = 'SumPrih'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object spGetPlanDemandSumNotPrih: TBCDField
      FieldName = 'SumNotPrih'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object spGetPlanDemandPercentPlanAfter: TBCDField
      FieldName = 'PercentPlanAfter'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 15
    end
    object spGetPlanDemandPercentPlanBefore: TBCDField
      FieldName = 'PercentPlanBefore'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 16
    end
  end
  object dsGetPlanDemand: TDataSource
    DataSet = spGetPlanDemand
    Left = 664
    Top = 210
  end
  object spSelectNaklPForDemand: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectNaklPForDemand'
    Left = 416
    Top = 217
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end>
    object spSelectNaklPForDemandPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spSelectNaklPForDemandNaklPNo: TIntegerField
      FieldName = 'NaklPNo'
    end
    object spSelectNaklPForDemandNom: TIntegerField
      FieldName = 'Nom'
    end
    object spSelectNaklPForDemandDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spSelectNaklPForDemandSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object spSelectNaklPForDemandDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object spSelectNaklPForDemandDateTimeFact: TDateTimeField
      FieldName = 'DateTimeFact'
    end
    object spSelectNaklPForDemandUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
  end
end
