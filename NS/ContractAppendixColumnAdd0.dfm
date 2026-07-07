object fmContractAppendixColumnAdd: TfmContractAppendixColumnAdd
  Left = 291
  Top = 110
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1057#1091#1084#1084#1099' '#1086#1087#1083#1072#1090
  ClientHeight = 260
  ClientWidth = 257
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
    Width = 153
    Height = 260
    Align = alLeft
    DataSource = dsColumns
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'SummaOplat'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 113
        Visible = True
      end>
  end
  object bbOK: TBitBtn
    Left = 168
    Top = 16
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 168
    Top = 64
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object quColumns: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SummaOplat'
      'from ContractAppendixCompanyByOplat'
      'where ContractNo=:ContractNo and'
      '      AppendixNo=:AppendixNo'
      'group by SummaOplat'
      'order by SummaOplat ')
    UpdateObject = UpdateSQL1
    Left = 104
    Top = 48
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
    object quColumnsSummaOplat: TSmallintField
      FieldName = 'SummaOplat'
      Origin = 'BASE.ContractAppendixCompanyByOplat.SummaOplat'
    end
  end
  object dsColumns: TDataSource
    DataSet = quColumns
    Left = 104
    Top = 112
  end
  object UpdateSQL1: TUpdateSQL
    Left = 104
    Top = 168
  end
  object quUpdateColumns: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'if not exists(select *'
      '              from ContractAppendixCompanyByOplat'
      '              where ContractNo=:ContractNo and'
      '                    AppendixNo=:AppendixNo and'
      '                    SummaOplat=:SummaOplat )'
      ' begin'
      '  insert into ContractAppendixCompanyByOplat'
      
        '   (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat,Summ' +
        'aPlan,SummaConst)'
      
        '  select :ContractNo,:AppendixNo,CompanyNo,:SummaOplat,0,MAX(Sum' +
        'maPlan),MAX(SummaConst)'
      '  from ContractAppendixCompanyByOplat'
      '  where ContractNo=:ContractNo and'
      '        AppendixNo=:AppendixNo'
      '  group by CompanyNo'
      ' end')
    Left = 24
    Top = 120
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'ContractNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AppendixNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SummaOplat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ContractNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AppendixNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SummaOplat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ContractNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AppendixNo'
        ParamType = ptUnknown
      end>
  end
end
