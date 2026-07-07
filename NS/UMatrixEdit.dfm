object fmEditMatrix: TfmEditMatrix
  Left = 227
  Top = 146
  Width = 696
  Height = 480
  Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 40
    ButtonHeight = 36
    ButtonWidth = 70
    Caption = 'ToolBar1'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Images = dmDataModule.ImageList1
    ParentFont = False
    ShowCaptions = True
    TabOrder = 0
    object ToolButton4: TToolButton
      Left = 0
      Top = 0
      Caption = #1052#1072#1090#1088#1080#1094#1072
      ImageIndex = 45
      OnClick = ToolButton4Click
    end
    object ToolButton1: TToolButton
      Left = 70
      Top = 0
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      Enabled = False
      ImageIndex = 1
      Visible = False
      OnClick = ToolButton1Click
    end
    object ToolButton3: TToolButton
      Left = 140
      Top = 0
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      Enabled = False
      ImageIndex = 9
      OnClick = ToolButton3Click
    end
    object ToolButton2: TToolButton
      Left = 210
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton2Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 40
    Width = 688
    Height = 413
    Align = alClient
    DataSource = DataSource1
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
    ParentFont = False
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnKeyUp = DBGridEh1KeyUp
  end
  object QSmatrix_agent: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select M.MatrixNo,M.Datematrix, S.SotrudName     '
      'from Matrix as M, Sotrud as S'
      'where (S.SotrudNo=M.SotrudNo)  and'
      '           (M.Datematrix>=:DateBegin) and'
      '           (M.Datematrix<=:DateEnd) '
      '           ')
    Macros = <>
    Left = 24
    Top = 88
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DateEnd'
        ParamType = ptUnknown
      end>
    object QSmatrix_agentMatrixNo: TAutoIncField
      FieldName = 'MatrixNo'
    end
    object QSmatrix_agentDatematrix: TDateTimeField
      FieldName = 'Datematrix'
    end
    object QSmatrix_agentSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object mdData: TRxMemoryData
    FieldDefs = <>
    Left = 280
    Top = 96
    object mdDataPost: TStringField
      FieldName = 'Post'
      Size = 150
    end
    object mdDataAddress: TStringField
      FieldName = 'Address'
      Size = 150
    end
    object mdDataAddressNo: TIntegerField
      FieldName = 'AddressNo'
    end
    object mdDataPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object mdDataMatrixNo: TIntegerField
      FieldName = 'MatrixNo'
    end
    object mdDataSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object mdDataSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 250
    end
    object mdDataField1: TIntegerField
      FieldName = '1'
      Origin = '0'
    end
    object mdDataField2: TIntegerField
      FieldName = '2'
      Origin = '0'
    end
    object mdDataField3: TIntegerField
      FieldName = '3'
      Origin = '0'
    end
    object mdDataField4: TIntegerField
      FieldName = '4'
      Origin = '0'
    end
    object mdDataField5: TIntegerField
      FieldName = '5'
      Origin = '0'
    end
    object mdDataField6: TIntegerField
      FieldName = '6'
      Origin = '0'
    end
    object mdDataField7: TIntegerField
      FieldName = '7'
      Origin = '0'
    end
    object mdDataField8: TIntegerField
      FieldName = '8'
      Origin = '0'
    end
    object mdDataField9: TIntegerField
      FieldName = '9'
      Origin = '0'
    end
    object mdDataField10: TIntegerField
      FieldName = '10'
      Origin = '0'
    end
    object mdDataField11: TIntegerField
      FieldName = '11'
      Origin = '0'
    end
    object mdDataField12: TIntegerField
      FieldName = '12'
      Origin = '0'
    end
    object mdDataField13: TIntegerField
      FieldName = '13'
      Origin = '0'
    end
    object mdDataField14: TIntegerField
      FieldName = '14'
      Origin = '0'
    end
    object mdDataField15: TIntegerField
      FieldName = '15'
      Origin = '0'
    end
    object mdDataField16: TSmallintField
      FieldName = '16'
      Origin = '0'
    end
    object mdDataField17: TIntegerField
      FieldName = '17'
      Origin = '0'
    end
    object mdDataField18: TIntegerField
      FieldName = '18'
      Origin = '0'
    end
    object mdDataField19: TIntegerField
      FieldName = '19'
      Origin = '0'
    end
    object mdDataField20: TIntegerField
      FieldName = '20'
      Origin = '0'
    end
    object mdDataField21: TIntegerField
      FieldName = '21'
      Origin = '0'
    end
    object mdDataField22: TIntegerField
      FieldName = '22'
      Origin = '0'
    end
    object mdDataField23: TIntegerField
      FieldName = '23'
      Origin = '0'
    end
    object mdDataField24: TIntegerField
      FieldName = '24'
      Origin = '0'
    end
    object mdDataField25: TIntegerField
      FieldName = '25'
      Origin = '0'
    end
    object mdDataField26: TIntegerField
      FieldName = '26'
      Origin = '0'
    end
    object mdDataField27: TIntegerField
      FieldName = '27'
      Origin = '0'
    end
    object mdDataField28: TIntegerField
      FieldName = '28'
      Origin = '0'
    end
    object mdDataField29: TIntegerField
      FieldName = '29'
      Origin = '0'
    end
    object mdDataField30: TIntegerField
      FieldName = '30'
      Origin = '0'
    end
  end
  object QNameNavuk: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select * from NavukiTP'
      'where  Ispolzyetsja <> 0'
      ''
      'order by OrderNo')
    Macros = <>
    Left = 112
    Top = 88
  end
  object QPost_Adres: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select  P.Name, '
      '         A.Address,'
      '         P.PostNo,'
      '         A.AddressNo'
      'From Post as P, AddressPost as A'
      'Where (P.PostNo in (%PostNo)) and'
      '       (A.PostNo=P.PostNo)'
      'group by  P.Name, '
      '         A.Address,'
      '         P.PostNo,'
      '         A.AddressNo '
      'order by  P.Name, A.AddressNo')
    Macros = <
      item
        DataType = ftString
        Name = 'PostNo'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 88
    Top = 144
  end
  object QLoadMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select * From Matrixnavuk'
      ' where matrixNo=:MatrixNo'
      'order by  PostNo, AddressNo')
    Macros = <>
    Left = 16
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'MatrixNo'
        ParamType = ptInput
        Value = '1'
      end>
    object QLoadMatrixMn_id: TAutoIncField
      FieldName = 'Mn_id'
      Origin = 'BASE.Matrixnavuk.Mn_id'
    end
    object QLoadMatrixMatrixNo: TIntegerField
      FieldName = 'MatrixNo'
      Origin = 'BASE.Matrixnavuk.MatrixNo'
    end
    object QLoadMatrixNavukNo: TIntegerField
      FieldName = 'NavukNo'
      Origin = 'BASE.Matrixnavuk.NavukNo'
    end
    object QLoadMatrixMark: TIntegerField
      FieldName = 'Mark'
      Origin = 'BASE.Matrixnavuk.Mark'
    end
    object QLoadMatrixPostNo: TIntegerField
      FieldName = 'PostNo'
      Origin = 'BASE.Matrixnavuk.PostNo'
    end
    object QLoadMatrixAddressNo: TIntegerField
      FieldName = 'AddressNo'
      Origin = 'BASE.Matrixnavuk.AddressNo'
    end
  end
  object DataSource1: TDataSource
    DataSet = mdData
    Left = 272
    Top = 160
  end
  object QSaveMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Update Matrix Set  UserNo=:UserNo '
      'where MatrixNo=:MatrixNo'
      ''
      'Select * from matrix')
    Macros = <>
    Left = 480
    Top = 72
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MatrixNo'
        ParamType = ptUnknown
      end>
  end
  object QNavuk_On_In: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select NavukNo, PostNo from MatrixNavuk'
      'where (MatrixNo=:MatrixNo) and'
      '      (NavukNo=:NavukNo) and'
      '      (PostNo=:PostNo) and'
      '      (AddressNo=:AddressNo) ')
    Macros = <>
    Left = 568
    Top = 72
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'MatrixNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NavukNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
        ParamType = ptUnknown
      end>
  end
  object QUpdateMatrixNavuk: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'UpDate MatrixNavuk set Mark=:Mark '
      'where (MatrixNo=:MatrixNo) and'
      '      (NavukNo=:NavukNo) and'
      '      (PostNo=:PostNo) and'
      '      (AddressNo=:AddressNo)'
      ''
      'Select *  From  Matrix')
    Macros = <>
    Left = 488
    Top = 136
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Mark'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MatrixNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NavukNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
        ParamType = ptUnknown
      end>
  end
  object QSaveMNavuk: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Insert Into MatrixNavuk (MatrixNo, NavukNo,Mark,PostNo,AddressNo' +
        ') '
      'values (:MatrixNo, :NavukNo,:Mark,:PostNo,:AddressNo)'
      ''
      'select MatrixNo from matrix')
    Macros = <>
    Left = 512
    Top = 232
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'MatrixNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NavukNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Mark'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
        ParamType = ptUnknown
      end>
  end
  object QAccses: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from users '
      'where UserNo=:UserNo;')
    Macros = <>
    Left = 128
    Top = 312
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end>
  end
  object QDateMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select * From Matrix'
      ' where MatrixNo=:MatrixNo')
    Macros = <>
    Left = 584
    Top = 240
    ParamData = <
      item
        DataType = ftInteger
        Name = 'MatrixNo'
        ParamType = ptInput
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 296
    Top = 224
    object N1: TMenuItem
      AutoHotkeys = maAutomatic
      Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1077#1077' '#1086#1082#1085#1086
      ShortCut = 16471
      OnClick = N1Click
    end
  end
end
