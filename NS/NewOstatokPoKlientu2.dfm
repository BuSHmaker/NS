object fmNewOstatkiPoKlientu2: TfmNewOstatkiPoKlientu2
  Left = 201
  Top = 107
  Width = 562
  Height = 512
  Caption = #1042#1074#1077#1076#1077#1085#1080#1077' '#1085#1086#1074#1099#1093' '#1086#1089#1090#1072#1090#1082#1086#1074' '#1087#1086' '#1082#1083#1080#1077#1085#1090#1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 554
    Height = 81
    Align = alTop
    TabOrder = 0
    object lPost: TLabel
      Left = 16
      Top = 2
      Width = 60
      Height = 29
      Caption = 'lPost'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lAddress: TLabel
      Left = 16
      Top = 32
      Width = 71
      Height = 20
      Caption = 'lAddress'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtDateOst: TDateTimePicker
      Left = 16
      Top = 56
      Width = 89
      Height = 21
      Date = 38887.620888564830000000
      Time = 38887.620888564830000000
      TabOrder = 0
    end
    object dtTimeOst: TDateTimePicker
      Left = 112
      Top = 56
      Width = 89
      Height = 21
      Date = 38887.621047141210000000
      Time = 38887.621047141210000000
      Kind = dtkTime
      TabOrder = 1
    end
    object ceSotrud: TComboEdit
      Left = 216
      Top = 56
      Width = 321
      Height = 21
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 2
      OnButtonClick = ceSotrudButtonClick
      OnKeyDown = ceSotrudKeyDown
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 81
    Width = 554
    Height = 363
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 552
      Height = 361
      Align = alClient
      Ctl3D = False
      DataSource = DataSource1
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      ParentCtl3D = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'TovarNo'
          Footers = <>
          Title.TitleButton = True
        end
        item
          EditButtons = <>
          FieldName = 'NameTovar'
          Footers = <>
          Title.TitleButton = True
        end
        item
          EditButtons = <>
          FieldName = 'PriceOut'
          Footers = <>
          Title.TitleButton = True
        end
        item
          EditButtons = <>
          FieldName = 'Kol'
          Footers = <>
          Title.TitleButton = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 444
    Width = 554
    Height = 41
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 360
      Top = 8
      Width = 184
      Height = 13
      Caption = #1053#1072#1078#1084#1080#1090#1077' [+] '#1076#1083#1103' '#1076#1086#1073#1072#1074#1083#1077#1085#1080#1103' '#1090#1086#1074#1072#1088#1072
    end
    object Button1: TButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Caption = #1047#1072#1087#1080#1089#1072#1090#1100
      ModalResult = 1
      TabOrder = 0
    end
    object Button2: TButton
      Left = 112
      Top = 8
      Width = 121
      Height = 25
      Caption = #1042#1099#1081#1090#1080' '#1073#1077#1079' '#1079#1072#1087#1080#1089#1080
      ModalResult = 2
      TabOrder = 1
    end
  end
  object mdNewOst: TRxMemoryData
    Active = True
    FieldDefs = <
      item
        Name = 'TovarNo'
        DataType = ftInteger
      end
      item
        Name = 'NameTovar'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PriceOut'
        DataType = ftCurrency
      end
      item
        Name = 'Kol'
        DataType = ftCurrency
      end>
    Left = 80
    Top = 177
    object mdNewOstTovarNo: TIntegerField
      DisplayLabel = #1050#1086#1076
      DisplayWidth = 6
      FieldName = 'TovarNo'
    end
    object mdNewOstNameTovar: TStringField
      DisplayLabel = #1058#1086#1074#1072#1088
      DisplayWidth = 50
      FieldName = 'NameTovar'
    end
    object mdNewOstPriceOut: TCurrencyField
      DisplayLabel = #1062#1077#1085#1072
      DisplayWidth = 12
      FieldName = 'PriceOut'
      DisplayFormat = ',0.00'
    end
    object mdNewOstKol: TCurrencyField
      DisplayLabel = #1050#1086#1083'-'#1074#1086
      DisplayWidth = 12
      FieldName = 'Kol'
      DisplayFormat = ',0.00'
    end
  end
  object DataSource1: TDataSource
    DataSet = mdNewOst
    Left = 80
    Top = 129
  end
  object qSaveNewOst: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO OstatokPost(PostNo, AddressNo, TovarNo, DateOst, Kol' +
        ', SotrudNo, PriceOut)'
      
        'VALUES(:PostNo, :AddressNo, :TovarNo, :DateOst, :Kol, :SotrudNo,' +
        ' :PriceOut)')
    Left = 152
    Top = 137
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateOst'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'PriceOut'
        ParamType = ptInput
      end>
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 288
    Top = 177
  end
end
