object fmEditContractAppendix: TfmEditContractAppendix
  Left = 211
  Top = 169
  Width = 623
  Height = 414
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1080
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
  object Splitter1: TSplitter
    Left = 145
    Top = 42
    Height = 345
  end
  object TreeView1: TTreeView
    Left = 0
    Top = 42
    Width = 145
    Height = 345
    Align = alLeft
    Images = ImageList1
    Indent = 19
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeView1Change
  end
  object RxDBGrid1: TRxDBGrid
    Left = 148
    Top = 42
    Width = 467
    Height = 345
    Align = alClient
    DataSource = dsContractAppendixTovar
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu2
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnExit = RxDBGrid1Exit
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 301
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceIn'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072
        Width = 62
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 615
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 611
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 598
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 43
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 43
        Top = 0
        Action = acExcel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object quContractAppendix: TQuery
    CachedUpdates = True
    BeforePost = quContractAppendixBeforePost
    BeforeDelete = quContractAppendixBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo,AppendixNo,DateAppendix'
      'from ContractAppendix'
      'where ContractNo=:ContractNo'
      'order by DateAppendix'
      ' '
      ' ')
    UpdateObject = UpdateContactAppendix
    Left = 400
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
      end>
    object quContractAppendixContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendix.ContractNo'
    end
    object quContractAppendixAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendix.AppendixNo'
    end
    object quContractAppendixDateAppendix: TDateTimeField
      FieldName = 'DateAppendix'
      Origin = 'BASE.ContractAppendix.DateAppendix'
    end
  end
  object ImageList1: TImageList
    Left = 48
    Top = 104
    Bitmap = {
      494C010101000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840084848400C6C6C600C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000008484840084848400C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00848484008484
      8400C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF008484
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C6000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00E001000000000000C001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8003000000000000800700000000000000000000000000000000000000000000
      000000000000}
  end
  object quContractAppendixTovar: TQuery
    CachedUpdates = True
    BeforePost = quContractAppendixTovarBeforePost
    BeforeDelete = quContractAppendixTovarBeforeDelete
    OnNewRecord = quContractAppendixTovarNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ContractAppendixTovar.ContractNo,ContractAppendixTovar.Ap' +
        'pendixNo,'
      
        '       ContractAppendixTovar.TovarNo,ContractAppendixTovar.Price' +
        'In,'
      
        '       ContractAppendixTovar.PriceOut0,ContractAppendixTovar.Pri' +
        'ceOut1,'
      
        '       ContractAppendixTovar.PriceOut2,ContractAppendixTovar.Pri' +
        'ceOut3,'
      
        '       ContractAppendixTovar.PriceOut4,ContractAppendixTovar.Pri' +
        'ceOut5,'
      
        '       ContractAppendixTovar.PriceOut6,ContractAppendixTovar.Pri' +
        'ceOut7,'
      '       ContractAppendixTovar.PriceOut8,'
      '       ContractAppendixTovar.PriceOut9,'
      '       ContractAppendixTovar.PriceOut10,'
      '       ContractAppendixTovar.PriceOut11,'
      '       ContractAppendixTovar.PriceOut12,'
      '       ContractAppendixTovar.PriceOut13,'
      '       ContractAppendixTovar.PriceOut14,'
      '       ContractAppendixTovar.PriceOut15,'
      '       ContractAppendixTovar.PriceOut16,'
      ''
      ''
      
        '       Tovar.NameTovar, Tovar.Percent0, Tovar.Percent1,Tovar.Per' +
        'cent2,'
      '       Tovar.Percent3,Tovar.Percent4,Tovar.Percent5,'
      '       Tovar.Percent6,Tovar.Percent7,Tovar.Percent8, '
      '       Tovar.Percent9,Tovar.Percent10,Tovar.Percent11, '
      '       Tovar.Percent12,Tovar.Percent13,Tovar.Percent14, '
      '       Tovar.Percent15,Tovar.Percent16,'
      ''
      '       Tovar.EdIzm,'
      '       Tovar.BarCode, Company.CompanyName,TimeLife, KolPerPak'
      'from ContractAppendixTovar,Tovar,Company'
      'where ContractAppendixTovar.ContractNo=:ContractNo and'
      '      ContractAppendixTovar.AppendixNo=:AppendixNo and'
      '      ContractAppendixTovar.TovarNo=Tovar.TovarNo and'
      '      Tovar.CompanyNo=Company.CompanyNo'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateContractAppendixTovar
    Left = 256
    Top = 56
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AppendixNo'
        ParamType = ptInput
      end>
    object quContractAppendixTovarContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendixTovar.ContractNo'
    end
    object quContractAppendixTovarAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendixTovar.AppendixNo'
    end
    object quContractAppendixTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.ContractAppendixTovar.TovarNo'
    end
    object quContractAppendixTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.ContractAppendixTovar.PriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quContractAppendixTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quContractAppendixTovarPriceOut0: TBCDField
      FieldName = 'PriceOut0'
      Origin = 'BASE.ContractAppendixTovar.PriceOut0'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut1: TBCDField
      FieldName = 'PriceOut1'
      Origin = 'BASE.ContractAppendixTovar.PriceOut1'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut2: TBCDField
      FieldName = 'PriceOut2'
      Origin = 'BASE.ContractAppendixTovar.PriceOut2'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut3: TBCDField
      FieldName = 'PriceOut3'
      Origin = 'BASE.ContractAppendixTovar.PriceOut3'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut4: TBCDField
      FieldName = 'PriceOut4'
      Origin = 'BASE.ContractAppendixTovar.PriceOut4'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut5: TBCDField
      FieldName = 'PriceOut5'
      Origin = 'BASE.ContractAppendixTovar.PriceOut5'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut6: TBCDField
      FieldName = 'PriceOut6'
      Origin = 'BASE.ContractAppendixTovar.PriceOut6'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut7: TBCDField
      FieldName = 'PriceOut7'
      Origin = 'BASE.ContractAppendixTovar.PriceOut7'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut8: TBCDField
      FieldName = 'PriceOut8'
      Origin = 'BASE.ContractAppendixTovar.PriceOut8'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent0: TBCDField
      FieldName = 'Percent0'
      Origin = 'BASE.Tovar.Percent0'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent1: TBCDField
      FieldName = 'Percent1'
      Origin = 'BASE.Tovar.Percent1'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent2: TBCDField
      FieldName = 'Percent2'
      Origin = 'BASE.Tovar.Percent2'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent3: TBCDField
      FieldName = 'Percent3'
      Origin = 'BASE.Tovar.Percent3'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent4: TBCDField
      FieldName = 'Percent4'
      Origin = 'BASE.Tovar.Percent4'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent5: TBCDField
      FieldName = 'Percent5'
      Origin = 'BASE.Tovar.Percent5'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent6: TBCDField
      FieldName = 'Percent6'
      Origin = 'BASE.Tovar.Percent6'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent7: TBCDField
      FieldName = 'Percent7'
      Origin = 'BASE.Tovar.Percent7'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent8: TBCDField
      FieldName = 'Percent8'
      Origin = 'BASE.Tovar.Percent8'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = 'BASE.Tovar.EdIzm'
      FixedChar = True
      Size = 5
    end
    object quContractAppendixTovarBarCode: TStringField
      FieldName = 'BarCode'
      Origin = 'BASE.Tovar.BarCode'
      FixedChar = True
      Size = 30
    end
    object quContractAppendixTovarTimeLife: TBCDField
      FieldName = 'TimeLife'
      Origin = 'BASE.Tovar.TimeLife'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Origin = 'BASE.Tovar.KolPerPak'
      Precision = 10
      Size = 3
    end
    object quContractAppendixTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quContractAppendixTovarPriceOut9: TBCDField
      FieldName = 'PriceOut9'
      Origin = 'BASE.ContractAppendixTovar.PriceOut9'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut10: TBCDField
      FieldName = 'PriceOut10'
      Origin = 'BASE.ContractAppendixTovar.PriceOut10'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut11: TBCDField
      FieldName = 'PriceOut11'
      Origin = 'BASE.ContractAppendixTovar.PriceOut11'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut12: TBCDField
      FieldName = 'PriceOut12'
      Origin = 'BASE.ContractAppendixTovar.PriceOut12'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut13: TBCDField
      FieldName = 'PriceOut13'
      Origin = 'BASE.ContractAppendixTovar.PriceOut13'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut14: TBCDField
      FieldName = 'PriceOut14'
      Origin = 'BASE.ContractAppendixTovar.PriceOut14'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent9: TBCDField
      FieldName = 'Percent9'
      Origin = 'BASE.Tovar.Percent9'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent10: TBCDField
      FieldName = 'Percent10'
      Origin = 'BASE.Tovar.Percent10'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent11: TBCDField
      FieldName = 'Percent11'
      Origin = 'BASE.Tovar.Percent11'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent12: TBCDField
      FieldName = 'Percent12'
      Origin = 'BASE.Tovar.Percent12'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent13: TBCDField
      FieldName = 'Percent13'
      Origin = 'BASE.Tovar.Percent13'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent14: TBCDField
      FieldName = 'Percent14'
      Origin = 'BASE.Tovar.Percent14'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut15: TBCDField
      FieldName = 'PriceOut15'
      Origin = 'BASE.ContractAppendixTovar.PriceOut15'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut16: TBCDField
      FieldName = 'PriceOut16'
      Origin = 'BASE.ContractAppendixTovar.PriceOut16'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent15: TBCDField
      FieldName = 'Percent15'
      Origin = 'BASE.Tovar.Percent15'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPercent16: TBCDField
      FieldName = 'Percent16'
      Origin = 'BASE.Tovar.Percent16'
      Precision = 10
      Size = 2
    end
  end
  object dsContractAppendixTovar: TDataSource
    DataSet = quContractAppendixTovar
    Left = 256
    Top = 112
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 400
    Top = 152
    object acAddTovar: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddTovarExecute
    end
    object acDelTovar: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelTovarExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAddAppendix: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddAppendixExecute
    end
    object acDelAppendix: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelAppendixExecute
    end
    object acCopyAppendix: TAction
      Caption = #1057#1082#1086#1087#1080#1088#1086#1074#1072#1090#1100
      OnExecute = acCopyAppendixExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acExcel: TAction
      Caption = #1042' Excel'
      ImageIndex = 1
      ShortCut = 16453
      OnExecute = acExcelExecute
    end
  end
  object UpdateContractAppendixTovar: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendixTovar'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  TovarNo = :TovarNo,'
      '  PriceIn = :PriceIn,'
      '  PriceOut0 = :PriceOut0,'
      '  PriceOut1 = :PriceOut1,'
      '  PriceOut2 = :PriceOut2,'
      '  PriceOut3 = :PriceOut3,'
      '  PriceOut4 = :PriceOut4,'
      '  PriceOut5 = :PriceOut5,'
      '  PriceOut6 = :PriceOut6,'
      '  PriceOut7 = :PriceOut7,'
      '  PriceOut8 = :PriceOut8,'
      '  PriceOut9 = :PriceOut9,'
      '  PriceOut10 = :PriceOut10,'
      '  PriceOut11 = :PriceOut11,'
      '  PriceOut12 = :PriceOut12,'
      '  PriceOut13 = :PriceOut13,'
      '  PriceOut14 = :PriceOut14,'
      '  PriceOut15 = :PriceOut15,  '
      '  PriceOut16 = :PriceOut16'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  TovarNo = :OLD_TovarNo')
    InsertSQL.Strings = (
      'insert into ContractAppendixTovar'
      
        '  (ContractNo, AppendixNo, TovarNo, PriceIn, PriceOut0, PriceOut' +
        '1, PriceOut2, '
      
        '   PriceOut3, PriceOut4, PriceOut5, PriceOut6, PriceOut7, PriceO' +
        'ut8,'
      
        '   PriceOut9, PriceOut10, PriceOut11, PriceOut12, PriceOut13, Pr' +
        'iceOut14,PriceOut15,PriceOut16)'
      'values'
      
        '  (:ContractNo, :AppendixNo, :TovarNo, :PriceIn, :PriceOut0, :Pr' +
        'iceOut1, '
      
        '   :PriceOut2, :PriceOut3, :PriceOut4, :PriceOut5, :PriceOut6, :' +
        'PriceOut7, :PriceOut8,'
      
        '   :PriceOut9, :PriceOut10, :PriceOut11, :PriceOut12, :PriceOut1' +
        '3, :PriceOut14, :PriceOut15, :PriceOut16)')
    DeleteSQL.Strings = (
      'delete from ContractAppendixTovar'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  TovarNo = :OLD_TovarNo')
    Left = 240
    Top = 200
  end
  object PopupMenu1: TPopupMenu
    Left = 48
    Top = 200
    object N3: TMenuItem
      Action = acAddAppendix
    end
    object N5: TMenuItem
      Action = acCopyAppendix
    end
    object N4: TMenuItem
      Action = acDelAppendix
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 336
    Top = 248
    object N1: TMenuItem
      Action = acAddTovar
    end
    object N2: TMenuItem
      Action = acDelTovar
    end
  end
  object UpdateContactAppendix: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendix'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  DateAppendix = :DateAppendix'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    InsertSQL.Strings = (
      'insert into ContractAppendix'
      '  (ContractNo, AppendixNo, DateAppendix)'
      'values'
      '  (:ContractNo, :AppendixNo, :DateAppendix)')
    DeleteSQL.Strings = (
      'delete from ContractAppendix'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    Left = 96
    Top = 72
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 80
    Top = 280
  end
  object frxDBCAT1: TfrxDBDataset
    UserName = 'frxDBCAT1'
    CloseDataSource = False
    DataSet = quContractAppendixTovar
    Left = 256
    Top = 248
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.754939733800000000
    ReportOptions.LastChange = 38799.482225682900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 256
    Top = 320
    Datasets = <
      item
        DataSet = frxDBCAT1
        DataSetName = 'frxDBCAT1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 291.023810000000000000
          Top = 7.559059999999999000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#1119#1056#8226#1056#166#1056#152#1056#164#1056#152#1056#1113#1056#1106#1056#166#1056#152#1056#1031)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 45.354360000000000000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle1]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Top = 75.590600000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1110'.'#1056#1168#1056#176#1057#1026#1057#1034#1056#1108#1056#1109#1056#1030)
        end
        object Memo4: TfrxMemoView
          Left = 517.795610000000000000
          Top = 75.590600000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[DateAppendixStr]')
        end
        object Memo5: TfrxMemoView
          Left = 680.315400000000000000
          Top = 75.590600000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1110'.')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        DataSet = frxDBCAT1
        DataSetName = 'frxDBCAT1'
        RowCount = 0
        object Memo12: TfrxMemoView
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBCAT1."NameTovar"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 359.055350000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBCAT1."EdIzm"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 400.630180000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAT1."KolPerPak"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 445.984540000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAT1."PriceIn"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 559.370440000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBCAT1."BarCode"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        object Memo6: TfrxMemoView
          Width = 359.055350000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 359.055350000000000000
          Width = 41.574830000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#152#1056#183#1056#1112)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 400.630180000000000000
          Width = 45.354360000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'. '#1056#1030' '#1057#1107#1056#1111'-'#1056#1108#1056#181)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 445.984540000000000000
          Width = 113.385900000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1056#183#1056#176' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#1107
            '('#1057#1027' '#1056#1116#1056#8221#1056#1038'), '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 559.370440000000000000
          Width = 139.842610000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 188.976500000000000000
        Top = 385.512060000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 15.118120000000000000
          Top = 11.338590000000010000
          Width = 672.756340000000000000
          Height = 45.354360000000000000
          Memo.UTF8 = (
            '[RepTitle2]')
        end
        object Memo19: TfrxMemoView
          Left = 15.118120000000000000
          Top = 64.252009999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 340.157700000000000000
          Top = 64.252009999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 15.118120000000000000
          Top = 86.929190000000000000
          Width = 309.921460000000000000
          Height = 41.574830000000000000
          Memo.UTF8 = (
            '[FirmName]')
        end
        object Memo22: TfrxMemoView
          Left = 340.157700000000000000
          Top = 86.929190000000000000
          Width = 343.937230000000000000
          Height = 41.574830000000000000
          Memo.UTF8 = (
            '[NamePost]')
        end
        object Memo23: TfrxMemoView
          Left = 15.118120000000000000
          Top = 136.063080000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '______________________/[Director]/')
        end
        object Memo24: TfrxMemoView
          Left = 340.157700000000000000
          Top = 136.063080000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '______________________/______________/')
        end
        object Memo25: TfrxMemoView
          Left = 15.118120000000000000
          Top = 162.519789999999900000
          Width = 325.039580000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1056#187#1056#1029#1057#8249#1056#181' '#1057#1026#1056#181#1056#1108#1056#1030#1056#1105#1056#183#1056#1105#1057#8218#1057#8249' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029' '#1057#1107#1056#1108#1056#176#1056#183#1056#176#1056#1029#1057#8249' '#1056#1030' '#1056 +
              #1169#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1056#181)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBCAT1."CompanyName"'
        object Memo11: TfrxMemoView
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBCAT1."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 325.039580000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object quUpdateTovarPercent: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update tovar '
      'set Percent0 = :Percent0,'
      '      Percent1 = :Percent1,'
      '      Percent2 = :Percent2,'
      '      Percent3 = :Percent3,'
      '      Percent4 = :Percent4,'
      '      Percent5 = :Percent5,'
      '      Percent6 = :Percent6,'
      '      Percent7 = :Percent7,'
      '      Percent8 = :Percent8'
      'From Tovar '
      'where TovarNo = :TovarNo')
    Left = 480
    Top = 64
    ParamData = <
      item
        DataType = ftFloat
        Name = 'Percent0'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent1'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent2'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent3'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent4'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent5'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent6'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent7'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = 'Percent8'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftLargeint
        Name = 'TovarNo'
        ParamType = ptInput
        Value = 0
      end>
  end
  object quGetColnPrice: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT PostColnPrice.ColnPrice'
      'FROM PostColnPrice, Tovar, Contracts'
      'WHERE PostColnPrice.CompanyNo = Tovar.CompanyNo and'
      '      Tovar.TovarNo = :TovarNo and'
      '      Contracts.PostNo = PostColnPrice.PostNo and'
      '      Contracts.ContractNo = :ContractNo')
    Left = 440
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quGetColnPriceColnPrice: TSmallintField
      FieldName = 'ColnPrice'
      Origin = 'BASE.PostColnPrice.ColnPrice'
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 488
    Top = 168
  end
end
