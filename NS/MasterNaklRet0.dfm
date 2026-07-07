object fmMasterNaklRet: TfmMasterNaklRet
  Left = 85
  Top = 199
  BorderStyle = bsSingle
  Caption = #1042#1086#1079#1074#1088#1072#1090' '#1090#1086#1074#1072#1088#1072' '#1086#1090' '#1082#1083#1080#1077#1085#1090#1072
  ClientHeight = 551
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDestroy = FormDestroy
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 500
    Width = 980
    Height = 51
    Align = alBottom
    TabOrder = 0
    object bbPrev: TButton
      Left = 251
      Top = 10
      Width = 92
      Height = 31
      Action = acPrev
      TabOrder = 0
    end
    object bbNext: TButton
      Left = 345
      Top = 10
      Width = 92
      Height = 31
      Action = acNext
      TabOrder = 1
    end
    object btReady: TButton
      Left = 482
      Top = 10
      Width = 93
      Height = 31
      Action = acOK
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object bbCancel: TButton
      Left = 630
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 3
      OnClick = bbCancelClick
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 980
    Height = 500
    ActivePage = tsTovar
    Align = alClient
    TabOrder = 1
    object tsPost: TTabSheet
      Caption = 'tsPost'
      object Label1: TLabel
        Left = 30
        Top = 10
        Width = 291
        Height = 17
        Caption = #1055#1072#1088#1090#1085#1077#1088' '#1086#1090' '#1082#1086#1090#1086#1088#1086#1075#1086' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1089#1103' '#1074#1086#1079#1074#1088#1072#1090
      end
      object Label2: TLabel
        Left = 30
        Top = 69
        Width = 145
        Height = 17
        Caption = #1040#1076#1088#1077#1089' '#1090#1086#1088#1075#1086#1074#1086#1081' '#1090#1086#1095#1082#1080
      end
      object Label3: TLabel
        Left = 30
        Top = 128
        Width = 100
        Height = 17
        Caption = #1058#1080#1087' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      end
      object Label4: TLabel
        Left = 207
        Top = 128
        Width = 185
        Height = 17
        Caption = #1057#1082#1083#1072#1076' '#1076#1083#1103' '#1087#1088#1080#1077#1084#1072' '#1074#1086#1079#1074#1088#1072#1090#1072
      end
      object Label11: TLabel
        Left = 443
        Top = 128
        Width = 93
        Height = 17
        Caption = #1058#1072#1088#1085#1099#1081' '#1089#1082#1083#1072#1076
      end
      object edNamePost: TComboEdit
        Left = 30
        Top = 30
        Width = 444
        Height = 25
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = edNamePostButtonClick
        OnEnter = edNamePostEnter
      end
      object cbTipNakl: TComboBox
        Left = 30
        Top = 148
        Width = 158
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 2
        OnChange = cbTipNaklChange
      end
      object cbSklads: TComboBox
        Left = 207
        Top = 148
        Width = 218
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 3
        OnChange = cbSkladsChange
      end
      object edAddress: TEdit
        Left = 30
        Top = 89
        Width = 444
        Height = 25
        ReadOnly = True
        TabOrder = 1
      end
      object cbSkladsTara: TComboBox
        Left = 443
        Top = 148
        Width = 218
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 4
        OnChange = cbSkladsTaraChange
      end
    end
    object tsTovar: TTabSheet
      Caption = 'tsTovar'
      ImageIndex = 1
      OnShow = tsTovarShow
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 972
        Height = 468
        Align = alClient
        DataSource = dsTovar
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnDblClick = acEditTovarExecute
        OnKeyDown = RxDBGrid1KeyDown
        OnKeyPress = RxDBGrid1KeyPress
        TitleButtons = True
        OnTitleBtnClick = RxDBGrid1TitleBtnClick
        Columns = <
          item
            Expanded = False
            FieldName = 'TovarNo'
            ReadOnly = True
            Title.Caption = #1050#1086#1076
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Caption = #1041#1088#1077#1085#1076
            Width = 197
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
            FieldName = 'KolRet'
            Title.Caption = #1050#1086#1083'-'#1074#1086
            Visible = True
          end>
      end
    end
    object tsNaklRet: TTabSheet
      Caption = 'tsNaklRet'
      ImageIndex = 2
      OnHide = tsNaklRetHide
      OnShow = tsNaklRetShow
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 972
        Height = 119
        Align = alTop
        BevelInner = bvLowered
        BorderWidth = 3
        TabOrder = 0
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
          Left = 158
          Top = 59
          Width = 40
          Height = 17
          Caption = #1057#1082#1083#1072#1076
        end
        object Label12: TLabel
          Left = 561
          Top = 10
          Width = 42
          Height = 17
          Caption = #1057#1091#1084#1084#1072
        end
        object Label13: TLabel
          Left = 679
          Top = 10
          Width = 33
          Height = 17
          Caption = #1058#1072#1088#1072
        end
        object deNom: TDBEdit
          Left = 20
          Top = 30
          Width = 90
          Height = 25
          DataField = 'Nom'
          DataSource = dsNaklRRet
          TabOrder = 0
        end
        object deDateNakl: TDBEdit
          Left = 118
          Top = 30
          Width = 80
          Height = 25
          DataField = 'DateNakl'
          DataSource = dsNaklRRet
          TabOrder = 1
        end
        object deNamePost: TDBEdit
          Left = 207
          Top = 30
          Width = 346
          Height = 25
          DataField = 'Name'
          DataSource = dsNaklRRet
          ReadOnly = True
          TabOrder = 2
        end
        object lcBuhName: TDBLookupComboBox
          Left = 20
          Top = 79
          Width = 119
          Height = 25
          DataField = 'BuhName'
          DataSource = dsNaklRRet
          ReadOnly = True
          TabOrder = 3
        end
        object lcSkladName: TDBLookupComboBox
          Left = 158
          Top = 79
          Width = 198
          Height = 25
          DataField = 'SkladName'
          DataSource = dsNaklRRet
          ReadOnly = True
          TabOrder = 4
        end
        object edSummaOut: TCurrencyEdit
          Left = 561
          Top = 30
          Width = 110
          Height = 25
          AutoSize = False
          DisplayFormat = '0.00'
          ReadOnly = True
          TabOrder = 5
        end
        object edSummaTara: TCurrencyEdit
          Left = 679
          Top = 30
          Width = 110
          Height = 25
          AutoSize = False
          DisplayFormat = '0.00'
          ReadOnly = True
          TabOrder = 6
        end
      end
      object PageControl2: TPageControl
        Left = 0
        Top = 119
        Width = 972
        Height = 349
        ActivePage = tsNaklRRetTovar
        Align = alClient
        TabOrder = 1
        object tsNaklRRetTovar: TTabSheet
          Caption = #1058#1086#1074#1072#1088
          object DBGridNaklRRetTovar: TDBGrid
            Left = 0
            Top = 0
            Width = 964
            Height = 317
            Align = alClient
            DataSource = dsRashodRet
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -14
            TitleFont.Name = 'Microsoft Sans Serif'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'NameTovar'
                Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
                Width = 370
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Kol'
                Title.Caption = #1050#1086#1083'-'#1074#1086
                Width = 81
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PriceOut'
                Title.Caption = #1062#1077#1085#1072
                Width = 77
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PartyNo'
                Title.Caption = #1055#1072#1088#1090#1080#1103
                Width = 119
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
            Width = 822
            Height = 309
            Align = alClient
            DataSource = dsRashodRetTara
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -14
            TitleFont.Name = 'Microsoft Sans Serif'
            TitleFont.Style = []
            Columns = <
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
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Price'
                Title.Caption = #1062#1077#1085#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NameTipTara'
                Title.Caption = #1058#1080#1087' '#1090#1072#1088#1099
                Visible = True
              end>
          end
        end
      end
    end
    object tsPrintCorr: TTabSheet
      Caption = 'tsPrintCorr'
      ImageIndex = 4
      OnShow = tsPrintCorrShow
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 972
        Height = 468
        Align = alClient
        BorderStyle = bsNone
        TabOrder = 0
      end
    end
    object tsCloseRet: TTabSheet
      Caption = 'tsCloseRet'
      ImageIndex = 3
      OnHide = tsCloseRetHide
      OnShow = tsCloseRetShow
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 60
        Width = 972
        Height = 408
        Align = alClient
        DataSource = dsNaklRWithDolg
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnDragDrop = RxDBGrid2DragDrop
        OnDragOver = RxDBGrid2DragOver
        Columns = <
          item
            Expanded = False
            FieldName = 'NaklNo'
            Title.Caption = #1050#1086#1076
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateNakl'
            Title.Caption = #1044#1072#1090#1072
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nom'
            Title.Caption = #8470
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Summa'
            Title.Caption = #1057#1091#1084#1084#1072
            Width = 76
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaDolg'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Title.Caption = #1044#1086#1083#1075
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Address'
            Title.Caption = #1040#1076#1088#1077#1089
            Width = 287
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SotrudName'
            Title.Caption = #1040#1075#1077#1085#1090
            Visible = True
          end>
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 972
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object Label10: TLabel
          Left = 10
          Top = 0
          Width = 122
          Height = 17
          Caption = #1057#1091#1084#1084#1072' '#1082' '#1079#1072#1082#1088#1099#1090#1080#1102
        end
        object SpeedButton1: TSpeedButton
          Left = 187
          Top = 20
          Width = 28
          Height = 27
          Hint = #1054#1090#1084#1077#1085#1080#1090#1100
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
            8888888888888888888888888888888888888888887777788888888880000007
            888888880F888770788888880F888770788888880F88877077788000F8888777
            00070FF8888887777770800FF8888777700888800FF8887008888888800F8008
            8888888888800888888888888888888888888888888888888888}
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton1Click
        end
        object SpeedButton2: TSpeedButton
          Left = 158
          Top = 20
          Width = 28
          Height = 27
          Hint = #1056#1072#1079#1085#1077#1089#1090#1080' '#1072#1074#1090#1086#1084#1072#1090#1080#1095#1077#1089#1082#1080
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
            8888888888888888888888888880077888888888800F8007788888800FF88870
            0778800FF888877770070FF88888877777708000F8888777000888880F888770
            788888880F888770788888880F88877078888888800000078888888888888888
            8888888888888888888888888888888888888888888888888888}
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton2Click
        end
        object ceSumma: TCurrencyEdit
          Left = 10
          Top = 20
          Width = 149
          Height = 26
          AutoSize = False
          DisplayFormat = '0.00'
          ReadOnly = True
          TabOrder = 0
          OnMouseMove = ceSummaMouseMove
        end
      end
    end
  end
  object quTovarInRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Rashod.TovarNo,Tovar.NameTovar,Company.CompanyName'
      
        'from NaklR,Rashod,Tovar left outer join Company on Company.Compa' +
        'nyNo=Tovar.CompanyNo'
      'where NaklR.PostNo=:PostNo and'
      '      NaklR.Buh=:Buh       and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo'
      'group by Rashod.TovarNo,Tovar.NameTovar,Company.CompanyName'
      'order by Tovar.NameTovar')
    Left = 140
    Top = 160
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quTovarInRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.Rashod.TovarNo'
    end
    object quTovarInRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarInRashodCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
  end
  object dsTovar: TDataSource
    DataSet = mdTovar
    Left = 44
    Top = 216
  end
  object mdTovar: TRxMemoryData
    FieldDefs = <
      item
        Name = 'TovarNo'
        DataType = ftSmallint
      end
      item
        Name = 'NameTovar'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'KolRet'
        DataType = ftCurrency
      end>
    Left = 44
    Top = 160
    object mdTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object mdTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object mdTovarKolRet: TCurrencyField
      FieldName = 'KolRet'
      DisplayFormat = '0.00'
    end
    object mdTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      Size = 50
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 716
    Top = 112
    object acEditTovar: TAction
      Caption = 'acEditTovar'
      OnExecute = acEditTovarExecute
    end
    object acNext: TAction
      Caption = #1044#1072#1083#1077#1077' >'
      OnExecute = acNextExecute
    end
    object acPrev: TAction
      Caption = '< '#1053#1072#1079#1072#1076
      OnExecute = acPrevExecute
    end
    object acOK: TAction
      Caption = #1043#1086#1090#1086#1074#1086
      OnExecute = acOKExecute
    end
    object acChangePostOrTip: TAction
      Caption = 'acChangePostOrTip'
      OnExecute = acChangePostOrTipExecute
    end
    object acPrintRetNakl: TAction
      ImageIndex = 0
      OnExecute = acPrintRetNaklExecute
    end
  end
  object mdRashodRet: TRxMemoryData
    FieldDefs = <
      item
        Name = 'TovarNo'
        DataType = ftSmallint
      end
      item
        Name = 'Kol'
        DataType = ftCurrency
      end
      item
        Name = 'PriceOut'
        DataType = ftCurrency
        Precision = 6
      end
      item
        Name = 'PartyNo'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Rashod_NaklNo'
        DataType = ftInteger
      end
      item
        Name = 'Rashod_RasNo'
        DataType = ftInteger
      end
      item
        Name = 'NameTovar'
        DataType = ftString
        Size = 50
      end>
    Left = 228
    Top = 160
    object mdRashodRetTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object mdRashodRetKol: TCurrencyField
      FieldName = 'Kol'
      DisplayFormat = '0.###'
    end
    object mdRashodRetPriceOut: TCurrencyField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00'
    end
    object mdRashodRetPartyNo: TStringField
      FieldName = 'PartyNo'
    end
    object mdRashodRetRashod_NaklNo: TIntegerField
      FieldName = 'Rashod_NaklNo'
    end
    object mdRashodRetRashod_RasNo: TIntegerField
      FieldName = 'Rashod_RasNo'
    end
    object mdRashodRetNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object mdRashodRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object dsRashodRet: TDataSource
    DataSet = mdRashodRet
    Left = 852
    Top = 304
  end
  object quNaklRRet: TQuery
    CachedUpdates = True
    OnNewRecord = quNaklRRetNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRRet.NaklNo,NaklRRet.Nom,NaklRRet.DateNakl,NaklRRet.P' +
        'ostNo,'
      
        '       NaklRRet.AddressNo,NaklRRet.Buh,NaklRRet.SkladNo,NaklRRet' +
        '.SkladNoTara,'
      '       NaklRRet.UserNo,'
      '       Post.Name'
      'from NaklRRet,Post'
      'where NaklRRet.PostNo=Post.PostNo and'
      '      0=1')
    UpdateObject = UpdateNaklRRet
    Left = 724
    Top = 248
    object quNaklRRetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklRRet.NaklNo'
    end
    object quNaklRRetNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklRRet.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklRRet.DateNakl'
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklRRetPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklRRet.PostNo'
    end
    object quNaklRRetAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.NaklRRet.AddressNo'
    end
    object quNaklRRetBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklRRet.Buh'
    end
    object quNaklRRetSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.NaklRRet.SkladNo'
    end
    object quNaklRRetName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRRetSkladName: TStringField
      FieldKind = fkLookup
      FieldName = 'SkladName'
      LookupDataSet = dmDataModule.quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNo'
      Lookup = True
    end
    object quNaklRRetBuhName: TStringField
      FieldKind = fkLookup
      FieldName = 'BuhName'
      LookupDataSet = dmDataModule.quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 0
      Lookup = True
    end
    object quNaklRRetSkladNoTara: TSmallintField
      FieldName = 'SkladNoTara'
      Origin = 'BASE.NaklRRet.SkladNoTara'
    end
    object quNaklRRetUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.NaklRRet.UserNo'
    end
  end
  object dsNaklRRet: TDataSource
    DataSet = quNaklRRet
    Left = 724
    Top = 304
  end
  object UpdateNaklRRet: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklRRet'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  Buh = :Buh,'
      '  SkladNo = :SkladNo,'
      '  SkladNoTara = :SkladNoTara,'
      '  UserNo = :UserNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklRRet'
      
        '  (NaklNo, Nom, DateNakl, PostNo, AddressNo, Buh, SkladNo, Sklad' +
        'NoTara, '
      '   UserNo)'
      'values'
      
        '  (:NaklNo, :Nom, :DateNakl, :PostNo, :AddressNo, :Buh, :SkladNo' +
        ', :SkladNoTara, '
      '   :UserNo)')
    DeleteSQL.Strings = (
      'delete from NaklRRet'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 724
    Top = 360
  end
  object quRashodRet: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklNo,RasNo,TovarNo,Kol,PriceOut,PartyNo,Rashod_NaklNo,R' +
        'ashod_RasNo,TipNDS '
      'from RashodRet'
      'where 0=1')
    UpdateObject = UpdateRashodRet
    Left = 852
    Top = 248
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
    object quRashodRetRashod_NaklNo: TIntegerField
      FieldName = 'Rashod_NaklNo'
      Origin = 'BASE.RashodRet.Rashod_NaklNo'
    end
    object quRashodRetRashod_RasNo: TSmallintField
      FieldName = 'Rashod_RasNo'
      Origin = 'BASE.RashodRet.Rashod_RasNo'
    end
    object quRashodRetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.RashodRet.PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.RashodRet.TipNDS'
    end
  end
  object UpdateRashodRet: TUpdateSQL
    ModifySQL.Strings = (
      'update RashodRet'
      'set'
      '  NaklNo = :NaklNo,'
      '  RasNo = :RasNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol,'
      '  PriceOut = :PriceOut,'
      '  PartyNo = :PartyNo,'
      '  Rashod_NaklNo = :Rashod_NaklNo,'
      '  Rashod_RasNo = :Rashod_RasNo,'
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
    Left = 852
    Top = 360
  end
  object quNaklRWithDolg: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.DateNakl,NaklR.Nom,NaklR.Summa,NaklR.S' +
        'ummaDolg,AddressPost.Address,'
      '       Sotrud.SotrudName  '
      
        'from NaklR left outer join Sotrud on Sotrud.SotrudNo=NaklR.Sotru' +
        'dNo,AddressPost'
      'where NaklR.PostNo=:PostNo and'
      '      NaklR.SummaDolg>0    and'
      '      NaklR.Buh=:Buh       and'
      '      NaklR.PostNo=AddressPost.PostNo and'
      '      NaklR.AddressNo=AddressPost.AddressNo'
      'order by NaklR.DateNakl'
      '')
    UpdateObject = UpdateSQL1
    Left = 836
    Top = 40
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quNaklRWithDolgNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklRWithDolgDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRWithDolgNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRWithDolgSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRWithDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklR.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRWithDolgAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRWithDolgSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object dsNaklRWithDolg: TDataSource
    DataSet = quNaklRWithDolg
    Left = 836
    Top = 96
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 44
    Top = 320
  end
  object UpdateSQL1: TUpdateSQL
    Left = 836
    Top = 152
  end
  object mdRashodRetTara: TRxMemoryData
    FieldDefs = <
      item
        Name = 'TaraNo'
        DataType = ftSmallint
      end
      item
        Name = 'Kol'
        DataType = ftBCD
        Size = 4
      end
      item
        Name = 'Price'
        DataType = ftBCD
        Size = 4
      end
      item
        Name = 'NameTara'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'TipTara'
        DataType = ftSmallint
      end
      item
        Name = 'RashodTara_NaklNo'
        DataType = ftInteger
      end
      item
        Name = 'RashodTara_RasNo'
        DataType = ftSmallint
      end>
    Left = 232
    Top = 273
    object mdRashodRetTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object mdRashodRetTaraKol: TBCDField
      FieldName = 'Kol'
    end
    object mdRashodRetTaraPrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00'
    end
    object mdRashodRetTaraNameTara: TStringField
      FieldName = 'NameTara'
      Size = 30
    end
    object mdRashodRetTaraTipTara: TSmallintField
      FieldName = 'TipTara'
    end
    object mdRashodRetTaraNameTipTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipTara'
      LookupDataSet = dmDataModule.quTipsTara
      LookupKeyFields = 'TipTara'
      LookupResultField = 'NameTipTara'
      KeyFields = 'TipTara'
      Lookup = True
    end
    object mdRashodRetTaraRashodTara_NaklNo: TIntegerField
      FieldName = 'RashodTara_NaklNo'
    end
    object mdRashodRetTaraRashodTara_RasNo: TSmallintField
      FieldName = 'RashodTara_RasNo'
    end
    object mdRashodRetTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object dsRashodRetTara: TDataSource
    DataSet = mdRashodRetTara
    Left = 232
    Top = 321
  end
  object quRashodTaraRet: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklNo,RasNo,TaraNo,Price,Kol,TipTara,RashodTara_NaklNo,R' +
        'ashodTara_RasNo, TipNDS'
      'from RashodTaraRet'
      'where 0=1 ')
    UpdateObject = UpdateRashodTaraRet
    Left = 464
    Top = 169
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
    object quRashodTaraRetPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTaraRet.Price'
      Precision = 18
      Size = 2
    end
    object quRashodTaraRetTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.RashodTaraRet.TipTara'
    end
    object quRashodTaraRetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTaraRet.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraRetRashodTara_NaklNo: TIntegerField
      FieldName = 'RashodTara_NaklNo'
      Origin = 'BASE.RashodTaraRet.RashodTara_NaklNo'
    end
    object quRashodTaraRetRashodTara_RasNo: TSmallintField
      FieldName = 'RashodTara_RasNo'
      Origin = 'BASE.RashodTaraRet.RashodTara_RasNo'
    end
    object quRashodTaraRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.RashodTaraRet.TipNDS'
    end
  end
  object UpdateRashodTaraRet: TUpdateSQL
    ModifySQL.Strings = (
      'update RashodTaraRet'
      'set'
      '  NaklNo = :NaklNo,'
      '  RasNo = :RasNo,'
      '  TaraNo = :TaraNo,'
      '  Price = :Price,'
      '  Kol = :Kol,'
      '  TipTara = :TipTara,'
      '  RashodTara_NaklNo = :RashodTara_NaklNo,'
      '  RashodTara_RasNo = :RashodTara_RasNo,'
      '  TipNDS = :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    InsertSQL.Strings = (
      'insert into RashodTaraRet'
      
        '  (NaklNo, RasNo, TaraNo, Price, Kol, TipTara, RashodTara_NaklNo' +
        ', RashodTara_RasNo, TipNDS)'
      'values'
      
        '  (:NaklNo, :RasNo, :TaraNo, :Price, :Kol, :TipTara, :RashodTara' +
        '_NaklNo, '
      '   :RashodTara_RasNo, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from RashodTaraRet'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    Left = 472
    Top = 241
  end
  object spGetNomNaklRRet: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetNomNaklRRet'
    Left = 484
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateNakl'
        ParamType = ptInput
      end>
    object spGetNomNaklRRetNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 13
    end
  end
  object quNaklRPrintCorr: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl'
      'from NaklR'
      
        'where NaklNo in (select Rashod_NaklNo from RashodRet where NaklN' +
        'o=:NaklNo group by Rashod_NaklNo)'
      'order by NaklR.DateNakl,NaklR.Nom')
    Left = 212
    Top = 64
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
  object dsNaklRPrintCorr: TDataSource
    DataSet = quNaklRPrintCorr
    Left = 212
    Top = 112
  end
  object quNaklRToNaklRRet: TQuery
    CachedUpdates = True
    OnNewRecord = quNaklRToNaklRRetNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateClose,NaklR_NaklNo,NaklRRet_NaklNo,Summa,UserNo'
      'from NaklRToNaklRRet'
      'where 0=1')
    UpdateObject = UpdateNaklRToNaklRRet
    Left = 484
    Top = 344
    object quNaklRToNaklRRetDateClose: TDateTimeField
      FieldName = 'DateClose'
      Origin = 'BASE.NaklRToNaklRRet.DateClose'
    end
    object quNaklRToNaklRRetNaklR_NaklNo: TIntegerField
      FieldName = 'NaklR_NaklNo'
      Origin = 'BASE.NaklRToNaklRRet.NaklR_NaklNo'
    end
    object quNaklRToNaklRRetNaklRRet_NaklNo: TIntegerField
      FieldName = 'NaklRRet_NaklNo'
      Origin = 'BASE.NaklRToNaklRRet.NaklRRet_NaklNo'
    end
    object quNaklRToNaklRRetSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklRToNaklRRet.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRToNaklRRetUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.NaklRToNaklRRet.UserNo'
    end
  end
  object UpdateNaklRToNaklRRet: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklRToNaklRRet'
      'set'
      '  DateClose = :DateClose,'
      '  NaklR_NaklNo = :NaklR_NaklNo,'
      '  NaklRRet_NaklNo = :NaklRRet_NaklNo,'
      '  Summa = :Summa,'
      '  UserNo = :UserNo'
      'where'
      '  DateClose = :OLD_DateClose and'
      '  NaklR_NaklNo = :OLD_NaklR_NaklNo and'
      '  NaklRRet_NaklNo = :OLD_NaklRRet_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklRToNaklRRet'
      '  (DateClose, NaklR_NaklNo, NaklRRet_NaklNo, Summa, UserNo)'
      'values'
      '  (:DateClose, :NaklR_NaklNo, :NaklRRet_NaklNo, :Summa, :UserNo)')
    DeleteSQL.Strings = (
      'delete from NaklRToNaklRRet'
      'where'
      '  DateClose = :OLD_DateClose and'
      '  NaklR_NaklNo = :OLD_NaklR_NaklNo and'
      '  NaklRRet_NaklNo = :OLD_NaklRRet_NaklNo')
    Left = 484
    Top = 400
  end
end
