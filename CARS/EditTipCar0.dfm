object fmEditTipCar: TfmEditTipCar
  Left = 396
  Top = 181
  Width = 341
  Height = 508
  Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1090#1080#1087#1072' '#1072#1074#1090#1086#1084#1086#1073#1080#1083#1103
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
  object Panel2: TPanel
    Left = 0
    Top = 422
    Width = 325
    Height = 47
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 80
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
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
      Left = 192
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 325
    Height = 422
    Align = alClient
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 19
      Height = 13
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 16
      Top = 48
      Width = 50
      Height = 13
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    end
    object Label3: TLabel
      Left = 16
      Top = 104
      Width = 36
      Height = 13
      Caption = #1042#1077#1089', '#1082#1075
    end
    object Label4: TLabel
      Left = 184
      Top = 104
      Width = 47
      Height = 13
      Caption = #1044#1083#1080#1085#1072', '#1084
    end
    object Label5: TLabel
      Left = 16
      Top = 152
      Width = 53
      Height = 13
      Caption = #1064#1080#1088#1080#1085#1072', '#1084
    end
    object Label6: TLabel
      Left = 184
      Top = 152
      Width = 52
      Height = 13
      Caption = #1042#1099#1089#1086#1090#1072', '#1084
    end
    object Label7: TLabel
      Left = 16
      Top = 240
      Width = 39
      Height = 13
      Caption = 'FixCosts'
    end
    object Label8: TLabel
      Left = 184
      Top = 240
      Width = 42
      Height = 13
      Caption = 'VarCosts'
    end
    object Label9: TLabel
      Left = 16
      Top = 288
      Width = 55
      Height = 13
      Caption = 'SumWeight'
    end
    object Label10: TLabel
      Left = 184
      Top = 288
      Width = 40
      Height = 13
      Caption = 'SumPak'
    end
    object Label11: TLabel
      Left = 16
      Top = 344
      Width = 36
      Height = 13
      Caption = 'TipCalc'
    end
    object deTipNo: TDBEdit
      Left = 16
      Top = 24
      Width = 73
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'TipNo'
      DataSource = fmTipCars.dsTipCars
      ReadOnly = True
      TabOrder = 0
    end
    object deTipName: TDBEdit
      Left = 16
      Top = 64
      Width = 281
      Height = 21
      DataField = 'TipName'
      DataSource = fmTipCars.dsTipCars
      TabOrder = 1
    end
    object dblcbCarWeight: TRxDBCalcEdit
      Left = 16
      Top = 120
      Width = 113
      Height = 21
      DataField = 'CarWeight'
      DataSource = fmTipCars.dsTipCars
      DecimalPlaces = 0
      NumGlyphs = 2
      TabOrder = 2
    end
    object dblcbCarLength: TRxDBCalcEdit
      Left = 184
      Top = 120
      Width = 113
      Height = 21
      DataField = 'CarLength'
      DataSource = fmTipCars.dsTipCars
      DisplayFormat = ',0.00'
      NumGlyphs = 2
      TabOrder = 3
    end
    object dblcbCarWidth: TRxDBCalcEdit
      Left = 16
      Top = 168
      Width = 113
      Height = 21
      DataField = 'CarWidth'
      DataSource = fmTipCars.dsTipCars
      DisplayFormat = ',0.00'
      NumGlyphs = 2
      TabOrder = 4
    end
    object dblcbCarHeight: TRxDBCalcEdit
      Left = 184
      Top = 168
      Width = 113
      Height = 21
      DataField = 'CarHeight'
      DataSource = fmTipCars.dsTipCars
      DisplayFormat = ',0.00'
      NumGlyphs = 2
      TabOrder = 5
    end
    object dblcbFixCosts: TRxDBCalcEdit
      Left = 16
      Top = 261
      Width = 113
      Height = 21
      TabStop = False
      DataField = 'FixCosts'
      DataSource = fmTipCars.dsTipCars
      DecimalPlaces = 3
      DisplayFormat = ',0.###'
      Enabled = False
      NumGlyphs = 2
      TabOrder = 6
    end
    object dblcbVarCosts: TRxDBCalcEdit
      Left = 184
      Top = 261
      Width = 113
      Height = 21
      TabStop = False
      DataField = 'VarCosts'
      DataSource = fmTipCars.dsTipCars
      DecimalPlaces = 3
      DisplayFormat = ',0.###'
      Enabled = False
      NumGlyphs = 2
      TabOrder = 7
    end
    object dblcbSumWeight: TRxDBCalcEdit
      Left = 16
      Top = 309
      Width = 113
      Height = 21
      TabStop = False
      DataField = 'SumWeight'
      DataSource = fmTipCars.dsTipCars
      DecimalPlaces = 3
      DisplayFormat = ',0.###'
      Enabled = False
      NumGlyphs = 2
      TabOrder = 8
    end
    object dblcbSumPak: TRxDBCalcEdit
      Left = 184
      Top = 309
      Width = 113
      Height = 21
      TabStop = False
      DataField = 'SumPak'
      DataSource = fmTipCars.dsTipCars
      DecimalPlaces = 0
      DisplayFormat = ',0'
      Enabled = False
      NumGlyphs = 2
      TabOrder = 9
    end
    object deTipCalc: TDBEdit
      Left = 16
      Top = 360
      Width = 113
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'TipCalc'
      DataSource = fmTipCars.dsTipCars
      Enabled = False
      TabOrder = 10
    end
  end
end
