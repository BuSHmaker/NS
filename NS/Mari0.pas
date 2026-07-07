unit Mari0;

interface
 procedure InCash;
 procedure OutCash;
 procedure NullCheck;
 procedure XReport;
 procedure ZReport;
 procedure GetPrinterConfig;
 procedure MariaSetTime;
 procedure PeriodicalFiscalReportDate;
 procedure OpenBusinessDay;
 procedure MariaGetPrinterConfigXML;
 procedure MariaGetTaxesInfoXML;

implementation

uses Data, IniFiles, Dialogs, SysUtils, Forms, Windows, ComObj, GetDate0, Variants;

const MessPFNotReady='Принтер не подключен ';

procedure InCash;
var
// Ini:TIniFile;
 S:string;
 Summa:Currency;
// Port:integer;
begin
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;
}
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  if InputQuery('Внесение наличности','Введите сумму',S) then
   begin
    Summa:=StrToFloat(S);
{
    Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
    Port:=Ini.ReadInteger('CashRegister','Port',2);
    Ini.Free;
    dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
    dmDataModule.FP.MoveCash(1,Summa*100);
    dmDataModule.FP.Done;

    dmDataModule.quPlatP.Close;
    dmDataModule.quPlatP.MacroByName('_where').AsString:='0=1';
    dmDataModule.quPlatP.Open;
    dmDataModule.quPlatP.Append;
    dmDataModule.quPlatPPostNo.AsInteger:=data.GetPostNoVnesok;
    dmDataModule.quPlatPSumma.AsCurrency:=Summa;
    dmDataModule.quPlatPBuh.AsInteger:=1;
    dmDataModule.quPlatP.Post;
    dmDataModule.quPlatP.Close;
   end;
end;

procedure OutCash;
var
// Ini:TIniFile;
 S:string;
 Summa:Currency;
// Port:integer;
begin
 {
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;
 }
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  if InputQuery('Изъятие наличности','Введите сумму',S) then
   begin
    Summa:=StrToFloat(S);
{
    Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
    Port:=Ini.ReadInteger('CashRegister','Port',2);
    Ini.Free;
    dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
    dmDataModule.FP.MoveCash(0,Summa*100);
    dmDataModule.FP.Done;
   end;

end;

procedure NullCheck;
begin
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;

  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  Port:=Ini.ReadInteger('CashRegister','Port',2);
  Ini.Free;

  dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  dmDataModule.FP.NullCheck;
  dmDataModule.FP.Done;
end;

procedure XReport;
begin
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;

  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  Port:=Ini.ReadInteger('CashRegister','Port',2);
  Ini.Free;

  dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  dmDataModule.FP.XReport;
  dmDataModule.FP.Done;

end;

procedure ZReport;
var
 Ini:TIniFile;
 KassaNo:integer;
begin
 if (Application.MessageBox('Вы уверены ?','Z-отчет',MB_YESNO)=IDYES) then
  begin
{
   if VarIsEmpty(dmDataModule.FP) then
    dmDataModule.FP:=CreateOleObject('M301Manager.Application');

   if VarIsEmpty(dmDataModule.FP) then
    begin
     ShowMessage(MessPFNotReady);
     exit;
    end;
 }
    Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 //   Port:=Ini.ReadInteger('CashRegister','Port',2);
    KassaNo:=Ini.ReadInteger('CashRegister','KassaNo',1);
    Ini.Free;

//    dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);

    If data.InitFiscalReg_Maria() <> 1  then
     begin
      ShowMessage('Ошибка подключения к фискальному регистратору');
      exit;
     end;

    if dmDataModule.FP.ZReport then
     begin
      dmDataModule.quWork.Close;
      dmDataModule.quWork.SQL.Clear;
      dmDataModule.quWork.SQL.Add('delete from CashArticles where KassaNo=:KassaNo');
      dmDataModule.quWork.ParamByName('KassaNo').AsInteger:=KassaNo;
      dmDataModule.quWork.ExecSQL;
     end;
    dmDataModule.FP.Done;
  end;
end;

procedure GetPrinterConfig;
begin
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;

  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  Port:=Ini.ReadInteger('CashRegister','Port',2);
  Ini.Free;

  dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  ShowMessage('GetPrinterConfig:'+dmDataModule.FP.GetPrinterConfig);
  ShowMessage('GetCashInfo:'+dmDataModule.FP.GetCashInfo);
  ShowMessage('GetFiscalInfo:'+dmDataModule.FP.GetFiscalInfo);
  dmDataModule.FP.Done;
end;

procedure MariaSetTime;
var
 Hours,Minutes,Seconds,MSec:word;
// Ini:TIniFile;
// Port:integer;
begin
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;

  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  Port:=Ini.ReadInteger('CashRegister','Port',2);
  Ini.Free;

  dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  DecodeTime(Time(),Hours,Minutes,Seconds,MSec);
  if dmDataModule.FP.SetInternalTime(Hours,Minutes,Seconds)=1 then
   begin
    ShowMessage('Время установлено!');
   end;
  dmDataModule.FP.Done;
end;

procedure PeriodicalFiscalReportDate;
var
// Ini:TIniFile;
// Port:integer;
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
{
 if VarIsEmpty(dmDataModule.FP) then
  dmDataModule.FP:=CreateOleObject('M301Manager.Application');

 if VarIsEmpty(dmDataModule.FP) then
  begin
   ShowMessage(MessPFNotReady);
   exit;
  end;

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Port:=Ini.ReadInteger('CashRegister','Port',2);
 Ini.Free;

 dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);
}
 If data.InitFiscalReg_Maria() <> 1  then
  begin
   ShowMessage('Ошибка подключения к фискальному регистратору');
   exit;
  end;

 dmDataModule.FP.PeriodicalFiscalReportDate(Period[1],Period[2]);
 dmDataModule.FP.Done;
end;

procedure OpenBusinessDay;
begin
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  dmDataModule.FP.OpenBusinessDay;
  dmDataModule.FP.Done;

end;

procedure MariaGetPrinterConfigXML;
begin
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  ShowMessage(dmDataModule.FP.GetPrinterConfigXML);
  dmDataModule.FP.Done;

end;

procedure MariaGetTaxesInfoXML;
begin
  If data.InitFiscalReg_Maria() <> 1  then
   begin
    ShowMessage('Ошибка подключения к фискальному регистратору');
    exit;
   end;

  ShowMessage(dmDataModule.FP.GetTaxesInfoXML);
  dmDataModule.FP.Done;
end;

end.
