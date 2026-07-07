unit main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, data_tp, ComCtrls,TeEngine,
  Series, ExtCtrls, TeeProcs, Chart, DbChart
  ;

type
  TfmMain = class(TForm)
    mmMenu: TMainMenu;
    References: TMenuItem;
    TypeTradepoint: TMenuItem;
    PopulatedPointList: TMenuItem;
    WeekDays: TMenuItem;
    PlanCategory: TMenuItem;
    TerritorialFission: TMenuItem;
    TerritorialFissiondd: TMenuItem;
    ActionList1: TActionList;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    topTradePoint: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    aPlanCategory: TAction;
    aWeekDays: TAction;
    aState: TAction;
    aRegion: TAction;
    aPopulatedPoint: TAction;
    aTradePointList: TAction;
    aTypeTradePoint: TAction;
    aTimetableOfDelivery: TAction;
    aTradeRegion: TAction;
    aListEmployee: TAction;
    aGroupEmployee: TAction;
    aJobTitle: TAction;
    aExit: TAction;
    N1: TMenuItem;
    StatusBar1: TStatusBar;
    aTypePopulatedPoint: TAction;
    N5: TMenuItem;
    DBChart1: TDBChart;
    Series1: TPieSeries;
    aUsers: TAction;
    N11: TMenuItem;
    aLogTable: TAction;
    N12: TMenuItem;
    aLogTable1: TMenuItem;
    aGroupDistribution: TAction;
    N10: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N15: TMenuItem;
    procedure aExitExecute(Sender: TObject);
    procedure aTypePopulatedPointExecute(Sender: TObject);
    procedure aStateExecute(Sender: TObject);
    procedure aRegionExecute(Sender: TObject);
    procedure aTypeTradePointExecute(Sender: TObject);
    procedure aJobTitleExecute(Sender: TObject);
    procedure aTradeRegionExecute(Sender: TObject);
    procedure aPlanCategoryExecute(Sender: TObject);
    procedure aGroupEmployeeExecute(Sender: TObject);
    procedure aListEmployeeExecute(Sender: TObject);
    procedure aWeekDaysExecute(Sender: TObject);
    procedure aPopulatedPointExecute(Sender: TObject);
    procedure aTradePointListExecute(Sender: TObject);
    procedure aUsersExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure aLogTableExecute(Sender: TObject);
    procedure aGroupDistributionExecute(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
  private
      procedure ReadMenuForUser(MI:TMenuItem);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMain: TfmMain;

implementation
 uses State,TypePopulatedPoint,region, TypeTradePoint, JobTitle ,
 TradeRegion, PlanCategory, GroupEmployee,Employee,DayOfWeek,
 PopulatedPoint,TradePoint,Users, logTable,GroupDistribution,ScheduleOfVisits,PlanScheduleOfVisits,SaleChannel ;
{$R *.dfm}

procedure TFmMain.ReadMenuForUser(MI:TMenuItem);
var
 i:integer;
begin
 DataProject.quMenu.ParamByName('UserNo').AsInteger:=data_tp.UserNo;
 DataProject.quMenu.Open;
 for i:=0 to MI.Count-1 do
  begin
   if DataProject.quMenu.Locate('UserNo;ItemName',VarArrayOf([data_tp.UserNo,Trim(MI[i].Name)]),[]) and
      DataProject.quMenuEnabled.AsBoolean then
    begin
     MI[i].Enabled:=True;
     MI[i].Visible:=True;
    end
   else
    begin
     MI[i].Enabled:=False;
     MI[i].Visible:=False;
    end;
   ReadMenuForUser(MI[i]);
  end;
end;


procedure TfmMain.aExitExecute(Sender: TObject);
begin
// DataProject.SaveLog(2,1);
 fmMain.Close;
end;

procedure TfmMain.aTypePopulatedPointExecute(Sender: TObject);
begin
EnterTypePopulatedPoint(False);
end;

procedure TfmMain.aStateExecute(Sender: TObject);
begin
 EnterState(False);
end;

procedure TfmMain.aRegionExecute(Sender: TObject);
begin
  EnterRegion(False);
end;

procedure TfmMain.aTypeTradePointExecute(Sender: TObject);
begin
  EnterTypeTradePoint(False);
end;

procedure TfmMain.aJobTitleExecute(Sender: TObject);
begin
EnterJobTitle(False);
end;

procedure TfmMain.aTradeRegionExecute(Sender: TObject);
begin
   EnterTradeRegion(False);
end;

procedure TfmMain.aPlanCategoryExecute(Sender: TObject);
begin
   EnterPlanCategory(False);
end;

procedure TfmMain.aGroupEmployeeExecute(Sender: TObject);
begin
   EnterGroupEmployee(False);
end;

procedure TfmMain.aListEmployeeExecute(Sender: TObject);
begin
 EnterEmployee(False, '0=0');
end;

procedure TfmMain.aWeekDaysExecute(Sender: TObject);
begin
EnterDayOfWeek(False);
end;

procedure TfmMain.aPopulatedPointExecute(Sender: TObject);
begin
   EnterPopulatedPoint(False);
end;

procedure TfmMain.aTradePointListExecute(Sender: TObject);
begin
 EnterTradePoint(False);
end;

procedure TfmMain.aUsersExecute(Sender: TObject);
begin
EnterUsers(False);
end;


procedure TfmMain.FormShow(Sender: TObject);
begin
 ReadMenuForUser(mmMenu.Items);
 StatusBar1.Panels[0].Text :=  'Пользователь: '+ data_tp.username;
 StatusBar1.Panels[1].Text :=  'Уровень доступа: '+ IntToStr(data_tp.CodeAccess);
 if  data_tp.CodeAccess = 1 then
  StatusBar1.Panels[2].Text :=  data_tp.DBName+' ('+ data_tp.Server+')'
 else
  StatusBar1.Panels[2].Text :=  '';
// DataProject.SaveLog(1,1);
end;

procedure TfmMain.aLogTableExecute(Sender: TObject);
begin
  EnterLog;
end;

procedure TfmMain.aGroupDistributionExecute(Sender: TObject);
begin
   EnterGroupDistribution(False);
end;

procedure TfmMain.N13Click(Sender: TObject);
begin
 EnterScheduleOfVisits(False);
end;

procedure TfmMain.N14Click(Sender: TObject);
begin
 EnterPlanScheduleOfVisits(False);
end;

procedure TfmMain.N15Click(Sender: TObject);
begin
  EnterSaleChannel(False);
end;

end.
