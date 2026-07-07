object fmBudgetReCalc: TfmBudgetReCalc
  Left = 270
  Top = 149
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1055#1077#1088#1077#1089#1095#1077#1090' '#1073#1102#1076#1078#1077#1090#1085#1099#1093' '#1076#1072#1085#1085#1099#1093
  ClientHeight = 420
  ClientWidth = 561
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 561
    Height = 420
    Align = alClient
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 320
      Top = 368
      Width = 99
      Height = 25
      Caption = #1055#1077#1088#1077#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 440
      Top = 368
      Width = 99
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object GroupBox1: TGroupBox
      Left = 10
      Top = 69
      Width = 537
      Height = 48
      Caption = ' '#1054#1088#1075#1072#1085#1080#1079#1072#1094#1080#1080' '
      TabOrder = 5
      DesignSize = (
        537
        48)
      object cbeOrganization: TComboEdit
        Left = 8
        Top = 16
        Width = 519
        Height = 22
        Hint = #1054#1088#1075#1072#1085#1080#1079#1072#1094#1080#1080
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeOrganization'
      end
    end
    object GroupBox2: TGroupBox
      Left = 10
      Top = 123
      Width = 537
      Height = 49
      Caption = ' '#1043#1086#1088#1086#1076' '
      TabOrder = 6
      DesignSize = (
        537
        49)
      object cbePlace: TComboEdit
        Left = 8
        Top = 16
        Width = 521
        Height = 22
        Hint = #1043#1086#1088#1086#1076#1072
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbePlace'
      end
    end
    object GroupBox4: TGroupBox
      Left = 11
      Top = 294
      Width = 537
      Height = 49
      Caption = ' '#1058#1080#1087#1099' '#1086#1087#1083#1072#1090#1099' '
      TabOrder = 8
      DesignSize = (
        537
        49)
      object cbeBuh: TComboEdit
        Left = 8
        Top = 18
        Width = 521
        Height = 21
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeBuh'
      end
    end
    object GroupBox3: TGroupBox
      Left = 11
      Top = 180
      Width = 537
      Height = 52
      Caption = #1058#1080#1087#1099' '#1088#1072#1089#1093#1086#1076#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      TabOrder = 7
      DesignSize = (
        537
        52)
      object cbeVidNaklR: TComboEdit
        Left = 8
        Top = 18
        Width = 521
        Height = 21
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeVidNaklR'
      end
    end
    object StaticText1: TStaticText
      Left = 16
      Top = 383
      Width = 4
      Height = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object Animate1: TAnimate
      Left = 216
      Top = 359
      Width = 80
      Height = 50
      CommonAVI = aviFindFolder
      StopFrame = 29
    end
    object GroupBox5: TGroupBox
      Left = 10
      Top = 8
      Width = 303
      Height = 57
      Caption = ' '#1055#1077#1088#1080#1086#1076' '#1087#1077#1088#1077#1089#1095#1077#1090#1072' '
      TabOrder = 12
      object Label1: TLabel
        Left = 14
        Top = 24
        Width = 6
        Height = 13
        Caption = #1089
      end
      object Label2: TLabel
        Left = 150
        Top = 25
        Width = 12
        Height = 13
        Caption = #1087#1086
      end
      object deBegin: TDateEdit
        Left = 32
        Top = 22
        Width = 105
        Height = 21
        NumGlyphs = 2
        TabOrder = 0
      end
      object deEnd: TDateEdit
        Left = 184
        Top = 22
        Width = 97
        Height = 21
        NumGlyphs = 2
        TabOrder = 1
      end
    end
    object clbVidNaklR: TCheckListBox
      Left = 240
      Top = 24
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 3
      Visible = False
    end
    object clbOrganization: TCheckListBox
      Left = 368
      Top = 24
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 4
      Visible = False
    end
    object clbBuh: TCheckListBox
      Left = 168
      Top = 152
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 9
      Visible = False
    end
    object clbPlace: TCheckListBox
      Left = 104
      Top = 24
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 2
      Visible = False
    end
    object GroupBox6: TGroupBox
      Left = 11
      Top = 237
      Width = 537
      Height = 52
      Caption = #1058#1080#1087#1099' '#1087#1088#1080#1093#1086#1076#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      TabOrder = 13
      DesignSize = (
        537
        52)
      object cbeVidNaklP: TComboEdit
        Left = 8
        Top = 18
        Width = 521
        Height = 21
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeVidNaklP'
      end
    end
    object clbVidNaklP: TCheckListBox
      Left = 264
      Top = 168
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 14
      Visible = False
    end
  end
  object spBudget_Recount: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Budget_Recount'
    Left = 304
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNaklP'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
      end>
  end
end
