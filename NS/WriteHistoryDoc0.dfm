object fmHistoryDoc: TfmHistoryDoc
  Left = 23
  Top = 165
  Width = 544
  Height = 375
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quWriteHistoryDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into HistoryDoc'
      ' (TipDoc,DocNo,Spravka,UserNo,TipChange)'
      'values'
      '(:TipDoc,:DocNo,:Spravka,:UserNo,:TipChange)')
    Left = 64
    Top = 56
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'TipDoc'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DocNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Spravka'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TipChange'
        ParamType = ptUnknown
      end>
  end
end
