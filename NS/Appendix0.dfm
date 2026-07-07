object fmAppendix: TfmAppendix
  Left = 174
  Top = 105
  BorderStyle = bsDialog
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1080
  ClientHeight = 368
  ClientWidth = 224
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 326
    Width = 224
    Height = 42
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 27
      Top = 8
      Width = 81
      Height = 25
      Caption = #1054#1050
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 128
      Top = 8
      Width = 81
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 224
    Height = 326
    Align = alClient
    DataSource = dsAppendix
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    Columns = <
      item
        Expanded = False
        FieldName = 'AppendixNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateAppendix'
        Title.Caption = #1044#1072#1090#1072
        Visible = True
      end>
  end
  object quAppendix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from BossContractAppendix BCA'
      'where ContractNo= :ContractNo')
    Macros = <>
    Left = 104
    Top = 152
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end>
    object quAppendixContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.BossContractAppendix.ContractNo'
    end
    object quAppendixAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.BossContractAppendix.AppendixNo'
    end
    object quAppendixDateAppendix: TDateTimeField
      FieldName = 'DateAppendix'
      Origin = 'BASE.BossContractAppendix.DateAppendix'
    end
  end
  object dsAppendix: TDataSource
    DataSet = quAppendix
    Left = 88
    Top = 224
  end
end
