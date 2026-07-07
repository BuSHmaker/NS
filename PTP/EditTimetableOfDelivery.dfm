object fmEditTimetableOfDelivery: TfmEditTimetableOfDelivery
  Left = 514
  Top = 307
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1076#1077#1085#1100' '#1085#1077#1076#1077#1083#1080' '#1080' '#1074#1088#1077#1084#1103' '#1087#1086#1089#1090#1072#1074#1082#1080
  ClientHeight = 204
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 65
    Width = 83
    Height = 16
    Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 104
    Width = 105
    Height = 16
    Caption = #1042#1088#1077#1084#1103' '#1076#1086#1089#1090#1072#1074#1082#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 8
    Top = 26
    Width = 136
    Height = 16
    Caption = #1043#1088#1091#1087#1087#1072' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 194
    Top = 157
    Width = 76
    Height = 24
    TabOrder = 3
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 90
    Top = 157
    Width = 76
    Height = 24
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 4
    Kind = bkCancel
  end
  object meTime: TMaskEdit
    Left = 144
    Top = 101
    Width = 44
    Height = 28
    EditMask = '!90:00;1;_'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 5
    ParentFont = False
    TabOrder = 2
    Text = '00:00'
    OnExit = meTimeExit
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 145
    Top = 63
    Width = 207
    Height = 24
    DataField = 'DayofWeekNo'
    DataSource = dsTimetableOfDelivery2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    KeyField = 'DayofWeekNo'
    ListField = 'DayofWeekName'
    ListSource = DataProject.dsDayOfWeek
    ParentFont = False
    TabOrder = 1
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 145
    Top = 24
    Width = 207
    Height = 24
    DataField = 'GroupDistributionNo'
    DataSource = dsTimetableOfDelivery2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    KeyField = 'GroupDistributionNo'
    ListField = 'GroupDistributionName'
    ListSource = DataProject.dsGroupDistribution
    ParentFont = False
    TabOrder = 0
  end
  object mdTimetableOfDelivery2: TRxMemoryData
    FieldDefs = <
      item
        Name = 'DayofWeekNo'
        DataType = ftInteger
      end
      item
        Name = 'DayofWeekName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'GroupDistributionNo'
        DataType = ftSmallint
      end
      item
        Name = 'GroupDistributionName'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'TimeDelivery'
        DataType = ftString
        Size = 20
      end>
    Left = 344
    Top = 104
    object mdTimetableOfDelivery2DayofWeekNo: TIntegerField
      FieldName = 'DayofWeekNo'
    end
    object mdTimetableOfDelivery2DayofWeekName: TStringField
      FieldName = 'DayofWeekName'
    end
    object mdTimetableOfDelivery2GroupDistributionNo: TSmallintField
      FieldName = 'GroupDistributionNo'
    end
    object mdTimetableOfDelivery2GroupDistributionName: TStringField
      FieldName = 'GroupDistributionName'
      Size = 100
    end
    object mdTimetableOfDelivery2TimeDelivery: TStringField
      FieldName = 'TimeDelivery'
    end
  end
  object dsTimetableOfDelivery2: TDataSource
    DataSet = mdTimetableOfDelivery2
    Left = 362
    Top = 168
  end
end
