object fmPosttoMatrix: TfmPosttoMatrix
  Left = 296
  Top = 106
  Width = 504
  Height = 480
  BorderIcons = [biSystemMenu]
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 496
    Height = 408
    Align = alClient
    TabOrder = 0
    object CLBox: TCheckListBox
      Left = 2
      Top = 15
      Width = 492
      Height = 391
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 13
      ParentFont = False
      TabOrder = 0
      OnKeyDown = CLBoxKeyDown
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 408
    Width = 496
    Height = 45
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 407
      Top = 12
      Width = 82
      Height = 25
      Cancel = True
      Caption = #1047#1072#1082#1088#1099#1090#1100
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 324
      Top = 13
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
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
  object QDataPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select P.Name , P.PostNo,AP.AddressNo, AP.Address'
      ' From Post as P, AddressPostToSotrud as APTS, AddressPost as AP'
      ' Where (APTS.SotrudNo=:Sot) and'
      '        (P.PostNo=APTS.PostNo) and'
      '        (AP.PostNo=APTS.PostNo) and'
      '        (AP.AddressNo=APTS.AddressNo)'
      'Group by P.Name ,P.PostNo, AP.Address,AP.AddressNo'
      'order by  P.Name, AP.Address')
    Macros = <>
    Left = 40
    Top = 152
    ParamData = <
      item
        DataType = ftString
        Name = 'Sot'
        ParamType = ptInput
        Value = '25'
      end>
    object QDataPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object QDataPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object QDataPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object QDataPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
end
