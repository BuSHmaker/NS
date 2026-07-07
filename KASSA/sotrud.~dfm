object fmSotrud: TfmSotrud
  Left = 210
  Top = 237
  Width = 449
  Height = 520
  Caption = #1057#1087#1080#1089#1086#1082' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 441
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 48
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = acExit
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 441
    Height = 445
    Align = alClient
    DataSource = dsAllSotrud
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NameSotrud'
        Title.Alignment = taCenter
        Title.Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Tip'
        Title.Alignment = taCenter
        Title.Caption = #1058#1080#1087
        Width = 151
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 104
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = acExitExecute
    end
    object acEnter: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acEnterExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 304
    Top = 160
    object N1: TMenuItem
      Action = acEnter
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsAllSotrud: TDataSource
    DataSet = spAllSotrud
    Left = 200
    Top = 160
  end
  object spAllSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT SotrudNo,SotrudName NameSotrud,1 TipNo ,'#39#1084#1077#1085#1077#1076#1078#1077#1088#39' Tip'
      '  FROM Sotrud  WHERE NotWork<>1'
      'union all'
      
        '  SELECT 0 SotrudNo, '#39#1069#1082#1089#1087#1077#1076#1080#1094#1080#1103#39' NameSotrud, 2 TipNo,'#39#1101#1082#1089#1087#1077#1076#1080#1090#1086 +
        #1088#39' Tip'
      'order by %_order')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'NameSotrud'
      end>
    Left = 200
    Top = 104
    object spAllSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object spAllSotrudNameSotrud: TStringField
      FieldName = 'NameSotrud'
      FixedChar = True
      Size = 50
    end
    object spAllSotrudTipNo: TIntegerField
      FieldName = 'TipNo'
    end
    object spAllSotrudTip: TStringField
      FieldName = 'Tip'
      FixedChar = True
      Size = 10
    end
  end
end
