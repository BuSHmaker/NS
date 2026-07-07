object fmGlobalNomForDoc: TfmGlobalNomForDoc
  Left = 87
  Top = 204
  Width = 696
  Height = 480
  Caption = 'fmGlobalNomForDoc'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object spGetGlobalNomForDoc: TStoredProc
    DatabaseName = 'RemouteBase'
    StoredProcName = 'dbo.GetGlobalNomForDoc'
    Left = 344
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@TipDoc'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@Year'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Month'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@nNewID'
        ParamType = ptOutput
      end>
  end
  object dbDatabase1: TDatabase
    DatabaseName = 'RemouteBase'
    DriverName = 'MSSQL'
    KeepConnection = False
    LoginPrompt = False
    Params.Strings = (
      'DATABASE NAME=bir_kh'
      'SERVER NAME=panibratov'
      'OPEN MODE=READ/WRITE'
      'SCHEMA CACHE SIZE=8'
      'BLOB EDIT LOGGING='
      'LANGDRIVER=ancyrr'
      'SQLQRYMODE='
      'SQLPASSTHRU MODE=SHARED AUTOCOMMIT'
      'DATE MODE=0'
      'SCHEMA CACHE TIME=-1'
      'MAX QUERY TIME=3600'
      'MAX ROWS=-1'
      'BATCH COUNT=200'
      'ENABLE SCHEMA CACHE=FALSE'
      'SCHEMA CACHE DIR='
      'HOST NAME='
      'APPLICATION NAME='
      'NATIONAL LANG NAME='
      'ENABLE BCD=TRUE'
      'TDS PACKET SIZE=4096'
      'BLOBS TO CACHE=64'
      'BLOB SIZE=32'
      'USER NAME='
      'PASSWORD=')
    SessionName = 'Default'
    BeforeConnect = dbDatabase1BeforeConnect
    Left = 163
    Top = 122
  end
end
