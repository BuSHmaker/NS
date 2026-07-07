object fmEditPointToPoint: TfmEditPointToPoint
  Left = 130
  Top = 111
  Width = 780
  Height = 517
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1085#1072#1079#1074#1072#1085#1080#1077' '#1092#1080#1083#1080#1072#1083#1072' '#1080' '#1074#1074#1077#1076#1080#1090#1077' '#1082#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1076#1086#1089#1090#1072#1074#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 29
    Width = 772
    Height = 454
    Align = alClient
    DataSource = dsFirm
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 159
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 212
      end
      item
        EditButtons = <>
        FieldName = 'NameLong'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1086#1083#1085#1086#1077' '#1085#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 181
      end
      item
        EditButtons = <>
        FieldName = 'OKPO'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1045#1044#1056#1055#1054#1059
        Title.TitleButton = True
        Width = 68
      end
      item
        EditButtons = <>
        FieldName = 'PostNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1087#1072#1088#1090#1085#1077#1088#1072
        Title.TitleButton = True
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'AddressNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1072#1076#1088#1077#1089#1072
        Title.SortIndex = 1
        Title.SortMarker = smUpEh
        Title.TitleButton = True
        Width = 57
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 772
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 768
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 755
      Height = 25
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 82
        Height = 22
        Caption = '  '#1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090'  '
      end
      object RxDBCalcEdit1: TRxDBCalcEdit
        Left = 82
        Top = 0
        Width = 88
        Height = 22
        DataField = 'PercentPrice'
        DataSource = dsPointToPoint
        NumGlyphs = 2
        TabOrder = 0
      end
      object ToolButton3: TToolButton
        Left = 170
        Top = 0
        Width = 16
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 186
        Top = 0
        Action = acExitWithSave
      end
      object ToolButton4: TToolButton
        Left = 209
        Top = 0
        Width = 17
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 226
        Top = 0
        Action = acExitWithOutSave
      end
    end
  end
  object quFirm: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Post.Name, Post.NameLong, AddressPost.Address, Post.OKPO,' +
        ' Post.PostNo, AddressPost.AddressNo'
      'FROM %Base.dbo.Post Post, %Base.dbo.AddressPost AddressPost'
      'WHERE Post.PostNo = AddressPost.PostNo'
      'ORDER BY %_OrderBy'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = 'NSltd'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Post.Name'
      end>
    Left = 104
    Top = 120
    object quFirmName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name, AddressPost.Address'
      FixedChar = True
      Size = 30
    end
    object quFirmNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'Post.NameLong, AddressPost.Address'
      FixedChar = True
      Size = 100
    end
    object quFirmAddress: TStringField
      FieldName = 'Address'
      Origin = 'AddressPost.Address, Post.Name'
      FixedChar = True
      Size = 50
    end
    object quFirmOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quFirmPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'Post.PostNo'
    end
    object quFirmAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'AddressPost.AddressNo'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 528
    Top = 96
    object acExitWithOutSave: TAction
      Caption = #1042#1099#1093#1086#1076' '#1073#1077#1079' '#1079#1072#1087#1080#1089#1080
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitWithOutSaveExecute
    end
    object acExitWithSave: TAction
      Caption = #1047#1072#1087#1080#1089#1100' '#1080' '#1074'a'#1093#1086#1076
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acExitWithSaveExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 528
    Top = 144
    object N1: TMenuItem
      Action = acExitWithOutSave
    end
    object N2: TMenuItem
      Action = acExitWithSave
    end
  end
  object quPointToPoint: TQuery
    CachedUpdates = True
    BeforePost = quPointToPointBeforePost
    OnNewRecord = quPointToPointNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT FromPointNo, ToPointNo, PercentPrice, PostNo, AddressNo'
      'FROM  PointToPoint'
      'WHERE FromPointNo= :FromPointNo AND'
      '      ToPointNo  = :ToPointNo')
    UpdateObject = upPointToPoint
    Left = 344
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'FromPointNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ToPointNo'
        ParamType = ptInput
      end>
    object quPointToPointFromPointNo: TSmallintField
      FieldName = 'FromPointNo'
      Origin = 'BASE.PointToPoint.FromPointNo'
    end
    object quPointToPointToPointNo: TSmallintField
      FieldName = 'ToPointNo'
      Origin = 'BASE.PointToPoint.ToPointNo'
    end
    object quPointToPointPercentPrice: TBCDField
      FieldName = 'PercentPrice'
      Origin = 'BASE.PointToPoint.PercentPrice'
      Precision = 18
      Size = 3
    end
    object quPointToPointPostNo: TIntegerField
      FieldName = 'PostNo'
      Origin = 'BASE.PointToPoint.PostNo'
    end
    object quPointToPointAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.PointToPoint.AddressNo'
    end
  end
  object dsPointToPoint: TDataSource
    DataSet = quPointToPoint
    Left = 344
    Top = 152
  end
  object upPointToPoint: TUpdateSQL
    ModifySQL.Strings = (
      'update PointToPoint'
      'set'
      '  PercentPrice = :PercentPrice,'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo'
      'where'
      '  FromPointNo = :OLD_FromPointNo and'
      '  ToPointNo = :OLD_ToPointNo')
    InsertSQL.Strings = (
      'insert into PointToPoint'
      '  (FromPointNo, ToPointNo, PercentPrice, PostNo, AddressNo)'
      'values'
      '  (:FromPointNo, :ToPointNo, :PercentPrice, :PostNo, :AddressNo)')
    DeleteSQL.Strings = (
      'delete from PointToPoint'
      'where'
      '  FromPointNo = :OLD_FromPointNo and'
      '  ToPointNo = :OLD_ToPointNo')
    Left = 344
    Top = 224
  end
  object dsFirm: TDataSource
    DataSet = quFirm
    Left = 104
    Top = 168
  end
end
