object fmSelectTovarGroup: TfmSelectTovarGroup
  Left = 221
  Top = 206
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086#1088' '#1075#1088#1091#1087#1087' '#1090#1086#1074#1072#1088#1086#1074
  ClientHeight = 387
  ClientWidth = 323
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
  object Panel1: TPanel
    Left = 0
    Top = 347
    Width = 323
    Height = 40
    Align = alBottom
    TabOrder = 1
    object bbCancel: TBitBtn
      Left = 184
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbOk: TBitBtn
      Left = 64
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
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
    object BitBtn2: TBitBtn
      Left = 24
      Top = 48
      Width = 185
      Height = 25
      Caption = #1055#1086#1084#1077#1090#1080#1090#1100' '#1074#1089#1077#1093' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
      TabOrder = 2
    end
  end
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 0
    Width = 323
    Height = 347
    Align = alClient
    DataSource = dsTovarGroup
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TovarGroupNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 65
      end
      item
        EditButtons = <>
        FieldName = 'TovarGroupName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 217
      end>
  end
  object dsTovarGroup: TDataSource
    DataSet = quTovarGroup
    Left = 136
    Top = 112
  end
  object quTovarGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TovarGroupNo,TovarGroupName'
      'from TovarGroup'
      'where %_where'
      'order by %_order')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'TovarGroupName'
      end>
    Left = 136
    Top = 48
    object quTovarGroupTovarGroupNo: TAutoIncField
      FieldName = 'TovarGroupNo'
      Origin = 'BASE.TovarGroup.TovarGroupNo'
    end
    object quTovarGroupTovarGroupName: TStringField
      FieldName = 'TovarGroupName'
      Origin = 'BASE.TovarGroup.TovarGroupName'
      FixedChar = True
      Size = 200
    end
  end
end
