object fmTaraForPrih: TfmTaraForPrih
  Left = 182
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1058#1072#1088#1072
  ClientHeight = 425
  ClientWidth = 493
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDestroy = FormDestroy
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 295
    Width = 493
    Height = 130
    Align = alBottom
    TabOrder = 1
    object Bevel1: TBevel
      Left = 20
      Top = 10
      Width = 444
      Height = 70
    end
    object Label1: TLabel
      Left = 39
      Top = 20
      Width = 78
      Height = 17
      Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
    end
    object Label2: TLabel
      Left = 187
      Top = 20
      Width = 35
      Height = 17
      Caption = #1062#1077#1085#1072
    end
    object Label3: TLabel
      Left = 270
      Top = 20
      Width = 62
      Height = 17
      Caption = #1058#1080#1087' '#1090#1072#1088#1099
    end
    object bbOk: TBitBtn
      Left = 145
      Top = 89
      Width = 92
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 2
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
    object bbCancel: TBitBtn
      Left = 271
      Top = 89
      Width = 92
      Height = 30
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 3
      Kind = bkCancel
    end
    object ceKol: TCurrencyEdit
      Left = 39
      Top = 39
      Width = 80
      Height = 26
      AutoSize = False
      DisplayFormat = '0'
      TabOrder = 0
      ZeroEmpty = False
    end
    object cbTipTara: TComboBox
      Left = 270
      Top = 39
      Width = 179
      Height = 25
      Style = csDropDownList
      ItemHeight = 17
      TabOrder = 1
    end
    object dePrice: TCurrencyEdit
      Left = 158
      Top = 39
      Width = 80
      Height = 26
      AutoSize = False
      DisplayFormat = ',0.00;-,0.00'
      TabOrder = 4
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 493
    Height = 295
    Align = alClient
    DataSource = dmDataModule.dsTara
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnExit = RxDBGrid1Exit
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'TaraNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 280
        Visible = True
      end>
  end
end
