unit data_tp;

interface

uses
  Forms,SysUtils, Classes, ImgList, Controls, IniFiles, DB, DBTables,
  RxQuery,FMTBcd;

type
  TDataProject = class(TDataModule)
    ImageList: TImageList;
    Database: TDatabase;
    quWork: TQuery;
    quTypePopulatedPoint: TRxQuery;
    dsTypePopulatedPoint: TDataSource;
    upTypePopulatedPoint: TUpdateSQL;
    quTypePopulatedPointTypePopulatedPointNo: TSmallintField;
    quTypePopulatedPointTypePopulatedPointName: TStringField;
    ImageListForForms: TImageList;
    quState: TRxQuery;
    dsState: TDataSource;
    upState: TUpdateSQL;
    quStateStateNo: TSmallintField;
    quStateStateName: TStringField;
    quRegion: TRxQuery;
    dsRegion: TDataSource;
    upRegion: TUpdateSQL;
    quRegionRegionNo: TSmallintField;
    quRegionRegionName: TStringField;
    quRegionStateName: TStringField;
    quRegionStateNo: TSmallintField;
    quRegionStateNameLC: TStringField;
    quTypeTradePoint: TRxQuery;
    dsTypeTradePoint: TDataSource;
    upTypeTradePoint: TUpdateSQL;
    quTypeTradePointTypeTradePointNo: TSmallintField;
    quTypeTradePointTypeTradePointName: TStringField;
    quJobTitle: TRxQuery;
    dsJobTitle: TDataSource;
    upJobTitle: TUpdateSQL;
    quJobTitleJobTitleNo: TSmallintField;
    quJobTitleJobTitleName: TStringField;
    quTradeRegion: TRxQuery;
    dsTradeRegion: TDataSource;
    upTradeRegion: TUpdateSQL;
    quTradeRegionTradeRegionNo: TSmallintField;
    quTradeRegionTradeRegionName: TStringField;
    quPlanCategory: TRxQuery;
    dsPlanCategory: TDataSource;
    upPlanCategory: TUpdateSQL;
    quPlanCategoryPlanCategoryNo: TSmallintField;
    quPlanCategoryPlanCategoryName: TStringField;
    quGroupEmployee: TRxQuery;
    dsGroupEmployee: TDataSource;
    upGroupEmployee: TUpdateSQL;
    quEmployee: TRxQuery;
    dsEmployee: TDataSource;
    upEmployee: TUpdateSQL;
    quEmployeeJobTitleLC: TStringField;
    quEmployeeGroupEmployee: TStringField;
    quGroupEmployeeGroupEmployeeNo: TSmallintField;
    quGroupEmployeeGroupEmployeeName: TStringField;
    quGroupEmployeeSupervisoryEmployeeNo: TSmallintField;
    quGroupEmployeeSupervisoryLC: TStringField;
    quSupervisorEmployee: TRxQuery;
    quSupervisorEmployeeEmployeeNo: TIntegerField;
    quSupervisorEmployeeFIO: TStringField;
    quGroupEmployeeFIO: TStringField;
    quEmployeeEmployeeNo: TIntegerField;
    quEmployeeLastName: TStringField;
    quEmployeeFirstName: TStringField;
    quEmployeePatronymicName: TStringField;
    quEmployeeINN: TStringField;
    quEmployeeJobTitleNo: TSmallintField;
    quEmployeeGroupEmployeeNo: TSmallintField;
    quEmployeeNotWork: TBooleanField;
    quEmployeeJobTitleName: TStringField;
    quEmployeeGroupEmployeeName: TStringField;
    quEmployeeFIO: TStringField;
    quDayOfWeek: TRxQuery;
    dsDayOfWeek: TDataSource;
    upDayOfWeek: TUpdateSQL;
    quDayOfWeekDayofWeekNo: TSmallintField;
    quDayOfWeekDayofWeekName: TStringField;
    quDayOfWeekDayofWeekID: TSmallintField;
    quTradePoint: TRxQuery;
    dsTradePoint: TDataSource;
    upTradePoint: TUpdateSQL;
    quTradePointTradePointNo: TSmallintField;
    quTradePointAddress: TStringField;
    quTradePointNote: TStringField;
    quTradePointMainOrganization: TStringField;
    quTradePointPopulatedPointNo: TSmallintField;
    quTradePointTypeTradePointNo: TSmallintField;
    quTradePointTradeRegionNo: TSmallintField;
    quTradePointStartTimeOfWork: TDateTimeField;
    quTradePointEndTimeOfWork: TDateTimeField;
    quTradePointNotWork: TBooleanField;
    quTradePointPopulatedPointName: TStringField;
    quTradePointTypeTradePointName: TStringField;
    quTradePointTradeRegionName: TStringField;
    quPopulatedPoint: TRxQuery;
    dsPopulatedPoint: TDataSource;
    upPopulatedPoint: TUpdateSQL;
    quPopulatedPointPopulatedPointNo: TSmallintField;
    quPopulatedPointPopulatedPointName: TStringField;
    quPopulatedPointTypePopulatedPointNo: TSmallintField;
    quPopulatedPointRegionNo: TSmallintField;
    quPopulatedPointRegionName: TStringField;
    quPopulatedPointStateName: TStringField;
    quPopulatedPointTypePopulatedPointName: TStringField;
    quPopulatedPointTypePopulatedPointLC: TStringField;
    quPopulatedPointRegionLC: TStringField;
    quRegionRegionOfState: TStringField;
    quPopulatedPointLookupName: TStringField;
    quTradePointPopulatedPointNameLC: TStringField;
    quTradePointTypeTradePointNameLC: TStringField;
    quTradePointTradeRegionNameLC: TStringField;
    quTradePointTradePointName: TStringField;
    quTradePointRegionName: TStringField;
    quTradePointStateName: TStringField;
    quUsers: TRxQuery;
    dsUsers: TDataSource;
    upUsers: TUpdateSQL;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassword: TStringField;
    quUsersNotWork: TBooleanField;
    quMenu: TQuery;
    quMenuUserNo: TSmallintField;
    quMenuItemName: TStringField;
    quMenuEnabled: TBooleanField;
    quInsertLog: TQuery;
    quLogTable: TRxQuery;
    dsLogTable: TDataSource;
    quLogTablelogTableNo: TAutoIncField;
    quLogTableUserName: TStringField;
    quLogTableDateTimeInsert: TDateTimeField;
    quLogTablelogActionName: TStringField;
    quLogTablelogObjectName: TStringField;
    quTradePointStartTimeOfBreak: TDateTimeField;
    quTradePointEndTimeOfBreak: TDateTimeField;
    quTradePointGEOwidth: TStringField;
    quTradePointGEOlongitude: TStringField;
    quEmployeeTradePoint: TRxQuery;
    quEmployeeTradePointEmployeeNo: TIntegerField;
    quEmployeeTradePointFIO: TStringField;
    quTimetableOfDelivery: TRxQuery;
    quTimetableOfDeliveryDayofWeekNo: TSmallintField;
    quTimetableOfDeliveryTradePointNo: TSmallintField;
    quTimetableOfDeliveryDayofWeekName: TStringField;
    quTimetableOfDeliveryTimeDelivery: TStringField;
    quLogUser: TRxQuery;
    dsLogUser: TDataSource;
    quLogUserUserNo: TIntegerField;
    quLogUserUserName: TStringField;
    quLogAction: TRxQuery;
    dsLogAction: TDataSource;
    quLogActionlogActionNo: TIntegerField;
    quLogActionlogActionName: TStringField;
    quLogObject: TRxQuery;
    dsLogObject: TDataSource;
    quLogObjectlogObjectNo: TIntegerField;
    quLogObjectlogObjectName: TStringField;
    quGroupDistribution: TRxQuery;
    dsGroupDistribution: TDataSource;
    upGroupDistribution: TUpdateSQL;
    quGroupDistributionGroupDistributionNo: TSmallintField;
    quGroupDistributionGroupDistributionName: TStringField;
    quPlanCategoryGroupDistribution: TRxQuery;
    quPlanCategoryGroupDistributionPlanCategoryNo: TSmallintField;
    quPlanCategoryGroupDistributionPlanCategoryName: TStringField;
    quPlanCategoryGroupDistributionGroupDistributionNo: TSmallintField;
    quPlanCategoryGroupDistributionGroupDistributionName: TStringField;
    dsPlanCategoryGroupDistribution: TDataSource;
    quTradePointPlanCategoryGroupDistribution: TRxQuery;
    quTradePointPlanCategoryGroupDistributionPlanCategoryNo: TSmallintField;
    quTradePointPlanCategoryGroupDistributionPlanCategoryName: TStringField;
    quTradePointPlanCategoryGroupDistributionGroupDistributionNo: TSmallintField;
    quTradePointPlanCategoryGroupDistributionGroupDistributionName: TStringField;
    quTimetableOfDeliveryGroupDistributionNo: TSmallintField;
    quTimetableOfDeliveryGroupDistributionName: TStringField;
    quScheduleOfVisits: TRxQuery;
    dsScheduleOfVisits: TDataSource;
    UpScheduleOfVisits: TUpdateSQL;
    quScheduleOfVisitsScheduleOfVisitsNo: TIntegerField;
    quScheduleOfVisitsDayOfWeekNo: TSmallintField;
    quScheduleOfVisitsEmployeeNo: TIntegerField;
    quScheduleOfVisitsDayofWeekName: TStringField;
    quScheduleOfVisitsFIO: TStringField;
    quScheduleOfVisitsWeekDayLC: TStringField;
    quScheduleOfVisitsEmployeeLC: TStringField;
    quScheduleOfVisitsDetail: TRxQuery;
    dsScheduleOfVisitsDetail: TDataSource;
    upScheduleOfVisitsDetail: TUpdateSQL;
    quScheduleOfVisitsDetailScheduleOfVisitsDetailNo: TIntegerField;
    quScheduleOfVisitsDetailScheduleOfVisitsNo: TIntegerField;
    quScheduleOfVisitsDetailTimeSchedule: TDateTimeField;
    quScheduleOfVisitsDetailTradePointNo: TSmallintField;
    quScheduleOfVisitsDetailDayOfWeekNo: TSmallintField;
    quScheduleOfVisitsDetailEmployeeNo: TIntegerField;
    quScheduleOfVisitsDetailDayofWeekName: TStringField;
    quScheduleOfVisitsDetailFIO: TStringField;
    quScheduleOfVisitsDetailTPName: TStringField;
    quScheduleOfVisitsDetailTradePointName: TStringField;
    quScheduleOfVisitsDetailTimeOnly: TStringField;
    quScheduleOfVisitsDetailAddress: TStringField;
    quPlanScheduleOfVisits: TRxQuery;
    dsPlanScheduleOfVisits: TDataSource;
    upPlanScheduleOfVisits: TUpdateSQL;
    quPlanScheduleOfVisitsPlanScheduleOfVisitsNo: TIntegerField;
    quPlanScheduleOfVisitsMonthNo: TSmallintField;
    quPlanScheduleOfVisitsYearNo: TSmallintField;
    quPlanScheduleOfVisitsEmployeeNo: TIntegerField;
    quPlanScheduleOfVisitsFIO: TStringField;
    quPlanScheduleOfVisitsTPMonthName: TStringField;
    quMonth: TQuery;
    quMonthTPMonthNo: TSmallintField;
    quMonthTPMonthName: TStringField;
    quPlanScheduleOfVisitsMonthLC: TStringField;
    quPlanScheduleOfVisitsEmployeeLC: TStringField;
    quPlanScheduleOfVisitsDetail: TRxQuery;
    dsPlanScheduleOfVisitsDetail: TDataSource;
    upPlanScheduleOfVisitsDetail: TUpdateSQL;
    quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo: TIntegerField;
    quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsNo: TIntegerField;
    quPlanScheduleOfVisitsDetailPlanTimeSchedule: TDateTimeField;
    quPlanScheduleOfVisitsDetailTradePointNo: TSmallintField;
    quPlanScheduleOfVisitsDetailPlanDayNo: TSmallintField;
    spFillMonthScheduleEmployee: TStoredProc;
    quPlanScheduleOfVisitsDetailTradePointName: TStringField;
    quUsersEmployeeGroups: TStringField;
    upMonthScheduleEmployee: TUpdateSQL;
    quPlanScheduleOfVisitsDetailMonthNo: TSmallintField;
    quPlanScheduleOfVisitsDetailYearNo: TSmallintField;
    quPlanScheduleOfVisitsDetailFIO: TStringField;
    quPlanScheduleOfVisitsDetailPlanTime: TStringField;
    quPlanScheduleOfVisitsDetailPlanDate: TStringField;
    quPlanScheduleOfVisitsDetailTPMonthName: TStringField;
    quSaleChannel: TRxQuery;
    dsSaleChannel: TDataSource;
    upSaleChannel: TUpdateSQL;
    quSaleChannelSaleChannelNo: TSmallintField;
    quSaleChannelSaleChannelName: TStringField;
    quTradePointSaleChannelNo: TSmallintField;
    quTradePointSaleChannelNameLC: TStringField;
    quPlanScheduleOfVisitsDatePlan: TDateTimeField;
    quTradePointSektor: TStringField;

    procedure DatabaseBeforeConnect(Sender: TObject);
    procedure quTypePopulatedPointBeforeDelete(DataSet: TDataSet);
    procedure quTypePopulatedPointBeforePost(DataSet: TDataSet);
    procedure quStateBeforeDelete(DataSet: TDataSet);
    procedure quStateBeforePost(DataSet: TDataSet);
    procedure quRegionBeforeDelete(DataSet: TDataSet);
    procedure quRegionBeforePost(DataSet: TDataSet);
    procedure quTypeTradePointBeforeDelete(DataSet: TDataSet);
    procedure quTypeTradePointBeforePost(DataSet: TDataSet);
    procedure quJobTitleBeforeDelete(DataSet: TDataSet);
    procedure quJobTitleBeforePost(DataSet: TDataSet);
    procedure quTradeRegionBeforeDelete(DataSet: TDataSet);
    procedure quTradeRegionBeforePost(DataSet: TDataSet);
    procedure quPlanCategoryBeforeDelete(DataSet: TDataSet);
    procedure quPlanCategoryBeforePost(DataSet: TDataSet);
    procedure quRegionNewRecord(DataSet: TDataSet);
    procedure quGroupEmployeeBeforeDelete(DataSet: TDataSet);
    procedure quGroupEmployeeBeforePost(DataSet: TDataSet);
    procedure quEmployeeBeforeDelete(DataSet: TDataSet);
    procedure quEmployeeBeforePost(DataSet: TDataSet);
    procedure quEmployeeNewRecord(DataSet: TDataSet);
    procedure quDayOfWeekBeforeDelete(DataSet: TDataSet);
    procedure quDayOfWeekBeforePost(DataSet: TDataSet);
    procedure quTradePointBeforeDelete(DataSet: TDataSet);
    procedure quTradePointBeforePost(DataSet: TDataSet);
    procedure quTradePointNewRecord(DataSet: TDataSet);
    procedure quPopulatedPointBeforeDelete(DataSet: TDataSet);
    procedure quPopulatedPointBeforePost(DataSet: TDataSet);
    procedure quUsersBeforeDelete(DataSet: TDataSet);
    procedure quUsersBeforePost(DataSet: TDataSet);
    procedure quUsersNewRecord(DataSet: TDataSet);
    procedure SaveLog(ActionNo: integer; ObjectNo : integer);
    procedure DataModuleCreate(Sender: TObject);
    procedure quGroupDistributionBeforeDelete(DataSet: TDataSet);
    procedure quGroupDistributionBeforePost(DataSet: TDataSet);
    procedure quScheduleOfVisitsBeforeDelete(DataSet: TDataSet);
    procedure quScheduleOfVisitsBeforePost(DataSet: TDataSet);
    procedure quScheduleOfVisitsDetailBeforeDelete(DataSet: TDataSet);
    procedure quScheduleOfVisitsDetailBeforePost(DataSet: TDataSet);
    procedure quScheduleOfVisitsDetailNewRecord(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsBeforeDelete(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsBeforePost(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsNewRecord(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsDetailBeforeDelete(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsDetailBeforePost(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsDetailNewRecord(DataSet: TDataSet);
    procedure quSaleChannelBeforeDelete(DataSet: TDataSet);
    procedure quSaleChannelBeforePost(DataSet: TDataSet);
    procedure quScheduleOfVisitsBeforeOpen(DataSet: TDataSet);
    procedure quPlanScheduleOfVisitsBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
     logFlag : Boolean;
     PrivateDir : string;
    { Public declarations }
  end;

var
  DataProject: TDataProject;

  CodeAccess, UserNo :integer;
  PrivateDir , UserName,EmployeeGroups : string;
  ProgrammID: smallint;
  Server,DBName: string;

  function GetGP():PChar; stdcall; external 'NSDLL';
  function GetGL():Pchar; stdcall; external 'NSDLL';

 // function Coder(Value:string):string;
implementation

{$R *.dfm}

procedure TDataProject.DatabaseBeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 with Database do
  begin

    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    if Params.IndexOfName('USER NAME') <> -1 then Params.Delete(Params.IndexOfName('USER NAME'));
    if Params.IndexOfName('PASSWORD') <> -1 then Params.Delete(Params.IndexOfName('PASSWORD'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server_tp','XEON2');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','AliasName_tp','ptp');
    Params.Add('USER NAME='+GetGL);
    Params.Add('PASSWORD=' +GetGP);
    DBName:= Ini.ReadString('Options','AliasName_tp','ptp');
    Server:=       Ini.ReadString('Options','Server_tp','XEON2');
  end;
 ini.Free;
end;
procedure TDataProject.SaveLog(ActionNo: integer; ObjectNo : integer);
begin
if logFlag then
  begin
    quInsertLog.Close;
    quInsertLog.ParamByName('UserNo').AsInteger:=data_tp.UserNo;
    quInsertLog.ParamByName('logActionNo').AsInteger:=ActionNo;
    quInsertLog.ParamByName('logObjectNo').AsInteger:=ObjectNo;
    quInsertLog.ExecSQL;
  end;
end;

{function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
  Result:=Result+Chr(Ord(Value[i]) xor $A5);
end; }

procedure TDataProject.quPopulatedPointBeforeDelete(DataSet: TDataSet);
begin
  upPopulatedPoint.Apply(ukDelete);
  SaveLog(5,7);
end;

procedure TDataProject.quPopulatedPointBeforePost(DataSet: TDataSet);
begin
 if quPopulatedPoint.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PopulatedPointNo) PopulatedPointNo from PopulatedPoint');
   quWork.Open;
   quPopulatedPointPopulatedPointNo.AsInteger:=quWork.FieldByName('PopulatedPointNo').AsInteger+1;
   quWork.Close;
   upPopulatedPoint.Apply(ukInsert);
   SaveLog(4,7);
  end
 else
  begin
    upPopulatedPoint.Apply(ukModify);
    SaveLog(3,7);
  end
end;


procedure TDataProject.quTypePopulatedPointBeforeDelete(DataSet: TDataSet);
begin
 upTypePopulatedPoint.Apply(ukDelete);
 SaveLog(5,13);
end;

procedure TDataProject.quTypePopulatedPointBeforePost(DataSet: TDataSet);
begin
 if quTypePopulatedPoint.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TypePopulatedPointNo) TypePopulatedPointNo from TypePopulatedPoint');
   quWork.Open;
   quTypePopulatedPointTypePopulatedPointNo.AsInteger:=quWork.FieldByName('TypePopulatedPointNo').AsInteger+1;
   quWork.Close;
   upTypePopulatedPoint.Apply(ukInsert);
   SaveLog(4,13);
  end
 else
  begin
    upTypePopulatedPoint.Apply(ukModify);
    SaveLog(3,13);
  end;
end;

procedure TDataProject.quStateBeforeDelete(DataSet: TDataSet);
begin
  upState.Apply(ukDelete);
  SaveLog(5,9);
end;

procedure TDataProject.quStateBeforePost(DataSet: TDataSet);
begin
 if quState.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(StateNo) StateNo from State');
   quWork.Open;
   quStateStateNo.AsInteger:=quWork.FieldByName('StateNo').AsInteger+1;
   quWork.Close;
   upState.Apply(ukInsert);
   SaveLog(4,9);
  end
 else
  begin
    upState.Apply(ukModify);
    SaveLog(3,9);
  end;
end;

procedure TDataProject.quRegionBeforeDelete(DataSet: TDataSet);
begin
   upRegion.Apply(ukDelete);
   SaveLog(5,8);
end;

procedure TDataProject.quRegionBeforePost(DataSet: TDataSet);
begin
 if quRegion.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(RegionNo) RegionNo from Region');
   quWork.Open;
   quRegionRegionNo.AsInteger:=quWork.FieldByName('RegionNo').AsInteger+1;
   quWork.Close;
   upRegion.Apply(ukInsert);
   SaveLog(4,8);
  end
 else
  begin
    upRegion.Apply(ukModify);
    SaveLog(3,8);
  end;
end;

procedure TDataProject.quTypeTradePointBeforeDelete(DataSet: TDataSet);
begin
   upTypeTradePoint.Apply(ukDelete);
   SaveLog(5,12);
end;

procedure TDataProject.quTypeTradePointBeforePost(DataSet: TDataSet);
begin
 if quTypeTradePoint.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TypeTradePointNo) TypeTradePointNo from TypeTradePoint');
   quWork.Open;
   quTypeTradePointTypeTradePointNo.AsInteger:=quWork.FieldByName('TypeTradePointNo').AsInteger+1;
   quWork.Close;
   upTypeTradePoint.Apply(ukInsert);
   SaveLog(4,12);
  end
 else
  begin
   upTypeTradePoint.Apply(ukModify);
   SaveLog(3,12);
  end;
end;

procedure TDataProject.quJobTitleBeforeDelete(DataSet: TDataSet);
begin
    upJobTitle.Apply(ukDelete);
    SaveLog(5,5);
end;

procedure TDataProject.quJobTitleBeforePost(DataSet: TDataSet);
begin
 if quJobTitle.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(JobTitleNo) JobTitleNo from JobTitle');
   quWork.Open;
   quJobTitleJobTitleNo.AsInteger:=quWork.FieldByName('JobTitleNo').AsInteger+1;
   quWork.Close;
   upJobTitle.Apply(ukInsert);
   SaveLog(4,5);
  end
 else
  begin
    upJobTitle.Apply(ukModify);
    SaveLog(3,5);
  end;
end;

procedure TDataProject.quTradeRegionBeforeDelete(DataSet: TDataSet);
begin
  upTradeRegion.Apply(ukDelete);
  SaveLog(5,11);
end;

procedure TDataProject.quTradeRegionBeforePost(DataSet: TDataSet);
begin
 if quTradeRegion.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TradeRegionNo) TradeRegionNo from TradeRegion');
   quWork.Open;
   quTradeRegionTradeRegionNo.AsInteger:=quWork.FieldByName('TradeRegionNo').AsInteger+1;
   quWork.Close;
   upTradeRegion.Apply(ukInsert);
   SaveLog(4,11);
  end
 else
  begin
    upTradeRegion.Apply(ukModify);
    SaveLog(3,11);
  end;
end;

procedure TDataProject.quPlanCategoryBeforeDelete(DataSet: TDataSet);
begin
  upPlanCategory.Apply(ukDelete);
  SaveLog(5,6);
end;

procedure TDataProject.quPlanCategoryBeforePost(DataSet: TDataSet);
begin
 if quPlanCategory.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlanCategoryNo) PlanCategoryNo from PlanCategory');
   quWork.Open;
   quPlanCategoryPlanCategoryNo.AsInteger:=quWork.FieldByName('PlanCategoryNo').AsInteger+1;
   quWork.Close;
   upPlanCategory.Apply(ukInsert);
   SaveLog(4,6);
  end
 else
  begin
    upPlanCategory.Apply(ukModify);
    SaveLog(3,6);
  end;
end;

procedure TDataProject.quRegionNewRecord(DataSet: TDataSet);
begin
quRegionStateNo.AsInteger := 1;
end;

procedure TDataProject.quGroupEmployeeBeforeDelete(DataSet: TDataSet);
begin
  upGroupEmployee.Apply(ukDelete);
  SaveLog(5,4);
end;

procedure TDataProject.quGroupEmployeeBeforePost(DataSet: TDataSet);
begin
 if quGroupEmployee.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(GroupEmployeeNo) GroupEmployeeNo from GroupEmployee');
   quWork.Open;
   quGroupEmployeeGroupEmployeeNo.AsInteger:=quWork.FieldByName('GroupEmployeeNo').AsInteger+1;
   quWork.Close;
   upGroupEmployee.Apply(ukInsert);
   SaveLog(4,4);
  end
 else
  begin
   upGroupEmployee.Apply(ukModify);
   SaveLog(3,4);
  end;
end;

procedure TDataProject.quEmployeeBeforeDelete(DataSet: TDataSet);
begin
  upEmployee.Apply(ukDelete);
  SaveLog(5,3);
end;

procedure TDataProject.quEmployeeBeforePost(DataSet: TDataSet);
begin
 if quEmployee.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(EmployeeNo) EmployeeNo from Employee');
   quWork.Open;
   quEmployeeEmployeeNo.AsInteger:=quWork.FieldByName('EmployeeNo').AsInteger+1;
   quWork.Close;
   upEmployee.Apply(ukInsert);
   SaveLog(4,3);
  end
 else
  begin
   upEmployee.Apply(ukModify);
   SaveLog(4,3);
  end;
end;

procedure TDataProject.quEmployeeNewRecord(DataSet: TDataSet);
begin
 quEmployeeJobTitleNo.AsInteger :=   1;
 quEmployeeGroupEmployeeNo.AsInteger := 1;
 quEmployeeNotWork.AsBoolean := False;
end;

procedure TDataProject.quDayOfWeekBeforeDelete(DataSet: TDataSet);
begin
  upDayOfWeek.Apply(ukDelete);
  SaveLog(5,2);
end;

procedure TDataProject.quDayOfWeekBeforePost(DataSet: TDataSet);
begin
 if quDayOfWeek.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DayOfWeekNo) DayOfWeekNo from DayOfWeek');
   quWork.Open;
   quDayOfWeekDayOfWeekNo.AsInteger:=quWork.FieldByName('DayOfWeekNo').AsInteger+1;
   quWork.Close;
   upDayOfWeek.Apply(ukInsert);
   SaveLog(4,2);
  end
 else
  begin
   upDayOfWeek.Apply(ukModify);
   SaveLog(3,2);
  end;
end;

procedure TDataProject.quTradePointBeforeDelete(DataSet: TDataSet);
begin
  upTradePoint.Apply(ukDelete);
  SaveLog(5,10);
end;

procedure TDataProject.quTradePointBeforePost(DataSet: TDataSet);
begin
 if quTradePoint.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TradePointNo) TradePointNo from TradePoint');
   quWork.Open;
   quTradePointTradePointNo.AsInteger:=quWork.FieldByName('TradePointNo').AsInteger+1;
   quWork.Close;
   upTradePoint.Apply(ukInsert);
   SaveLog(4,10);
  end
 else
  begin
   upTradePoint.Apply(ukModify);
   SaveLog(3,10);
  end;
end;

procedure TDataProject.quTradePointNewRecord(DataSet: TDataSet);
begin
 quTradePointNotWork.AsBoolean := False;
end;

procedure TDataProject.quUsersBeforeDelete(DataSet: TDataSet);
begin
  upUsers.Apply(ukDelete);
  SaveLog(5,14);
end;

procedure TDataProject.quUsersBeforePost(DataSet: TDataSet);
begin
  if quUsers.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(UserNo) UserNo from Users');
   quWork.Open;
   quUsersUserNo.AsInteger:=quWork.FieldByName('UserNo').AsInteger+1;
   quWork.Close;
   upUsers.Apply(ukInsert);
   SaveLog(4,14);
  end
 else
  begin
    upUsers.Apply(ukModify);
    SaveLog(3,14);
  end;
end;

procedure TDataProject.quUsersNewRecord(DataSet: TDataSet);
begin
 quUsersCodeAccess.AsInteger := 3;
 quUsersNotWork.AsBoolean := False;
 quUsersEmployeeGroups.AsString:='';
end;

procedure TDataProject.DataModuleCreate(Sender: TObject);
begin
   logFlag := True;
//   Session.PrivateDir:=PrivateDir;
//   TP_Session.PrivateDir:=PrivateDir;
end;

procedure TDataProject.quGroupDistributionBeforeDelete(DataSet: TDataSet);
begin
  upGroupDistribution.Apply(ukDelete);
  SaveLog(5,15);
end;

procedure TDataProject.quGroupDistributionBeforePost(DataSet: TDataSet);
begin
 if quGroupDistribution.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(GroupDistributionNo) GroupDistributionNo from GroupDistribution');
   quWork.Open;
   quGroupDistributionGroupDistributionNo.AsInteger:=quWork.FieldByName('GroupDistributionNo').AsInteger+1;
   quWork.Close;
   upGroupDistribution.Apply(ukInsert);
   SaveLog(4,15);
  end
 else
  begin
    upGroupDistribution.Apply(ukModify);
    SaveLog(3,15);
  end;
end;

procedure TDataProject.quScheduleOfVisitsBeforeDelete(DataSet: TDataSet);
begin
  UpScheduleOfVisits.Apply(ukDelete);
  SaveLog(5,3);
end;

procedure TDataProject.quScheduleOfVisitsBeforePost(DataSet: TDataSet);
begin
 if quScheduleOfVisits.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ScheduleOfVisitsNo) ScheduleOfVisitsNo from ScheduleOfVisits ');
   quWork.Open;
   quScheduleOfVisitsScheduleOfVisitsNo.AsInteger:=quWork.FieldByName('ScheduleOfVisitsNo').AsInteger+1;
   quWork.Close;
   UpScheduleOfVisits.Apply(ukInsert);
   SaveLog(4,3);
  end
 else
  begin
   UpScheduleOfVisits.Apply(ukModify);
   SaveLog(4,3);
  end;
end;

procedure TDataProject.quScheduleOfVisitsDetailBeforeDelete(
  DataSet: TDataSet);
begin
  upScheduleOfVisitsDetail.Apply(ukDelete);
  SaveLog(5,3);
end;

procedure TDataProject.quScheduleOfVisitsDetailBeforePost(
  DataSet: TDataSet);
begin
if quScheduleOfVisitsDetail.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ScheduleOfVisitsDetailNo) ScheduleOfVisitsDetailNo from ScheduleOfVisitsDetail ');
   quWork.Open;
   quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger:=quWork.FieldByName('ScheduleOfVisitsDetailNo').AsInteger+1;
   quWork.Close;
   upScheduleOfVisitsDetail.Apply(ukInsert);
   SaveLog(4,3);
  end
 else
  begin
   upScheduleOfVisitsDetail.Apply(ukModify);
   SaveLog(4,3);
  end;
end;

procedure TDataProject.quScheduleOfVisitsDetailNewRecord(
  DataSet: TDataSet);
begin
 quScheduleOfVisitsDetailScheduleOfVisitsNo.AsInteger := quScheduleOfVisitsScheduleOfVisitsNo.AsInteger;
end;

procedure TDataProject.quPlanScheduleOfVisitsBeforeDelete(
  DataSet: TDataSet);
begin
  upPlanScheduleOfVisits.Apply(ukDelete);
  SaveLog(5,3);
end;

procedure TDataProject.quPlanScheduleOfVisitsBeforePost(DataSet: TDataSet);
begin
 if quPlanScheduleOfVisits.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlanScheduleOfVisitsNo) PlanScheduleOfVisitsNo from PlanScheduleOfVisits ');
   quWork.Open;
   quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger:=quWork.FieldByName('PlanScheduleOfVisitsNo').AsInteger+1;
   quWork.Close;
   upPlanScheduleOfVisits.Apply(ukInsert);
   SaveLog(4,3);
  end
 else
  begin
   upPlanScheduleOfVisits.Apply(ukModify);
   SaveLog(4,3);
  end;
end;

procedure TDataProject.quPlanScheduleOfVisitsNewRecord(DataSet: TDataSet);
begin
quPlanScheduleOfVisitsYearNo.AsInteger := 2015;
end;

procedure TDataProject.quPlanScheduleOfVisitsDetailBeforeDelete(
  DataSet: TDataSet);
begin
    upPlanScheduleOfVisitsDetail.Apply(ukDelete);
  SaveLog(5,3);
end;

procedure TDataProject.quPlanScheduleOfVisitsDetailBeforePost(
  DataSet: TDataSet);
begin
if quPlanScheduleOfVisitsDetail.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlanScheduleOfVisitsDetailNo) PlanScheduleOfVisitsDetailNo from PlanScheduleOfVisitsDetail ');
   quWork.Open;
   quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger:=quWork.FieldByName('PlanScheduleOfVisitsDetailNo').AsInteger+1;
   quWork.Close;
   upPlanScheduleOfVisitsDetail.Apply(ukInsert);
   SaveLog(4,3);
  end
 else
  begin
   upPlanScheduleOfVisitsDetail.Apply(ukModify);
   SaveLog(4,3);
  end;
end;

procedure TDataProject.quPlanScheduleOfVisitsDetailNewRecord(
  DataSet: TDataSet);
begin
 quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsNo.AsInteger := quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;

end;

procedure TDataProject.quSaleChannelBeforeDelete(DataSet: TDataSet);
begin
   upSaleChannel.Apply(ukDelete);
   SaveLog(5,16);
end;

procedure TDataProject.quSaleChannelBeforePost(DataSet: TDataSet);
begin
 if quSaleChannel.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(SaleChannelNo) SaleChannelNo from SaleChannel');
   quWork.Open;
   quSaleChannelSaleChannelNo.AsInteger:=quWork.FieldByName('SaleChannelNo').AsInteger+1;
   quWork.Close;
   upSaleChannel.Apply(ukInsert);
   SaveLog(4,16);
  end
 else
  begin
   upSaleChannel.Apply(ukModify);
   SaveLog(3,16);
  end;

end;

procedure TDataProject.quScheduleOfVisitsBeforeOpen(DataSet: TDataSet);
begin
 if data_tp.EmployeeGroups <> '' then
  quScheduleOfVisits.MacroByName('_Where').AsString := ' e.GroupEmployeeNo in ( '+data_tp.EmployeeGroups+') ';
end;

procedure TDataProject.quPlanScheduleOfVisitsBeforeOpen(DataSet: TDataSet);
begin
 if data_tp.EmployeeGroups <> '' then
  quPlanScheduleOfVisits.MacroByName('_Where').AsString := ' e.GroupEmployeeNo in ( '+data_tp.EmployeeGroups+') ';

end;

end.
