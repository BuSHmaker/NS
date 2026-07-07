object fmReturnTaraNam: TfmReturnTaraNam
  Left = 44
  Top = 177
  ActiveControl = cbNamePost
  BorderStyle = bsSingle
  Caption = #1042#1086#1079#1074#1088#1072#1090' '#1090#1072#1088#1099
  ClientHeight = 556
  ClientWidth = 942
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 120
  TextHeight = 17
  object Panel2: TPanel
    Left = 0
    Top = 506
    Width = 942
    Height = 50
    Align = alBottom
    TabOrder = 0
    object bbPrev: TButton
      Left = 113
      Top = 10
      Width = 93
      Height = 31
      Caption = '< '#1053#1072#1079#1072#1076
      TabOrder = 0
      OnClick = bbPrevClick
    end
    object bbNext: TButton
      Left = 207
      Top = 10
      Width = 92
      Height = 31
      Caption = #1044#1072#1083#1077#1077' >'
      TabOrder = 1
      OnClick = bbNextClick
    end
    object bbCancel: TButton
      Left = 354
      Top = 10
      Width = 93
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      ModalResult = 2
      TabOrder = 2
      OnClick = bbCancelClick
    end
    object bbOk: TButton
      Left = 453
      Top = 10
      Width = 92
      Height = 31
      Caption = #1043#1086#1090#1086#1074#1086
      ModalResult = 1
      TabOrder = 3
      OnClick = bbOkClick
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 942
    Height = 506
    ActivePage = tsSelectPost
    Align = alClient
    TabOrder = 1
    object tsSelectPost: TTabSheet
      Caption = 'tsSelectPost'
      ImageIndex = 1
      OnShow = tsSelectPostShow
      object Label4: TLabel
        Left = 30
        Top = 20
        Width = 110
        Height = 17
        Caption = #1042#1099#1073#1086#1088' '#1087#1072#1088#1090#1085#1077#1088#1072
      end
      object Label5: TLabel
        Left = 30
        Top = 118
        Width = 25
        Height = 17
        Caption = #1058#1080#1087
      end
      object Label6: TLabel
        Left = 226
        Top = 118
        Width = 62
        Height = 17
        Caption = #1058#1080#1087' '#1090#1072#1088#1099
      end
      object Label13: TLabel
        Left = 30
        Top = 69
        Width = 132
        Height = 17
        Caption = #1060#1072#1082#1090#1080#1095#1077#1089#1082#1080#1081' '#1072#1076#1088#1077#1089
      end
      object cbNamePost: TComboEdit
        Left = 30
        Top = 39
        Width = 532
        Height = 26
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = cbNamePostButtonClick
        OnEnter = cbNamePostEnter
      end
      object lcBuhName: TDBLookupComboBox
        Left = 30
        Top = 138
        Width = 178
        Height = 25
        DataField = 'BuhName'
        DataSource = dsNaklP
        TabOrder = 2
      end
      object lcTipTara: TRxDBComboBox
        Left = 226
        Top = 138
        Width = 213
        Height = 25
        Style = csDropDownList
        DataField = 'TipTara'
        DataSource = dsNaklP
        EnableValues = True
        ItemHeight = 17
        Items.Strings = (
          #1042#1086#1079#1074#1088#1072#1090#1085#1072#1103
          #1053#1077' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1090#1100
          #1047#1072#1082#1091#1087#1082#1072' '#1090#1072#1088#1099)
        TabOrder = 3
        Values.Strings = (
          '1'
          '2'
          '3')
        OnExit = lcTipTaraExit
      end
      object lcAddress: TDBLookupComboBox
        Left = 30
        Top = 89
        Width = 532
        Height = 25
        DataField = 'Address'
        DataSource = dsNaklP
        TabOrder = 1
      end
    end
    object tsNakl: TTabSheet
      Caption = 'tsNakl'
      OnShow = tsNaklShow
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 119
        Width = 934
        Height = 355
        Align = alClient
        DataSource = dsPrihodTara
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'PrihNo'
            Title.Caption = #1050#1086#1076
            Width = 43
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 267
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
          end>
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 934
        Height = 119
        Align = alTop
        BevelInner = bvLowered
        BorderWidth = 5
        TabOrder = 1
        OnExit = Panel1Exit
        object Label1: TLabel
          Left = 197
          Top = 10
          Width = 57
          Height = 17
          Caption = #1055#1072#1088#1090#1085#1077#1088
        end
        object Label2: TLabel
          Left = 108
          Top = 10
          Width = 34
          Height = 17
          Caption = #1044#1072#1090#1072
        end
        object Label3: TLabel
          Left = 20
          Top = 10
          Width = 14
          Height = 17
          Caption = #8470
        end
        object Label7: TLabel
          Left = 473
          Top = 10
          Width = 25
          Height = 17
          Caption = #1058#1080#1087
        end
        object Label8: TLabel
          Left = 571
          Top = 10
          Width = 25
          Height = 17
          Caption = #1042#1080#1076
        end
        object Label9: TLabel
          Left = 20
          Top = 59
          Width = 40
          Height = 17
          Caption = #1057#1082#1083#1072#1076
        end
        object Label10: TLabel
          Left = 571
          Top = 59
          Width = 42
          Height = 17
          Caption = #1057#1091#1084#1084#1072
        end
        object Label14: TLabel
          Left = 207
          Top = 59
          Width = 40
          Height = 17
          Caption = #1040#1076#1088#1077#1089
        end
        object deName: TDBEdit
          Left = 197
          Top = 30
          Width = 267
          Height = 25
          TabStop = False
          DataField = 'Name'
          DataSource = dsNaklP
          ReadOnly = True
          TabOrder = 2
        end
        object deDate: TDBEdit
          Left = 108
          Top = 30
          Width = 80
          Height = 25
          DataField = 'DateNakl'
          DataSource = dsNaklP
          MaxLength = 10
          TabOrder = 1
        end
        object lcBuh: TDBLookupComboBox
          Left = 473
          Top = 30
          Width = 89
          Height = 25
          DataField = 'BuhName'
          DataSource = dsNaklP
          TabOrder = 3
        end
        object deNom: TDBEdit
          Left = 20
          Top = 30
          Width = 80
          Height = 25
          DataField = 'Nom'
          DataSource = dsNaklP
          TabOrder = 0
        end
        object lcVidNaklName: TDBLookupComboBox
          Left = 571
          Top = 30
          Width = 139
          Height = 25
          DataField = 'VidNaklName'
          DataSource = dsNaklP
          TabOrder = 4
        end
        object lcNameSkladTara: TDBLookupComboBox
          Left = 20
          Top = 79
          Width = 178
          Height = 25
          DataField = 'NameSkladTara'
          DataSource = dsNaklP
          TabOrder = 5
        end
        object deSummaAll: TDBEdit
          Left = 571
          Top = 79
          Width = 139
          Height = 25
          DataField = 'SummaAll'
          DataSource = dsNaklP
          TabOrder = 7
        end
        object deAddress: TDBEdit
          Left = 207
          Top = 79
          Width = 355
          Height = 25
          DataField = 'Address'
          DataSource = dsNaklP
          ReadOnly = True
          TabOrder = 6
        end
      end
    end
    object tsNaklPToNaklR: TTabSheet
      Caption = 'tsNaklPToNaklR'
      ImageIndex = 2
      OnShow = tsNaklPToNaklRShow
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 70
        Width = 934
        Height = 404
        Align = alClient
        DataSource = dsNaklR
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
            Width = 41
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nom'
            Title.Caption = #8470
            Width = 48
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateNakl'
            Title.Caption = #1044#1072#1090#1072
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Address'
            Title.Caption = #1040#1076#1088#1077#1089
            Width = 182
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameBuh'
            Title.Caption = #1058#1080#1087
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaDolg'
            Title.Caption = #1044#1086#1083#1075
            Width = 66
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaClose'
            Title.Caption = #1057#1091#1084#1084#1072' '#1079#1072#1082#1088'.'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Summa'
            Title.Caption = #1057#1091#1084#1084#1072
            Width = 66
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
        Width = 934
        Height = 70
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object Label11: TLabel
          Left = 0
          Top = 49
          Width = 235
          Height = 17
          Caption = #1053#1077#1079#1072#1082#1088#1099#1090#1099#1077' '#1088#1072#1089#1093#1086#1076#1085#1099#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
        end
        object Label12: TLabel
          Left = 10
          Top = 0
          Width = 122
          Height = 17
          Caption = #1057#1091#1084#1084#1072' '#1082' '#1079#1072#1082#1088#1099#1090#1080#1102
        end
        object SpeedButton1: TSpeedButton
          Left = 167
          Top = 20
          Width = 29
          Height = 27
          Hint = #1047#1072#1082#1088#1099#1090#1100' '#1072#1074#1090#1086#1084#1072#1090#1080#1095#1077#1089#1082#1080
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFF0000FFFFFFFFFFF00FF00F
            FFFFFFFF00F00F00FFFFFFF00F0000F00FFFFF00F00FF00F00FFFF0F00FFFF00
            F0FFFFF00FFFFFF00FFFFF00FFFFFFFF00FFFF0FFFFFFFFFF0FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton1Click
        end
        object SpeedButton2: TSpeedButton
          Left = 207
          Top = 20
          Width = 28
          Height = 27
          Hint = #1054#1090#1084#1077#1085#1080#1090#1100' '#1079#1072#1082#1088#1099#1090#1080#1077
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0FFFFFFFFF
            F0FFFF00FFFFFFFF00FFFFF00FFFFFF00FFFFF0F00FFFF00F0FFFF00F00FF00F
            00FFFFF00F0000F00FFFFFFF00F00F00FFFFFFFFF00FF00FFFFFFFFFFF0000FF
            FFFFFFFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton2Click
        end
        object deSummaDolg: TDBEdit
          Left = 10
          Top = 20
          Width = 149
          Height = 25
          Hint = #1055#1086#1090#1103#1085#1080#1090#1077' '#1084#1099#1096#1082#1086#1081' '#1089#1091#1084#1084#1091' '#1085#1072#13#10#1085#1072#1082#1083#1072#1076#1085#1091#1102' '#1082#1086#1090#1086#1088#1091#1102' '#1042#1099' '#1093#1086#1090#1080#1090#1077' '#1079#1072#1082#1088#1099#1090#1100
          DataField = 'SummaDolg'
          DataSource = dsNaklP
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnMouseMove = deSummaDolgMouseMove
        end
      end
    end
  end
  object quNaklP: TQuery
    CachedUpdates = True
    BeforePost = quNaklPBeforePost
    BeforeDelete = quNaklPBeforeDelete
    OnCalcFields = quNaklPCalcFields
    OnNewRecord = quNaklPNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP.NaklNo,NaklP.Nom,NaklP.DateNakl,NaklP.Buh,'
      '       NaklP.VidNaklNo,NaklP.PostNo,NaklP.Summa,NaklP.SummaTara,'
      
        '       NaklP.SummaDolg,NaklP.ServiceNo,NaklP.TipTara,NaklP.Summa' +
        'DolgTara,'
      '       NaklP.UserNo,Post.Name,NaklP.OtdelNoTara,NaklP.AddressNo'
      'from NaklP left outer join Post on (Post.PostNo=NaklP.PostNo)'
      'where NaklNo=-1'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateNaklP
    Left = 288
    Top = 262
    object quNaklPNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklP.NaklNo'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklPBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklP.Buh'
    end
    object quNaklPVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.NaklP.VidNaklNo'
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklP.SummaTara'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklP.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklPVidNaklName: TStringField
      FieldKind = fkLookup
      FieldName = 'VidNaklName'
      LookupDataSet = dmDataModule.quVidNaklP
      LookupKeyFields = 'VidNaklNo'
      LookupResultField = 'VidNaklName'
      KeyFields = 'VidNaklNo'
      Lookup = True
    end
    object quNaklPBuhName: TStringField
      FieldKind = fkLookup
      FieldName = 'BuhName'
      LookupDataSet = dmDataModule.quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 6
      Lookup = True
    end
    object quNaklPSummaAll: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaAll'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quNaklPServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.NaklP.ServiceNo'
    end
    object quNaklPPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklP.PostNo'
    end
    object quNaklPTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.NaklP.TipTara'
    end
    object quNaklPSummaDolgTara: TBCDField
      FieldName = 'SummaDolgTara'
      Origin = 'BASE.NaklP.SummaDolgTara'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.NaklP.UserNo'
    end
    object quNaklPOtdelNoTara: TSmallintField
      FieldName = 'OtdelNoTara'
      Origin = 'BASE.NaklP.OtdelNoTara'
    end
    object quNaklPNameSkladTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameSkladTara'
      LookupDataSet = dmDataModule.quSkladsTara
      LookupKeyFields = 'OtdelNo'
      LookupResultField = 'NameOtdel'
      KeyFields = 'OtdelNoTara'
      Size = 30
      Lookup = True
    end
    object quNaklPAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.NaklP.AddressNo'
    end
    object quNaklPAddress: TStringField
      FieldKind = fkLookup
      FieldName = 'Address'
      LookupDataSet = quAddressPost
      LookupKeyFields = 'AddressNo'
      LookupResultField = 'Address'
      KeyFields = 'AddressNo'
      Size = 50
      Lookup = True
    end
  end
  object dsNaklP: TDataSource
    DataSet = quNaklP
    Left = 288
    Top = 312
  end
  object UpdateNaklP: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklP'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  Buh = :Buh,'
      '  VidNaklNo = :VidNaklNo,'
      '  PostNo = :PostNo,'
      '  Summa = :Summa,'
      '  SummaTara = :SummaTara,'
      '  SummaDolg = :SummaDolg,'
      '  ServiceNo = :ServiceNo,'
      '  TipTara = :TipTara,'
      '  SummaDolgTara = :SummaDolgTara,'
      '  UserNo = :UserNo,'
      '  OtdelNoTara = :OtdelNoTara,'
      '  AddressNo = :AddressNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklP'
      
        '  (NaklNo, Nom, DateNakl, Buh, VidNaklNo, PostNo, Summa, SummaTa' +
        'ra, SummaDolg, '
      
        '   ServiceNo, TipTara, SummaDolgTara, UserNo, OtdelNoTara, Addre' +
        'ssNo)'
      'values'
      
        '  (:NaklNo, :Nom, :DateNakl, :Buh, :VidNaklNo, :PostNo, :Summa, ' +
        ':SummaTara, '
      
        '   :SummaDolg, :ServiceNo, :TipTara, :SummaDolgTara, :UserNo, :O' +
        'tdelNoTara, '
      '   :AddressNo)')
    DeleteSQL.Strings = (
      'delete from NaklP'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 292
    Top = 369
  end
  object quPrihodTara: TQuery
    CachedUpdates = True
    BeforePost = quPrihodTaraBeforePost
    AfterPost = quPrihodTaraAfterPost
    BeforeDelete = quPrihodTaraBeforeDelete
    AfterDelete = quPrihodTaraAfterPost
    OnNewRecord = quPrihodTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PrihodTara.NaklNo,PrihodTara.PrihNo,PrihodTara.TaraNo,'
      '       PrihodTara.Kol,PrihodTara.Price,'
      '       Tara.NameTara, PrihodTara.TipNDS'
      'from PrihodTara join Tara on (Tara.TaraNo=PrihodTara.TaraNo)'
      'where (NaklNo=:NaklNo)'
      ' ')
    UpdateObject = UpdatePrihodTara
    Left = 412
    Top = 265
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihodTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.PrihodTara.NaklNo'
    end
    object quPrihodTaraPrihNo: TSmallintField
      FieldName = 'PrihNo'
      Origin = 'BASE.PrihodTara.PrihNo'
    end
    object quPrihodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.PrihodTara.TaraNo'
    end
    object quPrihodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.PrihodTara.Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.PrihodTara.Price'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 6
    end
    object quPrihodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.PrihodTara.TipNDS'
    end
  end
  object dsPrihodTara: TDataSource
    DataSet = quPrihodTara
    Left = 412
    Top = 313
  end
  object UpdatePrihodTara: TUpdateSQL
    ModifySQL.Strings = (
      'update PrihodTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  Price = :Price,'
      '  TipNDS = :TipNDS'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into PrihodTara'
      '  (NaklNo, PrihNo, TaraNo, Kol, Price, TipNDS)'
      'values'
      '  (:NaklNo, :PrihNo, :TaraNo, :Kol, :Price, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from PrihodTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 412
    Top = 369
  end
  object ActionList1: TActionList
    Left = 684
    Top = 240
    object acAddTara: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddTaraExecute
    end
    object acDelTara: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelTaraExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 796
    Top = 248
    object N1: TMenuItem
      Action = acAddTara
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDelTara
      ShortCut = 46
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' ')
    Left = 548
    Top = 320
  end
  object quNaklR: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,TipNakl.TipName Nam' +
        'eBuh,'
      
        '       NaklR.Summa,NaklR.SummaDolg,Sotrud.SotrudName,AddressPost' +
        '.Address,'
      '       NaklR.Buh,'
      '       CONVERT(Decimal(10,2),0) SummaClose '
      
        'from AddressPost,NaklR left outer join Sotrud on NaklR.SotrudNo=' +
        'Sotrud.SotrudNo,'
      '     TipNakl'
      'where NaklR.PostNo=:PostNo and'
      '      NaklR.SummaDolg>0    and'
      '      NaklR.PostNo=AddressPost.PostNo and'
      '      NaklR.AddressNo=AddressPost.AddressNo and'
      '      NaklR.Buh=TipNakl.TipNo and'
      '      NaklR.Buh=:Buh and'
      '      NaklR.NaklNo not in (select NaklNo from Rashod)'
      'order by NaklR.DateNakl,NaklR.Nom      '
      ''
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Left = 140
    Top = 264
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'Buh'
        ParamType = ptUnknown
      end>
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRNameBuh: TStringField
      FieldName = 'NameBuh'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklR.SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklR.Buh'
    end
    object quNaklRSummaClose: TBCDField
      FieldName = 'SummaClose'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 140
    Top = 320
  end
  object UpdateSQL1: TUpdateSQL
    Left = 132
    Top = 376
  end
  object quNaklPToNaklR: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP_NaklNo,NaklR_NaklNo,DateClose,Summa,UserNo'
      'from NaklPToNaklR'
      'where 0=1')
    UpdateObject = UpdateNaklPToNaklR
    Left = 504
    Top = 32
    object quNaklPToNaklRNaklP_NaklNo: TIntegerField
      FieldName = 'NaklP_NaklNo'
      Origin = 'NaklPToNaklR.NaklP_NaklNo'
    end
    object quNaklPToNaklRNaklR_NaklNo: TIntegerField
      FieldName = 'NaklR_NaklNo'
      Origin = 'NaklPToNaklR.NaklR_NaklNo'
    end
    object quNaklPToNaklRDateClose: TDateTimeField
      FieldName = 'DateClose'
      Origin = 'NaklPToNaklR.DateClose'
    end
    object quNaklPToNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'NaklPToNaklR.Summa'
      Size = 2
    end
    object quNaklPToNaklRUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.NaklPToNaklR.UserNo'
    end
  end
  object UpdateNaklPToNaklR: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklPToNaklR'
      'set'
      '  NaklP_NaklNo = :NaklP_NaklNo,'
      '  NaklR_NaklNo = :NaklR_NaklNo,'
      '  DateClose = :DateClose,'
      '  Summa = :Summa,'
      '  UserNo = :UserNo'
      'where'
      '  NaklP_NaklNo = :OLD_NaklP_NaklNo and'
      '  NaklR_NaklNo = :OLD_NaklR_NaklNo and'
      '  DateClose = :OLD_DateClose')
    InsertSQL.Strings = (
      'insert into NaklPToNaklR'
      '  (NaklP_NaklNo, NaklR_NaklNo, DateClose, Summa, UserNo)'
      'values'
      '  (:NaklP_NaklNo, :NaklR_NaklNo, :DateClose, :Summa, :UserNo)')
    DeleteSQL.Strings = (
      'delete from NaklPToNaklR'
      'where'
      '  NaklP_NaklNo = :OLD_NaklP_NaklNo and'
      '  NaklR_NaklNo = :OLD_NaklR_NaklNo and'
      '  DateClose = :OLD_DateClose')
    Left = 504
    Top = 88
  end
  object quAddressPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select AddressNo,Address'
      'from AddressPost'
      'where PostNo=:PostNo'
      'order by AddressNo')
    Left = 548
    Top = 257
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object quAddressPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object quDeleteDocToDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'DELETE FROM DocToDoc '
      'WHERE DocDNo = :NaklNo and'
      '            TipDocMNo = 8 and'
      '            TipDocDNo = 1')
    Left = 712
    Top = 360
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
  object quInsertDocToDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'INSERT INTO DocToDoc(DocMNo, TipDocMNo, DocDNo, TipDocDNo)'
      'VALUES(:HodkaNo, 8, :NaklNo ,1)')
    Left = 712
    Top = 408
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
end
