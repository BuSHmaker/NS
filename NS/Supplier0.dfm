object fmSupplier: TfmSupplier
  Left = 298
  Top = 105
  BorderStyle = bsDialog
  Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082#1080
  ClientHeight = 527
  ClientWidth = 516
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
  object Panel3: TPanel
    Left = 0
    Top = 485
    Width = 516
    Height = 42
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 99
      Top = 8
      Width = 81
      Height = 25
      Caption = #1054#1050
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 240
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
    Width = 516
    Height = 485
    Align = alClient
    DataSource = dsSupplier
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
        FieldName = 'ContractNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NomContract'
        Title.Caption = #8470
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateContract'
        Title.Caption = #1044#1072#1090#1072
        Visible = True
      end>
  end
  object quSupplier: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select bc.*, Post.Name'
      'from BossContracts bc join Post on bc.OKPO = Post.OKPO'
      'order by Post.Name')
    Macros = <>
    Left = 64
    Top = 64
    object quSupplierContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.BossContracts.ContractNo'
    end
    object quSupplierOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.BossContracts.OKPO'
      FixedChar = True
      Size = 10
    end
    object quSupplierNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.BossContracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quSupplierDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.BossContracts.DateContract'
    end
    object quSupplierNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.BossContracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quSupplierName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsSupplier: TDataSource
    DataSet = quSupplier
    Left = 72
    Top = 168
  end
end
