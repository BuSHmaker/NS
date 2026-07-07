object fmEditAnalyzSale: TfmEditAnalyzSale
  Left = 179
  Top = 144
  BorderStyle = bsDialog
  Caption = #1050#1088#1080#1090#1077#1088#1080#1081' '#1072#1085#1072#1083#1080#1079#1072
  ClientHeight = 348
  ClientWidth = 536
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 536
    Height = 307
    ActivePage = tsCompany
    Align = alClient
    TabOrder = 0
    object tsTip: TTabSheet
      Caption = 'tsTip'
      OnHide = tsTipHide
      OnShow = tsTipShow
      object RadioGroup1: TRadioGroup
        Left = 8
        Top = 16
        Width = 513
        Height = 249
        ItemIndex = 0
        Items.Strings = (
          #1042#1099#1073#1088#1072#1085#1085#1099#1077' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
          #1042#1099#1073#1088#1072#1085#1085#1099#1077' '#1090#1086#1074#1072#1088#1099
          #1042#1089#1077' '#1087#1088#1086#1076#1072#1078#1080)
        TabOrder = 0
        OnClick = RadioGroup1Click
      end
    end
    object tsCompany: TTabSheet
      Caption = 'tsCompany'
      ImageIndex = 1
      OnShow = tsCompanyShow
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 528
        Height = 279
        Align = alClient
        DataSource = dmDataModule.dsCompany
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        ClearSelection = False
        MultiSelect = True
        Columns = <
          item
            Expanded = False
            FieldName = 'CompanyNo'
            Title.Caption = #1050#1086#1076
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Width = 430
            Visible = True
          end>
      end
    end
    object tsTovar: TTabSheet
      Caption = 'tsTovar'
      ImageIndex = 2
      OnShow = tsTovarShow
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 0
        Width = 528
        Height = 279
        Align = alClient
        DataSource = dmDataModule.dsTovar
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        ClearSelection = False
        MultiSelect = True
        TitleButtons = True
        OnTitleBtnClick = RxDBGrid2TitleBtnClick
        Columns = <
          item
            Expanded = False
            FieldName = 'TovarNo'
            Title.Caption = #1050#1086#1076
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTovar'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
            Visible = True
          end>
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 536
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbNext: TButton
      Left = 168
      Top = 8
      Width = 75
      Height = 25
      Caption = #1044#1072#1083#1077#1077' >'
      TabOrder = 0
      OnClick = bbNextClick
    end
    object bbPrev: TButton
      Left = 92
      Top = 8
      Width = 75
      Height = 25
      Caption = '< '#1053#1072#1079#1072#1076
      TabOrder = 1
      OnClick = bbPrevClick
    end
    object bbOk: TBitBtn
      Left = 264
      Top = 8
      Width = 75
      Height = 25
      Caption = #1043#1086#1090#1086#1074#1086
      Enabled = False
      TabOrder = 2
      OnClick = bbOkClick
    end
  end
end
