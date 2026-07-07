unit CrossSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxClass, frxDBSet, DBTables, RxQuery, StrUtils, Variants, rxStrUtils;

type
  TfmCrossSotrud = class(TForm)
    quRow: TRxQuery;
    quRowVidName: TStringField;
    dsRow: TDataSource;
    quCol: TRxQuery;
    quColSotrudNo: TSmallintField;
    quColSotrudName: TStringField;
    frxDBCol: TfrxDBDataset;
    dsCol: TDataSource;
    frxDBRow: TfrxDBDataset;
    quCell: TRxQuery;
    quRowVidNo: TIntegerField;
    frxDBSCPS: TfrxDBDataset;
    dsSaleCompanyPeriodsSotrud: TDataSource;
    quCellVidNo: TSmallintField;
    quCellSotrudNo: TSmallintField;
    spSotrudSaleCompany: TStoredProc;
    sdsSotrudSaleCompany: TDataSource;
    frxDBSSC: TfrxDBDataset;
    frxUD1: TfrxUserDataSet;
    quWork: TQuery;
    spSaleCompanyPeriodsSotrud: TStoredProc;
    frxUD2: TfrxUserDataSet;
    quRowSumamOut: TBCDField;
    quCellSummaOut: TBCDField;
    frxDBCell: TfrxDBDataset;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    frxReport3: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUD1First(Sender: TObject);
    procedure frxUD1Next(Sender: TObject);
    procedure frxUD1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUD2First(Sender: TObject);
    procedure frxUD2Next(Sender: TObject);
    procedure frxUD2CheckEOF(Sender: TObject; var EOF: Boolean);
  private
    { Private declarations }
    RepTitle:string;
    Coln:integer;
    SummaAll,SUMMAITOGO:double;
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

type PSumSotrud=^TSumSotrud;
     TSumSotrud = record
      SotrudNo:integer;
      Summa   :double;
end;
type PSummaPeriod=^TSummaPeriod;
     TSummaPeriod=record
      Period:string;
      Summa :double;
end;
var
  fmCrossSotrud: TfmCrossSotrud;
  ListSum:TList;
  P:PSumSotrud;
  PP:PSummaPeriod;
  procedure CrossSotrud;
  procedure SummarySotrud;
  procedure SotrudSaleCompany;
implementation

uses GetDate0, Sotrud, data, SelService0, SelectGroupSotrud0;

{$R *.DFM}
procedure CrossSotrud;
var
 Period:TPeriodDate;
 Services,GroupSotrud:string;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Services:=SelectService;
 if Services='' then exit;

 GroupSotrud:= GetGroupSotrudDefault;
 if GroupSotrud='' then GroupSotrud:=SelectGroupSotrud;
 if GroupSotrud='' then exit;

 Screen.Cursor:=crHourGlass;
 fmCrossSotrud:=TfmCrossSotrud.Create(Application);
 ListSum:=TList.Create;
 try
 with fmCrossSotrud do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   quCol.ParamByName('DateBegin').AsDate:=Period[1];
   quCol.ParamByName('DateEnd').AsDate:=Period[2];
   quCol.MacroByName('_ServiceNo').AsString:=Services;
   quCol.MacroByName('Groups').AsString:=GroupSotrud;

   quCell.ParamByName('DateBegin').AsDate:=Period[1];
   quCell.ParamByName('DateEnd').AsDate:=Period[2];
   quCell.MacroByName('_ServiceNo').AsString:=Services;

   quRow.ParamByName('DateBegin').AsDate:=Period[1];
   quRow.ParamByName('DateEnd').AsDate:=Period[2];
   quRow.MacroByName('_ServiceNo').AsString:=Services;
   quRow.MacroByName('Groups').AsString:=GroupSotrud;

   quCol.Open;
   quRow.Open;
   quCell.Open;
   while not quCol.Eof do
    begin
     New(P);
     P^.SotrudNo:=quColSotrudNo.AsInteger;
     P^.Summa:=0;
     ListSum.Add(P);
     quCol.Next;
    end;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   SummaAll:=0;
   frxReport1.LoadFromFile(PathFR3+'CrossSotrud0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmCrossSotrud.quRow.Close;
 fmCrossSotrud.quCol.Close;
 fmCrossSotrud.quCell.Close;
 for i:=0 to ListSum.Count-1 do
  FreeMem(PSumSotrud(ListSum.Items[i]));
 ListSum.Free;
 fmCrossSotrud.Free;
 end;
end;

procedure TfmCrossSotrud.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
 if ParName='Cell' then
  begin
   ParValue:=0;
   if quCell.Locate('VidNo;SotrudNo',VarArrayOf([SmallInt(quRowVidNo.AsInteger),
                                                 SmallInt(quColSotrudNo.AsInteger)]),[]) then
    ParValue:=quCellSummaOut.AsFloat;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumSotrud(ListSum.Items[i])^.SotrudNo=quColSotrudNo.AsInteger then
      begin
       PSumSotrud(ListSum.Items[i])^.Summa:=PSumSotrud(ListSum.Items[i])^.Summa+ParValue;;
       break;
      end;
    end;
  end;

 if ParName='SumSotrud' then
  begin
   ParValue:=0;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumSotrud(ListSum.Items[i])^.SotrudNo=quColSotrudNo.AsInteger then
      begin
       ParValue:=PSumSotrud(ListSum.Items[i])^.Summa;
       break;
      end;
    end;
  end;

 if ParName='SumPlatSotrud' then
  begin
   ParValue:=0;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Sum(PlatToNakl.Summa) Summa '+
                  'from PlatP_,PlatToNakl,NaklR '+
                  'where NaklR.SotrudNo=:SotrudNo       and '+
                  '      NaklR.NaklNo=PlatToNakl.NaklNo and '+
                  '      PlatToNakl.Tip=1               and '+
                  '      PlatToNakl.PlatNo=PlatP_.PlatNo and '+
                  '      DatePlat>=:DateBegin and '+
                  '      DatePlat<=:DateEnd ');
   quWork.ParamByName('SotrudNo').AsInteger:=quColSotrudNo.AsInteger;
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ParamByName('DateEnd').AsDate:=DateEnd;
   quWork.Open;
   ParValue:=quWork.Fields[0].AsCurrency;
   SummaAll:=SummaAll+ParValue;
   quWork.Close;
  end;

 if ParName='SumPlatSotrudAll' then
  begin
   ParValue:=SummaAll;
  end;
 if ParName='ItogoSumOut' then
 Begin
  ParValue:=0;
  quRow.First;
  while not(quRow.Eof) do
  begin
   ParValue:=ParValue+quRowSumamOut.AsCurrency;
   quRow.next;
  end;    // while
 end;
end;

procedure SummarySotrud;
var
 Period:TPeriodDate;
 i:integer;
 KolDay:string;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 KolDay:='7';
 if not InputQuery('Отгрузка по получателям','Введите длительность промежутка (дней)',KolDay) then exit;

 Screen.Cursor:=crHourGlass;
 fmCrossSotrud:=TfmCrossSotrud.Create(Application);
 ListSum:=TList.Create;

 try
 with fmCrossSotrud do
  begin
   SummaAll:=0;
   RepTitle:=RetSotrud.SotrudName+'  '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spSaleCompanyPeriodsSotrud.ParamByName('@DateBegin').AsDate:=Period[1];
   spSaleCompanyPeriodsSotrud.ParamByName('@DateEnd').AsDate:=Period[2];
   spSaleCompanyPeriodsSotrud.ParamByName('@SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   spSaleCompanyPeriodsSotrud.ParamByName('@KolDay').AsString:=KolDay;
   spSaleCompanyPeriodsSotrud.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   SummaAll:=0;
   frxReport2.LoadFromFile(PathFR3+'SotrudSummary0.fr3');
   Screen.Cursor:=crDefault;
   frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 for i:=0 to ListSum.Count-1 do
  FreeMem(ListSum.Items[i]);
 fmCrossSotrud.spSaleCompanyPeriodsSotrud.Close;
 fmCrossSotrud.Free;
 end;
end;

procedure TfmCrossSotrud.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='Cell' then
  begin
   if spSaleCompanyPeriodsSotrud.Fields[Coln].AsFloat<>0 then
    ParValue:=format('%.2n',[spSaleCompanyPeriodsSotrud.Fields[Coln].AsFloat])
   else
    ParValue:='';
   for i:=0 to ListSum.Count-1 do
    begin
     if PSummaPeriod(ListSum.Items[i])^.Period=spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName then
      begin
        PSummaPeriod(ListSum.Items[i])^.Summa:=PSummaPeriod(ListSum.Items[i])^.Summa+spSaleCompanyPeriodsSotrud.Fields[Coln].AsFloat;
        break;
      end;
    end;
  end;

 if ParName='SummaRow' then
  begin
   ParValue:=0;
   for i:=3 to spSaleCompanyPeriodsSotrud.FieldCount-1 do
    ParValue:=ParValue+spSaleCompanyPeriodsSotrud.Fields[i].AsFloat;
   SummaAll:=SummaAll+ParValue;
  end;

 if ParName='CellHeader' then
  begin
   ParValue:='';
   i:=Pos('E',spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName);
   ParValue:=Copy(spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName,2,i-2);
   ParValue:=DateToStr(StrToDate(ReplaceStr(ParValue,'_',SysUtils.DateSeparator)));
   ParValue:=ParValue+' '+DateToStr(StrToDate(ReplaceStr(Copy(spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName,i+1,10),'_',SysUtils.DateSeparator)));

   New(PP);
   PP^.Period:=spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName;
   PP^.Summa:=0;
   ListSum.Add(PP);
  end;

 if ParName='SummaCol' then
  begin
   ParValue:=0.00;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSummaPeriod(ListSum.Items[i])^.Period=spSaleCompanyPeriodsSotrud.Fields[Coln].FieldName then
      begin
       Parvalue:=PSummaPeriod(ListSum.Items[i])^.Summa;
       break;
      end;
    end;
  end;

 if ParName='SummaAll' then
  ParValue:=SummaAll;

 if ParName='Count' then
  begin
   ParValue:=spSaleCompanyPeriodsSotrud.RecordCount;
  end;
end;


procedure SotrudSaleCompany;
var
 Period:TPeriodDate;
 i:integer;
 GroupSotruds:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 GroupSotruds := SelectGroupSotrud;
 if GroupSotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmCrossSotrud:=TfmCrossSotrud.Create(Application);
 ListSum:=TList.Create;
 try
 fmCrossSotrud.RepTitle:='Продано по производителям  '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
 with fmCrossSotrud do
  begin
   spSotrudSaleCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spSotrudSaleCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spSotrudSaleCompany.ParamByName('@GroupSotruds').AsString:=GroupSotruds;
   spSotrudSaleCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   SUMMAITOGO:=0;
   frxReport3.LoadFromFile(PathFR3+'SotrudSaleCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmCrossSotrud.spSaleCompanyPeriodsSotrud.Close;
 for i:=0 to ListSum.Count-1 do
  FreeMem(ListSum.Items[i]);
 fmCrossSotrud.Free;
 end;
end;


procedure TfmCrossSotrud.frxUD1First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmCrossSotrud.frxUD1Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmCrossSotrud.frxUD1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln=spSotrudSaleCompany.FieldCount);
end;

procedure TfmCrossSotrud.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='Cell' then
  begin
   ParValue:=spSotrudSaleCompany.Fields[Coln].AsFloat;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumSotrud(ListSum.Items[i])^.SotrudNo=StrToInt(Trim(Copy(spSotrudSaleCompany.Fields[Coln].FieldName,2,10))) then
      begin
       PSumSotrud(ListSum.Items[i])^.Summa:=PSumSotrud(ListSum.Items[i])^.Summa+spSotrudSaleCompany.Fields[Coln].AsFloat;
       break;
      end;
    end;
  end;

 if ParName='CellHead' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SotrudName from Sotrud where SotrudNo=:SotrudNo');
   quWork.ParamByName('SotrudNo').AsString:=Copy(spSotrudSaleCompany.Fields[Coln].FieldName,2,10);
   quWork.Open;
   ParValue:=quWork.FieldByName('SotrudName').AsString;
   quWork.Close;
   New(P);
   P^.SotrudNo:=StrToInt(Trim(Copy(spSotrudSaleCompany.Fields[Coln].FieldName,2,10)));
   P^.Summa:=0;
   ListSum.Add(P);
  end;

 if ParName='SummaRow' then
  begin
   ParValue:=0.00;
   for i:=2 to spSotrudSaleCompany.FieldCount-1 do
    begin
     ParValue:=ParValue+spSotrudSaleCompany.Fields[i].AsFloat;
    end;
    SUMMAITOGO:=SUMMAITOGO+ParValue;
  end;

 if ParName='SummaCol' then
  begin
   ParValue:=0.00;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumSotrud(ListSum.Items[i])^.SotrudNo=StrToInt(Trim(Copy(spSotrudSaleCompany.Fields[Coln].FieldName,2,10))) then
      begin
       ParValue:=PSumSotrud(ListSum.Items[i])^.Summa;
       break;
      end;
    end;
  end;
  if ParName='SUMMAITOGO' then
  Begin
   ParValue:=SUMMAITOGO;
  end;
end;

procedure TfmCrossSotrud.frxUD2First(Sender: TObject);
begin
 Coln:=3;
end;

procedure TfmCrossSotrud.frxUD2Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmCrossSotrud.frxUD2CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln=spSaleCompanyPeriodsSotrud.FieldCount);
end;

end.
