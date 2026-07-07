program Cars;

uses
  Forms,
  SysUtils,
  Windows,
  Main0 in 'Main0.pas' {fmMain},
  Cars0 in 'Cars0.pas' {fmCars},
  Data0 in 'Data0.pas' {dmDataModule: TDataModule},
  EditCar0 in 'EditCar0.pas' {fmEditCar},
  Hodka0 in 'Hodka0.pas' {fmHodki},
  EditHodka0 in 'EditHodka0.pas' {fmEditHodka},
  NaklsToHodka0 in 'NaklsToHodka0.pas' {fmNakls},
  Otchets0 in 'Otchets0.pas' {fmOtchets},
  GetDate0 in 'GetDate0.pas' {fmZapDate},
  Expeditors0 in 'Expeditors0.pas' {fmExpeditors},
  EditExpeditor0 in 'EditExpeditor0.pas' {fmEditExpeditor},  
  Carriers0 in 'Carriers0.pas' {fmCarriers},
  EditCarrier0 in 'EditCarrier0.pas' {fmEditCarrier},
  SelNakl0 in 'SelNakl0.pas' {fmSelectNakl},
  SelectItem0 in 'SelectItem0.pas' {fmSelectItem},
  NaklsTaraToHodka0 in 'NaklsTaraToHodka0.pas' {fmNaklsTaraToHodka},
  Password in 'Password.pas' {fmPassword},
  GetSpravka0 in 'GetSpravka0.pas' {fmGetSpravka},
  OrderHodkaForm in 'OrderHodkaForm.pas' {fmOrderHodka},
  EditOrderHodkaForm in 'EditOrderHodkaForm.pas' {fmEditOrderHodka},
  qrptOrderHodkaForm in 'qrptOrderHodkaForm.pas' {fmqrptOrderHodka: TQuickRep},
  TableOrdersForm in 'TableOrdersForm.pas' {fmTableOrders},
  CustomerDirectForm in 'CustomerDirectForm.pas' {fmCustomerDirect},
  CustomerAddressDirectForm in 'CustomerAddressDirectForm.pas' {fmCustomerAddressDirect},
  SelectOrderDateForm in 'SelectOrderDateForm.pas' {fmSelectOrderDate},
  ContainerListForm in 'ContainerListForm.pas' {fmContainerList},
  MainMrmInvoiceForm in 'MainMrmInvoiceForm.pas' {fmMainMrmInvoice},
  List in 'List.pas' {fmList},
  qrList0 in 'qrList0.pas' {qrList: TQuickRep},
  Utils in '..\Common.D7\Utils.pas',
  qrList1 in 'qrList1.pas' {qrList_1: TQuickRep},
  ContainerInvoiceForm in 'ContainerInvoiceForm.pas' {fmContainerInvoice},
  Drivers0 in 'Drivers0.pas' {fmDrivers},
  EditDriver0 in 'EditDriver0.pas' {fmEditDriver},
  tariffs0 in 'tariffs0.pas' {fmTariffs},
  EditTariff0 in 'EditTariff0.pas' {fmEditTariff},
  otchet1 in 'otchet1.pas' {fmOtchet1},
  qrLoatCarTara0 in 'qrLoatCarTara0.pas' {qrLoadCarTara: TQuickRep},
  qrLoadCar1 in 'qrLoadCar1.pas' {qrLoadCarSumma: TQuickRep},
  qrLoadCar0 in 'qrLoadCar0.pas' {qrLoadCar: TQuickRep},
  otchets8 in 'otchets8.pas' {fmOtchet8},
  ObjTable in 'ObjTable.pas',
  zrCheckSklad0 in 'zrCheckSklad0.pas' {zpCheckSklad},
  SelectPostOKPO0 in 'SelectPostOKPO0.pas' {fmSelectPostOKPO},
  EditUser0 in 'EditUser0.pas' {fmEditUser},
  Users in 'Users.pas' {fmUsers},
  IUtils in '..\Common.d7\IUtils.pas',
  Otchet4 in 'Otchet4.pas' {fmOtchet4},
  HistoryHodki0 in 'HistoryHodki0.pas' {fmHistoryHodki},
  TipCalc0 in 'TipCalc0.pas' {fmTipCalc},
  Fuel0 in 'Fuel0.pas' {fmFuel},
  AddressPostStreet0 in 'AddressPostStreet0.pas' {fmAddressPostStreet},
  ChoiceAddress0 in 'ChoiceAddress0.pas' {fmChoiceAddress},
  Selectstreet0 in 'Selectstreet0.pas' {fmSelectStreet},
  selectbuild0 in 'selectbuild0.pas' {fmSelectBuild},
  ForLogistic in 'ForLogistic.pas' {fmForLogistic},
  TariffsExpeditors0 in 'TariffsExpeditors0.pas' {fmTariffsExpeditors},
  RegionName0 in 'RegionName0.pas' {fmSelectRegionName},
  ShowCarsForLogistic0 in 'ShowCarsForLogistic0.pas' {fmShowCarsForLogistic},
  CarInMap0 in 'CarInMap0.pas' {fmCarInMap},
  NumHodka0 in 'NumHodka0.pas' {fmNumHodka},
  Act0 in 'Act0.pas' {fmAct},
  HotKey in '..\Common.d7\HotKey.pas' {fmHKey},
  ZajavaNaPerevezennja0 in 'ZajavaNaPerevezennja0.pas' {fmZajavaNaPerevezennja},
  EditNaklRFromHodka0 in 'EditNaklRFromHodka0.pas' {fmEditNaklRFromHodka},
  dataPrint in '..\NS\dataPrint.pas' {dmPrint: TDataModule},
  PrintDoc0 in '..\NS\PrintDoc0.pas' {fmPrintDoc},
  PrintHodka0 in 'PrintHodka0.pas' {fmPrintHodka},
  GetSpravka2 in '..\NS\GetSpravka2.pas' {fmGetSpravka2},
  PrintTTN0 in '..\NS\PrintTTN0.pas' {fmPrintTTN},
  EnterNumber in '..\NS\EnterNumber.pas' {fmEnterNumber},
  PrintKoreshok0 in 'PrintKoreshok0.pas' {fmPrintKoreshoks},
  uBasicRoutes in 'uBasicRoutes.pas' {fmBasicRoutes},
  uEditBasicRoute in 'uEditBasicRoute.pas' {fmEditBasicRoute},
  SelectTradePoint0 in 'SelectTradePoint0.pas' {fmSelectTradePoint},
  SupplyPlan0 in 'SupplyPlan0.pas' {fmSupplyPlan},
  EnterSupplyPlan0 in 'EnterSupplyPlan0.pas' {fmEnterSupplyPlan},
  SupplyPlanDetail0 in 'SupplyPlanDetail0.pas' {fmSupplyPlanDetail},
  EditRoute0 in 'EditRoute0.pas' {fmEditRoute},
  SetupMenu0 in 'SetupMenu0.pas' {fmSetupMenu},
  CopyMenu0 in 'CopyMenu0.pas' {fmCopyMenu},
  httpsend in 'httpsend.pas',
  ShowText0 in 'ShowText0.pas' {fmShowText},
  UnitsAssemble0 in 'UnitsAssemble0.pas' {fmUnitA},
  EditUnit0 in '..\BOSS\EditUnit0.pas' {fmEditUnit},
  UnitsToHodka0 in '..\NS\UnitsToHodka0.pas' {fmUnitToHodka},
  TipCars0 in 'TipCars0.pas' {fmTipCars},
  EditTipCar0 in 'EditTipCar0.pas' {fmEditTipCar};

{$R *.RES}
{$R hodka.RES}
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

  Application.Initialize;
  Application.Title := 'Глобальные ходки';
  RetPassword:=GetPassword(1);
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

  Data0.PrivateDir:=PathTmp;

  Application.CreateForm(TdmDataModule, dmDataModule);
  Application.CreateForm(TfmMain, fmMain);
  Data0.UserNo:=RetPassword.UserNo;
  Data0.CodeAccess:=RetPassword.CodeAccess;
  Data0.UserName := RetPassword.UserName;
  Data0.EnableLockedNakl := RetPassword.EnableLockedNakl;
  Data0.EnableViewRoute  := RetPassword.EnableViewRoute;
  Data0.EnableChangeRoute:= RetPassword.EnableChangeRoute;
  Application.Run;

  RemoveDir(PathTmp);
end.
