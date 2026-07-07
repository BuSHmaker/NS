unit Main0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ComCtrls, IniFiles, ExtCtrls, Variants;

type
  TfmMain = class(TForm)
    mmMenu: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    N5: TMenuItem;
    N6: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    PlatPCurrent: TMenuItem;
    PlatPPrev: TMenuItem;
    N4: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N3: TMenuItem;
    N7: TMenuItem;
    N14: TMenuItem;
    N15: TMenuItem;
    PlatRCurr: TMenuItem;
    PlatRPrev: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    N41: TMenuItem;
    N42: TMenuItem;
    N43: TMenuItem;
    N44: TMenuItem;
    N45: TMenuItem;
    N46: TMenuItem;
    N47: TMenuItem;
    EXCEL1: TMenuItem;
    N48: TMenuItem;
    N49: TMenuItem;
    N50: TMenuItem;
    N51: TMenuItem;
    N38: TMenuItem;
    N39: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    procedure N2Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure PlatPCurrentClick(Sender: TObject);
    procedure PlatPPrevClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure PlatRCurrClick(Sender: TObject);
    procedure PlatRPrevClick(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N19Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N33Click(Sender: TObject);
    procedure N36Click(Sender: TObject);
    procedure N35Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N40Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
    procedure N42Click(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N44Click(Sender: TObject);
    procedure N45Click(Sender: TObject);
    procedure N46Click(Sender: TObject);
    procedure N47Click(Sender: TObject);
    procedure EXCEL1Click(Sender: TObject);
    procedure N48Click(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure N51Click(Sender: TObject);
    procedure N38Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ReadMenuForUser(MI:TMenuItem);
  end;

var
  fmMain: TfmMain;

implementation

uses Post0, SelMoves0, PlatP0, TipPlat0, PlatR0, Report0, Utils,
  InPlatTovNal0, HotKey, Users, Password, Data, sotrud, NaklForKoreshok,
  Koreshok0, selprinter0, InPlatTovNal1, Report1, budget_articles;

{$R *.DFM}

procedure TFmMain.ReadMenuForUser(MI:TMenuItem);
var
 i:integer;
begin
 dmDataModule.quMenuKassa.Open;
 for i:=0 to MI.Count-1 do
  begin
   if dmDataModule.quMenuKassa.Locate('UserNo;ItemName',VarArrayOf([Data.UserNo,Trim(MI[i].Name)]),[]) and
      dmDataModule.quMenuKassaEnabled.AsBoolean then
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
 Post(False);
end;

procedure TfmMain.N5Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatP(RetSelPlat,3);
end;


procedure TfmMain.N6Click(Sender: TObject);
begin
 TipPlat;
end;

procedure TfmMain.N8Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat.DateBegin:=Date();
 RetSelPlat.DateEnd:=Date();
 RetSelPlat.PostNo:=0;
 PlatR(RetSelPlat,3);
end;

procedure TfmMain.N9Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatR(RetSelPlat,3);
end;

procedure TfmMain.PlatPCurrentClick(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 RetSelPlat.DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  RetSelPlat.DateEnd:= EncodeDate(Year+1,1,1)-1
 else
  RetSelPlat.DateEnd:= EncodeDate(Year,Month+1,1)-1;
 RetSelPlat.PostNo:=0;
 PlatP(RetSelPlat,3);
end;

procedure TfmMain.PlatPPrevClick(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 if Month=1 then
  begin
   Year:=Year-1;
   Month:=12;
  end
 else
  Month:=Month-1;
 RetSelPlat.DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  RetSelPlat.DateEnd:= EncodeDate(Year+1,1,1)-1
 else
  RetSelPlat.DateEnd:= EncodeDate(Year,Month+1,1)-1;
 RetSelPlat.PostNo:=0;
 PlatP(RetSelPlat,3);
end;

procedure TfmMain.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 PlatPCurrent.Caption:='За '+MonthToString(Month,False);
 PlatRCurr.Caption:='За '+MonthToString(Month,False);
 if Month=1 then
  Month:=12
 else
  Month:=Month-1;
 PlatPPrev.Caption:='За '+MonthToString(Month,False);
 PlatRPrev.Caption:='За '+MonthToString(Month,False);

end;

procedure TfmMain.N4Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat.DateBegin:=Date();
 RetSelPlat.DateEnd:=Date();
 RetSelPlat.PostNo:=0;
 PlatP(RetSelPlat,3);
end;

procedure TfmMain.N7Click(Sender: TObject);
begin
 InputPlatPKassa(3);
end;

procedure TfmMain.N14Click(Sender: TObject);
begin
 InputPlatRKassa(3);
end;

procedure TfmMain.N15Click(Sender: TObject);
begin
 InPlatTovNal(3,1);
end;

procedure TfmMain.N11Click(Sender: TObject);
begin
 OtchetKASSA;
end;

procedure TfmMain.PlatRCurrClick(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 RetSelPlat.DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  RetSelPlat.DateEnd:= EncodeDate(Year+1,1,1)-1
 else
  RetSelPlat.DateEnd:= EncodeDate(Year,Month+1,1)-1;
 RetSelPlat.PostNo:=0;
 PlatR(RetSelPlat,3);
end;

procedure TfmMain.PlatRPrevClick(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 if Month=1 then
  begin
   Year:=Year-1;
   Month:=12;
  end
 else
  Month:=Month-1;
 RetSelPlat.DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  RetSelPlat.DateEnd:= EncodeDate(Year+1,1,1)-1
 else
  RetSelPlat.DateEnd:= EncodeDate(Year,Month+1,1)-1;
 RetSelPlat.PostNo:=0;
 PlatR(RetSelPlat,3);
end;

procedure TfmMain.N17Click(Sender: TObject);
begin
 HotKeys(mmMenu.Items);
end;

procedure TfmMain.FormShow(Sender: TObject);
var
 i:integer;
 Ini:TIniFile;
begin
 for i:=0 to mmMenu.Items.Count-1 do
  begin
   mmMenu.Items[i].Enabled:=False;
  end;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Caption := Caption + Ini.ReadString('Options','AppTitle', ' NSLtd ');
 Application.Title := Ini.ReadString('Options','AppTitle', ' NSLtd ');
 StatusBar1.Panels[0].Text := data.GetDBUserKassaName(data.UserNo);
 StatusBar1.Panels[1].Text := Ini.ReadString('Options','AliasName', 'Kassa')+ ' ('+Ini.ReadString('Options','SERVER', 'XEON')+')';
 StatusBar1.Panels[2].Text := DateTimeToStr(FileDateToDateTime(FileAge(ExtractFileName(ParamStr(0)))));
 //***********Читаю функ-е клавиши************
 ReadHotKeys(mmMenu.Items);
 ReadMenuForUser(mmMenu.Items);
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(FinCentreNo,-1) FinCentreNo from UsersKassa where UserNo=:UserNo');
 dmDataModule.quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quWork.Open;
 dmDataModule.FinCentreNo:=dmDataModule.quWork.FieldByName('FinCentreNo').AsInteger;
 dmDataModule.quWork.Close;
end;

procedure TfmMain.N18Click(Sender: TObject);
begin
 OtchetKASSAShort;
end;

procedure TfmMain.N19Click(Sender: TObject);
begin
 OtchetGroupPost;
end;

procedure TfmMain.N20Click(Sender: TObject);
begin
 if GetPassword().CodeAccess=1 then
  ShowUsers;
end;

procedure TfmMain.N22Click(Sender: TObject);
begin
  KoreshokNew;
end;

procedure TfmMain.N23Click(Sender: TObject);
begin
 KoreshokAll;
end;

procedure TfmMain.N24Click(Sender: TObject);
begin
  KoreshokPeriod;
end;

procedure TfmMain.N25Click(Sender: TObject);
begin
  KoreshokSotrud;
end;

procedure TfmMain.N26Click(Sender: TObject);
begin
    KoreshokPost;
end;

procedure TfmMain.N27Click(Sender: TObject);
begin
 KoreshokNow;
end;

procedure TfmMain.N29Click(Sender: TObject);
begin
// ReportKoreshok(1);
  Articles(-1);
end;

procedure TfmMain.N30Click(Sender: TObject);
begin
 {ReportKoreshok(2);}
 ChangePassword(Data.UserNo);
end;

procedure TfmMain.N31Click(Sender: TObject);
begin
  SelectPrinter;
end;

procedure TfmMain.N32Click(Sender: TObject);
begin
  GenerateNewKoreshok(False);
end;

procedure TfmMain.N33Click(Sender: TObject);
var Print: boolean;
begin
  GenerateNewKoreshok(Print);
end;

procedure TfmMain.N36Click(Sender: TObject);
begin
  ReportForExpedition(1);
end;

procedure TfmMain.N35Click(Sender: TObject);
begin
  ReportForExpedition(2);
end;

procedure TfmMain.N37Click(Sender: TObject);
begin
 ReportForExpedition(3);
end;

procedure TfmMain.N39Click(Sender: TObject);
begin
 WeekPlanOplat;
//  NewBlankKoreshok;
end;

procedure TfmMain.N40Click(Sender: TObject);
begin
  CloseBlankKoreshok;
end;

procedure TfmMain.N41Click(Sender: TObject);
begin
  ReportKoreshokSotrud;
end;

procedure TfmMain.N42Click(Sender: TObject);
begin
  InPlatTovNalSotrud(3,1);
end;

procedure TfmMain.N43Click(Sender: TObject);
begin
  InPlatTovNalExpedition(3,1);
end;

procedure TfmMain.N44Click(Sender: TObject);
begin
  OtchetKASSATara;
end;

procedure TfmMain.N45Click(Sender: TObject);
begin
   ReportForExpedition(4);
end;

procedure TfmMain.N46Click(Sender: TObject);
begin
   OtchetTipPlat;
end;

procedure TfmMain.N47Click(Sender: TObject);
begin
   OtchetTipPlatSpravka;
end;

procedure TfmMain.EXCEL1Click(Sender: TObject);
begin
  OtchetKASSAToExcel;
end;

procedure TfmMain.N48Click(Sender: TObject);
begin
 OtchetKASSAProblem;
end;

procedure TfmMain.N50Click(Sender: TObject);
begin
  ReportKoreshokStat(1);
end;

procedure TfmMain.N51Click(Sender: TObject);
begin
   ReportKoreshokStat(2);
end;

procedure TfmMain.N38Click(Sender: TObject);
begin
  GenerateNewKoreshokForWeek;
end;

end.
