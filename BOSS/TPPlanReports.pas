unit TPPlanReports;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, StdCtrls;

type
  TfmTPPlanReports = class(TForm)
    GroupBox1: TGroupBox;
    spTPPlanCompany: TStoredProc;
    dsTPPlanCompany: TDataSource;
    frxDBTPPlanCompany: TfrxDBDataset;
    spTPPlanCompanyCompanyName: TStringField;
    spTPPlanCompanySummaPlan: TBCDField;
    spTPPlanCompanyKolPlan: TBCDField;
    spTPPlanCompanyKolPosPlan: TIntegerField;
    spTPPlanCompanyKolTradePointPlan: TIntegerField;
    spTPPlanCompanySummaRas: TBCDField;
    spTPPlanCompanyKolRas: TBCDField;
    spTPPlanCompanyKolPosRas: TIntegerField;
    spTPPlanCompanyKolTradePointRas: TIntegerField;
    spTPPlanCompanyPercentSumma: TBCDField;
    spTPPlanCompanyPercentPos: TBCDField;
    spTPPlanCompanyPercentTradePoint: TBCDField;
    frxTPPlanCompany: TfrxReport;
  private
    { Private declarations }

  public
    { Public declarations }
    RepMonth, RepYear,
    RepTitle,NamePoints:string;
  end;

var
  fmTPPlanReports: TfmTPPlanReports;
procedure TPPlanCompany;
implementation

uses data0,GetMonth,SelectPoints0,SelectVidNakl0;

{$R *.dfm}

procedure TPPlanCompany;
var
 MonthDate : TMonthDate;
 Points,VidNakls:string;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;


 Screen.Cursor:=crHourGlass;

  fmTPPlanReports := fmTPPlanReports.Create(Application);
 try
  with fmTPPlanReports do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    RepTitle:='Реестр приходных накладных за '+ RepMonth + ' '+RepYear +' года';


    NamePoints :=  dmDataModule.GetNamePoints(Points);
    frxTPPlanCompany.LoadFromFile(ExtractFilePath(Application.ExeName)+'PTPlanCompany.fr3');
    spTPPlanCompany.ParamByName('@Points').AsString:=Points;
    spTPPlanCompany.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanCompany.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanCompany.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanCompany.Open;

    Screen.Cursor:=crDefault;
    frxTPPlanCompany.ShowReport;
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlanReports.spTPPlanCompany.Close;
 fmTPPlanReports.Free;
 end;
end;

end.
