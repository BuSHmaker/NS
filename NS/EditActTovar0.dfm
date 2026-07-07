object fmEditActTovar: TfmEditActTovar
  Left = 126
  Top = 241
  Width = 856
  Height = 469
  Caption = #1040#1082#1090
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 848
    Height = 124
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 844
      end
      item
        Control = Panel1
        ImageIndex = -1
        MinHeight = 94
        Width = 844
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 831
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton1: TToolButton
        Left = 23
        Top = 0
        Action = acExit
      end
      object ToolButton2: TToolButton
        Left = 46
        Top = 0
        Action = acExitOK
      end
    end
    object Panel1: TPanel
      Left = 9
      Top = 26
      Width = 831
      Height = 94
      BevelOuter = bvNone
      TabOrder = 1
      OnEnter = Panel1Enter
      object Label1: TLabel
        Left = 108
        Top = 0
        Width = 14
        Height = 17
        Caption = #8470
      end
      object Label2: TLabel
        Left = 197
        Top = 0
        Width = 34
        Height = 17
        Caption = #1044#1072#1090#1072
      end
      object Label3: TLabel
        Left = 10
        Top = 49
        Width = 73
        Height = 17
        Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077
      end
      object Label4: TLabel
        Left = 315
        Top = 0
        Width = 42
        Height = 17
        Caption = #1054#1090#1076#1077#1083
      end
      object Label5: TLabel
        Left = 551
        Top = 0
        Width = 63
        Height = 17
        Caption = #1057#1091#1084#1084#1072' '#1074#1093'.'
      end
      object Label6: TLabel
        Left = 670
        Top = 0
        Width = 82
        Height = 17
        Caption = #1057#1091#1084#1084#1072' '#1087#1088#1086#1076'.'
      end
      object lAuto: TLabel
        Left = 10
        Top = 98
        Width = 3
        Height = 16
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 10
        Top = 0
        Width = 25
        Height = 17
        Caption = #1050#1086#1076
      end
      object deNom: TDBEdit
        Left = 108
        Top = 20
        Width = 80
        Height = 25
        DataField = 'Nom'
        DataSource = fmActTovar.dsActTovarM
        TabOrder = 0
      end
      object deDateAct: TDBEdit
        Left = 197
        Top = 20
        Width = 109
        Height = 25
        AutoSelect = False
        DataField = 'DateAct'
        DataSource = fmActTovar.dsActTovarM
        TabOrder = 1
      end
      object deSpravka: TDBEdit
        Left = 10
        Top = 69
        Width = 552
        Height = 25
        DataField = 'Spravka'
        DataSource = fmActTovar.dsActTovarM
        TabOrder = 5
      end
      object deSummaIn: TDBEdit
        Left = 551
        Top = 20
        Width = 110
        Height = 25
        TabStop = False
        DataField = 'SummaIn'
        DataSource = fmActTovar.dsActTovarM
        ReadOnly = True
        TabOrder = 3
      end
      object deSummaOut: TDBEdit
        Left = 670
        Top = 20
        Width = 109
        Height = 25
        TabStop = False
        DataField = 'SummaOut'
        DataSource = fmActTovar.dsActTovarM
        ReadOnly = True
        TabOrder = 4
      end
      object lcOtdelName: TDBLookupComboBox
        Left = 315
        Top = 20
        Width = 228
        Height = 25
        DataField = 'OtdelNameLC'
        DataSource = fmActTovar.dsActTovarM
        TabOrder = 2
        OnEnter = lcOtdelNameEnter
      end
      object deActNo: TDBEdit
        Left = 10
        Top = 20
        Width = 80
        Height = 25
        TabStop = False
        Color = clInactiveBorder
        DataField = 'ActNo'
        DataSource = fmActTovar.dsActTovarM
        ReadOnly = True
        TabOrder = 6
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 417
    Width = 848
    Height = 19
    Panels = <>
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 124
    Width = 848
    Height = 293
    ActivePage = tsTovar
    Align = alClient
    TabOrder = 2
    TabStop = False
    object tsTovar: TTabSheet
      Caption = #1058#1086#1074#1072#1088
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 840
        Height = 261
        Align = alClient
        DataSource = dsActTovarD
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyUp = RxDBGrid1KeyUp
        TitleButtons = True
        OnTitleBtnClick = RxDBGrid1TitleBtnClick
        Columns = <
          item
            Expanded = False
            FieldName = 'DetailNo'
            ReadOnly = True
            Title.Caption = #1050#1086#1076
            Width = 50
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
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceOut'
            Title.Caption = #1062#1077#1085#1072' '#1087#1088'.'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceIn'
            ReadOnly = True
            Title.Caption = #1062#1077#1085#1072' '#1074#1093'.'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PartyNo'
            Title.Caption = #1055#1072#1088#1090#1080#1103
            Width = 140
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
    object tsTara: TTabSheet
      Caption = #1058#1072#1088#1072
      ImageIndex = 1
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 41
        Width = 840
        Height = 220
        Align = alClient
        DataSource = dsActTovarDTara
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
            FieldName = 'DetailNo'
            Title.Caption = #1050#1086#1076
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTara'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 270
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Kol'
            Title.Caption = #1050#1086#1083'-'#1074#1086
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceIn'
            Title.Caption = #1062#1077#1085#1072' '#1074#1093'.'
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceOut'
            Title.Caption = #1062#1077#1085#1072' '#1087#1088#1086#1076'.'
            Width = 96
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
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 840
        Height = 41
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        OnEnter = Panel2Enter
        OnExit = Panel2Exit
        object Label7: TLabel
          Left = 10
          Top = 12
          Width = 91
          Height = 17
          Caption = #1090#1072#1088#1085#1099#1081' '#1089#1082#1083#1072#1076
        end
        object lcTaraOtdelName: TDBLookupComboBox
          Left = 114
          Top = 7
          Width = 327
          Height = 25
          DataField = 'TaraNameOtdel'
          DataSource = fmActTovar.dsActTovarM
          TabOrder = 0
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 536
    Top = 320
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acExitOK: TAction
      Caption = #1054#1050
      ImageIndex = 15
      OnExecute = acExitOKExecute
    end
    object acAddTovar: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddTovarExecute
    end
    object acDelTovar: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelTovarExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acAddTara: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddTaraExecute
    end
    object acDelTara: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelTaraExecute
    end
  end
  object quActTovarD: TRxQuery
    CachedUpdates = True
    AfterEdit = quActTovarDAfterEdit
    BeforePost = quActTovarDBeforePost
    AfterPost = quActTovarDAfterPost
    BeforeDelete = quActTovarDBeforeDelete
    AfterDelete = quActTovarDAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ActTovarD.ActNo,ActTovarD.DetailNo,ActTovarD.TovarNo,'
      '       ActTovarD.Kol,ActTovarD.PriceIn,ActTovarD.PriceOut,'
      '       ActTovarD.PartyNo,ActTovarD.PriceInWithoutNDS,'
      '       Tovar.NameTovar, ActTovarD.TipNDS'
      'from ActTovarD,Tovar'
      'where ActTovarD.ActNo=:ActNo and'
      '          ActTovarD.TovarNo=Tovar.TovarNo '
      'order by %_order'
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateActTovarD
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'ActTovarD.DetailNo'
      end>
    Left = 64
    Top = 240
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ActNo'
        ParamType = ptInput
      end>
    object quActTovarDActNo: TIntegerField
      FieldName = 'ActNo'
      Origin = 'BASE.ActTovarD.ActNo'
    end
    object quActTovarDDetailNo: TSmallintField
      FieldName = 'DetailNo'
      Origin = 'BASE.ActTovarD.DetailNo'
    end
    object quActTovarDTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.ActTovarD.TovarNo'
    end
    object quActTovarDKol: TBCDField
      CustomConstraint = 'x>=0'
      ConstraintErrorMessage = #1079#1085#1072#1095#1077#1085#1080#1077' '#1073#1086#1083#1100#1096#1077' '#1080#1083#1080' '#1088#1072#1074#1085#1086' '#1085#1091#1083#1102
      FieldName = 'Kol'
      Origin = 'BASE.ActTovarD.Kol'
      DisplayFormat = '0.000'
      EditFormat = '0.000'
      Precision = 18
      Size = 3
    end
    object quActTovarDPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.ActTovarD.PriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quActTovarDPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.ActTovarD.PriceOut'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quActTovarDNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quActTovarDPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.ActTovarD.PartyNo'
      FixedChar = True
    end
    object quActTovarDPriceInWithoutNDS: TFloatField
      FieldName = 'PriceInWithoutNDS'
      DisplayFormat = '0.00####'
    end
    object quActTovarDTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quActTovarDNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
  end
  object dsActTovarD: TDataSource
    DataSet = quActTovarD
    Left = 64
    Top = 288
  end
  object UpdateActTovarD: TUpdateSQL
    ModifySQL.Strings = (
      'update ActTovarD'
      'set'
      '  ActNo = :ActNo,'
      '  DetailNo = :DetailNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol,'
      '  PriceIn = :PriceIn,'
      '  PriceOut = :PriceOut,'
      '  PartyNo = :PartyNo,'
      '  PriceInWithoutNDS = :PriceInWithoutNDS,'
      '  TipNDS = :TipNDS'
      'where'
      '  ActNo = :OLD_ActNo and'
      '  DetailNo = :OLD_DetailNo')
    InsertSQL.Strings = (
      'insert into ActTovarD'
      
        '  (ActNo, DetailNo, TovarNo, Kol, PriceIn, PriceOut, PartyNo, Pr' +
        'iceInWithoutNDS, TipNDS)'
      'values'
      
        '  (:ActNo, :DetailNo, :TovarNo, :Kol, :PriceIn, :PriceOut, :Part' +
        'yNo, :PriceInWithoutNDS, :TipNDS)')
    DeleteSQL.Strings = (
      'delete from ActTovarD'
      'where'
      '  ActNo = :OLD_ActNo and'
      '  DetailNo = :OLD_DetailNo')
    Left = 64
    Top = 336
  end
  object PopupMenu1: TPopupMenu
    Left = 352
    Top = 336
    object N1: TMenuItem
      Action = acAddTovar
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDelTovar
      ShortCut = 46
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 536
    Top = 256
  end
  object quActTovarDTara: TRxQuery
    CachedUpdates = True
    AfterEdit = quActTovarDTaraAfterEdit
    BeforePost = quActTovarDTaraBeforePost
    AfterPost = quActTovarDTaraAfterPost
    BeforeDelete = quActTovarDTaraBeforeDelete
    AfterDelete = quActTovarDTaraAfterPost
    OnNewRecord = quActTovarDTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ActTovarDTara.ActNo,'
      '       ActTovarDTara.DetailNo,'
      '       ActTovarDTara.Kol,'
      '       ActTovarDTara.TaraNo,'
      '       ActTovarDTara.PriceIn,'
      '       ActTovarDTara.PriceOut,'
      '       Tara.NameTara,'
      '      ActTovarDTara.TipNDS'
      'from ActTovarDTara,Tara'
      'where ActTovarDTara.ActNo=:ActNo and'
      '      ActTovarDTara.TaraNo=Tara.TaraNo'
      'order by ActTovarDTara.DetailNo                ')
    UpdateObject = UpdateActTovarDTara
    Macros = <>
    Left = 220
    Top = 244
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ActNo'
        ParamType = ptInput
      end>
    object quActTovarDTaraActNo: TIntegerField
      FieldName = 'ActNo'
      Origin = 'BASE.ActTovarDTara.ActNo'
    end
    object quActTovarDTaraDetailNo: TSmallintField
      FieldName = 'DetailNo'
      Origin = 'BASE.ActTovarDTara.DetailNo'
    end
    object quActTovarDTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.ActTovarDTara.Kol'
      Precision = 18
      Size = 3
    end
    object quActTovarDTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.ActTovarDTara.TaraNo'
    end
    object quActTovarDTaraPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.ActTovarDTara.PriceIn'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quActTovarDTaraPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.ActTovarDTara.PriceOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quActTovarDTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quActTovarDTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.ActTovarDTara.TipNDS'
    end
    object quActTovarDTaraNameTipNDS: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipNDS'
      LookupDataSet = dmDataModule.quTipNDS
      LookupKeyFields = 'TipNDS'
      LookupResultField = 'NameTipNDS'
      KeyFields = 'TipNDS'
      Lookup = True
    end
  end
  object dsActTovarDTara: TDataSource
    DataSet = quActTovarDTara
    Left = 220
    Top = 292
  end
  object UpdateActTovarDTara: TUpdateSQL
    ModifySQL.Strings = (
      'update ActTovarDTara'
      'set'
      '  ActNo = :ActNo,'
      '  DetailNo = :DetailNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  PriceIn = :PriceIn,'
      '  PriceOut = :PriceOut,'
      '  TipNDS = :TipNDS'
      'where'
      '  ActNo = :OLD_ActNo and'
      '  DetailNo = :OLD_DetailNo')
    InsertSQL.Strings = (
      'insert into ActTovarDTara'
      '  (ActNo, DetailNo, TaraNo, Kol, PriceIn, PriceOut, TipNDS)'
      'values'
      
        '  (:ActNo, :DetailNo, :TaraNo, :Kol, :PriceIn, :PriceOut, :TipND' +
        'S)')
    DeleteSQL.Strings = (
      'delete from ActTovarDTara'
      'where'
      '  ActNo = :OLD_ActNo and'
      '  DetailNo = :OLD_DetailNo')
    Left = 220
    Top = 340
  end
  object PopupMenu2: TPopupMenu
    Left = 356
    Top = 284
    object N3: TMenuItem
      Action = acAddTara
      ShortCut = 45
    end
    object N4: TMenuItem
      Action = acDelTara
      ShortCut = 46
    end
  end
end
