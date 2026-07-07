object fmEditDateTimeDemends: TfmEditDateTimeDemends
  Left = 283
  Top = 143
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = 'Укажите планируемое время доставки'
  ClientHeight = 339
  ClientWidth = 384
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 384
    Height = 65
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 26
      Height = 13
      Caption = 'Дата'
    end
    object Label2: TLabel
      Left = 26
      Top = 36
      Width = 45
      Height = 13
      Caption = 'Время с '
    end
    object Label3: TLabel
      Left = 160
      Top = 38
      Width = 12
      Height = 13
      Caption = 'по'
    end
    object Label4: TLabel
      Left = 157
      Top = 11
      Width = 88
      Height = 13
      Caption = 'Время разгрузки'
    end
    object Label5: TLabel
      Left = 315
      Top = 12
      Width = 23
      Height = 13
      Caption = 'мин.'
    end
    object dbDateBegin: TDBDateTimeEditEh
      Left = 60
      Top = 5
      Width = 86
      Height = 21
      DataField = 'DateTimeBegin'
      DataSource = fmDemand.dsDenandM
      EditButtons = <>
      Kind = dtkDateEh
      TabOrder = 0
      Visible = True
      OnExit = dbDateBeginExit
    end
    object dbTimeBegin: TDBDateTimeEditEh
      Left = 78
      Top = 34
      Width = 75
      Height = 21
      DataField = 'DateTimeBegin'
      DataSource = fmDemand.dsDenandM
      EditButton.Visible = False
      EditButtons = <>
      Kind = dtkTimeEh
      TabOrder = 1
      Visible = True
      OnExit = dbTimeBeginExit
    end
    object dbTimeEnd: TDBDateTimeEditEh
      Left = 181
      Top = 34
      Width = 75
      Height = 21
      DataField = 'DateTimeEnd'
      DataSource = fmDemand.dsDenandM
      EditButton.Visible = False
      EditButtons = <>
      Kind = dtkTimeEh
      TabOrder = 2
      Visible = True
      OnExit = dbTimeEndExit
    end
    object seUnLoad: TSpinEdit
      Left = 256
      Top = 8
      Width = 49
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 3
      Value = 60
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 384
    Height = 223
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 382
      Height = 221
      Align = alClient
      DataSource = dsTimeDemand
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = DBGridEh1DblClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footers = <>
          Width = 43
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeBegin'
          Footers = <>
          Width = 59
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeEnd'
          Footers = <>
          Width = 62
        end
        item
          EditButtons = <>
          FieldName = 'Name'
          Footers = <>
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 288
    Width = 384
    Height = 51
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 208
      Top = 16
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn3: TBitBtn
      Left = 16
      Top = 16
      Width = 121
      Height = 25
      Caption = 'Вставить после'
      TabOrder = 1
      Visible = False
      OnClick = BitBtn3Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00344446333334
        44433333FFFF333333FFFF33000033AAA43333332A4333338833F33333883F33
        00003332A46333332A4333333383F33333383F3300003332A2433336A6633333
        33833F333383F33300003333AA463362A433333333383F333833F33300003333
        6AA4462A46333333333833FF833F33330000333332AA22246333333333338333
        33F3333300003333336AAA22646333333333383333F8FF33000033444466AA43
        6A43333338FFF8833F383F330000336AA246A2436A43333338833F833F383F33
        000033336A24AA442A433333333833F33FF83F330000333333A2AA2AA4333333
        333383333333F3330000333333322AAA4333333333333833333F333300003333
        333322A4333333333333338333F333330000333333344A433333333333333338
        3F333333000033333336A24333333333333333833F333333000033333336AA43
        33333333333333833F3333330000333333336663333333333333333888333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 296
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 2
      Kind = bkCancel
    end
  end
  object dsTimeDemand: TDataSource
    DataSet = quTimeDemand
    Left = 72
    Top = 121
  end
  object quTimeDemand: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DemandM.Nom, DemandM.DateTimeBegin, DemandM.DateTimeEnd,'
      '          Post.Name'
      'from DemandM, Post'
      'where DemandM.DateTimeBegin >=:SelectDate and'
      '           DemandM.DateTimeEnd <=(:NextSelectDate) and'
      '           DemandM.PostNo = Post.PostNo'
      'order by DateTimeBegin')
    Left = 152
    Top = 121
    ParamData = <
      item
        DataType = ftDate
        Name = 'SelectDate'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'NextSelectDate'
        ParamType = ptInput
      end>
    object quTimeDemandNom: TIntegerField
      DisplayLabel = '№'
      FieldName = 'Nom'
      Origin = 'BASE.DemandM.Nom'
    end
    object quTimeDemandDateTimeBegin: TDateTimeField
      DisplayLabel = 'Начало'
      FieldName = 'DateTimeBegin'
      Origin = 'BASE.DemandM.DateTimeBegin'
      DisplayFormat = 'hh:mm'
    end
    object quTimeDemandDateTimeEnd: TDateTimeField
      DisplayLabel = 'Окончание'
      FieldName = 'DateTimeEnd'
      Origin = 'BASE.DemandM.DateTimeEnd'
      DisplayFormat = 'hh:mm'
    end
    object quTimeDemandName: TStringField
      DisplayLabel = 'Поставщик'
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
end
