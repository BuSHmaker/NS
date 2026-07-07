object fmTovarOnPostAddress: TfmTovarOnPostAddress
  Left = 42
  Top = 47
  AutoScroll = False
  Caption = #1054#1090#1075#1088#1091#1079#1082#1072' '#1090#1086#1074#1072#1088#1072' '#1087#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084
  ClientHeight = 566
  ClientWidth = 881
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 16
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 881
    Height = 53
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 877
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 23
        Width = 877
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 864
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 49
        Height = 22
        AutoSize = False
        Caption = #1055#1077#1088#1080#1086#1076
      end
      object ToolButton1: TToolButton
        Left = 49
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object deDateBegin: TDateEdit
        Left = 57
        Top = 0
        Width = 104
        Height = 22
        NumGlyphs = 2
        TabOrder = 0
      end
      object ToolButton2: TToolButton
        Left = 161
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object deDateEnd: TDateEdit
        Left = 169
        Top = 0
        Width = 104
        Height = 22
        NumGlyphs = 2
        TabOrder = 1
      end
      object ToolButton4: TToolButton
        Left = 273
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 281
        Top = 0
        Action = acStart
      end
      object ToolButton10: TToolButton
        Left = 304
        Top = 0
        Action = acPrint
      end
      object ToolButton5: TToolButton
        Left = 327
        Top = 0
        Action = acExit
        Caption = 'f'
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 864
      Height = 23
      AutoSize = True
      ButtonHeight = 21
      Caption = 'ToolBar2'
      Flat = True
      TabOrder = 1
      object Label2: TLabel
        Left = 0
        Top = 0
        Width = 57
        Height = 21
        AutoSize = False
        Caption = #1060#1080#1083#1100#1090#1088#1099':'
      end
      object ToolButton6: TToolButton
        Left = 57
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        Style = tbsSeparator
      end
      object Label3: TLabel
        Left = 65
        Top = 0
        Width = 56
        Height = 21
        AutoSize = False
        Caption = #1055#1086' '#1073#1088#1077#1085#1076#1091
      end
      object ToolButton7: TToolButton
        Left = 121
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object cbCompany: TComboBox
        Left = 129
        Top = 0
        Width = 217
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 0
        OnChange = cbSotrudChange
      end
      object ToolButton8: TToolButton
        Left = 346
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object Label4: TLabel
        Left = 354
        Top = 0
        Width = 63
        Height = 21
        AutoSize = False
        Caption = #1055#1086' '#1072#1075#1077#1085#1090#1091
      end
      object ToolButton9: TToolButton
        Left = 417
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object cbSotrud: TComboBox
        Left = 425
        Top = 0
        Width = 216
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 1
        OnChange = cbSotrudChange
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 547
    Width = 881
    Height = 19
    Panels = <>
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 53
    Width = 881
    Height = 494
    Align = alClient
    DataSource = dsRashod
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 204
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Width = 182
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 211
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOut'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 66
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 400
    Top = 112
    object acStart: TAction
      Caption = 'acStart'
      ImageIndex = 1
      OnExecute = acStartExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName,'
      '       Tovar.NameTovar,'
      '       Company.CompanyName,'
      '       Post.Name,'
      '       AddressPost.Address,'
      
        '       SUM(Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL' +
        '(KolAdd,0)) Kol,'
      
        '       SUM((Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNUL' +
        'L(KolAdd,0))*PriceOut) SummaOut'
      
        'from NaklR left outer join Sotrud on NaklR.SotrudNo=Sotrud.Sotru' +
        'dNo,'
      '     Rashod,Tovar,Company,Post,AddressPost'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd and'
      '      NaklR.Buh<>4 and '
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      NaklR.PostNo=Post.PostNo and'
      '      NaklR.PostNo=AddressPost.PostNo and'
      '      NaklR.AddressNo=AddressPost.AddressNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Tovar.CompanyNo=Company.CompanyNo'
      '      and %_Sotruds'
      
        'group by Sotrud.SotrudName,Tovar.NameTovar,Company.CompanyName,P' +
        'ost.Name,AddressPost.Address'
      'order by %_order')
    Macros = <
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 
          'Sotrud.SotrudName,Post.Name,AddressPost.Address,Company.CompanyN' +
          'ame,Tovar.NameTovar'
      end>
    Left = 136
    Top = 96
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
    object quRashodSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quRashodName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 32
      Size = 7
    end
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 136
    Top = 152
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsRashod
    Left = 136
    Top = 232
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38737.765576342600000000
    ReportOptions.LastChange = 38783.498856689820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 128
    Top = 304
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.001250000000000000
      RightMargin = 10.001250000000000000
      TopMargin = 10.001250000000000000
      BottomMargin = 10.001250000000000000
      object GroupHeader1: TfrxGroupHeader
        Height = 20.000000000000000000
        Top = 60.000000000000000000
        Width = 718.101251175000100000
        Condition = 'frxDBDataset1."SotrudName"'
        object Memo1: TfrxMemoView
          Top = 4.000000000000000000
          Width = 652.000000000000000000
          Height = 16.000000000000000000
          DataField = 'SotrudName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."SotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 16.000000000000000000
        Top = 200.000000000000000000
        Width = 718.101251175000100000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo2: TfrxMemoView
          Width = 188.000000000000000000
          Height = 16.000000000000000000
          DataField = 'CompanyName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."CompanyName"]')
        end
        object Memo3: TfrxMemoView
          Left = 188.000000000000000000
          Width = 304.000000000000000000
          Height = 16.000000000000000000
          DataField = 'NameTovar'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NameTovar"]')
        end
        object Memo4: TfrxMemoView
          Left = 492.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."Kol"]')
        end
        object Memo5: TfrxMemoView
          Left = 572.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          DataField = 'SummaOut'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaOut"]')
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 16.000000000000000000
        Top = 104.000000000000000000
        Width = 718.101251175000100000
        Condition = '<frxDBDataset1."Name">+<frxDBDataset1."Address">'
        object Memo6: TfrxMemoView
          Width = 652.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."Name"]->[frxDBDataset1."Address"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 20.000000000000000000
        Top = 252.000000000000000000
        Width = 718.101251175000100000
        object Memo7: TfrxMemoView
          Left = 492.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."Kol">)]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 572.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaOut">)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Width = 492.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 16.000000000000000000
        Top = 156.000000000000000000
        Width = 718.101251175000100000
        object Memo10: TfrxMemoView
          Width = 188.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 188.000000000000000000
          Width = 304.000000000000000000
          Height = 16.000000000000000000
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
        object Memo12: TfrxMemoView
          Left = 492.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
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
        object Memo13: TfrxMemoView
          Left = 572.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 20.000000000000000000
        Top = 292.000000000000000000
        Width = 718.101251175000100000
        object Memo14: TfrxMemoView
          Left = 492.000000000000000000
          Top = 4.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."Kol">)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 572.000000000000000000
          Top = 4.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaOut">)]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Top = 4.000000000000000000
          Width = 492.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 20.000000000000000000
        Top = 16.000000000000000000
        Width = 718.101251175000100000
        object Memo17: TfrxMemoView
          Width = 668.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
    end
  end
  object quCompany: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyName'
      'from Company'
      'order by CompanyName')
    Left = 280
    Top = 168
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudName'
      'from Sotrud'
      'where NotWork=0'
      '   %_Groups'
      'order by SotrudName'
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_Groups'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 272
    Top = 104
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
end
