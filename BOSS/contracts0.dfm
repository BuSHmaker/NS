object fmContracts: TfmContracts
  Left = 93
  Top = 142
  Width = 797
  Height = 480
  Caption = #1044#1086#1075#1086#1074#1086#1088#1072' '#1079#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 789
    Height = 46
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 42
        Width = 785
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 772
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 48
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 428
    Width = 789
    Height = 19
    Panels = <>
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 46
    Width = 789
    Height = 382
    Align = alClient
    DataSource = dsSelectContracts
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghDialogFind]
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = acUpdateExecute
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'ContractNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'NomContract'
        Footers = <>
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 90
      end
      item
        EditButtons = <>
        FieldName = 'DateContract'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1076#1086#1075#1086#1074#1086#1088#1072'|'#1053#1072#1095#1072#1083#1086
        Title.TitleButton = True
        Width = 103
      end
      item
        EditButtons = <>
        FieldName = 'DateEndContract'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1076#1086#1075#1086#1074#1086#1088#1072'|'#1054#1082#1086#1085#1095#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 110
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 270
      end
      item
        EditButtons = <>
        FieldName = 'OKPO'
        Footers = <>
        Title.Caption = #1050#1086#1076' '#1054#1050#1055#1054
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'NameContract'
        Footers = <>
        Title.Caption = #1054#1087#1080#1089#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 132
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 152
    Top = 128
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
    object acUpdate: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acUpdateExecute
    end
  end
  object dsSelectContracts: TDataSource
    DataSet = spSelectContracts
    Left = 320
    Top = 176
  end
  object spSelectContracts: TStoredProc
    CachedUpdates = True
    BeforePost = spSelectContractsBeforePost
    BeforeDelete = spSelectContractsBeforeDelete
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectContracts'
    UpdateObject = upContracts
    Left = 320
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Tips'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    object spSelectContractsPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spSelectContractsOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'Contracts.OKPO'
      FixedChar = True
      Size = 10
    end
    object spSelectContractsName: TStringField
      FieldName = 'Name'
      Origin = '#Tmp.Name'
      FixedChar = True
      Size = 30
    end
    object spSelectContractsNameLong: TStringField
      FieldName = 'NameLong'
      Origin = '#Tmp.NameLong'
      FixedChar = True
      Size = 100
    end
    object spSelectContractsContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'Contracts.ContractNo'
    end
    object spSelectContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object spSelectContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'Contracts.DateContract'
    end
    object spSelectContractsDateEndContract: TDateTimeField
      FieldName = 'DateEndContract'
      Origin = 'Contracts.DateEndContract'
    end
    object spSelectContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object spSelectContractsDelayDay: TSmallintField
      FieldName = 'DelayDay'
    end
  end
  object upContracts: TUpdateSQL
    ModifySQL.Strings = (
      'update Contracts'
      'set'
      '  ContractNo = :ContractNo,'
      '  OKPO = :OKPO,'
      '  NomContract = :NomContract,'
      '  DateContract = :DateContract,'
      '  DateEndContract = :DateEndContract,'
      '  NameContract = :NameContract,'
      '  DelayDay = :DelayDay'
      'where'
      '  ContractNo = :OLD_ContractNo')
    InsertSQL.Strings = (
      'insert into Contracts'
      
        '  (ContractNo, OKPO, NomContract, DateContract, DateEndContract,' +
        ' NameContract, '
      '   DelayDay)'
      'values'
      
        '  (:ContractNo, :OKPO, :NomContract, :DateContract, :DateEndCont' +
        'ract, :NameContract, '
      '   :DelayDay)')
    DeleteSQL.Strings = (
      'delete from Contracts'
      'where'
      '  ContractNo = :OLD_ContractNo')
    Left = 320
    Top = 224
  end
  object PopupMenu1: TPopupMenu
    Left = 200
    Top = 248
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acUpdate
    end
    object N3: TMenuItem
      Action = acDelete
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N7: TMenuItem
      Action = acExit
    end
  end
end
