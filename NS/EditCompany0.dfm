object fmEditCompany: TfmEditCompany
  Left = 219
  Top = 189
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
  ClientHeight = 586
  ClientWidth = 763
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 763
    Height = 535
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 98
      Height = 17
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label3: TLabel
      Left = 20
      Top = 199
      Width = 47
      Height = 17
      Caption = #1043#1088#1091#1087#1087#1072
    end
    object deCompanyName: TDBEdit
      Left = 20
      Top = 30
      Width = 336
      Height = 25
      AutoSelect = False
      DataField = 'CompanyName'
      DataSource = dmDataModule.dsCompany
      TabOrder = 0
      OnExit = deCompanyNameExit
    end
    object cbIsBrand: TDBCheckBox
      Left = 20
      Top = 69
      Width = 70
      Height = 21
      Caption = #1041#1088#1101#1085#1076
      DataField = 'IsBrand'
      DataSource = dmDataModule.dsCompany
      TabOrder = 1
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object cbToPrice: TDBCheckBox
      Left = 98
      Top = 69
      Width = 80
      Height = 21
      Caption = #1042' '#1087#1088#1072#1081#1089
      DataField = 'ToPrice'
      DataSource = dmDataModule.dsCompany
      TabOrder = 2
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object cbNotDiscount: TDBCheckBox
      Left = 179
      Top = 69
      Width = 182
      Height = 21
      Caption = #1053#1077' '#1089#1095#1080#1090#1072#1090#1100' '#1074' '#1082#1072#1088#1090#1086#1095#1082#1072#1093' '
      DataField = 'NotDiscount'
      DataSource = dmDataModule.dsCompany
      TabOrder = 3
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object lcCompanyGroupNameLC: TDBLookupComboBox
      Left = 20
      Top = 219
      Width = 336
      Height = 25
      DataField = 'CompanyGroupNameLC'
      DataSource = dmDataModule.dsCompany
      TabOrder = 4
      OnKeyDown = lcCompanyGroupNameLCKeyDown
    end
    object GroupBox1: TGroupBox
      Left = 20
      Top = 258
      Width = 336
      Height = 130
      Caption = #1043#1088#1091#1087#1087#1072' '#1086#1090#1089#1088#1086#1095#1082#1080
      TabOrder = 5
      object Label4: TLabel
        Left = 10
        Top = 20
        Width = 47
        Height = 17
        Caption = #1043#1088#1091#1087#1087#1072
      end
      object Label5: TLabel
        Left = 79
        Top = 20
        Width = 148
        Height = 17
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1075#1088#1091#1087#1087#1099
      end
      object Label6: TLabel
        Left = 10
        Top = 69
        Width = 99
        Height = 17
        Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1073#1072#1085#1082
      end
      object Label7: TLabel
        Left = 177
        Top = 69
        Width = 113
        Height = 17
        Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1050#1040#1057#1057#1040
      end
      object lcDelayNo: TDBLookupComboBox
        Left = 10
        Top = 39
        Width = 60
        Height = 25
        DataField = 'DelayNo'
        DataSource = dmDataModule.dsCompany
        KeyField = 'DelayNo'
        ListField = 'DelayNo'
        ListSource = dmDataModule.dsDelayGroup
        TabOrder = 0
      end
      object deDelayName: TDBEdit
        Left = 79
        Top = 39
        Width = 247
        Height = 25
        Color = clBtnFace
        DataField = 'DelayName'
        DataSource = dmDataModule.dsCompany
        ReadOnly = True
        TabOrder = 1
      end
      object deDefaultDayDelayBank: TDBEdit
        Left = 10
        Top = 89
        Width = 149
        Height = 25
        Color = clBtnFace
        DataField = 'DefaultDayDelayBank'
        DataSource = dmDataModule.dsCompany
        ReadOnly = True
        TabOrder = 2
      end
      object deDefaultDayDelayKASSA: TDBEdit
        Left = 177
        Top = 89
        Width = 149
        Height = 25
        Color = clBtnFace
        DataField = 'DefaultDayDelayKASSA'
        DataSource = dmDataModule.dsCompany
        ReadOnly = True
        TabOrder = 3
      end
    end
    object RxDBGrid1: TRxDBGrid
      Left = 396
      Top = 30
      Width = 349
      Height = 491
      DataSource = dsCompanyColnPrice
      TabOrder = 6
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ColnPriceName'
          ReadOnly = True
          Title.Caption = #1050#1086#1083#1086#1085#1082#1072
          Width = 171
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PercentSalary'
          Title.Caption = '% '#1079'/'#1087
          Width = 62
          Visible = True
        end>
    end
    object DBCheckBox1: TDBCheckBox
      Left = 20
      Top = 98
      Width = 139
      Height = 21
      Caption = #1044#1086#1087'. '#1087#1088#1080#1079#1085#1072#1082' 1'
      DataField = 'AddKey1'
      DataSource = dmDataModule.dsCompany
      TabOrder = 7
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object DBCheckBox2: TDBCheckBox
      Left = 20
      Top = 126
      Width = 139
      Height = 21
      Caption = #1044#1086#1087'. '#1087#1088#1080#1079#1085#1072#1082' 2'
      DataField = 'AddKey2'
      DataSource = dmDataModule.dsCompany
      TabOrder = 8
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object DBCheckBox3: TDBCheckBox
      Left = 20
      Top = 154
      Width = 139
      Height = 21
      Caption = #1054#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1077
      DataField = 'IsEquip'
      DataSource = dmDataModule.dsCompany
      TabOrder = 9
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 535
    Width = 763
    Height = 51
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      763
      51)
    object bbOk: TBitBtn
      Left = 335
      Top = 10
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 500
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quCompanyColnPrice: TQuery
    CachedUpdates = True
    OnNewRecord = quCompanyColnPriceNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CompanyPercentSalary.CompanyNo,CompanyPercentSalary.ColnP' +
        'riceNo,'
      
        '       CompanyPercentSalary.PercentSalary,ColnPrice.ColnPriceNam' +
        'e'
      'from CompanyPercentSalary,ColnPrice'
      'where CompanyPercentSalary.CompanyNo=:CompanyNo and'
      '      CompanyPercentSalary.ColnPriceNo=ColnPrice.ColnPriceNo'
      'order by ColnPrice.Order_      ')
    UpdateObject = UpdateCompanyColnPrice
    Left = 72
    Top = 384
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end>
    object quCompanyColnPriceCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.CompanyPercentSalary.CompanyNo'
    end
    object quCompanyColnPriceColnPriceNo: TSmallintField
      FieldName = 'ColnPriceNo'
      Origin = 'BASE.CompanyPercentSalary.ColnPriceNo'
    end
    object quCompanyColnPricePercentSalary: TBCDField
      FieldName = 'PercentSalary'
      Origin = 'BASE.CompanyPercentSalary.PercentSalary'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quCompanyColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      Origin = 'BASE.ColnPrice.ColnPriceName'
      FixedChar = True
    end
  end
  object dsCompanyColnPrice: TDataSource
    DataSet = quCompanyColnPrice
    Left = 192
    Top = 288
  end
  object UpdateCompanyColnPrice: TUpdateSQL
    ModifySQL.Strings = (
      'update CompanyPercentSalary'
      'set'
      '  CompanyNo = :CompanyNo,'
      '  ColnPriceNo = :ColnPriceNo,'
      '  PercentSalary = :PercentSalary'
      'where'
      '  CompanyNo = :OLD_CompanyNo and'
      '  ColnPriceNo = :OLD_ColnPriceNo')
    InsertSQL.Strings = (
      'insert into CompanyPercentSalary'
      '  (CompanyNo, ColnPriceNo, PercentSalary)'
      'values'
      '  (:CompanyNo, :ColnPriceNo, :PercentSalary)')
    DeleteSQL.Strings = (
      'delete from CompanyPercentSalary'
      'where'
      '  CompanyNo = :OLD_CompanyNo and'
      '  ColnPriceNo = :OLD_ColnPriceNo')
    Left = 72
    Top = 440
  end
end
