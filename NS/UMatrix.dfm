object fmMatrix: TfmMatrix
  Left = 109
  Top = 151
  Width = 800
  Height = 480
  Caption = #1052#1072#1090#1088#1080#1094#1072' '#1085#1072#1074#1099#1082#1086#1074' '#1058#1055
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
    Width = 792
    Height = 38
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
    object DateTimePicker1: TDateTimePicker
      Left = 0
      Top = 0
      Width = 96
      Height = 36
      Date = 39157.749738668980000000
      Time = 39157.749738668980000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnCloseUp = DateTimePicker1CloseUp
    end
    object ComboEdit1: TComboEdit
      Left = 96
      Top = 0
      Width = 258
      Height = 36
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000FFFFFF00000000
        0000000000000000FFFFFF000000000000000000000000FFFFFFFFFFFF000000
        000000000000000000FFFFFF000000000000000000000000FFFFFF0000000000
        00000000000000FFFFFFFFFFFF000000000000000000000000FFFFFF00000000
        0000000000000000FFFFFF000000000000000000000000FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ButtonWidth = 30
      NumGlyphs = 1
      ParentFont = False
      TabOrder = 0
      OnButtonClick = ComboEdit1ButtonClick
    end
    object ToolButton1: TToolButton
      Left = 354
      Top = 0
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      Enabled = False
      ImageIndex = 1
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 424
      Top = 0
      Caption = #1054#1087#1094#1080#1080
      Enabled = False
      ImageIndex = 6
      OnClick = ToolButton2Click
    end
    object ToolButton4: TToolButton
      Left = 494
      Top = 0
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      Enabled = False
      ImageIndex = 9
      OnClick = ToolButton4Click
    end
    object ToolButton5: TToolButton
      Left = 564
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton5Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 792
    Height = 415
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
  object QMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select * from NavukiTP'
      'where  Ispolzyetsja <> 0'
      'order By OrderNo')
    Macros = <>
    Left = 112
    Top = 120
  end
  object QSMatrixData: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      ' Select  P.Name, '
      '         A.Address,'
      '         P.PostNo,'
      '         A.AddressNo'
      'From Post as P, AddressPost as A'
      'Where (P.PostNo in (%PostNo)) and'
      '            --(A.AddressNo in (%AdresNo)) and '
      '            (A.PostNo=P.PostNo)'
      'group by  P.Name, '
      '         A.Address,'
      '         P.PostNo,'
      '         A.AddressNo '
      'order by  P.Name, A.Address')
    Macros = <
      item
        DataType = ftString
        Name = 'PostNo'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = 'AdresNo'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 232
    Top = 96
  end
  object mdData: TRxMemoryData
    FieldDefs = <>
    Left = 368
    Top = 200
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
  object DataSource1: TDataSource
    DataSet = mdData
    Left = 136
    Top = 312
  end
  object QSEditMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select  P.Name,'
      '       ISNull(A.Address,'#39' '#39') Address,'
      '       MN.NavukNo,'
      '       MN.Mark,'
      '       MN.matrixNo,'
      '       M.MatrixNo '
      'from Post as P, AddressPost as A, MatrixNavuk as MN, Matrix as M'
      'where (M.DateMatrix=:DateM) and'
      '      (M.SotrudNo=:SotrudNo) and'
      '     (MN.PostNo in (%PostNo)) and'
      '      (MN.MatrixNo=M.MatrixNo) and'
      '       (A.PostNo=MN.PostNo) and'
      '      (P.PostNo=MN.PostNo) and'
      '      (A.AddressNo=MN.AddressNo)'
      'Group By P.Name,'
      '       A.Address,'
      '       MN.NavukNo,'
      '       MN.Mark,'
      '       MN.matrixNo,'
      '       M.MatrixNo '
      'order by  P.Name, A.Address')
    Macros = <
      item
        DataType = ftString
        Name = 'PostNo'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 552
    Top = 216
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateM'
        ParamType = ptInput
        Value = '03.12.2007'
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object QSaveMatrixNavuk: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Insert Into MatrixNavuk (MatrixNo, NavukNo,Mark,PostNo,AddressNo' +
        ') '
      'values (:MatrixNo, :NavukNo,:Mark,:PostNo,:AddressNo)'
      ''
      'select MatrixNo from matrix')
    Macros = <>
    Left = 168
    Top = 248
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
  object QSaveProverka: TRxQuery
    DatabaseName = 'Base'
    RequestLive = True
    SQL.Strings = (
      'Select * From  Matrix '
      ' where (DateMatrix=:DateM) and'
      '            (SotrudNo=:SotrudNo)')
    Macros = <>
    Left = 488
    Top = 136
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateM'
        ParamType = ptInput
        Value = '03.12.2007'
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '63'
      end>
  end
  object QSaveMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Insert Into Matrix (DateMatrix, SotrudNo,UserNo) values (:DateM,' +
        ':SotrudNo,:UserNo)'
      'Select *  from  Matrix')
    Macros = <>
    Left = 448
    Top = 232
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateM'
        ParamType = ptInput
        Value = '03.12.2007'
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '12'
      end
      item
        DataType = ftInteger
        Name = 'UserNo'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object QMatrixNo: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Max(MatrixNo) MatrixNo  from Matrix')
    Macros = <>
    Left = 256
    Top = 248
  end
  object QUpdateMatrix: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Update Matrix Set DateMatrix=:DateM, UserNo=:UserNo '
      'where MatrixNo=:MatrixNo'
      ''
      'Select * from matrix'
      '')
    Macros = <>
    Left = 736
    Top = 152
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateM'
        ParamType = ptInput
        Value = '03.12.2004'
      end
      item
        DataType = ftInteger
        Name = 'UserNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftInteger
        Name = 'MatrixNo'
        ParamType = ptInput
        Value = '1'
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
    Left = 472
    Top = 328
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
  object QProverkaNavukIN: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select NavukNo, PostNo from MatrixNavuk'
      'where (MatrixNo=:MatrixNo) and'
      '      (NavukNo=:NavukNo) and'
      '      (PostNo=:PostNo) and'
      '      (AddressNo=:AddressNo) ')
    Macros = <>
    Left = 680
    Top = 304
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
  object QSMatrixFIO: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select M.SotrudNo, S.SotrudName  '
      'From Matrix as M, Sotrud as S'
      ' Where M.DateMatrix=:DateM and'
      '       S.SotrudNo in ( Select SotrudNo From Matrix where'
      '                      DateMatrix=:DateM ) and'
      '      M.SotrudNo=S.SotrudNo'
      'group by M.SotrudNo, S.SotrudName')
    Macros = <>
    Left = 576
    Top = 112
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateM'
        ParamType = ptInput
        Value = '03.11.2007'
      end
      item
        DataType = ftDate
        Name = 'DateM'
        ParamType = ptInput
      end>
  end
  object QAccsess: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from users '
      'where UserNo=:UserNo;')
    Macros = <>
    Left = 72
    Top = 96
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end>
  end
end
