object fmSelectAddress: TfmSelectAddress
  Left = 353
  Top = 150
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = 'fmSelectAddress'
  ClientHeight = 297
  ClientWidth = 406
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 406
    Height = 255
    Align = alClient
    DataSource = dsAddressPost
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    Columns = <
      item
        EditButtons = <>
        FieldName = 'AddressNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089#1089
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 406
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 402
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 389
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 51
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSelect
      end
      object ToolButton2: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
    end
  end
  object quAddressPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select * '
      'from AddressPost'
      'where PostNo = :PostNo')
    Left = 176
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quAddressPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.AddressPost.PostNo'
    end
    object quAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object quAddressPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 240
    Top = 176
    object acSelect: TAction
      Caption = #1042#1099#1073#1088#1072#1090#1100
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acSelectExecute
    end
    object acCancel: TAction
      Caption = #1054#1090#1084#1077#1085#1072
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acCancelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 312
    Top = 88
    object N1: TMenuItem
      Action = acSelect
    end
    object N2: TMenuItem
      Action = acCancel
    end
  end
  object dsAddressPost: TDataSource
    DataSet = quAddressPost
    Left = 200
    Top = 120
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select name'
      'from post '
      'where PostNo = :PostNo')
    Left = 80
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'postno'
        ParamType = ptInput
      end>
    object quPostname: TStringField
      FieldName = 'name'
      FixedChar = True
      Size = 30
    end
  end
end
