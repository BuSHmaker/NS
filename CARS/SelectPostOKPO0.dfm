object fmSelectPostOKPO: TfmSelectPostOKPO
  Left = 182
  Top = 188
  Width = 696
  Height = 480
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1087#1072#1088#1090#1085#1077#1088#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 688
    Height = 400
    Align = alClient
    TabOrder = 0
    object RxDBGrid1: TRxDBGrid
      Left = 1
      Top = 1
      Width = 686
      Height = 398
      Align = alClient
      DataSource = dsSelectPostOKPO
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnKeyPress = RxDBGrid1KeyPress
      OnKeyUp = RxDBGrid1KeyUp
      Columns = <
        item
          Expanded = False
          FieldName = 'Name'
          Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
          Width = 178
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NameLong'
          Title.Caption = #1055#1086#1083#1085#1085#1086#1077' '#1085#1072#1079#1074#1072#1085#1080#1077
          Width = 279
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OKPO'
          Title.Caption = #1050#1086#1076' '#1054#1050#1055#1054
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Phone'
          Title.Caption = #1058#1077#1083#1077#1092#1086#1085
          Width = 72
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AddressFact'
          Title.Caption = #1040#1076#1088#1077#1089
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 400
    Width = 688
    Height = 53
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 384
      Top = 16
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 496
      Top = 16
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object spSelectPostOKPO: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectPostOKPO'
    Left = 352
    Top = 136
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end>
    object spSelectPostOKPOOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spSelectPostOKPOName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spSelectPostOKPONameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object spSelectPostOKPOPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object spSelectPostOKPOAddressFact: TStringField
      FieldName = 'AddressFact'
      FixedChar = True
      Size = 30
    end
  end
  object dsSelectPostOKPO: TDataSource
    DataSet = spSelectPostOKPO
    Left = 264
    Top = 176
  end
end
