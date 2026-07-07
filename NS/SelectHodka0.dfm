object fmSelectHodka: TfmSelectHodka
  Left = 40
  Top = 197
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1093#1086#1076#1082#1091
  ClientHeight = 558
  ClientWidth = 1094
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 28
    Width = 1094
    Height = 511
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 1092
      Height = 509
      Align = alClient
      DataSource = dsHodka
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'HodkaNo'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1050#1086#1076
          Width = 74
        end
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #8470
          Width = 91
        end
        item
          EditButtons = <>
          FieldName = 'DateHodka'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1044#1072#1090#1072
          Width = 92
        end
        item
          EditButtons = <>
          FieldName = 'CarName'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
          Width = 288
        end
        item
          EditButtons = <>
          FieldName = 'DriverName'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1042#1086#1076#1080#1090#1077#1083#1100
          Width = 250
        end
        item
          EditButtons = <>
          FieldName = 'ExpeditorName'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1069#1082#1089#1087#1077#1076#1080#1090#1086#1088
          Width = 250
        end>
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 1094
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 1090
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 1077
      Height = 24
      AutoSize = True
      ButtonWidth = 24
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 15
        Height = 22
        Caption = ' '#1089' '
      end
      object deBegin: TDateEdit
        Left = 15
        Top = 0
        Width = 109
        Height = 22
        NumGlyphs = 2
        TabOrder = 0
      end
      object Label2: TLabel
        Left = 124
        Top = 0
        Width = 24
        Height = 22
        Caption = ' '#1087#1086' '
      end
      object deEnd: TDateEdit
        Left = 148
        Top = 0
        Width = 102
        Height = 22
        NumGlyphs = 2
        TabOrder = 1
      end
      object ToolButton4: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 258
        Top = 0
        Action = acRefresh
      end
      object ToolButton6: TToolButton
        Left = 282
        Top = 0
        Width = 16
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 298
        Top = 0
        Action = acSelect
        AutoSize = True
      end
      object ToolButton3: TToolButton
        Left = 321
        Top = 0
        Width = 17
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 338
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 539
    Width = 1094
    Height = 19
    Panels = <>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 192
    Top = 149
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 1
      ShortCut = 13
      OnExecute = acSelectExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 37
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 157
    object acRefresh1: TMenuItem
      Action = acRefresh
    end
    object N1: TMenuItem
      Action = acSelect
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsHodka: TDataSource
    DataSet = quHodka
    Left = 120
    Top = 85
  end
  object quHodka: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT HodkaM.HodkaNo, HodkaM.Nom, HodkaM.DateHodka, Cars.CarNam' +
        'e,'
      '       Expeditors.ExpeditorName, Drivers.DriverName'
      
        'FROM   Cars, HodkaM left outer join Drivers ON (Drivers.DriverNo' +
        ' = HodkaM.DriverNo)'
      
        '                    left outer join Expeditors ON (Expeditors.Ex' +
        'peditorNo = HodkaM.ExpeditorNo)'
      'WHERE Cars.CarNo       = HodkaM.CarNo and'
      '      HodkaM.DateHodka >= :DateBegin and'
      '      HodkaM.DateHodka <= :DateEnd'
      'ORDER BY HodkaM.DateHodka, Cars.CarName, HodkaM.Nom'
      ''
      '')
    Macros = <>
    Left = 248
    Top = 69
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
    object quHodkaHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object quHodkaNom: TIntegerField
      FieldName = 'Nom'
    end
    object quHodkaDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quHodkaCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object quHodkaExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quHodkaDriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
  end
end
