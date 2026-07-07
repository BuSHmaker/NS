object fmPostForRashod: TfmPostForRashod
  Left = 58
  Top = 207
  Width = 810
  Height = 498
  Caption = #1057#1087#1088#1072#1074#1086#1095#1085#1080#1082' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 59
    Width = 802
    Height = 406
    Align = alClient
    DataSource = dsPost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = #1050#1086#1076
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089' '#1076#1086#1089#1090#1072#1074#1082#1080
        Width = 400
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameLong'
        Title.Caption = #1055#1086#1083#1085#1086#1077' '#1085#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 250
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 28
    Width = 802
    Height = 31
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 27
        Width = 798
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 785
      Height = 27
      AutoSize = True
      ButtonHeight = 25
      Caption = 'ToolBar1'
      Flat = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object Label1: TLabel
        Left = 8
        Top = 0
        Width = 81
        Height = 25
        AutoSize = False
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      object edName: TEdit
        Left = 89
        Top = 0
        Width = 217
        Height = 25
        TabOrder = 0
        OnChange = edNameChange
        OnKeyDown = edNameKeyDown
      end
      object ToolButton5: TToolButton
        Left = 306
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object Label2: TLabel
        Left = 314
        Top = 0
        Width = 32
        Height = 25
        AutoSize = False
        Caption = #1040#1076#1088#1077#1089
      end
      object edAddress: TEdit
        Left = 346
        Top = 0
        Width = 224
        Height = 25
        TabOrder = 1
        OnChange = edNameChange
        OnKeyDown = edNameKeyDown
      end
    end
  end
  object CoolBar2: TCoolBar
    Left = 0
    Top = 0
    Width = 802
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 24
        Width = 798
      end>
    object ToolBar2: TToolBar
      Left = 9
      Top = 0
      Width = 785
      Height = 24
      AutoSize = True
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExtSearch
      end
      object ToolButton3: TToolButton
        Left = 23
        Top = 0
        Action = acOk
      end
      object ToolButton4: TToolButton
        Left = 46
        Top = 0
        Action = acCancel
      end
    end
  end
  object quPost: TRxQuery
    AfterOpen = quPostAfterOpen
    BeforeClose = quPostBeforeClose
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.PostNo,Post.Name,Post.NameLong,AddressPost.AddressNo' +
        ','
      '       AddressPost.Address,Post.CategorNo,Post.OKPO'
      'from Post,AddressPost'
      'where Post.PostNo=AddressPost.PostNo and'
      '      Post.Arhiv=0 and'
      '      AddressPost.NotWork=0 and'
      '      :SotrudNo = 0 and'
      '      %_where'
      'union all'
      
        'select Post.PostNo,Post.Name,Post.NameLong,AddressPost.AddressNo' +
        ','
      '       AddressPost.Address,Post.CategorNo,Post.OKPO'
      'from Post,AddressPost,AddressPostToSotrud APTS'
      'where Post.PostNo=AddressPost.PostNo'
      ' and  Post.Arhiv=0'
      ' and  AddressPost.NotWork=0'
      ' and  :SotrudNo <> 0'
      ' and  Post.PostNo = APTS.PostNo'
      ' and  AddressPost.AddressNo = APTS.AddressNo'
      ' and  APTS.SotrudNo = :SotrudNo'
      ' and %_where'
      'order by %_order'
      'option (fast 100)'
      ' '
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
        Name = '_order'
        ParamType = ptInput
        Value = 'Post.Name,AddressPost.Address'
      end>
    Left = 248
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
    end
    object quPostOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 248
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 320
    Top = 112
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 536
    Top = 104
    object acExtSearch: TAction
      Caption = 'acExtSearch'
      Hint = #1056#1072#1089#1096#1080#1088#1077#1085#1085#1099#1081' '#1087#1086#1080#1089#1082
      ImageIndex = 44
      ShortCut = 16454
      OnExecute = acExtSearchExecute
    end
    object acOk: TAction
      Caption = 'OK'
      Hint = #1054#1082
      ImageIndex = 32
      ShortCut = 13
      OnExecute = acOkExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = #1054#1090#1084#1077#1085#1072
      ImageIndex = 33
      ShortCut = 27
      OnExecute = acCancelExecute
    end
  end
end
