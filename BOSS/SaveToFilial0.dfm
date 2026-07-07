object fmSaveToFilial: TfmSaveToFilial
  Left = 160
  Top = 169
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsDialog
  Caption = #1047#1072#1075#1088#1091#1079#1082#1072' '#1079#1072#1082#1091#1087#1082#1080
  ClientHeight = 465
  ClientWidth = 619
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 16
    Width = 3
    Height = 13
  end
  object Memo1: TMemo
    Left = 0
    Top = 71
    Width = 619
    Height = 394
    Align = alClient
    ReadOnly = True
    TabOrder = 0
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 619
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 615
      end>
    Images = dmDataModule.ImageList1
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 602
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 96
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acTest
      end
      object ToolButton2: TToolButton
        Left = 96
        Top = 0
        Action = acLoad
      end
      object ToolButton3: TToolButton
        Left = 192
        Top = 0
        Action = acEMail
        Caption = 'e-mail xml'
      end
      object ToolButton6: TToolButton
        Left = 288
        Top = 0
        Action = acSendEmail
      end
      object ToolButton7: TToolButton
        Left = 384
        Top = 0
        Action = acSendEDI
      end
      object ToolButton5: TToolButton
        Left = 480
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 488
        Top = 0
        Action = acExit
      end
    end
  end
  object CoolBar2: TCoolBar
    Left = 0
    Top = 42
    Width = 619
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ProgressBar
        ImageIndex = -1
        Width = 615
      end>
    object ProgressBar: TProgressBar
      Left = 9
      Top = 0
      Width = 602
      Height = 25
      Align = alClient
      TabOrder = 0
    end
  end
  object quInsertDemandM: TQuery
    DatabaseName = 'NSLtd'
    SQL.Strings = (
      
        'INSERT INTO DemandM (NaklNo,  Nom,  PostNo,  DateNakl,  SkladNo,' +
        '  Buh,  DateInsert, ContractNo,  DateTimeBegin,  DateTimeEnd, Lo' +
        'cked, GlobalDemandNo, ServiceNo, DelayDay, AddressNo)'
      
        'VALUES(             :NaklNo, :Nom, :PostNo, :DateNakl, :SkladNo,' +
        '    2,  getdate(), :ContractNo, :DateTimeBegin, :DateTimeEnd,  0' +
        ', :GlobalDemandNo, :ServiceNo, :DelayDay, :AddressNo)')
    Left = 120
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Nom'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateTimeBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateTimeEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'GlobalDemandNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ServiceNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DelayDay'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end>
  end
  object quExistsDemand: TQuery
    DatabaseName = 'NSLtd'
    SQL.Strings = (
      'SELECT GlobalDemandNo,NaklPNo'
      'FROM DemandM'
      'WHERE GlobalDemandNo = :GlobalDemandNo'
      '')
    Left = 232
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'GlobalDemandNo'
        ParamType = ptInput
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 312
    Top = 96
    object acTest: TAction
      Caption = #1058#1077#1089#1090
      ImageIndex = 15
      ShortCut = 16468
      OnExecute = acTestExecute
    end
    object acLoad: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      ImageIndex = 8
      ShortCut = 16467
      OnExecute = acLoadExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEMail: TAction
      Caption = 'e-mail'
      ImageIndex = 10
      ShortCut = 16453
      OnExecute = acEMailExecute
    end
    object Action5: TAction
      Caption = 'Action5'
    end
    object Action6: TAction
      Caption = 'Action6'
    end
    object acSendEmail: TAction
      Caption = 'Email '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1091
      ImageIndex = 11
      OnExecute = acSendEmailExecute
    end
    object acSendEDI: TAction
      Caption = #1047#1072#1082#1072#1079' '#1074' EDI'
      ImageIndex = 23
      OnExecute = acSendEDIExecute
    end
  end
  object quInsertDemandD: TQuery
    DatabaseName = 'NSLtd'
    SQL.Strings = (
      
        'INSERT INTO DemandD(NaklNo, PrihNo, TovarNo, Kol, KolBreak, Pric' +
        'e, KolIn)'
      'VALUES(:NaklNo, :PrihNo, :TovarNo, :Kol, 0, :Price, :Kol)')
    Left = 120
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PrihNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Price'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Kol'
        ParamType = ptInput
      end>
  end
  object quADODemand: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <
      item
        Name = 'OKPO'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'AddressNo'
        DataType = ftSmallint
        Size = -1
        Value = Null
      end
      item
        Name = 'NaklNo'
        DataType = ftInteger
        Size = -1
        Value = 0
      end
      item
        Name = 'PointNo'
        DataType = ftSmallint
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      
        'SELECT DemandM.NaklNo GlobalDemandNo, DemandM.Nom, DemandM.DateN' +
        'akl,'
      '       DemandM.DelayDay, DemandM.ServiceNo,   '
      
        '       :OKPO OKPO, DemandM.DateNeedOplat, DemandR.DateTimeBegin,' +
        ' '
      
        '       DemandR.DateTimeEnd, DemandD.PrihNo, DemandD.BarCode , De' +
        'mandD.Kol,  '
      '       DemandD.Price, :AddressNo AddressNo'
      'FROM   DemandM, DemandR, DemandD'
      'WHERE  DemandM.NaklNo =  DemandR.NaklNo  AND'
      '       DemandM.NaklNo =  DemandD.NaklNo  AND'
      '       DemandM.NaklNo =  :NaklNo                  AND'
      '       DemandR.PointNo = DemandD.PointNo AND'
      '       DemandR.PointNo = :PointNo')
    Left = 240
    Top = 152
  end
  object ZipMaster1: TZipMaster
    Verbose = False
    Trace = False
    AddCompLevel = 9
    AddOptions = []
    ExtrOptions = []
    Unattended = False
    SFXPath = 'ZipSFX.bin'
    SFXOverWriteMode = OvrConfirm
    SFXCaption = 'Self-extracting Archive'
    KeepFreeOnDisk1 = 0
    VersionInfo = '1.52 M'
    Left = 328
    Top = 152
  end
  object quContract1: TQuery
    DatabaseName = 'Filials'
    SQL.Strings = (
      'select ContractNo, DateContract'
      'from Contracts'
      'where PostNo = :PostNo AND'
      '     TipContract = 1 '
      'ORDER BY DateContract DESC')
    Left = 184
    Top = 224
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quContract1ContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.Contracts.ContractNo'
    end
    object quContract1DateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object quToPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT FromPointNo, ToPointNo, PercentPrice, PostNo, AddressNo'
      'FROM PointToPoint'
      
        'WHERE FromPointNo = (SELECT PointNo FROM DemandR WHERE NaklNo = ' +
        ':NaklNo AND OrderNo = 2 ) AND'
      
        '               ToPointNo   = (SELECT PointNo FROM DemandR WHERE ' +
        'NaklNo = :NaklNo AND OrderNo = 1)')
    Left = 448
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInputOutput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInputOutput
      end>
    object quToPointFromPointNo: TSmallintField
      FieldName = 'FromPointNo'
    end
    object quToPointToPointNo: TSmallintField
      FieldName = 'ToPointNo'
    end
    object quToPointPercentPrice: TBCDField
      FieldName = 'PercentPrice'
      Precision = 18
      Size = 3
    end
    object quToPointPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object quToPointAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
  object quFromPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT FromPointNo, ToPointNo, PercentPrice, PostNo, AddressNo'
      'FROM PointToPoint'
      
        'WHERE FromPointNo = (SELECT PointNo FROM DemandR WHERE NaklNo = ' +
        ':NaklNo AND OrderNo = 1 ) AND'
      
        '              ToPointNo   = (SELECT PointNo FROM DemandR WHERE N' +
        'aklNo = :NaklNo AND OrderNo = 2 ) ')
    Left = 448
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInputOutput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInputOutput
      end>
    object quFromPointFromPointNo: TSmallintField
      FieldName = 'FromPointNo'
    end
    object quFromPointToPointNo: TSmallintField
      FieldName = 'ToPointNo'
    end
    object quFromPointPercentPrice: TBCDField
      FieldName = 'PercentPrice'
      Precision = 18
      Size = 3
    end
    object quFromPointPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object quFromPointAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
  object quInsertOrderM: TQuery
    DatabaseName = 'Filials'
    SQL.Strings = (
      
        'INSERT INTO OrderM(NaklNo,  Nom,  DateNakl,  PostNo,  AddressNo,' +
        '   Closed, ServiceNo,  Buh, FromKPK, DateInsert,  DateOpl1, Skla' +
        'dNo, SotrudNo,TipNo)'
      
        'VALUES            (:NaklNo, :Nom, :DateNakl, :PostNo, :AddressNo' +
        ',       0, :ServiceNo, 2,   0,       GetDate() , :DateOpl1, -1, ' +
        ':SotrudNo,7)')
    Left = 32
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Nom'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ServiceNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateOpl1'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
  end
  object quInsertOrderD: TQuery
    DatabaseName = 'Filials'
    SQL.Strings = (
      
        'INSERT INTO OrderD(NaklNo, RasNo, TovarNo, Kol, KolToNakl, Price' +
        'Out, ColnPrice, TovarTip, SurPrice)'
      
        'VALUES            (:NaklNo, :RasNo, :TovarNo, :Kol, :KolToNakl, ' +
        ':PriceOut,  :ColnPrice,         1,       0.01)')
    Left = 32
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'RasNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'KolToNakl'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PriceOut'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ColnPrice'
        ParamType = ptInput
      end>
  end
  object quADOOrder1: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <
      item
        Name = 'OKPO'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'AddressNo'
        DataType = ftSmallint
        Size = -1
        Value = Null
      end
      item
        Name = 'NaklNo'
        DataType = ftInteger
        Size = -1
        Value = 0
      end
      item
        Name = 'PointNo'
        DataType = ftSmallint
        Size = -1
        Value = 0
      end
      item
        Name = 'OKPO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT DemandM.NaklNo GlobalDemandNo, DemandM.Nom, DemandM.DateN' +
        'akl,'
      '       DemandM.DelayDay, DemandM.ServiceNo,   '
      
        '       :OKPO OKPO, DemandM.DateNeedOplat, DemandR.DateTimeBegin,' +
        ' '
      
        '       DemandR.DateTimeEnd, DemandD.PrihNo, DemandD.BarCode , De' +
        'mandD.Kol,  '
      
        '       DemandD.Price, :AddressNo AddressNo, PostColnPrice.ColnPr' +
        'ice'
      
        'FROM   DemandM, DemandR, DemandD, NSLtd.dbo.PostColnPrice PostCo' +
        'lnPrice,'
      '       NSLtd.dbo.Post Post,NSLtd.dbo.Tovar Tovar'
      'WHERE  DemandM.NaklNo        = DemandR.NaklNo  AND'
      '       DemandM.NaklNo        = DemandD.NaklNo  AND'
      '       DemandM.NaklNo        = :NaklNo         AND'
      '       DemandR.PointNo       = DemandD.PointNo AND'
      '       DemandR.PointNo       = :PointNo        AND'
      '       PostColnPrice.PostNo  = Post.PostNo     AND'
      '       PostColnPrice.CompnayNo = Tovar.CompnayNo AND'
      '       Post.OKPO             = :OKPO           AND'
      '       DemandD.BarCode       = Tovar.BarCode   AND'
      '')
    Left = 272
    Top = 232
  end
  object quADOOrder: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <>
    Left = 344
    Top = 232
  end
  object quGetSotrudNo1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Top 1 SotrudNo '
      'FROM AddressPostToSotrud'
      'WHERE AddressNo = :AddressNo AND'
      '      AddressNo = :PostNo ')
    Left = 208
    Top = 312
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quGetSotrudNo1SotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
  end
  object quWork: TQuery
    Left = 432
    Top = 304
  end
  object quSelfInfo: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select p.Name, p.NameLong, ap.Address, ISNULL(p.GLNPost,'#39#39') GLNP' +
        'ost, ISNULL(ap.GLNAddress,'#39#39') GLNAddress '
      'from PointToPoint ptp '
      '     join %DBName.dbo.Post p on ptp.PostNo = p.postNo '
      
        '     join %DBName.dbo.AddressPost ap on ptp.PostNo = ap.PostNo a' +
        'nd ptp.AddressNo=ap.AddressNo'
      'where ptp.FromPointNo = 1 and ptp.ToPointNo = :ToPointNo ')
    Macros = <
      item
        DataType = ftString
        Name = 'DBName'
        ParamType = ptInput
        Value = 'B2_KH'
      end>
    Left = 32
    Top = 392
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ToPointNo'
        ParamType = ptInput
      end>
    object quSelfInfoName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quSelfInfoNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 150
    end
    object quSelfInfoAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 200
    end
    object quSelfInfoGLNPost: TStringField
      FieldName = 'GLNPost'
      FixedChar = True
      Size = 25
    end
    object quSelfInfoGLNAddress: TStringField
      FieldName = 'GLNAddress'
      FixedChar = True
      Size = 25
    end
  end
  object quWork2: TQuery
    DatabaseName = 'Base'
    Left = 88
    Top = 392
  end
  object quColumn: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select 1        as Ord,'
      '       '#39#8470' '#1087'/'#1087#39'  as Name,'
      '       5        as width,'
      '       '#39'PrihNo'#39' as DBName union'
      'select 2,'#39#1064#1090#1088#1080#1093'-'#1082#1086#1076#39', 15,'#39'BarCode'#39' union'
      'select 3,'#39#1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077#39', 75, '#39'NameTovar'#39' union'
      'select 4,'#39#1050#1086#1083'-'#1074#1086#39',10, '#39'Kol'#39' union'
      'select 5,'#39#1062#1077#1085#1072#39',10, '#39'Price'#39' union'
      'select 6,'#39#1057#1091#1084#1084#1072' '#1089' '#1053#1044#1057#39',15, '#39'Summa'#39
      'order by Ord')
    Left = 152
    Top = 392
    object quColumnName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 12
    end
    object quColumnwidth: TIntegerField
      FieldName = 'width'
    end
    object quColumnOrd: TIntegerField
      FieldName = 'Ord'
    end
    object quColumnDBName: TStringField
      FieldName = 'DBName'
      FixedChar = True
      Size = 9
    end
  end
  object quGetEmail: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Email, GLNPost'
      'from %DBName.dbo.Post'
      'where OKPO = :OKPO')
    Macros = <
      item
        DataType = ftString
        Name = 'DBName'
        ParamType = ptInput
        Value = 'B2_KH'
      end>
    Left = 216
    Top = 392
    ParamData = <
      item
        DataType = ftString
        Name = 'OKPO'
        ParamType = ptInput
      end>
    object quGetEmailEmail: TStringField
      FieldName = 'Email'
      FixedChar = True
      Size = 100
    end
    object quGetEmailGLNPost: TStringField
      FieldName = 'GLNPost'
      FixedChar = True
      Size = 25
    end
  end
  object XMLDocument1: TXMLDocument
    Left = 376
    Top = 392
    DOMVendorDesc = 'MSXML'
  end
  object IdFTP1: TIdFTP
    MaxLineAction = maException
    ReadTimeout = 0
    OnWorkBegin = IdFTP1WorkBegin
    OnWorkEnd = IdFTP1WorkEnd
    ProxySettings.ProxyType = fpcmNone
    ProxySettings.Port = 0
    Left = 448
    Top = 392
  end
  object quHostToSend: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TOP 1 Server,UserName,Password,Port,CInputDir,COutputDir'
      'FROM EdiHost'
      'WHERE OKPO = :OKPO or PostNo = -1')
    Macros = <>
    Left = 288
    Top = 392
    ParamData = <
      item
        DataType = ftString
        Name = 'OKPO'
        ParamType = ptInput
      end>
    object quHostToSendServer: TStringField
      FieldName = 'Server'
      FixedChar = True
      Size = 50
    end
    object quHostToSendUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
      Size = 50
    end
    object quHostToSendPassword: TStringField
      FieldName = 'Password'
      FixedChar = True
      Size = 50
    end
    object quHostToSendPort: TIntegerField
      FieldName = 'Port'
    end
    object quHostToSendCInputDir: TStringField
      FieldName = 'CInputDir'
      FixedChar = True
      Size = 50
    end
    object quHostToSendCOutputDir: TStringField
      FieldName = 'COutputDir'
      FixedChar = True
      Size = 50
    end
  end
end
