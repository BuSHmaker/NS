object fmNaklForKoreshok: TfmNaklForKoreshok
  Left = 3
  Top = 192
  Width = 855
  Height = 450
  Caption = #1057#1087#1080#1089#1086#1082' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 847
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 100
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Action = acEnter
    end
    object ToolButton3: TToolButton
      Left = 100
      Top = 0
      Action = acToOplata
    end
    object ToolButton6: TToolButton
      Left = 200
      Top = 0
      Action = acFromOplata
    end
    object ToolButton5: TToolButton
      Left = 300
      Top = 0
      Action = acChangeSotrud
    end
    object ToolButton4: TToolButton
      Left = 400
      Top = 0
      Width = 15
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton1: TToolButton
      Left = 415
      Top = 0
      Action = acExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 847
    Height = 375
    Align = alClient
    AllowedSelections = [gstRecordBookmarks, gstRectangle, gstAll]
    AutoFitColWidths = True
    DataSource = dsNaklWithDolg
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus]
    PopupMenu = PopupMenu1
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnDrawDataCell = DBGridEh1DrawDataCell
    OnGetCellParams = DBGridEh1GetCellParams
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'NaklNo'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 66
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 57
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1044#1072#1090#1072
        Title.TitleButton = True
        Width = 80
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'TipName'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1058#1080#1087' '
        Title.TitleButton = True
        Width = 74
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 197
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'AddressNo'
        Footers = <>
        Title.Caption = #1040#1076#1088#8470
        Width = 42
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'Summa'
        Footer.FieldName = 'Summa'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -15
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1057#1091#1084#1084#1072
        Title.TitleButton = True
        Width = 100
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'SummaDolg'
        Footer.FieldName = 'SummaDolg'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -15
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1044#1086#1083#1075
        Title.TitleButton = True
        Width = 100
      end
      item
        AutoFitColWidth = False
        Color = clAqua
        EditButtons = <>
        FieldName = 'Oplata'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Footer.Color = clAqua
        Footer.FieldName = 'Oplata'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clRed
        Footer.Font.Height = -15
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1054#1087#1083#1072#1090#1072
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -15
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 100
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1054#1087#1083#1072#1090#1072' '#1095#1077#1088#1077#1079
        Title.TitleButton = True
        Width = 120
      end
      item
        Alignment = taCenter
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'Srok'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1057#1088#1086#1082
        Title.TitleButton = True
        Width = 38
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 198
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 320
    Top = 88
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = acExitExecute
    end
    object acEnter: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 32
      ShortCut = 13
      OnExecute = acEnterExecute
    end
    object acToOplata: TAction
      Caption = #1047#1072#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 7
      ShortCut = 45
      OnExecute = acToOplataExecute
    end
    object acChangeSotrud: TAction
      Caption = #1054#1087#1083#1072#1090#1072' '#1095#1077#1088#1077#1079
      ImageIndex = 43
      ShortCut = 116
      OnExecute = acChangeSotrudExecute
    end
    object acFromOplata: TAction
      Caption = #1054#1073#1085#1091#1083#1080#1090#1100
      ImageIndex = 28
      ShortCut = 46
      OnExecute = acFromOplataExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 136
    Top = 136
    object N3: TMenuItem
      Action = acToOplata
    end
    object N5: TMenuItem
      Action = acFromOplata
    end
    object N1: TMenuItem
      Action = acEnter
    end
    object N6: TMenuItem
      Action = acChangeSotrud
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsNaklWithDolg: TDataSource
    DataSet = spNaklWithDolg
    Left = 112
    Top = 80
  end
  object UpdateSQL1: TUpdateSQL
    Left = 392
    Top = 200
  end
  object spNaklWithDolg: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT NaklR.NaklNo, NaklR.Nom, NaklR.PostNo, NaklR.DateNakl,Nak' +
        'lR.Buh,'
      
        'NaklR.Summa, NaklR.SummaDolg, cast(0 as decimal(18,2)) Oplata , ' +
        'Post.Name, TipNakl.TipName ,'
      'DATEDIFF(day, NaklR.DateOpl, getdate()) Srok,'
      '(CASE'
      '  WHEN :TipNo = 1 THEN CAST(1 as smallint)'
      '  ELSE CAST(2 as smallint)'
      ' END) Tip, '
      
        '(CASE WHEN :TipNo = 1 THEN Sotrud.SotrudName ELSE '#39#1069#1082#1089#1087#1077#1076#1080#1094#1080#1103#39' E' +
        'ND) SotrudName, AddressPost.Address, NaklR.AddressNo'
      'FROM NaklR, Post, Sotrud, TipNakl, AddressPost '
      'WHERE NaklR.SummaDolg > 0 and '
      '       Post.PostNo = NaklR.PostNo and '
      '       NaklR.SotrudNo = Sotrud.SotrudNo and'
      '       NaklR.AddressNo =AddressPost.AddressNo and '
      '       NaklR.PostNo =AddressPost.PostNo and '
      '       TipNakl.TipNo = NaklR.Buh and '
      '       (NaklR.NaklNo NOT IN '
      '            (SELECT NaklNo '
      '            From KoreshokNakl,Koreshok '
      '            Where Koreshok.Condition = 1 and '
      
        '                        Koreshok.KoreshokNo = KoreshokNakl.Kores' +
        'hokNo ))'
      'ORDER BY %_OrderBy'
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Post.Name'
      end>
    Left = 480
    Top = 152
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'TipNo'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftSmallint
        Name = 'TipNo'
        ParamType = ptInput
      end>
    object spNaklWithDolgNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'NaklR.NaklNo'
    end
    object spNaklWithDolgNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'NaklR.Nom'
    end
    object spNaklWithDolgPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'NaklR.PostNo'
    end
    object spNaklWithDolgDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'NaklR.DateNakl'
    end
    object spNaklWithDolgSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'NaklR.Summa DESC'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spNaklWithDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'NaklR.SummaDolg DESC'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spNaklWithDolgOplata: TBCDField
      FieldName = 'Oplata'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spNaklWithDolgName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object spNaklWithDolgTipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object spNaklWithDolgSrok: TIntegerField
      FieldName = 'Srok'
      Origin = 'Srok'
    end
    object spNaklWithDolgTip: TSmallintField
      FieldName = 'Tip'
    end
    object spNaklWithDolgSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spNaklWithDolgBuh: TSmallintField
      FieldName = 'Buh'
    end
    object spNaklWithDolgAddress: TStringField
      FieldName = 'Address'
      Origin = 'AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object spNaklWithDolgAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
end
