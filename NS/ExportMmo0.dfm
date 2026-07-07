object fmExportMMO: TfmExportMMO
  Left = 126
  Top = 201
  Width = 805
  Height = 480
  Caption = #1069#1082#1089#1087#1086#1088#1090' '#1074' '#1092#1086#1088#1084#1072#1090' mmo'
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
  object Panel2: TPanel
    Left = 0
    Top = 400
    Width = 789
    Height = 41
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 284
      Top = 8
      Width = 74
      Height = 25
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
  end
  object RichEdit1: TRichEdit
    Left = 0
    Top = 0
    Width = 789
    Height = 400
    Align = alClient
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.OKPO, Post.Name,NaklR.Nom,NaklR.DateNakl, Reestr.Nal' +
        'ogNom, NaklR.Summa,NaklR.DateOpl, NaklR.NaklNo,'
      
        '          (select   CONVERT(decimal(15,2),SUM(cast(PriceOut/(100' +
        '+TipNDS.TipNDSValue)*100 as float) * (Kol-ISNULL(KolBreak,0)-ISN' +
        'ULL(KolSub,0)+ISNULL(KolAdd,0))  ) )   from Rashod  join TipNDS ' +
        'on Rashod.TipNDS=TipNDS.TipNDS'
      '           where Rashod.NaklNo=NaklR.NaklNo) SumWithoutNDS,'
      
        '         CASE WHEN RTRIM(LTRIM(ISNULL(AddressPost.EMail,'#39#39')))='#39#39 +
        ' THEN RTRIM(LTRIM(ISNULL(Post.EMail,'#39#39'))) ELSE RTRIM(LTRIM(ISNUL' +
        'L(AddressPost.EMail,'#39#39')))'
      '         END EMail, ISNULL(AddressPost.Address,'#39#39') Address '
      ''
      'from NaklR '
      '        join Post on NaklR.PostNo=Post.PostNo'
      
        '        join AddressPost on (NaklR.AddressNo=AddressPost.Address' +
        'No and Post.PostNo=AddressPost.PostNo) '
      
        '        left outer join (select M.*,D.DocNo from ReestrNalogNakl' +
        'M M, ReestrNalogNaklD D'
      
        '                               where M.ReestrNo = D.ReestrNo and' +
        ' M.TipReestr = 1) as Reestr on (NaklR.NaklNo = Reestr.DocNo)'
      'where NaklNo in %_NaklS')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 504
    Top = 240
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRDateOpl: TDateTimeField
      FieldName = 'DateOpl'
    end
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRSumWithoutNDS: TBCDField
      FieldName = 'SumWithoutNDS'
      Precision = 15
      Size = 2
    end
    object quNaklREMail: TStringField
      FieldName = 'EMail'
      FixedChar = True
      Size = 100
    end
    object quNaklRName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 200
    end
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Rashod.TovarNo, Tovar.NameTovar, SUBSTRING(Tovar.BarCode,' +
        '1,13) BarCode, TipNDS.TipNDSValue,'
      
        '         CASE WHEN SUBSTRING(Tovar.Sertificat,1,20) like '#39'%[a-Z]' +
        '%'#39' THEN SUBSTRING(Tovar.Sertificat,1,20) ELSE '#39#39' '
      '         END Sertificat,'
      '         DateSertificat, Tovar.EdIzm,'
      
        '         PriceOut, SUM(PriceOut*Kol)  Summa,  SUM(Kol) Kol, MIN(' +
        'RasNo) OrderNo,ISNULL(Tovar.CodeUKT,'#39#39') CodeUKT'
      'from Rashod '
      '          join Tovar   on Rashod.TovarNo = Tovar.TovarNo'
      '          join TipNDS on Rashod.TipNDS = TipNDS.TipNDS '
      'where NaklNo= :NaklNo'
      
        'group by Rashod.TovarNo, Tovar.NameTovar,Tovar.BarCode, TipNDS.T' +
        'ipNDSValue,'
      
        '         Tovar.Sertificat , DateSertificat, Tovar.EdIzm,PriceOut' +
        ',Tovar.CodeUKT'
      'order by MIN(RasNo)')
    Macros = <>
    Left = 344
    Top = 248
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodTipNDSValue: TBCDField
      FieldName = 'TipNDSValue'
      Precision = 5
      Size = 2
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
    end
    object quRashodDateSertificat: TDateTimeField
      FieldName = 'DateSertificat'
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodOrderNo: TSmallintField
      FieldName = 'OrderNo'
    end
    object quRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quRashodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
  end
end
