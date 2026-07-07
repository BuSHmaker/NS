object fmItogDiscountCardExTovar: TfmItogDiscountCardExTovar
  Left = 179
  Top = 63
  Width = 503
  Height = 452
  BorderIcons = [biSystemMenu, biMinimize]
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 495
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Action = acExit
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 38
    Width = 495
    Height = 387
    Align = alClient
    DataSource = dsItogDiscountCardExTovar
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Alignment = taCenter
        Title.Caption = 'Наименование'
        Width = 249
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'C'
        Title.Alignment = taCenter
        Title.Caption = 'Количество'
        Width = 106
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'S'
        Title.Alignment = taCenter
        Title.Caption = 'Сумма закупки'
        Width = 107
        Visible = True
      end>
  end
  object spItogDiscountCardExTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ItogDiscountCardExTovar'
    Left = 152
    Top = 80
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
        Name = '@DiscountCardNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@DiscountGroupNo'
        ParamType = ptInput
      end>
    object spItogDiscountCardExTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spItogDiscountCardExTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spItogDiscountCardExTovarC: TBCDField
      FieldName = 'C'
      Precision = 38
      Size = 2
    end
    object spItogDiscountCardExTovarS: TBCDField
      FieldName = 'S'
      DisplayFormat = '0.00'
      Precision = 38
      Size = 2
    end
  end
  object dsItogDiscountCardExTovar: TDataSource
    DataSet = spItogDiscountCardExTovar
    Left = 80
    Top = 88
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 288
    Top = 104
    object acExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
end
