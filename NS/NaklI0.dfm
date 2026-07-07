object fmNaklI: TfmNaklI
  Left = 9
  Top = 7
  Width = 630
  Height = 497
  Caption = 'Внутренние перемещения'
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 622
    Height = 423
    Align = alClient
    DataSource = dsNaklI
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditExecute
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = 'Код'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = 'Дата'
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = '№'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PointNameOut'
        Title.Caption = 'Отправитель'
        Width = 148
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PointNameIn'
        Title.Caption = 'Получатель'
        Width = 148
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaIn'
        Title.Caption = 'Сумма'
        Width = 104
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 622
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 618
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 605
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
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
    Top = 451
    Width = 622
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object quNaklI: TRxQuery
    CachedUpdates = True
    OnNewRecord = quNaklINewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklI.PointNo,NaklI.NaklNo,NaklI.DateNakl,NaklI.Nom,NaklI' +
        '.PointNoIn,'
      '       NaklI.PointNoOut,NaklI.SummaIn,NaklI.BuhNo,NaklI.Tip'
      'from NaklI'
      'where %_where'
      'order by %_order'
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateNaklI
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
        Value = 'NaklI.NaklNo'
      end>
    Left = 240
    Top = 104
    object quNaklIPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.NaklI.PointNo'
    end
    object quNaklINaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklI.NaklNo'
    end
    object quNaklIDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklI.DateNakl'
    end
    object quNaklINom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklI.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklIPointNoIn: TSmallintField
      FieldName = 'PointNoIn'
      Origin = 'BASE.NaklI.PointNoIn'
    end
    object quNaklIPointNoOut: TSmallintField
      FieldName = 'PointNoOut'
      Origin = 'BASE.NaklI.PointNoOut'
    end
    object quNaklIPointNameIn: TStringField
      FieldKind = fkLookup
      FieldName = 'PointNameIn'
      LookupDataSet = dmDataModule.quPoints
      LookupKeyFields = 'PointNo'
      LookupResultField = 'PointName'
      KeyFields = 'PointNoIn'
      Lookup = True
    end
    object quNaklIPointNameOut: TStringField
      FieldKind = fkLookup
      FieldName = 'PointNameOut'
      LookupDataSet = dmDataModule.quPoints
      LookupKeyFields = 'PointNo'
      LookupResultField = 'PointName'
      KeyFields = 'PointNoOut'
      Lookup = True
    end
    object quNaklISummaIn: TBCDField
      FieldName = 'SummaIn'
      Origin = 'BASE.NaklI.SummaIn'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklIBuhNo: TSmallintField
      FieldName = 'BuhNo'
      Origin = 'BASE.NaklI.BuhNo'
    end
    object quNaklINameBuh: TStringField
      FieldKind = fkLookup
      FieldName = 'NameBuh'
      LookupDataSet = dmDataModule.quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'BuhNo'
      Lookup = True
    end
    object quNaklITip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.NaklI.Tip'
    end
  end
  object dsNaklI: TDataSource
    DataSet = quNaklI
    Left = 240
    Top = 160
  end
  object UpdateNaklI: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklI'
      'set'
      '  PointNo = :PointNo,'
      '  NaklNo = :NaklNo,'
      '  DateNakl = :DateNakl,'
      '  Nom = :Nom,'
      '  PointNoIn = :PointNoIn,'
      '  PointNoOut = :PointNoOut,'
      '  BuhNo = :BuhNo,'
      '  Tip = :Tip'
      'where'
      '  PointNo = :OLD_PointNo and'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklI'
      
        '  (PointNo, NaklNo, DateNakl, Nom, PointNoIn, PointNoOut, BuhNo,' +
        ' Tip)'
      'values'
      
        '  (:PointNo, :NaklNo, :DateNakl, :Nom, :PointNoIn, :PointNoOut, ' +
        ':BuhNo, '
      '   :Tip)')
    DeleteSQL.Strings = (
      'delete from NaklI'
      'where'
      '  PointNo = :OLD_PointNo and'
      '  NaklNo = :OLD_NaklNo')
    Left = 240
    Top = 224
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 408
    Top = 112
    object acExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acEdit: TAction
      Caption = 'acEdit'
      OnExecute = acEditExecute
    end
    object acAddNakl: TAction
      Caption = 'Добавить'
      OnExecute = acAddNaklExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 336
    Top = 184
    object N1: TMenuItem
      Action = acAddNakl
      ShortCut = 45
    end
  end
end
