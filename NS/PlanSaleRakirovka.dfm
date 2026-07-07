object fmRakirovka: TfmRakirovka
  Left = 233
  Top = 185
  Width = 515
  Height = 414
  Caption = 'fmRakirovka'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 507
    Height = 346
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #1056#1086#1082#1080#1088#1086#1074#1082#1072' '#1041#1088#1077#1085#1076#1086#1074' '#1084#1077#1078#1076#1091' '#1072#1075#1077#1085#1090#1072#1084#1080'-'#1076#1074#1086#1081#1085#1080#1082#1072#1084#1080
      object GroupBox1: TGroupBox
        Left = 0
        Top = 0
        Width = 249
        Height = 318
        Align = alLeft
        Caption = #1055#1077#1088#1074#1099#1081' '#1072#1075#1077#1085#1090
        TabOrder = 0
        object Agent1: TComboBox
          Left = 8
          Top = 16
          Width = 217
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 0
          OnChange = Agent1Change
        end
        object dbBrend1Go: TDBGrid
          Left = 2
          Top = 216
          Width = 245
          Height = 100
          Align = alBottom
          Ctl3D = False
          DataSource = DataSource1
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentCtl3D = False
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'CompanyNo'
              Width = 33
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CompanyName'
              Width = 173
              Visible = True
            end>
        end
        object dbGrend1: TDBGrid
          Left = 2
          Top = 48
          Width = 245
          Height = 168
          Align = alBottom
          Ctl3D = False
          DataSource = DataSource3
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentCtl3D = False
          TabOrder = 2
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          OnDblClick = dbGrend1DblClick
          OnKeyDown = dbGrend1KeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'CompanyNo'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CompanyName'
              Width = 173
              Visible = True
            end>
        end
      end
      object GroupBox2: TGroupBox
        Left = 249
        Top = 0
        Width = 250
        Height = 318
        Align = alClient
        Caption = #1042#1090#1086#1088#1086#1081' '#1072#1075#1077#1085#1090
        TabOrder = 1
        object Agent2: TComboBox
          Left = 8
          Top = 16
          Width = 217
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 0
          OnChange = Agent2Change
        end
        object dbBrend2: TDBGrid
          Left = 2
          Top = 48
          Width = 246
          Height = 168
          Align = alBottom
          Ctl3D = False
          DataSource = DataSource4
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentCtl3D = False
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          OnDblClick = dbBrend2DblClick
          OnKeyDown = dbBrend2KeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'CompanyNo'
              Width = 36
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CompanyName'
              Width = 171
              Visible = True
            end>
        end
        object dbBrend2Go: TDBGrid
          Left = 2
          Top = 216
          Width = 246
          Height = 100
          Align = alBottom
          Ctl3D = False
          DataSource = DataSource2
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentCtl3D = False
          TabOrder = 2
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'CompanyNo'
              Width = 33
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CompanyName'
              Width = 175
              Visible = True
            end>
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 346
    Width = 507
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1043#1054#1053#1068'!!!'
      ModalResult = 1
      TabOrder = 0
    end
    object BitBtn2: TBitBtn
      Left = 424
      Top = 8
      Width = 75
      Height = 25
      Caption = #1042#1099#1081#1090#1080
      ModalResult = 2
      TabOrder = 1
    end
    object TipRakirovki: TRadioGroup
      Left = 2
      Top = 1
      Width = 252
      Height = 36
      Caption = #1044#1077#1081#1089#1090#1074#1080#1077' '#1087#1088#1080' '#1089#1086#1074#1087#1072#1076#1077#1085#1080#1080' '#1089#1090#1088#1086#1082
      Columns = 3
      Ctl3D = False
      ItemIndex = 0
      Items.Strings = (
        #1057#1083#1080#1090#1100
        #1047#1072#1084#1077#1085#1080#1090#1100
        #1055#1088#1086#1087#1091#1089#1090#1080#1090#1100)
      ParentCtl3D = False
      TabOrder = 2
    end
  end
  object mdBrend1Go: TRxMemoryData
    FieldDefs = <
      item
        Name = 'CompanyNo'
        DataType = ftInteger
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end>
    Left = 92
    Top = 272
    object mdBrend1GoCompanyNo: TIntegerField
      DisplayLabel = #1050#1086#1076
      FieldName = 'CompanyNo'
    end
    object mdBrend1GoCompanyName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1077
      FieldName = 'CompanyName'
    end
  end
  object DataSource1: TDataSource
    DataSet = mdBrend1Go
    Left = 140
    Top = 272
  end
  object DataSource2: TDataSource
    DataSet = mdBrend2Go
    Left = 453
    Top = 280
  end
  object RxQuery1: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyNo, Company.CompanyName'
      'from PlanSale,Tovar,Company'
      'Where Plansale.TovarNo=Tovar.TovarNo'
      '  and Tovar.CompanyNo=Company.CompanyNo'
      '  and PlanSale.SotrudNo=:sotrudNo'
      '  and Year(DatePlan)=:Year'
      '  and Month(DatePlan)=:Month'
      'Group by Company.CompanyNo, Company.CompanyName')
    Macros = <>
    Left = 100
    Top = 144
    ParamData = <
      item
        DataType = ftString
        Name = 'sotrudNo'
        ParamType = ptInput
        Value = '106'
      end
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object RxQuery1CompanyNo: TSmallintField
      DisplayLabel = #1050#1086#1076
      DisplayWidth = 5
      FieldName = 'CompanyNo'
    end
    object RxQuery1CompanyName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object DataSource3: TDataSource
    DataSet = RxQuery1
    Left = 100
    Top = 104
  end
  object RxQuery2: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyNo, Company.CompanyName'
      'from PlanSale,Tovar,Company'
      'Where Plansale.TovarNo=Tovar.TovarNo'
      '  and Tovar.CompanyNo=Company.CompanyNo'
      '  and PlanSale.SotrudNo=:sotrudNo'
      '  and Year(DatePlan)=:Year'
      '  and Month(DatePlan)=:Month'
      'Group by Company.CompanyNo, Company.CompanyName')
    Macros = <>
    Left = 356
    Top = 144
    ParamData = <
      item
        DataType = ftString
        Name = 'sotrudNo'
        ParamType = ptInput
        Value = '106'
      end
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object RxQuery2CompanyNo: TSmallintField
      DisplayLabel = #1050#1086#1076
      FieldName = 'CompanyNo'
    end
    object RxQuery2CompanyName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object DataSource4: TDataSource
    DataSet = RxQuery2
    Left = 357
    Top = 104
  end
  object mdBrend2Go: TRxMemoryData
    FieldDefs = <
      item
        Name = 'CompanyNo'
        DataType = ftInteger
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end>
    Left = 388
    Top = 280
    object mdBrend2GoCompanyNo: TIntegerField
      DisplayLabel = #1050#1086#1076
      DisplayWidth = 7
      FieldName = 'CompanyNo'
    end
    object mdBrend2GoCompanyName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      DisplayWidth = 33
      FieldName = 'CompanyName'
    end
  end
  object QuWork: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Sotrud.SotrudNo, Sotrud.SotrudName'
      'from PlanSale,Sotrud'
      'where PlanSale.SotrudNo=Sotrud.SotrudNo'
      '  and Year(PlanSale.DatePlan)=:Year'
      '  and Month(PlanSale.DatePlan)=:Month'
      'Group by Sotrud.SotrudNo, Sotrud.SotrudName')
    Macros = <>
    Left = 92
    Top = 40
    ParamData = <
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '1'
      end>
    object QuWorkSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object QuWorkSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object QuApply: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'UPDATE PlanSale set'
      '  PlanSale.SotrudNo=:SotrudNoNew'
      '  where Year(PlanSale.DatePlan)=:Year'
      '    and Month(PlanSale.DatePlan)=:Month'
      '    and PlanSale.SotrudNo=:SotrudNoOld'
      '    and PlanSale.TovarNo in'
      '    (Select Tovar.TovarNo from Tovar'
      '       where Tovar.CompanyNo in %_CompanyNo)')
    Macros = <
      item
        DataType = ftString
        Name = '_CompanyNo'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 228
    Top = 344
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'SotrudNoNew'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'Year'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'Month'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNoOld'
        ParamType = ptInput
      end>
  end
  object QuPoluchatel: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from PlanSale'
      'where Year(PlanSale.DatePlan)=:Year'
      '    and Month(PlanSale.DatePlan)=:Month'
      '    and PlanSale.SotrudNo=:SotrudNoNew'
      '    and PlanSale.TovarNo in (Select Tovar.TovarNo from Tovar'
      
        '                                              where Tovar.Compan' +
        'yNo in %_CompanyNo)')
    Macros = <
      item
        DataType = ftString
        Name = '_CompanyNo'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 229
    Top = 296
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Year'
        ParamType = ptInput
        Value = 2006
      end
      item
        DataType = ftSmallint
        Name = 'Month'
        ParamType = ptInput
        Value = 4
      end
      item
        DataType = ftInteger
        Name = 'SotrudNoNew'
        ParamType = ptInput
        Value = 106
      end>
  end
  object QuIstocnick: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from PlanSale'
      'where Year(PlanSale.DatePlan)=:Year'
      '    and Month(PlanSale.DatePlan)=:Month'
      '    and PlanSale.SotrudNo=:SotrudNoOld'
      '    and PlanSale.TovarNo in (Select Tovar.TovarNo from Tovar'
      
        '                                              where Tovar.Compan' +
        'yNo in %_CompanyNo)')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_CompanyNo'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 229
    Top = 248
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Year'
        ParamType = ptInput
        Value = 2006
      end
      item
        DataType = ftSmallint
        Name = 'Month'
        ParamType = ptInput
        Value = 4
      end
      item
        DataType = ftInteger
        Name = 'SotrudNoOld'
        ParamType = ptInput
        Value = 1
      end>
  end
  object QuEdit: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 301
    Top = 296
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update PlanSale'
      'set'
      '  SotrudNo = :SotrudNo,'
      '  Kol = :Kol'
      'where'
      '  DatePlan = :OLD_DatePlan and'
      '  SotrudNo = :OLD_SotrudNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo and'
      '  TovarNo = :OLD_TovarNo and'
      '  Kol = :OLD_Kol and'
      '  PriceOut = :OLD_PriceOut')
    InsertSQL.Strings = (
      'insert into PlanSale'
      '  (SotrudNo, Kol)'
      'values'
      '  (:SotrudNo, :Kol)')
    DeleteSQL.Strings = (
      'delete from PlanSale'
      'where'
      '  DatePlan = :OLD_DatePlan and'
      '  SotrudNo = :OLD_SotrudNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo and'
      '  TovarNo = :OLD_TovarNo')
    Left = 309
    Top = 256
  end
end
