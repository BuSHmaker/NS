object fmSelectColnPr: TfmSelectColnPr
  Left = 223
  Top = 215
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1082#1086#1083#1086#1085#1082#1091' '#1094#1077#1085
  ClientHeight = 150
  ClientWidth = 277
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 277
    Height = 100
    Align = alClient
    TabOrder = 0
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 53
      Top = 51
      Width = 179
      Height = 25
      DropDownRows = 20
      KeyField = 'ColnPriceNo'
      ListField = 'ColnPriceName'
      ListSource = dsColnPrice
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 100
    Width = 277
    Height = 50
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 33
      Top = 10
      Width = 93
      Height = 31
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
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
    object bbCancel: TBitBtn
      Left = 159
      Top = 10
      Width = 93
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quColnPrice: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from ColnPrice'
      'where %where'
      'order by Order_')
    Macros = <
      item
        DataType = ftString
        Name = 'where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 56
    Top = 8
    object quColnPriceColnPriceNo: TSmallintField
      FieldName = 'ColnPriceNo'
      Origin = 'BASE.ColnPrice.ColnPriceNo'
    end
    object quColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      Origin = 'BASE.ColnPrice.ColnPriceName'
      FixedChar = True
    end
    object quColnPriceColnPriceNameShort: TStringField
      FieldName = 'ColnPriceNameShort'
      Origin = 'BASE.ColnPrice.ColnPriceNameShort'
      FixedChar = True
      Size = 10
    end
    object quColnPriceFormula: TStringField
      FieldName = 'Formula'
      Origin = 'BASE.ColnPrice.Formula'
      FixedChar = True
      Size = 150
    end
    object quColnPriceOrder_: TSmallintField
      FieldName = 'Order_'
      Origin = 'BASE.ColnPrice.Order_'
    end
    object quColnPriceEnabled: TBooleanField
      FieldName = 'Enabled'
      Origin = 'BASE.ColnPrice.Enabled'
    end
  end
  object dsColnPrice: TDataSource
    DataSet = quColnPrice
    Left = 168
    Top = 8
  end
end
