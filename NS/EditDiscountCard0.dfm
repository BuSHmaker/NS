object fmEditDiscountCard: TfmEditDiscountCard
  Left = 205
  Top = 103
  ActiveControl = deDiscountCardNo
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Дисконтная карточка'
  ClientHeight = 248
  ClientWidth = 471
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
    Width = 471
    Height = 207
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 11
      Height = 13
      Caption = '№'
    end
    object Label2: TLabel
      Left = 128
      Top = 8
      Width = 49
      Height = 13
      Caption = 'Владелец'
    end
    object Label3: TLabel
      Left = 96
      Top = 48
      Width = 37
      Height = 13
      Caption = 'Фирма'
    end
    object Label4: TLabel
      Left = 16
      Top = 88
      Width = 31
      Height = 13
      Caption = 'Адрес'
    end
    object Label5: TLabel
      Left = 16
      Top = 48
      Width = 66
      Height = 13
      Caption = 'Дата выдачи'
    end
    object Label6: TLabel
      Left = 16
      Top = 128
      Width = 63
      Height = 13
      Caption = 'Примечание'
    end
    object deDiscountCardNo: TDBEdit
      Left = 16
      Top = 24
      Width = 97
      Height = 21
      AutoSelect = False
      DataField = 'DiscountCardNo'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 0
    end
    object deDiscountCardName: TDBEdit
      Left = 128
      Top = 24
      Width = 329
      Height = 21
      DataField = 'DiscountCardName'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 1
    end
    object deNameFirm: TDBEdit
      Left = 96
      Top = 64
      Width = 289
      Height = 21
      DataField = 'NameFirm'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 3
    end
    object deAddress: TDBEdit
      Left = 16
      Top = 104
      Width = 369
      Height = 21
      DataField = 'Address'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 4
    end
    object deDateCard: TDBEdit
      Left = 16
      Top = 64
      Width = 73
      Height = 21
      DataField = 'DateCard'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 2
    end
    object deDescription: TDBEdit
      Left = 16
      Top = 144
      Width = 369
      Height = 21
      DataField = 'Description'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 5
    end
    object cbLocked: TDBCheckBox
      Left = 16
      Top = 176
      Width = 97
      Height = 17
      Caption = 'Заблокирована'
      DataField = 'Locked'
      DataSource = fmDiscountCards.dsDiscountCards
      TabOrder = 6
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 207
    Width = 471
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 200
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
      Left = 296
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
