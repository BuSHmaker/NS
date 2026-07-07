unit main0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ExtCtrls, IniFiles, StdCtrls, RXCtrls,Variants, ComCtrls;

type
  TfmMain = class(TForm)
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    Panel1: TPanel;
    N3: TMenuItem;
    N15: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N4: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N32: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N26: TMenuItem;
    N33: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    N38: TMenuItem;
    N39: TMenuItem;
    N40: TMenuItem;
    N41: TMenuItem;
    DemandCurMonth: TMenuItem;
    DemandPrevMonth: TMenuItem;
    N42: TMenuItem;
    N43: TMenuItem;
    N44: TMenuItem;
    N45: TMenuItem;
    N46: TMenuItem;
    N47: TMenuItem;
    MovingCurMonth: TMenuItem;
    MovingPrivMonth: TMenuItem;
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
    StatusBar1: TStatusBar;
    N69: TMenuItem;
    N70: TMenuItem;
    N71: TMenuItem;
    N72: TMenuItem;
    procedure N2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N34Click(Sender: TObject);
    procedure N36Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure N40Click(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
    procedure DemandCurMonthClick(Sender: TObject);
    procedure DemandPrevMonthClick(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N44Click(Sender: TObject);
    procedure N45Click(Sender: TObject);
    procedure N46Click(Sender: TObject);
    procedure N47Click(Sender: TObject);
    procedure MovingCurMonthClick(Sender: TObject);
    procedure MovingPrivMonthClick(Sender: TObject);
    procedure N48Click(Sender: TObject);
    procedure N49Click(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure N51Click(Sender: TObject);
    procedure N53Click(Sender: TObject);
    procedure N54Click(Sender: TObject);
    procedure N55Click(Sender: TObject);
    procedure N57Click(Sender: TObject);
    procedure N58Click(Sender: TObject);
    procedure N59Click(Sender: TObject);
    procedure N60Click(Sender: TObject);
    procedure N61Click(Sender: TObject);
    procedure N62Click(Sender: TObject);
    procedure N63Click(Sender: TObject);
    procedure N64Click(Sender: TObject);
    procedure N65Click(Sender: TObject);
    procedure N66Click(Sender: TObject);
    procedure N67Click(Sender: TObject);
    procedure N68Click(Sender: TObject);
    procedure N69Click(Sender: TObject);
    procedure N70Click(Sender: TObject);
    procedure N71Click(Sender: TObject);
    procedure N72Click(Sender: TObject);
  private
    { Private declarations }
    procedure ReadMenuForUser(MI:TMenuItem);
  public
    { Public declarations }
  end;

var
  fmMain: TfmMain;

implementation

uses Otchets0, DolgNash0, Data0, CountOplat0, PrognozOplat0, 
  SelNakl0, Utils, Users, Password, PrognozOplatEx0,
  GetLastUpdateBase0, PrognozOplatPeriod0 , PostupOplatUnit,
  OborotUnit, OborotMoney0, PrognozProdazUnot, OborotTovarBuhUnit,
  DolgTara0, Budget_Sale0, Budget_Prime_Cost0, Budget_MarkUp0,
  Budget_Bulk_Purchase0, Budget_PlatP0, Budget_PlatR0, BudgetAll0,
  BudgetReCalc0, Budget_Profit0, budget_articles, Oborot361_0, contracts0,
  Demand0, SelectDemand0, InputPlanDemand0, Otchets1, PercentChancePrice0, HotKey,
  Points0, UActSverki0, UProdajiPoFilialamZaPeriod,ABCanaliz0,Updater0, ProfitByCompany0,TPPlan,
  OstatokOndate0,OborotTovar0,SaleTovarAddressPost0,SaleTovarTradePoint0,ScheduleDemand0, SaleVidTov0,ReportUKT0,
  ComparePrihodRashod0, OstatkiFull0;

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

procedure TfmMain.N2Click(Sender: TObject);
begin
 ActSverkiNew('','');
end;

procedure TfmMain.FormShow(Sender: TObject);
var
 Year,Month,Day:word;
begin
 StatusBar1.Panels[0].Text :=  'ѕользователь: '+ data0.UserName;
 StatusBar1.Panels[1].Text :=  'доступ: '+ IntToStr(data0.CodeAccess);
 if  data0.CodeAccess = 1 then
  StatusBar1.Panels[2].Text :=  data0.DBName+' ('+ data0.Server+')'
 else
  StatusBar1.Panels[2].Text :=  '';

 ReadMenuForUser(MainMenu1.Items);
 // текущий мес€ц
 DecodeDate(Date(),Year,Month,Day);
 DemandCurMonth.Caption:='за '+MonthToString(Month,False);
 MovingCurMonth.Caption:='за '+MonthToString(Month,False);
// прошлый мес€ц
 if Month=1 then Month:=12 else Month:=Month-1;
 DemandPrevMonth.Caption := 'за '+MonthToString(Month,False);
 MovingPrivMonth.Caption:='за '+MonthToString(Month,False);
  //***********„итаю функ-е клавиши************
 ReadHotKeys(MainMenu1.Items);
end;

procedure TfmMain.N20Click(Sender: TObject);
begin
 if GetPassword().CodeAccess=1 then
  ShowUsers;
end;

procedure TfmMain.N4Click(Sender: TObject);
begin
 ReestrNaklR;
end;

procedure TfmMain.N21Click(Sender: TObject);
begin
 realizaciya;
end;

procedure TfmMain.N22Click(Sender: TObject);
begin
 KorrVozvr;
end;

procedure TfmMain.N23Click(Sender: TObject);
begin
 PostupOplat;
end;

procedure TfmMain.N24Click(Sender: TObject);
begin
 ReestrNaklP;
end;

procedure TfmMain.FormCreate(Sender: TObject);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Application.Title:=Ini.ReadString('Options','AppTitle',Application.Title);
 Caption :=Ini.ReadString('Options','AppTitle',Application.Title);
 Ini.Free;
end;

procedure TfmMain.N25Click(Sender: TObject);
begin
 PrognozOplatEx;
end;

procedure TfmMain.N27Click(Sender: TObject);
begin
 GetLastUpdateBase;
end;

procedure TfmMain.N28Click(Sender: TObject);
begin
 PrognozOplatPeriod;
end;

procedure TfmMain.N29Click(Sender: TObject);
begin
Oborot;
end;

procedure TfmMain.N30Click(Sender: TObject);
begin
  OborotMoney;
end;

procedure TfmMain.N31Click(Sender: TObject);
begin
PrognozProdaz;
end;

procedure TfmMain.N5Click(Sender: TObject);
begin
 OborotTovarBuh;
end;

procedure TfmMain.N6Click(Sender: TObject);
begin
  DolgTara;
end;

procedure TfmMain.N7Click(Sender: TObject);
begin
 // Ѕюджет - продаж
 Budget_Sale;
end;

procedure TfmMain.N8Click(Sender: TObject);
begin
  //Ѕюджет себестоимость отгрузки
 Budget_Prime_Cost;
end;

procedure TfmMain.N9Click(Sender: TObject);
begin
  //Ѕюджет наценки
  Budget_MarkUp;
end;

procedure TfmMain.N10Click(Sender: TObject);
begin
// Ѕюджет закупка товара
Budget_Bulk_Purchase;
end;

procedure TfmMain.N11Click(Sender: TObject);
begin
  Budget_PlatP;
end;

procedure TfmMain.N12Click(Sender: TObject);
begin
  Budget_PlatR;
end;

procedure TfmMain.N13Click(Sender: TObject);
begin
  BudgetAll;
end;

procedure TfmMain.N16Click(Sender: TObject);
begin
  BudgetReCalc;
end;

procedure TfmMain.N17Click(Sender: TObject);
begin
  Budget_Profit;
end;

procedure TfmMain.N18Click(Sender: TObject);
begin
  Articles(-1);
end;

procedure TfmMain.N26Click(Sender: TObject);
begin
//ƒебеторы
 Oborot361;
end;

procedure TfmMain.N34Click(Sender: TObject);
begin
  Contracts;
end;

procedure TfmMain.N36Click(Sender: TObject);
var rSelectDemand : TRSelectDemand;
begin
  rSelectDemand.DateBegin :=  GetDateFromSQL;
  rSelectDemand.DateEnd   :=  GetDateFromSQL;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(3,rSelectDemand);
end;

procedure TfmMain.N37Click(Sender: TObject);
var rSelectDemand : TRSelectDemand;
begin
  rSelectDemand :=  SelectDemand;
  if rSelectDemand.Points <> '-1' then ListDemand(3,rSelectDemand);
end;

procedure TfmMain.N40Click(Sender: TObject);
begin
  OtchetDemand;
end;

procedure TfmMain.N39Click(Sender: TObject);
begin
  InputPlanDemand;
end;

procedure TfmMain.N41Click(Sender: TObject);
begin
 OtchetDemandTovar;
end;

procedure TfmMain.DemandCurMonthClick(Sender: TObject);
var rSelectDemand : TRSelectDemand;
    Year,Month,Day:word;
begin
 // текущий мес€ц
  DecodeDate(GetDateFromSQL,Year,Month,Day);
  rSelectDemand.DateBegin :=  EncodeDate(Year,Month,1);
  rSelectDemand.DateEnd   :=  IncMonth(EncodeDate(Year,Month,1),1)-1;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(3,rSelectDemand);
end;
procedure TfmMain.DemandPrevMonthClick(Sender: TObject);
var rSelectDemand : TRSelectDemand;
    Year,Month,Day:word;
begin
 // предыдущий мес€ц
  DecodeDate(GetDateFromSQL,Year,Month,Day);
  rSelectDemand.DateBegin :=  IncMonth(EncodeDate(Year,Month,1),-1);
  rSelectDemand.DateEnd   :=  EncodeDate(Year,Month,1)-1;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(3,rSelectDemand);
end;

procedure TfmMain.N43Click(Sender: TObject);
begin
  PercentChancePrice;
end;

procedure TfmMain.N44Click(Sender: TObject);
begin
  NewDemand(3);
end;

procedure TfmMain.N45Click(Sender: TObject);
begin
  HotKeys(MainMenu1.Items);
end;

procedure TfmMain.N46Click(Sender: TObject);
begin
  NewDemand(5);
end;

procedure TfmMain.N47Click(Sender: TObject);
var rSelectDemand : TRSelectDemand;
begin
 // за сегодн€
  rSelectDemand.DateBegin :=  GetDateFromSQL;
  rSelectDemand.DateEnd   :=  GetDateFromSQL;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(5, rSelectDemand);
end;

procedure TfmMain.MovingCurMonthClick(Sender: TObject);
var rSelectDemand : TRSelectDemand;
    Year,Month,Day:word;
begin
 // текущий мес€ц
  DecodeDate(GetDateFromSQL,Year,Month,Day);
  rSelectDemand.DateBegin :=  EncodeDate(Year,Month,1);
  rSelectDemand.DateEnd   :=  IncMonth(EncodeDate(Year,Month,1),1)-1;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(5, rSelectDemand);
end;

procedure TfmMain.MovingPrivMonthClick(Sender: TObject);
var rSelectDemand : TRSelectDemand;
    Year,Month,Day:word;
begin
 // предыдущий мес€ц
  DecodeDate(GetDateFromSQL,Year,Month,Day);
  rSelectDemand.DateBegin :=  IncMonth(EncodeDate(Year,Month,1),-1);
  rSelectDemand.DateEnd   :=  EncodeDate(Year,Month,1)-1;
  rSelectDemand.OKPO :=  '-1';
  rSelectDemand.Points :=  '';
  ListDemand(5, rSelectDemand);
end;

procedure TfmMain.N48Click(Sender: TObject);
var rSelectDemand : TRSelectDemand;
begin
  rSelectDemand :=  SelectDemand;
  if rSelectDemand.Points <> '-1' then ListDemand(5, rSelectDemand);
end;

procedure TfmMain.N49Click(Sender: TObject);
begin
  Points;
end;

procedure TfmMain.N50Click(Sender: TObject);
begin
 LoadForm_Prodaji();
end;

procedure TfmMain.N51Click(Sender: TObject);
begin
 ReestrNalog;
end;

procedure TfmMain.N53Click(Sender: TObject);
begin
 ABC_analysis;
end;

procedure TfmMain.N54Click(Sender: TObject);
begin
 UpdateTables;
end;

procedure TfmMain.N55Click(Sender: TObject);
begin
 ProfitByCompany;
end;

procedure TfmMain.N57Click(Sender: TObject);
begin
 TPPlanCompany;
end;

procedure TfmMain.N58Click(Sender: TObject);
begin
 TPPlanCompanyEmployee;
end;

procedure TfmMain.N59Click(Sender: TObject);
begin
 TPPlanEmployeeShort;
end;

procedure TfmMain.N60Click(Sender: TObject);
begin
 TPPlanEmployeeLong;
end;

procedure TfmMain.N61Click(Sender: TObject);
begin
  TPPlanTovar;
end;

procedure TfmMain.N62Click(Sender: TObject);
begin
 TPPlanTradepoint;
end;

procedure TfmMain.N63Click(Sender: TObject);
begin
 OstatokOndate;
end;

procedure TfmMain.N64Click(Sender: TObject);
begin
 OborotTovarFull;
end;

procedure TfmMain.N65Click(Sender: TObject);
begin
 SaleTovarAddressPost;
end;

procedure TfmMain.N66Click(Sender: TObject);
begin
 SaleTovarTradePoint;
end;

procedure TfmMain.N67Click(Sender: TObject);
begin
 ScheduleDemand;
end;

procedure TfmMain.N68Click(Sender: TObject);
begin
 ReportAlcogol;
end;

procedure TfmMain.N69Click(Sender: TObject);
begin
  SaleVidTov; // продажи по видам товаров
end;

procedure TfmMain.N70Click(Sender: TObject);
begin
 ReportUKT; // приходы и продажи в разрезе кодов ” “¬Ёƒ
end;

procedure TfmMain.N71Click(Sender: TObject);
begin
 ComparePrihodRashod; // сравнение приход-расход основна€ база и база —ќ’
end;

procedure TfmMain.N72Click(Sender: TObject);
begin
 // остатки основной базы и базы —ќ’
 OstatkiFull;
end;

end.
