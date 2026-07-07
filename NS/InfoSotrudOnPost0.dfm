object fmInfoSotrudOnPost: TfmInfoSotrudOnPost
  Left = 284
  Top = 125
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1047#1072#1082#1088#1077#1087#1083#1077#1085#1085#1099#1077' '#1072#1075#1077#1085#1090#1099
  ClientHeight = 307
  ClientWidth = 265
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 265
    Height = 307
    Align = alClient
    DataSource = dsAddressPostToSotrud
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'SotrudName'
        Title.Caption = #1040#1075#1077#1085#1090
        Width = 226
        Visible = True
      end>
  end
  object dsAddressPostToSotrud: TDataSource
    DataSet = quAddressPostToSotrud
    Left = 88
    Top = 152
  end
  object quAddressPostToSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName'
      'from Sotrud,AddressPostToSotrud'
      'where Sotrud.SotrudNo=AddressPostToSotrud.SotrudNo and'
      '      AddressPostToSotrud.PostNo=:PostNo'
      'group by Sotrud.SotrudName')
    Left = 88
    Top = 104
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
  end
end
