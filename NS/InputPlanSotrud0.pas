unit InputPlanSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBGridEh, StdCtrls,
  Buttons, frxDBSet, frxClass;

type
  TfmInputPlanSotrud = class(TForm)
    Panel1: TPanel;
    spInputPlanSotrud: TStoredProc;
    dsInputPlanSotrud: TDataSource;
    spInputPlanSotrudSotrudName: TStringField;
    spInputPlanSotrudSotrudNo: TSmallintField;
    spInputPlanSotrudSummaPrev: TBCDField;
    spInputPlanSotrudSummaCurr: TBCDField;
    spInputPlanSotrudSummaPlan: TBCDField;
    DBGridEh1: TDBGridEh;
    bbOk: TBitBtn;
    spInputPlanSotrudSummaPrevDay: TBCDField;
    spInputPlanSotrudSummaPrevWeek: TBCDField;
    spInputPlanSotrudSummaCurrWeek: TBCDField;
    spInputPlanSotrudSummaCurrDay: TBCDField;
    spInputPlanSotrudSummaPlanWeek: TBCDField;
    spInputPlanSotrudSummaPlanDay: TBCDField;
    UpdateSQL1: TUpdateSQL;
    quUpdatePlanSotrud: TQuery;
    spInputPlanSotrudGroupNo: TSmallintField;
    bbPrint: TBitBtn;
    frxDBInputPlanSotrud: TfrxDBDataset;
    spInputPlanSotrudPercentOtPlan: TBCDField;
    spInputPlanSotrudSummaNeed: TBCDField;
    frxReport1: TfrxReport;
    procedure spInputPlanSotrudCalcFields(DataSet: TDataSet);
    procedure spInputPlanSotrudSummaPlanChange(Sender: TField);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
   procedure ReCalcDaysOfEnd;
   procedure ReCalcPercentCalc;
  private
    { Private declarations }
    KolDayPrevMonth,KolDayCurrMonth:double;
    DatePlan:TDate;
    DaysToEnd : integer;
    PercentCalc:Currency;
  public
    { Public declarations }
  end;

var
  fmInputPlanSotrud: TfmInputPlanSotrud;
  procedure InputPlanSotrud;
implementation

uses GetMonth0, GetDate0, Utils, SelectGroupSotrud0, data,SelectVidNakl0;

{$R *.DFM}

procedure InputPlanSotrud;
var
 Period:TPeriodDate;
 Year,Month,Day:word;
 GroupSotrud,VidNakl:string;
begin
 Period:=GetMonth;
 if Period[1]=0 then exit;

 GroupSotrud:= GetGroupSotrudDefault;
 if GroupSotrud='' then GroupSotrud:=SelectGroupSotrud;
 if GroupSotrud='' then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmInputPlanSotrud:=TfmInputPlanSotrud.Create(Application);
 try
 with fmInputPlanSotrud do
  begin
   DatePlan:=Period[1];
   ReCalcDaysOfEnd;
   DecodeDate(Period[1],Year,Month,Day);
   fmInputPlanSotrud.Caption:='План на '+format('%s %d',[MonthToString(Month,False),Year]);

   if Month=12 then
    KolDayCurrMonth:=31
   else
    KolDayCurrMonth:=ABS(EncodeDate(Year,Month,1)-EncodeDate(Year,Month+1,1));

   if Month=1 then
    begin
     Month:=12;
     Year:=Year-1;
    end
   else
    begin
     Month:=Month-1;
    end;

   if Month=12 then
    KolDayPrevMonth:=31
   else
    KolDayPrevMonth:=ABS(EncodeDate(Year,Month,1)-EncodeDate(Year,Month+1,1));
   ReCalcPercentCalc;
   //PercentCalc:=(Date()-Period[1]+1)/(Period[2]-Period[1]+1);
   if PercentCalc>1 then PercentCalc:=1.00;
   PercentCalc:=PercentCalc*100;

   spInputPlanSotrud.ParamByName('@DatePlan').AsDate:=Period[1];
   spInputPlanSotrud.ParamByName('@Groups').AsString:=GroupSotrud;
   spInputPlanSotrud.ParamByName('@VidNakl').AsString:=VidNakl;
   spInputPlanSotrud.Open;
   Screen.Cursor:=crDefault;
   fmInputPlanSotrud.ShowModal;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmInputPlanSotrud.spInputPlanSotrud.Close;
 fmInputPlanSotrud.Free;
 end;
end;

procedure TfmInputPlanSotrud.spInputPlanSotrudCalcFields(
  DataSet: TDataSet);
begin
 spInputPlanSotrudSummaPrevWeek.AsCurrency:=spInputPlanSotrudSummaPrev.AsCurrency/4;
 spInputPlanSotrudSummaPrevDay.AsCurrency:=spInputPlanSotrudSummaPrev.AsCurrency/(KolDayPrevMonth-4);

 spInputPlanSotrudSummaCurrWeek.AsCurrency:=spInputPlanSotrudSummaCurr.AsCurrency/4;
 spInputPlanSotrudSummaCurrDay.AsCurrency:=spInputPlanSotrudSummaCurr.AsCurrency/(KolDayCurrMonth-4);

 spInputPlanSotrudSummaPlanWeek.AsCurrency:=spInputPlanSotrudSummaPlan.AsCurrency/4;
 spInputPlanSotrudSummaPlanDay.AsCurrency:=spInputPlanSotrudSummaPlan.AsCurrency/(KolDayCurrMonth-4);

 if spInputPlanSotrudSummaPlan.AsCurrency<>0 then
  spInputPlanSotrudPercentOtPlan.AsCurrency:=(spInputPlanSotrudSummaCurr.AsCurrency/spInputPlanSotrudSummaPlan.AsCurrency)*100
 else
 spInputPlanSotrudPercentOtPlan.AsCurrency:=0;

 //spInputPlanSotrudSummaNeed.AsCurrency:=spInputPlanSotrudSummaPlan.AsCurrency*(PercentCalc/100);
 ///

    //DaysToEnd:=Trunc((IncMonth(DatePlan,1)-1)-Date());
  if (spInputPlanSotrudSummaCurr.AsCurrency<spInputPlanSotrudSummaPlan.AsCurrency) and (DaysToEnd<>0) then
      spInputPlanSotrudSummaNeed.AsCurrency:=(spInputPlanSotrudSummaPlan.AsCurrency-spInputPlanSotrudSummaCurr.AsCurrency)/DaysToEnd;

end;
procedure TfmInputPlanSotrud.ReCalcDaysOfEnd;
var i : integer;
begin
  if Date()<(IncMonth(DatePlan,1)-1) then
   begin
    DaysToEnd:=0;
    for i:=TRUNC(Date()+1) to TRUNC(IncMonth(DatePlan,1)-1) do
     begin
      if DayOfWeek(i)<>1 then
       INC(DaysToEnd);
     end;
   end;
end;

procedure TfmInputPlanSotrud.ReCalcPercentCalc;
var i, DaysDoCurrentDate, DaysInMonth : integer;
begin
   //PercentCalc:=(Date()-Period[1]+1)/(Period[2]-Period[1]+1);
  PercentCalc:=0;
  if Date()<(IncMonth(DatePlan,1)-1) then
   begin
    DaysDoCurrentDate:=0;
    DaysInMonth := 0;
    for i:=TRUNC(DatePlan) to TRUNC(IncMonth(DatePlan,1)-1) do
     begin
      if DayOfWeek(i)<>1 then
        begin
          if i <= TRUNC(Date()) then Inc(DaysDoCurrentDate);
          INC(DaysInMonth);
        end;
     end;
    if DaysInMonth <> 0 then PercentCalc:= DaysDoCurrentDate/DaysInMonth;
   end;
end;


procedure TfmInputPlanSotrud.spInputPlanSotrudSummaPlanChange(
  Sender: TField);
begin
 quUpdatePlanSotrud.ParamByName('DatePlan').AsDate:=DatePlan;
 quUpdatePlanSotrud.ParamByName('SotrudNo').AsInteger:=spInputPlanSotrudSotrudNo.AsInteger;
 quUpdatePlanSotrud.ParamByName('Summa').AsFloat:=spInputPlanSotrudSummaPlan.AsCurrency;
 quUpdatePlanSotrud.ExecSQL;
end;

procedure TfmInputPlanSotrud.bbPrintClick(Sender: TObject);
begin
 spInputPlanSotrud.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PlanSotrud0.fr3');
 frxReport1.ShowReport;
 finally
 spInputPlanSotrud.EnableControls;
 end;
end;

procedure TfmInputPlanSotrud.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=fmInputPlanSotrud.Caption;

 if ParName='PercentCalc' then
  begin
   ParValue:=PercentCalc;
  end;
end;

end.
