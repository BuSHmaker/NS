program ptp;

uses
  Forms,
  SysUtils,
  Windows,
  main in 'main.pas' {fmMain},
  data_tp in 'data_tp.pas' {DataProject: TDataModule},
  TypePopulatedPoint in 'TypePopulatedPoint.pas' {fmTypePopulatedPoint},
  EditTypePopulatedPoint in 'EditTypePopulatedPoint.pas' {fmEditTypePopulatedPoint},
  IUtils in 'IUtils.pas',
  state in 'state.pas' {fmState},
  editstate in 'editstate.pas' {fmEditState},
  editregion in 'editregion.pas' {fmEditRegion},
  region in 'region.pas' {fmRegion},
  TypeTradePoint in 'TypeTradePoint.pas' {fmTypeTradePoint},
  EditTypeTradePoint in 'EditTypeTradePoint.pas' {fmEditTypeTradePoint},
  EditJobTitle in 'EditJobTitle.pas' {fmEditJobTitle},
  JobTitle in 'JobTitle.pas' {fmJobTitle},
  EditTradeRegion in 'EditTradeRegion.pas' {fmEditTradeRegion},
  TradeRegion in 'TradeRegion.pas' {fmTradeRegion},
  EditPlanCategory in 'EditPlanCategory.pas' {fmEditPlanCategory},
  PlanCategory in 'PlanCategory.pas' {fmPlanCategory},
  GroupEmployee in 'GroupEmployee.pas' {fmGroupEmployee},
  EditGroupEmployee in 'EditGroupEmployee.pas' {fmEditGroupEmployee},
  employee in 'employee.pas' {fmEmployee},
  EditEmployee in 'EditEmployee.pas' {fmEditEmployee},
  EditDayOfWeek in 'EditDayOfWeek.pas' {fmEditDayOfWeek},
  DayOfWeek in 'DayOfWeek.pas' {fmDayOfWeek},
  EditPopulatedPoint in 'EditPopulatedPoint.pas' {fmEditPopulatedPoint},
  PopulatedPoint in 'PopulatedPoint.pas' {fmPopulatedPoint},
  TradePoint in 'TradePoint.pas' {fmTradePoint},
  EditTradePoint in 'EditTradePoint.pas' {fmEditTradePoint},
  EditUser0 in 'EditUser0.pas' {fmEditUser},
  users in 'users.pas' {fmUsers},
  SetupMenu0 in 'SetupMenu0.pas' {fmSetupMenu},
  CopyMenu0 in 'CopyMenu0.pas' {fmCopyMenu},
  Password in 'Password.pas' {fmPassword},
  logTable in 'logTable.pas' {fmLog},
  EditTimetableOfDelivery in 'EditTimetableOfDelivery.pas' {fmEditTimetableOfDelivery},
  SearchTP in 'SearchTP.pas' {fmSearchTP},
  GroupDistribution in 'GroupDistribution.pas' {fmGroupDistribution},
  EditGroupDistribution in 'EditGroupDistribution.pas' {fmEditGroupDistribution},
  PlanCategoryGroupDistribution in 'PlanCategoryGroupDistribution.pas' {fmPlanCategoryGroupDistribution},
  ScheduleOfVisits in 'ScheduleOfVisits.pas' {fmScheduleOfVisits},
  editScheduleOfVisits in 'editScheduleOfVisits.pas' {fmEditScheduleOfVisits},
  ScheduleOfVisitsDetail in 'ScheduleOfVisitsDetail.pas' {fmScheduleOfVisitsDetail},
  Editscheduleofvisitsdetail in 'EditScheduleofvisitsdetail.pas' {fmEditScheduleofvisitsdetail},
  EditPlanScheduleOfVisits in 'EditPlanScheduleOfVisits.pas' {fmEditPlanScheduleOfVisits},
  PlanScheduleOfVisits in 'PlanScheduleOfVisits.pas' {fmPlanScheduleOfVisits},
  PlanScheduleOfVisitsDetail in 'Planscheduleofvisitsdetail.pas' {fmPlanScheduleOfVisitsDetail},
  EditPlanScheduleOfVisitsDetail in 'editPlanScheduleofvisitsdetail.pas' {fmEditPlanScheduleofvisitsdetail},
  Periodday in 'Periodday.pas' {fmPeriodDay},
  SaleChannel in 'SaleChannel.pas' {fmSaleChannel},
  EditSaleChannel in 'EditSaleChannel.pas' {fmEditSaleChannel};

{$R *.res}
var
 RetPassword:TRetPassword;
 PathTmp, FileLog:string;
 PTemp:PChar;
 F: Text;
begin

  PathTmp:='';

  GetMem(PTemp,MAX_PATH);
  try
  GetEnvironmentVariable('TEMP',PTemp,MAX_PATH);
  PathTmp:=PTemp;
  finally
  FreeMem(PTemp);
  end;

  PathTmp:=PathTmp+'\'+Copy(ExtractFileName(ParamStr(0)),1,Pos('.',ExtractFileName(ParamStr(0)))-1)+FormatDateTime('yyyymmddhhnnss',Now());

  SysUtils.ShortDateFormat:='dd.mm.yyyy';
  Application.Initialize;
  Application.Title := 'План по торговым точкам';
  RetPassword:=GetPassword();

   Application.CreateForm(TfmMain, fmMain);
  Application.CreateForm(TDataProject, DataProject);
  if RetPassword.CodeAccess=0 then
   begin
    Application.Terminate;
    Halt(1);
   end;

  try
  CreateDir(PathTmp);
  except on E: Exception do
   begin
    FileLog := ExtractFilePath(ParamStr(0))+'error.log';
    AssignFile(F,FileLog);
    if FileExists(FileLog) then Reset(F) else ReWrite(F);
    Writeln(F,DateTimeToStr(now())+'; Path:'+PathTmp+'; '+E.Message);
    PathTmp:='';
    CloseFile(F);
   end;
  end;


//  DataProject.Session.PrivateDir:=PathTmp;
  DataProject.Database.Session.PrivateDir:=PathTmp;
  data_tp.CodeAccess :=RetPassword.CodeAccess;
  data_tp.UserNo :=RetPassword.UserNo;
  data_tp.EmployeeGroups :=RetPassword.EmployeeGroups;
  data_tp.UserName :=RetPassword.UserName;
  data_tp.ProgrammID :=RetPassword.ProgrammID;
  Application.Run;
  RemoveDir(PathTmp);


end.
