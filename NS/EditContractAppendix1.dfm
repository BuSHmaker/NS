object fmEditContractAppendixCompany: TfmEditContractAppendixCompany
  Left = 58
  Top = 197
  Width = 805
  Height = 414
  Caption = #1059#1089#1083#1091#1075#1080' '#1084#1077#1088#1095#1077#1085#1076#1072#1081#1079#1080#1085#1075#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 145
    Top = 42
    Height = 345
  end
  object TreeView1: TTreeView
    Left = 0
    Top = 42
    Width = 145
    Height = 345
    Align = alLeft
    HideSelection = False
    Images = ImageList1
    Indent = 19
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeView1Change
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 797
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 793
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 780
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 55
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowCaptions = True
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 55
        Top = 0
        Action = acControl
      end
      object ToolButton1: TToolButton
        Left = 110
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object PageControl1: TPageControl
    Left = 148
    Top = 42
    Width = 649
    Height = 345
    ActivePage = tsTipOplat1
    Align = alClient
    TabOrder = 2
    object tsTipOplat1: TTabSheet
      Caption = 'tsTipOplat1'
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 641
        Height = 317
        Align = alClient
        DataSource = dsContractAppendixCompany
        Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = PopupMenu2
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = RxDBGrid1DblClick
        OnExit = RxDBGrid1Exit
        OnKeyDown = RxDBGrid1KeyDown
        OnKeyPress = RxDBGrid1KeyPress
        Columns = <
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Alignment = taCenter
            Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
            Width = 161
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MinCount'
            Title.Alignment = taCenter
            Title.Caption = #1052#1080#1085'. '#1072#1089#1089#1086#1088#1090#1080#1084#1077#1085#1090' '
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceCount'
            Title.Alignment = taCenter
            Title.Caption = #1057#1090#1086#1080#1084#1086#1089#1090#1100' '#1087#1086#1079#1080#1094#1080#1080
            Width = 115
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PercentCount'
            Title.Caption = #1055#1088#1086#1094#1077#1085#1090' '#1086#1090' '#1074#1099#1073#1086#1088#1082#1080
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MinSumma'
            Title.Alignment = taCenter
            Title.Caption = #1052#1080#1085'. '#1074#1099#1073#1086#1088#1082#1072
            Width = 102
            Visible = True
          end>
      end
    end
    object tsTipOplat2: TTabSheet
      Caption = 'tsTipOplat2'
      ImageIndex = 1
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 641
        Height = 317
        Align = alClient
        DataSource = dsGetContractAppendixCompanyByOplat
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        PopupMenu = PopupMenu3
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
      end
    end
  end
  object quContractAppendix: TQuery
    CachedUpdates = True
    BeforePost = quContractAppendixBeforePost
    BeforeDelete = quContractAppendixBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ContractAppendix.ContractNo,ContractAppendix.AppendixNo,C' +
        'ontractAppendix.DateAppendix,'
      '       Contracts.DateContract,ContractAppendix.TipOplat'
      'from ContractAppendix, Contracts'
      'where ContractAppendix.ContractNo=:ContractNo and'
      'Contracts.ContractNo = ContractAppendix.ContractNo'
      'order by ContractAppendix.DateAppendix'
      ' '
      ' ')
    UpdateObject = UpdateContactAppendix
    Left = 88
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
      end>
    object quContractAppendixContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendix.ContractNo'
    end
    object quContractAppendixAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendix.AppendixNo'
    end
    object quContractAppendixDateAppendix: TDateTimeField
      FieldName = 'DateAppendix'
      Origin = 'BASE.ContractAppendix.DateAppendix'
    end
    object quContractAppendixDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
    object quContractAppendixTipOplat: TSmallintField
      FieldName = 'TipOplat'
      Origin = 'BASE.ContractAppendix.TipOplat'
    end
  end
  object ImageList1: TImageList
    Left = 48
    Top = 104
    Bitmap = {
      494C010101000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840084848400C6C6C600C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000008484840084848400C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00848484008484
      8400C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF008484
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C6000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00E001000000000000C001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8003000000000000800700000000000000000000000000000000000000000000
      000000000000}
  end
  object quContractAppendixCompany: TQuery
    CachedUpdates = True
    BeforePost = quContractAppendixCompanyBeforePost
    BeforeDelete = quContractAppendixCompanyBeforeDelete
    OnNewRecord = quContractAppendixCompanyNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ContractAppendixCompany.ContractNo,ContractAppendixCompan' +
        'y.AppendixNo,'
      
        '       ContractAppendixCompany.CompanyNo,ContractAppendixCompany' +
        '.MinCount,'
      
        '       ContractAppendixCompany.MinSumma, ContractAppendixCompany' +
        '.PriceCount,'
      '       Company.CompanyName,ContractAppendixCompany.PercentCount'
      'from ContractAppendixCompany,Company'
      'where ContractAppendixCompany.ContractNo=:ContractNo and'
      '      ContractAppendixCompany.AppendixNo=:AppendixNo and'
      '      ContractAppendixCompany.CompanyNo=Company.CompanyNo'
      'order by Company.CompanyName ')
    UpdateObject = UpdateContractAppendixCompany
    Left = 256
    Top = 72
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AppendixNo'
        ParamType = ptInput
      end>
    object quContractAppendixCompanyContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendixTovar.ContractNo'
    end
    object quContractAppendixCompanyAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendixTovar.AppendixNo'
    end
    object quContractAppendixCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.ContractAppendixCompany.CompanyNo'
    end
    object quContractAppendixCompanyMinCount: TBCDField
      FieldName = 'MinCount'
      Origin = 'BASE.ContractAppendixCompany.MinCount'
      DisplayFormat = '0'
      Precision = 10
      Size = 0
    end
    object quContractAppendixCompanyMinSumma: TBCDField
      FieldName = 'MinSumma'
      Origin = 'BASE.ContractAppendixCompany.MinSumma'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quContractAppendixCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quContractAppendixCompanyPriceCount: TBCDField
      FieldName = 'PriceCount'
      Origin = 'BASE.ContractAppendixCompany.PriceCount'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixCompanyPercentCount: TBCDField
      FieldName = 'PercentCount'
      Origin = 'BASE.ContractAppendixCompany.PercentCount'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 10
      Size = 2
    end
  end
  object dsContractAppendixCompany: TDataSource
    DataSet = quContractAppendixCompany
    Left = 256
    Top = 128
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 752
    Top = 320
    object acAddCompany: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddCompanyExecute
    end
    object acDelCompany: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelCompanyExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAddAppendix: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddAppendixExecute
    end
    object acDelAppendix: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelAppendixExecute
    end
    object acCopyAppendix: TAction
      Caption = #1057#1082#1086#1087#1080#1088#1086#1074#1072#1090#1100
      OnExecute = acCopyAppendixExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100' '#1087#1088#1080#1083#1086#1078#1077#1085#1080#1103' '#1082' '#1076#1086#1075#1086#1074#1086#1088#1091
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acControl: TAction
      Caption = #1050#1086#1085#1090#1088#1086#1083#1100
      Hint = #1050#1086#1085#1090#1088#1086#1083#1100' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1103' '#1076#1086#1075#1086#1074#1086#1088#1072
      ImageIndex = 1
      OnExecute = acControlExecute
    end
    object acAddAppendixOplat: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddAppendixOplatExecute
    end
    object acAddColumn: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1082#1086#1083#1086#1085#1082#1080
      OnExecute = acAddColumnExecute
    end
    object acDelCompanyOplat: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelCompanyOplatExecute
    end
    object acDelColumn: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1082#1086#1083#1086#1085#1082#1080
      OnExecute = acDelColumnExecute
    end
  end
  object UpdateContractAppendixCompany: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendixCompany'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  CompanyNo = :CompanyNo, '
      '  MinCount = :MinCount,'
      '  MinSumma = :MinSumma,'
      '  PriceCount = :PriceCount,'
      '  PercentCount = :PercentCount'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  CompanyNo = :OLD_CompanyNo')
    InsertSQL.Strings = (
      'insert into ContractAppendixCompany'
      
        '  (ContractNo, AppendixNo, CompanyNo, MinCount, MinCount, MinSum' +
        'ma, '
      'PriceCount,PercentCount)'
      'values'
      
        '  (:ContractNo, :AppendixNo, :CompanyNo, :MinCount, :MinCount, :' +
        'MinSumma, '
      ':PriceCount, :PercentCount)')
    DeleteSQL.Strings = (
      'delete from ContractAppendixCompany'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  CompanyNo = :OLD_CompanyNo ')
    Left = 256
    Top = 176
  end
  object PopupMenu1: TPopupMenu
    Left = 48
    Top = 200
    object N3: TMenuItem
      Action = acAddAppendix
    end
    object N5: TMenuItem
      Action = acCopyAppendix
    end
    object N4: TMenuItem
      Action = acDelAppendix
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object N7: TMenuItem
      Action = acControl
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 304
    Top = 256
    object N1: TMenuItem
      Action = acAddCompany
    end
    object N2: TMenuItem
      Action = acDelCompany
    end
  end
  object UpdateContactAppendix: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendix'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  DateAppendix = :DateAppendix,'
      '  TipOplat = :TipOplat'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    InsertSQL.Strings = (
      'insert into ContractAppendix'
      '  (ContractNo, AppendixNo, DateAppendix, TipOplat)'
      'values'
      '  (:ContractNo, :AppendixNo, :DateAppendix, :TipOplat)')
    DeleteSQL.Strings = (
      'delete from ContractAppendix'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    Left = 120
    Top = 72
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 88
    Top = 288
  end
  object frxDBCAC1: TfrxDBDataset
    UserName = 'frxDBCAC1'
    CloseDataSource = False
    DataSet = quContractAppendixCompany
    Left = 240
    Top = 272
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.435502835650000000
    ReportOptions.LastChange = 38727.794140763880000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 240
    Top = 320
    Datasets = <
      item
        DataSet = frxDBCAC1
        DataSetName = 'frxDBCAC1'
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
        Height = 83.149660000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333400000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559060000000000000
          Width = 559.370440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 34.015770000000000000
          Width = 559.370440000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[Address]')
        end
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Top = 60.472480000000000000
          Width = 559.370440000000000000
          Height = 18.897650000000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 94.488250000000000000
        Top = 124.724490000000000000
        Width = 718.009912533333400000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 219.212740000000000000
          Height = 94.488250000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 222.992270000000000000
          Width = 117.165430000000000000
          Height = 94.488250000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '
            #1056#1108#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '
            #1056#1030#1057#8249#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1056#1112#1057#8249#1057#8230' '
            #1056#1029#1056#176' '#1056#1111#1056#1109#1056#187#1056#1108#1056#181' '
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 340.157700000000000000
          Width = 120.944960000000000000
          Height = 94.488250000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109#1057#1027#1057#8218#1057#1034' '#1056#1109#1056#1169#1056#1029#1056#1109#1056#8470' '
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#1105' ('#1056#1110#1057#1026#1056#1029'.), '
            #1056#1111#1056#1109#1056#1169#1056#187#1056#181#1056#182#1056#176#1057#8240#1056#181#1056#8470' '
            #1057#1107#1056#1111#1056#187#1056#176#1057#8218#1056#181' '#1056#152#1057#1027#1056#1111#1056#1109#1056#187#1056#1029#1056#1105'-'
            #1057#8218#1056#181#1056#187#1057#1035' ('#1056#1030' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 461.102660000000000000
          Width = 117.165430000000000000
          Height = 94.488250000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1057#8224#1056#181#1056#1029#1057#8218' '#1056#1109#1057#8218' '
            #1056#1030#1057#8249#1056#177#1056#1109#1057#1026#1056#1108#1056#1105' (%), '
            #1056#1111#1056#1109#1056#1169#1056#187#1056#181#1056#182#1056#176#1057#8240#1056#1105#1056#8470' '
            #1057#1107#1056#1111#1056#187#1056#176#1057#8218#1056#181' '#1056#152#1057#1027#1056#1111#1056#1109#1056#187#1056#1029#1056#1105'-'
            #1057#8218#1056#181#1056#187#1057#1035' ('#1056#1030' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 578.268090000000000000
          Width = 132.283550000000000000
          Height = 94.488250000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1056#176#1057#1039' '
            #1056#1030#1057#8249#1056#177#1056#1109#1057#1026#1056#1108#1056#176' '#1056#1111#1057#1026#1056#1109'-'
            #1056#1169#1057#1107#1056#1108#1057#8224#1056#1105#1056#1105' '#1056#1030' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224', '
            #1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 279.685220000000000000
        Width = 718.009912533333400000
        DataSet = frxDBCAC1
        DataSetName = 'frxDBCAC1'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBCAC1."CompanyName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 222.992270000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAC1."MinCount"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 340.157700000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAC1."PriceCount"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 461.102660000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAC1."PercentCount"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 578.268090000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAC1."MinSumma"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 496
    Top = 186
  end
  object dsGetContractAppendixCompanyByOplat: TDataSource
    DataSet = spGetContractAppendixCompanyByOplat
    Left = 496
    Top = 130
  end
  object spGetContractAppendixCompanyByOplat: TStoredProc
    CachedUpdates = True
    AfterOpen = spGetContractAppendixCompanyByOplatAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetContractAppendixCompanyByOplat'
    UpdateObject = UpdateSQL1
    Left = 496
    Top = 74
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@AppendixNo'
        ParamType = ptInput
      end>
  end
  object PopupMenu3: TPopupMenu
    Left = 432
    Top = 274
    object N8: TMenuItem
      Action = acAddAppendixOplat
      ShortCut = 45
    end
    object N10: TMenuItem
      Action = acDelCompanyOplat
      ShortCut = 46
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object N9: TMenuItem
      Action = acAddColumn
    end
    object N12: TMenuItem
      Action = acDelColumn
    end
  end
end
