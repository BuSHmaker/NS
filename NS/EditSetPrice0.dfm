object fmEditSetPrice: TfmEditSetPrice
  Left = 94
  Top = 210
  BorderStyle = bsSingle
  Caption = #1059#1089#1090#1072#1085#1086#1074#1082#1072' '#1094#1077#1085
  ClientHeight = 447
  ClientWidth = 944
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  PixelsPerInch = 120
  TextHeight = 17
  object Label9: TLabel
    Left = 10
    Top = 167
    Width = 117
    Height = 17
    Caption = #1044#1072#1090#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 50
    Width = 944
    Height = 346
    ActivePage = tsMain
    Align = alClient
    TabOrder = 1
    object tsMain: TTabSheet
      Caption = #1054#1089#1085#1086#1074#1085#1072#1103
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 936
        Height = 314
        Align = alClient
        TabOrder = 0
        object Label3: TLabel
          Left = 10
          Top = 20
          Width = 63
          Height = 17
          Caption = #1058#1080#1087#1099' '#1094#1077#1085
        end
        object Label4: TLabel
          Left = 10
          Top = 69
          Width = 76
          Height = 17
          Caption = #1050#1086#1085#1090#1088#1072#1075#1077#1085#1090
        end
        object Label5: TLabel
          Left = 463
          Top = 69
          Width = 99
          Height = 17
          Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1103
        end
        object Label6: TLabel
          Left = 10
          Top = 118
          Width = 90
          Height = 17
          Caption = #1050#1086#1084#1084#1077#1085#1090#1072#1088#1080#1081
        end
        object Label7: TLabel
          Left = 10
          Top = 167
          Width = 117
          Height = 17
          Caption = #1044#1072#1090#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
        end
        object Label8: TLabel
          Left = 294
          Top = 167
          Width = 122
          Height = 17
          Caption = #1040#1074#1090#1086#1088' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
        end
        object Label10: TLabel
          Left = 294
          Top = 207
          Width = 113
          Height = 17
          Caption = #1040#1074#1090#1086#1088' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
        end
        object Label11: TLabel
          Left = 10
          Top = 199
          Width = 104
          Height = 34
          Caption = #1044#1072#1090#1072' '#1089#1086#1079#1076#1072#1085#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
          WordWrap = True
        end
        object ccbColnPrice: TcxCheckComboBox
          Left = 106
          Top = 20
          Properties.EmptySelectionText = ' '
          Properties.DropDownRows = 20
          Properties.Items = <>
          Properties.OnClickCheck = ccbColnPricePropertiesClickCheck
          TabOrder = 0
          OnKeyDown = ccbColnPriceKeyDown
          Width = 819
        end
        object deSpravka: TDBEdit
          Left = 106
          Top = 113
          Width = 474
          Height = 25
          DataField = 'Spravka'
          DataSource = fmSetPrice.dsSetPrice
          TabOrder = 1
        end
        object deDateSetPrice: TDBEdit
          Left = 144
          Top = 162
          Width = 139
          Height = 25
          DataField = 'DateSetPrice'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 2
        end
        object deUserSetPrice: TDBEdit
          Left = 436
          Top = 162
          Width = 198
          Height = 25
          DataField = 'UserName1'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 3
        end
        object deDateInsert: TDBEdit
          Left = 144
          Top = 202
          Width = 139
          Height = 25
          DataField = 'DateInsert'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 4
        end
        object deUserName: TDBEdit
          Left = 436
          Top = 202
          Width = 198
          Height = 25
          DataField = 'UserName'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 5
        end
        object cbIsReady: TDBCheckBox
          Left = 10
          Top = 266
          Width = 119
          Height = 21
          Caption = #1040#1082#1090#1080#1074#1085#1086#1089#1090#1100
          DataField = 'IsReady'
          DataSource = fmSetPrice.dsSetPrice
          TabOrder = 6
          ValueChecked = 'True'
          ValueUnchecked = 'False'
        end
        object dePostName: TDBEdit
          Left = 106
          Top = 64
          Width = 297
          Height = 25
          DataField = 'Name'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 7
          OnKeyDown = dePostNameKeyDown
        end
        object Button1: TButton
          Left = 402
          Top = 64
          Width = 40
          Height = 26
          Caption = '...'
          TabOrder = 8
          OnClick = Button1Click
        end
        object deDateAppendix: TDBEdit
          Left = 577
          Top = 64
          Width = 129
          Height = 25
          DataField = 'DateAppendix'
          DataSource = fmSetPrice.dsSetPrice
          ReadOnly = True
          TabOrder = 9
        end
        object Button2: TButton
          Left = 705
          Top = 64
          Width = 41
          Height = 26
          Caption = '...'
          TabOrder = 10
          OnClick = Button2Click
        end
      end
    end
    object tsTovar: TTabSheet
      Caption = #1058#1086#1074#1072#1088#1099
      ImageIndex = 1
      OnShow = tsTovarShow
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 936
        Height = 314
        Align = alClient
        TabOrder = 0
        object CoolBar1: TCoolBar
          Left = 1
          Top = 1
          Width = 934
          Height = 59
          Bands = <
            item
              Control = ToolBar1
              ImageIndex = -1
              MinHeight = 41
              Width = 930
            end>
          Images = dmDataModule.ImageList1
          object ToolBar1: TToolBar
            Left = 9
            Top = 0
            Width = 917
            Height = 41
            Align = alClient
            ButtonHeight = 38
            ButtonWidth = 124
            Caption = 'ToolBar1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Microsoft Sans Serif'
            Font.Style = []
            Images = dmDataModule.ImageList1
            ParentFont = False
            ParentShowHint = False
            ShowCaptions = True
            ShowHint = True
            TabOrder = 0
            object ToolButton1: TToolButton
              Left = 0
              Top = 2
              AutoSize = True
              Caption = #1047#1072#1087#1086#1083#1085#1080#1090#1100' '#1090#1086#1074#1072#1088#1099
              DropdownMenu = pmTovar
              ImageIndex = 30
              Style = tbsDropDown
            end
            object ToolButton2: TToolButton
              Left = 139
              Top = 2
              Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100' '#1080#1079' '#1092#1072#1081#1083#1072
              ImageIndex = 8
              OnClick = ToolButton2Click
            end
            object ToolButton3: TToolButton
              Left = 263
              Top = 2
              Caption = #1047#1072#1087#1086#1083#1085#1080#1090#1100' '#1094#1077#1085#1099
              DropdownMenu = pmPrice
              ImageIndex = 26
              Style = tbsDropDown
            end
            object ToolButton6: TToolButton
              Left = 404
              Top = 2
              Caption = #1042' excel'
              ImageIndex = 22
              OnClick = ToolButton6Click
            end
            object ToolButton4: TToolButton
              Left = 528
              Top = 2
              Width = 44
              Caption = 'ToolButton4'
              ImageIndex = 27
              Style = tbsDivider
            end
            object ToolButton5: TToolButton
              Left = 572
              Top = 2
              Action = acPereocenka
            end
          end
        end
        object DBGridEh1: TDBGridEh
          Left = 1
          Top = 60
          Width = 934
          Height = 253
          Align = alClient
          AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
          ColumnDefValues.Title.TitleButton = True
          DataSource = dsSetPrice
          EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
          Flat = True
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -14
          FooterFont.Name = 'Microsoft Sans Serif'
          FooterFont.Style = []
          OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghRowHighlight, dghDialogFind]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -14
          TitleFont.Name = 'Microsoft Sans Serif'
          TitleFont.Style = []
          OnKeyDown = DBGridEh1KeyDown
          OnKeyPress = DBGridEh1KeyPress
          OnTitleBtnClick = DBGridEh1TitleBtnClick
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 944
    Height = 50
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 20
      Width = 25
      Height = 17
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 158
      Top = 20
      Width = 117
      Height = 17
      Caption = #1044#1072#1090#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
    end
    object deDocNo: TDBEdit
      Left = 39
      Top = 15
      Width = 90
      Height = 25
      TabStop = False
      DataField = 'DocNo'
      DataSource = fmSetPrice.dsSetPrice
      ReadOnly = True
      TabOrder = 1
    end
    object deDateDoc: TDBEdit
      Left = 276
      Top = 15
      Width = 99
      Height = 25
      DataField = 'DateDoc'
      DataSource = fmSetPrice.dsSetPrice
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 396
    Width = 944
    Height = 51
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 315
      Top = 10
      Width = 92
      Height = 31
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
      Left = 640
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 280
    Top = 176
    object acPereocenka: TAction
      Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1082#1072
      ImageIndex = 1
      OnExecute = acPereocenkaExecute
      OnUpdate = acPereocenkaUpdate
    end
  end
  object quColnPrice: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ColnPriceNo, ColnPricename,Order_,Enabled,'
      
        '          CASE WHEN SPCP.ColnPrice is null THEN 0 ELSE 1 END Act' +
        'ivePrice '
      
        'from ColnPrice  left outer join SetPriceColnPrice SPCP on (SPCP.' +
        'ColnPrice = ColnPrice.ColnPriceNo and SPCP.Docno=:DocNo)'
      'where ColnPriceNo >=-1'
      'order by order_')
    Macros = <>
    Left = 76
    Top = 329
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end>
    object quColnPriceColnPriceNo: TSmallintField
      FieldName = 'ColnPriceNo'
    end
    object quColnPriceColnPricename: TStringField
      FieldName = 'ColnPricename'
      FixedChar = True
    end
    object quColnPriceOrder_: TSmallintField
      FieldName = 'Order_'
    end
    object quColnPriceEnabled: TBooleanField
      FieldName = 'Enabled'
    end
    object quColnPriceActivePrice: TIntegerField
      FieldName = 'ActivePrice'
    end
  end
  object quUpdateColnPrice: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 172
    Top = 329
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 364
    Top = 313
  end
  object pmTovar: TPopupMenu
    Left = 628
    Top = 233
    object N1: TMenuItem
      Caption = #1055#1086' '#1089#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1080
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1048#1079' '#1089#1087#1080#1089#1082#1072' '#1090#1086#1074#1072#1088#1086#1074
      OnClick = N2Click
    end
  end
  object spSetPrice: TStoredProc
    CachedUpdates = True
    AfterOpen = spSetPriceAfterOpen
    BeforePost = spSetPriceBeforePost
    BeforeDelete = spSetPriceBeforeDelete
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SetPrice'
    UpdateObject = UpdateSQL1
    Left = 772
    Top = 185
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@DocNo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'NameTovar'
      end>
  end
  object dsSetPrice: TDataSource
    DataSet = spSetPrice
    Left = 772
    Top = 249
  end
  object UpdateSQL1: TUpdateSQL
    Left = 772
    Top = 313
  end
  object quAppendixTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT TovarNo, CAT.PriceIn FROM BossContractAppendixTovar CAT J' +
        'oin Tovar on Tovar.BarCode=CAT.BarCode '
      'WHERE ContractNo= :ContractNo and AppendixNo= :AppendixNo '
      'ORDER BY Tovar.NameTovar ')
    Left = 444
    Top = 313
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AppendixNo'
        ParamType = ptInput
      end>
    object quAppendixTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.Tovar.TovarNo'
    end
    object quAppendixTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.BossContractAppendixTovar.PriceIn'
      Precision = 18
    end
  end
  object pmPrice: TPopupMenu
    Left = 708
    Top = 273
    object N4: TMenuItem
      Caption = #1055#1086' '#1090#1077#1082#1091#1097#1077#1081' '#1094#1077#1085#1077
      OnClick = N4Click
    end
    object N3: TMenuItem
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' '#1094#1077#1085#1099
      OnClick = N3Click
    end
  end
  object quCurrentPrice: TQuery
    DatabaseName = 'Base'
    Left = 548
    Top = 313
  end
  object quWork2: TQuery
    DatabaseName = 'Base'
    Left = 300
    Top = 313
  end
  object quInsertPrice: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO SetPriceD (DocNo,TovarNo,ColnPriceNo) VALUES (:DocNo' +
        ',:TovarNo,:ColnPriceNo)')
    Left = 636
    Top = 337
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ColnPriceNo'
        ParamType = ptUnknown
      end>
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'xls'
    Filter = '*.xls'
    Left = 484
    Top = 177
  end
  object spPereocenka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PereocenkaFromDoc'
    Left = 588
    Top = 153
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@DocNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@UserNo'
        ParamType = ptInput
      end>
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 396
    Top = 177
  end
end
