object fmContractAppendixForPrihod: TfmContractAppendixForPrihod
  Left = 191
  Top = 97
  Width = 544
  Height = 375
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1103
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 536
    Height = 307
    Align = alClient
    DataSource = dsContractAppendixTovar
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 292
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceIn'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072
        Width = 70
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 536
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 336
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1050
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
      Left = 432
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quContractAppendixTovar: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ContractAppendixTovar.ContractNo,ContractAppendixTovar.Ap' +
        'pendixNo,'
      
        '       ContractAppendixTovar.TovarNo,ContractAppendixTovar.Price' +
        'In,'
      '       CONVERT(Decimal(10,3),0) Kol,'
      '       ContractAppendixTovar.PriceOut0,'
      '       ContractAppendixTovar.PriceOut3,'
      '       Tovar.NameTovar,'
      '       Tovar.TipNDS'
      'from ContractAppendixTovar,Tovar'
      'where ContractAppendixTovar.ContractNo=:ContractNo and'
      '      ContractAppendixTovar.AppendixNo=:AppendixNo and'
      '      ContractAppendixTovar.TovarNo=Tovar.TovarNo'
      'order by Tovar.NameTovar'
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Left = 256
    Top = 56
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AppendixNo'
        ParamType = ptInput
      end>
    object quContractAppendixTovarContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendixTovar.ContractNo'
    end
    object quContractAppendixTovarAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendixTovar.AppendixNo'
    end
    object quContractAppendixTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.ContractAppendixTovar.TovarNo'
    end
    object quContractAppendixTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.ContractAppendixTovar.PriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quContractAppendixTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quContractAppendixTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 10
      Size = 3
    end
    object quContractAppendixTovarPriceOut0: TBCDField
      FieldName = 'PriceOut0'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut3: TBCDField
      FieldName = 'PriceOut3'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object dsContractAppendixTovar: TDataSource
    DataSet = quContractAppendixTovar
    Left = 256
    Top = 112
  end
  object UpdateSQL1: TUpdateSQL
    Left = 256
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 160
    Top = 112
  end
  object quLastPrihod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select top 1 Price,SurPriceIn'
      'from Prihod,NaklP'
      'where (Prihod.TovarNo=:TovarNo)    and'
      '      (Prihod.NaklNo=NaklP.NaklNo) and'
      '      (NaklP.VidNaklNo=1)'
      'order by NaklP.DateNakl desc'
      ' ')
    Left = 384
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quLastPrihodPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quLastPrihodSurPriceIn: TBCDField
      FieldName = 'SurPriceIn'
      Precision = 18
    end
  end
end
