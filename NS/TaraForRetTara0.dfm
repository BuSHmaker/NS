object fmTaraForRetTara: TfmTaraForRetTara
  Left = 166
  Top = 165
  Width = 493
  Height = 460
  Caption = #1058#1072#1088#1072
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 73
    Width = 485
    Height = 335
    Align = alClient
    DataSource = dsTara
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'TaraNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 218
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
        Width = 70
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 485
    Height = 73
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 481
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 42
        Width = 481
      end>
    Images = dmDataModule.ImageList1
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 468
      Height = 25
      ButtonHeight = 25
      Caption = 'ToolBar1'
      TabOrder = 0
      object cbNaklS: TComboBox
        Left = 0
        Top = 2
        Width = 281
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 0
        OnChange = cbNaklSChange
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 27
      Width = 468
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 63
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 1
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acOK
      end
      object ToolButton2: TToolButton
        Left = 63
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 408
    Width = 485
    Height = 19
    Panels = <>
  end
  object quTara: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tara.TaraNo,Tara.NameTara,convert(Decimal(18,3),0) Kol,Ta' +
        'ra.Price, Tara.TipNDS'
      'from Tara'
      'where :NaklNo =-1'
      '  and %_where'
      'union'
      
        'select Tara.TaraNo,Tara.NameTara,convert(Decimal(18,3),RashodTar' +
        'a.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)) Kol,' +
        'RashodTara.Price, RashodTara.TipNDS'
      'from Tara,RashodTara'
      'where Tara.TaraNo=RashodTara.TaraNo and'
      '      RashodTara.NaklNo=:NaklNo'
      'order by Tara.NameTara'
      ''
      ''
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 120
    Top = 136
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quTaraPrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object dsTara: TDataSource
    DataSet = quTara
    Left = 120
    Top = 200
  end
  object quListNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklNo,Nom,DateNakl,TipNakl.TipName NameBuh'
      'from NaklR,TipNakl'
      'where NaklR.PostNo=:PostNo and'
      '      NaklR.Buh=:Buh and '
      '      NaklR.Buh=TipNakl.TipNo and'
      
        '      exists(select * from RashodTara where NaklR.NaklNo=RashodT' +
        'ara.NaklNo) '
      'order by DateNakl desc'
      ' '
      ' '
      ' '
      ' ')
    Left = 232
    Top = 152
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
    object quListNaklRNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quListNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quListNaklRNameBuh: TStringField
      FieldName = 'NameBuh'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quListNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 232
    Top = 224
    object acOK: TAction
      Caption = #1055#1088#1080#1085#1103#1090#1100
      ImageIndex = 15
      OnExecute = acOKExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acOnly: TAction
      Caption = 'acOnly'
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 120
    Top = 264
  end
end
