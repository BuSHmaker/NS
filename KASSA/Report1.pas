unit Report1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables;

type
  TfmReport1 = class(TForm)
    spKoreshokReport: TStoredProc;
    spKoreshokReportSotrNo: TSmallintField;
    spKoreshokReportTipNo: TSmallintField;
    spKoreshokReportBeforeOpenCount: TIntegerField;
    spKoreshokReportOpenCount: TIntegerField;
    spKoreshokReportCloseCount: TIntegerField;
    spKoreshokReportLostCount: TIntegerField;
    spKoreshokReportBlankCount: TIntegerField;
    spKoreshokReportNotKoreshokCount: TIntegerField;
    spKoreshokReportBeforeOpenSum: TBCDField;
    spKoreshokReportOpenSum: TBCDField;
    spKoreshokReportCloseSum: TBCDField;
    spKoreshokReportLostSum: TBCDField;
    spKoreshokReportNotKoreshokSum: TBCDField;
    spKoreshokReportGroupNo: TSmallintField;
    spKoreshokReportSotrName: TStringField;
    spKoreshokReportTipName: TStringField;
    spKoreshokReportGroupName: TStringField;
    dsKoreshokReport: TDataSource;
    frxDBKoreshokReport: TfrxDBDataset;
    spWeekPlanOplat: TStoredProc;
    spWeekPlanOplatSotrudName: TStringField;
    spWeekPlanOplatGroupSotrudName: TStringField;
    spWeekPlanOplatSotrudNo: TIntegerField;
    spWeekPlanOplatPlanD1: TBCDField;
    spWeekPlanOplatFactD1: TBCDField;
    spWeekPlanOplatDiffD1: TBCDField;
    spWeekPlanOplatPlanD2: TBCDField;
    spWeekPlanOplatFactD2: TBCDField;
    spWeekPlanOplatDiffD2: TBCDField;
    spWeekPlanOplatPlanD3: TBCDField;
    spWeekPlanOplatFactD3: TBCDField;
    spWeekPlanOplatDiffD3: TBCDField;
    spWeekPlanOplatPlanD4: TBCDField;
    spWeekPlanOplatFactD4: TBCDField;
    spWeekPlanOplatDiffD4: TBCDField;
    spWeekPlanOplatPlanD5: TBCDField;
    spWeekPlanOplatFactD5: TBCDField;
    spWeekPlanOplatDiffD5: TBCDField;
    spWeekPlanOplatPlanD6: TBCDField;
    spWeekPlanOplatFactD6: TBCDField;
    spWeekPlanOplatDiffD6: TBCDField;
    spWeekPlanOplatPlanD7: TBCDField;
    spWeekPlanOplatFactD7: TBCDField;
    spWeekPlanOplatDiffD7: TBCDField;
    spWeekPlanOplatPlanAll: TBCDField;
    spWeekPlanOplatFactAll: TBCDField;
    spWeekPlanOplatDiffAll: TBCDField;
    dsWeekPlanOplat: TDataSource;
    frxDBdsWeekPlanOplat: TfrxDBDataset;
    spWeekPlanOplatGroupNo: TSmallintField;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
     CurrentDateBegin, CurrentDateEnd : TDateTime;

    { Public declarations }
  end;

var
  fmReport1: TfmReport1;

procedure ReportKoreshokStat(No : Byte);
procedure WeekPlanOplat;

implementation

uses Data, GetDate0,  SelectGroupSotrud0, SelTip;

{$R *.DFM}

procedure WeekPlanOplat;
var
 Period:TPeriodDate;
 Buhs, Groups : string;
begin
 Period:=ZapDate(1);
 if Period[1] = 0 then Exit;

 Buhs := SelectTip(True);
 if Buhs = '' then Exit;

 if (data.GroupNo <> 0) and (Trim(data.UsersGroups) = '') then
   begin
    Groups := '(' + IntToStr(data.GroupNo)+')';
   end
   else
   begin
    Groups := SelectGroupSotrud;
    if Groups = '' then Exit;
   end;


 fmReport1 := TfmReport1.Create(Application);
 with fmReport1 do
   begin
     try
       CurrentDateBegin := Period[1];
       CurrentDateEnd := Period[2];
       spWeekPlanOplat.ParamByName('@DateNow').AsDate:=Period[1];
       spWeekPlanOplat.ParamByName('@Buhs').AsString:=Buhs;
       spWeekPlanOplat.ParamByName('@Groups').AsString:=Groups;
       spWeekPlanOplat.Open;
       frxReport2.LoadFromFile(PathFR3+'WeekPlanOplat0.fr3');
       frxReport2.ShowReport;
     finally
       spWeekPlanOplat.Close;
       Free;
     end;
   end;
end;



procedure ReportKoreshokStat(No : Byte);
var
 Period:TPeriodDate;
 Filter: string;
begin
 Period:=ZapDate(4);
 if Period[1] = 0 then Exit;
 fmReport1 := TfmReport1.Create(Application);
 with fmReport1 do
   begin
     try
       CurrentDateBegin := Period[1];
       CurrentDateEnd := Period[2];
       spKoreshokReport.ParamByName('@DateBegin').AsDate:=CurrentDateBegin;
       spKoreshokReport.ParamByName('@DateEnd').AsDate:=CurrentDateEnd;
       spKoreshokReport.ParamByName('@TipReport').AsInteger:=No;
       spKoreshokReport.Open;
       if (data.GroupNo <> 0) or (Trim(data.UsersGroups) <> '') then
         begin
           if (Trim(data.UsersGroups) <> '') then
            begin
             Filter:= Trim(data.UsersGroups);
             Filter:= StringReplace(Filter, '(' , ' GroupNo=',[rfReplaceAll]);
             Filter:= StringReplace(Filter, ',' , ' or GroupNo=',[rfReplaceAll]);
             Filter:= StringReplace(Filter, ')' , ' or GroupNo=',[rfReplaceAll])+ IntToStr(data.GroupNo);
            end
           else
             Filter:= ' GroupNo = '+ IntToStr(data.GroupNo);
   //        ShowMessage(Filter);
           spKoreshokReport.Filter := Filter;
           spKoreshokReport.Filtered := True;
         end;
       case No of
          1: frxReport1.LoadFromFile(PathFR3+'StatisticKoreshok2.fr3');
          2: frxReport1.LoadFromFile(PathFR3+'StatisticKoreshok3.fr3');
       end;
       frxReport1.ShowReport;
     finally
       spKoreshokReport.Close;
       Free;
     end;
   end;
end;


procedure TfmReport1.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName = 'RepTitle' then
 begin
  ParValue := 'Общая статистика по группам сотрудников о состоянии выданных корешков на оплату за ';
  if CurrentDateBegin = CurrentDateEnd
     then
       ParValue :=  ParValue + DateToStr(CurrentDateEnd)
     else
       ParValue :=  ParValue + 'период с '+ DateToStr(CurrentDateBegin)+ ' по '+ DateToStr(CurrentDateEnd);
 end;
end;

procedure TfmReport1.frxReport2GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName = 'RepTitle' then
 begin
  Value := 'Отчет по поступлению средств по группам сотрудников на '+DateToStr(CurrentDateBegin);
 end;

end;

end.
