object fmPrintPost: TfmPrintPost
  Left = 128
  Top = 193
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086#1088' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
  ClientHeight = 445
  ClientWidth = 528
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 528
    Height = 267
    ActivePage = tsContracts
    Align = alClient
    TabOrder = 0
    OnChange = PageControl1Change
    object tsContracts: TTabSheet
      Caption = #1044#1086#1075#1086#1074#1086#1088#1072
      object Label3: TLabel
        Left = 20
        Top = 10
        Width = 89
        Height = 17
        Caption = #1058#1080#1087' '#1076#1086#1075#1086#1074#1086#1088#1072
      end
      object ceTipContracts: TComboEdit
        Left = 20
        Top = 31
        Width = 454
        Height = 26
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnButtonClick = ceTipContractsButtonClick
      end
      object rgDateContract: TRadioGroup
        Left = 16
        Top = 69
        Width = 497
        Height = 129
        Caption = ' '#1044#1072#1090#1072' '#1079#1072#1082#1083#1102#1095#1077#1085#1080#1103' '#1076#1086#1075#1086#1074#1086#1088#1072' '
        ItemIndex = 0
        Items.Strings = (
          #1047#1072' '#1074#1077#1089#1100' '#1087#1077#1088#1080#1086#1076' '#1088#1072#1073#1086#1090#1099
          
            #1047#1072' '#1087#1077#1088#1080#1086#1076' '#1089'                                      '#1087#1086'             ' +
            '                                ')
        TabOrder = 1
      end
      object deBegin: TDateEdit
        Left = 141
        Top = 153
        Width = 129
        Height = 25
        ButtonWidth = 26
        NumGlyphs = 2
        TabOrder = 2
      end
      object deEnd: TDateEdit
        Left = 308
        Top = 153
        Width = 129
        Height = 25
        ButtonWidth = 26
        NumGlyphs = 2
        TabOrder = 3
      end
    end
    object tsLicense: TTabSheet
      Caption = #1051#1080#1094#1077#1085#1079#1080#1080
      ImageIndex = 1
      object Label5: TLabel
        Left = 10
        Top = 10
        Width = 379
        Height = 17
        Caption = #1044#1072#1090#1072' '#1086#1082#1086#1085#1095#1072#1085#1080#1103' '#1083#1080#1082#1077#1088#1086'-'#1074#1086#1076#1086#1095#1085#1086#1081' '#1083#1080#1094#1077#1085#1079#1080#1080' '#1084#1077#1085#1100#1096#1077' '#1095#1077#1084
      end
      object Label4: TLabel
        Left = 11
        Top = 44
        Width = 327
        Height = 17
        Caption = #1044#1072#1090#1072' '#1086#1082#1086#1085#1095#1072#1085#1080#1103' '#1090#1072#1073#1072#1095#1085#1086#1081' '#1083#1080#1094#1077#1085#1079#1080#1080' '#1084#1077#1085#1100#1096#1077' '#1095#1077#1084
      end
      object deDateLicense: TDateEdit
        Left = 397
        Top = 7
        Width = 119
        Height = 26
        ButtonWidth = 26
        NumGlyphs = 2
        TabOrder = 0
      end
      object GroupBox1: TGroupBox
        Left = 10
        Top = 79
        Width = 505
        Height = 149
        Caption = #1054#1092#1080#1094#1080#1072#1083#1100#1085#1099#1077' '#1086#1090#1075#1088#1091#1079#1082#1080
        TabOrder = 1
        object Label6: TLabel
          Left = 315
          Top = 31
          Width = 55
          Height = 17
          Caption = #1084#1077#1089#1103#1094#1077#1074
        end
        object rbExistsRashod: TRadioButton
          Left = 20
          Top = 30
          Width = 218
          Height = 20
          Caption = #1045#1089#1090#1100' '#1086#1090#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1087#1086#1089#1083#1077#1076#1085#1080#1077' '
          Checked = True
          TabOrder = 0
          TabStop = True
          OnClick = rbExistsRashodClick
        end
        object rbNotExistsRashod: TRadioButton
          Left = 20
          Top = 89
          Width = 198
          Height = 21
          Caption = #1041#1077#1079' '#1091#1095#1077#1090#1072' '#1086#1090#1075#1088#1091#1079#1086#1082
          TabOrder = 1
          OnClick = rbExistsRashodClick
        end
        object edKolMonth: TRxCalcEdit
          Left = 226
          Top = 27
          Width = 80
          Height = 26
          AutoSize = False
          DecimalPlaces = 0
          DisplayFormat = ',0'
          ButtonWidth = 25
          NumGlyphs = 2
          TabOrder = 2
          Value = 6.000000000000000000
          ZeroEmpty = False
        end
      end
      object deDateTabacoLicense: TDateEdit
        Left = 397
        Top = 42
        Width = 119
        Height = 26
        ButtonWidth = 26
        NumGlyphs = 2
        TabOrder = 2
      end
    end
    object tsColnPrice: TTabSheet
      Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
      ImageIndex = 2
      object Label1: TLabel
        Left = 20
        Top = 10
        Width = 103
        Height = 17
        Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
      end
      object Label2: TLabel
        Left = 20
        Top = 59
        Width = 84
        Height = 17
        Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
      end
      object Label7: TLabel
        Left = 268
        Top = 124
        Width = 16
        Height = 17
        Caption = #1076#1086
      end
      object Label8: TLabel
        Left = 268
        Top = 154
        Width = 16
        Height = 17
        Caption = #1076#1086
      end
      object ceCompanyes: TComboEdit
        Left = 20
        Top = 30
        Width = 454
        Height = 25
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnButtonClick = ceCompanyesButtonClick
      end
      object ceColnPrice: TComboEdit
        Left = 20
        Top = 79
        Width = 454
        Height = 26
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnButtonClick = ceColnPriceButtonClick
      end
      object cbKassa: TCheckBox
        Left = 20
        Top = 153
        Width = 168
        Height = 21
        Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1082#1072#1089#1089#1077' '#1086#1090
        TabOrder = 2
        OnClick = cbKassaClick
      end
      object ceDayDelayKASSA: TCurrencyEdit
        Left = 203
        Top = 148
        Width = 51
        Height = 26
        AutoSize = False
        DecimalPlaces = 0
        DisplayFormat = '0'
        Enabled = False
        TabOrder = 3
        Value = 7.000000000000000000
        ZeroEmpty = False
      end
      object cbBank: TCheckBox
        Left = 20
        Top = 123
        Width = 168
        Height = 21
        Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1073#1072#1085#1082#1091' '#1086#1090
        TabOrder = 4
        OnClick = cbBankClick
      end
      object ceDayDelayBank: TCurrencyEdit
        Left = 203
        Top = 118
        Width = 51
        Height = 26
        AutoSize = False
        DecimalPlaces = 0
        DisplayFormat = '0'
        Enabled = False
        TabOrder = 5
        Value = 13.000000000000000000
        ZeroEmpty = False
      end
      object ceDayDelayBankDo: TCurrencyEdit
        Left = 302
        Top = 118
        Width = 50
        Height = 26
        AutoSize = False
        DecimalPlaces = 0
        DisplayFormat = '0'
        Enabled = False
        TabOrder = 6
        Value = 13.000000000000000000
        ZeroEmpty = False
      end
      object ceDayDelayKASSADo: TCurrencyEdit
        Left = 302
        Top = 148
        Width = 50
        Height = 26
        AutoSize = False
        DecimalPlaces = 0
        DisplayFormat = '0'
        Enabled = False
        TabOrder = 7
        Value = 7.000000000000000000
        ZeroEmpty = False
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 394
    Width = 528
    Height = 51
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      528
      51)
    object bbPrint: TBitBtn
      Left = 260
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 0
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
    object bbOk: TBitBtn
      Left = 400
      Top = 10
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 1
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 267
    Width = 528
    Height = 127
    Align = alBottom
    Caption = 'Panel2'
    TabOrder = 2
    object gbSotrud: TGroupBox
      Left = 10
      Top = 10
      Width = 511
      Height = 109
      Caption = #1054#1090#1073#1086#1088
      TabOrder = 0
      object rbAll: TRadioButton
        Left = 20
        Top = 20
        Width = 139
        Height = 21
        Caption = #1042#1089#1077
        Checked = True
        TabOrder = 0
        TabStop = True
        OnClick = rbAllClick
      end
      object rbSotrud: TRadioButton
        Left = 20
        Top = 49
        Width = 168
        Height = 21
        Caption = #1055#1086' '#1090#1086#1088#1075#1086#1074#1086#1084#1091' '#1072#1075#1077#1085#1090#1091
        TabOrder = 1
        OnClick = rbAllClick
      end
      object rbGroupSotrud: TRadioButton
        Left = 20
        Top = 79
        Width = 139
        Height = 21
        Caption = #1055#1086' '#1075#1088#1091#1087#1087#1077
        TabOrder = 2
        OnClick = rbAllClick
      end
      object ceSotrud: TComboEdit
        Left = 197
        Top = 49
        Width = 287
        Height = 26
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnButtonClick = ceSotrudButtonClick
      end
      object ceGroupSotrud: TComboEdit
        Left = 197
        Top = 79
        Width = 287
        Height = 26
        DirectInput = False
        ButtonWidth = 26
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnButtonClick = ceGroupSotrudButtonClick
      end
    end
  end
  object quPostEndLicense: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName,Post.Name,AddressPost.LicenseEndDate'
      
        'from Post left outer join Sotrud on (Post.SotrudNo=Sotrud.Sotrud' +
        'No)'
      
        '          left outer join AddressPost on (Post.PostNo=AddressPos' +
        't.PostNo)'
      
        'where (AddressPost.LicenseEndDate<GetDate() and  AddressPost.Lic' +
        'enseEndDate is not null) or'
      
        '      (AddressPost.TobacoLicenseEndDate<GetDate() and  AddressPo' +
        'st.TobacoLicenseEndDate is not null)'
      'order by Sotrud.SotrudName,Post.Name'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 480
    Top = 216
    object quPostEndLicenseSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostEndLicenseName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostEndLicenseLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 436
    Top = 192
  end
  object quPostContracts: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, AddressPost.Address, Sotrud.SotrudName,'
      '       Contracts.NameContract,Contracts.DateContract,'
      '       Contracts.NomContract, GroupSotrud.GroupSotrudName,'
      '       TipContracts.NameTipContract'
      'from   Contracts , TipContracts, AddressPost, Post'
      
        '       left outer join (select AddressPostToSotrud.PostNo,Sotrud' +
        '.SotrudName,Sotrud.GroupNo, Sotrud.SotrudNo'
      '                        from AddressPostToSotrud, Sotrud'
      
        '                        where AddressPostToSotrud.SotrudNo=Sotru' +
        'd.SotrudNo) as Sotrud on Post.PostNo=Sotrud.PostNo'
      
        '       left outer join GroupSotrud on Sotrud.GroupNo = GroupSotr' +
        'ud.GroupSotrudNo'
      'where  Post.PostNo = AddressPost.PostNo and'
      '           Contracts.PostNo = Post.PostNo and'
      '           Contracts.AddressNo = AddressPost.AddressNo and'
      '          TipContracts.TipContract = Contracts.TipContract and'
      '          %_where'
      
        'order by GroupSotrud.GroupSotrudName, Sotrud.SotrudName,TipContr' +
        'acts.NameTipContract, Post.Name, '
      '       Contracts.DateContract'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 76
    Top = 224
    object quPostContractsName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostContractsAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quPostContractsSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
    object quPostContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quPostContractsGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quPostContractsNameTipContract: TStringField
      FieldName = 'NameTipContract'
      Origin = 'BASE.TipContracts.NameTipContract'
      FixedChar = True
      Size = 50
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
    ReportOptions.CreateDate = 38727.647326851900000000
    ReportOptions.LastChange = 43342.560460868060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 412
    Top = 152
    Datasets = <
      item
        DataSet = frxDB2
        DataSetName = 'frxDB2'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '869,2919')
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          Left = 94.488250000000000000
          Width = 544.252320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1038#1056#1111#1056#1105#1057#1027#1056#1109#1056#1108' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108' '#1056#1111#1056#176#1057#8218#1056#1029#1056#181#1057#1026#1056#1109#1056#1030' '#1057#1027' '#1057#1107#1056 +
              #1108#1056#176#1056#183#1056#176#1056#1029#1056#1105#1056#181#1056#1112' '#1056#1105#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1056#176#1057#8224#1056#1105#1056#1105' '#1056#1109' '#1056#187#1056#1105#1057#8224#1056#181#1056#1029#1056#183#1056#1105#1057#1039#1057#8230)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 1084.725110000000000000
        DataSet = frxDB2
        DataSetName = 'frxDB2'
        RowCount = 0
        object Memo16: TfrxMemoView
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB2."Address"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 268.346630000000000000
          Width = 128.442974220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB2."LicenseNo"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 396.789604220000000000
          Width = 65.332254880000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB2."LicenseDate"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 462.121859100000000000
          Width = 34.843869270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB2."LicenseVidNo"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 496.965728370000000000
          Width = 69.687738540000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB2."LicenseEndDate"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 566.929133860000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB2."TobacoLicenseNo"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 695.433070870000000000
          Width = 66.141732283464570000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB2."TobacoLicenseDate"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 761.574803150000000000
          Width = 34.843869270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB2."TobacoLicenseVidNo"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 796.346456690000000000
          Width = 72.945443310000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB2."TobacoLicenseEndDate"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 34.015770000000000000
        Top = 166.299320000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDB2."GroupSotrudName"'
        object Memo1: TfrxMemoView
          Top = 7.559060000000000000
          Width = 869.291900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB2."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDB2."SotrudName"'
        object Memo14: TfrxMemoView
          Width = 869.291900000000000000
          Height = 18.897650000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB2."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 264.567100000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDB2."Name"'
        object Memo15: TfrxMemoView
          Width = 869.291900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB2."Name"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 385.512060000000000000
        Width = 1084.725110000000000000
        object Memo25: TfrxMemoView
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108':')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 268.346630000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[CountContracts]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 68.031540000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Width = 268.346630000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 268.346630000000000000
          Width = 298.306836910000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1056#1108#1056#181#1057#1026#1056#1109'-'#1056#1030#1056#1109#1056#1169#1056#1109#1057#8225#1056#1029#1056#176#1057#1039' '#1056#187#1056#1105#1057#8224#1056#181#1056#1029#1056#183#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 566.929133860000000000
          Width = 302.362766140000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1056#177#1056#176#1057#8225#1056#1029#1056#176#1057#1039' '#1056#187#1056#1105#1057#8224#1056#181#1056#1029#1056#183#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 268.346630000000000000
          Top = 18.897650000000000000
          Width = 128.442974220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 396.789604220000000000
          Top = 18.897650000000000000
          Width = 65.332254880000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 462.121859100000000000
          Top = 18.897650000000000000
          Width = 34.843869270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 496.965728370000000000
          Top = 18.897650000000000000
          Width = 69.687738540000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#8470#1057#1027#1057#8218#1056#1030'. '#1056#1169#1056#1109)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 566.929133860000000000
          Top = 18.897650000000000000
          Width = 128.503949210000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 695.433070870000000000
          Top = 18.897650000000000000
          Width = 66.141732280000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 761.574803150000000000
          Top = 18.897650000000000000
          Width = 34.843869270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 796.346456690000000000
          Top = 18.897650000000000000
          Width = 72.945443310000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#8470#1057#1027#1057#8218#1056#1030'. '#1056#1169#1056#1109)
          ParentFont = False
        end
      end
    end
  end
  object frxDB1: TfrxDBDataset
    UserName = 'frxDB1'
    CloseDataSource = False
    DataSet = quPostContracts
    Left = 172
    Top = 232
  end
  object dsPost: TDataSource
    Left = 460
    Top = 136
  end
  object quPostLicense: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, AddressPost.Address, Sotrud.SotrudName,'
      '       GroupSotrud.GroupSotrudName,'
      '       AddressPost.LicenseNo,'
      '       AddressPost.LicenseDate,AddressPost.LicenseVidNo,'
      '       AddressPost.LicenseEndDate,AddressPost.TobacoLicenseNo,'
      
        '       AddressPost.TobacoLicenseDate,AddressPost.TobacoLicenseVi' +
        'dNo,'
      '       AddressPost.TobacoLicenseEndDate'
      
        'from   Post, NaklR, AddressPost, Sotrud, GroupSotrud,AddressPost' +
        'ToSotrud'
      'where  Post.PostNo = AddressPost.PostNo and'
      '       NaklR.PostNo = AddressPost.PostNo and'
      '       NaklR.AddressNo = AddressPost.AddressNo and'
      '       NaklR.Buh IN (1,2) and'
      '       AddressPost.PostNo=AddressPostToSotrud.PostNo and'
      '       AddressPost.AddressNo=AddressPostToSotrud.AddressNo and'
      '       AddressPostToSotrud.SotrudNo = Sotrud.SotrudNo and'
      '       Sotrud.GroupNo = GroupSotrud.GroupSotrudNo and'
      '       %_where'
      'Group by Post.Name, AddressPost.Address, Sotrud.SotrudName,'
      '       GroupSotrud.GroupSotrudName,'
      '       AddressPost.LicenseNo,'
      '       AddressPost.LicenseDate,AddressPost.LicenseVidNo,'
      '       AddressPost.LicenseEndDate,AddressPost.TobacoLicenseNo,'
      
        '       AddressPost.TobacoLicenseDate,AddressPost.TobacoLicenseVi' +
        'dNo,'
      '       AddressPost.TobacoLicenseEndDate'
      
        'order by GroupSotrud.GroupSotrudName, Sotrud.SotrudName, Post.Na' +
        'me,AddressPost.Address'
      ''
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 212
    Top = 176
    object quPostLicenseName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostLicenseAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quPostLicenseSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostLicenseGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quPostLicenseLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quPostLicenseLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.AddressPost.LicenseDate'
    end
    object quPostLicenseLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.AddressPost.LicenseVidNo'
    end
    object quPostLicenseLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.AddressPost.LicenseEndDate'
    end
    object quPostLicenseTobacoLicenseNo: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.AddressPost.TobacoLicenseNo'
      FixedChar = True
      Size = 15
    end
    object quPostLicenseTobacoLicenseDate: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.AddressPost.TobacoLicenseDate'
    end
    object quPostLicenseTobacoLicenseVidNo: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.AddressPost.TobacoLicenseVidNo'
    end
    object quPostLicenseTobacoLicenseEndDate: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.AddressPost.TobacoLicenseEndDate'
    end
  end
  object quPostColnPrice: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, AddressPost.Address, Sotrud.SotrudName,'
      
        '       GroupSotrud.GroupSotrudName, Max(PostToDelayGroup.DayDela' +
        'yKASSA) DayDelayKASSA,'
      '       Max(PostToDelayGroup.DayDelayBank) DayDelayBank'
      
        'from   Post, AddressPost, AddressPostToSotrud, Sotrud, GroupSotr' +
        'ud, PostToDelayGroup'
      'where  Post.PostNo = AddressPost.PostNo and'
      '       Post.PostNo = PostToDelayGroup.PostNo and'
      '       AddressPost.PostNo=AddressPostToSotrud.PostNo and'
      '       AddressPost.AddressNo=AddressPostToSotrud.AddressNo and'
      '       AddressPostToSotrud.SotrudNo = Sotrud.SotrudNo and'
      '       Sotrud.GroupNo = GroupSotrud.GroupSotrudNo and'
      '       %_where'
      'Group by Post.Name, AddressPost.Address, Sotrud.SotrudName,'
      '       GroupSotrud.GroupSotrudName'
      
        'order by GroupSotrud.GroupSotrudName, Sotrud.SotrudName, Post.Na' +
        'me,AddressPost.Address'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '(0=0)'
      end>
    Left = 316
    Top = 176
    object quPostColnPriceName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostColnPriceAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quPostColnPriceSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostColnPriceGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quPostColnPriceDayDelayKASSA: TSmallintField
      FieldName = 'DayDelayKASSA'
      Origin = 'BASE.Post.DayDelayKASSA'
    end
    object quPostColnPriceDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
      Origin = 'BASE.Post.DayDelayBank'
    end
  end
  object frxDB2: TfrxDBDataset
    UserName = 'frxDB2'
    CloseDataSource = False
    DataSet = quPostLicense
    Left = 252
    Top = 232
  end
  object frxDB3: TfrxDBDataset
    UserName = 'frxDB3'
    CloseDataSource = False
    DataSet = quPostColnPrice
    Left = 328
    Top = 232
  end
end
