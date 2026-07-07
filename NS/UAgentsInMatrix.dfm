object fmAgentsInMatrix: TfmAgentsInMatrix
  Left = 244
  Top = 118
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1040#1075#1077#1085#1090#1099
  ClientHeight = 453
  ClientWidth = 529
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 529
    Height = 408
    Align = alClient
    DataSource = DataSource1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnKeyDown = DBGridEh1KeyDown
    OnKeyUp = DBGridEh1KeyUp
    Columns = <
      item
        EditButtons = <>
        FieldName = 'Datematrix'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1044#1072#1090#1072
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1040#1075#1077#1085#1090
        Width = 400
      end
      item
        EditButtons = <>
        FieldName = 'MatrixNo'
        Footers = <>
        Visible = False
      end>
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 408
    Width = 529
    Height = 45
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Tag = 1
      Left = 440
      Top = 13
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
  end
  object QAgentsToDate: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select M.MatrixNo,M.Datematrix, S.SotrudName     '
      'from Matrix as M, Sotrud as S'
      'where (S.SotrudNo=M.SotrudNo)  and'
      '           (M.Datematrix>=:DateBegin) and'
      '           (M.Datematrix<=:DateEnd) '
      'order by  M.Datematrix')
    Macros = <>
    Left = 320
    Top = 184
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object QAgentsToDateMatrixNo: TAutoIncField
      FieldName = 'MatrixNo'
    end
    object QAgentsToDateDatematrix: TDateTimeField
      FieldName = 'Datematrix'
    end
    object QAgentsToDateSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object DataSource1: TDataSource
    DataSet = QAgentsToDate
    Left = 136
    Top = 184
  end
  object QAgentsSelection: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select M.MatrixNo,M.Datematrix, S.SotrudName     '
      'from Matrix as M, Sotrud as S'
      'where (M.SotrudNo=:SotrudNo) and'
      '     (S.SotrudNo=M.SotrudNo)'
      ''
      'order by  M.Datematrix')
    Macros = <>
    Left = 176
    Top = 264
    ParamData = <
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object QAgentsSelectionMatrixNo: TAutoIncField
      FieldName = 'MatrixNo'
    end
    object QAgentsSelectionDatematrix: TDateTimeField
      FieldName = 'Datematrix'
    end
    object QAgentsSelectionSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
end
