object fmEditmatrixNavuTP2: TfmEditmatrixNavuTP2
  Left = 265
  Top = 139
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077
  ClientHeight = 453
  ClientWidth = 473
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 473
    Height = 25
    Caption = 'ToolBar1'
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 2
      Caption = 'ToolButton1'
      ImageIndex = 15
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 23
      Top = 2
      Caption = 'ToolButton2'
      ImageIndex = 33
      OnClick = ToolButton2Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 25
    Width = 473
    Height = 428
    Align = alClient
    Ctl3D = False
    DataSource = dsMatrix
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnKeyUp = DBGridEh1KeyUp
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameNavuk'
        Footers = <>
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #1053#1072#1074#1099#1082#1080
        Width = 343
      end
      item
        DisplayFormat = '#,##0.00'
        EditButtons = <>
        FieldName = 'MarkPlan'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1054#1094#1077#1085#1082#1072
        Width = 89
      end>
  end
  object qrNavuki_Mark: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select NavukNo, NameNavuk From NavukiTP'
      'where NavukiTP.Ispolzyetsja=1'
      'order by OrderNo')
    Macros = <>
    Left = 192
    Top = 128
  end
  object qrFindMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * From MatrixTP2'
      'where (DatePlan >=:DateBegin) and'
      '      (DatePlan <=:DateEnd) and'
      '      (SotrudNo=:AgentNo) ')
    Macros = <>
    Left = 24
    Top = 128
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftInteger
        Name = 'AgentNo'
        ParamType = ptInput
        Value = '177'
      end>
  end
  object qrSerchAgent: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select SotrudNo From Sotrud '
      'Where SotrudName=:SName')
    Macros = <>
    Left = 88
    Top = 128
    ParamData = <
      item
        DataType = ftString
        Name = 'SName'
        ParamType = ptInput
        Value = 'werwer'
      end>
  end
  object mdMatrixTP2: TRxMemoryData
    FieldDefs = <>
    Left = 24
    Top = 208
    object mdMatrixTP2NavukNo: TIntegerField
      FieldName = 'NavukNo'
    end
    object mdMatrixTP2NameNavuk: TStringField
      FieldName = 'NameNavuk'
      Size = 150
    end
    object mdMatrixTP2MarkPlan: TFloatField
      FieldName = 'MarkPlan'
    end
  end
  object dsMatrix: TDataSource
    DataSet = mdMatrixTP2
    Left = 88
    Top = 208
  end
  object qrOldMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select  NTP.NavukNo, NTP.NameNavuk, MTP2.MarkPlan '
      'from MatrixTP2 as MTP2, NavukiTP as NTP'
      'where (MTP2.NavukNo=NTP.NavukNo) and'
      '      (MTP2.DatePlan=:DP) and'
      '      (MTP2.SotrudNo=:SNo) and '
      '      (NTP.Ispolzyetsja = 1)'
      'order by NTP.OrderNo')
    Macros = <>
    Left = 304
    Top = 128
    ParamData = <
      item
        DataType = ftDate
        Name = 'DP'
        ParamType = ptInput
        Value = '01.01.2007'
      end
      item
        DataType = ftInteger
        Name = 'SNo'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object UpdateMarkNavuk: TUpdateSQL
    ModifySQL.Strings = (
      'UpDate MatrixTP2 set MarkPlan=:MarkPlan '
      'where (DatePlan=:DatePlan) and '
      '      (SotrudNo=:SotrudNo) and'
      '      (NavukNo=:NavukNo)')
    InsertSQL.Strings = (
      'Insert Into MatrixTP2 (DatePlan,SotrudNo,NavukNo, MarkPlan)'
      'Values (:DatePlan,:SotrudNo,:NavukNo,:MarkPlan)')
    Left = 192
    Top = 208
  end
  object qrMatrixTP2: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    RequestLive = True
    SQL.Strings = (
      'Select * From MatrixTP2')
    UpdateObject = UpdateMarkNavuk
    Macros = <>
    Left = 328
    Top = 208
  end
end
