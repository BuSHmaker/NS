object fmNalogNakl: TfmNalogNakl
  Left = 63
  Top = 162
  Width = 801
  Height = 570
  Caption = #1053#1072#1083#1086#1075#1086#1074#1099#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 46
    Width = 793
    Height = 491
    Align = alClient
    DataSource = dsNalogNaklM
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ReestrNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'NalogNom'
        Title.Caption = #1053#1086#1084#1077#1088' '#1085#1072#1083#1086#1075#1086#1074#1086#1081
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'DateReestr'
        Title.Caption = #1044#1072#1090#1072
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 270
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaNDS'
        Title.Caption = #1057#1091#1084#1084#1072' '#1053#1044#1057
        Width = 100
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 793
    Height = 46
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 42
        Width = 789
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 776
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 55
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
        Enabled = False
      end
      object ToolButton2: TToolButton
        Left = 55
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 464
    Top = 96
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 560
    Top = 88
    object N1: TMenuItem
      Action = acAdd
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
    object N3: TMenuItem
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
      OnClick = N3Click
    end
  end
  object quNalogNaklM: TRxQuery
    CachedUpdates = True
    BeforePost = quNalogNaklMBeforePost
    BeforeDelete = quNalogNaklMBeforeDelete
    OnNewRecord = quNalogNaklMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       R.Summa,R.SummaNDS,R.IsExport,R.IsCorrect,R.TipReestr , R' +
        '.DateInsert, R.UserNo, R.IsSvod,'
      '       R.DateSvodBegin, R.DateSvodEnd'
      'from ReestrNalogNaklM R,Post'
      'where R.PostNo=Post.PostNo'
      '  and   R.TipReestr=1'
      '  and   (%_where)'
      'order by %_order')
    UpdateObject = UpdateNalogNaklM
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'DateReestr'
      end>
    Left = 144
    Top = 112
    object quNalogNaklMReestrNo: TIntegerField
      FieldName = 'ReestrNo'
      Origin = 'BASE.ReestrNalogNaklM.ReestrNo'
    end
    object quNalogNaklMNalogNom: TStringField
      FieldName = 'NalogNom'
      Origin = 'BASE.ReestrNalogNaklM.NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNalogNaklMDateReestr: TDateTimeField
      FieldName = 'DateReestr'
      Origin = 'BASE.ReestrNalogNaklM.DateReestr'
      OnChange = quNalogNaklMDateReestrChange
      EditMask = '!99/99/0099;1;_'
    end
    object quNalogNaklMPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.ReestrNalogNaklM.PostNo'
    end
    object quNalogNaklMName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNalogNaklMTipDocNo: TSmallintField
      FieldName = 'TipDocNo'
      Origin = 'BASE.ReestrNalogNaklM.TipDocNo'
    end
    object quNalogNaklMSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.ReestrNalogNaklM.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNalogNaklMSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      Origin = 'BASE.ReestrNalogNaklM.SummaNDS'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNalogNaklMIsExport: TBooleanField
      FieldName = 'IsExport'
      Origin = 'BASE.ReestrNalogNaklM.IsExport'
    end
    object quNalogNaklMIsCorrect: TBooleanField
      FieldName = 'IsCorrect'
      Origin = 'BASE.ReestrNalogNaklM.IsCorrect'
    end
    object quNalogNaklMTipReestr: TSmallintField
      FieldName = 'TipReestr'
      Origin = 'BASE.ReestrNalogNaklM.TipReestr'
    end
    object quNalogNaklMUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.ReestrNalogNaklM.UserNo'
    end
    object quNalogNaklMDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.ReestrNalogNaklM.DateInsert'
    end
    object quNalogNaklMIsSvod: TBooleanField
      FieldName = 'IsSvod'
      Origin = 'BASE.ReestrNalogNaklM.IsSvod'
    end
    object quNalogNaklMDateSvodBegin: TDateTimeField
      FieldName = 'DateSvodBegin'
      Origin = 'BASE.ReestrNalogNaklM.DateSvodBegin'
      OnValidate = quNalogNaklMDateSvodBeginValidate
      EditMask = '!99/99/0099;1;_'
    end
    object quNalogNaklMDateSvodEnd: TDateTimeField
      FieldName = 'DateSvodEnd'
      Origin = 'BASE.ReestrNalogNaklM.DateSvodEnd'
      OnValidate = quNalogNaklMDateSvodEndValidate
      EditMask = '!99/99/0099;1;_'
    end
  end
  object dsNalogNaklM: TDataSource
    DataSet = quNalogNaklM
    Left = 144
    Top = 160
  end
  object UpdateNalogNaklM: TUpdateSQL
    ModifySQL.Strings = (
      'update ReestrNalogNaklM'
      'set'
      '  ReestrNo = :ReestrNo,'
      '  NalogNom = :NalogNom,'
      '  DateReestr = :DateReestr,'
      '  PostNo = :PostNo,'
      '  TipDocNo = :TipDocNo,'
      '  Summa = :Summa,'
      '  SummaNDS = :SummaNDS,'
      '  IsExport = :IsExport,'
      '  IsCorrect = :IsCorrect,'
      '  TipReestr = :TipReestr,'
      '  UserNo = :UserNo,'
      '  IsSvod = :IsSvod,'
      '  DateSvodBegin = :DateSvodBegin,'
      '  DateSvodEnd = :DateSvodEnd'
      'where'
      '  ReestrNo = :OLD_ReestrNo')
    InsertSQL.Strings = (
      'insert into ReestrNalogNaklM'
      
        '  (ReestrNo, NalogNom, DateReestr, PostNo, TipDocNo, Summa, Summ' +
        'aNDS, '
      'IsExport, '
      
        '   IsCorrect, TipReestr, UserNo, IsSvod, DateSvodBegin, DateSvod' +
        'End)'
      'values'
      
        '  (:ReestrNo, :NalogNom, :DateReestr, :PostNo, :TipDocNo, :Summa' +
        ', :SummaNDS, '
      
        '   :IsExport, :IsCorrect, :TipReestr, :UserNo, :IsSvod, :DateSvo' +
        'dBegin, '
      '   :DateSvodEnd)')
    DeleteSQL.Strings = (
      'delete from ReestrNalogNaklM'
      'where'
      '  ReestrNo = :OLD_ReestrNo')
    Left = 144
    Top = 216
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 296
    Top = 120
  end
end
