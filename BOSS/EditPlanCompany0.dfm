object fmEditPlanCompany: TfmEditPlanCompany
  Left = 157
  Top = 108
  Width = 654
  Height = 375
  Caption = 'fmEditPlanCompany'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh3: TDBGridEh
    Left = 0
    Top = 0
    Width = 646
    Height = 348
    Align = alClient
    Ctl3D = False
    DataSource = frmPrognozProdaz.dsInputPlanDetail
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
        FieldName = 'PointName'
        Footers = <>
        Width = 159
      end
      item
        EditButtons = <>
        FieldName = 'SummaOutPred'
        Footer.FieldName = 'SummaOutPred'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 100
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlan'
        Footer.FieldName = 'SummaPlan'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 97
      end
      item
        EditButtons = <>
        FieldName = 'SummaOutCurr'
        Footer.FieldName = 'SummaOutCurr'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 90
      end
      item
        EditButtons = <>
        FieldName = 'PercentUp'
        Footers = <>
        Width = 93
      end
      item
        EditButtons = <>
        FieldName = 'PercentExec'
        Footers = <>
        Width = 69
      end>
  end
end
