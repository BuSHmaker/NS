object fmTovarForKart: TfmTovarForKart
  Left = 98
  Top = 152
  Width = 557
  Height = 428
  Caption = #1058#1086#1074#1072#1088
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
    Width = 549
    Height = 353
    Align = alClient
    DataSource = dmDataModule.dsTovar
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Width = 33
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VidName'
        Title.Caption = #1042#1080#1076
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 208
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EdIzm'
        Title.Caption = #1077#1076'.'#1080#1079#1084
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPerPak'
        Title.Caption = #1042' '#1103#1097#1080#1082#1077
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MonVidName'
        Title.Caption = #1042#1080#1076' '#1084#1086#1085#1086#1087#1086#1083#1080#1103
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Liters'
        Title.Caption = #1025#1084#1082'.('#1083')'
        Width = 40
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 353
    Width = 549
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 432
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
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
    object bbKart: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      TabOrder = 1
      OnClick = bbKartClick
    end
  end
end
