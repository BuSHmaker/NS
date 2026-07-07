object fmCloseReturn1: TfmCloseReturn1
  Left = 13
  Top = 203
  Width = 812
  Height = 564
  Caption = #1042#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 804
    Height = 531
    Align = alClient
    TabOrder = 0
    object CoolBar1: TCoolBar
      Left = 1
      Top = 1
      Width = 802
      Height = 46
      AutoSize = True
      Bands = <
        item
          Control = ToolBar1
          ImageIndex = -1
          MinHeight = 42
          Width = 798
        end>
      object ToolBar1: TToolBar
        Left = 9
        Top = 0
        Width = 785
        Height = 42
        AutoSize = True
        ButtonHeight = 40
        ButtonWidth = 62
        Caption = 'ToolBar1'
        Flat = True
        Images = dmDataModule.ImageList1
        ShowCaptions = True
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Action = acDel
          AutoSize = True
          ParentShowHint = False
          ShowHint = True
        end
        object ToolButton2: TToolButton
          Left = 66
          Top = 0
          Action = acExit
          ParentShowHint = False
          ShowHint = True
        end
      end
    end
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 47
      Width = 802
      Height = 464
      Align = alClient
      ColumnDefValues.Title.TitleButton = True
      DataSource = dsNaklPtoNaklR
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      PopupMenu = PopupMenu2
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'DateClose'
          Footers = <>
          Title.Caption = #1042#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090'|'#1044#1072#1090#1072
          Width = 78
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footers = <>
          Title.Caption = #1042#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090'|'#1057#1091#1084#1084#1072
          Width = 93
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'UserName'
          Footers = <>
          Title.Caption = #1042#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090'|'#1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
          Width = 122
        end
        item
          EditButtons = <>
          FieldName = 'NomP'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103'/'#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#8470
          Width = 64
        end
        item
          EditButtons = <>
          FieldName = 'DateNaklP'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103'/'#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1072#1090#1072
          Width = 80
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'SummaP'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103'/'#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1057#1091#1084#1084#1072
          Width = 74
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'SummaDolgP'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103'/'#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1086#1083#1075
          Width = 77
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'AddressNaklP'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103'/'#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1040#1076#1088#1077#1089
          Width = 142
        end
        item
          EditButtons = <>
          FieldName = 'NomR'
          Footers = <>
          Title.Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#8470
          Width = 52
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'DateNaklR'
          Footers = <>
          Title.Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1072#1090#1072
          Width = 75
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'SummaR'
          Footers = <>
          Title.Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1057#1091#1084#1084#1072
          Width = 80
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'SummaDolgR'
          Footers = <>
          Title.Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1086#1083#1075
          Width = 75
          WordWrap = True
        end
        item
          EditButtons = <>
          FieldName = 'AddressNaklR'
          Footers = <>
          Title.Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1040#1076#1088#1077#1089
          Width = 145
        end
        item
          EditButtons = <>
          FieldName = 'Name'
          Footers = <>
          Title.Caption = #1055#1072#1088#1090#1085#1077#1088
          Width = 196
        end>
    end
    object StatusBar1: TStatusBar
      Left = 1
      Top = 511
      Width = 802
      Height = 19
      Panels = <>
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 384
    Top = 96
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1047#1072#1082#1088#1099#1090#1100' '#1092#1086#1088#1084#1091
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      Hint = #1054#1090#1084#1077#1085#1072' '#1074#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090#1072
      ImageIndex = 17
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
  object dsNaklPtoNaklR: TDataSource
    DataSet = quNaklPtoNaklR
    Left = 312
    Top = 184
  end
  object quNaklPtoNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT  NaklR.NaklNo NaklRNaklNo, NaklR.Nom NomR, NaklR.DateNakl' +
        ' DateNaklR,'
      
        '        NaklR.Summa SummaR, NaklR.SummaDolg SummaDolgR, NaklPToN' +
        'aklR.DateClose,'
      
        '        NaklPToNaklR.Summa, Users.UserName, NaklP.NaklNo NaklPNa' +
        'klNo,'
      
        '        CONVERT(VarChar(10),NaklP.Nom) NomP, NaklP.DateNakl Date' +
        'NaklP, NaklP.Summa SummaP,'
      
        '        NaklP.SummaDolg SummaDolgP,Post.Name, PAP.Address Addres' +
        'sNaklP,'
      
        '        RAP.Address AddressNaklR,Convert(VarChar(10),'#39'NaklP'#39') Ty' +
        'peRet'
      
        'FROM    NaklP left outer join AddressPost PAP ON ((PAP.PostNo = ' +
        'NaklP.PostNo)'
      '                       AND (PAP.AddressNo = NaklP.AddressNo)),'
      
        '        NaklR left outer join AddressPost RAP ON ((RAP.PostNo = ' +
        'NaklR.PostNo)'
      
        '                       AND (RAP.AddressNo = NaklR.AddressNo)) , ' +
        'NaklPToNaklR'
      
        '        left outer join Users ON (Users.UserNo = NaklPToNaklR.Us' +
        'erNo),'
      '        Post'
      'WHERE   NaklR.NaklNo = NaklPToNaklR.NaklR_NaklNo    and'
      '        NaklP.NaklNo = NaklPToNaklR.NaklP_NaklNo    and'
      '        NaklP.PostNo=Post.PostNo and'
      '        %_where'
      'UNION ALL'
      
        'SELECT  NaklR.NaklNo NaklRNaklNo, NaklR.Nom NomR, NaklR.DateNakl' +
        ' DateNaklR,'
      
        '        NaklR.Summa SummaR, NaklR.SummaDolg SummaDolgR, NaklRToN' +
        'aklRRet.DateClose,'
      
        '        NaklRToNaklRRet.Summa, Users.UserName, NaklRRet.NaklNo N' +
        'aklPNaklNo,'
      
        '        NaklRRet.Nom NomP, NaklRRet.DateNakl DateNaklP, NaklRRet' +
        '.SummaOut SummaP,'
      
        '        NaklRRet.SummaDolg SummaDolgP,Post.Name, PAP.Address Add' +
        'ressNaklP,'
      
        '        RAP.Address AddressNaklR,Convert(VarChar(10),'#39'NaklRRet'#39')' +
        ' TypeRet'
      
        'FROM    NaklRRet left outer join AddressPost PAP ON ((PAP.PostNo' +
        ' = NaklRRet.PostNo)'
      
        '                       AND (PAP.AddressNo = NaklRRet.AddressNo))' +
        ','
      
        '        NaklR left outer join AddressPost RAP ON ((RAP.PostNo = ' +
        'NaklR.PostNo)'
      
        '                       AND (RAP.AddressNo = NaklR.AddressNo)) , ' +
        'NaklRToNaklRRet'
      
        '        left outer join Users ON (Users.UserNo = NaklRToNaklRRet' +
        '.UserNo),'
      '        Post'
      'WHERE   NaklR.NaklNo = NaklRToNaklRRet.NaklR_NaklNo    and'
      '        NaklRRet.NaklNo = NaklRToNaklRRet.NaklRRet_NaklNo    and'
      '        NaklRRet.PostNo=Post.PostNo and'
      '        %_where'
      'ORDER BY %_orderby'
      ''
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_orderby'
        ParamType = ptInput
        Value = 'NaklPToNaklR.DateClose, NaklP.DateNakl'
      end>
    Left = 312
    Top = 128
    object quNaklPtoNaklRNomR: TIntegerField
      FieldName = 'NomR'
      Origin = 'NaklR.Nom'
    end
    object quNaklPtoNaklRDateNaklR: TDateTimeField
      FieldName = 'DateNaklR'
      Origin = 'NaklR.DateNakl'
    end
    object quNaklPtoNaklRSummaR: TBCDField
      FieldName = 'SummaR'
      Origin = 'NaklR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPtoNaklRSummaDolgR: TBCDField
      FieldName = 'SummaDolgR'
      Origin = 'NaklR.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPtoNaklRDateClose: TDateTimeField
      FieldName = 'DateClose'
      Origin = 'NaklPToNaklR.DateClose'
    end
    object quNaklPtoNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'NaklPToNaklR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPtoNaklRUserName: TStringField
      FieldName = 'UserName'
      Origin = 'Users.UserName'
      FixedChar = True
    end
    object quNaklPtoNaklRDateNaklP: TDateTimeField
      FieldName = 'DateNaklP'
      Origin = 'NaklP.DateNakl'
    end
    object quNaklPtoNaklRSummaP: TBCDField
      FieldName = 'SummaP'
      Origin = 'NaklP.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPtoNaklRSummaDolgP: TBCDField
      FieldName = 'SummaDolgP'
      Origin = 'NaklP.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPtoNaklRNaklRNaklNo: TIntegerField
      FieldName = 'NaklRNaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklPtoNaklRNaklPNaklNo: TIntegerField
      FieldName = 'NaklPNaklNo'
      Origin = 'BASE.NaklP.NaklNo'
    end
    object quNaklPtoNaklRName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklPtoNaklRAddressNaklP: TStringField
      FieldName = 'AddressNaklP'
      Origin = 'AddressNaklP'
      FixedChar = True
      Size = 50
    end
    object quNaklPtoNaklRAddressNaklR: TStringField
      FieldName = 'AddressNaklR'
      Origin = 'AddressNaklR'
      FixedChar = True
      Size = 50
    end
    object quNaklPtoNaklRNomP: TStringField
      FieldName = 'NomP'
      FixedChar = True
      Size = 10
    end
    object quNaklPtoNaklRTypeRet: TStringField
      FieldName = 'TypeRet'
      FixedChar = True
      Size = 10
    end
  end
  object quDelNaklPToNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'if :Type = '#39'NaklP'#39
      ' begin'
      '  delete from NaklPToNaklR'
      '  where NaklPToNaklR.NaklP_NaklNo =:NaklP_NaklNo and'
      '        NaklPToNaklR.NaklR_NaklNo =:NaklR_NaklNo'
      ' end'
      'else'
      ' begin'
      '  if :Type = '#39'NaklRRet'#39
      '   begin'
      '    delete from NaklRToNaklRRet'
      '    where NaklRToNaklRRet.NaklRRet_NaklNo =:NaklP_NaklNo and'
      '          NaklRToNaklRRet.NaklR_NaklNo =:NaklR_NaklNo'
      '   end'
      ' end'
      ''
      '           '
      '')
    Left = 472
    Top = 200
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Type'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'NaklP_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'Type'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'NaklP_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end>
  end
  object PopupMenu2: TPopupMenu
    Left = 272
    Top = 288
    object N1: TMenuItem
      Action = acDel
    end
  end
end
