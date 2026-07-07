program NS_BOSS;

uses
  Forms,
  SysUtils,
  Windows,
  main0 in 'main0.pas' {fmMain},
  Data0 in 'Data0.pas' {dmDataModule: TDataModule},
  SelTip in 'SelTip.pas' {fmSelectTip},
  SelectPoints0 in 'SelectPoints0.pas' {fmSelectPoints},
  Otchets0 in 'Otchets0.pas' {fmOtchets},
  SelectPost0 in 'SelectPost0.pas' {fmSelectPost},
  SelectPeriod0 in 'SelectPeriod0.pas',
  CountOplat0 in 'CountOplat0.pas' {fmCountOplat},
  PrognozOplat0 in 'PrognozOplat0.pas' {fmPrognozOplat},
  GetDateFromPere0 in 'GetDateFromPere0.pas' {fmGetDateFromPere},
  SelNakl0 in 'SelNakl0.pas' {fmSelectNakl},
  Utils in 'Utils.pas',
  SelectItem0 in 'SelectItem0.pas' {fmSelectItem},
  GetSpravka0 in 'GetSpravka0.pas' {fmGetSpravkaNaklR},
  OrdersPrih0 in 'OrdersPrih0.pas' {fmOrdersPrih},
  SelPlat0 in 'SelPlat0.pas' {fmSelectPlat},
  Users in 'Users.pas' {fmUsers},
  EditUser0 in 'EditUser0.pas' {fmEditUser},
  Password in 'Password.pas' {fmPassword},
  SetupMenu0 in 'SetupMenu0.pas' {fmSetupMenu},
  qrPrognozOplat0 in 'qrPrognozOplat0.pas' {qrPrognozOplat: TQuickRep},
  SelectVidNakl0 in 'SelectVidNakl0.pas' {fmSelectVidNakl},
  GetQuarter0 in 'GetQuarter0.pas' {fmGetQuarter},
  GetDate0 in 'GetDate0.pas' {fmZapDate},
  GetSpravka in 'GetSpravka.pas' {fmGetSpravka},
  PrognozOplatEx0 in 'PrognozOplatEx0.pas' {fmPrognozOplatEx},
  InfoPrognozEx0 in 'InfoPrognozEx0.pas' {fmInfoPrognozEx},
  GetLastUpdateBase0 in 'GetLastUpdateBase0.pas' {fmGetLastUpdateBase},
  PrognozOplatPeriod0 in 'PrognozOplatPeriod0.pas' {fmPrognozOplatPeriod},
  InfoUnit in 'InfoUnit.pas' {frmInfo},
  DBGridExportToExcel in 'DBGridExportToExcel.pas',
  PostupOplatUnit in 'PostupOplatUnit.pas' {frmPostupOplat},
  OborotUnit in 'OborotUnit.pas' {frmOborot},
  DolgTara0 in 'DolgTara0.pas' {fmDolgTara},
  Budget_Bulk_Purchase0 in 'Budget_Bulk_Purchase0.pas' {fmBudget_Bulk_Purchase},
  EditPlanCompany0 in 'EditPlanCompany0.pas' {fmEditPlanCompany},
  PrintUniversalUnit in 'PrintUniversalUnit.pas' {frmPrintUniversal},
  OborotTovarBuhUnit in 'OborotTovarBuhUnit.pas' {frmOborotTovarBuh},
  OborotMoney0 in 'OborotMoney0.pas' {fmOborotMoney},
  IUtils in '..\Common.d7\IUtils.pas',
  PrognozProdazUnot in 'PrognozProdazUnot.pas' {frmPrognozProdaz},
  Budget_Sale0 in 'Budget_Sale0.pas' {fmBudget_Sale},
  Budget_MarkUp0 in 'Budget_MarkUp0.pas' {fmBudget_MarkUp},
  Budget_PlatR0 in 'Budget_PlatR0.pas' {fmBudget_PlatR},
  Budget_Prime_Cost0 in 'Budget_Prime_Cost0.pas' {fmBudget_Prime_Cost},
  Budget_PlatP0 in 'Budget_PlatP0.pas' {fmBudget_PlatP},
  BudgetAll0 in 'BudgetAll0.pas' {fmBudgetAll},
  Data1 in 'Data1.pas' {dmBudget: TDataModule},
  BudgetReCalc0 in 'BudgetReCalc0.pas' {fmBudgetReCalc},
  Budget_Profit0 in 'Budget_Profit0.pas' {fmProfit},
  budget_articles in 'budget_articles.pas' {fmArticles},
  EditArticles0 in 'EditArticles0.pas' {fmEditArticles},
  InputPlanDemand0 in 'InputPlanDemand0.pas' {fmInputPlanDemand},
  contracts0 in 'contracts0.pas' {fmContracts},
  EditContractAppendix0 in 'EditContractAppendix0.pas' {fmEditContractAppendix},
  SelectPost1 in 'SelectPost1.pas' {fmSelectPost1},
  SelectTovar0 in 'SelectTovar0.pas' {fmSelectTovar},
  Demand0 in 'Demand0.pas' {fmDemand},
  EditDemand0 in 'EditDemand0.pas' {fmEditDemand},
  OstatokAndSaleForDemand0 in 'OstatokAndSaleForDemand0.pas' {fmOstatokAndSaleForDemand},
  Kart in 'Kart.pas' {fmKart},
  LastPrihod0 in 'LastPrihod0.pas' {fmLastPrihod},
  AutoCalcZakaz0 in 'AutoCalcZakaz0.pas' {fmAutoCalcZakaz},
  SaveToFilial0 in 'SaveToFilial0.pas' {fmSaveToFilial},
  SelectDemand0 in 'SelectDemand0.pas' {fmSelectDemand},
  Oborot361_0 in 'Oborot361_0.pas' {frmOborot361},
  Otchets1 in 'Otchets1.pas' {fmOtchets1},
  PercentChancePrice0 in 'PercentChancePrice0.pas' {fmPercentChancePrice},
  EditPointToPoint0 in 'EditPointToPoint0.pas' {fmEditPointToPoint},
  HotKey in '..\Common.d7\HotKey.pas' {fmHKey},
  FromPointToPoint0 in 'FromPointToPoint0.pas' {fmFromPointToPoint},
  Points0 in 'Points0.pas' {fmPoints},
  PrognozOplatPeriodPrint0 in 'PrognozOplatPeriodPrint0.pas' {fmPrognozOplatPeriodPrint},
  UActSverki0 in 'UActSverki0.pas' {fmActSverki0},
  UProdajiPoFilialamZaPeriod in 'UProdajiPoFilialamZaPeriod.pas' {fmProdajiPoFilialam_zaperiod},
  ABCanaliz0 in 'ABCanaliz0.pas' {fmABC},
  Updater0 in 'Updater0.pas' {fmUpdater},
  ComparePrihodRashod0 in 'ComparePrihodRashod0.pas' {fmComparePrihodRashod},
  TPPlan in 'TPPlan.pas' {fmTPPlan},
  GroupEmployee_boss in 'GroupEmployee_boss.pas' {fmGroupEmployee_boss},
  employee_boss in 'employee_boss.pas' {fmEmployee_boss},
  TradePoint_boss in 'TradePoint_boss.pas' {fmTradePoint_boss},
  SearchTP_boss in 'SearchTP_boss.pas' {fmSearchTP},
  DayOfWeek_boss in 'DayOfWeek_boss.pas' {fmDayOfWeek},
  PopulatedPoint_boss in 'PopulatedPoint_boss.pas' {fmPopulatedPoint},
  region_boss in 'region_boss.pas' {fmRegion},
  state_boss in 'state_boss.pas' {fmState},
  PlanCategory_boss in 'PlanCategory_boss.pas' {fmPlanCategory},
  TypePopulatedPoint_boss in 'TypePopulatedPoint_boss.pas' {fmTypePopulatedPoint},
  TradeRegion_boss in 'TradeRegion_boss.pas' {fmTradeRegion},
  TypeTradePoint_boss in 'TypeTradePoint_boss.pas' {fmTypeTradePoint},
  Tovar0 in 'Tovar0.pas' {fmTovar},
  OstatokOnDate0 in 'OstatokOnDate0.pas' {fmOstatokOndate},
  OborotTovar0 in 'OborotTovar0.pas' {fmOborotTovar},
  SaleTovarAddressPost0 in 'SaleTovarAddressPost0.pas' {fmSaleTovarAddressPost},
  SaleTovarTradePoint0 in 'SaleTovarTradePoint0.pas' {fmSaleTovarTradePoint},
  ScheduleDemand0 in 'ScheduleDemand0.pas' {fmScheduleDemand},
  EnterScheduleDemand0 in 'EnterScheduleDemand0.pas' {fmEnterScheduleDemand},
  ScheduleDemandDetail0 in 'ScheduleDemandDetail0.pas' {fmScheduleDemandDetail},
  SelectPostForSchedule0 in 'SelectPostForSchedule0.pas' {fmSelectPostForSchedule},
  SaleVidTov0 in 'SaleVidTov0.pas' {fmSaleVidTov},
  ReportUKT0 in 'ReportUKT0.pas' {fmReportUKT},
  ReportUKTTovar0 in 'ReportUKTTovar0.pas' {fmReportUKTTovar},
  ProfitByCompany0 in 'ProfitByCompany0.pas' {fmProfitByCompany},
  OstatkiFull0 in 'OstatkiFull0.pas' {fmOstatkiFull}
  ,SelectCompany0 in '..\NS\SelectCompany0.pas' {fmSelectCompany}
  ;

{$R *.RES}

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
  Application.Title := 'Босс';

//  Application.CreateForm(TdmDataModule, dmDataModule);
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

  RetPassword:=GetPassword;
  if RetPassword.CodeAccess=0 then
   begin
    Application.Terminate;
    Halt(1);
   end;

  Application.CreateForm(TdmDataModule, dmDataModule);
  Application.CreateForm(TfmMain, fmMain);
  Application.CreateForm(TdmBudget, dmBudget);
  Data0.PrivateDir:=PathTmp;
  Data0.dmDataModule.dbDataBase.Session.PrivateDir:=PathTmp;
  Data0.dmDataModule.dbFilials.Session.PrivateDir:=PathTmp;
  Data0.dmDataModule.Database1.Session.PrivateDir:=PathTmp;

  data0.CodeAccess:=RetPassword.CodeAccess;
  data0.UserNo    :=RetPassword.UserNo;
  data0.UserName  :=RetPassword.UserName;
  data0.server    :=RetPassword.Server;
  data0.DBName    :=RetPassword.DBName;
  Application.Run;
  RemoveDir(PathTmp);
end.
