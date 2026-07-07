object fmSelectPostForSchedule: TfmSelectPostForSchedule
  Left = 84
  Top = 139
  Width = 895
  Height = 480
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 887
    Height = 41
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 49
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowCaptions = True
    ShowHint = False
    TabOrder = 0
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton1: TToolButton
      Left = 8
      Top = 0
      Action = acSelect
      AutoSize = True
    end
    object ToolButton2: TToolButton
      Left = 61
      Top = 0
      Action = acExit
      AutoSize = True
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 41
    Width = 887
    Height = 406
    Align = alClient
    DataSource = dsPost
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghDialogFind]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    Columns = <
      item
        EditButtons = <>
        FieldName = 'Okpo'
        Footers = <>
        Title.Caption = #1054#1050#1055#1054
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 246
      end
      item
        EditButtons = <>
        FieldName = 'NameLong'
        Footers = <>
        Title.Caption = #1055#1086#1083#1085#1086#1077' '#1085#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 867
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 440
    Top = 208
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acSelectExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 464
    Top = 120
    object N1: TMenuItem
      Action = acRefresh
    end
    object N2: TMenuItem
      Action = acSelect
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object quPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Okpo, Post.Name, Post.NameLong '
      'from Post inner join Contracts on (Post.OKPO = Contracts.OKPO)'
      
        ' and Post.OKPO not in (select OKPO from ScheduleDemandDetail whe' +
        're ScheduleDemandNo =:ScheduleDemandNo)'
      'order by Post.Name')
    Macros = <>
    Left = 264
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ScheduleDemandNo'
        ParamType = ptInput
      end>
    object quPostOkpo: TStringField
      FieldName = 'Okpo'
      FixedChar = True
      Size = 10
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 264
    Top = 160
  end
end
