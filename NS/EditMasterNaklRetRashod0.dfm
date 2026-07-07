object fmEditMasterNaklRetRashod: TfmEditMasterNaklRetRashod
  Left = 31
  Top = 180
  Width = 772
  Height = 460
  Caption = 'fmEditMasterNaklRetRashod'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 764
    Height = 399
    Align = alClient
    DataSource = dsRashod
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1044#1072#1090#1072' '#1086#1090#1075#1088#1091#1079#1082#1080
        Title.TitleButton = True
        Width = 81
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        ReadOnly = True
        Title.Caption = #8470' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'Kol'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1090#1075#1088#1091#1078#1077#1085#1086'|'#1050#1086#1083'-'#1074#1086
        Width = 96
      end
      item
        EditButtons = <>
        FieldName = 'PriceOut'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1090#1075#1088#1091#1078#1077#1085#1086'|'#1062#1077#1085#1072
        Width = 96
      end
      item
        EditButtons = <>
        FieldName = 'KolToRet'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1052#1086#1078#1085#1086' '#1074#1077#1088#1085#1091#1090#1100
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'KolRet'
        Footers = <>
        Title.Caption = #1042#1086#1079#1074#1088#1072#1090
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'PartyNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1072#1088#1090#1080#1103
        Width = 178
      end
      item
        EditButtons = <>
        FieldName = 'IsOpl'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1072#1082#1083#1072#1076#1085#1072#1103' '#1086#1087#1083#1072#1095#1077#1085#1072
        Width = 83
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 287
      end
      item
        EditButtons = <>
        FieldName = 'InventoryNumber'
        Footers = <>
        Title.Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#8470
        Width = 178
      end
      item
        EditButtons = <>
        FieldName = 'SeriesNumber'
        Footers = <>
        Title.Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#8470
        Width = 177
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 764
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 760
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 747
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acOk
      end
      object ToolButton2: TToolButton
        Left = 23
        Top = 0
        Action = acCancel
      end
    end
  end
  object quRashod: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,'
      '       Rashod.RasNo,'
      '       NaklR.DateNakl,NaklR.Nom,Rashod.Kol,'
      
        '       ISNULL(Kol,0)-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(' +
        'KolAdd,0)-ISNULL(KolRet,0) KolToRet,'
      '       Rashod.PartyNo,'
      '       Rashod.PriceOut,'
      '       convert(decimal(10,3),0) KolRet,'
      '       CASE'
      '        WHEN NaklR.SummaDolg>0 THEN CONVERT(Bit,0)'
      '        ELSE  CONVERT(Bit,1)'
      '       END IsOpl,'
      '       Rashod.TovarNo,'
      '       AddressPost.Address,'
      '       InfoParty.SeriesNumber,'
      '       InfoParty.InventoryNumber,'
      '       Tovar.TipNDS'
      'from NaklR,Rashod,AddressPost,InfoParty, Tovar'
      'where NaklR.PostNo=:PostNo and'
      '      NaklR.Buh=:Buh and'
      '      Rashod.TovarNo=:TovarNo and'
      
        '      (ISNULL(Kol,0)-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(' +
        'KolAdd,0)-ISNULL(KolRet,0))>0 and'
      '      Rashod.NaklNo=NaklR.NaklNo and'
      '      NaklR.PostNo=AddressPost.PostNo and'
      '      NaklR.AddressNo=AddressPost.AddressNo and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      Rashod.TovarNo = Tovar.TovarNo'
      'order by DateNakl desc')
    Macros = <>
    Left = 304
    Top = 112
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
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quRashodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodNom: TIntegerField
      FieldName = 'Nom'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodKolToRet: TBCDField
      FieldName = 'KolToRet'
      Precision = 22
      Size = 3
    end
    object quRashodPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object quRashodKolRet: TBCDField
      FieldName = 'KolRet'
      Precision = 10
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 6
    end
    object quRashodIsOpl: TBooleanField
      FieldName = 'IsOpl'
    end
    object quRashodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quRashodRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quRashodSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
    object quRashodInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
    object quRashodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object dsRashod: TDataSource
    DataSet = mdRashod
    Left = 120
    Top = 200
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 408
    Top = 248
    object acOk: TAction
      ImageIndex = 32
      ShortCut = 16397
      OnExecute = acOkExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      ImageIndex = 33
      ShortCut = 27
      OnExecute = acCancelExecute
    end
    object acShowNaklR: TAction
      Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1088#1072#1089#1093#1086#1076#1085#1091#1102' '#1085#1072#1082#1083#1072#1076#1085#1091#1102
      OnExecute = acShowNaklRExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 336
    Top = 176
    object N1: TMenuItem
      Action = acShowNaklR
    end
  end
  object mdRashod: TRxMemoryData
    FieldDefs = <>
    Left = 120
    Top = 152
    object mdRashodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object mdRashodRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object mdRashodDateNakl: TDateField
      FieldName = 'DateNakl'
    end
    object mdRashodNom: TIntegerField
      FieldName = 'Nom'
    end
    object mdRashodKol: TBCDField
      FieldName = 'Kol'
      Size = 3
    end
    object mdRashodKolToRet: TBCDField
      FieldName = 'KolToRet'
      Size = 3
    end
    object mdRashodPartyNo: TStringField
      FieldName = 'PartyNo'
    end
    object mdRashodKolRet: TBCDField
      FieldName = 'KolRet'
      OnChange = mdRashodKolRetChange
      Size = 3
    end
    object mdRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00##'
      Size = 6
    end
    object mdRashodIsOpl: TBooleanField
      FieldName = 'IsOpl'
    end
    object mdRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object mdRashodAddress: TStringField
      FieldName = 'Address'
      Size = 50
    end
    object mdRashodInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
    end
    object mdRashodSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
    end
    object mdRashodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
end
