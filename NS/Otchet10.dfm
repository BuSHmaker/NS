object fmOtchet10: TfmOtchet10
  Left = 87
  Top = 107
  Width = 618
  Height = 447
  Caption = 'fmOtchet10'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 16
    Width = 521
    Height = 201
    Caption = ' '#1050#1086#1085#1090#1088#1086#1083#1100#1085#1099#1081' '#1083#1080#1089#1090' '#1087#1077#1088#1077#1074#1086#1079#1086#1082' '
    TabOrder = 0
  end
  object quNaklTTN: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Post.NameLong, Post.OKPO, Post.NameBank, Post.Address UrA' +
        'ddress,'
      '       Post.MFO, Post.RS, AddressPost.Address,'
      '       AddressPost.LicenseNo, AddressPost.LicenseDate,'
      '       NaklR.DateNakl, TT.NomTT'
      'FROM NaklR, Post, AddressPost, TT'
      'WHERE NaklR.NaklNo       = :NaklNo                AND'
      '      NaklR.PostNo       *= Post.PostNo            AND'
      '      NaklR.PostNo       *= AddressPost.PostNo     AND'
      '      NaklR.AddressNo    *= AddressPost.AddressNo  AND'
      '      NaklR.NaklNo       *= TT.NaklNo'
      '')
    Left = 64
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklTTNNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklTTNOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklTTNNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quNaklTTNUrAddress: TStringField
      FieldName = 'UrAddress'
      FixedChar = True
      Size = 250
    end
    object quNaklTTNMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
    object quNaklTTNRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 14
    end
    object quNaklTTNAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklTTNLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quNaklTTNLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
    end
    object quNaklTTNDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklTTNNomTT: TStringField
      FieldName = 'NomTT'
      FixedChar = True
      Size = 15
    end
  end
  object frxDBdsNaklTTN: TfrxDBDataset
    UserName = 'frxDBdsNaklTTN'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameLong=NameLong'
      'OKPO=OKPO'
      'NameBank=NameBank'
      'UrAddress=UrAddress'
      'MFO=MFO'
      'RS=RS'
      'Address=Address'
      'LicenseNo=LicenseNo'
      'LicenseDate=LicenseDate'
      'DateNakl=DateNakl'
      'NomTT=NomTT')
    DataSet = quNaklTTN
    Left = 64
    Top = 96
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 39041.686062280100000000
    ReportOptions.LastChange = 39063.804018726850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 64
    Top = 152
    Datasets = <
      item
        DataSet = frxDBdsAddressOurFirm
        DataSetName = 'frxDBdsAddressOurFirm'
      end
      item
        DataSet = frxDBdsCarrier
        DataSetName = 'frxDBdsCarrier'
      end
      item
        DataSet = frxDBdsCountTovar
        DataSetName = 'frxDBdsCountTovar'
      end
      item
        DataSet = frxDBdsNaklTTN
        DataSetName = 'frxDBdsNaklTTN'
      end
      item
        DataSet = frxDBdsOurFirm
        DataSetName = 'frxDBdsOurFirm'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 1028.072474990000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 181.417440000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '1 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#1109#1056#1030#1057#8211#1056#1169#1056#1111#1057#1026#1056#176#1056#1030#1056#1029#1056#1105#1056#1108#1057#1107
            '2 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#1109#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#1107
            '3 '#1057#8211' 4 - '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#176#1056#1030#1057#8218#1056#1109#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056#1112#1057#1027#1057#8218#1056#1030#1057#1107)
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 90.708720000000000000
          Top = 90.708720000000000000
          Width = 517.795610000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1115#1056#1116#1056#1118#1056#160#1056#1115#1056#8250#1056#172#1056#1116#1056#152#1056#8482' '#1056#8250#1056#152#1056#1038#1056#1118' '#1056#1116#1056#1106' '#1056#1119#1056#8226#1056#160#1056#8226#1056#8217#1056#8226#1056#8212#1056#8226#1056#1116#1056#1116#1056#1031)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 139.842610000000000000
          Top = 117.165430000000000000
          Width = 362.834880000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1057#1027#1056#1111#1056#1105#1057#1026#1057#8218#1057#1107' '#1056#181#1057#8218#1056#1105#1056#187#1056#1109#1056#1030#1056#1109#1056#1110#1056#1109', '#1056#1108#1056#1109#1056#1029#1057#1034#1057#1039#1057#8225#1056#1029#1056#1109#1056#1110#1056#1109' '#1057#8211' '#1056#1111#1056#187#1056#1109#1056 +
              #1169#1056#1109#1056#1030#1056#1109#1056#1110#1056#1109', '#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212#1056#1030' '#1057#8218#1056#176'  '#1057#8218#1057#1035#1057#8218#1057#1035#1056 +
              #1029#1056#1109#1056#1030#1056#1105#1057#8230' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#1030#1057#8211#1056#1030' ')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 52.913420000000000000
          Top = 158.740260000000000000
          Width = 309.921460000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            
              #1056#1169#1056#1109' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1029#1056#1109'-'#1057#8218#1057#1026#1056#176#1056#1029#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1056#1029#1056#1109#1057#8212' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1057#8212' ' +
              #1074#8222#8211)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 366.614410000000000000
          Top = 158.740260000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."NomTT"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 472.441250000000000000
          Top = 158.740260000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030#1057#8211#1056#1169)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 514.016080000000000000
          Top = 158.740260000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."DateNakl"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 619.842920000000000000
          Top = 158.740260000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1057#1026'.')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 498.897960000000000000
          Width = 211.653680000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1169#1056#1109#1056#1169#1056#176#1057#8218#1056#1109#1056#1108' '#1056#1169#1056#1109' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1029#1056#1109'-'
            #1057#8218#1057#1026#1056#176#1056#1029#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1056#1029#1056#1109#1057#8212' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 498.897960000000000000
          Top = 30.236240000000000000
          Width = 211.653680000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#164#1056#1109#1057#1026#1056#1112#1056#176' '#1074#8222#8211' 1-'#1056#1106#1056#1118)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 498.897960000000000000
          Top = 49.133890000000000000
          Width = 211.653680000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            
              #1056#183#1056#176#1057#8218#1056#1030#1056#181#1057#1026#1056#1169#1056#182#1056#181#1056#1029#1056#176' '#1056#1029#1056#176#1056#1108#1056#176#1056#183#1056#1109#1056#1112' '#1056#1114#1057#8211#1056#1029#1057#1027#1057#8218#1056#176#1057#8218#1057#1107' '#1056#1032#1056#1108#1056#176#1057#1026#1057 +
              #8212#1056#1029#1056#1105
            '04.03.97 '#1057#1026'. '#1074#8222#8211' 58')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 219.212740000000000000
          Width = 173.858380000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#1107' '#1057#8218#1056#176' '#1056#8470#1056#1109#1056#1110#1056#1109' '#1056#1108#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 585.827150000000000000
          Top = 204.094620000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 585.827150000000000000
          Top = 260.787570000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsOurFirm."OKPO"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 3.779530000000000000
          Top = 411.968770000000000000
          Width = 207.874150000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#1109#1056#1030#1057#8211#1056#1169#1056#1111#1057#1026#1056#176#1056#1030#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 585.827150000000000000
          Top = 408.189240000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsOurFirm."OKPO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Top = 563.149970000000000000
          Width = 207.874150000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#1109#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1057#1107#1056#1030#1056#176#1057#8225)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 585.827150000000000000
          Top = 559.370440000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."OKPO"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 3.779530000000000000
          Top = 710.551640000000000000
          Width = 207.874150000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056#1112#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 585.827150000000000000
          Top = 710.551640000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 3.779530000000000000
          Top = 823.937540000000000000
          Width = 181.417440000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1057#1107#1056#1029#1056#1108#1057#8218' '#1056#1029#1056#176#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 3.779530000000000000
          Top = 861.732840000000000000
          Width = 181.417440000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1057#1107#1056#1029#1056#1108#1057#8218' '#1057#1026#1056#1109#1056#183#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 3.779530000000000000
          Top = 264.567100000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1105#1057#1026#1056#1109#1056#177#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Top = 291.023810000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            ' ('#1056#1105#1056#1112#1056#1111#1056#1109#1057#1026#1057#8218#1056#181#1057#1026', '#1056#1109#1056#1111#1057#8218#1056#1109#1056#1030#1056#1105#1056#8470' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#1030#1056#181#1057#8224#1057#1034')')
        end
        object Line1: TfrxLineView
          Left = 75.590600000000000000
          Top = 309.921460000000000000
          Width = 117.165430000000000000
          Frame.Typ = [ftTop]
        end
        object Memo25: TfrxMemoView
          Left = 7.559060000000000000
          Top = 956.221090000000000000
          Width = 207.874150000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1056#1118#1056#160#1056#152#1056#1114#1056#1106#1056#8217':')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Left = 192.756030000000000000
          Top = 245.669450000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Memo26: TfrxMemoView
          Left = 192.756030000000000000
          Top = 222.992270000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#8250#1057#8211#1056#1108#1056#181#1057#1026#1056#1109'-'#1056#1110#1056#1109#1057#1026#1057#8211#1056#187#1057#8225#1056#176#1056#1029#1057#8211' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#1105' '#1056#1030' '#1056#176#1057#1027#1056#1109#1057#1026#1057#8218#1056#1105#1056#1112#1056#181 +
              #1056#1029#1057#8218#1057#8211)
        end
        object Line3: TfrxLineView
          Left = 192.756030000000000000
          Top = 283.464750000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line4: TfrxLineView
          Left = 192.756030000000000000
          Top = 434.645950000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line5: TfrxLineView
          Left = 192.756030000000000000
          Top = 585.827150000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line6: TfrxLineView
          Left = 192.756030000000000000
          Top = 623.622450000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line7: TfrxLineView
          Left = 192.756030000000000000
          Top = 661.417750000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line8: TfrxLineView
          Left = 192.756030000000000000
          Top = 737.008350000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line9: TfrxLineView
          Left = 192.756030000000000000
          Top = 850.394250000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Memo27: TfrxMemoView
          Left = 536.693260000000000000
          Top = 222.992270000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1057#8364#1057#8218'.')
        end
        object Memo28: TfrxMemoView
          Left = 438.425480000000000000
          Top = 222.992270000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsCountTovar."CountTovar"]')
          ParentFont = False
        end
        object Line10: TfrxLineView
          Left = 192.756030000000000000
          Top = 321.260050000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line11: TfrxLineView
          Left = 192.756030000000000000
          Top = 396.850650000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line12: TfrxLineView
          Left = 192.756030000000000000
          Top = 472.441250000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line13: TfrxLineView
          Left = 192.756030000000000000
          Top = 510.236550000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Memo29: TfrxMemoView
          Left = 192.756030000000000000
          Top = 755.906000000000000000
          Width = 98.267780000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
        end
        object Line14: TfrxLineView
          Left = 291.023810000000000000
          Top = 774.803650000000000000
          Width = 275.905690000000000000
          Frame.Typ = [ftTop]
        end
        object Memo30: TfrxMemoView
          Left = 192.756030000000000000
          Top = 793.701300000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1057#8211#1056#8470)
          ParentFont = False
        end
        object Line15: TfrxLineView
          Left = 291.023810000000000000
          Top = 812.598950000000000000
          Width = 275.905690000000000000
          Frame.Typ = [ftTop]
        end
        object Line16: TfrxLineView
          Left = 192.756030000000000000
          Top = 888.189550000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line17: TfrxLineView
          Left = 192.756030000000000000
          Top = 925.984850000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Memo31: TfrxMemoView
          Left = 192.756030000000000000
          Top = 279.685220000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#176#1056#183#1056#1030#1056#176)
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 192.756030000000000000
          Top = 430.866420000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#176#1056#183#1056#1030#1056#176)
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 188.976500000000000000
          Top = 582.047620000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#176#1056#183#1056#1030#1056#176)
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 192.756030000000000000
          Top = 733.228820000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1029#1056#176#1056#183#1056#1030#1056#176', '#1074#8222#8211' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212' '#1056#1029#1056#176' '#1056 +
              #1169#1056#176#1056#1029#1056#1105#1056#8470' '#1056#1030#1056#1105#1056#1169' '#1056#1169#1057#8211#1057#1039#1056#187#1057#1034#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 192.756030000000000000
          Top = 317.480520000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176)
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 585.827150000000000000
          Top = 827.717070000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 585.827150000000000000
          Top = 865.512370000000000000
          Width = 128.504020000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Line18: TfrxLineView
          Left = 192.756030000000000000
          Top = 359.055350000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line19: TfrxLineView
          Left = 192.756030000000000000
          Top = 548.031850000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Line20: TfrxLineView
          Left = 192.756030000000000000
          Top = 699.213050000000000000
          Width = 374.173470000000000000
          Frame.Typ = [ftTop]
        end
        object Memo38: TfrxMemoView
          Left = 192.756030000000000000
          Top = 468.661720000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 188.976500000000000000
          Top = 619.842920000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176)
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 192.756030000000000000
          Top = 355.275820000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105)
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 192.756030000000000000
          Top = 506.457020000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105)
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 192.756030000000000000
          Top = 657.638220000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105)
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 192.756030000000000000
          Top = 393.071120000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 192.756030000000000000
          Top = 544.252320000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 192.756030000000000000
          Top = 695.433520000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187#1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 192.756030000000000000
          Top = 846.614720000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176' '#1056#1112#1057#8211#1057#1027#1057#8224#1057#1039' '#1056#183#1056#177#1056#181#1057#1026#1056#181#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 192.756030000000000000
          Top = 884.410020000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176' '#1056#1112#1057#8211#1057#1027#1057#8224#1057#1039' '#1056#183#1056#177#1056#181#1057#1026#1056#181#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 287.244280000000000000
          Top = 774.803650000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1112#1056#176#1057#1026#1056#1108#1056#176', '#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 287.244280000000000000
          Top = 812.598950000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1111#1057#1026#1057#8211#1056#183#1056#1030#1056#1105#1057#8240#1056#181', '#1057#8211#1056#1112#39#1057#1039', '#1056#1111#1056#1109' '#1056#177#1056#176#1057#8218#1057#1034#1056#1108#1056#1109#1056#1030#1057#8211', '#1074#8222#8211' '#1056#1111#1056#1109#1057#1027#1056#1030#1057#8211 +
              #1056#1169#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' ')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 192.756030000000000000
          Top = 925.984850000000000000
          Width = 374.173470000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1056#1111#1056#1109#1057#1027#1056#176#1056#1169#1056#176', '#1056#1111#1057#1026#1057#8211#1056#183#1056#1030#1056#1105#1057#8240#1056#181', '#1057#8211#1056#1112#39#1057#1039', '#1056#1111#1056#1109' '#1056#177#1056#176#1057#8218#1057#1034#1056#1108#1056#1109#1056#1030#1057#8211',' +
              ' '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105', '#1056#1029#1056#176' '#1057#1039#1056#1108#1057#1107' '#1056#1111#1056#1109#1056#1108#1056#187#1056#176#1056#1169#1056#181#1056#1029#1057#8211' '
            
              #1056#1109#1056#177#1056#1109#1056#1030#39#1057#1039#1056#183#1056#1108#1057#8211' '#1056#183' '#1057#1026#1056#181#1057#8221#1057#1027#1057#8218#1057#1026#1056#176#1057#8224#1057#8211#1057#8212' '#1057#8211' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1057#8218#1056#1109#1056#1030 +
              #1056#176#1057#1026#1056#1029#1056#1109'-'#1057#8218#1057#1026#1056#176#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1105#1057#8230' '#1056#176#1056#177#1056#1109' '
            
              #1057#8211#1056#1029#1057#8364#1056#176' '#1056#1109#1057#1027#1056#1109#1056#177#1056#176', '#1057#1039#1056#1108#1056#176' '#1056#1111#1057#1026#1056#1105#1056#183#1056#1029#1056#176#1057#8225#1056#181#1056#1029#1056#176' '#1056#1108#1056#181#1057#1026#1057#8211#1056#1030#1056#1029#1056#1105#1056 +
              #1108#1056#1109#1056#1112' '#1056#1111#1057#8211#1056#1169#1056#1111#1057#1026#1056#1105#1057#8221#1056#1112#1057#1027#1057#8218#1056#1030#1056#176')')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 192.756030000000000000
          Top = 260.787570000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsOurFirm."NameLong"]')
        end
        object Memo52: TfrxMemoView
          Left = 192.756030000000000000
          Top = 302.362400000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsOurFirm."Address"]')
        end
        object Memo53: TfrxMemoView
          Left = 192.756030000000000000
          Top = 336.378170000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              '[frxDBdsOurFirm."NameBank"], '#1056#1114#1056#164#1056#1115':[frxDBdsOurFirm."MFO"], '#1057#1026'/'#1057 +
              #1026':[frxDBdsOurFirm."RS"]')
        end
        object Memo54: TfrxMemoView
          Left = 192.756030000000000000
          Top = 374.173470000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              #1074#8222#8211' [frxDBdsOurFirm."LicenseNo"] '#1056#1030#1057#8211#1056#1169' [frxDBdsOurFirm."License' +
              'Date"] '#1057#1026'.')
        end
        object Memo55: TfrxMemoView
          Left = 192.756030000000000000
          Top = 411.968770000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsOurFirm."NameLong"]')
        end
        object Memo56: TfrxMemoView
          Left = 192.756030000000000000
          Top = 449.764070000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsOurFirm."Address"]')
        end
        object Memo57: TfrxMemoView
          Left = 192.756030000000000000
          Top = 487.559370000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              '[frxDBdsOurFirm."NameBank"], '#1056#1114#1056#164#1056#1115':[frxDBdsOurFirm."MFO"], '#1057#1026'/'#1057 +
              #1026':[frxDBdsOurFirm."RS"]')
        end
        object Memo58: TfrxMemoView
          Left = 192.756030000000000000
          Top = 529.134200000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              #1074#8222#8211' [frxDBdsOurFirm."LicenseNo"] '#1056#1030#1057#8211#1056#1169' [frxDBdsOurFirm."License' +
              'Date"]'#1057#1026'.')
        end
        object Memo59: TfrxMemoView
          Left = 192.756030000000000000
          Top = 563.149970000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."NameLong"]')
        end
        object Memo60: TfrxMemoView
          Left = 192.756030000000000000
          Top = 600.945270000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."Address"][frxDBdsNaklTTN."UrAddress"]')
        end
        object Memo61: TfrxMemoView
          Left = 192.756030000000000000
          Top = 638.740570000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              '[frxDBdsNaklTTN."NameBank"], '#1056#1114#1056#164#1056#1115':[frxDBdsNaklTTN."MFO"], '#1057#1026'/'#1057 +
              #1026':[frxDBdsNaklTTN."MFO"]')
        end
        object Memo62: TfrxMemoView
          Left = 192.756030000000000000
          Top = 680.315400000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            
              #1074#8222#8211' [frxDBdsNaklTTN."LicenseNo"] '#1056#1030#1057#8211#1056#1169' [frxDBdsNaklTTN."License' +
              'Date"]'#1057#1026'.')
        end
        object Memo63: TfrxMemoView
          Left = 291.023810000000000000
          Top = 755.906000000000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '')
        end
        object Memo64: TfrxMemoView
          Left = 291.023810000000000000
          Top = 793.701300000000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '')
        end
        object Memo65: TfrxMemoView
          Left = 192.756030000000000000
          Top = 827.717070000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsAddressOurFirm."Address"]')
        end
        object Memo66: TfrxMemoView
          Left = 192.756030000000000000
          Top = 865.512370000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[frxDBdsNaklTTN."Address"]')
        end
      end
    end
  end
  object frxDBdsOurFirm: TfrxDBDataset
    UserName = 'frxDBdsOurFirm'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameLong=NameLong'
      'OKPO=OKPO'
      'NameBank=NameBank'
      'MFO=MFO'
      'RS=RS'
      'Address=Address'
      'LicenseNo=LicenseNo'
      'LicenseDate=LicenseDate')
    DataSet = quOurFirm
    Left = 240
    Top = 96
  end
  object quOurFirm: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Post.NameLong, Post.OKPO, Post.NameBank, Post.Address,'
      
        '       Post.MFO, Post.RS, AddressPost.LicenseNo, AddressPost.Lic' +
        'enseDate'
      'FROM Post left outer join'
      '     AddressPost ON ('
      '                    (AddressPost.PostNo = Post.PostNo) AND'
      
        '                    (AddressPost.AddressNo = (SELECT Min(Address' +
        'No)'
      '                                             FROM AddressPost AP'
      
        '                                             WHERE AP.PostNo = P' +
        'ost.PostNo AND'
      
        '                                                   AP.NotWork = ' +
        '0)  )'
      '                     )'
      'WHERE   Post.PostNo  = :PostNo')
    Left = 240
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quOurFirmNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quOurFirmOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quOurFirmNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quOurFirmMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quOurFirmRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quOurFirmAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quOurFirmLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quOurFirmLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
    end
  end
  object quCountTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT count(*) CountTovar'
      'FROM Rashod'
      'WHERE NaklNo=:NaklNo')
    Left = 144
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quCountTovarCountTovar: TIntegerField
      FieldName = 'CountTovar'
    end
  end
  object quCarrier: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Post.NameLong, Post.OKPO, Post.NameBank, Post.Address,'
      
        '       Post.MFO, Post.RS, AddressPost.LicenseNo, AddressPost.Lic' +
        'enseDate'
      'FROM Post left outer join'
      '     AddressPost ON ('
      '                    (AddressPost.PostNo = Post.PostNo) AND'
      
        '                    (AddressPost.AddressNo = (SELECT Min(Address' +
        'No)'
      '                                             FROM AddressPost AP'
      
        '                                             WHERE AP.PostNo = P' +
        'ost.PostNo AND'
      
        '                                                   AP.NotWork = ' +
        '0)  )'
      '                     )'
      'WHERE   Post.PostNo  = :PostNo')
    Left = 312
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object StringField1: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object StringField2: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object StringField3: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object StringField4: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object StringField5: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quCarrierAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quCarrierLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quCarrierLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
    end
  end
  object frxDBdsCarrier: TfrxDBDataset
    UserName = 'frxDBdsCarrier'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameLong=NameLong'
      'OKPO=OKPO'
      'NameBank=NameBank'
      'MFO=MFO'
      'RS=RS'
      'Address=Address'
      'LicenseNo=LicenseNo'
      'LicenseDate=LicenseDate')
    DataSet = quCarrier
    Left = 328
    Top = 96
  end
  object quAddressOurFirm: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Address '
      'from AddressPost '
      'where postno=:postno and '
      '           AddressNo = :AddressNo')
    Left = 428
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'postno'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end>
    object quAddressOurFirmAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object frxDBdsAddressOurFirm: TfrxDBDataset
    UserName = 'frxDBdsAddressOurFirm'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Address=Address')
    DataSet = quAddressOurFirm
    Left = 440
    Top = 96
  end
  object frxDBdsCountTovar: TfrxDBDataset
    UserName = 'frxDBdsCountTovar'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CountTovar=CountTovar')
    DataSet = quCountTovar
    Left = 152
    Top = 80
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 432
    Top = 168
  end
end
