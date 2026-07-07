object fmEditNaklRRet: TfmEditNaklRRet
  Left = 48
  Top = 132
  Width = 1011
  Height = 499
  Caption = #1042#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnDestroy = FormDestroy
  PixelsPerInch = 120
  TextHeight = 17
  object Panel2: TPanel
    Left = 0
    Top = 28
    Width = 1003
    Height = 174
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    OnExit = Panel2Exit
    object Label5: TLabel
      Left = 20
      Top = 10
      Width = 14
      Height = 17
      Caption = #8470
    end
    object Label6: TLabel
      Left = 118
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1072
    end
    object Label7: TLabel
      Left = 207
      Top = 10
      Width = 57
      Height = 17
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label8: TLabel
      Left = 20
      Top = 59
      Width = 25
      Height = 17
      Caption = #1058#1080#1087
    end
    object Label9: TLabel
      Left = 542
      Top = 59
      Width = 40
      Height = 17
      Caption = #1057#1082#1083#1072#1076
    end
    object Label1: TLabel
      Left = 719
      Top = 59
      Width = 91
      Height = 17
      Caption = #1090#1072#1088#1085#1099#1081' '#1089#1082#1083#1072#1076
    end
    object Label2: TLabel
      Left = 591
      Top = 10
      Width = 42
      Height = 17
      Caption = #1057#1091#1084#1084#1072
    end
    object Label3: TLabel
      Left = 20
      Top = 108
      Width = 55
      Height = 17
      Caption = #1057#1087#1088#1072#1074#1082#1072
    end
    object Label4: TLabel
      Left = 148
      Top = 59
      Width = 40
      Height = 17
      Caption = #1040#1076#1088#1077#1089
    end
    object Label10: TLabel
      Left = 689
      Top = 10
      Width = 40
      Height = 17
      Caption = #1058#1086#1074#1072#1088
    end
    object Label11: TLabel
      Left = 788
      Top = 10
      Width = 33
      Height = 17
      Caption = #1058#1072#1088#1072
    end
    object Label12: TLabel
      Left = 542
      Top = 108
      Width = 43
      Height = 17
      Caption = #1040#1092#1090#1072#1088
    end
    object Label13: TLabel
      Left = 719
      Top = 108
      Width = 103
      Height = 17
      Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1072#1075#1077#1085#1090
    end
    object deNom: TDBEdit
      Left = 20
      Top = 30
      Width = 90
      Height = 25
      AutoSelect = False
      DataField = 'Nom'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 0
    end
    object deDateNakl: TDBEdit
      Left = 118
      Top = 30
      Width = 80
      Height = 25
      AutoSelect = False
      DataField = 'DateNakl'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 1
    end
    object deNamePost: TDBEdit
      Left = 207
      Top = 30
      Width = 365
      Height = 25
      DataField = 'Name'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 2
    end
    object deSkladName: TDBEdit
      Left = 542
      Top = 79
      Width = 168
      Height = 25
      TabStop = False
      DataField = 'SkladName'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 7
    end
    object deSkladNameTara: TDBEdit
      Left = 719
      Top = 79
      Width = 159
      Height = 25
      TabStop = False
      DataField = 'SkladNameTara'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 8
    end
    object deNameBuh: TDBEdit
      Left = 20
      Top = 79
      Width = 119
      Height = 25
      TabStop = False
      DataField = 'NameBuh'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 6
    end
    object deSummaOut: TDBEdit
      Left = 591
      Top = 30
      Width = 90
      Height = 25
      TabStop = False
      DataField = 'SummaOut'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 3
    end
    object deSpravka: TDBEdit
      Left = 20
      Top = 128
      Width = 513
      Height = 25
      AutoSelect = False
      DataField = 'Spravka'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 9
    end
    object cbLocked: TDBCheckBox
      Left = 896
      Top = 30
      Width = 60
      Height = 20
      Caption = #1041#1083#1086#1082
      DataField = 'Locked'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 11
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object deSummaTara: TDBEdit
      Left = 788
      Top = 30
      Width = 90
      Height = 25
      DataField = 'SummaTara'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 5
    end
    object deSummaTovar: TDBEdit
      Left = 689
      Top = 30
      Width = 90
      Height = 25
      DataField = 'SummaTovar'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 4
    end
    object deUserName: TDBEdit
      Left = 542
      Top = 128
      Width = 168
      Height = 25
      DataField = 'UserName'
      DataSource = fmNaklRRet.dsNaklRRet
      ReadOnly = True
      TabOrder = 10
    end
    object DBCheckBox1: TDBCheckBox
      Left = 896
      Top = 79
      Width = 90
      Height = 21
      Caption = #1055#1086#1084#1077#1090#1082#1072
      DataField = 'Ask'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 12
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object lcSotrudName: TDBLookupComboBox
      Left = 719
      Top = 128
      Width = 194
      Height = 25
      DataField = 'SotrudName'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 13
      OnKeyDown = lcSotrudNameKeyDown
    end
    object lcAddress: TDBLookupComboBox
      Left = 148
      Top = 79
      Width = 381
      Height = 25
      DataField = 'AddressLC'
      DataSource = fmNaklRRet.dsNaklRRet
      TabOrder = 14
    end
  end
  object PageControl2: TPageControl
    Left = 0
    Top = 202
    Width = 1003
    Height = 245
    ActivePage = tsNaklRRetTovar
    Align = alClient
    TabOrder = 1
    object tsNaklRRetTovar: TTabSheet
      Caption = #1058#1086#1074#1072#1088
      object DBGridNaklRRetTovar: TDBGrid
        Left = 0
        Top = 0
        Width = 995
        Height = 213
        Align = alClient
        DataSource = dsRashodRet
        PopupMenu = PopupMenu2
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'RasNo'
            ReadOnly = True
            Title.Caption = #1050#1086#1076
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTovar'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 380
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Kol'
            Title.Caption = #1050#1086#1083'-'#1074#1086
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceOut'
            Title.Caption = #1062#1077#1085#1072
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PartyNo'
            Title.Caption = #1055#1072#1088#1090#1080#1103
            Width = 119
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nom'
            ReadOnly = True
            Title.Caption = #8470' '#1088#1072#1089#1093#1086#1076#1085#1086#1081
            Width = 73
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateNakl'
            ReadOnly = True
            Title.Caption = #1044#1072#1090#1072' '#1088#1072#1089#1093#1086#1076#1085#1086#1081
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ExpDate'
            Title.Caption = #1043#1086#1076#1077#1085' '#1076#1086
            Width = 88
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            Title.Caption = #1058#1072#1088#1072' '#1087#1086#1076' '#1090#1086#1074#1072#1088#1086#1084
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SeriesNumber'
            ReadOnly = True
            Title.Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#8470
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'InventoryNumber'
            ReadOnly = True
            Title.Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#8470
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTipNDS'
            Title.Caption = #1058#1080#1087' '#1053#1044#1057
            Width = 70
            Visible = True
          end>
      end
    end
    object tsNaklRRetTara: TTabSheet
      Caption = #1058#1072#1088#1072
      ImageIndex = 1
      object RxDBGrid3: TRxDBGrid
        Left = 0
        Top = 0
        Width = 887
        Height = 315
        Align = alClient
        DataSource = dsRashodTaraRet
        PopupMenu = PopupMenu3
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'RasNo'
            Title.Caption = #1050#1086#1076
            Width = 39
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 372
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Kol'
            Title.Caption = #1050#1086#1083'-'#1074#1086
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Price'
            Title.Caption = #1062#1077#1085#1072
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTipTara'
            Title.Caption = #1058#1080#1087' '#1090#1072#1088#1099
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTipNDS'
            Title.Caption = #1058#1080#1087' '#1053#1044#1057
            Width = 60
            Visible = True
          end>
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 447
    Width = 1003
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 1003
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 999
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 986
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPrintNakl
        DropdownMenu = PopupMenu1
        Style = tbsDropDown
      end
      object ToolButton1: TToolButton
        Left = 40
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 540
    Top = 198
    object acExit: TAction
      Caption = 'acExit'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acLockUnlock: TAction
      Caption = #1041#1083#1086#1082
    end
    object acPrintNakl: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintNaklExecute
    end
    object acDelTovar: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelTovarExecute
    end
    object acDelTara: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelTaraExecute
    end
  end
  object quRashodRet: TQuery
    CachedUpdates = True
    BeforePost = quRashodRetBeforePost
    AfterPost = quRashodRetAfterPost
    BeforeDelete = quRashodRetBeforeDelete
    AfterDelete = quRashodRetAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select RashodRet.NaklNo,RashodRet.RasNo,RashodRet.TovarNo,Rashod' +
        'Ret.Kol,'
      
        '       RashodRet.PriceOut,RashodRet.PartyNo,Tovar.NameTovar,Nakl' +
        'R.Nom,NaklR.DateNakl,'
      
        '       InfoParty.TaraNo,InfoParty.ExpDate,InfoParty.SeriesNumber' +
        ',InfoParty.InventoryNumber, RashodRet.TipNDS'
      'from RashodRet,Tovar,NaklR,InfoParty'
      'where RashodRet.NaklNo=:NaklNo and'
      '      RashodRet.TovarNo=Tovar.TovarNo and'
      '      RashodRet.Rashod_NaklNo=NaklR.NaklNo and'
      '      RashodRet.TovarNo=InfoParty.TovarNo and'
      '      RashodRet.PartyNo=InfoParty.PartyNo'
      'order by RashodRet.RasNo')
    UpdateObject = UpdateRashodRet
    Left = 236
    Top = 229
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodRetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.RashodRet.NaklNo'
    end
    object quRashodRetRasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.RashodRet.RasNo'
    end
    object quRashodRetTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.RashodRet.TovarNo'
    end
    object quRashodRetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodRet.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodRetPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.RashodRet.PartyNo'
      FixedChar = True
    end
    object quRashodRetNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodRetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.RashodRet.PriceOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quRashodRetNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quRashodRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quRashodRetTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.InfoParty.TaraNo'
    end
    object quRashodRetExpDate: TDateTimeField
      FieldName = 'ExpDate'
      Origin = 'BASE.InfoParty.ExpDate'
    end
    object quRashodRetNameTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTara'
      LookupDataSet = dmDataModule.quTaraTip2
      LookupKeyFields = 'TaraNo'
      LookupResultField = 'NameTara'
      KeyFields = 'TaraNo'
      Size = 30
      Lookup = True
    end
    object quRashodRetSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      Origin = 'BASE.InfoParty.SeriesNumber'
      FixedChar = True
    end
    object quRashodRetInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      Origin = 'BASE.InfoParty.InventoryNumber'
      FixedChar = True
    end
    object quRashodRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.RashodRet.TipNDS'
    end
    object quRashodRetNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
  end
  object quRashodTaraRet: TQuery
    CachedUpdates = True
    BeforePost = quRashodTaraRetBeforePost
    BeforeDelete = quRashodTaraRetBeforeDelete
    AfterDelete = quRashodTaraRetAfterDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select RashodTaraRet.NaklNo,RashodTaraRet.RasNo,RashodTaraRet.Ta' +
        'raNo,'
      
        '       RashodTaraRet.Kol,RashodTaraRet.Price,Tara.NameTara,Rasho' +
        'dTaraRet.TipTara, RashodTaraRet.TipNDS'
      'from RashodTaraRet,Tara'
      'where RashodTaraRet.NaklNo=:NaklNo and'
      '      RashodTaraRet.TaraNo=Tara.TaraNo'
      'order by RashodTaraRet.RasNo                 ')
    UpdateObject = UpdateRashodTaraRet
    Left = 340
    Top = 229
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraRetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.RashodTaraRet.NaklNo'
    end
    object quRashodTaraRetRasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.RashodTaraRet.RasNo'
    end
    object quRashodTaraRetTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.RashodTaraRet.TaraNo'
    end
    object quRashodTaraRetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTaraRet.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraRetPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTaraRet.Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quRashodTaraRetNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraRetTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.RashodTaraRet.TipTara'
    end
    object quRashodTaraRetNameTipTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipTara'
      LookupDataSet = dmDataModule.quTipsTara
      LookupKeyFields = 'TipTara'
      LookupResultField = 'NameTipTara'
      KeyFields = 'TipTara'
      Lookup = True
    end
    object quRashodTaraRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.RashodTaraRet.TipNDS'
    end
    object quRashodTaraRetNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
  end
  object dsRashodRet: TDataSource
    DataSet = quRashodRet
    Left = 236
    Top = 277
  end
  object dsRashodTaraRet: TDataSource
    DataSet = quRashodTaraRet
    Left = 340
    Top = 277
  end
  object PopupMenu1: TPopupMenu
    Left = 84
    Top = 241
  end
  object quNaklRPrintCorr: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl'
      'from NaklR'
      
        'where NaklNo in (select Rashod_NaklNo from RashodRet where NaklN' +
        'o=:NaklNo group by Rashod_NaklNo)'
      'order by NaklR.DateNakl,NaklR.Nom')
    Left = 92
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quNaklRPrintCorrNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRPrintCorrNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRPrintCorrDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 524
    Top = 337
    object N1: TMenuItem
      Action = acDelTovar
      ShortCut = 46
    end
  end
  object UpdateRashodRet: TUpdateSQL
    ModifySQL.Strings = (
      'update RashodRet'
      'set'
      '  TipNDS = :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    InsertSQL.Strings = (
      'insert into RashodRet'
      
        '  (NaklNo, RasNo, TovarNo, Kol, PriceOut, PartyNo, Rashod_NaklNo' +
        ', Rashod_RasNo, TipNDS)'
      'values'
      
        '  (:NaklNo, :RasNo, :TovarNo, :Kol, :PriceOut, :PartyNo, :Rashod' +
        '_NaklNo, '
      '   :Rashod_RasNo, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from RashodRet'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    Left = 236
    Top = 337
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 500
    Top = 281
  end
  object PopupMenu3: TPopupMenu
    Left = 116
    Top = 337
    object acDelTara1: TMenuItem
      Action = acDelTara
      ShortCut = 46
    end
  end
  object UpdateRashodTaraRet: TUpdateSQL
    ModifySQL.Strings = (
      'update RashodTaraRet'
      'set'
      '  TipNDS = :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    InsertSQL.Strings = (
      'insert into RashodTaraRet'
      '  (NaklNo, RasNo, TaraNo, Kol, Price, TipTara, TipNDS)'
      'values'
      '  (:NaklNo, :RasNo, :TaraNo, :Kol, :Price, :TipTara, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from RashodTaraRet'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    Left = 340
    Top = 337
  end
  object quNaklRPrintCorrNew: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select M.ReestrNo, M.NalogNom, M.DateReestr'
      'from ReestrNalogNaklM M, ReestrNalogNaklD D'
      'where M.ReestrNo = D.ReestrNo'
      ' and  M.TipReestr = 2'
      ' and  D.DocNo = :NaklNo'
      'order by M.DateReestr, M.NalogNom')
    Left = 260
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quNaklRPrintCorrNewReestrNo: TIntegerField
      FieldName = 'ReestrNo'
      Origin = 'BASE.ReestrNalogNaklM.ReestrNo'
    end
    object quNaklRPrintCorrNewNalogNom: TStringField
      FieldName = 'NalogNom'
      Origin = 'BASE.ReestrNalogNaklM.NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNaklRPrintCorrNewDateReestr: TDateTimeField
      FieldName = 'DateReestr'
      Origin = 'BASE.ReestrNalogNaklM.DateReestr'
    end
  end
end
