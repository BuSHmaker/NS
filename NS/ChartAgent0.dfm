object fmChartAgent: TfmChartAgent
  Left = -3
  Top = 21
  Width = 784
  Height = 462
  Caption = 'fmChartAgent'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object DBChart1: TDBChart
    Left = 0
    Top = 0
    Width = 776
    Height = 435
    BackWall.Brush.Color = clWhite
    BackWall.Brush.Style = bsClear
    Title.Text.Strings = (
      'TDBChart')
    BottomAxis.DateTimeFormat = 'DD:MM'
    BottomAxis.LabelsAngle = 90
    Legend.Alignment = laTop
    View3D = False
    Align = alClient
    BevelOuter = bvNone
    PopupMenu = PopupMenu1
    TabOrder = 0
    DesignSize = (
      776
      435)
    object Label1: TLabel
      Left = 646
      Top = 0
      Width = 129
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Label1'
    end
    object Label3: TLabel
      Left = 646
      Top = 32
      Width = 129
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Label3'
    end
    object Label4: TLabel
      Left = 646
      Top = 48
      Width = 129
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Label4'
    end
    object Label2: TLabel
      Left = 646
      Top = 16
      Width = 129
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Label2'
    end
    object Series1: TLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      DataSource = spChartAgent
      SeriesColor = clRed
      Title = #1054#1090#1075#1088#1091#1079#1082#1072
      XLabelsSource = 'Date_'
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      XValues.ValueSource = 'Date_'
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
      YValues.ValueSource = 'SummaNaklR'
    end
    object Series2: TLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      DataSource = spChartAgent
      SeriesColor = clGreen
      Title = #1055#1088#1080#1093#1086#1076' '#1076#1077#1085#1077#1075
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      XValues.ValueSource = 'Date_'
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
      YValues.ValueSource = 'SummaPlatP'
    end
    object Series3: TPointSeries
      Marks.ArrowLength = 0
      Marks.Style = smsValue
      Marks.Visible = True
      DataSource = spChartAgent
      SeriesColor = clYellow
      Title = #1050#1086#1083'-'#1074#1086' '#1090#1086#1095#1077#1082
      VertAxis = aRightAxis
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = True
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      XValues.ValueSource = 'Date_'
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
      YValues.ValueSource = 'KolPostNo'
    end
    object Series4: TLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      DataSource = spChartAgent
      SeriesColor = clBlue
      Title = #1055#1083#1072#1085
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      XValues.ValueSource = 'Date_'
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
      YValues.ValueSource = 'PlanPerDay'
    end
  end
  object spChartAgent: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ChartAgent'
    Left = 184
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
        Value = '46'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.05.2004'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '31.05.2004'
      end>
    object spChartAgentDate_: TDateTimeField
      FieldName = 'Date_'
      DisplayFormat = 'dd.mm'
    end
    object spChartAgentSummaNaklR: TBCDField
      FieldName = 'SummaNaklR'
      Precision = 10
      Size = 2
    end
    object spChartAgentSummaPlatP: TBCDField
      FieldName = 'SummaPlatP'
      Precision = 10
      Size = 2
    end
    object spChartAgentKolPostNo: TBCDField
      FieldName = 'KolPostNo'
      Precision = 10
      Size = 2
    end
    object spChartAgentPlanPerDay: TBCDField
      FieldName = 'PlanPerDay'
      Precision = 10
      Size = 2
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 307
    Top = 104
  end
  object ActionList1: TActionList
    Left = 400
    Top = 312
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1072#1090#1100
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 56
    Top = 56
    object N1: TMenuItem
      Action = acPrint
    end
  end
end
