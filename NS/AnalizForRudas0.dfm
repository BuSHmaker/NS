object fmAnalizForRudas: TfmAnalizForRudas
  Left = 4
  Top = 116
  Width = 638
  Height = 450
  ActiveControl = DBGridEh1
  Caption = 'Анализ'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 630
    Height = 362
    Align = alClient
    DataSource = dsAnalizForRudas
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus]
    PopupMenu = PopupMenu1
    RowHeight = 4
    RowLines = 1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleHeight = 2
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnGetCellParams = DBGridEh1GetCellParams
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Наименование'
        Title.TitleButton = True
        Width = 174
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Производитель'
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'KolZak'
        Footers = <>
        Title.Caption = 'Заказ'
        Width = 52
      end
      item
        Color = clYellow
        EditButtons = <>
        FieldName = 'OstNS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Остаток'
        Width = 54
      end
      item
        EditButtons = <>
        FieldName = 'KolSaleAll'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Продано всего'
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'SaleNS'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Продано дистр'
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'SaleNSMag'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'Продано магазин'
        Width = 55
      end
      item
        Color = clYellow
        EditButtons = <>
        FieldName = 'OstTaler'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Footers = <>
        ReadOnly = True
        Title.Caption = 'НС №1|Остаток'
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'SaleTaller'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'НС №1| Продано'
        Width = 55
      end
      item
        Color = clYellow
        EditButtons = <>
        FieldName = 'OstMoscow'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Footers = <>
        ReadOnly = True
        Title.Caption = 'НС №2| Остаток'
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'SaleMoscow'
        Footers = <>
        ReadOnly = True
        Title.Caption = 'НС №2| Продано'
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = 'Поставщик'
        Title.TitleButton = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 630
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 626
      end>
    Images = dmDataModule.ImageList1
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 613
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 54
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acKartTovar
      end
      object ToolButton3: TToolButton
        Left = 54
        Top = 0
        Action = acPrint
      end
      object ToolButton1: TToolButton
        Left = 108
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 404
    Width = 630
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object dsAnalizForRudas: TDataSource
    DataSet = spAnalizForRudas
    Left = 160
    Top = 144
  end
  object spAnalizForRudas: TStoredProc
    CachedUpdates = True
    OnCalcFields = spAnalizForRudasCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.AnalizForRudas'
    UpdateObject = UpdateSQL1
    Left = 160
    Top = 88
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
        Value = '01.01.2003'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '31.01.2003'
      end
      item
        DataType = ftBoolean
        Name = '@ToPrice'
        ParamType = ptInput
        Value = 'True'
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'CompanyName,NameTovar'
      end>
    object spAnalizForRudasNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spAnalizForRudasCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spAnalizForRudasOstNS: TBCDField
      FieldName = 'OstNS'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasSaleNS: TBCDField
      FieldName = 'SaleNS'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasSaleNSMag: TBCDField
      FieldName = 'SaleNSMag'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasOstTaler: TBCDField
      FieldName = 'OstTaler'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasSaleTaller: TBCDField
      FieldName = 'SaleTaller'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasOstMoscow: TBCDField
      FieldName = 'OstMoscow'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasSaleMoscow: TBCDField
      FieldName = 'SaleMoscow'
      DisplayFormat = '0.00#'
      Precision = 32
      Size = 3
    end
    object spAnalizForRudasTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spAnalizForRudasKolZak: TBCDField
      FieldName = 'KolZak'
      Precision = 10
      Size = 3
    end
    object spAnalizForRudasKolSaleAll: TBCDField
      FieldKind = fkCalculated
      FieldName = 'KolSaleAll'
      DisplayFormat = '0.00'
      Size = 3
      Calculated = True
    end
    object spAnalizForRudasNotBuy: TSmallintField
      FieldName = 'NotBuy'
      OnChange = spAnalizForRudasNotBuyChange
    end
    object spAnalizForRudasNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spAnalizForRudasColor: TIntegerField
      FieldName = 'Color'
      OnChange = spAnalizForRudasNotBuyChange
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 160
    Top = 200
  end
  object quUpdTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update Tovar set NotBuy=:NotBuy,Color=:Color'
      'where TovarNo=:TovarNo'
      ' '
      ' ')
    Left = 160
    Top = 296
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NotBuy'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Color'
        ParamType = ptUnknown
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 352
    Top = 120
    object acExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acKartTovar: TAction
      Caption = 'Карточка'
      ImageIndex = 6
      OnExecute = acKartTovarExecute
    end
    object acPrint: TAction
      Caption = 'Печать'
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acFilterNotBuy: TAction
      Caption = 'Только пометкой "закупать"'
      Checked = True
      OnExecute = acFilterNotBuyExecute
    end
    object acFilterColor: TAction
      Caption = 'По цвету'
      OnExecute = acFilterColorExecute
    end
    object acSetFilter: TAction
      Caption = 'acSetFilter'
      OnExecute = acSetFilterExecute
    end
    object acSetColor: TAction
      Caption = 'Пометить цветом'
      OnExecute = acSetColorExecute
    end
    object acSetNotBuy: TAction
      Caption = 'acSetNotBuy'
      OnExecute = acSetNotBuyExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 296
    Top = 232
    object N1: TMenuItem
      Caption = 'Фильтр'
      object N2: TMenuItem
        Action = acFilterNotBuy
      end
      object acFilterColor1: TMenuItem
        Action = acFilterColor
      end
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object ac1: TMenuItem
      Action = acSetNotBuy
    end
    object N5: TMenuItem
      Action = acSetColor
    end
    object N4: TMenuItem
      Action = acKartTovar
    end
  end
  object ColorDialog1: TColorDialog
    Ctl3D = True
    Options = [cdPreventFullOpen, cdSolidColor]
    Left = 496
    Top = 192
  end
end
