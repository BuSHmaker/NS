object fmActSverki0: TfmActSverki0
  Left = 82
  Top = 11
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
  ClientHeight = 558
  ClientWidth = 780
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 454
    Height = 507
    Align = alLeft
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 10
      Width = 60
      Height = 16
      Caption = #1055#1072#1088#1090#1085#1077#1088':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 69
      Width = 63
      Height = 16
      Caption = #1060#1080#1083#1080#1072#1083#1099':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object PointsCheck: TCheckListBox
      Left = 10
      Top = 89
      Width = 434
      Height = 414
      OnClickCheck = PointsCheckClickCheck
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 16
      ParentFont = False
      TabOrder = 0
      OnKeyDown = PointsCheckKeyDown
    end
    object CEdit1: TComboEdit
      Left = 10
      Top = 30
      Width = 434
      Height = 25
      DirectInput = False
      GlyphKind = gkEllipsis
      ButtonWidth = 26
      NumGlyphs = 1
      TabOrder = 1
      OnButtonClick = CEdit1ButtonClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 507
    Width = 780
    Height = 51
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 679
      Top = 14
      Width = 93
      Height = 30
      Caption = #1054#1090#1084#1077#1085#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 571
      Top = 14
      Width = 92
      Height = 30
      Caption = 'OK'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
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
  end
  object GroupBox3: TGroupBox
    Left = 460
    Top = 0
    Width = 320
    Height = 507
    Align = alRight
    TabOrder = 2
    object RadioGroup1: TRadioGroup
      Left = 10
      Top = 394
      Width = 296
      Height = 100
      Caption = #1042#1080#1076' '#1086#1090#1095#1077#1090#1072':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object RadioButton1: TRadioButton
      Left = 20
      Top = 423
      Width = 139
      Height = 21
      Caption = #1054#1076#1080#1085#1072#1088#1085#1099#1081
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = True
    end
    object RadioButton2: TRadioButton
      Left = 20
      Top = 453
      Width = 139
      Height = 21
      Caption = #1044#1074#1086#1081#1085#1086#1081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object GroupBox4: TGroupBox
      Left = 10
      Top = 138
      Width = 298
      Height = 100
      Caption = #1058#1080#1087' '#1086#1090#1095#1077#1090#1072':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object RadioButton3: TRadioButton
        Left = 10
        Top = 30
        Width = 139
        Height = 20
        Caption = #1041#1091#1093#1075#1072#1083#1090#1077#1088#1089#1082#1080#1081
        Checked = True
        TabOrder = 0
        TabStop = True
      end
      object RadioButton4: TRadioButton
        Left = 11
        Top = 59
        Width = 139
        Height = 21
        Caption = #1057#1082#1083#1072#1076#1089#1082#1086#1081
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox5: TGroupBox
      Left = 10
      Top = 10
      Width = 300
      Height = 100
      Caption = #1055#1077#1088#1080#1086#1076':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      object Label3: TLabel
        Left = 10
        Top = 30
        Width = 112
        Height = 16
        Caption = #1053#1072#1095#1072#1083#1086' '#1087#1077#1088#1080#1086#1076#1072':'
      end
      object Label4: TLabel
        Left = 11
        Top = 69
        Width = 135
        Height = 16
        Caption = #1054#1082#1086#1085#1095#1072#1085#1080#1077' '#1087#1077#1088#1080#1086#1076#1072':'
      end
      object DateTimePicker2: TDateTimePicker
        Left = 171
        Top = 65
        Width = 119
        Height = 24
        Date = 39098.756010196760000000
        Time = 39098.756010196760000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker1: TDateTimePicker
        Left = 171
        Top = 22
        Width = 119
        Height = 24
        Date = 39098.755564594910000000
        Time = 39098.755564594910000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox6: TGroupBox
      Left = 10
      Top = 256
      Width = 296
      Height = 110
      Caption = #1059#1095#1077#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      object RadioButton5: TRadioButton
        Left = 10
        Top = 30
        Width = 257
        Height = 20
        Caption = #1041#1077#1079' '#1091#1095#1077#1090#1072' '#1087#1088#1086#1095#1080#1093' '#1087#1083#1072#1090#1077#1078#1077#1081
        Checked = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TabStop = True
      end
      object RadioButton6: TRadioButton
        Left = 10
        Top = 59
        Width = 267
        Height = 21
        Caption = #1057' '#1091#1095#1077#1090#1086#1084' '#1087#1088#1086#1095#1080#1093' '#1087#1083#1072#1090#1077#1078#1077#1081
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object QPoints: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Points'
      'order by PointNo')
    Left = 104
    Top = 200
    object QPointsPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Points.PointNo'
    end
    object QPointsPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object QPointsDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
    object QPointsKASSADataBaseName: TStringField
      FieldName = 'KASSADataBaseName'
      Origin = 'BASE.Points.KASSADataBaseName'
      FixedChar = True
      Size = 50
    end
    object QPointsServerName: TStringField
      FieldName = 'ServerName'
      Origin = 'BASE.Points.ServerName'
      FixedChar = True
      Size = 50
    end
    object QPointsEMail: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.Points.EMail'
      FixedChar = True
      Size = 250
    end
    object QPointsAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Points.Address'
      FixedChar = True
      Size = 150
    end
    object QPointsForDemand: TBooleanField
      FieldName = 'ForDemand'
      Origin = 'BASE.Points.ForDemand'
    end
    object QPointsOrganizationNo: TSmallintField
      FieldName = 'OrganizationNo'
      Origin = 'BASE.Points.OrganizationNo'
    end
    object QPointsPlaceNo: TSmallintField
      FieldName = 'PlaceNo'
      Origin = 'BASE.Points.PlaceNo'
    end
  end
end
