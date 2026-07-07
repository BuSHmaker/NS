object fmEditNaklI: TfmEditNaklI
  Left = 27
  Top = 17
  Width = 699
  Height = 522
  Caption = 'Накладная на внутреннее перемещение'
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 691
    Height = 121
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 687
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 91
        Width = 687
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 674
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
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 674
      Height = 91
      AutoSize = True
      ButtonHeight = 87
      Caption = 'ToolBar2'
      TabOrder = 1
      object Panel1: TPanel
        Left = 0
        Top = 2
        Width = 673
        Height = 87
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        OnExit = Panel1Exit
        object Label1: TLabel
          Left = 8
          Top = 0
          Width = 11
          Height = 13
          Caption = '№'
        end
        object Label2: TLabel
          Left = 96
          Top = 0
          Width = 26
          Height = 13
          Caption = 'Дата'
        end
        object Label3: TLabel
          Left = 184
          Top = 0
          Width = 19
          Height = 13
          Caption = 'Тип'
        end
        object Label4: TLabel
          Left = 408
          Top = 0
          Width = 34
          Height = 13
          Caption = 'Сумма'
        end
        object Label5: TLabel
          Left = 8
          Top = 40
          Width = 66
          Height = 13
          Caption = 'Отправитель'
        end
        object Label6: TLabel
          Left = 232
          Top = 40
          Width = 59
          Height = 13
          Caption = 'Получатель'
        end
        object deNom: TDBEdit
          Left = 8
          Top = 16
          Width = 81
          Height = 21
          DataField = 'Nom'
          DataSource = fmNaklI.dsNaklI
          TabOrder = 0
        end
        object deDateNakl: TDBEdit
          Left = 96
          Top = 16
          Width = 81
          Height = 21
          DataField = 'DateNakl'
          DataSource = fmNaklI.dsNaklI
          TabOrder = 1
        end
        object dePointNameOut: TDBEdit
          Left = 8
          Top = 56
          Width = 193
          Height = 21
          DataField = 'PointNameOut'
          DataSource = fmNaklI.dsNaklI
          ReadOnly = True
          TabOrder = 3
        end
        object dePointNameIn: TDBEdit
          Left = 232
          Top = 56
          Width = 193
          Height = 21
          DataField = 'PointNameIn'
          DataSource = fmNaklI.dsNaklI
          ReadOnly = True
          TabOrder = 5
        end
        object deSummaIn: TDBEdit
          Left = 344
          Top = 16
          Width = 97
          Height = 21
          TabStop = False
          DataField = 'SummaIn'
          DataSource = fmNaklI.dsNaklI
          ReadOnly = True
          TabOrder = 7
        end
        object lcBuh: TDBLookupComboBox
          Left = 184
          Top = 16
          Width = 113
          Height = 21
          DataField = 'NameBuh'
          DataSource = fmNaklI.dsNaklI
          TabOrder = 2
        end
        object bbPointOut: TBitBtn
          Left = 200
          Top = 56
          Width = 22
          Height = 21
          Action = acChangePointOut
          Caption = '--'
          TabOrder = 4
        end
        object bbPointIn: TBitBtn
          Left = 424
          Top = 56
          Width = 22
          Height = 21
          Action = acChangePointIn
          Caption = '--'
          TabOrder = 6
        end
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 121
    Width = 691
    Height = 333
    ActivePage = tsTovar
    Align = alClient
    TabOrder = 1
    object tsTovar: TTabSheet
      Caption = 'Товар'
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 683
        Height = 305
        Align = alClient
        DataSource = dsInternalMoves
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ItemNo'
            Title.Caption = 'Код'
            Width = 37
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTovar'
            Title.Caption = 'Наименование'
            Width = 264
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceIn'
            Title.Caption = 'Цена'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PriceInWithOutNDS'
            Title.Caption = 'Цена без НДС'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PartyNo'
            Title.Caption = 'Партия'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PartyNoIn'
            Title.Caption = 'Партия прихода'
            Width = 94
            Visible = True
          end>
      end
    end
    object tsTara: TTabSheet
      Caption = 'Тара'
      ImageIndex = 1
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 0
        Width = 683
        Height = 305
        Align = alClient
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 454
    Width = 691
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 480
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 568
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 356
    Top = 187
    object acExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acChangePointIn: TAction
      Caption = 'acChangePointIn'
      OnExecute = acChangePointInExecute
    end
    object acChangePointOut: TAction
      Caption = 'acChangePointOut'
      OnExecute = acChangePointOutExecute
    end
    object acAddTovar: TAction
      Caption = 'Добавить'
      OnExecute = acAddTovarExecute
    end
  end
  object quInternalMoves: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select IM.PointNo,IM.NaklNo,IM.ItemNo,IM.TovarNo,'
      '       IM.PriceIn,IM.PriceInWithOutNDS,IM.PartyNo,'
      '       IM.PartyNoIn,Tovar.NameTovar'
      'from InternalMoves IM,Tovar'
      'where IM.PointNo=:PointNo and'
      '      IM.NaklNo=:NaklNo   and'
      '      IM.TovarNo=Tovar.TovarNo'
      'order by ItemNo'
      ' '
      ' ')
    Macros = <>
    Left = 100
    Top = 177
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PointNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quInternalMovesPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.InternalMoves.PointNo'
    end
    object quInternalMovesNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.InternalMoves.NaklNo'
    end
    object quInternalMovesItemNo: TSmallintField
      FieldName = 'ItemNo'
      Origin = 'BASE.InternalMoves.ItemNo'
    end
    object quInternalMovesTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.InternalMoves.TovarNo'
    end
    object quInternalMovesPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.InternalMoves.PriceIn'
      Precision = 18
    end
    object quInternalMovesPriceInWithOutNDS: TFloatField
      FieldName = 'PriceInWithOutNDS'
      Origin = 'BASE.InternalMoves.PriceInWithOutNDS'
    end
    object quInternalMovesPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.InternalMoves.PartyNo'
      FixedChar = True
    end
    object quInternalMovesPartyNoIn: TStringField
      FieldName = 'PartyNoIn'
      Origin = 'BASE.InternalMoves.PartyNoIn'
      FixedChar = True
    end
    object quInternalMovesNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object dsInternalMoves: TDataSource
    DataSet = quInternalMoves
    Left = 100
    Top = 233
  end
  object UpdateInternalMoves: TUpdateSQL
    Left = 100
    Top = 281
  end
  object PopupMenu1: TPopupMenu
    Left = 268
    Top = 265
    object N1: TMenuItem
      Action = acAddTovar
      ShortCut = 45
    end
  end
end
