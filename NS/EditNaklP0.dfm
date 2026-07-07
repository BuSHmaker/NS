object fmEditNaklP: TfmEditNaklP
  Left = 37
  Top = 173
  Width = 789
  Height = 492
  Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 781
    Height = 218
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 14
      Height = 17
      Caption = #8470
    end
    object Label2: TLabel
      Left = 108
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1077
    end
    object Label3: TLabel
      Left = 197
      Top = 10
      Width = 73
      Height = 17
      Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
    end
    object Label4: TLabel
      Left = 330
      Top = 59
      Width = 92
      Height = 17
      Caption = #1057#1091#1084#1084#1072' '#1090#1086#1074#1072#1088#1072
    end
    object Label5: TLabel
      Left = 444
      Top = 59
      Width = 33
      Height = 17
      Caption = #1058#1072#1088#1072
    end
    object Label6: TLabel
      Left = 535
      Top = 59
      Width = 32
      Height = 17
      Caption = #1044#1086#1083#1075
    end
    object Label7: TLabel
      Left = 631
      Top = 59
      Width = 87
      Height = 17
      Caption = #1044#1086#1083#1075' '#1087#1086' '#1090#1072#1088#1077
    end
    object Label8: TLabel
      Left = 473
      Top = 10
      Width = 25
      Height = 17
      Caption = #1058#1080#1087
      FocusControl = lcBuh
    end
    object Label10: TLabel
      Left = 20
      Top = 59
      Width = 40
      Height = 17
      Caption = #1057#1082#1083#1072#1076
    end
    object lbExpeditor: TLabel
      Left = 20
      Top = 108
      Width = 78
      Height = 17
      Caption = #1069#1082#1089#1087#1077#1076#1080#1090#1086#1088
    end
    object Label9: TLabel
      Left = 262
      Top = 108
      Width = 83
      Height = 17
      Caption = #1055#1088#1080#1084#1077#1095#1072#1085#1080#1077
    end
    object lbAddress: TLabel
      Left = 20
      Top = 158
      Width = 40
      Height = 17
      Caption = #1040#1076#1088#1077#1089
    end
    object Label13: TLabel
      Left = 345
      Top = 158
      Width = 64
      Height = 17
      Caption = #1042#1093'. '#1085#1086#1084#1077#1088
    end
    object Label14: TLabel
      Left = 591
      Top = 158
      Width = 54
      Height = 17
      Caption = #1042#1093'. '#1076#1072#1090#1072
    end
    object deNom: TDBEdit
      Left = 20
      Top = 30
      Width = 80
      Height = 25
      DataField = 'Nom'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 0
    end
    object deDate: TDBEdit
      Left = 108
      Top = 30
      Width = 80
      Height = 25
      DataField = 'DateNakl'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 1
    end
    object deName: TDBEdit
      Left = 197
      Top = 30
      Width = 267
      Height = 25
      TabStop = False
      DataField = 'Name'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 2
      OnDblClick = deNameDblClick
      OnKeyDown = deNameKeyDown
    end
    object deSumma: TDBEdit
      Left = 332
      Top = 79
      Width = 93
      Height = 25
      TabStop = False
      DataField = 'Summa'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 7
    end
    object deSummaTara: TDBEdit
      Left = 444
      Top = 79
      Width = 80
      Height = 25
      TabStop = False
      DataField = 'SummaTara'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 8
    end
    object deSummaDolg: TDBEdit
      Left = 535
      Top = 79
      Width = 80
      Height = 25
      TabStop = False
      DataField = 'SummaDolg'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 9
    end
    object deSummaDolgTara: TDBEdit
      Left = 631
      Top = 79
      Width = 90
      Height = 25
      TabStop = False
      DataField = 'SummaDolgTara'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 10
    end
    object lcBuh: TDBLookupComboBox
      Left = 473
      Top = 30
      Width = 89
      Height = 25
      DataField = 'BuhName'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 3
    end
    object lcUserName: TDBLookupComboBox
      Left = 138
      Top = 79
      Width = 183
      Height = 25
      DataField = 'UserName'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 6
      TabStop = False
    end
    object lcVidName: TDBLookupComboBox
      Left = 571
      Top = 30
      Width = 150
      Height = 25
      DataField = 'VidNaklName'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 4
    end
    object cbLocked: TDBCheckBox
      Left = 664
      Top = 128
      Width = 64
      Height = 21
      TabStop = False
      Caption = #1041#1083#1086#1082
      DataField = 'Locked'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 11
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object lcSkladName: TDBLookupComboBox
      Left = 20
      Top = 79
      Width = 109
      Height = 25
      DataField = 'SkladName'
      DataSource = fmNaklP_.dsNaklP
      ReadOnly = True
      TabOrder = 5
      TabStop = False
    end
    object lcbExpeditor: TDBLookupComboBox
      Left = 20
      Top = 128
      Width = 237
      Height = 25
      DataField = 'lcExpeditor'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 12
    end
    object deAskSpravka: TDBEdit
      Left = 262
      Top = 128
      Width = 299
      Height = 25
      DataField = 'AskSpravka'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 13
    end
    object DBCheckBox1: TDBCheckBox
      Left = 568
      Top = 128
      Width = 81
      Height = 21
      Caption = #1055#1086#1084#1077#1090#1082#1072
      DataField = 'Ask'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 14
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object lcAddress: TDBLookupComboBox
      Left = 20
      Top = 177
      Width = 306
      Height = 25
      DataField = 'AddressLC'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 15
    end
    object deNomInput: TDBEdit
      Left = 345
      Top = 177
      Width = 237
      Height = 25
      DataField = 'NomInput'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 16
    end
    object deDateInput: TDBEdit
      Left = 591
      Top = 177
      Width = 80
      Height = 25
      DataField = 'DateInput'
      DataSource = fmNaklP_.dsNaklP
      TabOrder = 17
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 408
    Width = 781
    Height = 51
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      781
      51)
    object bbOk: TBitBtn
      Left = 653
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1050
      ModalResult = 1
      TabOrder = 0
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
    object bbCancel: TBitBtn
      Left = 781
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 218
    Width = 781
    Height = 190
    ActivePage = tsTara
    Align = alClient
    TabOrder = 1
    TabStop = False
    object tsTovar: TTabSheet
      Caption = #1058#1086#1074#1072#1088
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 773
        Height = 158
        Align = alClient
        DataSource = dsPrihod
        Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = RxDBGrid1KeyDown
        TitleButtons = True
        OnTitleBtnClick = RxDBGrid1TitleBtnClick
        Columns = <
          item
            Expanded = False
            FieldName = 'PrihNo'
            ReadOnly = True
            Title.Caption = #8470
            Width = 35
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTovar'
            ReadOnly = True
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 370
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
            FieldName = 'Price'
            Title.Caption = #1062#1077#1085#1072
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolBreak'
            ReadOnly = True
            Title.Caption = #1041#1086#1081
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'SurPriceIn'
            Title.Caption = #1062#1077#1085#1072' 8-)'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ExpDate'
            Title.Caption = #1043#1086#1076#1077#1085' '#1076#1086
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Price0'
            Title.Caption = #1062#1077#1085#1072' '#1084#1072#1075
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'PartyNo'
            Title.Caption = #1055#1072#1088#1090#1080#1103
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            Title.Caption = #1058#1072#1088#1072' '#1087#1086#1076' '#1090#1086#1074#1072#1088#1086#1084
            Width = 163
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SeriesNumber'
            Title.Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#8470
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'InventoryNumber'
            Title.Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#8470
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
    object tsTara: TTabSheet
      Caption = #1058#1072#1088#1072
      ImageIndex = 1
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 773
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label11: TLabel
          Left = 20
          Top = 10
          Width = 62
          Height = 17
          Caption = #1058#1080#1087' '#1090#1072#1088#1099
        end
        object Label12: TLabel
          Left = 315
          Top = 10
          Width = 93
          Height = 17
          Caption = #1058#1072#1088#1085#1099#1081' '#1089#1082#1083#1072#1076
        end
      end
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 41
        Width = 773
        Height = 117
        Align = alClient
        DataSource = dsPrihodTara
        Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = RxDBGrid2KeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'PrihNo'
            ReadOnly = True
            Title.Caption = #8470
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            ReadOnly = True
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 243
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Kol'
            ReadOnly = True
            Title.Caption = #1050#1086#1083'-'#1074#1086
            Width = 84
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolDolg'
            Title.Caption = #1044#1086#1083#1075
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Price'
            Title.Caption = #1062#1077#1085#1072
            Width = 71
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
      object RxDBComboBox1: TRxDBComboBox
        Left = 89
        Top = 7
        Width = 213
        Height = 25
        Style = csDropDownList
        DataField = 'TipTara'
        DataSource = fmNaklP_.dsNaklP
        EnableValues = True
        ItemHeight = 17
        Items.Strings = (
          #1042#1086#1079#1074#1088#1072#1090#1085#1072#1103
          #1053#1077' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1090#1100
          #1047#1072#1082#1091#1087#1082#1072' '#1090#1072#1088#1099)
        TabOrder = 1
        Values.Strings = (
          '1'
          '2'
          '3')
        OnExit = RxDBComboBox1Exit
      end
      object cbOtdelNo: TDBLookupComboBox
        Left = 412
        Top = 7
        Width = 184
        Height = 25
        DataField = 'NameOtdelTara'
        DataSource = fmNaklP_.dsNaklP
        TabOrder = 2
        OnEnter = cbOtdelNoEnter
      end
    end
  end
  object quPrihod: TRxQuery
    CachedUpdates = True
    AfterEdit = quPrihodAfterEdit
    BeforePost = quPrihodBeforePost
    AfterPost = quPrihodAfterPost
    BeforeDelete = quPrihodBeforeDelete
    AfterDelete = quPrihodAfterPost
    OnNewRecord = quPrihodNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Prihod.NaklNo,Prihod.PrihNo,Prihod.TovarNo,Prihod.Kol,'
      
        '       Prihod.KolBreak,Prihod.Price,Prihod.PriceOut,Prihod.Price' +
        'Out3,'
      '       Prihod.SurPriceIn,Prihod.ExpDate,Prihod.PartyNo,'
      
        '       Tovar.NameTovar, Tovar.Price0,Prihod.TaraNo,Prihod.Series' +
        'Number,Prihod.InventoryNumber, '
      '       Prihod.TipNDS'
      'from Prihod join Tovar on (Tovar.TovarNo=Prihod.TovarNo)'
      'where (NaklNo=:NaklNo)'
      'Order by %_order'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdatePrihod
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'PrihNo'
      end>
    Left = 128
    Top = 136
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPrihodPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quPrihodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Prihod.Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodKolBreak: TBCDField
      FieldName = 'KolBreak'
      Origin = 'BASE.Prihod.KolBreak'
      Precision = 18
      Size = 3
    end
    object quPrihodPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.Prihod.Price'
      Precision = 18
      Size = 6
    end
    object quPrihodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Prihod.PriceOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quPrihodPriceOut3: TBCDField
      FieldName = 'PriceOut3'
      Origin = 'BASE.Prihod.PriceOut3'
      Precision = 18
      Size = 6
    end
    object quPrihodSurPriceIn: TBCDField
      FieldName = 'SurPriceIn'
      Origin = 'BASE.Prihod.SurPriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quPrihodExpDate: TDateTimeField
      FieldName = 'ExpDate'
      Origin = 'BASE.Prihod.ExpDate'
      EditMask = '!99/99/0099;1;_'
    end
    object quPrihodPrice0: TBCDField
      FieldName = 'Price0'
      Origin = 'BASE.Tovar.Price0'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quPrihodPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.Prihod.PartyNo'
      FixedChar = True
    end
    object quPrihodTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.Prihod.TaraNo'
    end
    object quPrihodNameTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTara'
      LookupDataSet = dmDataModule.quTaraTip2
      LookupKeyFields = 'TaraNo'
      LookupResultField = 'NameTara'
      KeyFields = 'TaraNo'
      Size = 50
      Lookup = True
    end
    object quPrihodSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      Origin = 'BASE.Prihod.SeriesNumber'
      FixedChar = True
    end
    object quPrihodInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      Origin = 'BASE.Prihod.InventoryNumber'
      FixedChar = True
    end
    object quPrihodTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Prihod.TipNDS'
    end
    object quPrihodNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 128
    Top = 184
  end
  object quPrihodTara: TRxQuery
    CachedUpdates = True
    AfterEdit = quPrihodTaraAfterEdit
    BeforePost = quPrihodTaraBeforePost
    AfterPost = quPrihodTaraAfterPost
    BeforeDelete = quPrihodTaraBeforeDelete
    AfterDelete = quPrihodTaraAfterPost
    OnNewRecord = quPrihodTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PrihodTara.NaklNo,PrihodTara.PrihNo,PrihodTara.TaraNo,'
      '       PrihodTara.Kol,PrihodTara.KolDolg,PrihodTara.Price,'
      '       Tara.NameTara, PrihodTara.TipNDS'
      'from PrihodTara join Tara on (Tara.TaraNo=PrihodTara.TaraNo)'
      'where (NaklNo=:NaklNo)'
      ''
      ' '
      ' ')
    UpdateObject = UpdatePrihodTara
    Macros = <>
    Left = 216
    Top = 137
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihodTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPrihodTaraPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quPrihodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quPrihodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.PrihodTara.Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodTaraKolDolg: TBCDField
      FieldName = 'KolDolg'
      Origin = 'BASE.PrihodTara.KolDolg'
      Precision = 18
      Size = 3
    end
    object quPrihodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.PrihodTara.Price'
      Precision = 18
      Size = 6
    end
    object quPrihodTaraNameTara: TStringField
      FieldName = 'NameTara'
      LookupDataSet = dmDataModule.quTaraTip2
      LookupKeyFields = 'TaraNo'
      LookupResultField = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.PrihodTara.TipNDS'
    end
    object quPrihodTaraNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
  end
  object dsPrihodTara: TDataSource
    DataSet = quPrihodTara
    Left = 212
    Top = 193
  end
  object UpdatePrihod: TUpdateSQL
    ModifySQL.Strings = (
      'update Prihod'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol,'
      '  KolBreak = :KolBreak,'
      '  Price = :Price,'
      '  PriceOut = :PriceOut,'
      '  PriceOut3 = :PriceOut3,'
      '  SurPriceIn = :SurPriceIn,'
      '  ExpDate = :ExpDate,'
      '  PartyNo = :PartyNo,'
      '  TaraNo = :TaraNo,'
      '  SeriesNumber = :SeriesNumber,'
      '  InventoryNumber = :InventoryNumber,'
      '  TipNDS = :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into Prihod'
      
        '  (NaklNo, PrihNo, TovarNo, Kol, KolBreak, Price, PriceOut, Pric' +
        'eOut3, '
      
        '   SurPriceIn, ExpDate, PartyNo, TaraNo, SeriesNumber, Inventory' +
        'Number, TipNDS)'
      'values'
      
        '  (:NaklNo, :PrihNo, :TovarNo, :Kol, :KolBreak, :Price, :PriceOu' +
        't, :PriceOut3, '
      
        '   :SurPriceIn, :ExpDate, :PartyNo, :TaraNo, :SeriesNumber, :Inv' +
        'entoryNumber, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from Prihod'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 132
    Top = 241
  end
  object UpdatePrihodTara: TUpdateSQL
    ModifySQL.Strings = (
      'update PrihodTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  KolDolg = :KolDolg,'
      '  Price = :Price,'
      '  TipNDS= :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into PrihodTara'
      '  (NaklNo, PrihNo, TaraNo, Kol, KolDolg, Price, TipNDS)'
      'values'
      '  (:NaklNo, :PrihNo, :TaraNo, :Kol, :KolDolg, :Price, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from PrihodTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 212
    Top = 241
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 340
    Top = 201
  end
end
