object dmPrint: TdmPrint
  OldCreateOrder = False
  Left = 299
  Top = 205
  Height = 296
  Width = 584
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40388.409587905100000000
    ReportOptions.LastChange = 46192.222701574070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure frxReport1OnStartReport(Sender: TfrxComponent);'
      'begin'
      '    if <PrintStamp> > 0 then'
      '     begin'
      '       Picture1.LoadFromFile(<PathStamp>+'#39#1055#1077#1095#1072#1090#1100'.jpg'#39');'
      '    //   Picture2.LoadFromFile(<PathStamp>+'#39#1055#1077#1095#1072#1090#1100'.jpg'#39');'
      '    //   Picture3.LoadFromFile(<PathStamp>+'#39#1060#1072#1082#1089#1080#1084#1080#1083#1077'.jpg'#39');'
      '     end'
      '    else'
      '     begin'
      '      Picture1.Visible := false;'
      '    //  Picture2.Visible := false;'
      '     end;'
      ''
      'end;'
      ''
      '//procedure Page3OnAfterPrint(Sender: TfrxComponent);'
      '//begin'
      
        '//ShowMessage('#39'Page/TotalPages = '#39' + IntToStr(<Page#>) + '#39'/'#39' + I' +
        'ntToStr(<TotalPages#>));'
      
        '//   if ((<Page#> mod 2) <> 0) or ( <Page#> <> <TotalPages#> ) t' +
        'hen'
      '//   Page3.Visible:=false'
      '//   else'
      '//   Page3.Visible:=true;'
      '//if <TotalPages#> <> 0 then'
      '//   ShowMessage('#39'1st run '#39' + BoolToStr(Page3.Visible))'
      '//   else'
      '//   ShowMessage('#39'2st run '#39' + BoolToStr(Page3.Visible));'
      '//end;'
      ''
      'procedure Page2OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '//if not  Engine.FinalPass then'
      '//begin'
      
        ' ShowMessage(BoolToStr(Page3.Visible)+'#39'Page/TotalPages = '#39'+IntTo' +
        'Str(<Page>)+'#39'/'#39'+IntToStr(<TotalPages>)+'#39'/'#39'+IntToStr(<Page#>)+'#39'/'#39 +
        '+IntToStr(<TotalPages#>));'
      '   if Page3.Visible then'
      '    if ((<Page> mod 2) = 0) then Page3.Visible:=false'
      '//end;'
      ''
      ' //if Engine.FinalPass then'
      
        ' //ShowMessage(BoolToStr(Page3.Visible)+'#39'Page/TotalPages = '#39'+Int' +
        'ToStr(<Page>)+'#39'/'#39'+IntToStr(<TotalPages>)+'#39'/'#39'+IntToStr(<Page#>)+'#39 +
        '/'#39'+IntToStr(<TotalPages#>));'
      ' // if  (<Page> = 3) and (<Page#> = 3) then'
      ' // Page3.Visible:=false'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnStartReport = 'frxReport1OnStartReport'
    Left = 48
    Top = 40
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDB_TTN_Hodka'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDB_TTN_NaklR'
      end
      item
        DataSet = frxDBDataset4
        DataSetName = 'frxDB_TTN_Rashod'
      end
      item
        DataSet = frxDBDataset3
        DataSetName = 'frxDB_TTN_Self'
      end>
    Variables = <>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftBottom]
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftBottom]
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 737.008350000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Width = 170.078850000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            '1 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1030#1057#8211#1056#1169#1056#1111#1057#1026#1056#176#1056#1030#1056#1029#1056#1105#1056#1108#1057#1107
            '2 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1057#1107#1056#1030#1056#176#1057#8225#1057#1107
            '3 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1111#1056#181#1057#1026#1056#181#1056#1030#1057#8211#1056#183#1056#1029#1056#1105#1056#1108#1057#1107'  '
            '4 '#1056#1111#1057#1026#1056#1105#1056#1112'. - '#1056#1111#1056#181#1057#1026#1056#181#1056#1030#1057#8211#1056#183#1056#1029#1056#1105#1056#1108#1057#1107)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 861.732840000000000000
          Width = 196.535560000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8212#1056#1106#1056#1118#1056#8217#1056#8226#1056#160#1056#8221#1056#8211#1056#8226#1056#1116#1056#1115
            #1056#1116#1056#176#1056#1108#1056#176#1056#183' '#1056#1114#1057#8211#1056#1029#1057#8211#1057#1027#1057#8218#1056#181#1057#1026#1057#1027#1057#8218#1056#1030#1056#176' '#1057#8218#1057#1026#1056#176#1056#1029#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1057#1107' '#1057#8218#1056#176
            #1056#183#1056#1030#39#1057#1039#1056#183#1056#1108#1057#1107' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105
            '28.04.2005 '#1074#8222#8211' 154'
            #1056#164#1056#1109#1057#1026#1056#1112#1056#176' '#1074#8222#8211' 1-'#1056#1118#1056#1116' /'#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1057#8211' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212'/')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 340.157700000000000000
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1115#1056#8217#1056#1106#1056#160#1056#1116#1056#1115'-'#1056#1118#1056#160#1056#1106#1056#1116#1056#1038#1056#1119#1056#1115#1056#160#1056#1118#1056#1116#1056#1106' '#1056#1116#1056#1106#1056#1113#1056#8250#1056#1106#1056#8221#1056#1116#1056#1106)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 83.149660000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1057#8211#1056#187#1057#1034' ')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 83.149660000000000000
          Width = 514.016080000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."CarName"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 188.976500000000000000
          Width = 317.480520000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039')')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 166.299320000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1119#1056#181#1057#1026#1056#181#1056#1030#1057#8211#1056#183#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 400.630180000000000000
          Top = 166.299320000000000000
          Width = 64.252010000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1112#1056#1109#1056#1030#1056#1029#1056#1105#1056#1108' ('#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108')')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 464.882190000000000000
          Top = 166.299320000000000000
          Width = 306.141930000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB_TTN_Self."NameLong"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 207.874150000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8217#1057#8211#1056#1169#1056#1111#1057#1026#1056#176#1056#1030#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 253.228510000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1115#1056#1169#1056#181#1057#1026#1056#182#1057#1107#1056#1030#1056#176#1057#8225)
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 309.921460000000000000
          Width = 132.283550000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1119#1057#1107#1056#1029#1056#1108#1057#8218' '#1056#1029#1056#176#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 309.921460000000000000
          Width = 151.181200000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1057#1107#1056#1029#1056#1108#1057#8218' '#1057#1026#1056#1109#1056#183#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039'  ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 650.079160000000000000
          Top = 309.921460000000000000
          Width = 408.189240000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_NaklR."AddressFact"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Top = 332.598640000000000000
          Width = 347.716760000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1029#1056#176#1056#183#1056#1030#1056#176', '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039')')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 366.614410000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 347.716760000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            
              #1056#8217#1057#8211#1056#1169#1056#1111#1057#1107#1057#1027#1056#1108' '#1056#183#1056#176' '#1056#1169#1056#1109#1056#1030#1057#8211#1057#1026#1056#181#1056#1029#1057#8211#1057#1027#1057#8218#1057#1035' '#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1057#1107#1056#1030#1056#176#1057#8225#1056#176' ' +
              #1057#1027#1056#181#1057#1026#1057#8211#1057#1039)
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 385.512060000000000000
          Width = 548.031850000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1056#1109#1057#1027#1056#176#1056#1169#1056#176', '#1056#1119'.'#1056#8224'.'#1056#8216'., '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 309.921460000000000000
          Top = 404.409710000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 1.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8217#1056#1106#1056#1116#1056#1118#1056#1106#1056#8211#1056#1116#1056#1115'-'#1056#160#1056#1115#1056#8212#1056#8217#1056#1106#1056#1116#1056#1118#1056#1106#1056#8211#1056#1032#1056#8217#1056#1106#1056#8250#1056#172#1056#1116#1056#8224' '#1056#1115#1056#1119#1056#8226#1056#160#1056#1106#1056#166#1056#8224 +
              #1056#8225)
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 423.307360000000000000
          Width = 117.165430000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1111#1056#181#1057#1026#1056#176#1057#8224#1057#8211#1057#1039)
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = 423.307360000000000000
          Width = 200.315090000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#1027#1057#1027#1056#176' '#1056#177#1057#1026#1057#1107#1057#8218#1057#8218#1056#1109', '#1056#1108#1056#1110)
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 453.543600000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = 453.543600000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 453.543600000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Top = 453.543600000000000000
          Width = 177.637910000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 453.543600000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 861.732840000000000000
          Top = 453.543600000000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 438.425480000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1057#1026#1056#1105#1056#177#1057#1107#1057#8218#1057#8218#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo108: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 423.307360000000000000
          Width = 525.354670000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#167#1056#176#1057#1027' ('#1056#1110#1056#1109#1056#1169'., '#1057#8230#1056#1030'.)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo153: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 502.677490000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#1030#1057#8211#1056#1169#1056#1111#1057#1107#1057#8240#1056#181#1056#1029#1056#1109' '#1056#1030' '#1056#1108#1057#8211#1056#187#1057#1034#1056#1108#1056#1109#1057#1027#1057#8218#1057#8211)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo155: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 702.992580000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8217#1057#8211#1056#1169#1056#1111#1057#1107#1057#1027#1056#1108' '#1056#1169#1056#1109#1056#183#1056#1030#1056#1109#1056#187#1056#1105#1056#1030)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo159: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 589.606680000000000000
          Width = 404.409710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[WeightString]')
          ParentFont = False
        end
        object Memo160: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 574.488560000000000000
          Width = 381.732530000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1057#1027#1056#187#1056#1109#1056#1030#1056#176#1056#1112#1056#1105')')
          ParentFont = False
        end
        object Memo161: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 555.590910000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8217#1056#176#1056#1029#1057#8218#1056#176#1056#182' ('#1056#1111#1056#187#1056#1109#1056#1112#1056#177#1056#176' '#1074#8222#8211'), '#1056#1108#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034' '#1056#1112#1057#8211#1057#1027#1057#8224#1057#1034)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo164: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 589.606680000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1112#1056#176#1057#1027#1056#1109#1057#1035' '#1056#177#1057#1026#1057#1107#1057#8218#1057#8218#1056#1109', '#1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo168: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 646.299630000000000000
          Width = 510.236550000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1056#1109#1057#1027#1056#176#1056#1169#1056#176', '#1056#1119'.'#1056#8224'.'#1056#8216'., '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo169: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 627.401980000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1057#8211#1056#8470'- '#1056#181#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo175: TfrxMemoView
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 589.606680000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1169#1056#187#1057#1039' '#1056#1111#1056#181#1057#1026#1056#181#1056#1030#1056#181#1056#183#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 340.157700000000000000
          Top = 18.897650000000000000
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#176' '#1056#1111#1056#181#1057#1026#1056#181#1056#1112#1057#8211#1057#8240#1056#181#1056#1029#1056#1029#1057#1039' '#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212#1056#1030)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 294.803340000000000000
          Top = 37.795300000000000000
          Width = 11.338590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '"')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 37.795300000000000000
          Width = 11.338590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '"')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 306.141930000000000000
          Top = 37.795300000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Day]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 359.055350000000000000
          Top = 37.795300000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Month]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 464.882190000000000000
          Top = 37.795300000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Year]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Top = 37.795300000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            ' '#1057#1026'. '#1056#1169#1056#1109' '#1056#1169#1056#1109#1057#1026#1056#1109#1056#182#1056#1029#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#187#1056#1105#1057#1027#1057#8218#1056#176' '#1074#8222#8211' ')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 676.535870000000000000
          Top = 37.795300000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 56.692950000000000000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1038#1056#181#1057#1026#1057#8211#1057#1039' 00 '#1056#1106#1056#1106#1056#1106#1056#1106'    '#1074#8222#8211)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 56.692950000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDB_TTN_NaklR."Nom"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 83.149660000000000000
          Width = 83.149660000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8225#1057#8211#1056#1111' ('#1056#1029#1056#176#1056#1111#1057#8211#1056#1030#1056#1111#1057#1026#1056#1105#1057#8225#1057#8211#1056#1111')')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 83.149660000000000000
          Width = 377.953000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 105.826840000000000000
          Width = 377.953000000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1112#1056#176#1057#1026#1056#1108#1056#176', '#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026', '#1057#8218#1056#1105#1056#1111')')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 464.882190000000000000
          Top = 188.976500000000000000
          Width = 306.141930000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039')')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 771.024120000000000000
          Top = 166.299320000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1057#8211#1056#8470)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 808.819420000000000000
          Top = 158.740260000000000000
          Width = 249.448980000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."DriverName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 808.819420000000000000
          Top = 188.976500000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1056#1111#1057#1026#1057#8211#1056#183#1056#1030#1056#1105#1057#8240#1056#181', '#1057#8211#1056#1112#39#1057#1039', '#1056#1111#1056#1109' '#1056#177#1056#176#1057#8218#1057#1034#1056#1108#1056#1109#1056#1030#1057#8211', '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1056#1111 +
              #1056#1109#1057#1027#1056#1030#1057#8211#1056#1169#1057#8225#1056#181#1056#1029#1056#1029#1057#1039')')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 207.874150000000000000
          Width = 975.118740000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[<frxDB_TTN_Self."NameLong">],[ <frxDB_TTN_Self."Address">]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 222.992270000000000000
          Width = 975.118740000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1056#1111#1056#1109#1056#1030#1056#1029#1056#181' '#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181 +
              #1056#1029#1056#1029#1057#1039', '#1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105', '#1057#8211#1056#1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057 +
              #8211#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1108#1056#1109#1056#1169', '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187 +
              #1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212' '#1056#1029#1056#176' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#1029#1056#1105#1057#8224#1057#8218#1056#1030#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212')')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 238.110390000000000000
          Width = 1039.370750000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1057#1026'/'#1057#1026' [<frxDB_TTN_Self."RS">] '#1057#1107' [<frxDB_TTN_Self."NameBank">], ' +
              #1056#1114#1056#164#1056#1115' [<frxDB_TTN_Self."MFO">], '#1056#1108#1056#1109#1056#1169' '#1056#183#1056#1030' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032' [<frxD' +
              'B_TTN_Self."OKPO">]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 94.488250000000000000
          Top = 260.787570000000000000
          Width = 963.780150000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[<frxDB_TTN_NaklR."NameLong">], [<frxDB_TTN_NaklR."Address">]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 94.488250000000000000
          Top = 275.905690000000000000
          Width = 963.780150000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1056#1111#1056#1109#1056#1030#1056#1029#1056#181' '#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181 +
              #1056#1029#1056#1029#1057#1039', '#1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105', '#1057#8211#1056#1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057 +
              #8211#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1108#1056#1109#1056#1169', '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#187 +
              #1057#8211#1057#8224#1056#181#1056#1029#1056#183#1057#8211#1057#8212' '#1056#1029#1056#176' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#1029#1056#1105#1057#8224#1057#8218#1056#1030#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1056 +
              #1029#1056#1109#1056#1112#1056#181#1057#1026' '#1057#8211' '#1056#1169#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1029#1056#176#1057#1026#1057#1039#1056#1169#1057#1107')')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 294.803340000000000000
          Width = 1039.370750000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1057#1026'/'#1057#1026' [<frxDB_TTN_NaklR."RS">] '#1057#1107' [<frxDB_TTN_NaklR."NameBank">]' +
              ', '#1056#1114#1056#164#1056#1115' [<frxDB_TTN_NaklR."MFO">], '#1056#1108#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#8222#1056#8220#1056#160#1056#1119#1056#1115#1056#1032' [<f' +
              'rxDB_TTN_NaklR."OKPO">]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 650.079160000000000000
          Top = 332.598640000000000000
          Width = 408.189240000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1029#1056#176#1056#183#1056#1030#1056#176', '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039')')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 347.716760000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 347.716760000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 366.614410000000000000
          Top = 347.716760000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Top = 347.716760000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1030#1057#8211#1056#1169' "')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 480.000310000000000000
          Top = 347.716760000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 347.716760000000000000
          Width = 15.118120000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '"')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 521.575140000000000000
          Top = 347.716760000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Top = 347.716760000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '20')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 347.716760000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 668.976810000000000000
          Top = 347.716760000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1057#1026'., '#1056#1030#1056#1105#1056#1169#1056#176#1056#1029#1056#1109#1057#1035)
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 748.346940000000000000
          Top = 347.716760000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 366.614410000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8217#1056#176#1056#1029#1057#8218#1056#176#1056#182' '#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 861.732840000000000000
          Top = 423.307360000000000000
          Width = 196.535560000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1057#8212' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105)
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Top = 438.425480000000000000
          Width = 177.637910000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030#1056#1105#1056#177#1057#1107#1057#8218#1057#8218#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 438.425480000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1057#1026#1056#1109#1057#1027#1057#8218#1056#1109#1057#1035)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 468.661720000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 483.779840000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#160#1056#1109#1056#183#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = 468.661720000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = 483.779840000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 468.661720000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 483.779840000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Top = 468.661720000000000000
          Width = 177.637910000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 510.236550000000000000
          Top = 483.779840000000000000
          Width = 177.637910000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 468.661720000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 483.779840000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 861.732840000000000000
          Top = 468.661720000000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 861.732840000000000000
          Top = 483.779840000000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 200.315090000000000000
          Top = 502.677490000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[Kol]')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 306.141930000000000000
          Top = 502.677490000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1029#1056#176' '#1056#183#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1057#1107' '#1057#1027#1057#1107#1056#1112#1057#1107)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 502.677490000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[SummaString]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 521.575140000000000000
          Width = 646.299630000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1057#1027#1056#187#1056#1109#1056#1030#1056#176#1056#1112#1056#1105' '#1056#183' '#1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1057#1027#1057#1107#1056#1112#1056#1105' '#1056#1119#1056#8221#1056#8217' '#1057#8218#1056#176' '#1056 +
              #1106#1056#8212')')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 536.693260000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1057#1107' '#1057#8218'.'#1057#8225'. '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000000000
          Top = 536.693260000000000000
          Width = 555.590910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[SummaNDSString]')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 536.693260000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            ','#1056#176#1056#1108#1057#8224#1056#1105#1056#183#1056#1029#1056#1105#1056#8470' '#1056#183#1056#177#1057#8211#1057#1026)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 729.449290000000000000
          Top = 536.693260000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 555.590910000000000000
          Width = 381.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 555.590910000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1111#1057#1026#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1057#8211' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 744.567410000000000000
          Top = 555.590910000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[Nakl]')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740570000000000000
          Top = 589.606680000000000000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 608.504330000000000000
          Width = 404.409710000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1057#1027#1056#187#1056#1109#1056#1030#1056#176#1056#1112#1056#1105')')
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 627.401980000000000000
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."ExpeditorName"]')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Left = 650.079160000000000000
          Top = 627.401980000000000000
          Width = 408.189240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 665.197280000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026' ('#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1056#187#1057#1034#1056#1029#1056#176' '#1056#1109#1057#1027#1056#1109#1056#177#1056#176')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 207.874150000000000000
          Top = 665.197280000000000000
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[BuhName]')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Left = 207.874150000000000000
          Top = 684.094930000000000000
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Left = 650.079160000000000000
          Top = 665.197280000000000000
          Width = 408.189240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 702.992580000000000000
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[ResolutionName]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 721.890230000000000000
          Width = 510.236550000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027', '#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1056#1108#1056#176')')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Left = 650.079160000000000000
          Top = 702.992580000000000000
          Width = 408.189240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 151.181200000000000000
          Width = 317.480520000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CarrierName]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Top = 309.921460000000000000
          Width = 347.716760000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Self."AddressFact"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 105.826840000000000000
          Width = 514.016080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1112#1056#176#1057#1026#1056#1108#1056#176', '#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026', '#1057#8218#1056#1105#1056#1111')')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 642.520100000000000000
          Width = 147.401670000000000000
          Height = 79.370130000000000000
          AutoSize = True
          Center = True
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo179: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 120.944960000000000000
          Width = 207.874150000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            
              #1056#1119#1056#176#1057#1026#1056#176#1056#1112#1056#181#1057#8218#1057#1026#1056#1105' '#1056#176#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1057#8211#1056#187#1057#1039' ('#1056#1110#1056#176#1056#177#1056#176#1057#1026#1056#1105#1057#8218#1056#1105', '#1056#1030#1056#176#1056 +
              #1110#1056#176')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo180: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 143.622140000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1169#1056#1109#1056#1030#1056#182#1056#1105#1056#1029#1056#176', '#1056#1112')')
          ParentFont = False
        end
        object Memo181: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 124.724490000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."CarLength"]')
          ParentFont = False
        end
        object Memo182: TfrxMemoView
          AllowVectorExport = True
          Left = 340.157700000000000000
          Top = 143.622140000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1057#8364#1056#1105#1057#1026#1056#1105#1056#1029#1056#176', '#1056#1112')')
          ParentFont = False
        end
        object Memo183: TfrxMemoView
          AllowVectorExport = True
          Left = 340.157700000000000000
          Top = 124.724490000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."CarWidth"]')
          ParentFont = False
        end
        object Memo184: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543600000000000000
          Top = 143.622140000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1030#1056#1105#1057#1027#1056#1109#1057#8218#1056#176', '#1056#1112')')
          ParentFont = False
        end
        object Memo185: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543600000000000000
          Top = 124.724490000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."CarHeight"]')
          ParentFont = False
        end
        object Memo186: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 143.622140000000000000
          Width = 158.740260000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1030#1056#176#1056#1110#1056#176' '#1056#1111#1056#1109#1057#1026#1056#1109#1056#182#1056#1029#1057#1034#1056#1109#1056#1110#1056#1109', '#1056#1108#1056#1110')')
          ParentFont = False
        end
        object Memo187: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 124.724490000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[WeightCar]')
          ParentFont = False
        end
        object Memo188: TfrxMemoView
          AllowVectorExport = True
          Left = 744.567410000000000000
          Top = 143.622140000000000000
          Width = 313.700990000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1030#1056#176#1056#1110#1056#176' '#1057#1026#1056#176#1056#183#1056#1109#1056#1112' '#1057#8211#1056#183' '#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1056#181#1056#1112', '#1056#1108#1056#1110')')
          ParentFont = False
        end
        object Memo189: TfrxMemoView
          AllowVectorExport = True
          Left = 744.567410000000000000
          Top = 124.724490000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[WeightFull]')
          ParentFont = False
        end
      end
    end
    object Page2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Duplex = dmHorizontal
      Frame.Typ = []
      MirrorMode = []
      OnAfterPrint = 'Page2OnAfterPrint'
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 128.504020000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            
              #1056#8212#1056#1030#1056#1109#1057#1026#1056#1109#1057#8218#1056#1029#1056#1105#1056#8470' '#1056#177#1057#8211#1056#1108' '#1057#8222#1056#1109#1057#1026#1056#1112#1056#1105' '#1074#8222#8211' 1-'#1056#1118#1056#1116' /'#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057 +
              #1034#1056#1029#1057#8211' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212'/')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Top = 18.897650000000000000
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#8224#1056#8221#1056#1115#1056#1114#1056#1115#1056#1038#1056#1118#1056#8224' '#1056#1119#1056#160#1056#1115' '#1056#8217#1056#1106#1056#1116#1056#1118#1056#1106#1056#8211)
          ParentFont = False
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Top = 37.795300000000000000
          Width = 26.456710000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211
            #1056#183'/'#1056#1111)
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Top = 37.795300000000000000
          Width = 117.165430000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#181#1057#8221#1057#1027#1057#8218#1057#1026#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470
            #1056#1029#1056#1109#1056#1112#1056#181#1057#1026
            #1057#1027#1056#181#1057#1026#1057#8218#1056#1105#1057#8222#1057#8211#1056#1108#1056#176#1057#8218#1056#176' '
            #1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211)
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Top = 37.795300000000000000
          Width = 366.614410000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212)
          ParentFont = False
        end
        object Memo111: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 37.795300000000000000
          Width = 56.692950000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1057#8211#1057#1027#1057#8218#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1109#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#8211
            '('#1057#8218#1056#176#1057#1026#1056#1105')')
          ParentFont = False
        end
        object Memo112: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 37.795300000000000000
          Width = 75.590600000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211
            #1057#1027#1056#181#1057#1026#1057#8218#1056#1105#1057#8222#1057#8211#1056#1108#1056#176#1057#8218#1056#176' '
            #1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211)
          ParentFont = False
        end
        object Memo113: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 37.795300000000000000
          Width = 56.692950000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034' '
            #1056#1112#1057#8211#1057#1027#1057#8224#1057#1034)
          ParentFont = False
        end
        object Memo114: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Top = 37.795300000000000000
          Width = 56.692950000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1056#176
            #1056#1108#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1109#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#1034)
          ParentFont = False
        end
        object Memo115: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
          Top = 37.795300000000000000
          Width = 64.252010000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1057#8211#1056#1029#1056#176' '#1056#177#1056#181#1056#183
            #1056#1119#1056#8221#1056#8217' '#1056#183#1056#176
            #1056#1109#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#1035','
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
        end
        object Memo116: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 37.795300000000000000
          Width = 75.590600000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1057#1107' '#1056#183
            #1056#1119#1056#8221#1056#8217','
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
        end
        object Memo117: TfrxMemoView
          AllowVectorExport = True
          Left = 895.748610000000000000
          Top = 37.795300000000000000
          Width = 71.811070000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#8211#1056#8470', '#1056#1029#1056#181#1057#1027#1057#8218#1056#176#1057#8225#1056#176','
            #1056#1029#1056#181#1056#1108#1056#1109#1056#1029#1056#1169#1056#1105#1057#8224#1057#8211#1057#1039
            '('#1056#1108#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034
            #1056#1109#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#1034')')
          ParentFont = False
        end
        object Memo118: TfrxMemoView
          AllowVectorExport = True
          Left = 1028.032160000000000000
          Top = 37.795300000000000000
          Width = 56.692950000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1108#1056#187#1056#176#1056#1169#1056#181#1056#1029#1057#8211
            #1056#176#1056#1108#1057#8218#1056#1105)
          ParentFont = False
        end
        object Memo119: TfrxMemoView
          AllowVectorExport = True
          Left = 967.559680000000000000
          Top = 37.795300000000000000
          Width = 60.472480000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#1029#1056#1109' '
            #1056#1109#1057#8218#1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1109
            #1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1057#1107','
            #1056#1109#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#1034)
          ParentFont = False
        end
        object Memo120: TfrxMemoView
          AllowVectorExport = True
          Top = 113.385900000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
        end
        object Memo121: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Top = 113.385900000000000000
          Width = 366.614410000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '8')
          ParentFont = False
        end
        object Memo122: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 113.385900000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '9')
          ParentFont = False
        end
        object Memo123: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Top = 113.385900000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '10')
          ParentFont = False
        end
        object Memo124: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 113.385900000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '11')
          ParentFont = False
        end
        object Memo125: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 113.385900000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '12')
          ParentFont = False
        end
        object Memo126: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Top = 113.385900000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '13')
          ParentFont = False
        end
        object Memo127: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
          Top = 113.385900000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '14')
          ParentFont = False
        end
        object Memo128: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 113.385900000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '15')
          ParentFont = False
        end
        object Memo129: TfrxMemoView
          AllowVectorExport = True
          Left = 895.748610000000000000
          Top = 113.385900000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '16')
          ParentFont = False
        end
        object Memo130: TfrxMemoView
          AllowVectorExport = True
          Left = 967.559680000000000000
          Top = 113.385900000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '17')
          ParentFont = False
        end
        object Memo131: TfrxMemoView
          AllowVectorExport = True
          Left = 1028.032160000000000000
          Top = 113.385900000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '18')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 15.118120000000000000
        Top = 207.874150000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBDataset4
        DataSetName = 'frxDB_TTN_Rashod'
        RowCount = 0
        object Memo132: TfrxMemoView
          AllowVectorExport = True
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Line]')
          ParentFont = False
        end
        object Memo133: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Width = 366.614410000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Rashod."NameTovar"]')
          ParentFont = False
        end
        object Memo134: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataField = 'Liters'
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDB_TTN_Rashod."Liters"]')
          ParentFont = False
        end
        object Memo135: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          DataField = 'Sertificat'
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Rashod."Sertificat"]')
          ParentFont = False
        end
        object Memo136: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo137: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDB_TTN_Rashod."KolPerPak"> <> 0,<frxDB_TTN_Rashod."Kol"' +
              '>/<frxDB_TTN_Rashod."KolPerPak">,0)] ')
          ParentFont = False
        end
        object Memo138: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDB_TTN_Rashod."Kol"] ')
          ParentFont = False
        end
        object Memo139: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDB_TTN_Rashod."PriceWithOutNDS"] ')
          ParentFont = False
        end
        object Memo140: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDB_TTN_Rashod."Kol">*<frxDB_TTN_Rashod."PriceOut">] ')
          ParentFont = False
        end
        object Memo141: TfrxMemoView
          AllowVectorExport = True
          Left = 895.748610000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo142: TfrxMemoView
          AllowVectorExport = True
          Left = 967.559680000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo143: TfrxMemoView
          AllowVectorExport = True
          Left = 1028.032160000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDB_TTN_Rashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 113.385900000000000000
        Top = 245.669450000000000000
        Width = 1084.725110000000000000
        OnAfterCalcHeight = 'Page2OnAfterPrint'
        object Memo144: TfrxMemoView
          AllowVectorExport = True
          Width = 393.071120000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1032#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo145: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo146: TfrxMemoView
          AllowVectorExport = True
          Left = 449.764070000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo147: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo148: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              '[SUM(IIF(<frxDB_TTN_Rashod."KolPerPak"> <> 0,<frxDB_TTN_Rashod."' +
              'Kol">/<frxDB_TTN_Rashod."KolPerPak">,0),MasterData1)]')
          ParentFont = False
        end
        object Memo149: TfrxMemoView
          AllowVectorExport = True
          Left = 699.213050000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Kol] ')
          ParentFont = False
        end
        object Memo150: TfrxMemoView
          AllowVectorExport = True
          Left = 755.906000000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo151: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa] ')
          ParentFont = False
        end
        object Memo152: TfrxMemoView
          AllowVectorExport = True
          Left = 895.748610000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo154: TfrxMemoView
          AllowVectorExport = True
          Left = 967.559680000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo156: TfrxMemoView
          AllowVectorExport = True
          Left = 1028.032160000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo157: TfrxMemoView
          AllowVectorExport = True
          Top = 15.118119999999900000
          Width = 820.158010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1057#1107' '#1057#8218'.'#1057#8225'. '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
        end
        object Memo158: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 15.118119999999900000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[NDS] ')
          ParentFont = False
        end
        object Memo162: TfrxMemoView
          AllowVectorExport = True
          Left = 895.748610000000000000
          Top = 15.118119999999900000
          Width = 188.976500000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo163: TfrxMemoView
          AllowVectorExport = True
          Top = 45.354360000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8212#1056#1169#1056#176#1056#1030' ('#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1056#187#1057#1034#1056#1029#1056#176' '#1056#1109#1057#1027#1056#1109#1056#177#1056#176' '#1056#1030#1057#8211#1056#1169#1056#1111#1057#1026#1056#176#1056#1030#1056#1029 +
              #1056#1105#1056#1108#1056#176')')
          ParentFont = False
        end
        object Memo165: TfrxMemoView
          AllowVectorExport = True
          Top = 60.472480000000000000
          Width = 249.448980000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[HandOverName]')
          ParentFont = False
        end
        object Memo166: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149660000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo167: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 45.354360000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#8470#1056#1029#1057#1039#1056#1030' '#1056#1030#1056#1109#1056#1169#1057#8211#1056#8470'-'#1056#181#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo170: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 60.472480000000000000
          Width = 264.567100000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."ExpeditorName"]')
          ParentFont = False
        end
        object Memo171: TfrxMemoView
          AllowVectorExport = True
          Left = 264.567100000000000000
          Top = 83.149660000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1056#1109#1057#1027#1056#176#1056#1169#1056#176', '#1056#1119'.'#1056#8224'.'#1056#8216'., '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo172: TfrxMemoView
          AllowVectorExport = True
          Left = 544.252320000000000000
          Top = 45.354360000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#1169#1056#176#1056#1030' '#1056#1030#1056#1109#1056#1169#1057#8211#1056#8470'-'#1056#181#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo173: TfrxMemoView
          AllowVectorExport = True
          Left = 544.252320000000000000
          Top = 60.472480000000000000
          Width = 264.567100000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDB_TTN_Hodka."ExpeditorName"]')
          ParentFont = False
        end
        object Memo174: TfrxMemoView
          AllowVectorExport = True
          Left = 544.252320000000000000
          Top = 83.149660000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1056#1109#1057#1027#1056#176#1056#1169#1056#176', '#1056#1119'.'#1056#8224'.'#1056#8216'., '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027')')
          ParentFont = False
        end
        object Memo176: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 45.354360000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#1105#1056#8470#1056#1029#1057#1039#1056#1030' ('#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1056#187#1057#1034#1056#1029#1056#176' '#1056#1109#1057#1027#1056#1109#1056#177#1056#176' '#1056#1109#1056#1169#1056#181#1057#1026#1056#182 +
              #1057#1107#1056#1030#1056#176#1057#8225#1056#176')')
          ParentFont = False
        end
        object Memo177: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 60.472480000000000000
          Width = 264.567100000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo178: TfrxMemoView
          AllowVectorExport = True
          Left = 820.158010000000000000
          Top = 83.149660000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '('#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027', '#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1056#1108#1056#176')')
          ParentFont = False
        end
      end
    end
    object Page3: TfrxReportPage
      Visible = False
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
    end
  end
  object frxDBData1: TfrxDBDataset
    UserName = 'frxDBData1'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 152
    Top = 24
  end
  object frxDBData2: TfrxDBDataset
    UserName = 'frxDBData2'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 256
    Top = 24
  end
  object frxDBData3: TfrxDBDataset
    UserName = 'frxDBData3'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 360
    Top = 24
  end
  object frxDBData4: TfrxDBDataset
    UserName = 'frxDBData4'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 456
    Top = 24
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 136
    Top = 176
  end
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 48
    Top = 176
  end
  object frxDBRashodTara: TfrxDBDataset
    UserName = 'frxDBRashodTara'
    CloseDataSource = False
    OpenDataSource = False
    BCDToCurrency = False
    Left = 240
    Top = 176
  end
  object frDBTaraPak: TfrxDBDataset
    UserName = 'frDBTaraPak'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 344
    Top = 176
  end
  object frxDBNaklRTara: TfrxDBDataset
    UserName = 'frxDBNaklRTara'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 440
    Top = 176
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDB_TTN_NaklR'
    CloseDataSource = True
    BCDToCurrency = False
    Left = 88
    Top = 104
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDB_TTN_Hodka'
    CloseDataSource = True
    BCDToCurrency = False
    Left = 200
    Top = 104
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxDB_TTN_Self'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 304
    Top = 104
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'frxDB_TTN_Rashod'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 424
    Top = 104
  end
end
