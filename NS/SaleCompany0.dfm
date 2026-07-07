object fmSaleCompany: TfmSaleCompany
  Left = 651
  Top = 160
  Width = 640
  Height = 403
  Caption = #1055#1088#1086#1076#1072#1078#1080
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
  object Panel1: TPanel
    Left = 0
    Top = 323
    Width = 624
    Height = 41
    Align = alBottom
    TabOrder = 0
    object bbExit: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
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
      Left = 328
      Top = 8
      Width = 75
      Height = 25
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 105
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 1
    object Label1: TLabel
      Left = 384
      Top = 8
      Width = 82
      Height = 13
      Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080':'
    end
    object Label2: TLabel
      Left = 16
      Top = 8
      Width = 41
      Height = 13
      Caption = #1055#1077#1088#1080#1086#1076':'
    end
    object Label3: TLabel
      Left = 128
      Top = 8
      Width = 64
      Height = 13
      Caption = #1052#1077#1085#1077#1076#1078#1077#1088#1099':'
    end
    object Label6: TLabel
      Left = 16
      Top = 24
      Width = 32
      Height = 13
      Caption = 'Label6'
    end
    object ListBox1: TListBox
      Left = 472
      Top = 8
      Width = 169
      Height = 89
      Color = clBtnFace
      ItemHeight = 13
      TabOrder = 0
    end
    object ListBox2: TListBox
      Left = 192
      Top = 8
      Width = 169
      Height = 89
      Color = clBtnFace
      ItemHeight = 13
      TabOrder = 1
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 105
    Width = 624
    Height = 218
    Align = alClient
    DataSource = dsSaleCompany
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaCompany'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Liters'
        Title.Caption = #1051#1080#1090#1088#1086#1074
        Width = 42
        Visible = True
      end>
  end
  object dsSaleCompany: TDataSource
    DataSet = quSaleCompany
    Left = 184
    Top = 168
  end
  object quSaleCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT NaklR.NaklNo,NaklR.Nom,NaklR.Summa,NaklR.DateNakl,Post.Na' +
        'me,AddressPost.Address,'
      
        '       convert(decimal(18,2),Sum((Rashod.Kol-ISNULL(KolSub,0)-IS' +
        'NULL(KolBreak,0)+ISNULL(KolAdd,0))* case Rashod.TovarTip'
      
        '                                                                ' +
        'when 1 then  Rashod.PriceOut'
      
        '                                                                ' +
        'when 2 then  Rashod.SurPrice'
      
        '                                                                ' +
        'when 3 then  Rashod.PriceOutFirst end )) SummaCompany,'
      
        '       convert(decimal(18,2),Sum(Rashod.Kol-ISNULL(KolSub,0)-ISN' +
        'ULL(KolBreak,0)+ISNULL(KolAdd,0))) Kol,'
      
        '       convert(decimal(18,2),Sum((Rashod.Kol - ISNULL(Rashod.Kol' +
        'Break,0)-ISNULL(Rashod.KolSub,0)+ ISNULL(Rashod.KolAdd,0))*Tovar' +
        '.Liters)) Liters,'
      '       Sotrud.SotrudName,'
      '       NaklR.SotrudNo'
      'FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      'WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)      and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklR.PostNo=AddressPost.PostNo)  and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.SotrudNo in %Sotruds)    and'
      '      (NaklR.VidNaklNo in %VidNakl)   and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (Tovar.CompanyNo in %Companyes) and'
      '      (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '      (NaklR.Buh<>4) and'
      '      %_where'
      
        'GROUP BY NaklR.NaklNo,NaklR.Nom,NaklR.Summa,NaklR.DateNakl,Post.' +
        'Name,AddressPost.Address,NaklR.SotrudNo,Sotrud.SotrudName'
      
        'Having   Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rasho' +
        'd.KolSub,0)+ ISNULL(Rashod.KolAdd,0)) <> 0'
      'ORDER BY %_order'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(4,5)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end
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
        Value = 'NaklR.DateNakl,Post.Name'
      end>
    Left = 184
    Top = 120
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
    object quSaleCompanyNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quSaleCompanyNom: TIntegerField
      FieldName = 'Nom'
    end
    object quSaleCompanySumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quSaleCompanyDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quSaleCompanyName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quSaleCompanySummaCompany: TBCDField
      FieldName = 'SummaCompany'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quSaleCompanyKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 2
    end
    object quSaleCompanyLiters: TBCDField
      FieldName = 'Liters'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quSaleCompanySotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSaleCompanySotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quSaleCompanyKolPoint: TBCDField
      FieldKind = fkLookup
      FieldName = 'KolPoint'
      LookupDataSet = quKolPoint
      LookupKeyFields = 'SotrudNo'
      LookupResultField = 'KolPoint'
      KeyFields = 'SotrudNo'
      Lookup = True
    end
    object quSaleCompanyAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object quCompanyes: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyName'
      'from Company'
      'where CompanyNo in %Companyes'
      'order by CompanyName'
      ' '
      ' ')
    Macros = <
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 456
    Top = 96
    object quCompanyesCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object quSotruds: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudName'
      'from Sotrud'
      'where SotrudNo in %Sotruds')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 560
    Top = 160
    object quSotrudsSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object quKolPoint: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT  Count(*) KolPoint, SotrudNo'
      'from'
      '(SELECT  Post.Name, AddressPost.Address,  NaklR.SotrudNo'
      ' FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      ' WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '       (NaklR.DateNakl<=:DateEnd)      and'
      '       (NaklR.PostNo=Post.PostNo) and'
      '       (NaklR.PostNo=AddressPost.PostNo)  and'
      '       (NaklR.AddressNo=AddressPost.AddressNo) and'
      '       (NaklR.SotrudNo in %Sotruds)    and'
      '       (NaklR.VidNaklNo in %VidNakl)   and'
      '       (NaklR.NaklNo=Rashod.NaklNo)    and'
      '       (Rashod.TovarNo=Tovar.TovarNo)  and'
      '       (Tovar.CompanyNo in  %Companyes) and'
      '       (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '       (NaklR.Buh<>4)'
      ' GROUP BY   Post.Name, AddressPost.Address,  NaklR.SotrudNo'
      
        ' Having   Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rash' +
        'od.KolSub,0)+ ISNULL(Rashod.KolAdd,0)) <> 0'
      ') as DDD'
      ''
      'group by SotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 464
    Top = 168
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2007'
      end>
    object quKolPointKolPoint: TIntegerField
      FieldName = 'KolPoint'
    end
    object quKolPointSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
  end
  object quAllKolPoint: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT  Count(*) KolPoint'
      'from'
      '(SELECT  Post.Name, AddressPost.Address'
      ' FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      ' WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)      and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklR.PostNo=AddressPost.PostNo)  and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.SotrudNo in %Sotruds)    and'
      '      (NaklR.VidNaklNo in %VidNakl)   and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (Tovar.CompanyNo in  %Companyes) and'
      '      (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '      (NaklR.Buh<>4)'
      'GROUP BY   Post.Name, AddressPost.Address'
      
        'Having   Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rasho' +
        'd.KolSub,0)+ ISNULL(Rashod.KolAdd,0)) <> 0'
      ''
      ') as DDD'
      ''
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 104
    Top = 184
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2007'
      end>
  end
  object QSaleCompany_report3: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Post.Name,AddressPost.Address, Sotrud.SotrudName,Sotrud.S' +
        'otrudNo '
      'FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      'WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)      and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklR.PostNo=AddressPost.PostNo)  and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.SotrudNo in %Sotruds)    and'
      '      (NaklR.VidNaklNo in %VidNakl)   and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (Tovar.CompanyNo in %Companyes) and'
      '      (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '      (NaklR.Buh<>4)'
      
        'GROUP BY Post.Name,AddressPost.Address, Sotrud.SotrudName,Sotrud' +
        '.SotrudNo'
      
        'Having   Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rasho' +
        'd.KolSub,0)+ ISNULL(Rashod.KolAdd,0)) <> 0'
      'ORDER by Sotrud.SotrudName'
      '--Post.Name,AddressPost.Address,   ,Sotrud.SotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 400
    Top = 208
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2007'
      end>
    object QSaleCompany_report3Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object QSaleCompany_report3Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object QSaleCompany_report3SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object QSaleCompany_report3SotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object QSaleCompany_report3KolPoint: TIntegerField
      FieldKind = fkLookup
      FieldName = 'KolPoint'
      LookupDataSet = quKolPoint
      LookupKeyFields = 'SotrudNo'
      LookupResultField = 'KolPoint'
      KeyFields = 'SotrudNo'
      Lookup = True
    end
  end
  object frxDBDSaleCompany: TfrxDBDataset
    UserName = 'frxDBDSaleCompany'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NaklNo=NaklNo'
      'Nom=Nom'
      'Summa=Summa'
      'DateNakl=DateNakl'
      'Name=Name'
      'SummaCompany=SummaCompany'
      'Kol=Kol'
      'Liters=Liters'
      'SotrudName=SotrudName'
      'SotrudNo=SotrudNo'
      'KolPoint=KolPoint'
      'Address=Address')
    DataSource = dsSaleCompany
    BCDToCurrency = False
    Left = 32
    Top = 208
  end
  object frxDBDataset2_Rep2: TfrxDBDataset
    UserName = 'frxDBDataset2_Rep2'
    CloseDataSource = False
    DataSet = QSaleCompany_report3
    BCDToCurrency = False
    Left = 40
    Top = 248
  end
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 38727.514698796300000000
    ReportOptions.LastChange = 40675.714594363420000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 288
    Top = 232
    Datasets = <
      item
        DataSet = frxDBDSaleCompany
        DataSetName = 'frxDBDSaleCompany'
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
      Frame.Typ = []
      MirrorMode = []
      VGuides.Strings = (
        '56,69295'
        '136,06308'
        '219,21274'
        '419,52783'
        '525,35467'
        '623,62245'
        '7,55906'
        '721,89023')
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 536.693260000000000000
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
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 30.236240000000000000
          Width = 1016.693570000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034'('#1056#1105')  [CompanyNames]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1116#1056#176#1056#1108#1056#187'.')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 219.212740000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000100000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDSaleCompany
        DataSetName = 'frxDBDSaleCompany'
        RowCount = 0
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'NaklNo'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSaleCompany."NaklNo"]')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'DateNakl'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSaleCompany."DateNakl"]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 219.212740000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'Name'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSaleCompany."Name"]')
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'SummaCompany'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSaleCompany."SummaCompany"]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000100000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSaleCompany."Kol"]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          DataField = 'Address'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSaleCompany."Address"]')
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSaleCompany."Liters"]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        Condition = '<frxDBDSaleCompany."SotrudName">'
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 1039.370750000000000000
          Height = 18.897650000000000000
          DataField = 'SotrudName'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSaleCompany."SotrudName"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'KolPoint'
          DataSet = frxDBDSaleCompany
          DataSetName = 'frxDBDSaleCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = []
          Memo.UTF8 = (
            '[frxDBDSaleCompany."KolPoint"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 336.378170000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."SummaCompany">,MasterData2)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000100000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 411.968770000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."Liters">,MasterData2)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        Frame.Typ = []
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        Condition = '<frxDBDSaleCompany."Name">'
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 294.803340000000000000
        Width = 1046.929810000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 411.968770000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."SummaCompany">,MasterData2)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000100000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."Liters">,MasterData2)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 415.748300000000000000
        Width = 1046.929810000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolPointSummary]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 362.834880000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."SummaCompany">,MasterData2)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000100000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDSaleCompany."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 98.267780000000000000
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
            '[SUM(<frxDBDSaleCompany."Liters">,MasterData2)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBData1: TfrxDBDataset
    UserName = 'frxDBData1'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 224
    Top = 232
  end
  object quWork: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT NaklR.NaklNo,NaklR.Nom,NaklR.Summa,NaklR.DateNakl,Post.Na' +
        'me,AddressPost.Address,'
      
        '       convert(decimal(18,2),Sum((Rashod.Kol-ISNULL(KolSub,0)-IS' +
        'NULL(KolBreak,0)+ISNULL(KolAdd,0))* case Rashod.TovarTip'
      
        '                                                                ' +
        'when 1 then  Rashod.PriceOut'
      
        '                                                                ' +
        'when 2 then  Rashod.SurPrice'
      
        '                                                                ' +
        'when 3 then  Rashod.PriceOutFirst end )) SummaCompany,'
      
        '       convert(decimal(18,2),Sum(Rashod.Kol-ISNULL(KolSub,0)-ISN' +
        'ULL(KolBreak,0)+ISNULL(KolAdd,0))) Kol,'
      
        '       convert(decimal(18,2),Sum((Rashod.Kol - ISNULL(Rashod.Kol' +
        'Break,0)-ISNULL(Rashod.KolSub,0)+ ISNULL(Rashod.KolAdd,0))*Tovar' +
        '.Liters)) Liters,'
      '       Sotrud.SotrudName,'
      '       NaklR.SotrudNo'
      'FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      'WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)      and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklR.PostNo=AddressPost.PostNo)  and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.SotrudNo in %Sotruds)    and'
      '      (NaklR.VidNaklNo in %VidNakl)   and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (Tovar.CompanyNo in %Companyes) and'
      '      (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '      (NaklR.Buh<>4) and'
      '      %_where'
      
        'GROUP BY NaklR.NaklNo,NaklR.Nom,NaklR.Summa,NaklR.DateNakl,Post.' +
        'Name,AddressPost.Address,NaklR.SotrudNo,Sotrud.SotrudName'
      
        'Having   Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rasho' +
        'd.KolSub,0)+ ISNULL(Rashod.KolAdd,0)) <> 0'
      'ORDER BY %_order')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '0=0'
      end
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
        Value = '0=0'
      end>
    Left = 312
    Top = 152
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
  end
end
