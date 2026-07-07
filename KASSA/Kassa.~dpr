program Kassa;

uses
  Forms,
  Windows,
  SysUtils,
  Main0 in 'Main0.pas' {fmMain},
  TipPlat0 in 'TipPlat0.pas' {fmTipPlat},
  Report0 in 'Report0.pas' {fmReport},
  InPlatTovNal0 in 'InPlatTovNal0.pas' {fmInPlatTovNal},
  EditDebet in 'EditDebet.pas' {fmEditDebet},
  HotKey in '..\NS\HotKey.pas' {fmHKey},
  Password in 'Password.pas' {fmPassword},
  EditUser0 in 'EditUser0.pas' {fmEditUser},
  Users in 'Users.pas' {fmUsers},
  SetupMenu0 in 'SetupMenu0.pas' {fmSetupMenu},
  NaklForKoreshok in 'NaklForKoreshok.pas' {fmNaklForKoreshok},
  Koreshok0 in 'Koreshok0.pas' {fmKoreshok},
  sotrud in 'sotrud.pas' {fmSotrud},
  condition in 'condition.pas' {fmCondition},
  PrintKoreshok0 in 'PrintKoreshok0.pas' {fmPrintKoreshoks},
  IUtils in '..\Common.d7\IUtils.pas',
  selprinter0 in 'selprinter0.pas' {fmSelectPrinter},
  GetCountKoreshok0 in 'GetCountKoreshok0.pas' {fmGetCountKoreshok},
  GetKoreshokNo in 'GetKoreshokNo.pas' {fmGetKoreshokNo},
  InPlatTovNal1 in 'InPlatTovNal1.pas' {fmInPlatTovNalSotrud},
  SelectItem0 in 'SelectItem0.pas' {fmSelectItem},
  SelTipPlat in 'SelTipPlat.pas' {fmTipPlat1},
  SelectDate0 in 'SelectDate0.pas' {fmSelectDate},
  Report1 in 'Report1.pas' {fmReport1},
  SelTip in '..\NS\SelTip.pas' {fmSelectTip},
  data in '..\NS\data.pas' {dmDataModule: TDataModule},
  budget_articles in '..\NS\budget_articles.pas' {fmArticles},
  GetDate0 in '..\NS\GetDate0.pas' {fmZapDate},
  SelectGroupSotrud0 in '..\NS\SelectGroupSotrud0.pas' {fmSelectGroupSotrud},
  SelMoves0 in 'SelMoves0.pas' {fmSelMoves},
  qrPlatR0 in '..\NS\qrPlatR0.pas' {qrPlatR: TQuickRep},
  EditPlatP0 in '..\NS\EditPlatP0.pas' {fmEditPlatP},
  EditPlatR0 in '..\NS\EditPlatR0.pas' {fmEditPlatR},
  EditPost0 in '..\NS\EditPost0.pas' {fmEditPost1},
  PlatP0 in '..\NS\PlatP0.pas' {fmPlatP},
  PlatR0 in '..\NS\PlatR0.pas' {fmPlatR},
  Post0 in '..\NS\Post0.pas' {fmPost1},
  qrPlatP0 in '..\NS\qrPlatP0.pas' {qrPlatP: TQuickRep},
  Utils in '..\Common.d7\Utils.pas',
  post1 in 'post1.pas' {fmPostWithDolg},
  ShowListLock0 in '..\NS\ShowListLock0.pas' {fmShowListLock},
  HistoryKoreshok0 in 'HistoryKoreshok0.pas' {fmHistoryKoreshok},
  GetParamForOtchetKassa0 in 'GetParamForOtchetKassa0.pas' {fmGetParamForOtchetKassa},
  WriteHistoryDoc0 in '..\NS\WriteHistoryDoc0.pas' {fmWriteHistoryDoc},
  EditHistoryDoc0 in 'EditHistoryDoc0.pas' {fmEditHistoryDoc};

{$R *.RES}
{$R 2.RES}

var
 RetPassword:TRetPassword;
 PathTmp:string;
 PTemp:PChar;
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
  CreateDir(PathTmp);

  Application.Initialize;
  Application.Title := 'Касса';
  RetPassword:=GetPassword;
  if RetPassword.CodeAccess=0 then
   begin
    Application.Terminate;
    RemoveDir(PathTmp);
    Halt(1);
   end;
  Application.CreateForm(TdmDataModule, dmDataModule);
  data.PrivateDir:=PathTmp;
  data.dmDataModule.dbDatabase.Session.PrivateDir:=PathTmp;
  data.CodeAccess:=RetPassword.CodeAccess;
  data.UserNo:=RetPassword.UserNo;
  data.PrinterTip := RetPassword.PrinterTip;
  data.GroupNo := RetPassword.GroupNo;
  data.ProgrammID:=RetPassword.ProgrammId;
  data.UsersGroups:= RetPassword.Groups;

  Application.CreateForm(TfmMain, fmMain);
  RUSSIAN;
  Application.Run;
  data.dmDataModule.dbDatabase.Close;
  RemoveDir(PathTmp);
end.
