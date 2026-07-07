unit Main0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ExtCtrls, ComCtrls, XPMan, StdCtrls, Buttons, Variants, IniFiles,
  frxDesgn, frxClass;//,  JPEG;

type
  TfmMain = class(TForm)
    Panel1: TPanel;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    CurOrderItem: TMenuItem;
    LastOrderItem: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N21: TMenuItem;
    NextOrderItem: TMenuItem;
    OrdersItem: TMenuItem;
    N3: TMenuItem;
    OrderAllItem: TMenuItem;
    N8: TMenuItem;
    MRMItem: TMenuItem;
    N14: TMenuItem;
    StatusBar1: TStatusBar;
    N15: TMenuItem;
    N4: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N22: TMenuItem;                                                                                                                                                                                                                                                                                                                                                                                          
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    N38: TMenuItem;
    Timer1: TTimer;
    N39: TMenuItem;
    N40: TMenuItem;
    N41: TMenuItem;
    N42: TMenuItem;
    N43: TMenuItem;
    N44: TMenuItem;
    N45: TMenuItem;
    N46: TMenuItem;
    N47: TMenuItem;
    N48: TMenuItem;
    N49: TMenuItem;
    N50: TMenuItem;
    N51: TMenuItem;
    N52: TMenuItem;
    N53: TMenuItem;
    N54: TMenuItem;
    N55: TMenuItem;
    N56: TMenuItem;
    N57: TMenuItem;
    N58: TMenuItem;
    N59: TMenuItem;
    N60: TMenuItem;
    N61: TMenuItem;
    N62: TMenuItem;
    N63: TMenuItem;
    N64: TMenuItem;
    N65: TMenuItem;
    N66: TMenuItem;
    N67: TMenuItem;
    N68: TMenuItem;
    N69: TMenuItem;
    N70: TMenuItem;
    N71: TMenuItem;
    N72: TMenuItem;
    N73: TMenuItem;
    frxDesigner1: TfrxDesigner;
    frxReport1: TfrxReport;
    N74: TMenuItem;
    procedure N1Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure CurOrderItemClick(Sender: TObject);
    procedure LastOrderItemClick(Sender: TObject);
    procedure NextOrderItemClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OrderAllItemClick(Sender: TObject);
    procedure MRMItemClick(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure N19Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N33Click(Sender: TObject);
    procedure N34Click(Sender: TObject);
    procedure N35Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure N38Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N40Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N44Click(Sender: TObject);
    procedure N45Click(Sender: TObject);
    procedure N46Click(Sender: TObject);
    procedure N47Click(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure N51Click(Sender: TObject);
    procedure N52Click(Sender: TObject);
    procedure N53Click(Sender: TObject);
    procedure N54Click(Sender: TObject);
    procedure N55Click(Sender: TObject);
    procedure N56Click(Sender: TObject);
    procedure N57Click(Sender: TObject);
    procedure N59Click(Sender: TObject);
    procedure N60Click(Sender: TObject);
    procedure N61Click(Sender: TObject);
    procedure N62Click(Sender: TObject);
    procedure N63Click(Sender: TObject);
    procedure N64Click(Sender: TObject);
    procedure N65Click(Sender: TObject);
    procedure N66Click(Sender: TObject);
    procedure N68Click(Sender: TObject);
    procedure N70Click(Sender: TObject);
    procedure N71Click(Sender: TObject);
    procedure N72Click(Sender: TObject);
    procedure N73Click(Sender: TObject);
    procedure N74Click(Sender: TObject);
  private
    { Private declarations }
procedure ReadMenuForUser(MI:TMenuItem);    
  public
    { Public declarations }
  end;

var
//  Fn: TFilename;
  fmMain: TfmMain;

implementation

uses Data0, Cars0,  Hodka0, Otchets0, Expeditors0, SelNakl0, qrOtchet0, Carriers0 ,
  OrderHodkaForm,  MainMrmForm, MainMrmInvoiceForm, Drivers0, tariffs0,
  otchet1, Password, Users, Otchet4, Fuel0, TipCalc0, AddressPostStreet0,
  ForLogistic, ShowCarsForLogistic0, HotKey, uBasicRoutes, SupplyPlan0, test0,UnitsAssemble0,TipCars0;

{$R *.DFM}
procedure TFmMain.ReadMenuForUser(MI:TMenuItem);
var
 i:integer;
begin
 dmDataModule.quMenu.Open;
 for i:=0 to MI.Count-1 do
  begin
   if (dmDataModule.quMenu.Locate('UserNo;ItemName',VarArrayOf([Data0.UserNo,Trim(MI[i].Name)]),[]))
       and
      (dmDataModule.quMenuEnabled.AsBoolean) then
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



procedure TfmMain.N1Click(Sender: TObject);
begin
 Cars(False,0);
end;

procedure TfmMain.N6Click(Sender: TObject);
begin
 OtchetDay;
end;

procedure TfmMain.N7Click(Sender: TObject);
begin
 Expeditors(False);
end;

procedure TfmMain.N21Click(Sender: TObject);
begin
 OtchetDay2;
end;

procedure TfmMain.N9Click(Sender: TObject);
begin
  Close;
end;

//Заказы за сегодня
procedure TfmMain.CurOrderItemClick(Sender: TObject);
var
  SetOrderHodka: TSetOrderHodka;

begin
  with SetOrderHodka do
  begin
    PostNo:= -1;
    DateBegin:= Date();
    DateEnd:= Date();
  end;
  Data0.InputOrderDate:= Date();
  ShowOrderHodkaForm((Sender as TMenuItem).Caption, SetOrderHodka);
end;

//Заказы за вчера
procedure TfmMain.LastOrderItemClick(Sender: TObject);
var
  SetOrderHodka: TSetOrderHodka;

begin
  with SetOrderHodka do
  begin
    PostNo:= -1;
    DateBegin:= Date() - 1;
    DateEnd:= Date() - 1;
  end;
  Data0.InputOrderDate:= Date() - 1;
  ShowOrderHodkaForm((Sender as TMenuItem).Caption, SetOrderHodka);
end;

//Заказы за завтра
procedure TfmMain.NextOrderItemClick(Sender: TObject);
var
  SetOrderHodka: TSetOrderHodka;

begin
  with SetOrderHodka do
  begin
    PostNo:= -1;
    DateBegin:= Date() + 1;
    DateEnd:= Date() + 1;
  end;
  Data0.InputOrderDate:= Date() + 1;
  ShowOrderHodkaForm((Sender as TMenuItem).Caption, SetOrderHodka);
end;

//Заказы все
procedure TfmMain.OrderAllItemClick(Sender: TObject);
var
  SetOrderHodka: TSetOrderHodka;

begin
  with SetOrderHodka do
  begin
    PostNo:= -1;
    PointNo:= -1;
    DateBegin:= 0;
    DateEnd:= 0;
  end;
  ShowOrderHodkaForm((Sender as TMenuItem).Caption, SetOrderHodka);
end;

procedure TfmMain.FormShow(Sender: TObject);
Var ini:TIniFile;
begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  try
  Application.Title :=  data0.AppTitle;
  Caption := data0.AppTitle;
  StatusBar1.Panels[0].Text := Data0.UserName;
  ReadMenuForUser(MainMenu1.Items);

  if  Ini.ReadInteger('Options','Karta',0) = 0 then
       begin
        N42.Enabled := False;
        N42.Visible := False;
       end;

  if N7.Enabled = True then
    begin
     N73.Enabled := True;
     N73.Visible := True;
     N74.Enabled := True;
     N74.Visible := True;
    end;

  if data0.CodeAccess > 2 then
      begin
       N17.Enabled := False;
       N17.Visible := False;
      end
    else
      begin
        with dmDataModule.dbDataBase do
          begin
           StatusBar1.Panels[1].Text := Ini.ReadString('Options','DataBase','GlobalCars');
           StatusBar1.Panels[2].Text := Ini.ReadString('Options','Server','XEON');
          end;
      end;
  if data0.CodeAccess > 1 then
      if data0.CodeAccess = 4 then begin
       N26.Enabled := False;
       N26.Visible := False;
       N27.Enabled := False;
       N27.Visible := False;
       N15.Enabled := False;
       N15.Visible := False;
       OrdersItem.Visible :=False;
       OrdersItem.Enabled :=False;
       N42.Enabled := False;
       N42.Visible := False;
       N5.Enabled := False;
       N5.Visible := False;
       N14.Enabled := False;
       N14.Visible := False;

      end
      else begin
       N26.Enabled := False;
       N26.Visible := False;
       N27.Enabled := False;
       N27.Visible := False;
      end
    else
     begin
       StatusBar1.Panels[3].Text:=
           DateTimeToStr(FileDateToDateTime(FileAge(ExtractFileName(ParamStr(0)))));
     end;
    if not data0.EnableViewRoute then     //базовые маршруты и расписание поставок
     begin
       N56.Enabled:= false;
       N56.Visible:= false;
       N57.Enabled:= false;
       N57.Visible:= false;
     end
  finally
   Ini.Free;
  end;
  dmDataModule.quLocked.ExecSQL;
  ReadHotKeys(MainMenu1.Items);
end;

procedure TfmMain.MRMItemClick(Sender: TObject);
begin
  ShowMainMrmForm;
end;

procedure TfmMain.N14Click(Sender: TObject);
begin
  ShowMainMrmInvoiceForm;
end;

procedure TfmMain.N10Click(Sender: TObject);
var
 RetSelHodka:TRetSelHodka;
begin
 RetSelHodka.CarNo:=0;
 RetSelHodka.DriverNo :=0;
 RetSelHodka.ExpeditorNo :=0;
 RetSelHodka.DateBegin:=Date();
 RetSelHodka.DateEnd:=Date();
 RetSelHodka.OKPO:='';
 RetSelHodka.Act := False;
 Hodki(RetSelHodka);
end;

procedure TfmMain.N12Click(Sender: TObject);
var
 RetSelHodka:TRetSelHodka;
begin
 RetSelHodka.CarNo:=0;
 RetSelHodka.DriverNo :=0;
 RetSelHodka.ExpeditorNo :=0;
 RetSelHodka.DateBegin:=Date()-1;
 RetSelHodka.DateEnd:=Date()-1;
 RetSelHodka.OKPO:='';
 RetSelHodka.Act := False;
 Hodki(RetSelHodka);
end;

procedure TfmMain.N11Click(Sender: TObject);
var
 RetSelHodka:TRetSelHodka;
begin
 RetSelHodka.CarNo:=0;
 RetSelHodka.DriverNo :=0;
 RetSelHodka.ExpeditorNo :=0;
 RetSelHodka.DateBegin:=Date()+1;
 RetSelHodka.DateEnd:=Date()+1;
 RetSelHodka.OKPO:='';
 RetSelHodka.Act := False;
 Hodki(RetSelHodka);
end;

procedure TfmMain.N13Click(Sender: TObject);
var
 RetSelHodka:TRetSelHodka;
// RetSelNakl:TRetSelNakl;
begin
 RetSelHodka:=SelectNakl;
 if RetSelHodka.CarNo <> -1 then Hodki(RetSelHodka);
end;

procedure TfmMain.N16Click(Sender: TObject);
begin
 Drivers;
end;

procedure TfmMain.N17Click(Sender: TObject);
begin
 if data0.CodeAccess < 3 then Tariffs;
end;

procedure TfmMain.N19Click(Sender: TObject);
begin
  DriversSalary;
end;

procedure TfmMain.N20Click(Sender: TObject);
begin
  DriversSalarySum;
end;

procedure TfmMain.N23Click(Sender: TObject);
begin
  CostHodka;
end;

procedure TfmMain.N24Click(Sender: TObject);
begin
  CostHodkaSUM;
end;

procedure TfmMain.N25Click(Sender: TObject);
begin
 CalcCostHodkaForPoints;
end;

procedure TfmMain.N27Click(Sender: TObject);
begin
  if GetPassword(0).CodeAccess=1 then
  ShowUsers;
end;

procedure TfmMain.N28Click(Sender: TObject);
begin
 ExpeditorsSalary;
end;

procedure TfmMain.N29Click(Sender: TObject);
begin
 CalcCostHodkaForNaklPoints;
end;

procedure TfmMain.N32Click(Sender: TObject);
begin
  AddressPostWeekDay(0);
end;

procedure TfmMain.N33Click(Sender: TObject);
begin
  AddressPostWeekDay(1);
end;

procedure TfmMain.N34Click(Sender: TObject);
begin
   AddressPostWeekDay(2);
end;

procedure TfmMain.N35Click(Sender: TObject);
begin
   AddressPostWeekDay(3);
end;

procedure TfmMain.N37Click(Sender: TObject);
begin
  StatisticHodki(0);
end;

procedure TfmMain.N38Click(Sender: TObject);
begin
  StatisticHodki(1);
end;

procedure TfmMain.Timer1Timer(Sender: TObject);
begin
  dmDataModule.quLocked.ExecSQL;
end;

procedure TfmMain.N39Click(Sender: TObject);
begin
 TipFuel;
end;

procedure TfmMain.N40Click(Sender: TObject);
begin
 TipCalc;
end;

procedure TfmMain.N41Click(Sender: TObject);
begin
   StatisticOurCars(0);
end;

procedure TfmMain.N43Click(Sender: TObject);
begin
  AddressPostStreet;
end;

procedure TfmMain.N44Click(Sender: TObject);
begin
   LoadDocumend;
end;

procedure TfmMain.N45Click(Sender: TObject);
begin
 UnLoadDocumend;
end;

procedure TfmMain.N46Click(Sender: TObject);
begin
  DeleteHodkaMOnDay;
end;

procedure TfmMain.N47Click(Sender: TObject);
begin
 ShowCarsForLogistic;
end;

procedure TfmMain.N50Click(Sender: TObject);
begin
 ChangePassword(Data0.UserNo);
end;

procedure TfmMain.N51Click(Sender: TObject);
begin
 CostPerformanceCars;
end;

procedure TfmMain.N52Click(Sender: TObject);
begin
  StatisticHodki(2);
end;

procedure TfmMain.N53Click(Sender: TObject);
begin
 ActForPeriod;
end;

procedure TfmMain.N54Click(Sender: TObject);
begin
 Sverka;
end;

procedure TfmMain.N55Click(Sender: TObject);
begin
  HotKeys(MainMenu1.Items);
end;

procedure TfmMain.N56Click(Sender: TObject);
begin
  BasicRoutes(false);
end;

procedure TfmMain.N57Click(Sender: TObject);
begin
 SupplyPlan;
end;

procedure TfmMain.N59Click(Sender: TObject);    // маршруты план/факт свернуто
begin
 RoutePlanFact(1);
end;

procedure TfmMain.N60Click(Sender: TObject);    // маршруты план/факт детали
begin
 RoutePlanFact(2);
end;

procedure TfmMain.N61Click(Sender: TObject);
begin
 NotLinkPoint;
end;

procedure TfmMain.N62Click(Sender: TObject);
begin
 RoutePlanFact(3);
end;

procedure TfmMain.N63Click(Sender: TObject);
begin
 RoutePlanFact(4);
end;

procedure TfmMain.N64Click(Sender: TObject);
begin
 ReportNaklRinHodka;
end;

procedure TfmMain.N65Click(Sender: TObject);
begin
 ReportRoute;
end;

procedure TfmMain.N66Click(Sender: TObject);
begin
 ReportTTinHodka;   // отчет по торговым точкам
end;

procedure TfmMain.N68Click(Sender: TObject);
begin
// UnitA; // сборки
end;

procedure TfmMain.N70Click(Sender: TObject);
begin
 ReportForSalary(1); // Отчеты - статистические - для расчета зарплаты (по сотрудникам)
end;

procedure TfmMain.N71Click(Sender: TObject);
begin
 ReportForSalary(2); // Отчеты - статистические - для расчета зарплаты (по ходкам)
end;

procedure TfmMain.N72Click(Sender: TObject);
begin
  TipCars(False,0); // Типы автомобилей
end;

procedure TfmMain.N73Click(Sender: TObject);
begin
  if data0.CodeAccess = 1 then frxReport1.DesignReport(False);
end;

procedure TfmMain.N74Click(Sender: TObject);
begin
 Carriers(False);
end;

end.
