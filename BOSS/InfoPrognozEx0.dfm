object fmInfoPrognozEx: TfmInfoPrognozEx
  Left = 6
  Top = 6
  Width = 625
  Height = 211
  Caption = 'fmInfoPrognozEx'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 617
    Height = 177
    Align = alClient
    DataSource = fmPrognozOplatEx.dsPrognozOplatEx
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PointName'
        ReadOnly = True
        Title.Caption = #1060#1080#1083#1080#1072#1083
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaDolg'
        ReadOnly = True
        Title.Caption = #1044#1086#1083#1075
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaKOplat'
        ReadOnly = True
        Title.Caption = #1050' '#1086#1087#1083#1072#1090#1077
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOplat'
        Title.Caption = #1054#1087#1083#1072#1090#1072
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DayDelay'
        ReadOnly = True
        Title.Caption = #1054#1090#1089#1088#1086#1095#1082#1072
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TovarKredit'
        ReadOnly = True
        Title.Caption = #1058'. '#1082#1088#1077#1076#1080#1090
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOstTov'
        Title.Caption = #1054#1089#1090'. '#1090#1086#1074#1072#1088#1072
        Visible = True
      end>
  end
end
