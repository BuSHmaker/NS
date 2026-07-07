object fmBudgetAll: TfmBudgetAll
  Left = 398
  Top = 234
  Width = 511
  Height = 398
  Caption = #1041#1102#1076#1078#1077#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 28
    Width = 503
    Height = 336
    Align = alClient
    TabOrder = 0
    object pcBudget: TPageControl
      Left = 1
      Top = 1
      Width = 501
      Height = 334
      ActivePage = tsSale
      Align = alClient
      MultiLine = True
      TabOrder = 0
      TabPosition = tpRight
      OnChange = acOpenCurentExecute
      object tsSale: TTabSheet
        Caption = #1055#1088#1086#1076#1072#1078#1080
        object pcSale: TPageControl
          Left = 0
          Top = 0
          Width = 436
          Height = 326
          ActivePage = tsPrimeCost
          Align = alClient
          TabOrder = 0
          TabPosition = tpBottom
          OnChange = acOpenCurentExecute
          object tsVolume: TTabSheet
            Caption = #1054#1090#1075#1088#1091#1079#1082#1072
            object DBGdEhVolume: TDBGridEh
              Left = 0
              Top = 0
              Width = 428
              Height = 300
              Align = alClient
              DataSource = dmBudget.dsBudget_Show_SaleVolume
              Flat = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              FooterColor = clWindow
              FooterFont.Charset = RUSSIAN_CHARSET
              FooterFont.Color = clWindowText
              FooterFont.Height = -9
              FooterFont.Name = 'MS Serif'
              FooterFont.Style = [fsBold]
              FooterRowCount = 1
              ParentFont = False
              SumList.Active = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              UseMultiTitle = True
            end
          end
          object tsPrimeCost: TTabSheet
            Caption = #1057#1077#1073#1077#1089#1090#1086#1080#1084#1086#1089#1090#1100
            ImageIndex = 1
            object DBGdEhPrimeCost: TDBGridEh
              Left = 0
              Top = 0
              Width = 428
              Height = 300
              Align = alClient
              DataSource = dmBudget.dsBudget_Show_SalePrimeCost
              Flat = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              FooterColor = clWindow
              FooterFont.Charset = RUSSIAN_CHARSET
              FooterFont.Color = clWindowText
              FooterFont.Height = -9
              FooterFont.Name = 'MS Serif'
              FooterFont.Style = [fsBold]
              FooterRowCount = 1
              ParentFont = False
              SumList.Active = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              UseMultiTitle = True
            end
          end
          object tsMarkUp: TTabSheet
            Caption = #1053#1072#1094#1077#1085#1082#1072', '#1075#1088#1085'.'
            ImageIndex = 2
            object DBGdEhMarkUp: TDBGridEh
              Left = 0
              Top = 0
              Width = 428
              Height = 300
              Align = alClient
              DataSource = dmBudget.dsBudget_Show_SaleMarkUp
              Flat = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              FooterColor = clWindow
              FooterFont.Charset = RUSSIAN_CHARSET
              FooterFont.Color = clWindowText
              FooterFont.Height = -9
              FooterFont.Name = 'MS Serif'
              FooterFont.Style = [fsBold]
              FooterRowCount = 1
              ParentFont = False
              SumList.Active = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              UseMultiTitle = True
            end
          end
          object tsPercentMarkUp: TTabSheet
            Caption = #1053#1072#1094#1077#1085#1082#1072', %'
            ImageIndex = 3
            object DBGdEhPercentMarkUp: TDBGridEh
              Left = 0
              Top = 0
              Width = 428
              Height = 300
              Align = alClient
              DataSource = dmBudget.dsBudget_Show_SalePercentMarkUp
              Flat = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              FooterColor = clWindow
              FooterFont.Charset = RUSSIAN_CHARSET
              FooterFont.Color = clWindowText
              FooterFont.Height = -9
              FooterFont.Name = 'MS Serif'
              FooterFont.Style = [fsBold]
              FooterRowCount = 1
              ParentFont = False
              SumList.Active = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              UseMultiTitle = True
            end
          end
          object tsPayment: TTabSheet
            Caption = #1054#1087#1083#1072#1090#1099
            ImageIndex = 4
            object DBGdEhPayment: TDBGridEh
              Left = 0
              Top = 0
              Width = 428
              Height = 300
              Align = alClient
              DataSource = dmBudget.dsBudget_Show_SaleVolume
              Flat = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              FooterColor = clWindow
              FooterFont.Charset = RUSSIAN_CHARSET
              FooterFont.Color = clWindowText
              FooterFont.Height = -9
              FooterFont.Name = 'MS Serif'
              FooterFont.Style = [fsBold]
              FooterRowCount = 1
              ParentFont = False
              SumList.Active = True
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              UseMultiTitle = True
            end
          end
        end
      end
      object tsBuy: TTabSheet
        Caption = #1047#1072#1082#1091#1087#1082#1072
        ImageIndex = 1
        object pcBuy: TPageControl
          Left = 0
          Top = 0
          Width = 436
          Height = 326
          ActivePage = ts2
          Align = alClient
          TabOrder = 0
          TabPosition = tpBottom
          object ts: TTabSheet
            Caption = 'ts'
          end
          object ts2: TTabSheet
            Caption = 'ts2'
            ImageIndex = 1
          end
        end
      end
      object tsAdminExp: TTabSheet
        Caption = #1040#1076#1084#1080#1085#1079#1072#1090#1088#1072#1090#1099
        Enabled = False
        ImageIndex = 2
      end
      object tsKredit: TTabSheet
        Caption = #1050#1088#1077#1076#1080#1090#1085#1099#1081' '#1087#1083#1072#1085
        Enabled = False
        ImageIndex = 3
      end
      object tsSalary: TTabSheet
        Caption = #1047#1072#1088#1087#1083#1072#1090#1072
        Enabled = False
        ImageIndex = 4
      end
      object tsInvest: TTabSheet
        Caption = #1048#1085#1074#1077#1089#1090#1080#1094#1080#1080
        Enabled = False
        ImageIndex = 5
      end
      object tsMarketing: TTabSheet
        Caption = #1052#1072#1088#1082#1077#1090#1080#1085#1075
        Enabled = False
        ImageIndex = 6
      end
      object tsMoney: TTabSheet
        Caption = #1044#1074#1080#1078#1077#1085#1080#1077' '#1044#1057
        Enabled = False
        ImageIndex = 8
      end
      object tsProfit: TTabSheet
        Caption = #1055#1088#1080#1073#1099#1083#1100
        Enabled = False
        ImageIndex = 7
      end
      object tsBalance: TTabSheet
        Caption = #1041#1072#1083#1072#1085#1089
        Enabled = False
        ImageIndex = 9
      end
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 503
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 499
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 486
      Height = 24
      AutoSize = True
      ButtonWidth = 33
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object seYear: TRxSpinEdit
        Left = 0
        Top = 0
        Width = 60
        Height = 22
        Value = 2006.000000000000000000
        TabOrder = 0
      end
      object ToolButton5: TToolButton
        Left = 60
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbMonthBegin: TComboBox
        Left = 68
        Top = 0
        Width = 85
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 1
        Text = #1103#1085#1074#1072#1088#1100
        Items.Strings = (
          #1103#1085#1074#1072#1088#1100
          #1092#1077#1074#1088#1072#1083#1100
          #1084#1072#1088#1090
          #1072#1087#1088#1077#1083#1100
          #1084#1072#1081
          #1080#1102#1085#1100
          #1080#1102#1083#1100
          #1072#1074#1075#1091#1089#1090
          #1089#1077#1085#1090#1103#1073#1088#1100
          #1086#1082#1090#1103#1073#1088#1100
          #1085#1086#1103#1073#1088#1100
          #1076#1077#1082#1072#1073#1088#1100)
      end
      object ToolButton4: TToolButton
        Left = 153
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbMonthEnd: TComboBox
        Left = 161
        Top = 0
        Width = 88
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 11
        TabOrder = 2
        Text = #1076#1077#1082#1072#1073#1088#1100
        Items.Strings = (
          #1103#1085#1074#1072#1088#1100
          #1092#1077#1074#1088#1072#1083#1100
          #1084#1072#1088#1090
          #1072#1087#1088#1077#1083#1100
          #1084#1072#1081
          #1080#1102#1085#1100
          #1080#1102#1083#1100
          #1072#1074#1075#1091#1089#1090
          #1089#1077#1085#1090#1103#1073#1088#1100
          #1086#1082#1090#1103#1073#1088#1100
          #1085#1086#1103#1073#1088#1100
          #1076#1077#1082#1072#1073#1088#1100)
      end
      object ToolButton8: TToolButton
        Left = 249
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 257
        Top = 0
        Action = ReOpenPage
      end
      object ToolButton6: TToolButton
        Left = 290
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 298
        Top = 0
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenuPrint
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton2: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 352
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 297
    Top = 125
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
    end
    object acPrint2: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 116
    end
    object acOpenCurent: TAction
      Caption = #1054#1090#1082#1088#1099#1090#1080#1077
      ImageIndex = 20
      OnExecute = acOpenCurentExecute
    end
    object ReOpenPage: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = ReOpenPageExecute
    end
  end
  object PopupMenuPrint: TPopupMenu
    Left = 209
    Top = 125
  end
end
