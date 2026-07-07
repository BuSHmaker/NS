object fmFirmList: TfmFirmList
  Left = 107
  Top = 150
  Width = 851
  Height = 480
  Caption = #1057#1087#1080#1089#1086#1082' '#1092#1080#1088#1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 843
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 839
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 826
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object CEdit: TComboEdit
        Left = 0
        Top = 0
        Width = 289
        Height = 22
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        GlyphKind = gkEllipsis
        NumGlyphs = 1
        ParentFont = False
        TabOrder = 0
        OnButtonClick = CEditButtonClick
      end
      object ToolButton5: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object tbExec: TToolButton
        Left = 297
        Top = 0
        Action = acRun
        Caption = #1057#1087#1080#1089#1086#1082
      end
      object ToolButton2: TToolButton
        Left = 320
        Top = 0
        Action = acExcel
      end
      object ToolButton4: TToolButton
        Left = 343
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 843
    Height = 425
    Align = alClient
    DataSource = dsListFirm
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1050#1086#1076' '#1074' '#1041#1058#1058
      end
      item
        EditButtons = <>
        FieldName = 'NotWorkPTP'
        Footers = <>
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'TradePointName'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1058#1058
        Width = 450
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1040#1076#1088#1077#1089
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'PostNo'
        Footers = <>
        Title.Caption = #1050#1086#1076' '#1082#1083#1080#1077#1085#1090#1072
        Width = 75
      end
      item
        EditButtons = <>
        FieldName = 'AddressNo'
        Footers = <>
        Title.Caption = #1050#1086#1076' '#1072#1076#1088#1077#1089#1072
        Width = 74
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 480
    Top = 80
    object acRun: TAction
      Caption = #1044#1086#1083#1075
      Hint = #1057#1092#1086#1088#1084#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 1
      OnExecute = acRunExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = tbExitClick
    end
    object acExcel: TAction
      Caption = #1057#1073#1088#1086#1089' '#1074' Excel'
      ImageIndex = 22
      OnExecute = acExcelExecute
    end
  end
  object quListFirm: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT PTP.TradePointNo,PTP.NotWork NotWorkPTP,TradePointName,Po' +
        'stNo,AddressNo,Name,Address,Main.NotWork'
      'FROM'
      ' (SELECT TP.TradePointNo, NotWork,TradePointName'
      ' FROM TradePoint TP, PTP.dbo.EmployeeTradePoint ETP'
      ' WHERE TP.TradePointNo= ETP.TradePointNo'
      '  and  ETP.EmployeeNo = :EmployeeNo) as PTP'
      '   full outer join'
      
        ' (SELECT P.PostNo,AP.AddressNo,AP.NotWork,AP.TradePointNo,P.Name' +
        ', AP.Address '
      ' FROM AddressPostToSotrud APS, AddressPost AP, Post P'
      ' WHERE APS.SotrudNo = :SotrudNo'
      '  and P.PostNo = AP.PostNo'
      '  and APS.PostNo = P.PostNo'
      '  and APS.AddressNo = AP.AddressNo) as Main'
      '  on PTP.TradePointNo = Main.TradePointNo'
      'WHERE %_Where'
      'ORDER BY ISNULL(TradePointName,'#39#1103#1103#1103#39'),ISNULL(Name,'#39#39')')
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 336
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'EmployeeNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quListFirmTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
    end
    object quListFirmTradePointName: TStringField
      FieldName = 'TradePointName'
      FixedChar = True
      Size = 100
    end
    object quListFirmPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quListFirmAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quListFirmName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quListFirmAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quListFirmNotWorkPTP: TBooleanField
      FieldName = 'NotWorkPTP'
    end
    object quListFirmNotWork: TBooleanField
      FieldName = 'NotWork'
    end
  end
  object dsListFirm: TDataSource
    DataSet = quListFirm
    Left = 336
    Top = 208
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 120
    Top = 88
  end
  object PopupMenu1: TPopupMenu
    Left = 592
    Top = 88
    object N1: TMenuItem
      Action = acPTP
    end
    object N2: TMenuItem
      Action = acAddressPost
    end
    object N3: TMenuItem
      Action = acPTP_AddressPost
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = acAll
    end
  end
  object ActionList2: TActionList
    Images = dmDataModule.ImageList1
    Left = 592
    Top = 136
    object acPTP: TAction
      Caption = #1058#1086#1095#1082#1080' '#1080#1079' '#1041#1058#1058
      ShortCut = 8304
      OnExecute = acPTPExecute
    end
    object acAddressPost: TAction
      Caption = #1058#1086#1095#1082#1080' '#1074' '#1101#1090#1086#1081' '#1073#1072#1079#1077
      ShortCut = 8305
      OnExecute = acAddressPostExecute
    end
    object acPTP_AddressPost: TAction
      Caption = #1057#1086#1074#1087#1072#1076#1072#1102#1097#1080#1077' '#1090#1086#1095#1082#1080
      ShortCut = 8306
      OnExecute = acPTP_AddressPostExecute
    end
    object acAll: TAction
      Caption = #1042#1089#1077' '#1090#1086#1095#1082#1080
      OnExecute = acAllExecute
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 312
    Top = 80
  end
end
