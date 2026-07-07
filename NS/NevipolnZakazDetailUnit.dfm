object frmDetail: TfrmDetail
  Left = 115
  Top = 296
  Width = 822
  Height = 264
  Caption = 'Детализация'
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
  object DBGridEh2: TDBGridEh
    Left = 0
    Top = 0
    Width = 814
    Height = 237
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
    FooterRowCount = 1
    ParentCtl3D = False
    ReadOnly = True
    SumList.Active = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PostName'
        Footers = <>
        Width = 166
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
      end
      item
        EditButtons = <>
        FieldName = 'TovarName'
        Footers = <>
        Width = 172
      end
      item
        EditButtons = <>
        FieldName = 'KolOrd'
        Footer.FieldName = 'KolOrd'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'KolNakl'
        Footer.FieldName = 'KolNakl'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'KolRazn'
        Footer.FieldName = 'KolRazn'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'Sum'
        Footer.FieldName = 'Sum'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 72
      end>
  end
  object DataSource1: TDataSource
    DataSet = frmNevipolnZak.mdOARDetail
    Left = 96
    Top = 72
  end
end
