object fmEditOtherDoc: TfmEditOtherDoc
  Left = 205
  Top = 103
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Документ'
  ClientHeight = 181
  ClientWidth = 474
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
    Top = 0
    Width = 474
    Height = 140
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 26
      Height = 13
      Caption = 'Дата'
    end
    object Label2: TLabel
      Left = 328
      Top = 48
      Width = 19
      Height = 13
      Caption = 'Тип'
    end
    object Label3: TLabel
      Left = 224
      Top = 8
      Width = 43
      Height = 13
      Caption = 'Партнер'
    end
    object Label4: TLabel
      Left = 24
      Top = 48
      Width = 34
      Height = 13
      Caption = 'Сумма'
    end
    object Label5: TLabel
      Left = 168
      Top = 48
      Width = 19
      Height = 13
      Caption = 'Вид'
    end
    object Label6: TLabel
      Left = 24
      Top = 88
      Width = 43
      Height = 13
      Caption = 'Справка'
    end
    object deDateDoc: TDBEdit
      Left = 24
      Top = 24
      Width = 81
      Height = 21
      AutoSelect = False
      DataField = 'DateDoc'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 0
    end
    object deSumma: TDBEdit
      Left = 24
      Top = 64
      Width = 121
      Height = 21
      DataField = 'Summa'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 3
    end
    object deNamePost: TDBEdit
      Left = 224
      Top = 24
      Width = 217
      Height = 21
      AutoSelect = False
      DataField = 'Name'
      DataSource = fmOtherDoc.dsOtherDoc
      ReadOnly = True
      TabOrder = 2
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
      OnKeyDown = deNamePostKeyDown
    end
    object lcTipName: TDBLookupComboBox
      Left = 120
      Top = 24
      Width = 97
      Height = 21
      DataField = 'TipName'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 1
    end
    object lcTipOtherDoc: TDBLookupComboBox
      Left = 168
      Top = 64
      Width = 145
      Height = 21
      DataField = 'NameTipOtherDoc'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 4
    end
    object deSpravka: TDBEdit
      Left = 24
      Top = 104
      Width = 417
      Height = 21
      DataField = 'Spravka'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 6
    end
    object lcNameBuh: TDBLookupComboBox
      Left = 328
      Top = 64
      Width = 113
      Height = 21
      DataField = 'NameBuh'
      DataSource = fmOtherDoc.dsOtherDoc
      TabOrder = 5
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 140
    Width = 474
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 264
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
    object bbCancel: TBitBtn
      Left = 360
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
