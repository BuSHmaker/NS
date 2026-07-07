object fmGetSpravkaForPaketDoc: TfmGetSpravkaForPaketDoc
  Left = 54
  Top = 147
  BorderStyle = bsDialog
  Caption = #1057#1087#1088#1072#1074#1082#1072
  ClientHeight = 185
  ClientWidth = 425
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
  object Label3: TLabel
    Left = 16
    Top = 48
    Width = 156
    Height = 13
    Caption = #1060#1086#1088#1084#1072' '#1087#1088#1086#1074#1077#1076#1077#1085#1085#1099#1093' '#1088#1072#1089#1095#1077#1090#1086#1074
  end
  object Label2: TLabel
    Left = 16
    Top = 8
    Width = 56
    Height = 13
    Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077
  end
  object Bevel1: TBevel
    Left = 8
    Top = 127
    Width = 401
    Height = 9
    Shape = bsBottomLine
  end
  object Label1: TLabel
    Left = 16
    Top = 88
    Width = 54
    Height = 13
    Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090
  end
  object cbForma: TComboBox
    Left = 16
    Top = 64
    Width = 145
    Height = 21
    ItemHeight = 13
    ItemIndex = 1
    TabOrder = 1
    Text = #1088'/'#1089
    Items.Strings = (
      #1085#1072#1083'.'
      #1088'/'#1089)
  end
  object bbOk: TBitBtn
    Left = 216
    Top = 143
    Width = 75
    Height = 25
    TabOrder = 4
    Kind = bkOK
  end
  object edTransport: TEdit
    Left = 16
    Top = 104
    Width = 305
    Height = 21
    TabOrder = 2
  end
  object cbPreview: TCheckBox
    Left = 328
    Top = 104
    Width = 81
    Height = 17
    Caption = #1055#1088#1086#1089#1084#1086#1090#1088
    TabOrder = 3
  end
  object bbCancel: TBitBtn
    Left = 304
    Top = 144
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 5
    Kind = bkCancel
  end
  object cbDogovor: TComboBox
    Left = 16
    Top = 24
    Width = 385
    Height = 21
    ItemHeight = 13
    TabOrder = 0
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Buh,Contracts.NomContract,Contracts.DateContract,'
      '       Contracts.NameContract,Post.TipNDS,'
      
        '       NaklR.PostNo,NaklR.AddressNo,NaklR.DateNakl, AddressPost.' +
        'Address'
      
        'from NaklR, AddressPost,Post left outer join Contracts on Post.P' +
        'ostNo=Contracts.PostNo and Contracts.TipContract=2'
      'where NaklNo=:NaklNo and'
      '      Post.PostNo=NaklR.PostNo and'
      '      AddressPost.PostNo=NaklR.PostNo   and'
      '      AddressPost.AddressNo=NaklR.AddressNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC'
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 242
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklR.Buh'
    end
    object quNaklRTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Post.TipNDS'
    end
    object quNaklRPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklR.PostNo'
    end
    object quNaklRAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.NaklR.AddressNo'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
    object quNaklRNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quNaklRNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object quDocToDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT DocDNo  '
      'FROM DocToDoc'
      'WHERE DocMNo=:NaklNo and'
      '            TipDocMNo = 2 and'
      '            TipDocDNo = 2')
    Left = 316
    Top = 49
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quDocToDocDocDNo: TIntegerField
      FieldName = 'DocDNo'
      Origin = 'BASE.DocToDoc.DocDNo'
    end
  end
end
