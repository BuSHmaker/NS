object fmReturnPlatP: TfmReturnPlatP
  Left = 172
  Top = 215
  BorderStyle = bsSingle
  Caption = #1042#1086#1079#1074#1088#1072#1090' '#1087#1083#1072#1090#1077#1078#1072
  ClientHeight = 314
  ClientWidth = 445
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 276
    Width = 445
    Height = 38
    Align = alBottom
    TabOrder = 0
    object Button1: TButton
      Left = 62
      Top = 8
      Width = 71
      Height = 23
      Action = acPrior
      TabOrder = 0
    end
    object Button2: TButton
      Left = 140
      Top = 8
      Width = 70
      Height = 23
      Action = acNext
      TabOrder = 1
    end
    object Button3: TButton
      Left = 327
      Top = 8
      Width = 71
      Height = 23
      Cancel = True
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 2
      OnClick = Button3Click
    end
    object btReady: TButton
      Left = 252
      Top = 8
      Width = 70
      Height = 23
      Caption = #1043#1086#1090#1086#1074#1086
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = btReadyClick
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 445
    Height = 276
    ActivePage = tsPlatP
    Align = alClient
    BiDiMode = bdLeftToRight
    ParentBiDiMode = False
    ParentShowHint = False
    ShowHint = False
    Style = tsFlatButtons
    TabOrder = 1
    object tsPost: TTabSheet
      Caption = #1064#1072#1075' 1'
      ImageIndex = 1
      OnShow = tsPostShow
      object Label2: TLabel
        Left = 11
        Top = 15
        Width = 104
        Height = 13
        Caption = #1042#1099#1073#1086#1088' '#1087#1083#1072#1090#1077#1083#1100#1097#1080#1082#1072
      end
      object cbNamePost: TComboEdit
        Left = 11
        Top = 30
        Width = 407
        Height = 20
        DirectInput = False
        ButtonWidth = 20
        NumGlyphs = 1
        TabOrder = 0
        OnButtonClick = acSelectPostExecute
      end
    end
    object tsBuh: TTabSheet
      Caption = #1064#1072#1075' 2'
      ImageIndex = 1
      OnShow = tsBuhShow
      object RadioGroup1: TRadioGroup
        Left = 0
        Top = 0
        Width = 439
        Height = 249
        Align = alClient
        Caption = #1058#1080#1087' '#1087#1083#1072#1090#1077#1078#1072
        TabOrder = 0
      end
    end
    object tsPlatP: TTabSheet
      Caption = #1064#1072#1075' 3'
      ImageIndex = 1
      OnShow = tsPlatPShow
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 437
        Height = 245
        Align = alClient
        DataSource = dsPlatP
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            EditButtons = <>
            FieldName = 'DatePlat'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072
            Width = 73
          end
          item
            EditButtons = <>
            FieldName = 'Nom'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #8470
            Width = 49
          end
          item
            EditButtons = <>
            FieldName = 'Summa'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1057#1091#1084#1084#1072
            Width = 69
          end
          item
            EditButtons = <>
            FieldName = 'Spravka'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1057#1087#1088#1072#1074#1082#1072
            Width = 200
          end>
      end
    end
    object tsNewPlat: TTabSheet
      Caption = #1064#1072#1075' 4'
      ImageIndex = 3
      OnExit = tsNewPlatExit
      OnShow = tsNewPlatShow
      object Label1: TLabel
        Left = 23
        Top = 15
        Width = 76
        Height = 13
        Caption = #1044#1072#1090#1072' '#1074#1086#1079#1074#1088#1072#1090#1072
      end
      object Label3: TLabel
        Left = 23
        Top = 60
        Width = 61
        Height = 13
        Caption = #8470' '#1074#1086#1079#1074#1088#1072#1090#1072
      end
      object Label4: TLabel
        Left = 23
        Top = 97
        Width = 34
        Height = 13
        Caption = #1057#1091#1084#1084#1072
      end
      object Label5: TLabel
        Left = 23
        Top = 139
        Width = 43
        Height = 13
        Caption = #1057#1087#1088#1072#1074#1082#1072
      end
      object deDatePlat: TDateEdit
        Left = 24
        Top = 33
        Width = 114
        Height = 20
        Enabled = False
        ButtonWidth = 20
        NumGlyphs = 2
        TabOrder = 0
      end
      object ceNom: TRxCalcEdit
        Left = 23
        Top = 75
        Width = 113
        Height = 20
        AutoSize = False
        DecimalPlaces = 0
        DisplayFormat = ',0'
        Enabled = False
        ButtonWidth = 0
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        NumGlyphs = 2
        ReadOnly = True
        TabOrder = 1
      end
      object ceSumma: TCurrencyEdit
        Left = 23
        Top = 113
        Width = 113
        Height = 20
        AutoSize = False
        DisplayFormat = '0.00'
        Enabled = False
        ReadOnly = True
        TabOrder = 2
      end
      object edSpravka: TEdit
        Left = 23
        Top = 158
        Width = 407
        Height = 25
        Enabled = False
        TabOrder = 3
      end
    end
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 404
    Top = 136
    object acNext: TAction
      Caption = #1044#1072#1083#1077#1077' >'
      OnExecute = acNextExecute
    end
    object acPrior: TAction
      Caption = '< '#1053#1072#1079#1072#1076
      OnExecute = acPriorExecute
    end
    object acSelectPost: TAction
      Caption = #1042#1099#1073#1086#1088' '#1087#1083#1072#1090#1077#1083#1100#1097#1080#1082#1072
      OnExecute = acSelectPostExecute
    end
  end
  object quPlatP: TRxQuery
    OnNewRecord = quPlatPNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatNo,Nom,DatePlat,Summa,Spravka,PostNo,SummaDolg,Buh,So' +
        'trudNo,TipPlat,'
      '       UserNo,ServiceNo,DateInsert,FinCentreNo'
      'from PlatP_'
      'where PostNo=:PostNo and'
      '      Buh=:Buh'
      'order by DatePlat,PlatNo      ')
    Macros = <>
    Left = 292
    Top = 64
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quPlatPPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'BASE.PlatP_.PlatNo'
    end
    object quPlatPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.PlatP_.Nom'
    end
    object quPlatPDatePlat: TDateTimeField
      FieldName = 'DatePlat'
      Origin = 'BASE.PlatP_.DatePlat'
    end
    object quPlatPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.PlatP_.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quPlatPSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.PlatP_.Spravka'
      FixedChar = True
      Size = 55
    end
    object quPlatPPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.PlatP_.PostNo'
    end
    object quPlatPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.PlatP_.SummaDolg'
      Precision = 18
      Size = 2
    end
    object quPlatPBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.PlatP_.Buh'
    end
    object quPlatPSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.PlatP_.SotrudNo'
    end
    object quPlatPTipPlat: TSmallintField
      FieldName = 'TipPlat'
      Origin = 'BASE.PlatP_.TipPlat'
    end
    object quPlatPUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.PlatP_.UserNo'
    end
    object quPlatPServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.PlatP_.ServiceNo'
    end
    object quPlatPDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.PlatP_.DateInsert'
    end
    object quPlatPFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
      Origin = 'BASE.PlatP_.FinCentreNo'
    end
  end
  object dsPlatP: TDataSource
    DataSet = quPlatP
    Left = 292
    Top = 120
  end
  object quTipNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipNo,TipName'
      'from TipNakl'
      'order by TipNo'
      ' ')
    Left = 380
    Top = 192
    object quTipNaklTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.TipNakl.TipNo'
    end
    object quTipNaklTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 204
    Top = 67
  end
  object quPlatToNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT * '
      'FROM PlatToNakl'
      'WHERE PlatNo=:PlatNo')
    Left = 372
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PlatNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quPlatToNaklTip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.PlatToNakl.Tip'
    end
    object quPlatToNaklPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'BASE.PlatToNakl.PlatNo'
    end
    object quPlatToNaklNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.PlatToNakl.NaklNo'
    end
    object quPlatToNaklSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.PlatToNakl.Summa'
      Precision = 18
      Size = 2
    end
    object quPlatToNaklDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.PlatToNakl.DateInsert'
    end
  end
  object quSaleCash: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT SaleCash.TovarNo,SaleCash.Kol,'
      '       CASE SaleCash.Tip'
      '        WHEN 1 THEN Tovar.NameTovar'
      '        WHEN 2 THEN Tara.NameTara'
      '       END NameTovar,'
      '       SaleCash.Price,'
      '       SaleCash.NaklNo,'
      '       SaleCash.Tip,'
      '       SaleCash.RasNo,'
      '       CASE SaleCash.Tip'
      '        WHEN 1 THEN Tovar.TipNDS'
      '        ELSE        1'
      '       END TipNDS,'
      '       Tax1Id,'
      '       Tax2Id '
      
        'FROM SaleCash left outer join Tovar on SaleCash.TovarNo=Tovar.To' +
        'varNo'
      
        '              left outer join Tara  on SaleCash.TovarNo=Tara.Tar' +
        'aNo'
      'WHERE PlatNo = :PlatNo and'
      '      NaklNo = :NaklNo'
      ''
      '             '
      ' '
      ' '
      ' '
      ' ')
    Left = 204
    Top = 139
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PlatNo'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quSaleCashTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quSaleCashKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quSaleCashNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quSaleCashPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 2
    end
    object quSaleCashNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quSaleCashTip: TSmallintField
      FieldName = 'Tip'
    end
    object quSaleCashRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quSaleCashTipNDS: TIntegerField
      FieldName = 'TipNDS'
    end
    object quSaleCashTax1Id: TIntegerField
      FieldName = 'Tax1Id'
    end
    object quSaleCashTax2Id: TIntegerField
      FieldName = 'Tax2Id'
    end
  end
  object spGetArticle: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetArticle'
    Left = 76
    Top = 187
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@KassaNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftSmallint
        Name = '@Divided'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftString
        Name = '@NameTovar'
        ParamType = ptInput
        Value = 'TEST'
      end
      item
        DataType = ftSmallint
        Name = '@IsExcise'
        ParamType = ptInput
      end>
    object spGetArticleArticleNo: TSmallintField
      FieldName = 'ArticleNo'
    end
    object spGetArticleNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object spGetTovarFiscalGroupNo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetTovarFiscalGroupNo'
    Left = 72
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@IsRetail'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@IsTara'
        ParamType = ptInput
      end>
    object spGetTovarFiscalGroupNoIsExcise: TIntegerField
      FieldName = 'IsExcise'
    end
    object spGetTovarFiscalGroupNoTax1: TIntegerField
      FieldName = 'Tax1'
    end
    object spGetTovarFiscalGroupNoTax2: TIntegerField
      FieldName = 'Tax2'
    end
  end
end
