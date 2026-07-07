object fmSelectPoint: TfmSelectPoint
  Left = 263
  Top = 96
  Width = 361
  Height = 375
  Caption = 'Точки'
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
    Width = 353
    Height = 307
    Align = alClient
    DataSource = dmDataModule.dsPoints
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PointNo'
        Title.Caption = 'Код'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PointName'
        Title.Caption = 'Наименование'
        Width = 272
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 353
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 153
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 241
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
