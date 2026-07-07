object fmEditNaklMTara: TfmEditNaklMTara
  Left = 468
  Top = 360
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1053#1072#1082#1083#1072#1076#1085#1072#1103
  ClientHeight = 411
  ClientWidth = 610
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 610
    Height = 169
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1072
    end
    object Label2: TLabel
      Left = 128
      Top = 10
      Width = 14
      Height = 17
      Caption = #8470
    end
    object Label3: TLabel
      Left = 473
      Top = 10
      Width = 46
      Height = 17
      Caption = #1057#1091#1084#1084#1072'.'
    end
    object Label5: TLabel
      Left = 20
      Top = 59
      Width = 87
      Height = 17
      Caption = #1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100
    end
    object Label6: TLabel
      Left = 315
      Top = 59
      Width = 79
      Height = 17
      Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
    end
    object Label4: TLabel
      Left = 20
      Top = 108
      Width = 73
      Height = 17
      Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077
    end
    object deDateMove: TDBEdit
      Left = 20
      Top = 30
      Width = 99
      Height = 25
      AutoSelect = False
      DataField = 'DateNakl'
      DataSource = fmNaklMTara.dsNaklMTara
      MaxLength = 10
      TabOrder = 0
    end
    object deNom: TDBEdit
      Left = 128
      Top = 30
      Width = 100
      Height = 25
      DataField = 'Nom'
      DataSource = fmNaklMTara.dsNaklMTara
      TabOrder = 1
    end
    object deSummaIn: TDBEdit
      Left = 473
      Top = 30
      Width = 119
      Height = 25
      TabStop = False
      DataField = 'Summa'
      DataSource = fmNaklMTara.dsNaklMTara
      ReadOnly = True
      TabOrder = 2
    end
    object deNameIn: TDBEdit
      Left = 315
      Top = 79
      Width = 247
      Height = 25
      DataField = 'NameOtdelIn'
      DataSource = fmNaklMTara.dsNaklMTara
      ReadOnly = True
      TabOrder = 5
      OnEnter = deNameInEnter
    end
    object deNameOut: TDBEdit
      Left = 20
      Top = 79
      Width = 257
      Height = 25
      DataField = 'NameOtdelOut'
      DataSource = fmNaklMTara.dsNaklMTara
      ReadOnly = True
      TabOrder = 3
      OnEnter = deNameOutEnter
    end
    object deSpravka: TDBEdit
      Left = 20
      Top = 128
      Width = 572
      Height = 25
      DataField = 'Spravka'
      DataSource = fmNaklMTara.dsNaklMTara
      TabOrder = 7
    end
    object bbOtdelNoOut: TBitBtn
      Left = 276
      Top = 80
      Width = 26
      Height = 25
      Action = acChangeOtdelNoOut
      Caption = '--'
      TabOrder = 4
      TabStop = False
    end
    object bbOtdelNoIn: TBitBtn
      Left = 561
      Top = 80
      Width = 26
      Height = 25
      Action = acChangeOtdelNoIn
      Caption = '--'
      TabOrder = 6
      TabStop = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 361
    Width = 610
    Height = 50
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      610
      50)
    object bbOk: TBitBtn
      Left = 386
      Top = 10
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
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
      Left = 485
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object BitBtn3: TBitBtn
      Left = 276
      Top = 10
      Width = 98
      Height = 31
      Anchors = [akRight, akBottom]
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 2
      OnClick = BitBtn3Click
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF0000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000000000000000BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
        BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD000000000000000000BDBD
        BD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBD
        BD00FFFFFF00BDBDBD00FFFFFF000000FF00FFFFFF000000000000000000FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD00FFFF
        FF00BDBDBD00FFFFFF00BDBDBD00FFFFFF00BDBDBD0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000000000000000000000000000FFFF
        FF0000000000FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF000000000000000000FFFFFF00000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFF
        FF00FFFFFF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF0000000000BDBDBD00FFFFFF0000000000FFFF
        FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00000000000000000000000000000000000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 169
    Width = 610
    Height = 192
    Align = alClient
    DataSource = fmNaklMTara.dsMove
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'MoveNo'
        ReadOnly = True
        Title.Caption = #8470
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 255
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        ReadOnly = True
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 81
        Visible = True
      end>
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 40
    Top = 168
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
    object acChangeOtdelNoOut: TAction
      Caption = '--'
      OnExecute = acChangeOtdelNoOutExecute
    end
    object acChangeOtdelNoIn: TAction
      Caption = '--'
      OnExecute = acChangeOtdelNoInExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 152
    Top = 176
    object N1: TMenuItem
      Action = acAdd
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.514136550900000000
    ReportOptions.LastChange = 38730.430780925930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 376
    Top = 232
    Datasets = <
      item
        DataSet = frxDBMovesTara
        DataSetName = 'frxDBMovesTara'
      end
      item
        DataSet = frxDBNaklMTara
        DataSetName = 'frxDBNaklMTara1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 117.165430000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Top = 3.779530000000001000
          Width = 506.457020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1074#8222#8211' [frxDBNaklMTara1."Nom"] '#1056#1109#1057#8218' [frxDBNaklMT' +
              'ara1."DateNakl"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 15.118120000000000000
          Top = 26.456710000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1057#8218#1056#181#1056#187#1057#1034':')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 15.118120000000000000
          Top = 49.133890000000010000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034':')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 15.118120000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1115#1057#1027#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181':')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 120.944960000000000000
          Top = 26.456710000000000000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklMTara1."NameOtdelOut"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 120.944960000000000000
          Top = 49.133890000000010000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklMTara1."NameOtdelIn"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 120.944960000000000000
          Top = 71.811070000000000000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklMTara1."Spravka"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 158.740260000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779529999999994000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 260.787570000000000000
          Top = 3.779529999999994000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 404.409710000000000000
          Top = 3.779529999999994000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Top = 3.779529999999994000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        DataSet = frxDBMovesTara
        DataSetName = 'frxDBMovesTara'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 37.795300000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBMovesTara."NameTara"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 260.787570000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBMovesTara."Kol"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 404.409710000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBMovesTara."Price"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Width = 408.189240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 408.189240000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklMTara1."Summa"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBMove: TfrxDBDataset
    UserName = 'frxDBMove'
    CloseDataSource = False
    DataSource = fmNaklMTara.dsMove
    Left = 256
    Top = 176
  end
  object frxDBMovesTara: TfrxDBDataset
    UserName = 'frxDBMovesTara'
    CloseDataSource = False
    DataSet = fmNaklMTara.quMovesTara
    Left = 312
    Top = 176
  end
  object frxDBNaklMTara: TfrxDBDataset
    UserName = 'frxDBNaklMTara1'
    CloseDataSource = False
    DataSet = fmNaklMTara.quNaklMTara
    Left = 392
    Top = 176
  end
end
