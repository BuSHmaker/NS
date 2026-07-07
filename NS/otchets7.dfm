object fmOtchets7: TfmOtchets7
  Left = 133
  Top = 57
  Width = 515
  Height = 340
  Caption = 'fmOtchets7'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 30
    Top = 10
    Width = 158
    Height = 326
    Caption = ' '#1054#1090#1095#1077#1090' '#1087#1086' '#1050#1045#1043#1072#1084' '
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 197
    Top = 10
    Width = 208
    Height = 326
    Caption = ' '#1054#1090#1095#1077#1090' '#1087#1086' '#1050#1045#1043#1072#1084' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 423
    Top = 10
    Width = 189
    Height = 326
    Caption = #1044#1074#1080#1078#1077#1085#1080#1077' '#1090#1072#1088#1099
    TabOrder = 2
  end
  object quRashodKEG: TRxQuery
    OnCalcFields = quRashodKEGCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  Post.Name, Tara.NameTara,'
      
        '       SUM(Rashod.Kol) Kol,SUM((Rashod.Kol -ISNULL(KolSub,0)-ISN' +
        'ULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '                                CASE Rashod.TovarTip'
      '                                 WHEN 1 THEN Rashod.PriceOut'
      '                                 WHEN 2 THEN Rashod.SurPrice'
      
        '                                 WHEN 3 THEN Rashod.PriceOutFirs' +
        't'
      '                                END) Summa,'
      '       SUM(Rashod.Kol*Tovar.Liters) Liters,'
      '       SUM(Rashod.Kol*Tovar.Weight) Weight,'
      '       (SELECT SUM(SS) FROM'
      '       ((SELECT  Sum(RT.Kol) SS'
      '         FROM NaklR NR, RashodTara RT,  Tara T'
      '         WHERE NR.NaklNo = RT.NaklNo     and'
      '               T.TaraNo = RT.TaraNo      and'
      '               T.TaraNo = Tara.TaraNo    and'
      '               T.TipTaraNo = 3           and'
      '               NR.DateNakl>=:DateBegin   and'
      '               NR.DateNakl<=:DateEnd     and'
      '               NR.PostNo = NaklR.PostNo  )'
      '               UNION ALL'
      '        (SELECT  Sum(RT.Kol) SS'
      '         FROM NaklRasTara NR, RasTara RT, Tara T'
      '         WHERE NR.NaklNo = RT.NaklNo     and'
      '               T.TaraNo = RT.TaraNo      and'
      '               T.TipTaraNo = 3           and'
      '               T.TaraNo = Tara.TaraNo    and'
      '               NR.DateNakl>=:DateBegin   and'
      '               NR.DateNakl<=:DateEnd     and'
      '               NR.PostNo = NaklR.PostNo  )'
      '               ) AS RRR) KolTara,'
      '        (SELECT  Sum(PT.Kol)'
      '         FROM NaklP NP, PrihodTara PT,  Tara T'
      '         WHERE NP.NaklNo   = PT.NaklNo   and'
      '               T.TaraNo    = PT.TaraNo   and'
      '               T.TipTaraNo = 3           and'
      '               T.TaraNo = Tara.TaraNo     and'
      '               NP.DateNakl >=:DateBegin  and'
      '               NP.DateNakl <=:DateEnd    and'
      
        '               NP.PostNo   = NaklR.PostNo) KolRetTara , Sotrud.S' +
        'otrudName, dbo.OtatokTaraOnPost(Tara.TaraNo,NaklR.PostNo) Ostato' +
        'k'
      'from NaklR,Rashod,Tovar,Tara, TaraToTovar, Post,Sotrud'
      'where (NaklR.NaklNo  = Rashod.NaklNo) and'
      '      (NaklR.SotrudNo  = Sotrud.SotrudNo) and'
      '      (%_where)    and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (NaklR.PostNo  = Post.PostNo) and'
      '      (Tovar.TovarNo=TaraToTovar.TovarNo)  and'
      '      (Tara.TaraNo=TaraToTovar.TaraNo)  and'
      '      (Tara.TipTaraNo = 3)  and'
      '      (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)    and'
      '      NaklR.Buh <> 4'
      
        'group by  Post.Name, Post.Name, Tara.NameTara,NaklR.PostNo, Tara' +
        '.TaraNo , Sotrud.SotrudName'
      'order by %_order'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ''
      ''
      ''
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
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Sotrud.SotrudName, Post.Name, Tara.NameTara'
      end>
    Left = 56
    Top = 32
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
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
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
    object quRashodKEGName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodKEGKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodKEGSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quRashodKEGLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quRashodKEGWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quRashodKEGKolTara: TBCDField
      FieldName = 'KolTara'
      Precision = 32
      Size = 3
    end
    object quRashodKEGKolRetTara: TBCDField
      FieldName = 'KolRetTara'
      Precision = 32
      Size = 3
    end
    object quRashodKEGNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodKEGSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quRashodKEGOstatok: TBCDField
      FieldName = 'Ostatok'
      Precision = 12
      Size = 2
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522365717600000000
    ReportOptions.LastChange = 38755.427962916670000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 56
    Top = 200
    Datasets = <
      item
        DataSet = frDBdsRashodKEG
        DataSetName = 'frDBdsRashodKEG'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 64.252010000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 11.338590000000000000
          Width = 294.803340000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034' / '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 313.700990000000000000
          Top = 11.338590000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 313.700990000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 393.071120000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 472.441250000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#182#1056#1105#1056#1169#1056#1108#1056#1109#1057#1027#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 551.811380000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#182#1056#181#1056#1029#1056#1029#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#1112' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 661.417750000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8240#1056#181#1056#1029#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#1112' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 771.024120000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1057#8218#1056#176#1057#1026#1057#8249' '#1056#1029#1056#176' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1109#1056#8470' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        Condition = 'frDBdsRashodKEG."SotrudName"'
        object Memo10: TfrxMemoView
          Left = 18.897650000000000000
          Width = 861.732840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRashodKEG."SotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        DataSet = frDBdsRashodKEG
        DataSetName = 'frDBdsRashodKEG'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodKEG."NameTara"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."Kol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."Liters"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."Summa"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."KolTara"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."KolRetTara"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEG."Ostatok"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 313.700990000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolRetTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Ostatok">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 434.645950000000000000
        Width = 1046.929810000000000000
        object Memo25: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000022000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 313.700990000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 393.071120000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 472.441250000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 551.811380000000000000
          Top = 3.779530000000022000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 661.417750000000000000
          Top = 3.779530000000022000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolRetTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 771.024120000000000000
          Top = 3.779530000000022000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Ostatok">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        Condition = 'frDBdsRashodKEG."Name"'
        object Memo32: TfrxMemoView
          Left = 18.897650000000000000
          Width = 861.732840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodKEG."Name"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 355.275820000000000000
        Width = 1046.929810000000000000
        object Memo26: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108#1057#1107':')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."KolRetTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEG."Ostatok">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frDBdsRashodKEG: TfrxDBDataset
    UserName = 'frDBdsRashodKEG'
    CloseDataSource = False
    DataSource = dsRashodKEG
    Left = 56
    Top = 144
  end
  object dsRashodKEG: TDataSource
    DataSet = quRashodKEG
    Left = 56
    Top = 88
  end
  object quRashodKEGPost: TRxQuery
    OnCalcFields = quRashodKEGPostCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  Post.Name, Tara.NameTara,'
      
        '       SUM(Rashod.Kol) Kol,SUM((Rashod.Kol -ISNULL(KolSub,0)-ISN' +
        'ULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '                                CASE Rashod.TovarTip'
      '                                 WHEN 1 THEN Rashod.PriceOut'
      '                                 WHEN 2 THEN Rashod.SurPrice'
      
        '                                 WHEN 3 THEN Rashod.PriceOutFirs' +
        't'
      '                                END) Summa,'
      '       SUM(Rashod.Kol*Tovar.Liters) Liters,'
      '       SUM(Rashod.Kol*Tovar.Weight) Weight,'
      '       (SELECT SUM(SS)'
      '        FROM'
      '       ((SELECT  Sum(RT.Kol) SS'
      '         FROM NaklR NR, RashodTara RT,  Tara T'
      '         WHERE NR.NaklNo = RT.NaklNo     and'
      '               T.TaraNo = RT.TaraNo      and'
      '               T.TaraNo = Tara.TaraNo    and'
      '               T.TipTaraNo = 3           and'
      '               NR.DateNakl>=:DateBegin   and'
      '               NR.DateNakl<=:DateEnd     and'
      '               NR.PostNo = NaklR.PostNo  and'
      '               NR.Buh <> 4)'
      '               UNION ALL'
      '        (SELECT  Sum(RT.Kol) SS'
      '         FROM NaklRasTara NR, RasTara RT, Tara T'
      '         WHERE NR.NaklNo = RT.NaklNo     and'
      '               T.TaraNo = RT.TaraNo      and'
      '               T.TipTaraNo = 3           and'
      '               T.TaraNo = Tara.TaraNo    and'
      '               NR.DateNakl>=:DateBegin   and'
      '               NR.DateNakl<=:DateEnd     and'
      '               NR.PostNo = NaklR.PostNo  )'
      '               ) AS RRR) KolTara,'
      '        (SELECT  Sum(PT.Kol)'
      '         FROM NaklP NP, PrihodTara PT,  Tara T'
      '         WHERE NP.NaklNo   = PT.NaklNo   and'
      '               T.TaraNo    = PT.TaraNo   and'
      '               T.TipTaraNo = 3           and'
      '               T.TaraNo = Tara.TaraNo      and'
      '               NP.Buh <> 4      and'
      '               NP.DateNakl >=:DateBegin  and'
      '               NP.DateNakl <=:DateEnd    and'
      
        '               NP.PostNo   = NaklR.PostNo) KolRetTara, dbo.Otato' +
        'kTaraOnPost(Tara.TaraNo,NaklR.PostNo) Ostatok'
      'from NaklR,Rashod,Tovar,Tara, TaraToTovar, Post'
      'where (NaklR.NaklNo  = Rashod.NaklNo) and'
      '      (%_where)    and  (%_Sotruds)  and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (NaklR.PostNo  = Post.PostNo) and'
      '      (Tovar.TovarNo=TaraToTovar.TovarNo)  and'
      '      (Tara.TaraNo=TaraToTovar.TaraNo)  and'
      '      (Tara.TipTaraNo = 3)  and'
      '      (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)   and'
      '       NaklR.Buh <> 4'
      
        'group by  Post.Name, Post.Name, Tara.NameTara,NaklR.PostNo, Tara' +
        '.TaraNo'
      'order by %_order'
      ''
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Post.Name, Tara.NameTara'
      end>
    Left = 224
    Top = 32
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
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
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
    object quRashodKEGPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodKEGPostNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodKEGPostKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodKEGPostSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quRashodKEGPostLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quRashodKEGPostWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quRashodKEGPostKolTara: TBCDField
      FieldName = 'KolTara'
      Precision = 32
      Size = 3
    end
    object quRashodKEGPostKolRetTara: TBCDField
      FieldName = 'KolRetTara'
      Precision = 32
      Size = 3
    end
    object quRashodKEGPostOstatok: TBCDField
      FieldName = 'Ostatok'
      Precision = 12
      Size = 2
    end
  end
  object dsRashodKEGPost: TDataSource
    DataSet = quRashodKEGPost
    Left = 224
    Top = 88
  end
  object frDBdsRashodKEGPost: TfrxDBDataset
    UserName = 'frDBdsRashodKEGPost'
    CloseDataSource = False
    DataSource = dsRashodKEGPost
    Left = 224
    Top = 144
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522365717600000000
    ReportOptions.LastChange = 38754.750594710650000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 224
    Top = 200
    Datasets = <
      item
        DataSet = frDBdsRashodKEGPost
        DataSetName = 'frDBdsRashodKEGPost'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 64.252010000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 11.338590000000000000
          Width = 294.803340000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034' / '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 313.700990000000000000
          Top = 11.338590000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 313.700990000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 393.071120000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 472.441250000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#182#1056#1105#1056#1169#1056#1108#1056#1109#1057#1027#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 551.811380000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#182#1056#181#1056#1029#1056#1029#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#1112' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 661.417750000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8240#1056#181#1056#1029#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#1112' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 771.024120000000000000
          Top = 11.338590000000000000
          Width = 109.606370000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1057#8218#1056#176#1057#1026#1057#8249' '#1056#1029#1056#176' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1109#1056#8470' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        Condition = 'frDBdsRashodKEGPost."Name"'
        object Memo10: TfrxMemoView
          Left = 18.897650000000000000
          Width = 861.732840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."Name"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = frDBdsRashodKEGPost
        DataSetName = 'frDBdsRashodKEGPost'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."NameTara"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."Kol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."Liters"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."Summa"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."KolTara"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."KolRetTara"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodKEGPost."Ostatok"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."KolTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."KolRetTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Ostatok">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 351.496290000000000000
        Width = 1046.929810000000000000
        object Memo25: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 313.700990000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 393.071120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 472.441250000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 551.811380000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."KolTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 661.417750000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."KolRetTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 771.024120000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashodKEGPost."Ostatok">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object spMovingTaraOnType: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MovingTaraOnType'
    Left = 400
    Top = 32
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
      end
      item
        DataType = ftString
        Name = '@TipTara'
        ParamType = ptInput
        Value = '(3)'
      end
      item
        DataType = ftString
        Name = '@Posts'
        ParamType = ptInput
        Value = '-1'
      end>
    object spMovingTaraOnTypeName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spMovingTaraOnTypeNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spMovingTaraOnTypeKolBegin: TBCDField
      FieldName = 'KolBegin'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeKolRash: TBCDField
      FieldName = 'KolRash'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeKolRashLitres: TBCDField
      FieldName = 'KolRashLitres'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeKolPrihLitres: TBCDField
      FieldName = 'KolPrihLitres'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeSummaRashLitres: TBCDField
      FieldName = 'SummaRashLitres'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeSummaPrihLitres: TBCDField
      FieldName = 'SummaPrihLitres'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeKolEnd: TBCDField
      FieldName = 'KolEnd'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeLimitDolg: TBCDField
      FieldName = 'LimitDolg'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeOverLimitDolg: TBCDField
      FieldName = 'OverLimitDolg'
      Precision = 32
      Size = 3
    end
    object spMovingTaraOnTypeReturnTara: TBCDField
      FieldName = 'ReturnTara'
      Precision = 32
      Size = 6
    end
    object spMovingTaraOnTypeReturnTaraPost: TBCDField
      FieldName = 'ReturnTaraPost'
      Precision = 18
      Size = 3
    end
    object spMovingTaraOnTypeReturnTaraAll: TBCDField
      FieldName = 'ReturnTaraAll'
      Precision = 18
      Size = 3
    end
  end
  object dsMovingTaraOnType: TDataSource
    DataSet = spMovingTaraOnType
    Left = 400
    Top = 88
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522365717600000000
    ReportOptions.LastChange = 38929.428977337960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 408
    Top = 208
    Datasets = <
      item
        DataSet = frxDBdsMovingTaraOnType
        DataSetName = 'frxDBdsMovingTaraOnType'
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
      VGuides.Strings = (
        '978,89827')
      object ReportTitle1: TfrxReportTitle
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 124.724490000000000000
          Width = 801.260360000000000000
          Height = 41.574830000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 86.929190000000000000
        Top = 86.929190000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 11.338590000000000000
          Width = 294.803340000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034' / '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 385.512060000000000000
          Top = 11.338590000000000000
          Width = 211.653680000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 385.512060000000000000
          Top = 56.692949999999990000
          Width = 68.031540000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109', '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 453.543600000000000000
          Top = 56.692949999999990000
          Width = 83.149660000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'. ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 313.700990000000000000
          Top = 11.338590000000000000
          Width = 71.811070000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1056#1029#1056#176' '#1056#1029#1056#176#1057#8225#1056#176#1056#187#1056#1109' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 873.071430000000000000
          Top = 11.338590000000000000
          Width = 49.133890000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1056#1112#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 922.205320000000000000
          Top = 11.338590000000000000
          Width = 56.692950000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176'-'
            #1057#8218#1056#1109#1056#1108' - '#1056#187#1056#1105#1056#1112#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 808.819420000000000000
          Top = 11.338590000000000000
          Width = 64.252010000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1056#1029#1056#176' '#1056#1108#1056#1109#1056#1029#1056#181#1057#8224' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 385.512060000000000000
          Top = 34.015770000000010000
          Width = 151.181200000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 536.693260000000000000
          Top = 34.015770000000010000
          Width = 60.472480000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176', '#1057#8364#1057#8218'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 597.165740000000000000
          Top = 11.338590000000000000
          Width = 211.653680000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 597.165740000000000000
          Top = 56.692949999999990000
          Width = 68.031540000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109', '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 665.197280000000000000
          Top = 56.692949999999990000
          Width = 83.149660000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'. ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 597.165740000000000000
          Top = 34.015770000000010000
          Width = 151.181200000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 748.346940000000000000
          Top = 34.015770000000010000
          Width = 60.472480000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176', '#1057#8364#1057#8218'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 978.898270000000000000
          Top = 11.338590000000000000
          Width = 68.031540000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#181#1057#8218#1057#1107#1057#1026#1056#1029' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBdsMovingTaraOnType."Name"'
        object Memo10: TfrxMemoView
          Left = 18.897650000000000000
          Width = 1028.032160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."Name"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBdsMovingTaraOnType
        DataSetName = 'frxDBdsMovingTaraOnType'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."NameTara"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 313.700990000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolBegin"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 536.693260000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolRash"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 748.346940000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolPrih"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 808.819420000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolEnd"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 873.071430000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."LimitDolg"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 922.205320000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."OverLimitDolg"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 385.512060000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolRashLitres"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 453.543600000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."SummaRashLitres"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 597.165740000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."KolPrihLitres"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 665.197280000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."SummaPrihLitres"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 978.898270000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."ReturnTara"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 317.480520000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 313.700990000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolBegin">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 385.512060000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolRashLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 453.543600000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."SummaRashLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 536.693260000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolRash">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 597.165740000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolPrihLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 665.197280000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."SummaPrihLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 748.346940000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolPrih">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 808.819420000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolEnd">,MasterData1)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 873.071430000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."LimitDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 922.205320000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."OverLimitDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 978.898270000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."ReturnTaraPost"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 396.850650000000000000
        Width = 1046.929810000000000000
        object Memo25: TfrxMemoView
          Left = 18.897650000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 313.700990000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolBegin">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 385.512060000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolRashLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 453.543600000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."SummaRashLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 536.693260000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolRash">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 597.165740000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolPrihLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 665.197280000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."SummaPrihLitres">,MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 748.346940000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolPrih">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 808.819420000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."KolEnd">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 873.071430000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."LimitDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 922.205320000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsMovingTaraOnType."OverLimitDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 978.898270000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsMovingTaraOnType."ReturnTaraAll"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBdsMovingTaraOnType: TfrxDBDataset
    UserName = 'frxDBdsMovingTaraOnType'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'NameTara=NameTara'
      'KolBegin=KolBegin'
      'KolRash=KolRash'
      'KolPrih=KolPrih'
      'KolRashLitres=KolRashLitres'
      'KolPrihLitres=KolPrihLitres'
      'SummaRashLitres=SummaRashLitres'
      'SummaPrihLitres=SummaPrihLitres'
      'KolEnd=KolEnd'
      'LimitDolg=LimitDolg'
      'OverLimitDolg=OverLimitDolg'
      'ReturnTara=ReturnTara'
      'ReturnTaraPost=ReturnTaraPost'
      'ReturnTaraAll=ReturnTaraAll')
    DataSource = dsMovingTaraOnType
    Left = 408
    Top = 152
  end
end
