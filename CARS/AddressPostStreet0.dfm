object fmAddressPostStreet: TfmAddressPostStreet
  Left = 87
  Top = 258
  Width = 937
  Height = 480
  Caption = #1055#1088#1080#1074#1103#1079#1082#1072' '#1082' '#1072#1076#1088#1077#1089#1072#1084' '#1082#1083#1080#1077#1085#1090#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 929
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 925
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 912
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 56
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      DesignSize = (
        912
        36)
      object cbePoint: TComboEdit
        Left = 0
        Top = 0
        Width = 249
        Height = 36
        Hint = #1047#1072#1082#1072#1079#1095#1080#1082#1080
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbePoint'
      end
      object ToolButton2: TToolButton
        Left = 249
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 257
        Top = 0
        Action = acRefresh
      end
      object ToolButton3: TToolButton
        Left = 313
        Top = 0
        Action = acExit
      end
      object deAdress: TDBText
        Left = 369
        Top = 0
        Width = 456
        Height = 36
        DataField = 'Address'
        DataSource = dsShowAddressPostStreet
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 929
    Height = 404
    Align = alClient
    DataSource = dsShowAddressPostStreet
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghDblClickOptimizeColWidth, dghDialogFind]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079#1095#1080#1082
        Title.TitleButton = True
        Width = 133
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 176
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 254
      end
      item
        EditButtons = <>
        FieldName = 'STRNAME'
        Footers = <>
        Title.Caption = #1059#1083#1080#1094#1072
        Title.TitleButton = True
        Width = 216
      end
      item
        EditButtons = <>
        FieldName = 'BUILDNAME'
        Footers = <>
        Title.Caption = #1044#1086#1084
        Title.TitleButton = True
        Width = 141
      end>
  end
  object clbPoint: TCheckListBox
    Left = 248
    Top = 96
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 2
    Visible = False
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 672
    Top = 136
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
    object acChoice: TAction
      Caption = #1055#1088#1080#1074#1103#1079#1072#1090#1100
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acChoiceExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1087#1088#1080#1074#1103#1079#1082#1091
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
  end
  object spShowAddressPostStreet: TStoredProc
    CachedUpdates = True
    BeforePost = spShowAddressPostStreetBeforePost
    BeforeDelete = spShowAddressPostStreetBeforeDelete
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ShowAddressPostStreet'
    UpdateObject = UpdateSQL1
    Left = 480
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'Name, Address'
      end>
    object spShowAddressPostStreetPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spShowAddressPostStreetPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spShowAddressPostStreetAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spShowAddressPostStreetName: TStringField
      FieldName = 'Name'
      Origin = 'Name, Address, PointName'
      FixedChar = True
      Size = 30
    end
    object spShowAddressPostStreetAddress: TStringField
      FieldName = 'Address'
      Origin = 'Address'
      FixedChar = True
      Size = 50
    end
    object spShowAddressPostStreetSTRNAME: TStringField
      FieldName = 'STRNAME'
      Origin = 'STRNAME'
      FixedChar = True
      Size = 111
    end
    object spShowAddressPostStreetBUILDNAME: TStringField
      FieldName = 'BUILDNAME'
      Origin = 'BUILDNAME'
      FixedChar = True
      Size = 100
    end
    object spShowAddressPostStreetPointName: TStringField
      FieldName = 'PointName'
      Origin = 'PointName, Name, Address '
      FixedChar = True
      Size = 50
    end
    object spShowAddressPostStreetStreetID: TStringField
      FieldName = 'StreetID'
      FixedChar = True
      Size = 10
    end
    object spShowAddressPostStreetBuildID: TStringField
      FieldName = 'BuildID'
      FixedChar = True
      Size = 10
    end
    object spShowAddressPostStreetTip: TSmallintField
      FieldName = 'Tip'
    end
  end
  object dsShowAddressPostStreet: TDataSource
    DataSet = spShowAddressPostStreet
    Left = 560
    Top = 240
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'delete from AddressPostStreet'
      'where'
      '  PointNo = :OLD_PointNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo'
      ''
      'insert into AddressPostStreet'
      '  (PointNo, PostNo, AddressNo, STREETID, BUILDID,Tip)'
      'values'
      '  (:PointNo, :PostNo, :AddressNo, :STREETID, :BUILDID, :Tip)')
    InsertSQL.Strings = (
      'insert into AddressPostStreet'
      '  (PointNo, PostNo, AddressNo, STREETID, BUILDID, Tip)'
      'values'
      '  (:PointNo, :PostNo, :AddressNo, :STREETID, :BUILDID, :Tip)')
    DeleteSQL.Strings = (
      'delete from AddressPostStreet'
      'where'
      '  PointNo = :OLD_PointNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo')
    Left = 448
    Top = 168
  end
  object quStreets: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT StreetID, StrName, Tip'
      'FROM Streets'
      'ORDER BY StrName')
    Left = 176
    Top = 192
    object quStreetsStreetID: TStringField
      FieldName = 'StreetID'
      FixedChar = True
    end
    object quStreetsStrName: TStringField
      FieldName = 'StrName'
      FixedChar = True
      Size = 222
    end
    object quStreetsTip: TSmallintField
      FieldName = 'Tip'
    end
  end
  object quBuilds: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT StreetID, BuildID,  BuildName'
      'FROM Builds'
      'WHERE  StreetID = :StreetID'
      'ORDER BY BuildName')
    Left = 248
    Top = 192
    ParamData = <
      item
        DataType = ftString
        Name = 'StreetID'
        ParamType = ptInput
      end>
    object quBuildsStreetID: TStringField
      FieldName = 'StreetID'
      FixedChar = True
    end
    object quBuildsBuildID: TStringField
      FieldName = 'BuildID'
      FixedChar = True
    end
    object quBuildsBuildName: TStringField
      FieldName = 'BuildName'
      FixedChar = True
      Size = 200
    end
  end
  object dsStreets: TDataSource
    DataSet = quStreets
    Left = 176
    Top = 248
  end
  object dsBuilds: TDataSource
    DataSet = quBuilds
    Left = 248
    Top = 248
  end
end
