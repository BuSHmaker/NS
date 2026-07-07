object fmCorrParty: TfmCorrParty
  Left = 53
  Top = 200
  Width = 990
  Height = 462
  Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1072' '#1087#1072#1088#1090#1080#1081
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 121
    Width = 982
    Height = 308
    Align = alClient
    DataSource = dsCorrParty
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    SumList.Active = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'DateCorr'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080
        Width = 140
      end
      item
        EditButtons = <>
        FieldName = 'TovarNo'
        Footers = <>
        Title.Caption = #1050#1086#1076' '#1090#1086#1074#1072#1088#1072
        Width = 85
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
        Width = 500
      end
      item
        EditButtons = <>
        FieldName = 'PartyNo'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1080#1103
        Width = 175
      end
      item
        EditButtons = <>
        FieldName = 'PartyAdd'
        Footer.DisplayFormat = '0.00'
        Footer.FieldName = 'PartyAdd'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1044#1086#1073#1072#1074#1083#1077#1085#1086
      end
      item
        EditButtons = <>
        FieldName = 'PartyDel'
        Footer.DisplayFormat = '0.00'
        Footer.FieldName = 'PartyDel'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1059#1076#1072#1083#1077#1085#1086
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 982
    Height = 121
    Bands = <
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 84
        Width = 246
      end
      item
        Break = False
        Control = GroupBox1
        HorizontalOnly = True
        ImageIndex = -1
        MinHeight = 97
        Width = 730
      end>
    object ToolBar2: TToolBar
      Left = 9
      Top = 6
      Width = 233
      Height = 84
      Align = alBottom
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 115
      Caption = 'ToolBar2'
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 2
        Action = acRefresh
      end
      object ToolButton1: TToolButton
        Left = 115
        Top = 2
        Action = acPrint
        Wrap = True
      end
      object ToolButton4: TToolButton
        Left = 0
        Top = 42
        Action = acCorr
      end
      object ToolButton2: TToolButton
        Left = 115
        Top = 42
        Action = acExit
      end
    end
    object GroupBox1: TGroupBox
      Left = 257
      Top = 0
      Width = 717
      Height = 97
      Align = alRight
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080' '#1092#1080#1083#1100#1090#1088#1072
      TabOrder = 1
      object Label1: TLabel
        Left = 8
        Top = 28
        Width = 61
        Height = 17
        Caption = #1055#1077#1088#1080#1086#1076' '#1089
      end
      object Label2: TLabel
        Left = 192
        Top = 28
        Width = 16
        Height = 17
        Caption = #1087#1086
      end
      object Label3: TLabel
        Left = 392
        Top = 28
        Width = 116
        Height = 17
        Caption = #1055#1072#1088#1090#1080#1103' '#1089#1086#1076#1077#1088#1078#1080#1090
      end
      object Label4: TLabel
        Left = 8
        Top = 60
        Width = 40
        Height = 17
        Caption = #1058#1086#1074#1072#1088
      end
      object DateTimePicker1: TDateTimePicker
        Left = 80
        Top = 24
        Width = 100
        Height = 25
        Date = 43097.000000000000000000
        Time = 43097.000000000000000000
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 216
        Top = 24
        Width = 100
        Height = 25
        Date = 43097.465989224540000000
        Time = 43097.465989224540000000
        TabOrder = 1
      end
      object CEdit: TComboEdit
        Left = 64
        Top = 56
        Width = 601
        Height = 22
        GlyphKind = gkEllipsis
        NumGlyphs = 1
        TabOrder = 2
        OnButtonClick = CEditButtonClick
      end
      object Edit1: TEdit
        Left = 512
        Top = 24
        Width = 153
        Height = 25
        TabOrder = 3
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 296
    Top = 160
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 22
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 37
      OnExecute = acRefreshExecute
    end
    object acCorr: TAction
      Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 1
      OnExecute = acCorrExecute
    end
  end
  object quCorrParty: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CP.DateCorr,CP.TovarNo,Cp.PartyNo, T.NameTovar,'
      '       CASE WHEN CP.Kol > 0 THEN  CP.Kol ELSE 0 END PartyAdd,'
      '       CASE WHEN CP.Kol < 0 THEN -CP.Kol ELSE 0 END PartyDel'
      ''
      'from CorrParty CP join Tovar T on CP.TovarNo=T.TovarNo'
      'where CP.DateCorr between :DateBegin and :DateEnd'
      '      and  %_where'
      'order by CP.DateCorr desc, T.NameTovar, CP.PartyNo')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 408
    Top = 168
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quCorrPartyDateCorr: TDateTimeField
      FieldName = 'DateCorr'
    end
    object quCorrPartyTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quCorrPartyPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object quCorrPartyNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quCorrPartyPartyAdd: TBCDField
      FieldName = 'PartyAdd'
      Precision = 18
      Size = 3
    end
    object quCorrPartyPartyDel: TBCDField
      FieldName = 'PartyDel'
      Precision = 18
      Size = 3
    end
  end
  object dsCorrParty: TDataSource
    DataSet = quCorrParty
    Left = 408
    Top = 224
  end
  object spCorrParty: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CorrPartyExec'
    Left = 552
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@Date'
        ParamType = ptInput
      end>
  end
end
