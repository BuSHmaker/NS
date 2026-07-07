object fmEditTradePoint: TfmEditTradePoint
  Left = 87
  Top = 139
  BorderStyle = bsSingle
  Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
  ClientHeight = 605
  ClientWidth = 902
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 15
  object GroupBox1: TGroupBox
    Left = 0
    Top = 81
    Width = 902
    Height = 120
    Align = alTop
    Caption = ' '#1052#1077#1089#1090#1086' '#1087#1086#1083#1086#1078#1077#1085#1080#1077' '
    TabOrder = 1
    DesignSize = (
      902
      120)
    object Label2: TLabel
      Left = 13
      Top = 18
      Width = 108
      Height = 15
      Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1081' '#1087#1091#1085#1082#1090
    end
    object Label1: TLabel
      Left = 13
      Top = 53
      Width = 34
      Height = 15
      Caption = #1040#1076#1088#1077#1089
    end
    object Label10: TLabel
      Left = 579
      Top = 19
      Width = 99
      Height = 15
      Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1088#1077#1075#1080#1086#1085
    end
    object Label14: TLabel
      Left = 13
      Top = 85
      Width = 54
      Height = 17
      AutoSize = False
      Caption = #1044#1086#1083#1075#1086#1090#1072
    end
    object Label15: TLabel
      Left = 263
      Top = 85
      Width = 56
      Height = 17
      AutoSize = False
      Caption = #1064#1080#1088#1086#1090#1072
    end
    object Label16: TLabel
      Left = 479
      Top = 85
      Width = 56
      Height = 17
      AutoSize = False
      Caption = #1057#1077#1082#1090#1086#1088
    end
    object DBEdit1: TDBEdit
      Left = 127
      Top = 50
      Width = 766
      Height = 26
      Anchors = [akLeft, akTop, akRight]
      BevelEdges = [beLeft, beTop, beRight]
      BiDiMode = bdLeftToRight
      DataField = 'Address'
      DataSource = DataProject.dsTradePoint
      ParentBiDiMode = False
      TabOrder = 2
    end
    object RxDBLookupCombo5: TRxDBLookupCombo
      Left = 687
      Top = 18
      Width = 208
      Height = 27
      DropDownCount = 8
      DataField = 'TradeRegionNameLC'
      DataSource = DataProject.dsTradePoint
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 1
    end
    object DBEdit5: TDBEdit
      Left = 126
      Top = 82
      Width = 116
      Height = 26
      DataField = 'GEOlongitude'
      DataSource = DataProject.dsTradePoint
      TabOrder = 3
    end
    object DBEdit6: TDBEdit
      Left = 336
      Top = 82
      Width = 118
      Height = 26
      DataField = 'GEOwidth'
      DataSource = DataProject.dsTradePoint
      TabOrder = 4
    end
    object RxDBComboEdit1: TRxDBComboEdit
      Left = 127
      Top = 18
      Width = 447
      Height = 22
      DataField = 'PopulatedPointNameLC'
      DataSource = DataProject.dsTradePoint
      ButtonWidth = 22
      NumGlyphs = 1
      TabOrder = 0
      OnButtonClick = RxDBComboEdit1ButtonClick
    end
    object DBEdit7: TDBEdit
      Left = 528
      Top = 82
      Width = 89
      Height = 26
      DataField = 'Sektor'
      DataSource = DataProject.dsTradePoint
      TabOrder = 5
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 902
    Height = 81
    Align = alTop
    Caption = ' '#1053#1072#1079#1074#1072#1085#1080#1077' '#1080' '#1088#1077#1082#1074#1080#1079#1080#1090#1099
    TabOrder = 0
    DesignSize = (
      902
      81)
    object DBText1: TDBText
      Left = 52
      Top = 21
      Width = 53
      Height = 17
      DataField = 'TradePointNo'
      DataSource = DataProject.dsTradePoint
    end
    object Label3: TLabel
      Left = 13
      Top = 21
      Width = 22
      Height = 15
      Caption = #1050#1086#1076
    end
    object Label4: TLabel
      Left = 145
      Top = 19
      Width = 57
      Height = 15
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    end
    object Label7: TLabel
      Left = 13
      Top = 48
      Width = 167
      Height = 15
      Caption = #1054#1089#1085#1086#1074#1085#1086#1077' '#1102#1088#1080#1076#1080#1095#1077#1089#1082#1086#1077' '#1083#1080#1094#1086
    end
    object DBEdit3: TDBEdit
      Left = 223
      Top = 17
      Width = 675
      Height = 26
      Anchors = [akLeft, akTop, akRight, akBottom]
      BevelEdges = [beLeft, beTop, beRight]
      BiDiMode = bdLeftToRight
      DataField = 'TradePointName'
      DataSource = DataProject.dsTradePoint
      ParentBiDiMode = False
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 222
      Top = 45
      Width = 675
      Height = 26
      Anchors = [akLeft, akTop, akRight, akBottom]
      BevelEdges = [beLeft, beTop, beRight]
      BiDiMode = bdLeftToRight
      DataField = 'MainOrganization'
      DataSource = DataProject.dsTradePoint
      ParentBiDiMode = False
      TabOrder = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 201
    Width = 902
    Height = 177
    Align = alTop
    Caption = ' '#1058#1086#1088#1075#1086#1074#1099#1077' '#1087#1072#1088#1072#1084#1077#1090#1088#1099' '
    TabOrder = 2
    object Label8: TLabel
      Left = 13
      Top = 23
      Width = 114
      Height = 15
      Caption = #1058#1080#1087' '#1090#1086#1088#1075#1086#1074#1086#1081' '#1090#1086#1095#1082#1080
    end
    object Label11: TLabel
      Left = 13
      Top = 105
      Width = 97
      Height = 15
      Caption = #1042#1088#1077#1084#1103' '#1088#1072#1073#1086#1090#1099' '#1089' '
    end
    object Label12: TLabel
      Left = 274
      Top = 105
      Width = 14
      Height = 15
      Caption = #1087#1086
    end
    object Label5: TLabel
      Left = 274
      Top = 137
      Width = 14
      Height = 15
      Caption = #1087#1086
    end
    object Label13: TLabel
      Left = 13
      Top = 137
      Width = 65
      Height = 15
      Caption = #1055#1077#1088#1077#1088#1099#1074' '#1089' '
    end
    object Label9: TLabel
      Left = 13
      Top = 55
      Width = 75
      Height = 15
      Caption = #1050#1072#1085#1072#1083' '#1089#1073#1099#1090#1072
    end
    object RxDBLookupCombo3: TRxDBLookupCombo
      Left = 155
      Top = 21
      Width = 251
      Height = 27
      DropDownCount = 8
      DataField = 'TypeTradePointNameLC'
      DataSource = DataProject.dsTradePoint
      TabOrder = 0
    end
    object cxDBTimeEdit1: TcxDBTimeEdit
      Left = 157
      Top = 103
      AutoSize = False
      DataBinding.DataField = 'StartTimeOfWork'
      DataBinding.DataSource = DataProject.dsTradePoint
      Style.BorderColor = clScrollBar
      Style.BorderStyle = ebs3D
      Style.TextColor = clBlack
      TabOrder = 1
      Height = 22
      Width = 97
    end
    object cxDBTimeEdit2: TcxDBTimeEdit
      Left = 308
      Top = 103
      AutoSize = False
      DataBinding.DataField = 'EndTimeOfWork'
      DataBinding.DataSource = DataProject.dsTradePoint
      Style.BorderColor = clScrollBar
      Style.BorderStyle = ebs3D
      Style.TextColor = clBlack
      TabOrder = 2
      Height = 22
      Width = 98
    end
    object cxDBTimeEdit3: TcxDBTimeEdit
      Left = 308
      Top = 134
      AutoSize = False
      DataBinding.DataField = 'EndTimeOfBreak'
      DataBinding.DataSource = DataProject.dsTradePoint
      Style.BorderColor = clScrollBar
      Style.BorderStyle = ebs3D
      Style.TextColor = clBlack
      TabOrder = 4
      Height = 23
      Width = 98
    end
    object cxDBTimeEdit4: TcxDBTimeEdit
      Left = 157
      Top = 134
      AutoSize = False
      DataBinding.DataField = 'StartTimeOfBreak'
      DataBinding.DataSource = DataProject.dsTradePoint
      Style.BorderColor = clScrollBar
      Style.BorderStyle = ebs3D
      Style.TextColor = clBlack
      TabOrder = 3
      Height = 23
      Width = 97
    end
    object GroupBox7: TGroupBox
      Left = 420
      Top = 17
      Width = 480
      Height = 158
      Align = alRight
      Anchors = [akLeft, akTop, akRight, akBottom]
      Caption = ' '#1050#1072#1090#1077#1075#1086#1088#1080#1080' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103' '
      TabOrder = 5
      object Panel6: TPanel
        Left = 378
        Top = 17
        Width = 100
        Height = 139
        Align = alRight
        TabOrder = 0
        object BitBtn6: TBitBtn
          Left = 12
          Top = 10
          Width = 76
          Height = 25
          Action = aAddPlanCategory
          Caption = #1044#1086#1073#1072#1074#1080#1090#1100
          TabOrder = 0
        end
        object BitBtn7: TBitBtn
          Left = 12
          Top = 42
          Width = 76
          Height = 26
          Action = aDelPlanCategory
          Caption = #1059#1076#1072#1083#1080#1090#1100
          TabOrder = 1
        end
      end
      object Panel7: TPanel
        Left = 2
        Top = 17
        Width = 376
        Height = 139
        Align = alClient
        TabOrder = 1
        object DBGridEh3: TDBGridEh
          Left = 1
          Top = 1
          Width = 374
          Height = 137
          Align = alClient
          AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
          BorderStyle = bsNone
          DataSource = dsPlanCategory
          Flat = True
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -12
          FooterFont.Name = 'Microsoft Sans Serif'
          FooterFont.Style = []
          Options = [dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          PopupMenu = pmPlanCategory
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Microsoft Sans Serif'
          TitleFont.Style = []
          Columns = <
            item
              EditButtons = <>
              FieldName = 'PlanCategoryName'
              Footers = <>
              Title.Caption = #1050#1072#1090#1077#1075#1086#1088#1080#1103' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103
              Width = 142
            end
            item
              EditButtons = <>
              FieldName = 'GroupDistributionName'
              Footers = <>
              Title.Caption = #1043#1088#1091#1087#1087#1072' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
              Width = 125
            end>
        end
      end
    end
    object RxDBLookupCombo1: TRxDBLookupCombo
      Left = 155
      Top = 53
      Width = 251
      Height = 28
      DropDownCount = 8
      DataField = 'SaleChannelNameLC'
      DataSource = DataProject.dsTradePoint
      TabOrder = 6
    end
  end
  object GroupBox4: TGroupBox
    Left = 0
    Top = 378
    Width = 902
    Height = 54
    Align = alTop
    Caption = ' '#1044#1086#1087#1086#1083#1085#1080#1090#1077#1083#1100#1085#1086' '
    TabOrder = 3
    DesignSize = (
      902
      54)
    object Label6: TLabel
      Left = 15
      Top = 23
      Width = 34
      Height = 15
      Caption = #1048#1085#1092#1086
    end
    object DBEdit4: TDBEdit
      Left = 61
      Top = 21
      Width = 720
      Height = 26
      Anchors = [akLeft, akTop, akRight]
      DataField = 'Note'
      DataSource = DataProject.dsTradePoint
      TabOrder = 0
    end
    object DBCheckBox1: TDBCheckBox
      Left = 797
      Top = 21
      Width = 97
      Height = 17
      Anchors = [akRight, akBottom]
      Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
      DataField = 'NotWork'
      DataSource = DataProject.dsTradePoint
      TabOrder = 1
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 562
    Width = 902
    Height = 43
    Align = alBottom
    TabOrder = 6
    DesignSize = (
      902
      43)
    object BitBtn2: TBitBtn
      Left = 643
      Top = 8
      Width = 75
      Height = 26
      Anchors = [akRight, akBottom]
      Caption = 'OK'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn2Click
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
    object BitBtn1: TBitBtn
      Left = 540
      Top = 8
      Width = 76
      Height = 26
      Anchors = [akRight, akBottom]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object GroupBox5: TGroupBox
    Left = 0
    Top = 432
    Width = 417
    Height = 130
    Align = alLeft
    Caption = ' '#1057#1086#1090#1088#1091#1076#1085#1080#1082#1080' '
    TabOrder = 4
    object Panel2: TPanel
      Left = 307
      Top = 17
      Width = 108
      Height = 111
      Align = alRight
      TabOrder = 0
      object bbAddEmployee: TBitBtn
        Left = 25
        Top = 17
        Width = 77
        Height = 25
        Action = aAddEmployee
        Caption = #1044#1086#1073#1072#1074#1080#1090#1100
        TabOrder = 0
      end
      object bbDelEmployee: TBitBtn
        Left = 25
        Top = 49
        Width = 77
        Height = 26
        Action = aDelEmployee
        Caption = #1059#1076#1072#1083#1080#1090#1100
        TabOrder = 1
      end
    end
    object Panel3: TPanel
      Left = 2
      Top = 17
      Width = 305
      Height = 111
      Align = alClient
      TabOrder = 1
      object DBGridEh1: TDBGridEh
        Left = 1
        Top = 1
        Width = 303
        Height = 109
        Align = alClient
        AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
        BorderStyle = bsNone
        DataSource = dsEmployee
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -12
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        Options = [dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = pmEmployee
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            EditButtons = <>
            FieldName = 'FIO'
            Footers = <>
            Width = 1081
          end>
      end
    end
  end
  object GroupBox6: TGroupBox
    Left = 417
    Top = 432
    Width = 485
    Height = 130
    Align = alRight
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = ' '#1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1087#1086#1089#1090#1072#1074#1086#1082' '
    TabOrder = 5
    object Panel4: TPanel
      Left = 383
      Top = 17
      Width = 100
      Height = 111
      Align = alRight
      TabOrder = 0
      object BitBtn3: TBitBtn
        Left = 8
        Top = 8
        Width = 78
        Height = 26
        Action = aAddTimetableOfDelivery
        Caption = #1044#1086#1073#1072#1074#1080#1090#1100
        TabOrder = 0
      end
      object BitBtn4: TBitBtn
        Left = 8
        Top = 79
        Width = 78
        Height = 26
        Action = aDelTimetableOfDelivery
        Caption = #1059#1076#1072#1083#1080#1090#1100
        TabOrder = 1
      end
      object BitBtn5: TBitBtn
        Left = 8
        Top = 43
        Width = 78
        Height = 25
        Action = aEditTimetableOfDelivery
        Caption = #1048#1079#1084#1077#1085#1080#1090#1100
        TabOrder = 2
      end
    end
    object Panel5: TPanel
      Left = 2
      Top = 17
      Width = 381
      Height = 111
      Align = alLeft
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 1
      object DBGridEh2: TDBGridEh
        Left = 1
        Top = 1
        Width = 379
        Height = 109
        Align = alClient
        AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
        BorderStyle = bsNone
        DataSource = dsTimetableOfDelivery
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -12
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        Options = [dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = pmTimetableOfDelivery
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnDblClick = aEditTimetableOfDeliveryExecute
        Columns = <
          item
            EditButtons = <>
            FieldName = 'DayofWeekName'
            Footers = <>
            Width = 108
          end
          item
            EditButtons = <>
            FieldName = 'GroupDistributionName'
            Footers = <>
            Width = 126
          end
          item
            EditButtons = <>
            FieldName = 'TimeDelivery'
            Footers = <>
            Width = 81
          end>
      end
    end
  end
  object mdEmployee: TRxMemoryData
    FieldDefs = <
      item
        Name = 'EmployeeNo'
        DataType = ftInteger
      end
      item
        Name = 'FIO'
        DataType = ftString
        Size = 150
      end>
    Left = 40
    Top = 520
    object mdEmployeeEmployeeNo: TIntegerField
      FieldName = 'EmployeeNo'
    end
    object mdEmployeeFIO: TStringField
      FieldName = 'FIO'
      Size = 150
    end
  end
  object dsEmployee: TDataSource
    DataSet = mdEmployee
    Left = 114
    Top = 520
  end
  object pmEmployee: TPopupMenu
    Left = 186
    Top = 520
    object N1: TMenuItem
      Action = aAddEmployee
    end
    object N2: TMenuItem
      Action = aDelEmployee
    end
  end
  object ActionList1: TActionList
    Left = 698
    Top = 488
    object aDelEmployee: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 16469
      OnExecute = aDelEmployeeExecute
    end
    object aAddEmployee: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 16467
      OnExecute = aAddEmployeeExecute
    end
    object aDelTimetableOfDelivery: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 16452
      OnExecute = aDelTimetableOfDeliveryExecute
    end
    object aAddTimetableOfDelivery: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 16468
      OnExecute = aAddTimetableOfDeliveryExecute
    end
    object aEditTimetableOfDelivery: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ShortCut = 16471
      OnExecute = aEditTimetableOfDeliveryExecute
    end
    object aAddPlanCategory: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 16459
      OnExecute = aAddPlanCategoryExecute
    end
    object aDelPlanCategory: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 16462
      OnExecute = aDelPlanCategoryExecute
    end
  end
  object dsTimetableOfDelivery: TDataSource
    DataSet = mdTimetableOfDelivery
    Left = 546
    Top = 552
  end
  object pmTimetableOfDelivery: TPopupMenu
    Left = 706
    Top = 544
    object MenuItem1: TMenuItem
      Action = aAddTimetableOfDelivery
    end
    object MenuItem2: TMenuItem
      Action = aDelTimetableOfDelivery
    end
    object N3: TMenuItem
      Action = aEditTimetableOfDelivery
    end
  end
  object mdTimetableOfDelivery: TRxMemoryData
    FieldDefs = <
      item
        Name = 'DayofWeekNo'
        DataType = ftInteger
      end
      item
        Name = 'DayofWeekName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'GroupDistributionNo'
        DataType = ftSmallint
      end
      item
        Name = 'GroupDistributionName'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'TimeDelivery'
        DataType = ftString
        Size = 20
      end>
    Left = 544
    Top = 496
    object mdTimetableOfDeliveryDayofWeekNo: TIntegerField
      FieldName = 'DayofWeekNo'
    end
    object mdTimetableOfDeliveryDayofWeekName: TStringField
      FieldName = 'DayofWeekName'
    end
    object mdTimetableOfDeliveryGroupDistributionNo: TSmallintField
      FieldName = 'GroupDistributionNo'
    end
    object mdTimetableOfDeliveryGroupDistributionName: TStringField
      FieldName = 'GroupDistributionName'
      Size = 100
    end
    object mdTimetableOfDeliveryTimeDelivery: TStringField
      FieldName = 'TimeDelivery'
    end
  end
  object pmPlanCategory: TPopupMenu
    Left = 826
    Top = 328
    object MenuItem3: TMenuItem
      Action = aAddPlanCategory
    end
    object MenuItem4: TMenuItem
      Action = aDelPlanCategory
    end
  end
  object dsPlanCategory: TDataSource
    DataSet = mdPlanCategory
    Left = 530
    Top = 288
  end
  object mdPlanCategory: TRxMemoryData
    FieldDefs = <
      item
        Name = 'PlanCategoryNo'
        DataType = ftInteger
      end
      item
        Name = 'PlanCategoryName'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'GroupDistributionNo'
        DataType = ftInteger
      end
      item
        Name = 'GroupDistributionName'
        DataType = ftString
        Size = 100
      end>
    Left = 528
    Top = 352
    object mdPlanCategoryPlanCategoryNo: TIntegerField
      FieldName = 'PlanCategoryNo'
    end
    object mdPlanCategoryPlanCategoryName: TStringField
      FieldName = 'PlanCategoryName'
      Size = 100
    end
    object mdPlanCategoryGroupDistributionNo: TIntegerField
      FieldName = 'GroupDistributionNo'
    end
    object mdPlanCategoryGroupDistributionName: TStringField
      FieldName = 'GroupDistributionName'
      Size = 100
    end
  end
end
