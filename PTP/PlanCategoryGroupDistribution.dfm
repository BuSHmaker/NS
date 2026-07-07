object fmPlanCategoryGroupDistribution: TfmPlanCategoryGroupDistribution
  Left = 861
  Top = 200
  Width = 797
  Height = 462
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1082#1072#1090#1077#1075#1086#1088#1080#1102' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103' '#1080' '#1075#1088#1091#1087#1087#1091' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -10
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 781
    Height = 365
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 779
      Height = 363
      Align = alClient
      DataSource = DataProject.dsPlanCategoryGroupDistribution
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -10
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      OptionsEh = [dghFixed3D, dghFrozen3D, dghFooter3D, dghData3D, dghHighlightFocus, dghDialogFind]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -10
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'PlanCategoryName'
          Footers = <>
          Title.Caption = #1050#1072#1090#1077#1075#1086#1088#1080#1103' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103
          Title.TitleButton = True
          Width = 261
        end
        item
          EditButtons = <>
          FieldName = 'GroupDistributionName'
          Footers = <>
          Title.Caption = #1043#1088#1091#1087#1087#1072' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
          Title.TitleButton = True
          Width = 339
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 365
    Width = 781
    Height = 61
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 231
      Top = 14
      Width = 72
      Height = 27
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 0
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 354
      Top = 14
      Width = 73
      Height = 27
      Caption = 'OK'
      Default = True
      TabOrder = 1
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
end
