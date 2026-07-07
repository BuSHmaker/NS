object fmViewPere: TfmViewPere
  Left = 245
  Top = 257
  Width = 831
  Height = 505
  ActiveControl = cbSklad
  Caption = #1055#1088#1086#1089#1084#1086#1090#1088' '#1087#1077#1088#1077#1091#1095#1077#1090#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 815
    Height = 38
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    object cbDatePere: TComboBox
      Left = 158
      Top = 9
      Width = 136
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = cbDatePereChange
    end
    object cbSklad: TComboBox
      Left = 15
      Top = 9
      Width = 136
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = cbSkladChange
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 38
    Width = 815
    Height = 390
    Align = alClient
    DataSource = dsPereuchet
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'VidName'
        Title.Caption = #1042#1080#1076
        Width = 129
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 370
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolOst'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1092#1072#1082#1090
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolCalc'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1088#1072#1089#1095'.'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceOut'
        Title.Caption = #1062#1077#1085#1072
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceIn'
        Title.Caption = #1062#1077#1085#1072' '#1074#1093'.'
        Width = 90
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 428
    Width = 815
    Height = 38
    Align = alBottom
    TabOrder = 2
    object bbExit: TBitBtn
      Left = 474
      Top = 8
      Width = 71
      Height = 23
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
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
    object bbPrint: TBitBtn
      Left = 75
      Top = 8
      Width = 71
      Height = 23
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
  end
  object quPereuchet: TRxQuery
    CachedUpdates = True
    AfterInsert = quPereuchetAfterInsert
    BeforePost = quPereuchetBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Pereuchet.DatePere,Pereuchet.TovarNo,Pereuchet.SkladNo,Pe' +
        'reuchet.PriceOut,'
      '       Pereuchet.PriceIn,Pereuchet.KolCalc,Pereuchet.KolOst,'
      '       Tovar.EdIzm,Tovar.VidNo,Tovar.NameTovar,VidTov.VidName,'
      '       Company.CompanyName,Tovar.CompanyNo ,'
      '       (CASE WHEN Tovar.Tip = 2 THEN Tovar.Price1'
      '           ELSE Pereuchet.PriceIn'
      '       END) PriceIn1'
      
        'from Pereuchet,Tovar left outer join VidTov  on (VidTov.VidNo=To' +
        'var.VidNo)'
      
        '                     left outer join Company on (Company.Company' +
        'No=Tovar.CompanyNo)'
      'where (DatePere=:DatePere) and'
      '      (SkladNo=:SkladNo)   and'
      '      (Tovar.TovarNo=Pereuchet.TovarNo)'
      'order by %_order'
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
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Tovar.NameTovar'
      end>
    Left = 184
    Top = 88
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatePere'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end>
    object quPereuchetDatePere: TDateTimeField
      FieldName = 'DatePere'
      Origin = 'BASE.Pereuchet.DatePere'
    end
    object quPereuchetSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.Pereuchet.SkladNo'
    end
    object quPereuchetTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quPereuchetNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 30
    end
    object quPereuchetEdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quPereuchetVidNo: TSmallintField
      FieldName = 'VidNo'
    end
    object quPereuchetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Pereuchet.PriceOut'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quPereuchetPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.Pereuchet.PriceIn'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quPereuchetKolCalc: TBCDField
      FieldName = 'KolCalc'
      Origin = 'BASE.Pereuchet.KolCalc'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object quPereuchetKolOst: TBCDField
      FieldName = 'KolOst'
      Origin = 'BASE.Pereuchet.KolOst'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object quPereuchetVidName: TStringField
      FieldName = 'VidName'
      Origin = 'BASE.VidTov.VidName'
      FixedChar = True
      Size = 30
    end
    object quPereuchetCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPereuchetCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quPereuchetPriceIn1: TBCDField
      FieldName = 'PriceIn1'
      Precision = 18
      Size = 6
    end
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update Pereuchet'
      'set'
      '  PriceOut = :PriceOut,'
      '  PriceIn = :PriceIn,'
      '  KolCalc = :KolCalc,'
      '  KolOst = :KolOst'
      'where'
      '  DatePere = :OLD_DatePere and'
      '  TovarNo = :OLD_TovarNo and'
      '  SkladNo = :OLD_SkladNo')
    InsertSQL.Strings = (
      'insert into Pereuchet'
      '  (PriceOut, PriceIn, KolCalc, KolOst)'
      'values'
      '  (:PriceOut, :PriceIn, :KolCalc, :KolOst)')
    DeleteSQL.Strings = (
      'delete from Pereuchet'
      'where'
      '  DatePere = :OLD_DatePere and'
      '  TovarNo = :OLD_TovarNo and'
      '  SkladNo = :OLD_SkladNo')
    Left = 184
    Top = 144
  end
  object dsPereuchet: TDataSource
    DataSet = quPereuchet
    Left = 184
    Top = 200
  end
  object quDatePere: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DatePere'
      'from Pereuchet'
      'where SkladNo=:SkladNo'
      'group by DatePere'
      'order by DatePere ')
    Left = 88
    Top = 96
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'SkladNo'
        ParamType = ptUnknown
      end>
    object quDatePereDatePere: TDateTimeField
      FieldName = 'DatePere'
      Origin = 'BASE.Pereuchet.DatePere'
    end
  end
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 38727.506039583300000000
    ReportOptions.LastChange = 38743.446126527780000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnBeforePrint = frxReport1BeginDoc
    OnGetValue = frxReport1GetValue
    Left = 392
    Top = 208
    Datasets = <
      item
        DataSet = frxDBPereuchet
        DataSetName = 'frxDBPereuchet'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      VGuides.Strings = (
        '566,9295')
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 3.779530000000001000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#1027#1057#8218' '#1074#8222#8211'[PAGE#]')
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559370000000000000
          Top = 3.779530000000001000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1030#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1056#187#1056#1105#1057#1027#1057#8218' '#1056#1108' '#1057#8222#1056#1109#1057#1026#1056#1112#1056#181' '#1074#8222#8211' '#1056#1105#1056#1029#1056#1030'.-3')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 30.236240000000000000
          Width = 687.874460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 79.370130000000000000
        Top = 98.267780000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#1027#1057#8218' '#1074#8222#8211'[PAGE#]')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 26.456710000000000000
          Width = 30.236240000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 26.456710000000000000
          Width = 188.976500000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 219.212740000000000000
          Top = 26.456710000000000000
          Width = 41.311141860465100000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#1105#1056#183#1056#1112'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 260.523881860000000000
          Top = 26.456710000000000000
          Width = 56.956638140000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 317.480520000000000000
          Top = 26.456710000000000000
          Width = 125.245804480000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 317.480520000000000000
          Top = 60.472480000000000000
          Width = 64.094759098965610000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 381.575279100000000000
          Top = 60.472480000000000000
          Width = 61.151045380000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 442.726324480000000000
          Top = 26.456710000000000000
          Width = 124.203175520000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230'. '#1057#1107#1057#8225#1056#181#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 442.726324480000000000
          Top = 60.472480000000000000
          Width = 61.544693170000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 504.271017650000000000
          Top = 60.472480000000000000
          Width = 62.658482350000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 26.456710000000000000
          Width = 94.488250000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 60.472480000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 616.063390000000000000
          Top = 60.472480000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 60.472480000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 710.551640000000000000
          Top = 60.472480000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        DataSet = frxDBPereuchet
        DataSetName = 'frxDBPereuchet'
        RowCount = 0
        Stretched = True
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPereuchet."NameTovar"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 219.212740000000000000
          Width = 41.311141860465100000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPereuchet."EdIzm"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 260.523881860000000000
          Width = 56.956638140000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPereuchet."PriceIn1"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 317.480520000000000000
          Width = 64.094759100000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPereuchet."KolOst"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 381.575279100000000000
          Width = 61.151045380000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBPereuchet."KolOst">*<frxDBPereuchet."PriceIn">]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 442.726324480000000000
          Width = 61.544693170000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPereuchet."KolCalc"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 504.271017650000000000
          Width = 62.658482350000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBPereuchet."KolCalc">*<frxDBPereuchet."PriceIn">]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBPereuchet."KolOst">><frxDBPereuchet."KolCalc">,<frxDB' +
              'Pereuchet."KolOst">-<frxDBPereuchet."KolCalc">,0)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 616.063390000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBPereuchet."KolOst">><frxDBPereuchet."KolCalc">,(<frxD' +
              'BPereuchet."KolOst">-<frxDBPereuchet."KolCalc">)*<frxDBPereuchet' +
              '."PriceIn">,0)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBPereuchet."KolCalc">>=<frxDBPereuchet."KolOst">,<frxD' +
              'BPereuchet."KolCalc">-<frxDBPereuchet."KolOst">,0)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 710.551640000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBPereuchet."KolCalc">>=<frxDBPereuchet."KolOst">,(<frx' +
              'DBPereuchet."KolCalc">-<frxDBPereuchet."KolOst">)*<frxDBPereuche' +
              't."PriceIn">,0)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 752.126470000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = RUSSIAN_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            '[mmm]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 241.889920000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 230.551330000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 49.133890000000010000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181':')
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 71.811069999999970000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026#1057#1027#1056#1108#1056#1109#1056#1110#1056#1109' '#1057#1107#1057#8225#1056#181#1057#8218#1056#176':')
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 49.133890000000000000
          Top = 102.047310000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1056#181#1056#1169#1056#176#1057#8218#1056#181#1056#187#1057#1034' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'_______________________' +
              '_____')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 49.133890000000000000
          Top = 124.724490000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#167#1056#187#1056#181#1056#1029#1057#8249' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'____________________________')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 143.622140000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 166.299320000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 188.976500000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaIzl]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaNed]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 317.480520000000000000
          Width = 125.245804480000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBPereuchet."KolCalc">*<frxDBPereuchet."PriceIn">,Maste' +
              'rData1)]')
        end
        object SysMemo2: TfrxSysMemoView
          AllowVectorExport = True
          Left = 442.726324480000000000
          Width = 124.203175520000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBPereuchet."KolOst">*<frxDBPereuchet."PriceIn">,Master' +
              'Data1)]')
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 26.456709999999990000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1056#1111#1056#1105#1057#1027#1056#1105':')
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 211.653679999999900000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8 = (
            
              #1056#1114#1056#176#1057#8218#1056#181#1057#1026#1056#1105#1056#176#1056#187#1057#1034#1056#1029#1056#1109' '#1056#1109#1057#8218#1056#1030#1056#181#1057#8218#1057#1027#1057#8218#1056#1030#1056#181#1056#1029#1056#1029#1056#1109#1056#181' '#1056#187#1056#1105#1057#8224#1056#1109'______' +
              '__________________')
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 230.551330000000000000
          Top = 71.811069999999970000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = []
          Memo.UTF8 = (
            '[SummaCalcStr]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 158.740260000000000000
          Top = 49.133890000000010000
          Width = 544.252320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = []
          Memo.UTF8 = (
            '[SummaOstStr]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBPereuchet: TfrxDBDataset
    UserName = 'frxDBPereuchet'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quPereuchet
    BCDToCurrency = False
    Left = 392
    Top = 264
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 320
    Top = 144
  end
end
