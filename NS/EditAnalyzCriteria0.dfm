object fmEditAnalyzCriteria: TfmEditAnalyzCriteria
  Left = 161
  Top = 95
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1050#1088#1080#1090#1077#1088#1080#1080
  ClientHeight = 410
  ClientWidth = 493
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 493
    Height = 410
    Align = alClient
    DataSource = fmAnalyzSale.dsCriteria
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEditButtonClick = RxDBGrid1EditButtonClick
    Columns = <
      item
        ButtonStyle = cbsEllipsis
        Expanded = False
        FieldName = 'NameCriteria'
        ReadOnly = True
        Title.Caption = #1050#1088#1080#1090#1077#1088#1080#1081
        Width = 457
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CrNo'
        Visible = True
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 48
    Top = 32
    object N1: TMenuItem
      Action = fmAnalyzSale.acAddCriteria
    end
    object N2: TMenuItem
      Action = fmAnalyzSale.acDelCriteria
    end
  end
end
