object fmUpdater: TfmUpdater
  Left = 146
  Top = 203
  Width = 615
  Height = 518
  Caption = #1054#1073#1085#1086#1074#1083#1077#1085#1080#1077' '#1089#1087#1088#1072#1074#1086#1095#1085#1080#1082#1086#1074' '#1092#1080#1083#1080#1072#1083#1086#1074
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
  object GroupBox3: TGroupBox
    Left = 0
    Top = 424
    Width = 607
    Height = 61
    Align = alBottom
    TabOrder = 0
    object BitBtn2: TBitBtn
      Left = 310
      Top = 20
      Width = 92
      Height = 30
      Caption = #1042#1099#1093#1086#1076
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 607
    Height = 129
    Align = alTop
    TabOrder = 1
    object Label2: TLabel
      Left = 39
      Top = 30
      Width = 134
      Height = 16
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100' '#1092#1080#1083#1080#1072#1083
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btExec: TButton
      Left = 394
      Top = 30
      Width = 168
      Height = 30
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100' '#1086#1073#1085#1086#1074#1083#1077#1085#1080#1077
      TabOrder = 0
      OnClick = btExecClick
    end
    object cbDestination: TComboBox
      Left = 187
      Top = 30
      Width = 179
      Height = 25
      Style = csDropDownList
      ItemHeight = 17
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 129
    Width = 607
    Height = 295
    Align = alClient
    TabOrder = 2
    object RxDBGrid1: TRxDBGrid
      Left = 1
      Top = 1
      Width = 605
      Height = 293
      Align = alClient
      DataSource = dsResult
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'TableName'
          Title.Caption = #1058#1072#1073#1083#1080#1094#1072
          Width = 200
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Error'
          Title.Caption = 'ErrorNo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KolDel'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KolIns'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KolUpd'
          Visible = True
        end>
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName,ServerName'
      'from Points'
      'where ISNULL(DataBaseName,'#39#39') <> '#39#39
      '   and ISNULL(ServerName,'#39#39') <> '#39#39
      'order by PointName')
    Left = 504
    Top = 216
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      FixedChar = True
      Size = 50
    end
    object quPointServerName: TStringField
      FieldName = 'ServerName'
      FixedChar = True
      Size = 50
    end
  end
  object spUpdateTablesFilial: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.UpdateTablesFilial'
    Left = 248
    Top = 177
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@FullProcedureName'
        ParamType = ptInput
      end>
    object spUpdateTablesFilialError: TIntegerField
      FieldName = 'Error'
    end
    object spUpdateTablesFilialTableName: TStringField
      FieldName = 'TableName'
      FixedChar = True
      Size = 150
    end
    object spUpdateTablesFilialKolDel: TIntegerField
      FieldName = 'KolDel'
    end
    object spUpdateTablesFilialKolIns: TIntegerField
      FieldName = 'KolIns'
    end
    object spUpdateTablesFilialKolUpd: TIntegerField
      FieldName = 'KolUpd'
    end
  end
  object dsResult: TDataSource
    DataSet = quExec
    Left = 424
    Top = 280
  end
  object quExec: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'EXEC (:FullProcedureName)')
    Left = 424
    Top = 216
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'FullProcedureName'
        ParamType = ptUnknown
      end>
  end
end
