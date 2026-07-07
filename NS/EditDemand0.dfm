object fmEditDemand: TfmEditDemand
  Left = 86
  Top = 151
  Width = 1109
  Height = 559
  Caption = #1047#1072#1082#1091#1087#1082#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 1101
    Height = 158
    AutoSize = True
    Bands = <
      item
        Control = Panel1
        ImageIndex = -1
        MinHeight = 154
        Width = 1097
      end>
    FixedOrder = True
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 655
      Height = 154
      AutoSize = True
      BevelOuter = bvNone
      TabOrder = 0
      TabStop = True
      OnExit = Panel1Exit
      object Label11: TLabel
        Left = 0
        Top = 39
        Width = 44
        Height = 13
        Caption = #1044#1086#1075#1086#1074#1086#1088
      end
      object Label1: TLabel
        Left = 54
        Top = 0
        Width = 58
        Height = 13
        Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      end
      object Label2: TLabel
        Left = 0
        Top = 0
        Width = 34
        Height = 13
        Caption = #1053#1086#1084#1077#1088
      end
      object Label10: TLabel
        Left = 277
        Top = 0
        Width = 31
        Height = 13
        Caption = #1057#1082#1083#1072#1076
      end
      object dePostName: TDBEdit
        Left = 53
        Top = 15
        Width = 209
        Height = 21
        DataField = 'Name'
        DataSource = fmDemand.dsDenandM
        TabOrder = 0
        OnDblClick = dePostNameDblClick
        OnEnter = dePostNameEnter
        OnKeyDown = dePostNameKeyDown
      end
      object cbContract: TRxDBComboBox
        Left = 0
        Top = 54
        Width = 204
        Height = 21
        Style = csDropDownList
        DataField = 'ContractNo'
        DataSource = fmDemand.dsDenandM
        EnableValues = True
        ItemHeight = 13
        TabOrder = 2
      end
      object deNom: TDBEdit
        Left = 0
        Top = 15
        Width = 46
        Height = 21
        TabStop = False
        DataField = 'Nom'
        DataSource = fmDemand.dsDenandM
        TabOrder = 5
      end
      object lcSkladName: TDBLookupComboBox
        Left = 277
        Top = 15
        Width = 150
        Height = 21
        DataField = 'SkladNameLC'
        DataSource = fmDemand.dsDenandM
        TabOrder = 1
      end
      object GroupBox1: TGroupBox
        Left = 0
        Top = 77
        Width = 265
        Height = 77
        Caption = #1055#1083#1072#1085#1080#1088#1091#1077#1084#1072#1103' '#1076#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1076#1086#1089#1090#1072#1074#1082#1080
        TabOrder = 3
        object Label5: TLabel
          Left = 11
          Top = 21
          Width = 37
          Height = 13
          Caption = #1053#1072#1095#1072#1083#1086
        end
        object Label6: TLabel
          Left = 11
          Top = 49
          Width = 55
          Height = 13
          Caption = #1054#1082#1086#1085#1095#1072#1085#1080#1077
        end
        object dbDateBegin: TDBDateTimeEditEh
          Left = 73
          Top = 17
          Width = 78
          Height = 21
          DataField = 'DateTimeBegin'
          DataSource = fmDemand.dsDenandM
          EditButtons = <>
          Kind = dtkDateEh
          TabOrder = 0
          Visible = True
          OnDblClick = dbDateBeginDblClick
          OnExit = dbDateBeginExit
        end
        object dbTimeBegin: TDBDateTimeEditEh
          Left = 171
          Top = 17
          Width = 78
          Height = 21
          DataField = 'DateTimeBegin'
          DataSource = fmDemand.dsDenandM
          EditButton.Visible = False
          EditButtons = <>
          Kind = dtkTimeEh
          TabOrder = 1
          Visible = True
        end
        object dbDateEnd: TDBDateTimeEditEh
          Left = 73
          Top = 45
          Width = 78
          Height = 21
          DataField = 'DateTimeEnd'
          DataSource = fmDemand.dsDenandM
          EditButtons = <>
          Kind = dtkDateEh
          TabOrder = 2
          Visible = True
        end
        object dbTimeEnd: TDBDateTimeEditEh
          Left = 171
          Top = 45
          Width = 78
          Height = 21
          DataField = 'DateTimeEnd'
          DataSource = fmDemand.dsDenandM
          EditButton.Visible = False
          EditButtons = <>
          Kind = dtkTimeEh
          TabOrder = 3
          Visible = True
        end
      end
      object gbDateTimeFact: TGroupBox
        Left = 443
        Top = 2
        Width = 212
        Height = 69
        Caption = #1060#1072#1082#1090#1080#1095#1077#1089#1082#1072#1103' '#1076#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1076#1086#1089#1090#1072#1074#1082#1080
        TabOrder = 4
        object DBDateTimeEditEh1: TDBDateTimeEditEh
          Left = 75
          Top = 17
          Width = 107
          Height = 21
          DataField = 'DateTimeFact'
          DataSource = fmDemand.dsDenandM
          EditButtons = <>
          Kind = dtkDateEh
          TabOrder = 0
          Visible = True
          OnChange = DBDateTimeEditEh1Change
        end
        object DBDateTimeEditEh2: TDBDateTimeEditEh
          Left = 74
          Top = 40
          Width = 108
          Height = 21
          DataField = 'DateTimeFact'
          DataSource = fmDemand.dsDenandM
          EditButton.Visible = False
          EditButtons = <>
          Kind = dtkTimeEh
          TabOrder = 1
          Visible = True
        end
        object Button1: TButton
          Left = 8
          Top = 15
          Width = 59
          Height = 23
          Caption = #1058#1077#1082#1091#1097#1072#1103
          TabOrder = 2
          OnClick = Button1Click
        end
      end
      object cbLocked: TDBCheckBox
        Left = 213
        Top = 51
        Width = 44
        Height = 24
        Caption = #1041#1083#1086#1082
        DataField = 'Locked'
        DataSource = fmDemand.dsDenandM
        TabOrder = 6
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object GroupBox2: TGroupBox
        Left = 277
        Top = 40
        Width = 151
        Height = 63
        Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103
        TabOrder = 7
        object Label3: TLabel
          Left = 5
          Top = 16
          Width = 11
          Height = 13
          Caption = #8470
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DBText5: TDBText
          Left = 20
          Top = 15
          Width = 46
          Height = 16
          DataField = 'NaklPNom'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 66
          Top = 16
          Width = 11
          Height = 13
          Caption = #1086#1090
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DBText6: TDBText
          Left = 80
          Top = 14
          Width = 64
          Height = 16
          DataField = 'NaklPDateNakl'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DBText7: TDBText
          Left = 8
          Top = 32
          Width = 106
          Height = 14
          DataField = 'NaklPUserName'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DBText8: TDBText
          Left = 8
          Top = 45
          Width = 106
          Height = 16
          DataField = 'NaklPDateInsert'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
      end
      object GroupBox3: TGroupBox
        Left = 277
        Top = 108
        Width = 151
        Height = 46
        Caption = #1053#1072#1073#1088#1072#1085#1086
        TabOrder = 8
        object DBText1: TDBText
          Left = 8
          Top = 12
          Width = 136
          Height = 16
          DataField = 'UserName'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DBText2: TDBText
          Left = 8
          Top = 26
          Width = 139
          Height = 16
          DataField = 'DateInsert'
          DataSource = fmDemand.dsDenandM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 490
    Width = 1101
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1101
      41)
    object BitBtn1: TBitBtn
      Left = 651
      Top = 11
      Width = 70
      Height = 23
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 879
      Top = 11
      Width = 71
      Height = 23
      Anchors = [akRight, akBottom]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbToNaklP: TBitBtn
      Left = 8
      Top = 11
      Width = 107
      Height = 23
      Action = acToNaklP
      Caption = #1042' '#1085#1072#1082#1083#1072#1076#1085#1091#1102
      TabOrder = 2
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF000000FF000000FF0000000000FF00FF00FF00FF00FF00FF00000000000000
        0000000000000000000000000000000000000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF0000000000FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00000000000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF0000000000FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00000000000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000000000000000FFFF
        FF000000000000000000FFFFFF00000000000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF0000000000FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00000000000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF0000000000FF00FF00FF00FF0000000000FFFF
        FF000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
        00000000FF000000FF0000000000FF00FF00FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
        00000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF000000000000000000FFFFFF00000000000000000000000000000000000000
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF0000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF0000000000BDBDBD00FFFFFF0000000000FFFFFF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000
        000000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object BitBtn3: TBitBtn
      Left = 525
      Top = 11
      Width = 111
      Height = 23
      Caption = #1055#1077#1095#1072#1090#1100' '#1079#1072#1082#1091#1087#1082#1080
      TabOrder = 3
      OnClick = acPrintExecute
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF0000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000000000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD000000000000000000BDBD
        BD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBD
        BD00FFFFFF00BDBDBD00FFFFFF000000FF00FFFFFF000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000000000000000000000000000FFFF
        FF0000000000FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF000000000000000000FFFFFF00000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFF
        FF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000BDBDBD00FFFFFF0000000000FFFF
        FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00000000000000000000000000000000000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object BitBtn4: TBitBtn
      Left = 408
      Top = 11
      Width = 97
      Height = 23
      Action = acToExcel
      Caption = #1057#1073#1088#1086#1089' '#1074' Excel'
      TabOrder = 4
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF0000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000000000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD000000000000000000BDBD
        BD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBD
        BD00FFFFFF00BDBDBD00FFFFFF000000FF00FFFFFF000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000000000000000000000000000FFFF
        FF0000000000FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF000000000000000000FFFFFF00000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFF
        FF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000BDBDBD00FFFFFF0000000000FFFF
        FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00000000000000000000000000000000000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object BitBtn5: TBitBtn
      Left = 135
      Top = 11
      Width = 109
      Height = 23
      Action = acFillFact
      Caption = #1047#1072#1087#1086#1083#1085#1080#1090#1100' '#1092#1072#1082#1090
      TabOrder = 5
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF000000000000FFFF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0000000000FFFFFF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF000000000000FFFF000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0000000000FFFFFF0000000000FFFFFF000000
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF000000000000FFFF000000000000FFFF000000
        000000FFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF000000000000000000FFFFFF0000000000FFFFFF000000
        0000FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000FFFF000000000000FFFF00FFFFFF0000FFFF00FFFF
        FF0000FFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000FFFFFF0000FFFF00FFFFFF0000FF
        FF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFF
        FF0000FFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF000000000000FFFF00FFFFFF0000FFFF00FFFFFF0000FF
        FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000000000000000000000000000000000000000
        00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
        0000FFFF000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000000000000000000000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000000000000000000000000000000000000000
        00000000000000FFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000000000000000000000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00}
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 158
    Width = 1101
    Height = 332
    Align = alClient
    TabOrder = 2
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 1099
      Height = 330
      Align = alClient
      AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
      ColumnDefValues.DropDownSizing = True
      DataSource = dsDemandD
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      FooterRowCount = 1
      OptionsEh = [dghFixed3D, dghFrozen3D, dghFooter3D, dghData3D, dghHighlightFocus, dghClearSelection]
      PopupMenu = PopupMenu1
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = DBGridEh1DblClick
      Columns = <
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'PrihNo'
          Footers = <>
          ReadOnly = True
          Width = 35
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'NameTovar'
          Footer.Value = #1048#1090#1086#1075#1086':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Width = 376
        end
        item
          EditButtons = <>
          FieldName = 'BarCode'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
          Width = 100
        end
        item
          EditButtons = <>
          FieldName = 'Article'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1040#1088#1090#1080#1082#1091#1083' '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1072
          Width = 120
        end
        item
          EditButtons = <>
          FieldName = 'KolIn'
          Footers = <>
          Width = 62
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'SummaIn'
          Footer.FieldName = 'SummaIn'
          Footer.ValueType = fvtSum
          Footers = <>
          Width = 67
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'Price'
          Footers = <>
          Width = 61
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'Kol'
          Footers = <>
          Width = 61
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'Summa'
          Footer.FieldName = 'Summa'
          Footer.ValueType = fvtSum
          Footers = <>
          Width = 68
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'KolBreak'
          Footers = <>
          Visible = False
          Width = 52
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'SummaBreak'
          Footer.FieldName = 'SummaBreak'
          Footer.ValueType = fvtSum
          Footers = <>
          Visible = False
          Width = 68
        end
        item
          AutoFitColWidth = False
          EditButtons = <>
          FieldName = 'NomNakl'
          Footers = <>
          Width = 29
        end
        item
          EditButtons = <>
          EditMask = '!99/99/0000'
          FieldName = 'ExpireDate'
          Footers = <>
          Title.Caption = #1043#1086#1076#1077#1085' '#1076#1086
          Width = 65
        end>
    end
  end
  object quDemandD: TRxQuery
    CachedUpdates = True
    BeforePost = quDemandDBeforePost
    AfterPost = quDemandDAfterPost
    BeforeDelete = quDemandDBeforeDelete
    AfterDelete = quDemandDAfterPost
    OnNewRecord = quDemandDNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DemandD.NaklNo, DemandD.PrihNo, DemandD.TovarNo,'
      '       DemandD.Kol, DemandD.KolBreak, DemandD.Price,'
      
        '       DemandD.KolIn, Tovar.NameTovar,  (DemandD.Price*DemandD.K' +
        'olIn) SummaIn, '
      
        '        DemandD.NomNakl, (DemandD.KolIn/Tovar.KolPerPak) KolInPa' +
        'k,'
      '       (DemandD.KolIn*Tovar.Weight) KolWeight,'
      
        '       (DemandD.Price*DemandD.Kol) Summa, (DemandD.Price*DemandD' +
        '.KolBreak) SummaBreak, '
      '       dbo.GetAllBarCode(DemandD.TovarNo) BarCode, '
      '       dbo.GetPlaceDisl(DemandD.TovarNo) PlaceDisl,'
      '       DemandD.ExpireDate,'
      '       ta.Article'
      'FROM DemandD join Tovar on  DemandD.TovarNo = Tovar.TovarNo'
      
        '                            join DemandM on DemandD.NaklNo = Dem' +
        'andM.NaklNo'
      
        '                            left join TovarArticle ta on DemandD' +
        '.TovarNo = ta.TovarNo and DemandM.PostNo = ta.PostNo '
      'WHERE DemandD.NaklNo = :NaklNo '
      '      '
      'ORDER BY DemandD.PrihNo'
      '')
    UpdateObject = UpdateDemandD
    Macros = <>
    Left = 147
    Top = 205
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quDemandDNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.DemandD.NaklNo'
    end
    object quDemandDPrihNo: TSmallintField
      DisplayLabel = #8470
      FieldName = 'PrihNo'
      Origin = 'BASE.DemandD.PrihNo'
    end
    object quDemandDTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.DemandD.TovarNo'
    end
    object quDemandDKol: TBCDField
      DisplayLabel = #1055#1088#1080#1093#1086#1076'|'#1050#1086#1083'-'#1074#1086
      FieldName = 'Kol'
      Origin = 'BASE.DemandD.Kol'
      DisplayFormat = '0.000'
      Precision = 18
      Size = 3
    end
    object quDemandDKolBreak: TBCDField
      DisplayLabel = #1041#1086#1081'|'#1050#1086#1083'-'#1074#1086
      FieldName = 'KolBreak'
      Origin = 'BASE.DemandD.KolBreak'
      DisplayFormat = '0.000'
      Precision = 18
      Size = 3
    end
    object quDemandDPrice: TBCDField
      DisplayLabel = #1062#1077#1085#1072
      FieldName = 'Price'
      Origin = 'BASE.DemandD.Price'
      DisplayFormat = '0.0000'
      Precision = 18
      Size = 6
    end
    object quDemandDKolIn: TBCDField
      DisplayLabel = #1047#1072#1082#1072#1079'|'#1050#1086#1083'-'#1074#1086
      FieldName = 'KolIn'
      Origin = 'BASE.DemandD.KolIn'
      DisplayFormat = '0.000'
      Precision = 18
      Size = 3
    end
    object quDemandDNameTovar: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quDemandDSummaIn: TBCDField
      DisplayLabel = #1047#1072#1082#1072#1079'|'#1057#1091#1084#1084#1072
      FieldName = 'SummaIn'
      Origin = 'BASE.DemandD.Price'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quDemandDSumma: TBCDField
      DisplayLabel = #1055#1088#1080#1093#1086#1076'|'#1057#1091#1084#1084#1072
      FieldName = 'Summa'
      Origin = 'BASE.DemandD.Price'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quDemandDSummaBreak: TBCDField
      DisplayLabel = #1041#1086#1081'|'#1057#1091#1084#1084#1072
      FieldName = 'SummaBreak'
      Origin = 'BASE.DemandD.Price'
      Precision = 32
      Size = 9
    end
    object quDemandDNomNakl: TSmallintField
      DisplayLabel = #8470' '#1087'/'#1087' '#1085#1072#1082#1083'.'
      FieldName = 'NomNakl'
      Origin = 'BASE.DemandD.NomNakl'
    end
    object quDemandDKolInPak: TBCDField
      FieldName = 'KolInPak'
      Origin = 'BASE.DemandD.KolIn'
      Precision = 32
      Size = 14
    end
    object quDemandDKolWeight: TBCDField
      FieldName = 'KolWeight'
      Origin = 'BASE.DemandD.KolIn'
      Precision = 29
      Size = 6
    end
    object quDemandDPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
    object quDemandDBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 255
    end
    object quDemandDExpireDate: TDateTimeField
      FieldName = 'ExpireDate'
    end
    object quDemandDArticle: TStringField
      FieldName = 'Article'
      FixedChar = True
      Size = 30
    end
  end
  object UpdateDemandD: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandD'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol,'
      '  KolBreak = :KolBreak,'
      '  Price = :Price,'
      '  KolIn = :KolIn,'
      '  NomNakl = :NomNakl,'
      '  ExpireDate= :ExpireDate'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into DemandD'
      
        '  (NaklNo, PrihNo, TovarNo, Kol, KolBreak, Price, KolIn, NomNakl' +
        ',ExpireDate)'
      'values'
      
        '  (:NaklNo, :PrihNo, :TovarNo, :Kol, :KolBreak, :Price, :KolIn, ' +
        ':NomNakl, :ExpireDate)')
    DeleteSQL.Strings = (
      'delete from DemandD'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 395
    Top = 317
  end
  object quContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo,NomContract,NameContract,'
      
        '       CONVERT(VarChar(50),NameContract+'#39' '#8470#39'+NomContract+'#39' '#1086#1090'  '#39 +
        '+CONVERT(VarChar(10),DateContract,104)) FullNameContract'
      'from Contracts'
      'where TipContract=1 and  PostNo=:PostNo '
      'order by DateContract DESC'
      ' '
      ' '
      ' '
      ' ')
    Left = 320
    Top = 209
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quContractsContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.Contracts.ContractNo'
    end
    object quContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quContractsFullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 50
    end
  end
  object dsDemandD: TDataSource
    DataSet = quDemandD
    Left = 144
    Top = 260
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 632
    Top = 357
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1077#1085#1080#1077
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
    object acInsertEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1077#1085#1080#1077
      ShortCut = 45
      OnExecute = acInsertEditExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1079#1072#1082#1091#1087#1082#1080
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acPrintActBreak: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1072#1082#1090#1072' '#1073#1086#1103
      ShortCut = 16449
      OnExecute = acPrintActBreakExecute
    end
    object acToNaklP: TAction
      Caption = #1042' '#1085#1072#1082#1083#1072#1076#1085#1091#1102
      ImageIndex = 8
      ShortCut = 16462
      OnExecute = acToNaklPExecute
    end
    object acToExcel: TAction
      Caption = #1057#1073#1088#1086#1089' '#1074' Excel'
      ShortCut = 16453
      OnExecute = acToExcelExecute
    end
    object acFromXML: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100' '#1080#1079' XML'
      ShortCut = 16472
      OnExecute = acFromXMLExecute
    end
    object acFillFact: TAction
      Caption = #1047#1072#1087#1086#1083#1085#1080#1090#1100' '#1092#1072#1082#1090
      ImageIndex = 7
      OnExecute = acFillFactExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 328
    Top = 445
    object N2: TMenuItem
      Action = acInsertEdit
    end
    object N1: TMenuItem
      Action = acDelete
    end
    object N3: TMenuItem
      Action = acPrint
    end
    object Excel1: TMenuItem
      Action = acToExcel
    end
    object acToNaklP1: TMenuItem
      Action = acToNaklP
    end
    object XML1: TMenuItem
      Action = acFromXML
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521628055500000000
    ReportOptions.LastChange = 42101.469084050930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 96
    Top = 430
    Datasets = <
      item
        DataSet = frxDBDemandD
        DataSetName = 'frxDBDemandD'
      end
      item
        DataSet = frxDBDemandM
        DataSetName = 'frxDBDemandM'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '26,45671')
      object ReportTitle1: TfrxReportTitle
        Height = 151.181200000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Left = 480.000310000000000000
          Top = 3.779530000000001000
          Width = 226.771800000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[NameOurFirm]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
          Top = 56.692950000000000000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1057#1107#1056#1111#1056#1108#1056#176' '#1074#8222#8211' [frxDBDemandM."Nom"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 79.370130000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#183#1056#176#1056#1030#1056#1109#1056#183#1056#176)
        end
        object Memo4: TfrxMemoView
          Left = 94.488250000000000000
          Top = 79.370130000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandM."DateTimeBegin"]')
        end
        object Memo5: TfrxMemoView
          Left = 230.551330000000000000
          Top = 79.370130000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1056#183#1056#176#1056#1030#1056#1109#1056#183#1056#176' '#1057#1027)
        end
        object Memo6: TfrxMemoView
          Left = 340.157700000000000000
          Top = 79.370130000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'hh:mm'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandM."DateTimeBegin"]')
        end
        object Memo7: TfrxMemoView
          Left = 498.897960000000000000
          Top = 79.370130000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'hh:mm'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandM."DateTimeEnd"]')
        end
        object Memo8: TfrxMemoView
          Left = 472.441250000000000000
          Top = 79.370130000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1111#1056#1109)
        end
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Top = 102.047310000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218' '#1056#1108#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 3.779530000000000000
          Top = 124.724490000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#1108#1056#187#1056#176#1056#1169)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 75.590600000000000000
          Top = 102.047310000000000000
          Width = 570.709030000000000000
          Height = 20.615618180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDemandM."Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 75.590600000000000000
          Top = 126.786051820000000000
          Width = 570.709030000000000000
          Height = 20.615618180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDemandM."SkladName"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 41.574830000000000000
        Top = 192.756030000000000000
        Width = 755.905999999999900000
        object Memo13: TfrxMemoView
          Top = 3.779529999999994000
          Width = 26.456710000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 26.456710000000000000
          Top = 3.779529999999994000
          Width = 185.196970000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 211.653680000000000000
          Top = 3.779529999999994000
          Width = 94.488249999999990000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 306.141930000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 366.614410000000000000
          Top = 3.779529999999994000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1030' '#1056#183#1056#176#1056#1108#1056#176#1056#183#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 366.614410000000000000
          Top = 22.677179999999990000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#8364#1057#8218'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 427.086890000000000000
          Top = 22.677179999999990000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 480.000310000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1030' '#1056#183#1056#176#1056#1030#1056#1109#1056#183#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 619.842920000000000000
          Top = 3.779529999999994000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#1109#1056#1108
            #1056#1110#1056#1109#1056#1169#1056#1029#1056#1109#1057#1027#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 540.472790000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176#1056#1108#1056#176#1056#183#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 691.653990000000000000
          Top = 3.779529999999994000
          Width = 64.252010000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#8218#1056#1109' '#1057#8230#1057#1026#1056#176#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 294.803340000000000000
        Width = 755.905999999999900000
        DataSet = frxDBDemandD
        DataSetName = 'frxDBDemandD'
        RowCount = 0
        Stretched = True
        object Memo23: TfrxMemoView
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDemandD."PrihNo"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 26.456710000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandD."NameTovar"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 211.653680000000000000
          Width = 94.488249999999990000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandD."BarCode"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 306.141930000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandD."Price"] ')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 366.614410000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandD."KolIn"] ')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 427.086890000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandD."KolInPak"] ')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 480.000310000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 619.842920000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 540.472790000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandD."SummaIn"] ')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 691.653990000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PlaceDisl'
          DataSet = frxDBDemandD
          DataSetName = 'frxDBDemandD'
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandD."PlaceDisl"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 113.385900000000000000
        Top = 374.173470000000000000
        Width = 755.905999999999900000
        object Memo32: TfrxMemoView
          Left = 343.937230000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176#1056#1108#1056#176#1056#183#1056#176':')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 325.039580000000000000
          Top = 22.677180000000020000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1057#1039#1057#8240#1056#1105#1056#1108#1056#1109#1056#1030':')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 374.173470000000000000
          Top = 45.354359999999990000
          Width = 94.488249999999990000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 491.338900000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandD."SummaIn">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 491.338900000000000000
          Top = 22.677180000000020000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandD."KolInPak">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 491.338900000000000000
          Top = 45.354359999999990000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandD."KolWeight">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 120.944960000000000000
          Top = 75.590599999999990000
          Width = 427.086890000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1118#1056#1109#1056#1030#1056#176#1057#1026', '#1056#1108#1056#1109#1057#8218#1056#1109#1057#1026#1057#8249#1056#8470' '#1056#1029#1056#181' '#1057#1107#1056#1108#1056#176#1056#183#1056#176#1056#1029' '#1056#1030' '#1056#183#1056#176#1056#1108#1056#176#1056#183#1056#181', '#1056#1111 +
              #1057#1026#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1029#1056#181' '#1056#177#1057#1107#1056#1169#1056#181#1057#8218'.'
            
              #1056#1119#1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#1109#1057#1026#1056#1110#1056#176#1056#1029#1056#1105#1056#183#1056#1109#1056#1030#1056#176#1057#8218#1057#1034' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1057#1107' '#1057#8218#1056#1109#1056#1030#1056#176#1057 +
              #1026#1056#176' '#1056#1029#1056#176' '#1056#1111#1056#1109#1056#1169#1056#1169#1056#1109#1056#1029#1056#176#1057#8230'.')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDemandD: TfrxDBDataset
    UserName = 'frxDBDemandD'
    CloseDataSource = False
    DataSet = quDemandD
    Left = 144
    Top = 302
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438487129600000000
    ReportOptions.LastChange = 38735.629197256950000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 168
    Top = 430
    Datasets = <
      item
        DataSet = frxDBDemandBreak
        DataSetName = 'frxDBDemandBreak'
      end
      item
        DataSet = frxDBDemandM
        DataSetName = 'frxDBDemandM'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 181.417440000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 11.338590000000000000
          Width = 684.094930000000000000
          Height = 23.622062500000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108': [frxDBDemandM."Name"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 710.551640000000000000
          Top = 11.338590000000000000
          Width = 120.944960000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1032#1057#8218#1056#1030#1056#181#1057#1026#1056#182#1056#1169#1056#176#1057#1035)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 710.551640000000000000
          Top = 37.795300000000000000
          Width = 317.480520000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026#1057#1107' '#1056#1115#1056#1115#1056#1115' "'#1056#1113#1056#1109#1056#1112#1056#1111#1056#176#1056#1029#1056#1105#1057#1039' '#1056#1116#1056#1038'"')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 710.551640000000000000
          Top = 64.252010000000000000
          Width = 317.480520000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8 = (
            '________________ /'#1056#1113#1056#1109#1056#187#1056#1112#1057#8249#1056#1108#1056#1109#1056#1030' '#1056#1115'.'#1056#1116'./')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 245.669450000000000000
          Top = 98.267780000000000000
          Width = 725.669760000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1106#1056#1113#1056#1118' '#1056#1115#1056#8216#1056#1116#1056#1106#1056#160#1056#1032#1056#8211#1056#8226#1056#1116#1056#152#1056#1031' '#1056#1038#1056#1113#1056#160#1056#171#1056#1118#1056#171#1056#1168' '#1056#8221#1056#8226#1056#164#1056#8226#1056#1113#1056#1118#1056#1115#1056#8217' '#1056#152 +
              ' '#1056#1119#1056#1115#1056#1118#1056#8226#1056#160#1056#172' '#1056#1118#1056#1115#1056#8217#1056#1106#1056#160#1056#1106' '#1056#1119#1056#160#1056#152' '#1056#1118#1056#160#1056#1106#1056#1116#1056#1038#1056#1119#1056#1115#1056#160#1056#1118#1056#152#1056#160#1056#1115#1056#8217#1056#1113#1056#8226 +
              ' '#1074#8222#8211'_____                '#1056#1115#1056#1118'  ____________________________ ')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Left = 11.338590000000000000
          Top = 79.370130000000000000
          Width = 188.976500000000000000
          Height = 98.267780000000000000
          Picture.Data = {
            07544269746D617056FD0000424D56FD0000000000003600000028000000C800
            00006C000000010018000000000020FD0000C40E0000C40E0000000000000000
            0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBF7FFF7F7FFF7F7FFFBFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFF7F7F7F7EBEFEFDFDEDECFC6D6C3BDD6B6ADCEA69CBD9A8CB58A7BB58273AD
            756BA56D5AA569529C61529C614A9C5D4A9C5D4A9C5D4A9C594A9C594A9C594A
            9C5D4A9C5D4A9C5D4A9C6152A56552A5695AA57163AD7D73B58A7BBD968CC6A2
            9CCEB2ADD6BEB5DECBC6E7DBD6F7E7E7F7F3F7FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFF7F7
            FFF7F7FFFBF7FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFF7F3EFEFE3E7E7D7
            D6DEC7BDD6B6ADC6A69CBD968CB58A7BAD7D6BA57163A569529C61529C594A94
            5542945139944D39944D398C49318C49318C49318C49318C49318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C49318C49318C49318C49318C49318C4939944D3994
            51399451429C59429C5D4AA56552A56D5AAD796BB5867BBD9284C6A294CEB2AD
            DEC3BDE7D3CEEFDFDEF7EFEFFFFBF7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFF7EFEFE7DBD6DEC7
            BDCEAEA5C69A8CB5867BA571639C61529455428C49318C41298C3C2984382184
            3821843821843821843C298C3C298C41298C41298C41298C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4129
            8C41298C41298C3C29843C29843821843821843821843821843C298C41298C49
            319451399C5D4AA56D5AB58273BD968CCEAAA5D6C3BDE7D7D6F7EBE7FFF7F7FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3F7EFDF
            DEDEC7BDCEAAA5BD8E84AD75639C61529451398C4531843C2984382184382184
            3C218C3C298C41298C45318C45318C49318C49318C49318C49318C49318C4931
            8C49318C49318C49318C49318C49318C49318C49318C49318C49318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C49318C49318C49318C49318C49318C49318C49
            318C49318C49318C49318C49318C49318C49318C49318C45318C45318C41298C
            3C29843C21843821843821843C298C4129944D399C5D4AA57163B58A7BC6A29C
            D6BEB5E7DBD6F7EFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFB
            FFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFEFE7E7DECBC6CEAAA5B58A7BA56D5A9455428C4531843C2984382184
            3821843C298C41298C45318C49318C49318C49318C49318C49318C49318C4931
            8C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C49318C49318C49318C49318C49318C4931
            8C49318C49318C49318C45318C41298C3C29843821843821843C298C45319451
            42A56552B58273C6A29CDEC3BDEFDFDEFFF7F7FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFEFE7E7DEC7BDC6A29CAD7D739C614A8C49318C
            3C298438218438218C3C298C45298C45318C49318C49318C49318C49318C4931
            8C49318C49318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49
            318C49318C49318C49318C49318C49318C49318C49318C45318C4129843C2184
            3821843C298C45319C594AAD756BBD9A8CD6BEBDEFE3DEFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7E7DBD6CEB2ADB5
            8A7BA56552944D398C3C29843821843C298C41298C45318C49318C49318C4931
            8C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C49318C49318C49318C49318C49318C4531
            8C4129843C29843821843C298C49319C5D4AB58273CEAAA5E7D3CEF7F3F7FFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFBFFEFDBD6CEAEA5B582739C5D4A8C4531843821843C218C41298C4531
            8C49318C49318C49318C49318C49318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C
            49318C49318C49318C49318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C49318C49318C49318C49
            318C49318C45318C4129843C218438218C4129945542AD796BC6A69CE7D3CEFF
            F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFF7EBE7D6BEB5BD8E849C61528C4531
            843821843C218C41298C49318C49318C49318C49318C49318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C49318C49318C49318C49318C49318C49318C49318C49318C49318C49318C
            49318C49318C49318C49318C49318C49318C49318C49318C49318C49318C4931
            8C49318C49318C49318C49318C49318C49318C49318C49318C49318C49318C49
            318C49318C49318C49318C49318C49318C49318C49318C45318C45318C49318C
            49318C49318C49318C49318C4129843C298438218C41299C594AB58273D6B6AD
            EFE3DEFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            EFDFDECEAAA5AD756B944D39843C298438218C41298C45318C49318C49318C49
            318C49318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C49318C49318C49318C49318C49318C49318C49318C49318C45318C
            45318C41298C4129843C29843C21843821843821843821843821843C21843C29
            843C298C3C298C41298C41298C41298C45298C45318C45318C45298C41298C41
            298C41298C3C29843C29843C21843C21843821843821843821843821843C2184
            3C298C41298C41298C45318C45318C49318C49318C49318C49318C49318C4931
            8C49318C49318C49318C49318C49318C4129843C21843C218C4931A56D5AC69E
            94E7D7D6FFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFEFDBD6C6A29CA56D5A8C4531843821843C
            298C45318C49318C49318C49318C49318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C49318C49318C49318C49318C49318C49318C45318C
            41298C3C29843C21843821843821843C298C41298C49319455429C5D4AA5695A
            AD756BB58673BD9284C69E94C6A69CCEB2A5D6BAB5D6C3BDDEC7C6DECBC6E7D3
            CEE7D3CEE7D7D6E7D7D6E7DBD6E7DBD6E7D7D6E7D7CEE7D3CEE7D3CEDECBC6DE
            C7BDD6BEB5D6BAB5CEB2ADC6A69CC69A8CBD8E84B58273AD756BA5695A9C5D4A
            9451428C49318C4129843C29843821843821843C218C41298C41298C45318C49
            318C49318C49318C49318C49318C49318C45318C41298438218C41299C6152BD
            968CE7D3CEFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFEFE7
            E7CEAAA5A56D5A8C45318438218C41298C45318C49318C49318C49318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C49318C49318C49318C49318C
            49318C45318C4129843C298438218438218C41298C49319C594AA56D5AB58273
            BD9A8CCEAEA5DEC7BDE7D7D6EFE7E7F7F3EFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7F7EFEFEFE3E7E7D3
            CED6C3BDCEAEA5BD9A8CB58273A5695A9459428C49318C412984382184382184
            3C298C41298C45318C4931944D39944D398C49318C41298438218C41299C6152
            C69E94E7DBD6FFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFBFFFFFFFFFFFFFFFFF7F7D6C3BDAD796B8C4D398438218C41298C
            45318C49318C49318C49318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            49318C49318C49318C49318C45318C4129843C298438218C3C298C49319C5D4A
            AD756BBD968CD6B6ADE7CFCEEFE7E7FFF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFF
            FBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFF
            FFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFB
            FFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFF7F3F7EFE3E7DECFCECEB2ADBD9284AD75639C5D4A8C4931
            843C29843821843C298C41298C4931944D398C49398C41298438218C4531A571
            63CEB2ADF7EFEFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFEF
            E3DEC69E949C5D4A843C29843C298C45318C49318C49318C49318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C49318C49318C49318C45318C4129843821
            843C218C49319C5D4AAD7D73C6A29CDEC7BDEFE3E7FFF7F7FFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7EFE3DEDEC3BDC69E94AD7D
            6B9C5D4A8C4531843C218438218C41298C49318C49318C4129843C29945142BD
            9284E7D7D6FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFE7D3CEB5867B8C49398438218C4129
            8C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C4931
            8C49318C49318C4129843821843C298C4939A5695ABD9284D6BAB5EFDFDEFFFB
            F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFB
            FFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7EFDBDED6
            B6B5BD8E849C65528C4931843C21843C298C45318C4531843C298C4531AD796B
            DEC7BDFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFF
            FFFFFFDECBC6AD796B8C4129843C218C45318C49318C49318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C49318C49318C49318C45318C3C298438218C45319C61
            52BD8E84D6BEB5EFE7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFF
            FBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            EFE3DED6BAB5B58A7B9C5D4A8C4529843C298C4129843C298C4129A5695AD6BA
            B5FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFDECFC6AD75638C4129843C
            298C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C49318C49318C49
            318C4531843C29843C21944D39AD7163CEAA9CE7DBD6FFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFF7F7E7D3CEC6A29CA56D5A8C4939843C29843421843C21A5695AD6BEB5FF
            FFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFFFFFFFE7DBD6AD7D738C4129843C298C49318C49318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C49318C49318C49318C3C29843821944D39AD796BCE
            B2ADEFE7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFEFE3DECEAEA5AD7563944D39843418843421A56D5ADECFC6FFFFFF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFF7F3F7BD968C8C
            4531843C298C49318C49318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C
            49318C41298438218C4531A56D5ACEAEA5EFE7E7FFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFEFE3DECEA69CA56D5A843821843418AD7D73EFE7E7FFFFFFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFFFFFFFFFFDEC3BD9C594A8438218C45318C49318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C49318C49318C3C29843C219C5942BD968C
            E7D7D6FFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFF
            FFFFFFFFFFFFFFE7D7D6BD8E848C49318C4129C6A29CFFFFFFFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF
            F7F3F7B58A7B843C298C41298C49318C49318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C49318C4931843C298C4129A56D5AD6B6ADF7F3F7FFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFF
            FFFFFFFFFFF7F3EFCEAEA59C5942A5695AE7DBD6FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7D7D69C5D4A8438218C49
            318C49318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C49318C4931843C218C4531AD79
            6BDECBC6FFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFF
            FFFFFFFFFFFFD6BAB5AD7D6BD6B6ADFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFD6B6AD8C45318C41298C49318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C49318C4931843C298C4531B58273E7D7D6FFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFF
            FFFFFFFFDEC7BDE7CFCEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6
            A294843C298C45318C49318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C49318C49318C41298C
            4129AD7D6BE7D7D6FFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD968C8438218C49318C4931
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C4531843C21A5695ADECBC6FFFFFFFFFFFF
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7D7D6A57163A56D5A
            BD9A8CFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6B6ADA56D5AAD
            796BBD9284F7EFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFBD9A8C8438218C49318C49318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4931
            8C4931843C29944D39CEAEA5FFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC6843821843421A56D63FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD968C8430188C4529843018AD796B
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCEAA
            A58438218C49318C49318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C49318C4531843C21AD7D73EFE7
            E7FFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFDECBC68C45318C4129AD756BFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFBD968C8430188C49318C49318C4531EFDFDEFFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7CFCE8C41298C49318C49318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C49318C3C29944D39D6B6ADFFFFFFFFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE7E7
            EFE7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFF7EFEFEFE7E7F7F7F7FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDE
            CBC68C41298C3C29AD796BFFFFFFF7EBEFF7EFEFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EBE7EFE7
            E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFEFE3DED6BEB59455428C4531843C21CEAEA5FFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFFF7F3F79C594A8C41298C49318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C49318C493184
            3821A56952EFDFDEFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6BAB59C6152944D39944D399C6152D6BE
            B5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFEFDFDEAD756B945139944D39945542BD9A8CFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFE3DEAD7563AD7163B58A7BFFFF
            FFFFF7F7B58273AD7163AD796BF7EBEFFFFFFFBD968CA57163A57163E7D3CEFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC68C41298C3C29
            AD7563C69A94944D39944D39BD9284FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7B5867B8C4931944D39AD7563E7CFCEB5
            8673A57163AD796BF7EBEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFD6B6ADA56D5AA57163CEAEA5FFFFFFEFDFDEAD7163AD7163B58A7BFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5
            695A8C41298C3C29AD7D73FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBF7FFFFFF
            BD9A8C8438219449398C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C49318C4931843821B58A7BFFF7F7FFFFFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFD6B6AD8438218C4129843C298C41298C4129843821D6BEB5FFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFF7EBE7945542843821
            8C4129843C218C4531843418B58A7BFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFE7D7D6843C298438219C5942FFFFFFF7F7F794513984
            38218C4129EFE3DEFFFFFFA56D5A843421843421DEC3BDFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC68C41298C49318C49318C3C298C41
            298C4931843418C69E94FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFCEAAA58430188C49318C41298430188C41298C45318434219C5D4A
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD968C8430
            18843418BD8E84FFFFFFE7D3CE8438218438219C5942FFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFE3E7944D398C45318C4529
            9C594AF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE7E7944D398C45318C49
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C49318C4931843C29C6A294FFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3EF9451428C
            45318C4531AD7163A5695A8C45318C41299C5D4AFFFBF7FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD92848438218C49319C594AAD7D6B8C49
            318C4931843C29E7D3CEFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFE7DBD68C49318C45319C6552FFFFFFFFF7F79C594A8C4531944D39EFE7E7
            FFFFFFAD75638C41298C4129DEC7C6FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFDECBC68C3C298C49318C4129944D39944D398C45318C453194
            5139F7EFEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFAD7D73
            8C41298C4129AD7D6BDEC3BDA56D5A8C45298C4531A5695AFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC69E948C41298C4129BD968CFF
            FFFFE7D3CE8C45318C45319C6152FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFFD6BAB5843C218C49318C49318C4129E7D7D6FFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFC69E948438218C49318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C49318C4931843C
            29CEAEA5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEC3BD8C3C298C45319C6152FFFFFF
            F7EFEF944D398C45318C4531EFDFDEFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFF9C5D4A8C45318C4129DEC7C6FFFFFFB58A7B8C4129843C29BD
            9A8CFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD68C4531
            8C41299C6152FFFFFFFFF7F79C59428C4129944D39EFE7E7FFFFFFAD75638C41
            298C4129DEC7BDFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDE
            CBC68C41298C49318C4939E7D7D6EFDFDE9451398C45318C4129DECBC6FFFFFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFAD7D6B8C41298C4129BD92
            84FFFFFFE7D7D68C3C298C4129A56952FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFFFFC69A94843C29843C29BD968CFFFFFFE7D3CE8C4129
            8C41299C6152FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFB5867B843C218C49318C4931843821CEAA9CFFFFFFFFFBFFFFFFFFFF
            FFFFFFF7F79C65528C41298C49318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C49318C4931843C29CEB2ADFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFCEAA9C843C298C3C29B58673FFFFFFFFFBFFEFE3DEE7DB
            D6E7DBD6F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EBEF94
            4D398C4531944D39EFE7E7FFFFFFCEB2AD843C298C4129AD7D73FFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD68C45318C41299C6152FFFF
            FFFFF7F79C59428C4129944D39EFE3E7FFFFFFAD75638C41298C4129DEC7BDFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC68C41298C4129
            A56D5AFFFFFFFFFFFFAD796B8C4129843C29D6B6ADFFFFFFFFFBFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFC6A69C8430188C49318C4129AD7563C69A948C
            49318C4129A56952FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFC69A94843C29843C29BD968CFFFFFFE7D3CE8C41298C41299C6152FFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F79C594A8C
            41299C594A945542843821AD7D6BFFFFFFFFFBFFFFFFFFFFFFFFD6BEB5944D39
            8C45318C49318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C4931843C21CEAA9CFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FFC6A29C843C298C3C29B5867BFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFE7E7944D398C4531944D39
            EFE7E7FFFFFFCEB2AD843C298C4129AD796BFFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFE7DBD68C45318C41299C6152FFFFFFF7F7F79C59428C
            4129944D39EFE7E7FFFFFFAD75638C41298C4129DEC7BDFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC68C41298C4129AD7563FFFBFFFFFB
            FFAD7D738C3C29843C29CEB2ADFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFF7F7BD8E84944D398C41298430188434218C49318C4129A56552
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC69A94843C
            29843C29BD928CFFFBFFE7D3CE8C45318C41299C6152FFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7D3CE8C4531843C21BD9284AD7D6B
            8438219C5942F7F3F7FFFFFFFFFFFFFFFFFFAD7D738C49318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C4931843821
            BD9284FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCEB2AD843C298C
            4129AD796BFFFFFFFFFFFFC6A29CBD968CBD9A8CF7EBE7FFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFF7F3EF9455428C45318C4531EFE3DEFFFFFFC6A6
            9C843C298C3C29B5867BFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFE7DBD68C45318C4531945139FFFBFFF7EFEF8C49318C45318C4129E7DBD6
            FFFFFF9C61528C41298C4129DEC7BDFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFDECBC68C41298C45299C5D4AFFFFFFFFFFFFA569528C41298C
            3C29D6BEBDFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFF7F3EFE7D3CECEAEA5A571638C45318C4129A5695AFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC69A94843C218C4129AD796BFF
            FFFFDEC7BD8C3C298C41299C6552FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFC69E94843C29843821D6C3BDC6A29C8438218C4531E7D3
            CEFFFFFFFFFBFFFFFFFF9C614A8C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C49318C3C29A56D5AFFFBFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD68C41298C49318C4939DEC7C6
            D6B6B58438218438218C4129EFE7E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFA571638C41298C4129BD9284E7D7CE9C61528C4531843C21CE
            AEA5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD68C4531
            8C49318C4129AD756BA571638C41298C49318C4129A5695AB582738C45318C49
            318C3C29DECBC6FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDE
            CBC68C41298C49318C4129BD8E84BD92848C45318C49318C4531EFDFDEFFFFFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC6A56552A57163BD96
            8CFFFFFFE7CFCE8C41298C4129A5695AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFFFFC69A948438218C49318C4931B58A7B9C65528C4531
            8C4129A56D5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFA56D5A8C41298C4531EFE7E7DEC7BD843C29843C29C6A69CFFFFFFFFFBFFFF
            FFFF9C5D4A8C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C49318C45318C4931EFE3DEFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFFAD75638438218C49318C41298C4529944D398438
            21B58673FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6
            BEB58438218C49318C45318C45318C49318C4129945142F7EFEFFFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD68C45318C4931944D398438
            218C4129944D398C45318C4931843C298C3C298C4D398C49318C4531EFE3E7FF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC68C4129944D39
            8C45318438218C4129944D39843821AD7163FFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFE7DBD6843821843C298C4129A565529C594A8C
            4931843821B58673FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFC69E94843821944D398C45318438218C4531944D39843821BD8E84FFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFE7E7944D398C45299C
            5942FFFBFFEFE3DE8C49318C3C29AD796BFFFFFFFFFBFFFFFFFF9C65528C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C493184
            3821CEAAA5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFEFE7E79C6152843821843C29843C29843821A5695AF7EBEFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD968C843C21
            843C21843C218438218C4939DECBC6FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFE7D7D68C4129843421AD7D73B582738434218438218C
            4931DECFC6AD7D73843821843C29843421BD968CFFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDECBC6843821843821AD82739C5D4A8438
            21843821945139EFDBDEFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFFC6A29C8C4129843C218434188434218438219C5942EFDFDE
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBD968C8430
            188C4129C69E949C5D4A843821843821945142EFE3DEFFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFFCEB2AD843421843821AD756BFFFFFFFFF7F7
            9C5D4A843421944D39F7EFEFFFFFFFFFFBFFB58A7B8C49318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C49318C41299C6152FFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            F7F7D6B6ADBD9284BD968CD6BAB5FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE7CFCEC69A8CBD9284CEA6
            9CEFE7E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFF7F3F7DECFC6DECBC6EFE3DEFFFBFFD6B6ADC69E94E7DBD6FFFFFFFFFBF7
            D6B6ADC69A8CD6C3BDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFF7EFEFDECBC6DECBC6F7EFEFEFE7E7C6A69CCEA69CEFE7E7FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFE7D7D6C6A294BD9284BD968CD6B6ADF7F3EFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE3E7DECBC6DECBC6FFF7F7F7
            EBE7C6A69CC6A69CEFE7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFEFE3DEDECBC6DECBC6EFE3DEFFFFFFFFFFFFE7DBD6DECBC6DECF
            C6F7F3F7FFFFFFFFFFFFDECBC69451398C45318C49318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C4931843C21D6B6B5FFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFA5695A8C41298C49318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49
            318C41299C5942F7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFF
            FFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFF
            FFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFF
            FBFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFCEAA9C
            8438218C49318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C4931843821BD968CFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EFEF9451428C45318C49
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C49318C4129DECFC6FFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFF7F7FFFFFFCEAAA58438218C49398C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C49318C4531945142F7EFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFBFFFFFBFFA5695A8C3C298C49318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C41
            29A5695AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFEFDFDE8C49318C45318C49318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C4931843C29AD7D73FFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6BE
            B5843C298C49318C49318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C4931843C21B58A7BFFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCEAEA58438218C
            49318C49318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C4931843C21B5867BFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFB
            FFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCEAAA5843C298C45318C4931
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C4931843C
            29AD7D6BFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFF
            FBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFEFEFFFFFFBFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFF7F3FFF7F3FFF7F7FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6B6AD8C41298C41298C49318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C49318C4129A5695AFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF
            C6C7F7E7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF5255
            DE4249DEC6C7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFE7E7FFC6C7F7A5A6EF8486EF6B6DE75259E7424DDE4245DE
            4245DE4249DE4A51DE5A61E77375E79496EFBDBEF7E7EBFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFDECBC6945139843C298C49398C49318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C49318C4531945139F7EFEFFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF6365E76369E76B6DE76369E7
            6369E76369E76369E76369E76369E76369E76369E76369E76B6DE76B71E75A5D
            E7B5B6F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFA5AAEF0810D67379E7FFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6365E71820D62930DE7B
            79E7CECBF7EFEFFFFFFBFFFFFFFFF7F3FFE7E3FFC6C3F79C9EEF7375E74A51DE
            3138DE2128DE2124DE2128DE2128DE212CDE292CDE2930DE2930DE292CDE212C
            DE2128DE2124DE1824D62128DE3138DE6365E7ADAEEFF7F3FFFFFFFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFEFE7E7A571638438218C49318C49318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C49318C49318C3C29DECBC6FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFF7F7FF5A5DE7181CD6181CD62128DE2124DE2124DE2124
            DE2124DE2124DE2124DE2124DE2128DE181CD6181CD62128DE8C8AEFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFF7F7FF4A4DDE2128DE424DDEF7F7FFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFF8C92EF2124D63134DE2124DE212CDE3941DE
            4A51E74A51DE4245DE3134DE2128DE1824D62124DE212CDE2934DE2930DE2128
            DE2124DE2128DE2128DE2128DE2124DE2124DE2128DE2930DE3134DE3134DE31
            34DE3134DE2930DE2128DE2124D64245DE9CA2EFFFFBFFFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF
            FFFBFFC6A2948C45318C3C298C49318C49318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49
            31843821BD9284FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFD6D3F76B6DE72128DE3134DE3134DE3134DE3134DE3134DE31
            34DE3134DE2128DE5A5DE7BDBAF7EFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFADB2EF2124D63134DE292CDECED3F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFFB5BAF72124DE3134DE3134DE2934DE292CDE2128DE2128DE292C
            DE2930DE2934DE3134DE3138DE2930DE2124D63138DE6369E79496EFB5B6F7C6
            C7F7C6C3F7B5B2F79496EF6365E73134DE2124D62930DE2934DE2930DE2930DE
            3134DE3134DE292CDE1824D65255E7D6D7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFE7D7
            D6A56D5A8438218C45318C49318C49318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C49318C4129945942F7
            F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF9C9EEF2128DE2930DE2930DE2930DE2930DE3134DE2128DE7B7DE7
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF5255E72128DE
            3138DE1824D69C9EEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDF
            F72934DE2930DE2930DE2930DE2930DE2934DE2934DE2930DE2930DE2930DE31
            34DE2128DE3138DE9492EFE7E3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFDEDFF77B82E7292CDE292CDE3134DE2930DE2930DE2930DE2934
            DE3134DE2128DE2930DEB5BAF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFCEAEA594
            51428438218C45318C49318C49318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C4931843821CEB2ADFFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFF
            A5A6EF2128DE3134DE2930DE2934DE212CDE4A4DDEFFFBFFFFFFFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBDBEF72124DE3134DE3134DE2128DE6365
            E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF424DDE292CDE29
            34DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D66365E7DEE3FF
            FFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFF
            FFFFFFFFC6C3F7393CDE292CDE3134DE2930DE2930DE2930DE2930DE3134DE29
            30DE2128DEB5B2F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFF7EBEFBD928C8C4931
            843C218C45318C49318C49318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C49318C41299C5D4AFFF7F7FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B71E72124
            DE3134DE3134DE1824D6949AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFF5A61E72128DE3134DE2930DE2930DE393CDEEFEBFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B6DE72124DE3134DE2930DE2930DE
            2930DE2930DE2930DE3134DE2124D68486EFFFFFFFFFFFFFFFFBFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFD6
            D7F73138DE2930DE2934DE2930DE2930DE2930DE2930DE3134DE2930DE212CDE
            C6CBF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFEFE3DEB58A7B8C4931843C
            218C45318C49318C49318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C4931843821C6A69CFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72930DE2930DE3134DE21
            24DEBDBAF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6CBF721
            28DE3134DE2930DE2930DE3134DE2128DEBDBEF7FFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFF9496EF1824D63134DE2930DE2930DE2930DE2930DE3134
            DE2124D68486EFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBDBAF72128DE
            3134DE2930DE2930DE2930DE2930DE2930DE3134DE292CDE3941DEEFEFFFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFEFDFDEBD8E84944D398438218C
            41298C49318C49318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C
            45318C4931EFDFDEFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFF7375E72124D63138DE2128DEBDC3F7FFFFFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6369E72124DE3134DE2930DE
            2930DE3134DE1824D68486EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FFBDBEF72128DE3134DE2930DE2930DE2930DE3134DE2124DE6365E7FFFFFFFF
            FBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B71E72124DE3134DE2930
            DE2930DE2930DE2930DE2930DE3134DE1824D67B82E7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFEFE7E7C69E94945942843C218C3C29
            8C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C49318C3C29A5695A
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFFC6CBF72128DE3134DE2124DEADAEEFFFFFFFFFFBFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFD6D3F7292CDE2934DE2930DE2930DE2930DE3134DE2128
            DE5255DEFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E3FF3134DE29
            30DE2930DE2930DE2930DE2930DE3138DEE7E7FFFFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFCED3F7292CDE2934DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DEDEDFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFBFFFFFFFFFFFFFFF7F3F7D6B6ADA571638C41298438218C41
            298C49318C49318C49318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C4931843821B58E7BFFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FF4A51DE292CDE2124DE8C8EEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FF7375E72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DEDEDFF7FF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF4A51DE212CDE2934DE2930DE
            3134DE1824D69C9AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFF4A55DE2128DE2934DE2930DE2930DE2930DE2930DE2930DE
            3134DE1824D6848AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFE7D7D6BD968C9C5942843C29843C218C
            45318C49318C49318C49318C45318C45318C45318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C4931843821C6A29CFFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF9492EF2124DE21
            28DE6365E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72930DE2930DE29
            30DE2930DE2930DE2930DE2930DE3134DE2124D6ADAAEFFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFF7371E72124DE3134DE2934DE292CDE3941DEEFEF
            FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF
            7B7DE72124D63134DE2930DE2930DE2930DE2930DE2930DE2934DE292CDE424D
            DEF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFF7F3F7D6C3BDB58273945139843C21843C29
            8C45318C49318C49318C49318C45318C45318C45318C45318C45318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C
            45318C45318C49318C4931843C29CEAEA5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D3F7292CDE2930DE3941DEF7F3FF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFF7B82E71824D63134DE2930DE2930DE2930DE
            2930DE2930DE3134DE2124D67375E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFF9C9AEF1824D63134DE3134DE2124D68486EFFFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF9496EF1824D63134
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE292CDED6D3F7FFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFBFFFFFFFFFFFFFFFFFFFFF7EBEFD6BAB5B58273945142843C29843C
            218C41298C49318C49318C49318C49318C45318C45318C45318C45318C45318C
            45318C45318C45318C45318C45318C45318C45318C45318C45318C45318C4531
            8C49318C4931843C29CEAAA5FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFF4A4DDE292CDE292CDECECBF7FFFFFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFE7E7FF3138DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2934
            DE292CDE4245DEF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C3F721
            28DE3134DE2934DE212CDECECFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF9CA2EF2124D63134DE2930DE2930DE29
            30DE2930DE2930DE2930DE3134DE2124D6ADAEEFFFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFF7EFEFDEC3BDB58E849C5D4A8C412984
            3821843C298C45318C49318C49318C49318C49318C45318C45318C45318C4531
            8C45318C45318C45318C45318C45318C45318C45318C45318C45318C49318C49
            31843C21BD9A8CFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFF7B82EF2128DE2124DE949AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF8C8EEF1824
            D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE212CDECE
            CFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF3138DE2930DE292CDE
            4249DEF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFF949AEF1824D63134DE2930DE2930DE2930DE2930DE2930DE
            2930DE3134DE1824D68C92EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFF7F7E7D3CEC6A69CAD7563945139
            8C3C298438218C3C298C45318C49318C49318C49318C49318C49318C45318C45
            318C45318C45318C45318C45318C45318C45318C45318C49318C4931843821B5
            8273F7F7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBDBEF721
            28DE2128DE6365E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFEFFF393CDE2930DE2934DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE3134DE1824D69496EFFFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFF5255DE292CDE2128DE7375E7FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF
            7B7DE72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE1824
            D67B82E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFF7EFEFDEC7C6BD9A8CA571
            639451398C3C29843821843C298C41298C45318C49318C49318C49318C49318C
            49318C45318C45318C45318C45318C45318C49318C49318438219C6152E7DBD6
            FFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFEFFF393CDE292CDE393CDE
            EFEBFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFF9C9AEF1824D63134DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DE3134DE2128DE5A61E7FFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFF7379E72128DE2124DEA5A2EFFFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF4A51DE212CDE2934
            DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124DE7B79E7FFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EFEFDECBC6C6
            A294AD796B9C594A8C4531843C21843821843C298C41298C45318C49318C4931
            8C49318C49318C49318C49318C45318C49318C41298C4931CEAEA5FFFFFFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6365E72128DE2128DEBDBEF7FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3FF
            4245DE292CDE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE3134DE2930DE3138DEEFEBFFFFFFFFFFFBFFFFFFFFFFFFFFFFFBFFFFFFFF9C
            A2EF2124DE292CDEC6C7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFCECFF7212CDE2934DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE3134DE2124DE7B7DE7FFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7
            EFDBD6D6BAB5BD968CAD71639459428C4531843C29843821843C218C41298C45
            318C49318C49318C4931944D398C4931843C29AD796BEFE3DEFFFFFFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFF9C9EEF2128DE2128DE8486EFFFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFA5A6EF1824D63134DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE292CDE3134DE21
            24DEBDBAF7FFFFFFFFFBFFFFFFFFFFFFFFFFFBFFFFFFFFCECBF72128DE3138DE
            E7E3FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFF6B71E72124DE3134DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE3134DE1824D68C8EEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFF7F3F7EFDFDED6BEBDC69E94B58273A569529451428C4531843C2984
            38218438218C3C298C4531843821944D39CEA69CFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6
            D3F7292CDE212CDE5255DEFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFF7F7FF4A4DDE212CDE2934DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE4249DE3138DE1824D68482E7FFFFFF
            FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFEFEBFF3138DE3941DEF7F3FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBDBEF72128DE
            3134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE1824
            D6A5A6EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EFEFE7DBD6D6BEBDC6A69CB58E7BAD7163
            9C5D4A9451428C45297B3018945542D6B6ADFFF7F7FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF4249DE292CDE
            2934DEDEDFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFB5B2F72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE3138DECECBF73941DE2128DE4A51DEFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF4A4DDE4245DEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E3FF393CDE292CDE2934DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE2128DECECBF7FFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFF
            FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFF7EFEFEFDB
            D6DECBC6CEAAA5BD9284D6B6ADF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF7379E72128DE2128DEADAAEFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF5259E72128DE
            3134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D67B79
            E7FFFFFF5A5DE72128DE2930DEDEDBF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFDEDFF7D6DBF7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFF7F3FF5255DE2128DE3134DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE2930DE2934DE292CDE3941DEEFEFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFADB2F72128DE2128DE7371E7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFBDBEF72128DE3134DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DED6D7F7FFFFFF9492EF21
            24DE2128DEA5A6EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFBFF6365E721
            24D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            3134DE2124D67375E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFE7E3F73134DE292CDE4245DEF7F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFF5A61E72128DE3134DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE3134DE2124DE6B71E7FFFFFFFFFFFFCECBF7292CDE2128DE6B71E7
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFBFF6B71E71824D63134DE2930DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DEC6C3
            F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5259E7
            2128DE292CDECECBF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCECBF721
            28DE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE
            212CDECECFF7FFFFFFFFFFFFF7F3FF4245DE2128DE4245DEF7F3FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFFFFFFF7371E71824D63134DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE3134DE2128DE5A5DE7FFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF8C8EEF2128DE2124DE9496
            EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B6DE72124DE3134DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DE6365E7FFFFFFFFFB
            FFFFFBFFFFFFFF7371E72128DE292CDEC6CBF7FFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFF7375E71820
            D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE2934DE2128DECECFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFC6C7F7212CDE2128DE5A61E7FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFD6D7F7292CDE2934DE2930DE2930DE2930DE2930DE2930
            DE2930DE2930DE2930DE3134DE2128DEC6C3F7FFFFFFFFFBFFFFFBFFFFFFFFAD
            AAEF2128DE2124DE9492EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFFFFBFF6B71E71824D63134DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE1820D6
            8C8EEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFEFEFFF3941DE292CDE3138DEE7E7FFFFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FF7379E72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE31
            34DE2128DE5259E7FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF73134DE2128DE
            5A5DE7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFF7F7FF6369E71824D63134DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE2930DE3134DE2124DE5A5DE7FFFBFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF
            6B6DE72128DE2128DEB5BAF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72934DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D6B5B6F7
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFF5255E72128DE3138DEE7E7FFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFF7F3FF5A61E71824D6
            3134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE3134DE212CDE3941DEE7E7FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFA5A2EF2128DE2128
            DE7B82E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFF8486EF1824D63134DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE2934DE212CDE4A51DEFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFF8486EF2124DE2128DEB5B6F7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFFEFEFFF5259E72124D63134DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE292CDE31
            34DED6D7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D7F72930DE212CDE4A51DEFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFFE7E7FF3138DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE3134DE2124D6A5AAEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFBDBEF72128DE2128DE7B7DE7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FFF7F3FF5259E72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DE3134DE2930DE2930DEC6C7F7FFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFF4A51DE212CDE2930DED6DBF7FFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF8C92EF1824
            D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE292CDE42
            45DEF7F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFEBFF393CDE
            2128DE4A4DDEFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFF7F7FF5A61E72124D631
            34DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE3134DE2930DE292CDEBDC3F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFF7B82E72128DE2128DEA5A6EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFEFEFFF3941DE292CDE2934DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE3134DE1824D69C9EEFFFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6365E72128DE2930DED6D7
            F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFFFFFFFF7375E71820D63134DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE292CDE2930
            DEBDBEF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFB5B6F72128
            DE2128DE6B6DE7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFF9C9EEF1824D63134DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2934DE292CDE393CDEEFEFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFF9C9EEF2124DE2128DEA5A2EFFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFF949AEF1820D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE3134DE292CDE2934DEC6C7F7FFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF3138DE292CDE3941DEF7
            F3FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3FF
            4249DE292CDE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134
            DE1824D68C8EEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFFCED3F72930DE2128DE6B6DE7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6CBF72128DE2934
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE29
            30DE3134DE212CDE3138DECECFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFF5A61E72128DE212CDEC6C7F7FFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFADAAEF1824D63134DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3138DEE7E7FFFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF
            424DDE2128DE3941DEEFEFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF4A4DDE2128DE3134DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DE3941DE
            D6D7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFF9496EF2124DE2128DE8C92EFFFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFF4A51DE212CDE2934DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE3134DE1824D68482E7FFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF7379E72128DE212C
            DEC6C7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFFFFFFFF9CA2EF1820D63134DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE3134DE2128DE4249DEDEE3FFFFFFFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCECB
            F7292CDE2128DE5A5DE7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFFB5B6F72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DEDEDFF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFADB2EF2128DE2124DE8C8EEFFFFFFFFF
            FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FBFF4A4DDE
            212CDE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE3134DE2128DE4A4DDEE7E7FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3FF4245DE292CDE31
            38DEE7E7FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF5259E72128DE
            3134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D67375
            E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFFE7E3FF3138DE2128DE5259E7FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C3F72128DE3134DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DE4249DEE7
            E7FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B71E72128DE2128DEB5B2F7FFFFFF
            FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFC6C3F72128DE3134DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2934DE292CDED6D3F7FFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFF5259E72128DE3138DEE7E3FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFF7B82E71824D63134DE2930DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE3134DE292CDE3941DEE7E3FFFFFFFFFFFBFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFFA5AAEF2128DE2128DE7B7DE7FFFFFFFFFBFFFFFFFFFFFF
            FFFFFBFFFFFFFF6365E72128DE3134DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE3134DE2124DE6369E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF8C8EEF2124
            DE2128DEADB2EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FBFF4A51DE212CDE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DECED3F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7
            F7FFC6C3F7EFEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FFDEDBF72934DE212CDE4A4DDEFFFBFFFFFFFFFFFFFFFFFBFFFFFFFFCECFF721
            2CDE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE
            2128DEC6C7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C7F7212CDE2124DE7379E7FF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF3138DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D6A5A6
            EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D7F71014D68C92EF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF5255E721
            2CDE2930DED6D7F7FFFFFFFFFBFFFFFBFFFFFFFF6B71E72124DE3134DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DE5A5DE7FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFEFEFFF3941DE2128DE4A4DDEF7F7FFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCED3F7292CDE2934DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE3134DE2128DE5A5DE7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C3F7181CD66369E7FFFFFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF8486EF2128DE2128DE9CA2EF
            FFFFFFF7F7FFFFFFFFD6D7F72930DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE2930DE2930DE3134DE2124DEBDBEF7FFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFF6B6DE72128DE2930DED6D3F7FFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFC6C7F72128DE2934DE2930DE2930DE2930DE2930DE2930DE29
            30DE2930DE3134DE2124D6BDBAF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFFFFA5A2EF1820D64249DEF7F3FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFFBDBEF72128DE2128DE6369E7FFFFFFFFFBFFFFFF
            FF7B7DE72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE31
            34DE2128DE5255E7FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFA5A2
            EF2128DE2128DE949AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6
            C7F72128DE2934DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE292CDE
            3941DEF7F3FFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF7B
            79E72124DE2930DED6D7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFFEFEBFF393CDE292CDE3941DEEFEFFFFFFFFFDEE3F73134DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124D6ADAEEF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D7F72930DE2128DE5A
            5DE7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D3F7292CDE2934DE
            2930DE2930DE2930DE2930DE2930DE2930DE3134DE2128DE6361E7FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFF4A4DDE292CDE2124DE
            ADAEEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF63
            65E72128DE2128DEBDBEF7FFFFFF8486EF1824D63134DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE2934DE292CDE424DDEF7F7FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FF424DDE212CDE3134DEDEDFF7FFFFFF
            FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF3138DE2930DE2930DE2930DE2930
            DE2930DE2930DE2930DE3134DE2124DE7379E7FFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFBFFFFFFFFCECFF7212CDE3134DE2124D67B82E7FFFFFFFFFB
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF9C9AEF2124DE2124DE
            8C92EFF7F3FF3138DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930
            DE2930DE3134DE1824D6A5A2EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFBFFFFFFFF6B71E72128DE2124DEA5A2EFFFFFFFFFFBFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFF5255E72128DE2934DE2930DE2930DE2930DE2930DE29
            30DE3134DE2124DE7B79E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB
            FFFFFFFF8482E72124D63134DE2128DE5259E7FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFFFFCECFF7292CDE2128DE6365E79496EF1824
            D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2934DE292CDE39
            41DEF7F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FF9C9EEF2124DE212CDE6365E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFF8C8EEF1824D63134DE2930DE2930DE2930DE2930DE2930DE3134DE2124DE
            6B69E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFE7E7FF3138DE29
            30DE2934DE2930DE3138DEE7EBFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFF7F7FF4249DE212CDE3138DE3134DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE2930DE2930DE3134DE1824D69496EFFFFFFFFFFBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C3F72128DE29
            34DE3134DEE7E3F7FFFFFFFFFBFFFFFFFFFFFFFFFFFBFFFFFFFFD6D7F7292CDE
            2930DE2930DE2930DE2930DE2930DE2930DE2934DE292CDE4A4DDEFFFBFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF7B7DE72124D63134DE2930DE3134DE
            2128DEC6C7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFF
            FFFF7375E72124D63134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DE2930DE313CDEEFEBFFFFFFFFFFFBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72930DE3134DE2124D69C9EEF
            FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFF6B71E72124D63134DE2930
            DE2930DE2930DE2930DE2930DE2934DE212CDECECFF7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFBFFFFFFFFBDBEF72128DE3134DE2930DE2930DE3134DE1824D6949AEFFFFF
            FFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFADAEEF2124D6
            3134DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134
            DE1824D6848AEFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFEFEBFF313CDE2930DE2128DE5259E7FFFFFFFFFBFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72930DE2930DE2934DE2930DE2930DE29
            30DE2930DE3134DE2124DE6B71E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D7F73138
            DE2930DE2934DE2930DE2930DE3134DE2124DE6B6DE7FFFFFFFFFBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFDEDFF72930DE2930DE2930DE2930
            DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DEE7E3FFFF
            FFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFF
            FFE7EBFF3138DE2930DE3134DE2128DEBDC3F7FFFFFFFFFBFFFFFFFFFFFFFFFF
            FFFFFFFBFFFFFFFFA5A6EF1820D63134DE2930DE2930DE2930DE2930DE2930DE
            3134DE2128DEBDBAF7FFFFFFF7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFD6D7F73941DE292CDE3134DE2930DE29
            30DE2930DE2934DE292CDE4249DEF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFBFFFFFBFFFFFFFF7B7DE72128DE3134DE2930DE2930DE2930DE2930DE29
            30DE2930DE2930DE2930DE3134DE2124D67B7DE7FFFFFFFFFBFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFD6D3F7292CDE29
            34DE2934DE292CDE4245DEEFEFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFBFF
            FFFFFF7B82E71820D63134DE2930DE2930DE2930DE2930DE2934DE2930DE3134
            DECECBF7FFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFF
            FFFFFFFFFFB5B2F73134DE292CDE3134DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DEDEDBF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFFFFFFFFFF8C
            92EF2124D62934DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE
            2930DE2930DE2930DED6D7F7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFFFF8486EF2124D63134DE2930DE3134DE
            2128DE5259E7EFEBFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFBFFFFFFFF7B79
            E71820D63134DE2934DE2930DE2930DE2930DE2934DE292CDE2934DEA5A2EFF7
            F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECFF76B6DE72128DE
            2930DE3134DE2930DE3134DE3134DE3134DE2934DE2930DE3134DE2124DEB5B2
            EFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEE3FF7375E72128D63134DE2930DE
            2930DE2930DE2930DE2930DE2930DE2930DE2930DE2930DE3134DE2124DE6B71
            E7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFADAEEF2930DE2930DE2934DE2930DE2930DE3134DE2128DE4245
            DEB5B6F7FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8C8EEF2124D629
            2CDE3134DE2930DE2930DE2930DE2934DE2930DE2124DE424DDE8486EFADB2EF
            C6C3F7C6C7F7B5B6F78C92EF5A5DE7292CDE2128DE3134DE3134DE2930DE212C
            DE2124DE1824DE2124DE2128DE2930DE3138DE1824D68486EFFFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            EFEBFF8C8EEF6369E72934DE1820D62930DE292CDE292CDE292CDE292CDE292C
            DE292CDE292CDE292CDE292CDE2930DE2930DE2128DECECFF7FFFFFFFFFBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFFC6C7F77B7DE75259E72124
            DE292CDE2930DE292CDE292CDE292CDE292CDE2930DE2128DE2124D64A51DE7B
            7DE7E7E3FFFFFFFFFFFBFFFFFFFFFFFBFFFFFFFFBDBEF74245DE1824D6292CDE
            3134DE3134DE2934DE2934DE3134DE292CDE1824D62124DE2128DE2128DE2128
            DE2124DE212CDE2930DE292CDE2124DE2124DE2934DE4A4DDE6369E77B7DE77B
            7DE75A5DE72930DE2128DE212CDE5A5DE7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F3FF4245DE2930
            DE393CDE3941DE393CDE393CDE393CDE393CDE393CDE393CDE393CDE393CDE39
            3CDE393CDE3941DE3134DE6B6DE7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFBFFFFFFFFBDBAF72128DE3138DE3941DE3941DE393CDE39
            3CDE393CDE393CDE393CDE393CDE3941DE3941DE3138DE2124D6ADAEEFFFFFFF
            FFFBFFFFFFFFFFFFFFFFFBFFFFFFFFF7F3FF9496EF4245DE2124D62124DE2128
            DE292CDE2930DE2930DE2934DE2934DE2930DE292CDE212CDE2128DE2124DE29
            30DE4A4DDE7B79E7B5B2F7DEDFF7FFFBFFFFFFFFFFFFFFFFFFFFFFFFFFD6D7F7
            6365E71824D6393CDEEFEFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FFEFEFFFEFEFFFEFEFFFEF
            EFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFF
            EFEBFFF7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFF7F3FFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFF
            EFEFFFEFEFFFEFEFFFEFEFFFEFEFFFEFEFFFF7F3FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFBFFFFFFFFFFFFFFEFEFFFB5B2F77379E75255E73945DE313CDE31
            38DE3134DE3138DE393CDE4245DE5259E77379E7A5A2EFD6D3F7F7F7FFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFBFFFFFBFFFFFBFFFFFBFFFFFFFFFFFBFF6365E72128
            DECECBF7FFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF}
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 222.992270000000000000
        Width = 1046.929810000000000000
        object Memo7: TfrxMemoView
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 56.692950000000000000
          Width = 49.133890000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 105.826840000000000000
          Width = 294.803340000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 400.630180000000000000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#152#1056#183#1056#1112'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 472.441250000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 548.031850000000000000
          Width = 260.787570000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 548.031850000000000000
          Top = 18.897650000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 634.961040000000000000
          Top = 18.897650000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 721.890230000000000000
          Top = 18.897650000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 321.260050000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDemandBreak
        DataSetName = 'frxDBDemandBreak'
        RowCount = 0
        object Memo16: TfrxMemoView
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 56.692950000000010000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandBreak."TovarNo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 105.826840000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandBreak."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 400.630180000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandBreak."EdIzm"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 472.441250000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandBreak."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 548.031849999999900000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandBreak."KolBreak"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 634.961040000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandBreak."KolSub"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 721.890230000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDemandBreak."KolAdd"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 219.212740000000000000
        Top = 400.630180000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Left = 18.897650000000000000
          Top = 49.133890000000010000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#1110#1056#187#1056#176#1057#1027#1056#1029#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1074#8222#8211' [frxDBDemandM."Nom"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 264.567100000000000000
          Top = 49.133890000000010000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1109#1057#8218' [frxDBDemandM."DateNakl"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 18.897650000000000000
          Top = 75.590600000000000000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#152#1056#183#1056#1112#1056#181#1056#1029#1056#181#1056#1029#1056#1105#1057#1039' '#1056#177#1057#8249#1056#187#1056#1105' '#1056#1109#1056#177#1056#1029#1056#176#1057#1026#1057#1107#1056#182#1056#181#1056#1029#1057#8249' '#1056#1030' '#1056#1111#1057#1026#1056#1105#1057#1027#1057#1107#1057#8218 +
              #1057#1027#1057#8218#1056#1030#1056#1105#1056#1105':')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 18.897650000000000000
          Top = 105.826840000000000000
          Width = 461.102660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1105#1057#8218#1056#181#1056#187#1057#1034' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108#1056#176'  _______________' +
              '_    /_______/')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 253.228510000000000000
          Top = 122.504020000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034' ('#1056#164'.'#1056#152'.'#1056#1115'.)                '#1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 18.897650000000000000
          Top = 147.401670000000000000
          Width = 461.102660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1105#1057#8218#1056#181#1056#187#1057#1034' '#1056#1111#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1039' ________________' +
              '     /_______/')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 253.228510000000000000
          Top = 164.078850000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034' ('#1056#164'.'#1056#152'.'#1056#1115'.)                '#1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 18.897650000000000000
          Top = 185.196970000000000000
          Width = 797.480830000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1038#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1111#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1056#181#1056#1112' '#1056#1030' '#1056#1111#1057#1026#1056#1105#1057#1027#1057#1107#1057#8218#1057 +
              #1027#1057#8218#1056#1030#1056#1105#1056#1105' '#1057#1036#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026#1056#176' '#1056#1105' '#1056#1111#1057#1026#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1057#8218#1057#1027 +
              #1057#1039' '#1056#1030' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026#1056#1105#1057#1035' (1-'#1056#8470' '#1057#1036#1056#1108#1056#183#1056#181#1056#1112#1056#1111#1056#187#1057#1039#1057#1026') '#1056#1030' '#1056#1169#1056#181#1056#1029 +
              #1057#1034' '#1056#1109#1056#177#1056#1029#1056#176#1057#1026#1057#1107#1056#182#1056#181#1056#1029#1056#1105#1057#1039)
        end
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 56.692950000000010000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 105.826840000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 400.630180000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 472.441250000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 548.031849999999900000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandBreak."KolBreak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 634.961040000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandBreak."KolSub">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 721.890230000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandBreak."KolAdd">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDemandBreak: TfrxDBDataset
    UserName = 'frxDBDemandBreak'
    CloseDataSource = False
    DataSource = dsDemandBreak
    Left = 264
    Top = 334
  end
  object quDemandBreak: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DemandD.NaklNo, DemandD.PrihNo, DemandD.TovarNo,'
      '       DemandD.Kol, DemandD.KolBreak, DemandD.Price,'
      '       DemandD.NDS, DemandD.PriceOut, DemandD.PriceOut3,'
      '       DemandD.ExpDate, DemandD.SurPriceIn, DemandD.KolIn, '
      '       Tovar.NameTovar,  (DemandD.Price*DemandD.KolIn) SummaIn, '
      '       Tovar.EdIzm, '
      '       (DemandD.Price*DemandD.Kol) Summa, '
      '       (DemandD.Price*DemandD.KolBreak) SummaBreak,'
      '       (case '
      '          when DemandD.Kol-DemandD.KolIn > 0 '
      '          then  DemandD.Kol-DemandD.KolIn '
      '       end) KolAdd,'
      '       (case '
      '          when DemandD.KolIn-DemandD.Kol > 0 '
      '          then  DemandD.KolIn-DemandD.Kol '
      '       end) KolSub'
      'FROM DemandD, Tovar'
      'WHERE (DemandD.NaklNo = :NaklNo) and'
      '      (DemandD.TovarNo = Tovar.TovarNo) and'
      '      ((DemandD.KolIn <> DemandD.Kol) OR (DemandD.KolBreak>0))'
      'ORDER BY DemandD.PrihNo')
    Left = 232
    Top = 206
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quDemandBreakNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quDemandBreakPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quDemandBreakTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quDemandBreakKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quDemandBreakKolBreak: TBCDField
      FieldName = 'KolBreak'
      Precision = 18
      Size = 3
    end
    object quDemandBreakPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quDemandBreakNDS: TFloatField
      FieldName = 'NDS'
    end
    object quDemandBreakPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quDemandBreakPriceOut3: TBCDField
      FieldName = 'PriceOut3'
      Precision = 18
      Size = 6
    end
    object quDemandBreakExpDate: TDateTimeField
      FieldName = 'ExpDate'
    end
    object quDemandBreakSurPriceIn: TBCDField
      FieldName = 'SurPriceIn'
      Precision = 18
    end
    object quDemandBreakKolIn: TBCDField
      FieldName = 'KolIn'
      Precision = 18
      Size = 3
    end
    object quDemandBreakNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quDemandBreakSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 9
    end
    object quDemandBreakSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quDemandBreakSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Precision = 32
      Size = 9
    end
    object quDemandBreakEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quDemandBreakKolAdd: TBCDField
      FieldName = 'KolAdd'
      Precision = 19
      Size = 3
    end
    object quDemandBreakKolSub: TBCDField
      FieldName = 'KolSub'
      Precision = 19
      Size = 3
    end
  end
  object dsDemandBreak: TDataSource
    DataSet = quDemandBreak
    Left = 272
    Top = 262
  end
  object spCopyToNaklP: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CopyDemandToNaklP'
    Left = 64
    Top = 206
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@UserNo'
        ParamType = ptInput
      end>
    object spCopyToNaklPNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 632
    Top = 416
  end
  object frxDBDemandM: TfrxDBDataset
    UserName = 'frxDBDemandM'
    CloseDataSource = False
    DataSet = fmDemand.quDemandM
    Left = 48
    Top = 344
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 472
    Top = 304
  end
  object quWork2: TQuery
    DatabaseName = 'Base'
    Left = 472
    Top = 368
  end
end
