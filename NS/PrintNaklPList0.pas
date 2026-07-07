unit PrintNaklPList0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, frxClass, frxDBSet;

type
  TfmPrintNaklPList = class(TForm)
    quPrihod: TRxQuery;
    dsPrihod: TDataSource;
    quPrihodNameTovar: TStringField;
    quPrihodTovarNo: TSmallintField;
    quPrihodKol: TBCDField;
    quPrihodSumma: TBCDField;
    frxDBPrihod: TfrxDBDataset;
    quPrihodCompanyName: TStringField;
    quPrihodTara: TRxQuery;
    dsPrihodTara: TDataSource;
    quPrihodTaraNameTara: TStringField;
    quPrihodTaraTaraNo: TSmallintField;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraSumma: TBCDField;
    frxDBPrihodTara: TfrxDBDataset;
    quRashod: TRxQuery;
    dsRashod: TDataSource;
    frxDBRashod: TfrxDBDataset;
    quRashodTara: TRxQuery;
    dsRashodTara: TDataSource;
    frxDBRashodTara: TfrxDBDataset;
    quRashodNameTovar: TStringField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodCompanyName: TStringField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodTaraKol: TBCDField;
    quRashodTaraSumma: TBCDField;
    quRashodSumma: TBCDField;
    quRashodBarCode: TStringField;
    quRashodByAddress: TRxQuery;
    dsRashodByAddress: TDataSource;
    frxDBRashodByAddress: TfrxDBDataset;
    quRashodByAddressName: TStringField;
    quRashodByAddressAddress: TStringField;
    quRashodByAddressNameTovar: TStringField;
    quRashodByAddressTovarNo: TSmallintField;
    quRashodByAddressBarCode: TStringField;
    quRashodByAddressKol: TBCDField;
    quRashodByAddressSumma: TBCDField;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrintNaklPList: TfmPrintNaklPList;
  procedure PrintNaklRList(ListNakl:TStringList);
  procedure PrintNaklRListTara(ListNakl:TStringList);
  procedure PrintNaklPList(ListNakl:TStringList);
  procedure PrintNaklPListTara(ListNakl:TStringList);
  procedure PrintNaklRListByAddress(ListNakl:TStringList);
implementation

uses data;

{$R *.DFM}

procedure PrintNaklPList(ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 if ListNakl.Count=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmPrintNaklPList:=TfmPrintNaklPList.Create(Application);
 try
 with fmPrintNaklPList do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quPrihod.MacroByName('_Nakls').AsString:=TmpStr;
   quPrihod.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PrintNaklPList0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklPList.quPrihod.Close;
 fmPrintNaklPList.Free;
 end;
end; 

procedure PrintNaklPListTara(ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 if ListNakl.Count=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmPrintNaklPList:=TfmPrintNaklPList.Create(Application);
 try
 with fmPrintNaklPList do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quPrihodTara.MacroByName('_Nakls').AsString:=TmpStr;
   quPrihodTara.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PrintNaklPList1.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklPList.quPrihodTara.Close;
 fmPrintNaklPList.Free;
 end;
end;

procedure PrintNaklRList(ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 if ListNakl.Count=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmPrintNaklPList:=TfmPrintNaklPList.Create(Application);
 try
 with fmPrintNaklPList do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quRashod.MacroByName('_Nakls').AsString:=TmpStr;
   quRashod.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PrintNaklRList0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklPList.quRashod.Close;
 fmPrintNaklPList.Free;
 end;
end;

procedure PrintNaklRListByAddress(ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 if ListNakl.Count=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmPrintNaklPList:=TfmPrintNaklPList.Create(Application);
 try
 with fmPrintNaklPList do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quRashodByAddress.MacroByName('_Nakls').AsString:=TmpStr;
   quRashodByAddress.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PrintNaklRListByAddress0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklPList.quRashodByAddress.Close;
 fmPrintNaklPList.Free;
 end;
end;

procedure PrintNaklRListTara(ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 if ListNakl.Count=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmPrintNaklPList:=TfmPrintNaklPList.Create(Application);
 try
 with fmPrintNaklPList do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quRashodTara.MacroByName('_Nakls').AsString:=TmpStr;
   quRashodTara.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PrintNaklRList1.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklPList.quRashodTara.Close;
 fmPrintNaklPList.Free;
 end;
end;

end.
