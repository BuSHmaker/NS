object fmGetLastUpdateBase: TfmGetLastUpdateBase
  Left = 296
  Top = 220
  Width = 424
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = #1044#1072#1090#1072' '#1086#1073#1085#1086#1074#1083#1077#1085#1080#1103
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 416
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 412
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 399
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acRefresh
      end
      object ToolButton1: TToolButton
        Left = 23
        Top = 0
        Action = acExit
      end
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 416
    Height = 314
    Align = alClient
    DataSource = dsGetLastUpdateBase
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PointName'
        Title.Caption = #1060#1080#1083#1080#1072#1083
        Width = 254
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LastDate'
        Title.Caption = #1044#1072#1090#1072' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074
        Width = 120
        Visible = True
      end>
  end
  object spGetLastUpdateBase: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetLastUpdateBase'
    Left = 128
    Top = 160
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end>
    object spGetLastUpdateBasePointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spGetLastUpdateBaseLastDate: TDateTimeField
      FieldName = 'LastDate'
      DisplayFormat = 'dd/mm/yyyy hh:mm'
    end
  end
  object dsGetLastUpdateBase: TDataSource
    DataSet = spGetLastUpdateBase
    Left = 128
    Top = 208
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 192
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      OnExecute = acRefreshExecute
    end
  end
end
