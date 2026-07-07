object fmEditNaklForContract: TfmEditNaklForContract
  Left = 220
  Top = 189
  Width = 526
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = 'Список накладных'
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
    Top = 38
    Width = 518
    Height = 310
    Align = alClient
    DataSource = dsEditNaklForContract
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = 'Код'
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
        FieldName = 'DateNakl'
        Title.Caption = 'Дата'
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = 'Получатель'
        Width = 203
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = 'Сумма'
        Width = 73
        Visible = True
      end>
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 518
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DisabledImages = dmDataModule.ImageList1
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = acExit
    end
  end
  object dsEditNaklForContract: TDataSource
    DataSet = quNaklForContract
    Left = 120
    Top = 216
  end
  object quNaklForContract: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        ' SELECT NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,NaklR.Summa,Post.N' +
        'ame'
      ' FROM NaklR,Post'
      ' WHERE NaklR.DateNakl>=:DateBegin and'
      '       NaklR.DateNakl<=:DateEnd   and'
      '       NaklR.PostNoFirst=Post.PostNo and'
      '       NaklR.PostNoFirst=:PostNo')
    Left = 256
    Top = 128
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quNaklForContractNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklForContractNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklForContractDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklForContractSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklForContractName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 368
    Top = 112
    object acExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acNakl: TAction
      Caption = 'Просмотр'
      ImageIndex = 6
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 168
    Top = 136
    object N2: TMenuItem
      Action = acExit
    end
  end
end
