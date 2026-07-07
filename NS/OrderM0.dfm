object fmOrderM: TfmOrderM
  Left = 827
  Top = 228
  Width = 800
  Height = 463
  Caption = #1057#1095#1077#1090#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Label9: TLabel
    Left = 99
    Top = 11
    Width = 37
    Height = 13
    Caption = #1057#1091#1084#1084#1072':'
  end
  object Label10: TLabel
    Left = 146
    Top = 11
    Width = 21
    Height = 13
    Caption = '20,2'
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 784
    Height = 362
    Align = alClient
    DataSource = dsOrderM
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = RxDBGrid1DrawColumnCell
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnGetCellParams = RxDBGrid1GetCellParams
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 77
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameBuh'
        Title.Caption = #1058#1080#1087
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 201
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 165
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOut'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOutB'
        Title.Caption = #1057#1091#1084#1084#1072' 2'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RegionName'
        Title.Caption = #1057#1077#1082#1090#1086#1088
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'OnSchedule'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = [fsBold]
        Title.Caption = #1055#1086' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1102
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        Title.Caption = #1054#1050
        Width = 22
        Visible = True
      end
      item
        Expanded = False
        Width = 22
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SotrudName'
        Title.Caption = #1040#1075#1077#1085#1090
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TipName'
        Title.Caption = #1057#1087#1086#1089#1086#1073' '#1089#1086#1079#1076#1072#1085#1080#1103
        Width = 95
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateInsertProg'
        Title.Caption = #1044#1072#1090#1072' '#1074#1085#1077#1089#1077#1085#1080#1103' '#1074' '#1087#1088#1086#1075#1088'.'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateInsert'
        Title.Caption = #1044#1072#1090#1072' '#1089#1086#1079#1076#1072#1085#1080#1103' '#1074' '#1050#1055#1050
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CategorName'
        Title.Caption = #1050#1072#1090#1077#1075'.'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DaysDelivery'
        Title.Caption = #1044#1085#1080' '#1076#1086#1089#1090#1072#1074#1082#1080
        Width = 100
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 784
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 780
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 767
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 75
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Caption = #1055#1077#1095#1072#1090#1100
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Action = acLoadFromXML
      end
      object ToolButton4: TToolButton
        Left = 165
        Top = 0
        Caption = #1041#1083#1086#1082#1080
        ImageIndex = 35
        OnClick = ToolButton4Click
      end
      object ToolButton5: TToolButton
        Left = 240
        Top = 0
        Caption = #1054#1073#1097#1080#1081' '#1079#1072#1082#1072#1079
        ImageIndex = 13
        OnClick = ToolButton5Click
      end
      object ToolButton1: TToolButton
        Left = 315
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 404
    Width = 784
    Height = 20
    Panels = <
      item
        Width = 100
      end
      item
        Width = 50
      end>
  end
  object quOrderM: TRxQuery
    CachedUpdates = True
    BeforePost = quOrderMBeforePost
    BeforeDelete = quOrderMBeforeDelete
    OnCalcFields = quOrderMCalcFields
    OnNewRecord = quOrderMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SET DATEFIRST 1'
      'select OrderM.NaklNo,OrderM.Nom,OrderM.PostNo,OrderM.AddressNo,'
      '       OrderM.DateNakl,OrderM.SummaOut,OrderM.SummaOutB,'
      '       OrderM.SotrudNo,OrderM.UserNo,OrderM.SkladNo,'
      
        '       OrderM.Closed,OrderM.ServiceNo,OrderM.Buh,OrderM.Discount' +
        'CardNo,'
      '       Post.Name,CategorPost.CategorName,AddressPost.Address,'
      
        '       OrderM.Spravka,OrderM.TipTaraW,OrderM.SummaBonus,OrderM.S' +
        'ummaSurprice,'
      
        '      OrderM.FromKPK, AddressPost.RegionName, OrderM.DateOpl1,Or' +
        'derM.DateOpl2,'
      
        '      Sotrud.SotrudName , OrderM.IsRet,  OrderM.IsReady, TipOrde' +
        'r.TipNo, TipOrder.TipName,'
      '      OrderM.DateInsertProg, OrderM.DateInsert, '
      
        '      CASE  WHEN TTD.DayOfWeekNo is null THEN '#39'NO'#39' ELSE '#39#39' END O' +
        'nSchedule,'
      
        '      dbo.GetDaysOfDelivery(AddressPost.TradePointNo) DaysDelive' +
        'ry'
      
        'from OrderM left outer join AddressPost on (AddressPost.AddressN' +
        'o=OrderM.AddressNo) and (AddressPost.PostNo=OrderM.PostNo)'
      
        '                    left outer join Sotrud on (OrderM.SotrudNo=S' +
        'otrud.SotrudNo)'
      
        '                    left outer join TipOrder on OrderM.TipNo = T' +
        'ipOrder.TipNo'
      
        '                    left outer join TimetableOfDelivery TTD on T' +
        'TD.TradePointNo=AddressPost.TradePointNo and'
      
        '                                    DATEPART(dw,OrderM.DateNakl)' +
        ' = TTD.DayOfWeekNo ,'
      
        '     Post left outer join CategorPost on CategorPost.CategorNo=P' +
        'ost.CategorNo'
      'where '
      '       (Post.PostNo=OrderM.PostNo)  and'
      '/*From OrderM,Sotrud,Post,AddressPost,CategorPost'
      'where (Post.PostNo=OrderM.PostNo) and'
      '      (AddressPost.AddressNo=OrderM.AddressNo) and'
      '      (AddressPost.PostNo=OrderM.PostNo)and'
      '      (OrderM.SotrudNo=Sotrud.SotrudNo) and'
      '      (CategorPost.CategorNo=Post.CategorNo) and */'
      '      %_where'
      'order by %_order'
      ' '
      ' '
      ' ')
    UpdateObject = UpdateOrderM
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
        Value = 'NaklNo'
      end>
    Left = 264
    Top = 56
    object quOrderMNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.OrderM.NaklNo'
    end
    object quOrderMNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.OrderM.Nom'
      FixedChar = True
      Size = 10
    end
    object quOrderMPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.OrderM.PostNo'
    end
    object quOrderMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.OrderM.DateNakl'
      EditMask = '!99/99/0099;1;_'
    end
    object quOrderMSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.OrderM.SummaOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOrderMSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.OrderM.SotrudNo'
    end
    object quOrderMUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.OrderM.UserNo'
    end
    object quOrderMName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quOrderMClosed: TBooleanField
      FieldName = 'Closed'
    end
    object quOrderMServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.OrderM.ServiceNo'
    end
    object quOrderMAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.OrderM.AddressNo'
    end
    object quOrderMBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.OrderM.Buh'
    end
    object quOrderMNameBuh: TStringField
      FieldKind = fkLookup
      FieldName = 'NameBuh'
      LookupDataSet = dmDataModule.quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 10
      Lookup = True
    end
    object quOrderMCategorName: TStringField
      FieldName = 'CategorName'
      Origin = 'BASE.CategorPost.CategorName'
      FixedChar = True
      Size = 50
    end
    object quOrderMAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quOrderMServiceName: TStringField
      FieldKind = fkLookup
      FieldName = 'ServiceName'
      LookupDataSet = dmDataModule.quService
      LookupKeyFields = 'ServiceNo'
      LookupResultField = 'ServiceName'
      KeyFields = 'ServiceNo'
      Lookup = True
    end
    object quOrderMDiscountCardNo: TStringField
      FieldName = 'DiscountCardNo'
      Origin = 'BASE.OrderM.DiscountCardNo'
      FixedChar = True
      Size = 14
    end
    object quOrderMDiscountCardNoShort: TStringField
      FieldKind = fkCalculated
      FieldName = 'DiscountCardNoShort'
      Size = 14
      Calculated = True
    end
    object quOrderMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.OrderM.Spravka'
      FixedChar = True
      Size = 100
    end
    object quOrderMTipTaraW: TSmallintField
      FieldName = 'TipTaraW'
      Origin = 'BASE.OrderM.TipTaraW'
    end
    object quOrderMUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'UserName'
      LookupDataSet = dmDataModule.quUsers
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'UserNo'
      Lookup = True
    end
    object quOrderMSummaOutB: TBCDField
      FieldName = 'SummaOutB'
      Origin = 'BASE.OrderM.SummaOutB'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOrderMSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      Origin = 'BASE.OrderM.SummaBonus'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOrderMSummaSurprice: TBCDField
      FieldName = 'SummaSurprice'
      Origin = 'BASE.OrderM.SummaSurprice'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOrderMFromKPK: TBooleanField
      FieldName = 'FromKPK'
      Origin = 'BASE.OrderM.FromKPK'
    end
    object quOrderMRegionName: TStringField
      FieldName = 'RegionName'
      Origin = 'BASE.AddressPost.RegionName'
      FixedChar = True
      Size = 10
    end
    object quOrderMDateOpl1: TDateTimeField
      FieldName = 'DateOpl1'
      Origin = 'BASE.OrderM.DateOpl1'
      EditMask = '!99/99/0099;1;_'
    end
    object quOrderMDateOpl2: TDateTimeField
      FieldName = 'DateOpl2'
      Origin = 'BASE.OrderM.DateOpl2'
      EditMask = '!99/99/0099;1;_'
    end
    object quOrderMSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.OrderM.SkladNo'
    end
    object quOrderMSkladName: TStringField
      FieldKind = fkLookup
      FieldName = 'SkladName'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNo'
      Lookup = True
    end
    object quOrderMSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quOrderMSotrudNameLC: TStringField
      FieldKind = fkLookup
      FieldName = 'SotrudNameLC'
      LookupDataSet = dmDataModule.quSotrud
      LookupKeyFields = 'SotrudNo'
      LookupResultField = 'SotrudName'
      KeyFields = 'SotrudNo'
      Lookup = True
    end
    object quOrderMIsRet: TBooleanField
      FieldName = 'IsRet'
    end
    object quOrderMIsReady: TBooleanField
      FieldName = 'IsReady'
    end
    object quOrderMTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quOrderMTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 50
    end
    object quOrderMDateInsertProg: TDateTimeField
      FieldName = 'DateInsertProg'
    end
    object quOrderMDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object quOrderMOnSchedule: TStringField
      FieldName = 'OnSchedule'
      FixedChar = True
      Size = 2
    end
    object quOrderMDaysDelivery: TStringField
      FieldName = 'DaysDelivery'
      FixedChar = True
      Size = 30
    end
  end
  object dsOrderM: TDataSource
    DataSet = quOrderM
    Left = 264
    Top = 112
  end
  object UpdateOrderM: TUpdateSQL
    ModifySQL.Strings = (
      'update OrderM'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  DateNakl = :DateNakl,'
      '  SotrudNo = :SotrudNo,'
      '  UserNo = :UserNo,'
      '  SkladNo = :SkladNo,'
      '  Closed = :Closed,'
      '  ServiceNo = :ServiceNo,'
      '  Buh = :Buh,'
      '  DiscountCardNo = :DiscountCardNo,'
      '  Spravka = :Spravka,'
      '  TipTaraW = :TipTaraW,'
      '  FromKPK = :FromKPK,'
      '  DateOpl1 = :DateOpl1,'
      '  DateOpl2 = :DateOpl2,'
      '  IsReady = :IsReady ,'
      '  TipNo=:TipNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into OrderM'
      
        '  (NaklNo, Nom, PostNo, AddressNo, DateNakl, SotrudNo, UserNo, S' +
        'kladNo, '
      
        '   Closed, ServiceNo, Buh, DiscountCardNo, Spravka, TipTaraW, Fr' +
        'omKPK, '
      '   DateOpl1, DateOpl2, TipNo)'
      'values'
      
        '  (:NaklNo, :Nom, :PostNo, :AddressNo, :DateNakl, :SotrudNo, :Us' +
        'erNo, :SkladNo, '
      
        '   :Closed, :ServiceNo, :Buh, :DiscountCardNo, :Spravka, :TipTar' +
        'aW, :FromKPK, '
      '   :DateOpl1, :DateOpl2,:TipNo)')
    DeleteSQL.Strings = (
      'delete from OrderM'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 264
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 128
    Top = 64
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 432
    Top = 200
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acOurOrder: TAction
      Caption = #1057#1074#1086#1103' '#1085#1072#1073#1086#1088#1082#1072
      ImageIndex = 7
      ShortCut = 16449
      OnExecute = acOurOrderExecute
    end
    object acOnMeneger: TAction
      Caption = #1055#1086' '#1084#1077#1085#1077#1076#1078#1077#1088#1072#1084
      ShortCut = 16467
      OnExecute = acOnMenegerExecute
    end
    object acAll: TAction
      Caption = #1042#1089#1077' '#1079#1072#1082#1072#1079#1099
      ShortCut = 16460
      OnExecute = acAllExecute
    end
    object acPrintGrid: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1090#1072#1073#1083#1080#1094#1099
      ImageIndex = 0
      OnExecute = acPrintGridExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
    object acLoadFromXML: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1082#1072
      ImageIndex = 9
      ShortCut = 16460
      OnExecute = acLoadFromXMLExecute
    end
    object acPrintTovarList: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1089#1087#1080#1089#1082#1072' '#1090#1086#1074#1072#1088#1086#1074
      ImageIndex = 0
      OnExecute = acPrintTovarListExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 360
    Top = 120
    object acPrint1: TMenuItem
      Action = acPrint
    end
    object N1: TMenuItem
      Action = acOurOrder
    end
    object N2: TMenuItem
      Action = acOnMeneger
    end
    object N3: TMenuItem
      Action = acAll
    end
    object N5: TMenuItem
      Action = acDel
    end
  end
  object quSklads: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,-1) SkladNo,CONVERT(VarChar(20),'#39#1040#1074#1090#1086#39') ' +
        'SkladName'
      'union all'
      'select SkladNo,SkladName'
      'from Sklads'
      'order by SkladNo'
      ' ')
    Left = 481
    Top = 120
    object quSkladsSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.Sklads.SkladNo'
    end
    object quSkladsSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 32
    Top = 64
    object N4: TMenuItem
      Action = acPrint
    end
    object acPrintGrid1: TMenuItem
      Action = acPrintGrid
    end
    object N6: TMenuItem
      Action = acPrintTovarList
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
    ReportOptions.CreateDate = 38727.514546527800000000
    ReportOptions.LastChange = 38743.477710578710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 40
    Top = 304
    Datasets = <
      item
        DataSet = frxDBPrint
        DataSetName = 'frxDBPrint'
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
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 41.574830000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 483.779840000000000000
          Top = 7.559059999999999000
          Width = 132.283550000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1038#1056#1111#1056#1105#1057#1027#1056#1109#1056#1108' '#1056#183#1056#176#1056#1108#1056#176#1056#183#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 83.149660000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 52.913420000000000000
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
          Left = 109.606370000000000000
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
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 192.756030000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 408.189240000000000000
          Width = 215.433210000000000000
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#8218'.')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 676.535870000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' 2')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 835.276130000000000000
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
            #1056#1038#1056#181#1056#1108#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 914.646260000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1110#1056#181#1056#1029#1057#8218)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBPrint
        DataSetName = 'frxDBPrint'
        RowCount = 0
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."NaklNo"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."Nom"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 109.606370000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."DateNakl"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 192.756030000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."Name"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 408.189240000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."Address"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrint."CategorName"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 676.535870000000000000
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
            '[frxDBPrint."SummaOut"] ')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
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
            '[frxDBPrint."SummaOutB"] ')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 835.276130000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrint."RegionName"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 914.646260000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrint."SotrudName"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 1046.929810000000000000
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 672.756340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 676.535870000000000000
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
            '[sum] ')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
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
            '[sum2] ')
          ParentFont = False
        end
      end
    end
  end
  object frxDBPrint: TfrxDBDataset
    UserName = 'frxDBPrint'
    CloseDataSource = False
    DataSet = quPrint
    BCDToCurrency = False
    Left = 40
    Top = 256
  end
  object quPrint: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select OrderM.NaklNo,OrderM.Nom,OrderM.PostNo,OrderM.AddressNo,'
      '       OrderM.DateNakl,OrderM.SummaOut,OrderM.SummaOutB,'
      '       OrderM.SotrudNo,OrderM.UserNo,OrderM.SkladNo,'
      
        '       OrderM.Closed,OrderM.ServiceNo,OrderM.Buh,OrderM.Discount' +
        'CardNo,'
      '       Post.Name,CategorPost.CategorName,AddressPost.Address,'
      
        '       OrderM.Spravka,OrderM.TipTaraW,OrderM.SummaBonus,OrderM.S' +
        'ummaSurprice,'
      
        '      OrderM.FromKPK, AddressPost.RegionName, OrderM.DateOpl1,Or' +
        'derM.DateOpl2,'
      '      Sotrud.SotrudName     ,'
      
        '      CASE  WHEN TTD.DayOfWeekNo is null THEN '#39'NO'#39' ELSE '#39#39' END O' +
        'nSchedule'
      
        'from OrderM left outer join AddressPost on (AddressPost.AddressN' +
        'o=OrderM.AddressNo) and (AddressPost.PostNo=OrderM.PostNo)'
      
        '            left outer join Sotrud on (OrderM.SotrudNo=Sotrud.So' +
        'trudNo)'
      
        '            left outer join TimetableOfDelivery TTD on TTD.Trade' +
        'PointNo=AddressPost.TradePointNo and'
      
        '                            DATEPART(dw,OrderM.DateNakl) = TTD.D' +
        'ayOfWeekNo ,'
      
        '     Post left outer join CategorPost on CategorPost.CategorNo=P' +
        'ost.CategorNo'
      ''
      'where (Post.PostNo=OrderM.PostNo) and'
      '      %_where'
      'order by %_order')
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
        Value = 'NaklNo'
      end>
    Left = 48
    Top = 168
    object quPrintNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPrintNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quPrintPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPrintAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quPrintDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quPrintSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 18
      Size = 2
    end
    object quPrintSummaOutB: TBCDField
      FieldName = 'SummaOutB'
      Precision = 18
      Size = 2
    end
    object quPrintSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quPrintUserNo: TSmallintField
      FieldName = 'UserNo'
    end
    object quPrintSkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object quPrintClosed: TBooleanField
      FieldName = 'Closed'
    end
    object quPrintServiceNo: TSmallintField
      FieldName = 'ServiceNo'
    end
    object quPrintBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quPrintDiscountCardNo: TStringField
      FieldName = 'DiscountCardNo'
      FixedChar = True
      Size = 14
    end
    object quPrintName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPrintCategorName: TStringField
      FieldName = 'CategorName'
      FixedChar = True
      Size = 50
    end
    object quPrintAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quPrintSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 100
    end
    object quPrintTipTaraW: TSmallintField
      FieldName = 'TipTaraW'
    end
    object quPrintSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      Precision = 18
      Size = 2
    end
    object quPrintSummaSurprice: TBCDField
      FieldName = 'SummaSurprice'
      Precision = 18
      Size = 2
    end
    object quPrintFromKPK: TBooleanField
      FieldName = 'FromKPK'
    end
    object quPrintRegionName: TStringField
      FieldName = 'RegionName'
      FixedChar = True
      Size = 10
    end
    object quPrintDateOpl1: TDateTimeField
      FieldName = 'DateOpl1'
    end
    object quPrintDateOpl2: TDateTimeField
      FieldName = 'DateOpl2'
    end
    object quPrintSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object DS: TDataSource
    DataSet = quPrint
    Left = 48
    Top = 216
  end
  object frxReport2: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 39505.413421712960000000
    ReportOptions.LastChange = 39505.413421712960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 688
    Top = 328
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = dmDataModule.mdLockMessages
    BCDToCurrency = False
    Left = 688
    Top = 272
  end
  object QOrdreM_B: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select OrderM.NaklNo,Post.Name,CategorPost.CategorName, OrderM.N' +
        'om, OrderM.DateNakl'
      
        'from OrderM,Post left outer join CategorPost on CategorPost.Cate' +
        'gorNo=Post.CategorNo'
      'where (Post.PostNo=OrderM.PostNo) and'
      '      (DateNakl=:DateNakl) and'
      '      (OrderM.Closed=0)'
      'order by CategorName,Name,NaklNo')
    Macros = <>
    Left = 600
    Top = 96
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateNakl'
        ParamType = ptInput
        Value = '01.01.2007'
      end>
    object QOrdreM_BNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.OrderM.NaklNo'
    end
    object QOrdreM_BName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object QOrdreM_BCategorName: TStringField
      FieldName = 'CategorName'
      Origin = 'BASE.CategorPost.CategorName'
      FixedChar = True
      Size = 50
    end
    object QOrdreM_BNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.OrderM.Nom'
      FixedChar = True
      Size = 10
    end
    object QOrdreM_BDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.OrderM.DateNakl'
    end
  end
  object SaveDialog: TSaveDialog
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 352
    Top = 256
  end
  object spTotalOrder: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'CreateTotalZakaz'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@Orders'
        Attributes = [paNullable]
        DataType = ftString
        Size = 8000
        Value = Null
      end
      item
        Name = '@TipZakaz'
        Attributes = [paNullable]
        DataType = ftInteger
        Value = Null
      end>
    Left = 560
    Top = 280
  end
  object dsPrintTovar: TDataSource
    DataSet = quPrintTovar
    Left = 112
    Top = 216
  end
  object frxDBPrintTovar: TfrxDBDataset
    UserName = 'frxDBPrintTovar'
    CloseDataSource = False
    DataSource = dsPrintTovar
    BCDToCurrency = False
    Left = 112
    Top = 264
  end
  object frxReport3: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42340.517889386570000000
    ReportOptions.LastChange = 42340.601275925930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 112
    Top = 312
    Datasets = <
      item
        DataSet = frxDBPrintTovar
        DataSetName = 'frxDBPrintTovar'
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
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1056#1105#1057#1027#1056#1109#1056#1108' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrintTovar
        DataSetName = 'frxDBPrintTovar'
        RowCount = 0
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrintTovar."NameTovar"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrintTovar."CompanyName"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220780000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrintTovar."Kol"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 551.811380000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'KolB'
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrintTovar."KolB"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 627.401980000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'KolTotal'
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrintTovar."KolTotal"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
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
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220780000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' 1')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 551.811380000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' 2')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 627.401980000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1105#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Width = 476.220780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115'    ')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220780000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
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
            '[SUM(<frxDBPrintTovar."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 551.811380000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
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
            '[SUM(<frxDBPrintTovar."KolB">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 627.401980000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxDBPrintTovar
          DataSetName = 'frxDBPrintTovar'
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
            '[SUM(<frxDBPrintTovar."KolTotal">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quPrintTovar: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Company.CompanyName,Tovar.NameTovar, SUM(Kol) Kol , SUM(K' +
        'olB) KolB, ISNULL(SUM(Kol),0)+ISNULL(SUM(KolB),0) KolTotal'
      'from OrderM join OrderD on OrderM.NaklNo=OrderD.NaklNo'
      
        '               left outer join Sotrud on (OrderM.SotrudNo=Sotrud' +
        '.SotrudNo)'
      
        '                    join Tovar   on OrderD.TovarNo = Tovar.Tovar' +
        'No'
      
        '                    left outer join Company on Tovar.CompanyNo=C' +
        'ompany.CompanyNo'
      'where   %_where'
      'group by Company.CompanyName,Tovar.NameTovar'
      'order by Company.CompanyName,Tovar.NameTovar'
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 112
    Top = 168
    object quPrintTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPrintTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrintTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrintTovarKolB: TBCDField
      FieldName = 'KolB'
      Precision = 32
      Size = 3
    end
    object quPrintTovarKolTotal: TBCDField
      FieldName = 'KolTotal'
      Precision = 32
      Size = 3
    end
  end
end
