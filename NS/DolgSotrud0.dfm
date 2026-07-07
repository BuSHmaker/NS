object fmDolgSotrud0: TfmDolgSotrud0
  Left = 192
  Top = 135
  BorderStyle = bsSingle
  Caption = #1044#1086#1083#1075#1080
  ClientHeight = 530
  ClientWidth = 769
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 769
    Height = 502
    Align = alClient
    AllowedSelections = []
    DataSource = dsSelectInGrid
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    ReadOnly = True
    SumList.Active = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = acShowNaklRExecute
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        Alignment = taLeftJustify
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1044#1072#1090#1072
        Title.TitleButton = True
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'DateOpl'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1044#1072#1090#1072' '#1086#1087#1083#1072#1090#1099
        Title.TitleButton = True
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'BuhName'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1058#1080#1087
        Title.TitleButton = True
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Title.TitleButton = True
        Width = 200
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'SummaAll'
        Footer.FieldName = 'SummaAll'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 60
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'SummaDolg'
        Footer.FieldName = 'SummaDolg'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1044#1086#1083#1075
        Title.TitleButton = True
        Width = 60
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'SummaRetTara'
        Footer.FieldName = 'SummaRetTara'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1042#1086#1079#1074#1088#1072#1090#1099
        Title.TitleButton = True
        Width = 60
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'SummaPivo'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1057#1087#1077#1094
        Width = 60
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'CountKegDolg'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1050#1077#1075
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'Delta'
        Footers = <>
        Title.Alignment = taCenter
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 250
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 769
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 765
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 752
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object CEdit: TComboEdit
        Left = 0
        Top = 0
        Width = 289
        Height = 22
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        GlyphKind = gkEllipsis
        NumGlyphs = 1
        ParentFont = False
        TabOrder = 0
        OnButtonClick = CEditButtonClick
      end
      object ToolButton5: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 297
        Top = 0
        Action = acRun
      end
      object ToolButton2: TToolButton
        Left = 320
        Top = 0
        Hint = #1055#1077#1095#1072#1090#1100
        Caption = #1055#1077#1095#1072#1090#1100
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton3: TToolButton
        Left = 356
        Top = 0
        Action = acSetup
      end
      object ToolButton4: TToolButton
        Left = 379
        Top = 0
        Action = acExit
      end
    end
  end
  object dsSelectInGrid: TDataSource
    DataSet = QSelectInGrid
    Left = 336
    Top = 208
  end
  object QSelectInGrid: TRxQuery
    OnCalcFields = QSelectInGridCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.Summa,NaklR.SummaDolg,NaklR.DateNakl,'
      '       Buh,NaklR.DateOpl,Post.Name,TipNakl.TipName BuhName,'
      
        '       Service.ServiceName,NaklR.Ask,NaklR.SummaBonus,NaklR.Summ' +
        'aSurPrice,'
      '       NaklR.AddressNo,   AddressPost.Address,'
      '       case'
      
        '        when /*(RealDateOpl is null)  and */(DateOpl>=floor(conv' +
        'ert(float,GetDate())) ) then convert(VarChar(5),(convert(int,Dat' +
        'eOpl-floor(convert(float,GetDate())))))'
      
        ' --       when RealDateOpl<=DateOpl then convert(VarChar(5),conv' +
        'ert(int,DateOpl-RealDateOpl))'
      '       else'
      '        convert(VarChar(5),'#39':-('#39')'
      '       end as Delta,'
      '       case'
      
        '        WHEN NaklR.ColnPrice in (0,1,2,6)  then CONVERT(VarChar(' +
        '15),'#39#1042#1085#1077#1096#1085#1103#1103#39')'
      
        '        WHEN NaklR.ColnPrice in (4)        then CONVERT(VarChar(' +
        '15),'#39'VIP'#39')'
      
        '        WHEN NaklR.ColnPrice in (3,5)      then CONVERT(VarChar(' +
        '15),'#39#1054#1055#1058#39')'
      '       end GroupByName,'
      '       NaklR.SummaTara,NaklR.NaklNo,'
      '       NaklR.SummaSaleTara,'
      '       NaklR.SummaRetTara'
      'from  NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           join AddressPost on (NaklR.AddressNo = AddressPost.Ad' +
        'dressNo and Post.PostNo = AddressPost.PostNo)'
      '           join TipNakl on (NaklR.Buh=TipNakl.TipNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      'where (NaklR.SotrudNo=:SotrudNo) and'
      '      (SummaDolg>0)              and'
      '      (NaklR.ToArh=0)            and'
      '      ( '
      
        '         EXISTS (select * from Rashod where Rashod.NaklNo = Nakl' +
        'R.NaklNo) or'
      '         EXISTS (select * from RashodTara, Tara '
      '                      where RashodTara.NaklNo = NaklR.NaklNo'
      '                          and RashodTara.TaraNo = Tara.TaraNo '
      '                          and ISNULL(Tara.TipTaraNo,0) <> 3'
      '                     )'
      '       )   '
      '     and  %_where'
      'order by %_order'
      ''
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
        Value = ' NaklR.DateNakl,Post.Name'
      end>
    Left = 336
    Top = 144
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '27'
      end>
    object QSelectInGridSummaAll: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaAll'
      currency = False
      Calculated = True
    end
    object QSelectInGridNom: TIntegerField
      FieldName = 'Nom'
    end
    object QSelectInGridSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object QSelectInGridSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object QSelectInGridDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object QSelectInGridBuh: TSmallintField
      FieldName = 'Buh'
    end
    object QSelectInGridDateOpl: TDateTimeField
      FieldName = 'DateOpl'
    end
    object QSelectInGridName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object QSelectInGridBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 6
    end
    object QSelectInGridServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object QSelectInGridAsk: TBooleanField
      FieldName = 'Ask'
    end
    object QSelectInGridSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      Precision = 18
      Size = 2
    end
    object QSelectInGridSummaSurPrice: TBCDField
      FieldName = 'SummaSurPrice'
      Precision = 18
      Size = 2
    end
    object QSelectInGridAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object QSelectInGridDelta: TStringField
      FieldName = 'Delta'
      FixedChar = True
      Size = 5
    end
    object QSelectInGridGroupByName: TStringField
      FieldName = 'GroupByName'
      FixedChar = True
      Size = 15
    end
    object QSelectInGridSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object QSelectInGridNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object QSelectInGridSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object QSelectInGridSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
    end
    object QSelectInGridSummaPivo: TCurrencyField
      FieldKind = fkLookup
      FieldName = 'SummaPivo'
      LookupDataSet = QSumPivo
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'Summa'
      KeyFields = 'NaklNo'
      currency = False
      Lookup = True
    end
    object QSelectInGridCountKegDolg: TCurrencyField
      FieldKind = fkLookup
      FieldName = 'CountKegDolg'
      LookupDataSet = quDolgKEG
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'CountKEGDolg'
      KeyFields = 'NaklNo'
      currency = False
      Lookup = True
    end
    object QSelectInGridSummaTaraCalc: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaTaraCalc'
      currency = False
      Calculated = True
    end
    object QSelectInGridIsVodka: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'IsVodka'
      Calculated = True
    end
    object QSelectInGridAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object QSumPivo: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,SUM(Rashod.Kol*PriceOut) Summa'
      'from NaklR,Rashod,Tovar,VidTov'
      'where NaklR.SotrudNo=:SotrudNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.ToArh=0              and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Tovar.VidNo=VidTov.VidNo   and'
      '      Tovar.CompanyNo in %CompanyNo'
      'group by NaklR.NaklNo ')
    Macros = <
      item
        DataType = ftString
        Name = 'CompanyNo'
        ParamType = ptInput
        Value = '(100,1222, 233)'
      end>
    Left = 528
    Top = 160
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = 27
      end>
    object QSumPivoNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object QSumPivoSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858703700000000
    ReportOptions.LastChange = 41934.749182615740000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 112
    Top = 264
    Datasets = <
      item
        DataSet = frxDBDolgSotrudNew
        DataSetName = 'frxDBDolgSotrudNew'
      end
      item
        DataSet = frxDBDSotrudNew
        DataSetName = 'frxDBDSotrudNew'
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
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 34.015770000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110#1056#1105' '#1056#1111#1056#1109' '#1056#1112#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026#1056#176#1056#1112' '#1056#1029#1056#176' [DATE]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 34.015770000000000000
          Top = 22.677180000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[SotrudName]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 90.708720000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 18.897650000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Width = 49.133890000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 71.811070000000000000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 132.283550000000000000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 204.094620000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 257.008040000000000000
          Width = 143.622140000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 680.315400000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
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
        object Memo10: TfrxMemoView
          Left = 733.228820000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 786.142240000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026'. '#1057#8218#1056#176#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 839.055660000000000000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1056#181#1057#8224)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 899.528140000000000000
          Width = 49.133890000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#8226#1056#8220)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 948.662030000000000000
          Width = 30.236240000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1109#1057#1027#1057#8218'. '#1056#1169#1056#1029#1056#181#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 978.898270000000000000
          Width = 18.897650000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 400.630180000000000000
          Width = 279.685220000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDolgSotrudNew
        DataSetName = 'frxDBDolgSotrudNew'
        RowCount = 0
        Stretched = True
        object Memo16: TfrxMemoView
          Left = 3.779530000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'AddressNo'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."AddressNo"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          Left = 22.677180000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Nom'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."Nom"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo18: TfrxMemoView
          Left = 71.811070000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DateNakl'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."DateNakl"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          Left = 132.283550000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DateOpl'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."DateOpl"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          Left = 204.094620000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'BuhName'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."BuhName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo21: TfrxMemoView
          Left = 257.008040000000000000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Name'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."Name"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 680.315400000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaAll'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."SummaAll"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo23: TfrxMemoView
          Left = 733.228820000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaDolg'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."SummaDolg"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo24: TfrxMemoView
          Left = 786.142240000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaRetTara'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."SummaRetTara"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo25: TfrxMemoView
          Left = 839.055660000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaPivo'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."SummaPivo"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo26: TfrxMemoView
          Left = 899.528140000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'CountKegDolg'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."CountKegDolg"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo27: TfrxMemoView
          Left = 948.662030000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Delta'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."Delta"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          Left = 978.898270000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[NameAsk]')
          ParentFont = False
          WordWrap = False
        end
        object Memo37: TfrxMemoView
          Left = 400.630180000000000000
          Width = 279.685220000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Address'
          DataSet = frxDBDolgSotrudNew
          DataSetName = 'frxDBDolgSotrudNew'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgSotrudNew."Address"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 86.929190000000000000
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Left = 294.803340000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 294.803340000000000000
          Top = 15.118119999999980000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176':')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 294.803340000000000000
          Top = 34.015769999999970000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '10%=')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 389.291590000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgSotrudNew."SummaAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 389.291590000000000000
          Top = 15.118119999999980000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumDelta]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 389.291590000000000000
          Top = 34.015769999999970000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[<SUM(<frxDBDolgSotrudNew."SummaDolg">,MasterData1)>*0.1]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 22.677180000000000000
          Top = 52.913419999999970000
          Width = 423.307360000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 453.543600000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgSotrudNew."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 506.457020000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgSotrudNew."SummaRetTara">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 616.063390000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgSotrudNew."CountKEGDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 559.370440000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgSotrudNew."SummaPivo">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDolgSotrudNew: TfrxDBDataset
    UserName = 'frxDBDolgSotrudNew'
    CloseDataSource = False
    DataSet = QSelectInGrid
    Left = 224
    Top = 296
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 432
    Top = 200
    object acRun: TAction
      Caption = #1044#1086#1083#1075
      Hint = #1057#1092#1086#1088#1084#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 1
      OnExecute = acRunExecute
    end
    object acSetup: TAction
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1072
      Hint = #1053#1072#1089#1090#1088#1086#1081#1082#1072
      ImageIndex = 6
      OnExecute = acSetupExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acShowNaklR: TAction
      Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1085#1072#1082#1083#1072#1076#1085#1091#1102
      OnExecute = acShowNaklRExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 432
    Top = 96
    object N1: TMenuItem
      Action = acShowNaklR
    end
  end
  object quPrevMonthRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklR.SotrudNo,Sum(Rashod.Kol*'
      '                     case Rashod.TovarTip'
      '                      when 1 then Rashod.PriceOut'
      '                      when 2 then Rashod.SurPrice'
      '                      when 3 then Rashod.PriceOutFirst'
      '                     end ) Summa,'
      '      NaklR.Buh'
      'FROM NaklR,Rashod'
      'WHERE (NaklR.DateNakl>=:DateBegin)   and'
      '      (NaklR.DateNakl<=:DateEnd)     and'
      '      (NaklR.NaklNo=Rashod.NaklNo)'
      'GROUP BY NaklR.SotrudNo,NaklR.Buh'
      ' ')
    Macros = <>
    Left = 384
    Top = 288
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '12.12.2006'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '12.12.2006'
      end>
    object quPrevMonthRashodSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quPrevMonthRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrevMonthRashodBuh: TSmallintField
      FieldName = 'Buh'
    end
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudName'
      'from Sotrud'
      'where SotrudNo=:SotrudNo')
    Macros = <>
    Left = 184
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object quTobaco: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,SUM(Rashod.Kol*PriceOut) Summa'
      'from NaklR,Rashod,Tovar,VidTov'
      'where NaklR.SotrudNo=:SotrudNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.ToArh=0              and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Tovar.VidNo=VidTov.VidNo   and'
      '      VidTov.VidName like '#39#1057#1080#1075#1072#1088'%'#39
      'group by NaklR.NaklNo'
      ' ')
    Macros = <>
    Left = 248
    Top = 392
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quTobacoNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quTobacoSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object quDolgKEG: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklNo, Sum(CountKEGDolg) CountKEGDolg'
      'FROM'
      
        '(SELECT NaklR.NaklNo, Sum(RashodTara.Kol-ISNULL(KolSub,0)-ISNULL' +
        '(KolBreak,0)+ISNULL(KolAdd,0)) CountKEGDolg'
      'FROM NaklR, RashodTara, Tara'
      'WHERE NaklR.NaklNo =  RashodTara.NaklNo   AND'
      '      RashodTara.TaraNo = Tara.TaraNo     AND'
      '      Tara.TipTaraNo = 3                 AND'
      '      NaklR.SummaDolg > 0                 AND'
      '      NaklR.SotrudNo = :SotrudNo'
      'GROUP BY NaklR.NaklNo'
      'UNION ALL'
      'SELECT NaklR.NaklNo, -(FLOOR(Sum(NaklPToNaklR.Summa)/'
      '                       (SELECT Max(PrihodTara.Price)'
      '                        FROM PrihodTara, Tara'
      
        '                        WHERE NaklPToNaklR.NaklP_NaklNo =  Priho' +
        'dTara.NaklNo AND'
      
        '                              PrihodTara.TaraNo = Tara.TaraNo   ' +
        '             AND'
      
        '                              Tara.TipTaraNo = 3                ' +
        '          ))) CountKEGDolg'
      'FROM NaklR, NaklPToNaklR'
      'WHERE NaklR.NaklNo =  NaklPToNaklR.NaklR_NaklNo   AND'
      '      NaklR.SummaDolg > 0                         AND'
      '      NaklR.SotrudNo = :SotrudNo'
      'GROUP BY NaklR.NaklNo, NaklPToNaklR.NaklP_NaklNo) TTT'
      'GROUP BY NaklNo'
      'HAVING Sum(CountKEGDolg) > 0')
    Macros = <>
    Left = 600
    Top = 272
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quDolgKEGNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quDolgKEGCountKEGDolg: TBCDField
      FieldName = 'CountKEGDolg'
      Precision = 32
      Size = 0
    end
  end
  object frxDBDSotrudNew: TfrxDBDataset
    UserName = 'frxDBDSotrudNew'
    CloseDataSource = False
    DataSet = quSotrud
    Left = 480
    Top = 344
  end
  object PopupMenu2: TPopupMenu
    Left = 296
    Top = 88
    object N2: TMenuItem
      Caption = #1041#1077#1079' '#1072#1076#1088#1077#1089#1072
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #1057' '#1072#1076#1088#1077#1089#1086#1084
      OnClick = N3Click
    end
  end
end
