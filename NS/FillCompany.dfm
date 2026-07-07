object fmFillCompanyTPReCulcKeof: TfmFillCompanyTPReCulcKeof
  Left = 372
  Top = 247
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1047#1072#1087#1086#1083#1085#1077#1085#1080#1077' '#1087#1086' '#1073#1088#1077#1085#1076#1072#1084
  ClientHeight = 580
  ClientWidth = 565
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 565
    Height = 512
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 563
      Height = 510
      Align = alClient
      DataSource = dsCompany
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -13
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      Columns = <
        item
          EditButtons = <>
          FieldName = 'CompanyName'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1041#1088#1077#1085#1076
          Width = 335
        end
        item
          EditButtons = <>
          FieldName = 'Koef'
          Footers = <>
          Title.Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1087#1077#1088#1077#1089#1095#1077#1090#1072
          Width = 179
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 512
    Width = 565
    Height = 68
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 169
      Top = 19
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 0
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 316
      Top = 19
      Width = 93
      Height = 31
      TabOrder = 1
      Kind = bkOK
    end
  end
  object mdCompany: TRxMemoryData
    FieldDefs = <
      item
        Name = 'EmployeeNo'
        DataType = ftInteger
      end
      item
        Name = 'FIO'
        DataType = ftString
        Size = 150
      end>
    Left = 112
    Top = 264
    object mdCompanyCompanyNo: TIntegerField
      FieldName = 'CompanyNo'
    end
    object mdCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Size = 50
    end
    object mdCompanyKoef: TFloatField
      FieldName = 'Koef'
    end
  end
  object dsCompany: TDataSource
    DataSet = mdCompany
    Left = 106
    Top = 328
  end
end
