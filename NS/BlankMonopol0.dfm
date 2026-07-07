object fmBlankMonopol: TfmBlankMonopol
  Left = 400
  Top = 233
  Width = 544
  Height = 375
  Caption = 'fmBlankMonopol'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quPrihod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ISNULL(MonVidNo,0) MonVidNo,'
      '       Sum((Kol*Price)/1.2)/1000 Summa,'
      '       Sum((Kol*Liters)/1000) Liters,'
      '       Post.OKPO,'
      '       Post.Address,'
      '       Post.Name,'
      '       Post.NameLong,'
      '       AddressPost.LicenseVidNo,AddressPost.LicenseNo'
      
        'from Prihod,NaklP,Post left outer join AddressPost on (Post.Post' +
        'No=AddressPost.PostNo and AddressPost.AddressNo=1) ,'
      '     Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'
      'where (Prihod.NaklNo=NaklP.NaklNo)   and'
      '      (NaklP.VidNaklNo in (1,4))  and'
      '      (Post.PostNo=NaklP.PostNo)     and'
      '      (Post.NotShowMonopol=0)        and'
      '      (Tovar.TovarNo=Prihod.TovarNo) and'
      '      (DateNakl>=:DateBegin)         and'
      '      (DateNakl<=:DateEnd)           and'
      '      (Buh<>3)                      and'
      '      (VidTov.Spirt=1)'
      
        'group by MonVidNo,Post.OKPO,Post.Address,Post.Name,Post.NameLong' +
        ',AddressPost.LicenseVidNo,AddressPost.LicenseNo'
      'order by Name,MonVidNo'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 24
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPrihodMonVidNo: TSmallintField
      FieldName = 'MonVidNo'
    end
    object quPrihodSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quPrihodLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 7
    end
    object quPrihodOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quPrihodAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 30
    end
    object quPrihodName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPrihodNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 40
    end
    object quPrihodLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
    end
    object quPrihodLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
  end
  object quRashod1: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select MonVidNo,'
      '       Sum((Kol*PriceOut)/1.2)/1000 Summa,'
      '       Sum((Kol*Liters)/1000) Liters,'
      '       Post.OKPO,'
      '       Post.Address,'
      '       Post.Name,'
      '       Post.NameLong,'
      '       AddressPost.LicenseVidNo,'
      '       AddressPost.LicenseNo'
      
        'from Rashod,NaklR left outer join AddressPost on (NaklR.PostNo=A' +
        'ddressPost.PostNo and NaklR.AddressNo=AddressPost.AddressNo),'
      
        '     Post,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.Vi' +
        'dNo)'
      'where (Rashod.NaklNo=NaklR.NaklNo)   and'
      '      (Post.PostNo=NaklR.PostNo)     and'
      '      (Post.NotShowMonopol=0)        and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (DateNakl>=:DateBegin)         and'
      '      (DateNakl<=:DateEnd)           and'
      '      (Buh in %Buh)                  and'
      '      (VidTov.Spirt=1)               and'
      '      (NaklR.VidNaklNo in %VidNakl)'
      
        'group by MonVidNo,Post.OKPO,Post.Address,Post.Name,Post.NameLong' +
        ',AddressPost.LicenseVidNo,AddressPost.LicenseNo'
      'order by Name,MonVidNo'
      ''
      ''
      ''
      ''
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Buh'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 368
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end>
    object quRashod1MonVidNo: TSmallintField
      FieldName = 'MonVidNo'
    end
    object quRashod1Summa: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quRashod1Liters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 7
    end
    object quRashod1OKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quRashod1Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 30
    end
    object quRashod1Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashod1NameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 40
    end
    object quRashod1LicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
    end
    object quRashod1LicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 24
    Top = 64
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 112
    Top = 64
  end
  object frxDBPrihod: TfrxDBDataset
    UserName = 'frxDBPrihod'
    CloseDataSource = False
    DataSource = dsPrihod
    Left = 24
    Top = 112
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    DataSource = dsRashod
    Left = 112
    Top = 112
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38735.435845196800000000
    ReportOptions.LastChange = 38735.454746192130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 24
    Top = 208
    Datasets = <
      item
        DataSet = frxDBPrihod
        DataSetName = 'frxDBPrihod'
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
        Height = 154.960730000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 34.015770000000000000
          Top = 7.559059999999999000
          Width = 321.260050000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '1. '#1056#8212#1056#176#1056#1108#1057#1107#1056#1111#1057#8211#1056#1030#1056#187#1057#1039' '#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212#1056#1030)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 45.354360000000000000
          Width = 627.401980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 64.252010000000000000
          Width = 238.110390000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1057#1027#1057#1107#1056#177#39#1057#8221#1056#1108#1057#8218#1056#176' '#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056#1112#1056#1029#1056#1105#1057#8224#1057#1034#1056#1108#1056#1109#1057#8212' '#1056#1169#1057#8211#1057#1039 +
              #1056#187#1057#1034#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#176#1056#177#1056#1109' '#1056#1119'.'#1056#8224'.'#1056#8216'. '#1057#8222#1057#8211#1056#183#1056#1105#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 241.889920000000000000
          Top = 64.252010000000000000
          Width = 185.196970000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1114#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1057#1027#1057#1107#1056#177#39#1057#8221#1056#1108#1057#8218#1056#176' '#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056 +
              #1112#1056#1029#1056#1105#1057#8224#1057#1034#1056#1108#1056#1109#1057#8212' '#1056#1169#1057#8211#1057#1039#1056#187#1057#1034#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#176#1056#177#1056#1109' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181' '#1056#1111#1057#1026#1056#1109#1056#182#1056 +
              #1105#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8222#1057#8211#1056#183#1056#1105#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 427.086890000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8224#1056#1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057#8211'- '#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1108#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032', '#1057#8211#1056 +
              #1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057#8211'- '#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1056#183#1056#176' ('#1056#8221#1056#160#1056#164#1056#1115')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 502.677490000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030#1056#1105#1056#1169
            #1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212
            '(1-4)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 555.590910000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#1026#1056#181#1057#8221#1057#1027#1057#8218#1057#1026#1056#176'-'
            #1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '
            #1056#1029#1056#1109#1056#1112#1056#181#1057#1026
            #1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 631.181510000000000000
          Top = 45.354360000000000000
          Width = 41.574830000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '
            #1057#1026#1057#1039#1056#1169#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 672.756340000000000000
          Top = 45.354360000000000000
          Width = 52.913420000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169' '
            #1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108'-'
            #1057#8224#1057#8211#1057#8212
            '(1-9)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 725.669760000000000000
          Top = 45.354360000000000000
          Width = 56.692950000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1027#1057#1039#1056#1110#1056#1105
            #1056#183#1056#176#1056#1108#1057#1107'-'
            #1056#1111#1057#8211#1056#1030#1056#187#1057#8211','
            #1057#8218#1056#1105#1057#1027'.'#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 782.362710000000000000
          Top = 45.354360000000000000
          Width = 79.370130000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' ('#1056#183
            #1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039#1056#1112
            #1056#176#1056#1108#1057#8224#1056#1105#1056#183#1056#1029#1056#1109#1056#1110#1056#1109
            #1056#183#1056#177#1056#1109#1057#1026#1057#1107', '#1056#177#1056#181#1056#183
            #1056#1119#1056#8221#1056#8217'),'
            #1057#8218#1056#1105#1057#1027'.'#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 861.732840000000000000
          Top = 45.354360000000000000
          Width = 79.370130000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1111#1056#176#1057#1027#1056#1105' '#1056#1029#1056#176
            #1056#1111#1056#1109#1057#8225#1056#176#1057#8218#1056#1109#1056#1108' '
            #1056#183#1056#1030#1057#8211#1057#8218#1056#1029#1056#1109#1056#1110#1056#1109
            #1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169#1057#1107','
            #1057#8218#1056#1105#1057#1027'.'#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBPrihod
        DataSetName = 'frxDBPrihod'
        RowCount = 0
        object Memo23: TfrxMemoView
          Left = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrihod."NameLong"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 241.889920000000000000
          Width = 185.196970000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrihod."Address"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 427.086890000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihod."OKPO"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihod."LicenseVidNo"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 555.590910000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihod."LicenseNo"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihod."MonVidNo"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihod."Liters"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihod."Summa"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1168)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 15.118120000000000000
        Top = 196.535560000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 241.889920000000000000
          Width = 185.196970000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 427.086890000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8220)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 555.590910000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 136.063080000000000000
        Top = 347.716760000000000000
        Width = 1046.929810000000000000
        object Memo33: TfrxMemoView
          Left = 3.779530000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99991')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=1,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=1,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 3.779530000000000000
          Top = 15.118119999999980000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 631.181510000000000000
          Top = 15.118119999999980000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99992')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 672.756340000000000000
          Top = 15.118119999999980000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 725.669760000000000000
          Top = 15.118119999999980000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=2,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 782.362710000000000000
          Top = 15.118119999999980000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=2,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 861.732840000000000000
          Top = 15.118119999999980000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin2]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000010000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 631.181510000000000000
          Top = 30.236240000000010000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99993')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 672.756340000000000000
          Top = 30.236240000000010000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 725.669760000000000000
          Top = 30.236240000000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=3,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 782.362710000000000000
          Top = 30.236240000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=3,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 861.732840000000000000
          Top = 30.236240000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 3.779530000000000000
          Top = 45.354359999999990000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 631.181510000000000000
          Top = 45.354359999999990000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99994')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 672.756340000000000000
          Top = 45.354359999999990000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 725.669760000000000000
          Top = 45.354359999999990000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=4,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 782.362710000000000000
          Top = 45.354359999999990000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=4,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 861.732840000000000000
          Top = 45.354359999999990000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin4]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 3.779530000000000000
          Top = 60.472480000000010000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 631.181510000000000000
          Top = 60.472480000000010000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99995')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Left = 672.756340000000000000
          Top = 60.472480000000010000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 725.669760000000000000
          Top = 60.472480000000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=5,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 782.362710000000000000
          Top = 60.472480000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=5,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 861.732840000000000000
          Top = 60.472480000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin5]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Left = 3.779530000000000000
          Top = 75.590600000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 631.181510000000000000
          Top = 75.590600000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99996')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          Left = 672.756340000000000000
          Top = 75.590600000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 725.669760000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=6,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 782.362710000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=6,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 861.732840000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin6]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          Left = 3.779530000000000000
          Top = 90.708720000000030000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 631.181510000000000000
          Top = 90.708720000000030000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99997')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          Left = 672.756340000000000000
          Top = 90.708720000000030000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 725.669760000000000000
          Top = 90.708719999999970000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=7,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 782.362710000000000000
          Top = 90.708719999999970000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=7,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 861.732840000000000000
          Top = 90.708719999999970000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin7]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          Left = 3.779530000000000000
          Top = 105.826840000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 631.181510000000000000
          Top = 105.826840000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99998')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 672.756340000000000000
          Top = 105.826840000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '8')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 725.669760000000000000
          Top = 105.826840000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=8,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 782.362710000000000000
          Top = 105.826840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=8,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 861.732840000000000000
          Top = 105.826840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin8]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          Left = 3.779530000000000000
          Top = 120.944960000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211 +
              #1057#8212)
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 631.181510000000000000
          Top = 120.944960000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99999')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          Left = 672.756340000000000000
          Top = 120.944960000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '9')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 725.669760000000000000
          Top = 120.944960000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."MonVidNo">=9,<frxDBPrihod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 782.362710000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBPrihod."LicenseVidNo">=9,<frxDBPrihod."Summa">,0)' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          Left = 861.732840000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstBegin9]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38735.435845196800000000
    ReportOptions.LastChange = 38735.465187997690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 104
    Top = 208
    Datasets = <
      item
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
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
        Height = 154.960730000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 34.015770000000010000
          Top = 7.559059999999999000
          Width = 321.260050000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '2. '#1056#160#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#176#1057#8224#1057#8211#1057#1039' '#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212#1056#1030)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 45.354360000000000000
          Width = 627.401980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 64.252010000000000000
          Width = 238.110390000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1057#1027#1057#1107#1056#177#39#1057#8221#1056#1108#1057#8218#1056#176' '#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056#1112#1056#1029#1056#1105#1057#8224#1057#1034#1056#1108#1056#1109#1057#8212' '#1056#1169#1057#8211#1057#1039 +
              #1056#187#1057#1034#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#176#1056#177#1056#1109' '#1056#1119'.'#1056#8224'.'#1056#8216'. '#1057#8222#1057#8211#1056#183#1056#1105#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 241.889920000000000000
          Top = 64.252010000000000000
          Width = 185.196970000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1114#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1057#1027#1057#1107#1056#177#39#1057#8221#1056#1108#1057#8218#1056#176' '#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056 +
              #1112#1056#1029#1056#1105#1057#8224#1057#1034#1056#1108#1056#1109#1057#8212' '#1056#1169#1057#8211#1057#1039#1056#187#1057#1034#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#176#1056#177#1056#1109' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181' '#1056#1111#1057#1026#1056#1109#1056#182#1056 +
              #1105#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8222#1057#8211#1056#183#1056#1105#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 427.086890000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8224#1056#1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057#8211'- '#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1108#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032', '#1057#8211#1056 +
              #1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057#8211'- '#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1056#183#1056#176' ('#1056#8221#1056#160#1056#164#1056#1115')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 502.677490000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030#1056#1105#1056#1169
            #1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212
            '(1-4)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 555.590910000000000000
          Top = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 90.708720000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#1026#1056#181#1057#8221#1057#1027#1057#8218#1057#1026#1056#176'-'
            #1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '
            #1056#1029#1056#1109#1056#1112#1056#181#1057#1026
            #1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 631.181510000000000000
          Top = 45.354360000000000000
          Width = 41.574830000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '
            #1057#1026#1057#1039#1056#1169#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 672.756340000000000000
          Top = 45.354360000000000000
          Width = 52.913420000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169' '
            #1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108'-'
            #1057#8224#1057#8211#1057#8212
            '(1-9)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 725.669760000000000000
          Top = 45.354360000000000000
          Width = 56.692950000000010000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1027#1057#1039#1056#1110#1056#1105
            #1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#176'-'
            #1057#8224#1057#8211#1057#8212','
            #1057#8218#1056#1105#1057#1027'.'#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 782.362710000000000000
          Top = 45.354360000000000000
          Width = 79.370130000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' ('#1056#183
            #1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039#1056#1112
            #1056#176#1056#1108#1057#8224#1056#1105#1056#183#1056#1029#1056#1109#1056#1110#1056#1109
            #1056#183#1056#177#1056#1109#1057#1026#1057#1107', '#1056#177#1056#181#1056#183
            #1056#1119#1056#8221#1056#8217'),'
            #1057#8218#1056#1105#1057#1027'.'#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 861.732840000000000000
          Top = 45.354360000000000000
          Width = 79.370130000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1111#1056#176#1057#1027#1056#1105' '#1056#1029#1056#176
            #1056#1108#1057#8211#1056#1029#1056#181#1057#8224#1057#1034' '
            #1056#183#1056#1030#1057#8211#1057#8218#1056#1029#1056#1109#1056#1110#1056#1109
            #1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169#1057#1107','
            #1057#8218#1056#1105#1057#1027'.'#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
        RowCount = 0
        object Memo23: TfrxMemoView
          Left = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashod."NameLong"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 241.889920000000000000
          Width = 185.196970000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashod."Address"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 427.086890000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashod."OKPO"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashod."LicenseVidNo"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 555.590910000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashod."LicenseNo"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashod."MonVidNo"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashod."Liters"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashod."Summa"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1168)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 15.118120000000000000
        Top = 196.535560000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 241.889920000000000000
          Width = 185.196970000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 427.086890000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8220)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 555.590910000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 347.716760000000000000
        Top = 347.716760000000000000
        Width = 1046.929810000000000000
        object Memo33: TfrxMemoView
          Left = 3.779530000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 631.181510000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99991')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 725.669760000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=1,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 782.362710000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=1,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 861.732840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 631.181510000000000000
          Top = 15.118119999999980000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99992')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 672.756340000000000000
          Top = 15.118119999999980000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 631.181510000000000000
          Top = 30.236240000000010000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99993')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 672.756340000000000000
          Top = 30.236240000000010000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 631.181510000000000000
          Top = 45.354359999999990000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99994')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 672.756340000000000000
          Top = 45.354359999999990000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 631.181510000000000000
          Top = 60.472480000000010000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99995')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Left = 672.756340000000000000
          Top = 60.472480000000010000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 631.181510000000000000
          Top = 75.590600000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99996')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          Left = 672.756340000000000000
          Top = 75.590600000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 631.181510000000000000
          Top = 90.708720000000030000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99997')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          Left = 672.756340000000000000
          Top = 90.708720000000030000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 631.181510000000000000
          Top = 105.826840000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99998')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 672.756340000000000000
          Top = 105.826840000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '8')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 631.181510000000000000
          Top = 120.944960000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '99999')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          Left = 672.756340000000000000
          Top = 120.944960000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '9')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 3.779530000000000000
          Top = 15.118119999999980000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236239999999960000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 3.779530000000000000
          Top = 45.354359999999990000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 3.779530000000000000
          Top = 60.472479999999960000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 3.779530000000000000
          Top = 75.590600000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 3.779530000000000000
          Top = 90.708719999999970000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Left = 3.779530000000000000
          Top = 105.826840000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 3.779530000000000000
          Top = 120.944960000000000000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#1109#1056#1030#1056#176#1056#1029#1056#1109' '#1056#183#1056#176' '#1056#1030#1056#1105#1056#1169#1056#1109#1056#1112' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108 +
              #1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 725.669760000000000000
          Top = 15.118119999999980000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=2,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 725.669760000000000000
          Top = 30.236240000000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=3,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 725.669760000000000000
          Top = 45.354359999999990000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=4,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 725.669760000000000000
          Top = 60.472480000000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=5,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 725.669760000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=6,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 725.669760000000000000
          Top = 90.708719999999970000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=7,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 725.669760000000000000
          Top = 105.826840000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=8,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 725.669760000000000000
          Top = 120.944960000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=9,<frxDBRashod."Liters">,0),Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 782.362710000000000000
          Top = 15.118119999999980000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=2,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 782.362710000000000000
          Top = 30.236240000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=3,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 782.362710000000000000
          Top = 45.354359999999990000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=4,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 782.362710000000000000
          Top = 60.472480000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=5,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 782.362710000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=6,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 782.362710000000000000
          Top = 90.708719999999970000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=7,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 782.362710000000000000
          Top = 105.826840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=8,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 782.362710000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDBRashod."MonVidNo">=9,<frxDBRashod."Summa">,0),Mas' +
              'terData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 861.732840000000000000
          Top = 15.118119999999980000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd2]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 861.732840000000000000
          Top = 30.236240000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 861.732840000000000000
          Top = 45.354359999999990000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd4]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          Left = 861.732840000000000000
          Top = 60.472480000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd5]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          Left = 861.732840000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd6]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo74: TfrxMemoView
          Left = 861.732840000000000000
          Top = 90.708719999999970000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd7]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          Left = 861.732840000000000000
          Top = 105.826840000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd8]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          Left = 861.732840000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OstEnd9]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          Left = 3.779530000000000000
          Top = 177.637910000000000000
          Width = 532.913730000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1057#1026#1057#8211#1056#183#1056#1030#1056#1105#1057#8240#1056#181' '#1057#8211' '#1074#8222#8211' '#1057#8218#1056#181#1056#187#1056#181#1057#8222#1056#1109#1056#1029#1057#1107' '#1056#1030#1056#1105#1056#1108#1056#1109#1056#1029#1056#176#1056#1030#1057#8224#1057#1039)
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          Left = 548.031849999999900000
          Top = 143.622140000000000000
          Width = 472.441250000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            
              #1056#160#1056#181#1056#1110#1057#8211#1056#1109#1056#1029#1056#176#1056#187#1057#1034#1056#1029#1056#181' '#1057#1107#1056#1111#1057#1026#1056#176#1056#1030#1056#187#1057#8211#1056#1029#1056#1029#1057#1039' '#1056#8221#1056#1106#1056#1106#1056#1113' '#1056#8221#1056#1119#1056#1106' '#1056#1032#1056#1108 +
              #1057#1026#1056#176#1057#8212#1056#1029#1056#1105' '#1056#1030)
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Left = 3.779530000000000000
          Top = 215.433210000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            ' "___"_________________200__'#1057#1026'.')
        end
        object Memo90: TfrxMemoView
          Left = 7.559060000000000000
          Top = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#181#1057#1026#1057#8211#1056#1030#1056#1029#1056#1105#1056#1108)
        end
        object Memo91: TfrxMemoView
          Left = 68.031540000000010000
          Top = 249.448980000000000000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo92: TfrxMemoView
          Left = 548.031849999999900000
          Top = 249.448980000000000000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo93: TfrxMemoView
          Left = 22.677180000000000000
          Top = 298.582869999999900000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Memo.UTF8 = (
            #1056#1114'.'#1056#1119'.')
        end
        object Memo94: TfrxMemoView
          Left = 551.811380000000000000
          Top = 298.582869999999900000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Memo.UTF8 = (
            #1056#1114'.'#1056#1119'.')
        end
      end
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518396898150000000
    ReportOptions.LastChange = 38727.518396898150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 192
    Top = 208
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object quPereuchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Pereuchet.KolOst*Tovar.Liters)/1000 Liters,'
      '       Tovar.MonVidNo'
      'from Pereuchet,Sklads,Tovar'
      'where DatePere=:DateEnd and'
      '      Pereuchet.SkladNo=Sklads.SkladNo and'
      '      Sklads.Priority>0 and'
      '      Pereuchet.TovarNo=Tovar.TovarNo '
      'group by Tovar.MonVidNo'
      ' ')
    Left = 208
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPereuchetLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quPereuchetMonVidNo: TSmallintField
      FieldName = 'MonVidNo'
    end
  end
  object quRashod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MonopolyRashod'
    Left = 112
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object quRashodMonVidNo: TSmallintField
      FieldName = 'MonVidNo'
    end
    object quRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 3
    end
    object quRashodLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 3
    end
    object quRashodOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quRashodAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 30
    end
    object quRashodName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quRashodLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
    end
    object quRashodLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
  end
  object quOstMonVidNo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select MonVidNo,Summa'
      'from OstMonVidNo'
      'where DateBegin=:DateBegin and'
      '      Tip=1'
      'order by MonVidNo      ')
    Left = 288
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end>
    object quOstMonVidNoMonVidNo: TSmallintField
      FieldName = 'MonVidNo'
      Origin = 'BASE.OstMonVidNo.MonVidNo'
    end
    object quOstMonVidNoSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.OstMonVidNo.Summa'
      Precision = 18
      Size = 3
    end
  end
end
