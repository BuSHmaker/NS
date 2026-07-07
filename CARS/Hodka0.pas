unit Hodka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, SelNakl0, StdCtrls,
  Buttons, ExtCtrls, Menus, ActnList, DBSumLst, ComCtrls, ToolWin,Variants,IUtils,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  IdIOHandler, IdIOHandlerSocket, IdIOHandlerStream, IdIOHandlerThrottle,
  IdSSLOpenSSL, IdServerIOHandler, IdServerIOHandlerSocket, IdSocks ,WinInet  ;


type
  TfmHodki = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quHodkaM1: TRxQuery;
    dsHodkaM: TDataSource;
    quHodkaM1CarName: TStringField;
    quHodkaM1CarNo: TSmallintField;
    quHodkaM1DateHodka: TDateTimeField;
    quHodkaM1DateEnd: TDateTimeField;
    //quHodkaM1Spravka: TStringField;
    quHodkaD1: TRxQuery;
    dsHodkaD: TDataSource;
    quHodkaM1HodkaNo: TIntegerField;
    quHodkaM1Nom: TIntegerField;
    quWork: TQuery;
    UpdateHodkaM: TUpdateSQL;
    quHodkaD1Name: TStringField;
    quHodkaD1HodkaNo: TIntegerField;
    quHodkaD1DetailNo: TSmallintField;
    quHodkaD1NaklNo: TIntegerField;
    quHodkaD1Nom: TIntegerField;
    UpdateHodkaD: TUpdateSQL;
    quHodkaM1ExpeditorNo: TSmallintField;
    quExpeditors: TQuery;
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    quHodkaM1ExpeditorName: TStringField;
    quHodkaM1DateBegin: TDateTimeField;
    quHodkaDTara: TQuery;
    quHodkaDTaraHodkaNo: TIntegerField;
    quHodkaDTaraDetailNo: TSmallintField;
    quHodkaDTaraNaklNo: TIntegerField;
    UpdateHodkaDTara: TUpdateSQL;
    dsHodkaDTara: TDataSource;
    quHodkaDTaraName: TStringField;
    quHodkaD1Address: TStringField;
    quHodkaDTaraAddress: TStringField;
    quHodkaD1DocIsOK: TSmallintField;
    quHodkaD1KolPak: TBCDField;
    quHodkaD1RegionName: TStringField;
    quHodkaM1Locked: TBooleanField;
    quHodkaM1LoadBegin: TDateTimeField;
    quHodkaM1LoadEnd: TDateTimeField;
    quHodkaM1DriverNo: TSmallintField;
    quHodkaM1DriverName: TStringField;
    quHodkaM1DriverNameLC: TStringField;
    quHodkaM1SalaryDriver: TBCDField;
    quHodkaM1CostHodka: TBCDField;
    quHodkaM1TipNo: TSmallintField;
    quHodkaM1DistanceKM: TBCDField;
    quHodkaM1EName: TStringField;
    quHodkaM1Summa: TBCDField;
    PopupMenu1: TPopupMenu;
    ActionList1: TActionList;
    acBegin: TAction;
    N1: TMenuItem;
    acEnd: TAction;
    N2: TMenuItem;
    acLoadBegin: TAction;
    acLoadEnd: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    quHodkaDTaraTipDoc: TSmallintField;
    quHodkaDTaraNom: TStringField;
    quHodkaM1KolPoint: TIntegerField;
    quHodkaD1TimeDelivery: TDateTimeField;
    quUpdateAddressPost: TQuery;
    quHodkaM1SalaryExpeditor: TBCDField;
    quHodkaM1KolKeg: TBCDField;
    quHodkaD1PrintCondition: TSmallintField;
    quHodkaDTaraPointNo: TSmallintField;
    quHodkaDTaraShortName: TStringField;
    quHodkaD1PointNo: TSmallintField;
    quHodkaD1ShortName: TStringField;
    quHodkaD1OrderNo: TSmallintField;
    quHodkaM: TStoredProc;
    quHodkaD: TStoredProc;
    quHodkaDNaklNo: TIntegerField;
    quHodkaDPointNo: TSmallintField;
    quHodkaDName: TStringField;
    quHodkaDNom: TIntegerField;
    quHodkaDAddress: TStringField;
    quHodkaDRegionName: TStringField;
    quHodkaDTimeDelivery: TDateTimeField;
    quHodkaDPrintCondition: TSmallintField;
    quHodkaDDateNakl: TDateTimeField;
    quHodkaDHodkaNo: TIntegerField;
    quHodkaDDetailNo: TSmallintField;
    quHodkaDShortName: TStringField;
    quHodkaDOrderNo: TSmallintField;
    quHodkaDDocIsOK: TSmallintField;
    quHodkaDKolPak: TBCDField;
    quHodkaDSpravDostavka: TStringField;
    quHodkaDSotrudName: TStringField;
    DBSumList1: TDBSumList;
    quHodkaDWeight: TBCDField;
    quHodkaDWorkTime: TStringField;
    N5: TMenuItem;
    quHodkaMHodkaNo: TIntegerField;
    quHodkaMNom: TIntegerField;
    quHodkaMCarName: TStringField;
    quHodkaMSalaryExpeditor: TBCDField;
    quHodkaMCarNo: TSmallintField;
    quHodkaMDateHodka: TDateTimeField;
    quHodkaMDateBegin: TDateTimeField;
    quHodkaMDateEnd: TDateTimeField;
    //quHodkaMSpravka: TStringField;
    quHodkaMExpeditorNo: TSmallintField;
    quHodkaMLocked: TBooleanField;
    quHodkaMLoadBegin: TDateTimeField;
    quHodkaMLoadEnd: TDateTimeField;
    quHodkaMDriverNo: TSmallintField;
    quHodkaMDriverName: TStringField;
    quHodkaMSalaryDriver: TBCDField;
    quHodkaMCostExpedition: TBCDField;
    quHodkaMCostHodka: TBCDField;
    quHodkaMTipNo: TSmallintField;
    quHodkaMDistanceKM: TBCDField;
    quHodkaMEName: TStringField;
    quHodkaMSumma: TBCDField;
    quHodkaMKolPoint: TIntegerField;
    quHodkaMKolKeg: TBCDField;
    quHodkaMWorkHours: TSmallintField;
    quHodkaMUserInsertNo: TSmallintField;
    quHodkaMUserLockedNo: TSmallintField;
    quHodkaMUserUpdateNo: TSmallintField;
    quHodkaMUserUnLockedNo: TSmallintField;
    quHodkaMDateTimeInsert: TDateTimeField;
    quHodkaMDateTimeLocked: TDateTimeField;
    quHodkaMDateTimeUpdate: TDateTimeField;
    quHodkaMDateTimeUnLocked: TDateTimeField;
    quHodkaMDriverNameLC: TStringField;
    quHodkaMPercent: TFloatField;
    quHodkaMExpeditorNameLC: TStringField;
    quHodkaMTrays: TBCDField;
    quHodkaMTonnage: TBCDField;
    quHodkaMKFuel: TBCDField;
    quHodkaMKAge: TBCDField;
    quHodkaMTipFuelNo: TSmallintField;
    quHodkaDKolTrays: TBCDField;
    quHodkaMKoef: TBCDField;
    quHodkaMKcountry: TBCDField;
    quHodkaMAddWeight: TBCDField;
    quHodkaMBeginCounter: TIntegerField;
    quHodkaMEndCounter: TIntegerField;
    quHodkaMFuel: TBCDField;
    quHodkaMAddFuel: TBCDField;
    quHodkaMSummaCars: TBCDField;
    quHodkaMDistanceWithCargo: TBCDField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    acExit: TAction;
    ToolButton6: TToolButton;
    StatusBar1: TStatusBar;
    acHistory: TAction;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    HeaderControl1: THeaderControl;
    HeaderControl2: THeaderControl;
    quHodkaMAddSumma: TBCDField;
    quHodkaMCostNotNullSum: TBCDField;
    quHodkaMOur: TBooleanField;
    quHodkaMNotCar: TBooleanField;
    quHodkaMDocumented: TBooleanField;
    quHodkaMOstatokFuel: TBCDField;
    quHodkaMOptimized: TBooleanField;
    quHodkaMUnProfitable: TBooleanField;
    acEdit: TAction;
    N6: TMenuItem;
    N7: TMenuItem;
    acInsert: TAction;
    acDelete: TAction;
    N8: TMenuItem;
    N9: TMenuItem;
    quHodkaDAct: TIntegerField;
    quHodkaMPlanDistanceKM: TBCDField;
    acPrintZajava: TAction;
    ToolButton9: TToolButton;
    quHodkaDVolume: TBCDField;
    quHodkaMVolume: TBCDField;
    quHodkaDGroupSotrudName: TStringField;
    quHodkaDPallet: TStringField;
    quHodkaMLockedNakl: TBooleanField;
    quHodkaMIsHodkaAssembly: TSmallintField;
    ToolButton10: TToolButton;
    acEditNaklR: TAction;
    acPrintHodka: TAction;
    tbPrintHodka: TToolButton;
    quHodkaMRouteId: TIntegerField;
    quHodkaMRouteName: TStringField;
    quHodkaDFactDlvTime: TDateTimeField;
    quHodkaDPlanDlvTime: TDateTimeField;
    ToolButton11: TToolButton;
    acAutoCreateHodki: TAction;
    quRoutesOnData: TQuery;
    quRoutesOnDataRouteId: TIntegerField;
    ToolButton12: TToolButton;
    acPrintList: TAction;
    acUnloadHodkaToExcel: TAction;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    acLoadFact: TAction;
    quHodkaDTradePointNo: TIntegerField;
    acUnloadHodkaToSite: TAction;
    ToolButton15: TToolButton;
    Memo1: TMemo;
    N10: TMenuItem;
    OpenDialog1: TOpenDialog;
    //quHodkaDSpravka: TStringField;
    quHodkaMWeightHodka: TBCDField;
    quUnitM: TQuery;
    UpdateUnitM: TUpdateSQL;
    dsUnitM: TDataSource;
    quUnitMUnitNo: TIntegerField;
    quUnitMDateUnit: TDateTimeField;
    quUnitMHodkaNo: TIntegerField;
    //quUnitMSpravka: TStringField;
    quUnitMLocked: TBooleanField;
    quUnitMSumma: TBCDField;
    quUnitMUserInsertNo: TSmallintField;
    quUnitMUserLockedNo: TSmallintField;
    quUnitMUserUpdateNo: TSmallintField;
    quUnitMUserUnLockedNo: TSmallintField;
    quUnitMDateTimeInsert: TDateTimeField;
    quUnitMDateTimeLocked: TDateTimeField;
    quUnitMDateTimeUpdate: TDateTimeField;
    quUnitMDateTimeUnLocked: TDateTimeField;
    quUnitMIsReady: TBooleanField;
    quUnitMIsReadyToAssemble: TBooleanField;
    quUnitMLoaderNo: TSmallintField;
    quUnitMPalletPlan: TSmallintField;
    quUnitMPalletFact: TSmallintField;
    quHodkaDOverload: TStringField;
    quCarriers: TQuery;
    quCarriersCarrierNo: TSmallintField;
    quCarriersCarrierName: TStringField;
    quHodkaMCarrierNo: TSmallintField;
    quHodkaMCarrierNameLC: TStringField;
    quHodkaM1CarrierNo: TSmallintField;
    quHodkaM1CarrierName: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quHodkaDTaraBeforePost(DataSet: TDataSet);
    procedure quHodkaDTaraBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure acBeginExecute(Sender: TObject);
    procedure acEndExecute(Sender: TObject);
    procedure acLoadBeginExecute(Sender: TObject);
    procedure acLoadEndExecute(Sender: TObject);
    procedure quHodkaMBeforeDelete(DataSet: TDataSet);
    procedure quHodkaMBeforePost(DataSet: TDataSet);
    procedure quHodkaMNewRecord(DataSet: TDataSet);
    procedure quHodkaDAfterDelete(DataSet: TDataSet);
    procedure quHodkaDBeforeDelete(DataSet: TDataSet);
    procedure quHodkaDBeforePost(DataSet: TDataSet);
    procedure quHodkaDNewRecord(DataSet: TDataSet);
    procedure quHodkaMCalcFields(DataSet: TDataSet);
    procedure DBSumList1AfterRecalcAll(Sender: TObject);
    procedure quHodkaMLockedChange(Sender: TField);
    procedure N5Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acHistoryExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure quHodkaMAfterPost(DataSet: TDataSet);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure quHodkaMFuelChange(Sender: TField);
    procedure quHodkaMAddFuelChange(Sender: TField);
    procedure acEditExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintZajavaExecute(Sender: TObject);
    procedure acEditNaklRExecute(Sender: TObject);
    procedure acPrintHodkaExecute(Sender: TObject);
    procedure acAutoCreateHodkiExecute(Sender: TObject);
    procedure acPrintListExecute(Sender: TObject);
    procedure acUnloadHodkaToExcelExecute(Sender: TObject);
    procedure acLoadFactExecute(Sender: TObject);
    procedure acUnloadHodkaToSiteExecute(Sender: TObject);
    procedure test1Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
  private
    bmNS:TBitmap;
    bmLock:TBitmap;
    bmOpt:TBitmap;
    bmNotCar:TBitmap;
    bmDocumented:TBitmap;
    bmOK:TBitmap;
    procedure ViewSum;
    function ConditionEditHodka: boolean;
    procedure EnableEditHodka;
    { Private declarations }
  public
    procedure DoShowHint(var HintStr: String; var CanShow: Boolean;
                         var HintInfo: THintInfo);
    { Public declarations }
  end;

var
  fmHodki: TfmHodki;
  procedure Hodki(RetSelHodka : TRetSelHodka);
  function GetEId( token:string;var ErrorText:string  ):string; //получить уникальный идентификатор сессии на Wialon по токену
  function GetUnitId(imei:string; eid:string):string ;  // получение идентификатора автомобиля по IMEI
  function GetToken():string;  // получить token для авторизации на сайте Виалон
  function GetResourceId(eid:string; var ErrorText:string):string;  // получение идентификатора ресурса (идентификатор учетной записи в виалон)

implementation

uses EditHodka0, Data0, HistoryHodki0, ZajavaNaPerevezennja0,EditNaklRFromHodka0,PrintHodka0,GetDate0,Otchet4,ComObj,
     httpsend, ssl_openssl, superobject, IniFiles, ShowText0;

{$R *.DFM}
procedure Hodki(RetSelHodka : TRetSelHodka);
var
 TmpStr: string;
 Koeff : double;
 i     : integer;
begin
 fmHodki:=TfmHodki.Create(Application);
 try
 with fmHodki do
  begin
   TmpStr:='';
   if RetSelHodka.DateBegin>0 then
    begin
//     TmpStr:='(DateHodka>=:DateBegin) and (DateHodka<=:DateEnd) ';
    end;
   if RetSelHodka.CarNo>0 then
    begin
     if Length(TmpStr)>0 then
      TmpStr:=TmpStr+' and ';
     TmpStr:=TmpStr+'(HodkaM.CarNo='+IntToStr(RetSelHodka.CarNo)+')';
    end;
   if RetSelHodka.DriverNo>0 then
    begin
     if Length(TmpStr)>0 then
      TmpStr:=TmpStr+' and ';
     TmpStr:=TmpStr+'(HodkaM.DriverNo='+IntToStr(RetSelHodka.DriverNo)+')';
    end;
   if RetSelHodka.ExpeditorNo>0 then
    begin
     if Length(TmpStr)>0 then
      TmpStr:=TmpStr+' and ';
     TmpStr:=TmpStr+'(HodkaM.ExpeditorNo='+IntToStr(RetSelHodka.ExpeditorNo)+')';
    end;
   if RetSelHodka.Act then
      begin
       if Length(TmpStr)>0 then
         TmpStr:=TmpStr+' and ';
         TmpStr:=TmpStr+'(HodkaM.HodkaNo IN (SELECT HodkaNo FROM HodkaA)) ';
      end;
   if (Length(TmpStr)>0) then
    begin
     quHodkaM.ParamByName('@Where').AsString:=TmpStr;
    // quHodkaM.Prepare;
    end;
   if RetSelHodka.DateBegin>0 then
      begin
       quHodkaM.ParamByName('@DateBegin').AsDate:=RetSelHodka.DateBegin;
       quHodkaM.ParamByName('@DateEnd').AsDate:=RetSelHodka.DateEnd;
      end;
   quHodkaM.ParamByName('@OKPO').AsString:=RetSelHodka.OKPO;
   quExpeditors.Open;
   quCarriers.Open;
   quHodkaM.Open;

   EnableEditHodka;
 //---------------------------------------------
  Koeff:= screen.Width/ screen.Height;
  if Koeff > 1.34 then
   begin
    for i:=0 to RxDBGrid1.Columns.Count-1 do
     RxDBGrid1.Columns[i].Width := Trunc(RxDBGrid1.Columns[i].Width *1.25); 
   end;

 //---------------------------------------------
  end;
 fmHodki.ShowModal;
 finally
 fmHodki.quHodkaM.Close;
 fmHodki.quExpeditors.Close;
 fmHodki.quCarriers.Close;
 fmHodki.Free;
 end;
end;

procedure TfmHodki.RxDBGrid1DblClick(Sender: TObject);
begin
 EditHodka;
end;

procedure TfmHodki.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 HodkaNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 HodkaNo:=quHodkaMHodkaNo.AsInteger;
 quHodkaM.Close;
 case ACol of
  0:quHodkaM.ParamByName('@Order').AsString:='Cars.NotCar DESC';
  1:quHodkaM.ParamByName('@Order').AsString:='Cars.Our DESC';
  2:quHodkaM.ParamByName('@Order').AsString:='Locked DESC';
  3:quHodkaM.ParamByName('@Order').AsString:='Optimized DESC';
  4:quHodkaM.ParamByName('@Order').AsString:='lockedNakl';
  6:quHodkaM.ParamByName('@Order').AsString:='CarrierName,CarName';
  7:quHodkaM.ParamByName('@Order').AsString:='CarName,Nom';
  8:quHodkaM.ParamByName('@Order').AsString:='Nom,CarName';
  9:quHodkaM.ParamByName('@Order').AsString:='DateHodka,CarName';
 10:quHodkaM.ParamByName('@Order').AsString:='DateBegin,CarName';
 11:quHodkaM.ParamByName('@Order').AsString:='DateEnd,CarName';
 12:quHodkaM.ParamByName('@Order').AsString:='HodkaM.Summa';
 13:quHodkaM.ParamByName('@Order').AsString:='RouteName,CarName';
 14:quHodkaM.ParamByName('@Order').AsString:='Drivers.DriverName';
 15:quHodkaM.ParamByName('@Order').AsString:='HodkaM.SalaryDriver';
 16:quHodkaM.ParamByName('@Order').AsString:='HodkaM.CostHodka';
 17:quHodkaM.ParamByName('@Order').AsString:='HodkaM.DistanceKM';
 18:quHodkaM.ParamByName('@Order').AsString:='Expeditors.ExpeditorName';
 19:quHodkaM.ParamByName('@Order').AsString:='KolPoint';
 20:quHodkaM.ParamByName('@Order').AsString:='KolKeg';
 22:quHodkaM.ParamByName('@Order').AsString:='WeightHodka DESC';
 23:quHodkaM.ParamByName('@Order').AsString:='HodkaM.HodkaNo';

 end;
 quHodkaM.Prepare;
 quHodkaM.Open;
 quHodkaM.Locate('HodkaNo',HodkaNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmHodki.quHodkaDTaraBeforePost(DataSet: TDataSet);
begin
 if quHodkaDTara.State=dsInsert then
  begin
   quHodkaDTaraHodkaNo.AsInteger:=quHodkaMHodkaNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DetailNo) from HodkaDTara where HodkaNo=:HodkaNo');
   quWork.ParamByName('HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
   quWork.Open;
   quHodkaDTaraDetailNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateHodkaDTara.Apply(ukInsert);
  end
 else
  UpdateHodkaDTara.Apply(ukModify);
end;

procedure TfmHodki.quHodkaDTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateHodkaDTara.Apply(ukDelete);
end;

procedure TfmHodki.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
  var  Hour, Min, Sec, MSec: Word;
begin
  if not (Highlight) then
  begin
  //если приехал, то синим
  DecodeTime(quHodkaMDateEnd.AsDateTime, Hour, Min, Sec, MSec);
  if not ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0))   then
    AFont.Color:= clNavy	//clBlue;
  else
  begin
    //если уехал и не приехал, то зеленым
    DecodeTime(quHodkaMDateBegin.AsDateTime, Hour, Min, Sec, MSec);
    if not ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0))  then
      AFont.Color:= clGreen;
  end;
  end;
end;

procedure TfmHodki.acBeginExecute(Sender: TObject);
begin
 if Application.MessageBox('Машина отправлена? ','Начало ходки',MB_YESNO)=ID_YES then
 begin
 if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
  quHodkaM.Edit;
  quHodkaMDateBegin.AsDateTime := GetDateTime;
//  quHodkaMLocked.AsBoolean := True;
 quHodkaM.Post;
 end;
end;

procedure TfmHodki.acEndExecute(Sender: TObject);
begin
 if Application.MessageBox('Машина прибыла?', 'Окончание ходки' ,MB_YESNO)=ID_YES then
 begin
  if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
   quHodkaM.Edit;
  quHodkaMDateEnd.AsDateTime := GetDateTime;
 quHodkaM.Post;
 end;
end;

procedure TfmHodki.acLoadBeginExecute(Sender: TObject);
begin
 if Application.MessageBox('Начата погрузка?','Погрузка',MB_YESNO)=ID_YES then
 begin
 if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
  quHodkaM.Edit;
   quHodkaMLoadBegin.AsDateTime := GetDateTime;
  quHodkaM.Post;
 end;
end;

procedure TfmHodki.acLoadEndExecute(Sender: TObject);
begin
 if Application.MessageBox('Закончена погрузка?','Погрузка',MB_YESNO)=ID_YES then
 begin
 if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
  quHodkaM.Edit;
   quHodkaMLoadEnd.AsDateTime := GetDateTime;
  quHodkaM.Post;
 end;
end;

procedure TfmHodki.quHodkaMBeforeDelete(DataSet: TDataSet);
begin
 UpdateHodkaM.Apply(ukDelete);
end;

procedure TfmHodki.quHodkaMBeforePost(DataSet: TDataSet);
begin
 quHodkaMDriverName.AsString:=quHodkaMDriverNameLC.AsString;
 try
 if quHodkaM.State=dsInsert then
  begin
   if quHodkaMNom.AsInteger=0 then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('select Max(Nom) Nom '+
                    'from HodkaM         '+
                    'where (DateHodka=:DateHodka) and '+
                    '      (CarNo=:CarNo)             ');
     quWork.ParamByName('DateHodka').AsDate:=quHodkaMDateHodka.AsDateTime;
     quWork.ParamByName('CarNo').AsInteger:=quHodkaMCarNo.AsInteger;
     quWork.Open;
     quHodkaMNom.AsInteger:=quWork.FieldByName('Nom').AsInteger+1;
     quWork.Close;
    end;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(HodkaNo) HodkaNo '+
                  'from HodkaM                 ');
   quWork.Open;
   quHodkaMHodkaNo.AsInteger:=quWork.FieldByName('HodkaNo').AsInteger+1;
   quWork.Close;
   quHodkaMDateTimeInsert.AsDateTime := Data0.GetDateTime;
   quHodkaMUserInsertNo.AsInteger := Data0.UserNo;
//	 quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
//	 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
   UpdateHodkaM.Apply(ukInsert);
  end
 else
   begin
   	 quHodkaMUserUpdateNo.AsInteger      := Data0.UserNo;
 	   quHodkaMDateTimeUpdate.AsDateTime   := Data0.GetDateTime;
     UpdateHodkaM.Apply(ukModify);
   end;
 except
   MessageDlg('Не заданы необходимые значения' + #13'Повторите ввод', mtError, [mbOK], 0);
 end;
end;

procedure TfmHodki.quHodkaMNewRecord(DataSet: TDataSet);
begin
 quHodkaMDateHodka.AsDateTime:=Date();
 quHodkaMDateBegin.AsDateTime:=Date();
 quHodkaMDateEnd.AsDateTime:=Date();
 quHodkaMLoadBegin.AsDateTime:=Date();
 quHodkaMLoadEnd.AsDateTime:=Date();
 quHodkaMLocked.AsBoolean:=False;
 quHodkaMOptimized.AsBoolean:=False;
 quHodkaMDocumented.AsBoolean:=False;
 quHodkaMUnProfitable.AsBoolean:=False;
 quHodkaMTipNo.AsInteger := 1;
 quHodkaMLockedNakl.AsBoolean:= False;
 quHodkaMCarrierNo.AsInteger := 1;
end;

procedure TfmHodki.quHodkaDAfterDelete(DataSet: TDataSet);
begin
 if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
 fmHodki.quHodkaM.Edit;
 fmHodki.quHodkaMSumma.AsCurrency:=GetSummaHodka(fmHodki.quHodkaMHodkaNo.AsInteger);
// fmHodki.quHodkaMCountKeg.AsInteger:=dmDataModule.spGetSummaHodkaCountKeg.AsInteger;
 fmHodki.quHodkaM.Post;            
 dmDataModule.spGetSummaHodka.Close;
end;

procedure TfmHodki.quHodkaDBeforeDelete(DataSet: TDataSet);
begin
 if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
 quHodkaM.Edit;
 quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
 quHodkaMOptimized.AsBoolean := False;
 quHodkaM.Post;
 UpdateHodkaD.Apply(ukDelete);
end;

procedure TfmHodki.quHodkaDBeforePost(DataSet: TDataSet);
begin
 if quHodkaD.State=dsInsert then
  begin
   quHodkaDHodkaNo.AsInteger := quHodkaMHodkaNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DetailNo) DetailNo from HodkaD where HodkaNo=:HodkaNo');
   quWork.ParamByName('HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
   quWork.Open;
   quHodkaDDetailNo.AsInteger := quWork.FieldByName('DetailNo').AsInteger+1;
//   quHodkaDOrderNo.AsInteger  := quWork.FieldByName('DetailNo').AsInteger+1;
   quWork.Close;
   UpdateHodkaD.Apply(ukInsert);
   if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
   quHodkaM.Edit;
   quHodkaMOptimized.AsBoolean := False;
	 quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
	 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
   quHodkaM.Post;
  end
 else
  begin
  UpdateHodkaD.Apply(ukModify);
 { if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
   quHodkaM.Edit;
//     quHodkaMOptimized.AsBoolean := False;
   quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
	 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
   quHodkaM.Post;      } //11.02.2015
  end;

end;

procedure TfmHodki.quHodkaDNewRecord(DataSet: TDataSet);
begin
 quHodkaDDocIsOK.AsInteger:=0;
end;

procedure TfmHodki.quHodkaMCalcFields(DataSet: TDataSet);
begin
 if  quHodkaMSumma.AsFloat <> 0 then
     quHodkaMPercent.AsFloat := 100 * (quHodkaMCostHodka.AsFloat + quHodkaMCostExpedition.AsFloat) / quHodkaMSumma.AsFloat
 else quHodkaMPercent.AsFloat := 0;

end;
procedure TfmHodki.ViewSum;
var Sum, SumCars, CostAllHodki, CostAllExpeditors   : Double;
begin
 Sum := DBSumList1.SumCollection[0].SumValue;
 CostAllHodki := DBSumList1.SumCollection[1].SumValue;
 CostAllExpeditors := DBSumList1.SumCollection[2].SumValue;
 SumCars := DBSumList1.SumCollection[3].SumValue;
 StatusBar1.Panels[1].Text := format('%.2f',[Sum]);
 StatusBar1.Panels[3].Text := format('%.2f',[SumCars]);
 if SumCars <> 0 then
 StatusBar1.Panels[5].Text := format('%.2f',[100*(CostAllHodki+CostAllExpeditors)/SumCars])+' %'
   else StatusBar1.Panels[5].Text :=  '0 %';
end;


procedure TfmHodki.DBSumList1AfterRecalcAll(Sender: TObject);
begin
  ViewSum;
end;

procedure TfmHodki.quHodkaMLockedChange(Sender: TField);
begin
 if fmHodki.quHodkaM.State in [dsInsert,dsEdit]  then
 begin
 if (Data0.CodeAccess<>1) and
    (not quHodkaMLocked.AsBoolean) and (quHodkaM.State = dsEdit) then
  begin
   quHodkaM.RevertRecord;
   exit;
  end;
  if quHodkaMLocked.AsBoolean then
   begin
    if Application.MessageBox('Вы хотите заблокировать ходку? ','Блокировка',MB_YESNO)<>ID_YES then
    begin
      quHodkaM.RevertRecord;
      exit;
    end;
	  quHodkaMDateTimeLocked.AsDateTime := Data0.GetDateTime;
    quHodkaMUserLockedNo.AsInteger    := Data0.UserNo;
   end
  else
   begin
    if quHodkaM.State = dsEdit then
       begin
	      quHodkaMDateTimeUnLocked.AsDatetime  := Data0.GetDateTime;
        quHodkaMUserUnLockedNo.AsInteger  := Data0.UserNo;
       end;
   end;
 end;
end;

procedure TfmHodki.N5Click(Sender: TObject);
begin
  HistoryHodki(quHodkaMHodkaNo.AsInteger)
end;

procedure TfmHodki.DoShowHint(var HintStr: String; var CanShow: Boolean; var HintInfo: THintInfo);
var ACol,ARow : integer;
    Hour, Min, Sec, MSec: Word;

begin
  if HintInfo.HintControl = RxDBGrid1 then
  begin
    with HintInfo do
    begin
      HintStr := 'Не ездила';
      HintColor := clSilver;{ Changes only for this hint }
      HintMaxWidth := 120;{Hint text word wraps if width is greater than 120 }
//      Inc(HintPos.X, RxDBGrid1.Width); { Move hint to right edge }
      RxDBGrid1.SetFocus;
      RxDBGrid1.MouseToCell(CursorPos.X,CursorPos.Y,ACol,ARow);
//      HintInfo.HintStr := HintInfo.HintStr +  ' ('+IntToStr(CursorPos.X)+ ','+IntToStr(CursorPos.Y)+')'+  ' ('+IntToStr(ACol)+ ','+IntToStr(ARow)+')';
    //  if (ACol>0) and (ACol<=RxDBGrid1.Columns.Count) then RxDBGrid1.Row:=ARow;
      //если приехал, то синим
      DecodeTime(quHodkaMDateEnd.AsDateTime, Hour, Min, Sec, MSec);
      if not ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0))   then
       begin
//        HintColor := clNavy ;	//clBlue;
        HintStr := 'Приехала';
       end
      else
      begin
       //если уехал и не приехал, то зеленым
      DecodeTime(quHodkaMDateBegin.AsDateTime, Hour, Min, Sec, MSec);
      if not ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0))  then
        begin
//          HintColor:= clGreen;
          HintStr := 'В пути';
        end;
      end;

     end;
  end;
end;
procedure TfmHodki.FormCreate(Sender: TObject);
begin
  Application.ShowHint := True;
  Application.OnShowHint := DoShowHint;
  bmNS:=TBitmap.Create;
  bmNS.LoadFromResourceName(HInstance,'BM_NS');
  bmNotCar:=TBitmap.Create;
  bmNotCar.LoadFromResourceName(HInstance,'BM_NOTCAR');
  bmOpt:=TBitmap.Create;
  bmOpt.LoadFromResourceName(HInstance,'BM_OPT');
  bmLock:=TBitmap.Create;
  bmLock.LoadFromResourceName(HInstance,'BM_LOCK');
  bmDocumented:=TBitmap.Create;
  bmDocumented.LoadFromResourceName(HInstance,'BM_LIST');
  bmOK:=TBitmap.Create;
  bmOK.LoadFromResourceName(HInstance,'BM_OK');

end;


procedure TfmHodki.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmHodki.acHistoryExecute(Sender: TObject);
begin
  HistoryHodki(quHodkaMHodkaNo.AsInteger)
end;

procedure TfmHodki.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
var  Hour, Min, Sec, MSec: Word;
begin
   DecodeTime(quHodkaMDateBegin.AsDateTime, Hour, Min, Sec, MSec);
//    acBegin.Visible := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0));
    acBegin.Enabled := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0));
   DecodeTime(quHodkaMDateEnd.AsDateTime, Hour, Min, Sec, MSec);
//    acEnd.Visible := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (not acBegin.Enabled);
    acEnd.Enabled := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (not acBegin.Enabled);
   DecodeTime(quHodkaMLoadBegin.AsDateTime, Hour, Min, Sec, MSec);
//    acLoadBegin.Visible := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (acBegin.Enabled);
    acLoadBegin.Enabled := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (acBegin.Enabled);
   DecodeTime(quHodkaMLoadEnd.AsDateTime, Hour, Min, Sec, MSec);
//    acLoadEnd.Visible := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (not acLoadBegin.Enabled) and (acBegin.Enabled);
    acLoadEnd.Enabled := ((Hour=0) and (Min = 0) and (Sec = 0) and (MSec = 0)) and (not acLoadBegin.Enabled) and (acBegin.Enabled);
  if quHodkaM.IsEmpty then
    begin
     acBegin.Enabled := False;
     acEnd.Enabled := False;
     acLoadBegin.Enabled := False;
     acLoadEnd.Enabled := False;
     acHistory.Enabled := False;
    end;
  acEditNaklR.Enabled:= (quHodkaMIsHodkaAssembly.AsInteger = 2);
  acPrintHodka.Enabled:=  (quHodkaMIsHodkaAssembly.AsInteger = 1);
  acUnloadHodkaToExcel.Enabled:= Data0.EnableChangeRoute;
  acUnloadHodkaToSite.Enabled:= quHodkaMLockedNakl.AsBoolean;
//  acPrintList.Enabled:= Data0.EnableChangeRoute;

end;

procedure TfmHodki.quHodkaMAfterPost(DataSet: TDataSet);
begin
  if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
  quHodkaM.Edit;
  quHodkaMSumma.AsCurrency:=GetSummaHodka(fmHodki.quHodkaMHodkaNo.AsInteger);
  quHodkaMOstatokFuel.AsFloat := dmDataModule.GetOstatokFuel(fmHodki.quHodkaMDateHodka.AsDateTime,fmHodki.quHodkaMCarNo.AsInteger);
end;

procedure TfmHodki.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 case DataCol of
   5:begin
      if quHodkaMIsHodkaAssembly.AsInteger = 2 then   begin
        if (gdSelected in State) or (gdFocused in State)then
         RxDBGrid1.Canvas.Brush.Color := clHighlight
        else
         RxDBGrid1.Canvas.Brush.Color := clRed;
        RxDBGrid1.Canvas.FillRect(Rect);
      end  ;
      if quHodkaMIsHodkaAssembly.AsInteger = 1 then   begin
        if (gdSelected in State) or (gdFocused in State)then
         RxDBGrid1.Canvas.Brush.Color := clHighlight
        else
         RxDBGrid1.Canvas.Brush.Color := clGreen;
        RxDBGrid1.Canvas.FillRect(Rect);
      end  ;
     end;
   4: if quHodkaMLockedNakl.AsBoolean  then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmOK);
    end;

   3: if quHodkaMOptimized.AsBoolean  then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmOpt);
    end;
   2: if quHodkaMLocked.AsBoolean  then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmLock);
    end;
   1: if quHodkaMOur.AsBoolean  then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmNS);
    end;
   0: begin
        if quHodkaMNotCar.AsBoolean then
        begin
         RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmNotCar);
        end;
        if not quHodkaMDocumented.IsNull then
          if quHodkaMDocumented.AsBoolean then
            begin
             RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmDocumented);
            end;
      end;
 end;

end;

procedure TfmHodki.quHodkaMFuelChange(Sender: TField);
var OldValue, NewValue : double;
begin
  if not VarIsNull(quHodkaMFuel.OldValue) then OldValue := quHodkaMFuel.OldValue
                                      else OldValue := 0;
  if not VarIsNull(quHodkaMFuel.NewValue) then NewValue := quHodkaMFuel.NewValue
                                      else NewValue := 0;
  if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then quHodkaM.Edit;
  quHodkaMOstatokFuel.AsFloat := dmDataModule.GetOstatokFuel(fmHodki.quHodkaMDateHodka.AsDateTime,fmHodki.quHodkaMCarNo.AsInteger)+
  OldValue-NewValue;
end;

procedure TfmHodki.quHodkaMAddFuelChange(Sender: TField);
var OldValue, NewValue : double;
begin
  if not VarIsNull(quHodkaMAddFuel.OldValue) then OldValue := quHodkaMAddFuel.OldValue
                                         else OldValue := 0;
  if not VarIsNull(quHodkaMAddFuel.NewValue) then NewValue := quHodkaMAddFuel.NewValue
                                         else NewValue := 0;
  if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then quHodkaM.Edit;
  quHodkaMOstatokFuel.AsFloat := dmDataModule.GetOstatokFuel(fmHodki.quHodkaMDateHodka.AsDateTime,fmHodki.quHodkaMCarNo.AsInteger)-
  OldValue+NewValue;
end;

procedure TfmHodki.acEditExecute(Sender: TObject);
var HodkaNo : integer;
begin
 HodkaNo:=quHodkaMHodkaNo.AsInteger;
 if HodkaNo <= 0 then Exit;
  EditHodka;
  DBSumList1.RecalcAll;
 quHodkaM.Locate('HodkaNo',HodkaNo,[]);
end;

procedure TfmHodki.acInsertExecute(Sender: TObject);
var HodkaNo : integer;
begin
// if not ConditionEditHodka then exit;
 HodkaNo:=quHodkaMHodkaNo.AsInteger;
  quHodkaM.Append;
  EditHodka;
  DBSumList1.RecalcAll;
 quHodkaM.Locate('HodkaNo',HodkaNo,[]);
end;

procedure TfmHodki.acDeleteExecute(Sender: TObject);
begin
//if not ConditionEditHodka then exit;
if not quHodkaMLocked.AsBoolean then
   begin
    if Application.MessageBox('Удалить ходку? ','Внимание!',MB_YESNO)=ID_YES then
     begin
      quHodkaM.Delete;
      DBSumList1.RecalcAll;
     end;
   end
   else Application.MessageBox('Ходка заблокирована, удалить ее нельзя! ','Внимание!',MB_OK);
end;

procedure TfmHodki.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_SPACE:RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
 end;
end;

procedure TfmHodki.acPrintZajavaExecute(Sender: TObject);
var
 i:integer;
 HodkaS:string;
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   ShowMessage('Ни одна ходка не выбрана!');
   exit;
  end;
 HodkaS:='';
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quHodkaM.Bookmark:=RxDBGrid1.SelectedRows[i];
   HodkaS:=HodkaS+quHodkaMHodkaNo.AsString+',';
  end;

 if HodkaS<>'' then
  begin
   HodkaS:='('+Copy(HodkaS,1,Length(HodkaS)-1)+')';
   ZajavaNaPerevezennja(HodkaS);
  end;


end;

function TfmHodki.ConditionEditHodka: boolean;
begin
   ConditionEditHodka:= data0.CodeAccess <=3 ;
end;

procedure TfmHodki.EnableEditHodka;
begin
 if data0.CodeAccess > 3 then begin
  acInsert.Enabled    := false; 
  acDelete.Enabled    := false;
  acBegin.Enabled     := false;
  acBegin.Visible     := false;
  acEnd.Enabled       := false;
  acEnd.Visible       := false;
  acLoadBegin.Enabled := false;
  acLoadBegin.Visible := false;
  acLoadEnd.Enabled   := false;
  acLoadEnd.Visible   := false;
 end;
 acAutoCreateHodki.Enabled:= data0.EnableChangeRoute;  
end;

procedure TfmHodki.acEditNaklRExecute(Sender: TObject);
begin
 {if quHodkaMIsHodkaAssembly.AsInteger = 0 then begin
  Application.MessageBox('Ходка еще не собрана на складе','Внимание!',MB_OK);
  exit;
 end;
 if quHodkaMIsHodkaAssembly.AsInteger = 1 then begin
  Application.MessageBox('Корректировка расходных накладных не требуется','Внимание!',MB_OK);
  exit;
 end;}
 EditNaklRFromHodka(quHodkaMHodkaNo.AsInteger) ;


end;

procedure TfmHodki.acPrintHodkaExecute(Sender: TObject);
begin
 PrintHodka(quHodkaMHodkaNo.AsInteger);
{ try
 quHodkaDForPrint.ParamByName('@HodkaNo').AsInteger :=quHodkaMHodkaNo.AsInteger;
 quHodkaDForPrint.Open;
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do
  begin

   quHodkaDForPrint.Next;
  end;
 finally
 quHodkaDForPrint.Close;
 end;
   }
end;

procedure TfmHodki.acAutoCreateHodkiExecute(Sender: TObject);
var
 Period:TPeriodDate;
 fmEditHodka: TfmEditHodka;
begin
 fmEditHodka:= TfmEditHodka.Create(Application);
 if Application.MessageBox('Вы хотите создать ходки на основании маршрутов? ','Внимание!',MB_YESNO)=ID_YES then
  begin
   try
   Period:=ZapDate(0);
   if Period[1]=0 then exit;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CarNo FROM Cars WHERE CarNo = -1');
   quWork.Open;
   if quWork.RecordCount = 0 then
    begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT Cars(CarNo,CarName,NotCar) VALUES(-1,''Авторасчет'',1) ');
     quWork.ExecSQL;
    end;
   quRoutesOnData.Close;
   quRoutesOnData.ParamByName('Date').AsDate:= Period[1];
   quRoutesOnData.Open ;

   while not quRoutesOnData.Eof do
    begin
     quHodkaM.Append;
     quHodkaMCarNo.AsInteger:=-1;
     quHodkaMDateHodka.AsDateTime:= Period[1];
     quHodkaMRouteId.AsInteger:=quRoutesOnDataRouteId.AsInteger;
     quHodkaM.Post;
     fmEditHodka.AddNaklToHodka(3);
     quRoutesOnData.Next;
    end;

   quHodkaM.Close;
   quHodkaM.Open;
   quHodkaM.First;
   finally
   quRoutesOnData.Close;
   quWork.Close;
   quHodkaD.Close;
   fmEditHodka.Free;
   end;
  end;
end;

procedure TfmHodki.acPrintListExecute(Sender: TObject);
var i: integer;
    HodkaNo:integer;

begin
 For i:= 0 to quHodkaM.FieldCount-1 do
  if quHodkaM.Fields[i].Origin <> '' then
   quHodkaM.Fields[i].Tag := 1;

 HodkaNo:=quHodkaMHodkaNo.AsInteger;
 quHodkaM.DisableControls;
 Screen.Cursor:=crHourGlass;
 try
 CreateAndShowExcelFilterColumn('Список ходок','1',quHodkaM);
 finally
 quHodkaM.Locate('HodkaNo',HodkaNo,[]);
 quHodkaM.EnableControls;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmHodki.acUnloadHodkaToExcelExecute(Sender: TObject);
begin
   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spReportNaklRinHodka.ParamByName('@Where').AsString  := ' HodkaM.HodkaNo = '+quHodkaMHodkaNo.AsString;;
     spReportNaklRinHodka.ParamByName('@Mode').AsSmallInt := 3;
     spReportNaklRinHodka.Open;
     CreateAndShowExcel('Ходка код '+quHodkaMHodkaNo.AsString+' от '+FormatDateTime('YYYYMMdd',quHodkaMDateHodka.AsDateTime), '1',spReportNaklRinHodka);
   end;    // with
   finally
     fmOtchet4.spReportNaklRinHodka.Close;
     fmOtchet4.Free;
   end;

end;

procedure TfmHodki.acLoadFactExecute(Sender: TObject);
const
 xlCellTypeLastCell = $0000000B;
var
 ExcelApp, ExcelSheet: OLEVariant;
 MyMass: Variant;
 x, y,i: Integer;
 fmt: TFormatSettings;
 DateBegin, DateEnd: TDateTime;
 DistanceKM: Double;
begin
// Application.MessageBox('Загрузка из Excel-файла.','Внимание!',MB_ICONINFORMATION);
// Обрабатываемый файл должен иметь строку заголовка и состоять из 4-х колонок:
//   в первой    - любой текст;
//   во второй   - код торговой точки или слово "склад" для обозначения выезда со склада и заезда на склад;
//   в третьей   - фактическое время посещения торговой точки или время выезда и заезда на склад
//   в четвертой - проденное расстояние до этой точки от предыдущей точки
 if OpenDialog1.Execute then
  begin
   try
    try
      ExcelApp := CreateOleObject('Excel.Application');
    except
      raise Exception.Create('Ощибка запуска Excel');
    end;
    ExcelApp.Workbooks.Open(OpenDialog1.FileName);
    ExcelSheet := ExcelApp.Workbooks[1].WorkSheets[1];
    ExcelSheet.Cells.SpecialCells(xlCellTypeLastCell).Activate;
    x := ExcelApp.ActiveCell.Row;
    y := 4; //ExcelApp.ActiveCell.Column;
    MyMass := ExcelApp.Range['A1', ExcelApp.Cells.Item[X, Y]].Value;
    ExcelApp.Quit;
   finally
    ExcelApp := Unassigned;
    ExcelSheet := Unassigned;
   end;

   {for i:=1 to x do
    for j:=1 to y do
     ShowMessage(MyMass[i,j]);}
   try
    quHodkaD.ParamByName('@HodkaNo').AsInteger:= quHodkaMHodkaNo.AsInteger;
    quHodkaD.Open;

    // определяем время начала и окончания ходки, а также расстояние по ходке
    fmt.ShortDateFormat:='yyyy-mm-dd';
    fmt.DateSeparator  :='-';
    fmt.LongTimeFormat :='hh:nn:ss';
    fmt.TimeSeparator  :=':';

    DistanceKm:=0;
    DateBegin :=0;
    DateEnd   :=0;

    if MyMass[2,2] = 'Склад' then
     DateBegin:= StrToDateTime(MyMass[2,3],fmt);

    for i:=3 to x do     // первая строка файла - заголовок, вторая - выезд со склада, считаем с третьей
     begin
      if MyMass[i,1] <> '' then
       DistanceKm:= DistanceKm + StrToFloat(MyMass[i,4]);
      if MyMass[i,2] = 'Склад' then
       begin
        DateEnd:= StrToDateTime(MyMass[i,3],fmt);
        break;
       end
     end ;

    if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
      quHodkaM.Edit;
    if DateBegin <> 0 then
     quHodkaMDateBegin.AsDateTime := DateBegin;
    if DateEnd <> 0   then
     quHodkaMDateEnd.AsDateTime   := DateEnd;
    quHodkaMDistanceKM.AsCurrency:= DistanceKm;
    quHodkaM.Post;


    // записываем фактическое время по каждой торговой точке ходки
    while not quHodkaD.Eof do
     begin
      for i:=2 to x do
        if (Copy(MyMass[i,2],AnsiPos('_',MyMass[i,2])+1,100) = quHodkaDTradePointNo.AsString) and (MyMass[i,3] <> '')   then    // код точки в файле может быть в двух форматах:
                                                                                                                                // <КодТочки> или <КодХодки>_<КодТочки>
         begin
          quHodkaD.Edit;
          quHodkaDFactDlvTime.AsDateTime := StrToDateTime(MyMass[i,3],fmt);
          quHodkaD.Post;
         end;
      quHodkaD.Next;
     end
   finally
    quHodkaD.Close;
   // quWork2.Close;
   end;
  end;

end;

procedure TfmHodki.acUnloadHodkaToSiteExecute(Sender: TObject);
var
 Url,token, eid, imei, unitId, tmpstr1, tmpstr2, ErrorText,resourceId: string;
 ResultData, Resulttext:TStringList;
 RequestBody: TStringStream;
 http: THTTPSend;
 JsonObject, GContact, json,json_main: ISuperObject;
// JsonArray: TSuperArray;
 i:integer;
  OldDecimalSeparator:char;
begin
 http:=THTTPSend.Create;
 ResultData := TStringList.Create;
 ResultText := TStringList.Create;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;

 try
 // получить токен для авторизации на Wialon
 token := GetToken();
 if token = '' then
  begin
    MessageDlg('Не задан token!', mtError, [mbOK], 0);
    exit;
  end;

 //получить уникальный идентификатор сессии на Wialon по токену
 eid:= GetEid(token, ErrorText);
 if eid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора сессии. Получен json:' + Utf8ToAnsi(ErrorText)  , mtError, [mbOK], 0);
   exit;
  end ;

 // получение идентификатора учетной записи
 resourceId := GetResourceId(eid, ErrorText);
 if resourceId = '' then
  begin
   MessageDlg('Ошибка получения идентификатора ресурса. Получен json:' + Utf8ToAnsi(ErrorText)  , mtError, [mbOK], 0);
   exit;
  end ;


 // получение идентификатора автомобиля по IMEI
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT RTRIM(LTRIM(ISNULL(Imei,''''))) Imei FROM Cars WHERE CarNo = :CarNo');
 quWork.Prepare;
 quWork.ParamByName('CarNo').AsInteger := quHodkaMCarNo.AsInteger;
 quWork.Open;
 imei := quWork.FieldByName('Imei').AsString;
 if imei = '' then
  begin
    MessageDlg('Не задан IMEI автомобиля.' , mtError, [mbOK], 0);
    exit;
  end;

 unitId:=GetUnitId(imei,eid);
 if unitid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора автомобиля по IMEI (3). IMEI '+imei+' не существует в системе Wialon' , mtError, [mbOK], 0);
   exit;
  end;


// запись маршрута на виалон
  ResultText.Add('Запись маршрута на виалон:'+#13#10);

  try // поиск накладных, адреса доставки которых непривязаны к базе торговых точек
  quHodkaD.Close;
  quHodkaD.ParamByName('@HodkaNo').AsInteger:= quHodkaMHodkaNo.AsInteger;
  quHodkaD.Open;
  while not quHodkaD.Eof do
   begin
    if quHodkaDTradePointNo.AsInteger <=0 then
      ResultText.Add(quHodkaDName.AsString+' | '+quHodkaDAddress.AsString+ ' не привязана к базе торговых точек. Информация по данному адресу доставки не будет загружена на сайт');
    quHodkaD.Next;
   end;
  finally
  quHodkaD.Close;
  end;
  ResultText.Add(#13#10);

  DecimalSeparator:='.';
  fmOtchet4:= TfmOtchet4.Create(Application);
  try
  with fmOtchet4 do
  begin
    spReportNaklRinHodka.ParamByName('@Where').AsString  := ' HodkaM.HodkaNo = '+quHodkaMHodkaNo.AsString;;
    spReportNaklRinHodka.ParamByName('@Mode').AsSmallInt := 4;
    spReportNaklRinHodka.Open;
    ResultText.Add('В ходке '+IntToStr(spReportNaklRinHodka.RecordCount-2)+' торговых точки(ек)');        // -2 т.к. две точки добавлены искуственно, это склад выезд и склад заезд
    i:=0;
    json_main:= SA([]);
    while not spReportNaklRinHodka.Eof do
     begin
      if (spReportNaklRinHodka.FieldByName('GeoWidth').AsFloat <> 0) and (spReportNaklRinHodka.FieldByName('GeoLongitude').asFloat <> 0) then
       begin

         json := SO;
         json.i['tf'] := spReportNaklRinHodka.FieldByName('PlanDlvTime').AsInteger;                       // начало интервала доставки
         json.i['tt'] := spReportNaklRinHodka.FieldByName('PlanDlvTime1').AsInteger;                      // конец интервала доставки
         json.d['x'] :=  spReportNaklRinHodka.FieldByName('GeoLongitude').AsFloat;                        // долгота
         json.d['y'] :=  spReportNaklRinHodka.FieldByName('GeoWidth').AsFloat;                            // широта
         json.O['p'] := SO;
         json.O['p'].S['n'] := AnsiToUTF8(spReportNaklRinHodka.FieldByName('TradePointName').AsString);   // имя клиента
         json.O['p'].S['a'] := AnsiToUTF8(spReportNaklRinHodka.FieldByName('Address').AsString);          // адрес
         json.O['p'].I['w'] := spReportNaklRinHodka.FieldByName('Weight').AsInteger;                      // вес, в кг
         json.O['p'].D['c'] := spReportNaklRinHodka.FieldByName('Summa').AsCurrency;                      // стоимость
         json.O['p']['r'] := SO;
         json.O['p']['r'].I['vt'] := spReportNaklRinHodka.FieldByName('PlanDlvTime').AsInteger;           // планируемое время посещения
         json.S['n'] := spReportNaklRinHodka.FieldByName('TradePointNo').AsString;                        // имя заявки (код маршрута + код ТТ)

         json_main.AsArray.o[i] :=json ;
         inc(i);
       end
      else
       ResultText.Add('Для точки "'+ spReportNaklRinHodka.FieldByName('TradePointName').AsString+'" не заданы координаты в базе торговых точек. Точка игнорирована');
      spReportNaklRinHodka.Next;
     end

  end;    // with
  finally
    fmOtchet4.spReportNaklRinHodka.Close;
    fmOtchet4.Free;
  end;

  if not Assigned(json_main) then
   begin
    ResultText.Add(#13#10+'Нет точек для отправки на сайт!');
    exit;
   end;


 http.Clear;
 http.Document.Clear;
 url:='https://logistics.wialon.com/api/route';
 RequestBody:= TStringStream.Create('');
 RequestBody.WriteString('data='+json_main.AsString);
// RequestBody.WriteString('data=[{"y":50.002304,"x":36.303514,"p":{"r":{"vt":1490101247},"n":"Customer","a":"'+AnsiToUTF8('Test3')+'"},"n":"333_111","tt":1490115600,"tf":1490086800}]');
 RequestBody.WriteString('&unitId='+unitId+'&resourceId='+resourceId+'&token='+token);

 http.MimeType:= 'application/x-www-form-urlencoded'; //'application/json';
 http.Document.LoadFromStream(RequestBody);

// http.Document.SaveToFile(ExtractFilePath(ParamStr(0))+'111.txt');

 if http.HTTPMethod('post',url) then
  begin
    ResultData.Clear;
    ResultData.LoadFromStream(http.Document);
    memo1.lines.Add(ResultData.Text);
  end
 else
  begin
   MessageDlg('Ошибка отправки данных на Wialon (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка отправки данных на Wialon (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 if Assigned(JsonObject) then
  JsonObject.Clear();
 JsonObject := SO(ResultData.Text);
 if JsonObject.I['error'] <> 0 then
  begin
   MessageDlg('Ошибка загрузки данных на Wialon (3).'+ ResultData.Text, mtError, [mbOK], 0);
  // exit;
  end;

 tmpstr2:= '';
 tmpstr1 := JsonObject.S['detail'];
 for i:=1 to length(tmpstr1) do
  if (tmpstr1[i] in ['0'..'9']) then
    tmpstr2:=tmpstr2+tmpstr1[i];

 ResultText.Add(#13#10+'Создан маршрут на сайте Wialon с '+tmpstr2+ ' точками' );
 ShowText(ResultText,'Выгрузка маршрута');

 finally
 DecimalSeparator:=OldDecimalSeparator;
 FreeAndNil(ResultData);
 FreeAndNil(ResultText);
 FreeAndNil(RequestBody);
 JsonObject:=nil;
// JsonArray:=nil;
 json:=nil;
 json_main:=nil;
 GContact:=nil;
 http.Free;
 end;
end;

function GetToken():string;  // получить token для авторизации на сайте Виалон
var Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 try
 Result := Ini.ReadString('Wialon','token','1') ; //'"58b35baeab31b2ebae12c336450ec11e3375A97DA7A28F8F6245BCDA1A64654F0CFE0515"';
 if length(Result) < 72 then
  begin
//   MessageDlg('Не задан token!', mtError, [mbOK], 0);
   Result:='';
  end;

 finally
 Ini.Free;
 end;
end;

function GetEId( token:string;var ErrorText:string  ):string;  //получить уникальный идентификатор сессии на Wialon по токену
var
 url:string;
 JsonObject: ISuperObject ;
 http:THTTPSend;
 ResultData:TStringList;
begin
 http:=THTTPSend.Create;
 ResultData := TStringList.Create;

 try
 Result:='';
 url:= 'https://hst-api.wialon.com/wialon/ajax.html?svc=token/login&&params={"token":"'+token+'","fl":1}';
 if http.HTTPMethod('post',url) then
  begin
   ResultData.LoadFromStream(http.Document);
 //  memo1.lines.Add(ResultData.Text);
  end
 else
  begin
   MessageDlg('Ошибка выполнения post-запроса при получении идентификатора сессии. Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;
 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка получения идентификатора сессии. ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 JsonObject := SO(ResultData.Text);
 Result:= JsonObject.s['eid'];
 ErrorText:=ResultData.Text;

 finally
 FreeAndNil(ResultData);
 JsonObject:=nil;
 http.Free;
 end;
end;

function GetUnitId(imei:string; eid:string):string ;  // получение идентификатора автомобиля по IMEI
var
 url:string;
 JsonObject,GContact: ISuperObject ;
 JsonArray: TSuperArray;
 http:THTTPSend;
 ResultData:TStringList;

begin
 http:=THTTPSend.Create;
 ResultData := TStringList.Create;
 Result:='';
 try
 url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/search_items&params={"spec":{"itemsType":"avl_unit","propName":"sys_name|sys_unique_id|sys_id","propValueMask":"'+imei+'","sortType":"sys_name"},"force":1,"flags":1,"from":0,"to":0}&sid=' +eid;
 if http.HTTPMethod('post',url) then
  begin
    ResultData.LoadFromStream(http.Document);
 //   memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка получения идентификатора автомобиля по IMEI (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка получения идентификатора автомобиля по IMEI (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 if Assigned(JsonObject) then
   JsonObject.Clear();
 JsonObject := SO(ResultData.Text);
 JsonArray := JsonObject.A['items'];
 if (Assigned(JsonArray)) and (JsonArray.Length >0)  then
      begin
        GContact := JsonArray.O[0];
        Result:= GContact.S['id'];
//        memo1.lines.Add('3');
//        Memo1.Lines.Add('unitId='+unitId);
      end;

 finally
 FreeAndNil(ResultData);
 JsonObject:=nil;
// JsonArray:=nil;
 GContact:=nil;
 http.Free;
 end;
end;

function GetResourceId(eid:string; var ErrorText:string):string;  // получение идентификатора ресурса (идентификатор учетной записи в виалон)
var
 url,WialonLogin:string;
 JsonObject, GContact: ISuperObject ;
 JsonArray: TSuperArray;
 http:THTTPSend;
 ResultData:TStringList;
 Ini: TIniFile;
 RequestBody: TStringStream;
begin
 http:=THTTPSend.Create;
 ResultData := TStringList.Create;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Result:='';

 try
 WialonLogin := Ini.ReadString('Wialon','Login','');
 if WialonLogin = '' then
  begin
   MessageDlg('Не задано имя пользователя Wialon в настройках программы ', mtError, [mbOK], 0);
   exit;
  end ;

 url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/search_items';
 RequestBody:= TStringStream.Create('');
 RequestBody.WriteString('params={"spec":{"itemsType":"avl_resource","propName":"sys_name|sys_unique_id|sys_id|sys_billing_account_guid|rel_is_account","propValueMask":"'+AnsiToUtf8(WialonLogin)+'","propType":"","sortType":"sys_name"},"force":1,"flags":1,"from":0,"to":0}');
 RequestBody.WriteString('&sid='+eid);

 http.MimeType:= 'application/x-www-form-urlencoded'; //'application/json';
 http.Document.LoadFromStream(RequestBody);
 if http.HTTPMethod('post',url) then
  begin
    ResultData.LoadFromStream(http.Document);
  //  fmHodki.memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка получения идентификатора ресурса (код учетной записи) (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка получения идентификатора ресурса (код учетной записи) (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 JsonObject := SO(ResultData.Text);
 JsonArray := JsonObject.A['items'];
 if (Assigned(JsonArray)) and (JsonArray.Length >0)  then
      begin
        GContact := JsonArray.O[0];
        Result:= GContact.S['id'];
      end;
 ErrorText:=ResultData.Text;

 finally
 FreeAndNil(ResultData);
 FreeAndNil(RequestBody);
 JsonObject:=nil;
 GContact:=nil;
// JsonArray:=nil;
 http.Free;
 Ini.Free;
 end;
end;

function DateTimeToUnix(ConvDate: TDateTime): Longint;
const
   // Sets UnixStartDate to TDateTime of 01/01/1970
  UnixStartDate: TDateTime = 25569.0;
var DateDiff: integer;
begin
 { fmHodki.quWork.Close;
  fmHodki.quWork.SQL.Clear;
  fmHodki.quWork.SQL.Add('SELECT DATEDIFF(s,GETDATE(),GETUTCDATE()) as dateDiff ');
  fmHodki.quWork.Open;
  DateDiff:= fmHodki.quWork.FieldByName('dateDiff').AsInteger;   // смещение за счет часового пояса
 }
  Result := Round((ConvDate - UnixStartDate) * 86400);
end;


procedure TfmHodki.test1Click(Sender: TObject);
{var
 Url,token, eid, imei, unitId, ErrorText,resourceId: string;
 ResultData :TStringList;
 RequestBody: TStringStream;
 http: THTTPSend;
 JsonObject, GContact, json,json_main: ISuperObject;
 JsonArray: TSuperArray;
 i:integer;
 DateBegin, DateEnd: Longint;
 tmp: string;     }
begin
{ http:=THTTPSend.Create;
 ResultData := TStringList.Create;

 // получить токен для авторизации на Wialon
 token := GetToken();
 if token = '' then
  begin
    MessageDlg('Не задан token!', mtError, [mbOK], 0);
    exit;
  end;

 //получить уникальный идентификатор сессии на Wialon по токену
 eid:= GetEid(token, ErrorText);
 if eid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора сессии. Получен json:' + ErrorText  , mtError, [mbOK], 0);
   exit;
  end ;

 // получение идентификатора автомобиля по IMEI
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT RTRIM(LTRIM(ISNULL(Imei,''''))) Imei FROM Cars WHERE CarNo = :CarNo');
 quWork.Prepare;
 quWork.ParamByName('CarNo').AsInteger := quHodkaMCarNo.AsInteger;
 quWork.Open;
 imei := quWork.FieldByName('Imei').AsString;
 if imei = '' then
  begin
    MessageDlg('Не задан IMEI автомобиля.' , mtError, [mbOK], 0);
    exit;
  end;

 unitId:=GetUnitId(imei,eid);
 if unitid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора автомобиля по IMEI (3). IMEI '+imei+' не существует в системе Wialon' , mtError, [mbOK], 0);
   exit;
  end;

 // получение идентификатора учетной записи
 resourceId := GetResourceId(eid, ErrorText);
 if resourceId = '' then
  begin
   MessageDlg('Ошибка получения идентификатора ресурса. Получен json:' + ErrorText  , mtError, [mbOK], 0);
   exit;
  end ;      }

 // все идентификаторы   ///////////
// memo1.lines.Add('Получить данные');
// http.Clear;
// http.Document.Clear;
// url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/batch&sid='+eid ;
// RequestBody:= TStringStream.Create('');
// tmp:='';
// tmp:=tmp+'params={"params":[{"svc":"report/cleanup_result","params":{}},{"svc":"report/exec_report","params":{"reportResourceId":'+resourceId+',"reportTemplateId":0,"reportTemplate":{"id":0,"n":"Заявки","ct":"avl_unit","p":"","tbl":' ;
// tmp:=tmp+'[{"l":"Статистика","n":"unit_stats","c":"","cl":"","sl":"Address,Time Format","s":"address_format,time_format,us_units","f":0,"sch":{"y":0,"m":0,"w":0,"f1":0,"f2":0,"t1":0,"t2":0},"p":"{\"address_format\":\"960495616_10_5\",' ;
// tmp:=tmp+'\"time_format\":\"%Y-%m-%E_%H:%M:%S\",\"us_units\":0}"},';
// tmp:=tmp+'{"l":"orders","n":"unit_orders","c":"","cl":"","sl":"[\"Всего заявок\",\"Планируемый пробег в заявках\",\"Фактический пробег в заявках\",\"Ср. время на заявку (расчетное)\",\"Ср. время на заявку (фактическое)\",' ;
// tmp:=tmp+'\"Ср. вес заявки\",\"Ср. стоимость заявки\",\"Ср. расход топлива на заявку\",';
// tmp:=tmp+'\"Потрачено топлива в заявках\",\"Общий вес заявок\",\"Общая стоимость заявок\"]","s":"[\"count\",\"mileage_plan\",\"mileage_fact\",\"avg_duration_plan\",\"avg_duration_fact\",\"avg_weight\",\"avg_cost\",';
// tmp:=tmp+'\"avg_consumpion\",\"consumption_fact\",\"weight\",\"cost\"]","f":0,"sch":';
// tmp:=tmp+'{"y":0,"m":0,"w":0,"f1":0,"f2":0,"t1":0,"t2":0},"p":""},{"l":"Заявки","n":"unit_orders","c":"name,driver,client_name,time_fact,time_plan,duration_plan,mileage_plan,mileage_fact,deviation,weight,cost,address,';
// tmp:=tmp+'status,volume,comment","cl":"Имя,Водитель,Клиент,Фактическое время прибытия,Расчетное ';
// tmp:=tmp+'время прибытия,Планируемое время до точки,Планируемый пробег,Фактический пробег,Отклонение,Вес,Стоимость,Адрес,Статус,Объем,Комментарий","sl":"","s":"","f":272,"sch":{"y":0,"m":0,"w":0,"f1":0,"f2":0,"t1":0,"t2":0},';
// tmp:=tmp+'"p":"{\"grouping\":\"{\\\\\"type\\\\\":\\\\\"route_id\\\\\"}\", \"order_filter\":';
// tmp:=tmp+'\"0\"}"}]},"reportObjectId":'+unitId+',"reportObjectSecId":0,"interval":{"from":1534194000,"to":1534280400,"flags":16777216}}},{"svc":"report/select_result_rows","params":{"tableIndex":0,"config":{"type":"range","data":{"from":0,"to":65535,"level":1,"rawValues":1}}}}],"flags":0}';
// RequestBody.WriteString(AnsiToUtf8(tmp));

// RequestBody.WriteString('&sid='+eid);
// http.Document.LoadFromStream(RequestBody);

// http.MimeType:= 'application/x-www-form-urlencoded';

// memo1.lines.Add(Utf8ToAnsi(RequestBody.DataString));
// url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/login&params={"user":"'+AnsiToUtf8('Доставка БИР')+'","password":"0677030307"}';
// url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/get_account_data&params={"type":2}&sid='+eid;
// url:= 'http://logistics.wialon.com/api/routes?resourceId='+resourceId+'&unitId1='+unitId+'&token='+token+'&from=1534194000&to=1534280400';

 // глобальный поиск
 //url:='https://hst-api.wialon.com/wialon/ajax.html?svc=core/search_items';
 //RequestBody:= TStringStream.Create('');
 //RequestBody.WriteString('params={"spec":{"itemsType":"avl_unit","propName":"sys_name|sys_unique_id|sys_id|sys_billing_account_guid|rel_is_account","propValueMask":"","propType":"","sortType":"sys_name"},"force":1,"flags":1,"from":0,"to":0}');
 //RequestBody.WriteString('&sid='+eid);
 //http.MimeType:= 'application/x-www-form-urlencoded'; //'application/json';
 //http.Document.LoadFromStream(RequestBody);
 //

// DateBegin:=DateTimeToUnix(quHodkaMDateHodka.AsDateTime); // дата ходки в формате unix timestamp  (смещение в секундах)
// DateEnd  := DateBegin+ 24*60*60-1;
// ShowMessage( IntToStr(DateBegin)+' '+ IntToStr(DateEnd)  );

 //url:='https://hst-api.wialon.com/wialon/ajax.html?svc=report/exec_report&sid='+eid;
 //RequestBody:= TStringStream.Create('');
 //http.MimeType:= 'application/x-www-form-urlencoded';
 //RequestBody.WriteString('params={"reportResourceId":'+resourceId+',"reportTemplateId":2,"reportTemplate":null,"reportObjectId":'+unitId+',"reportObjectSecId":0,"interval":{"flags":16777216,"from":'+IntToStr(DateBegin)+',"to":'+IntToStr(DateEnd)+'},"reportObjectIdList":[]}');
 //RequestBody.WriteString('&sid='+eid);
 //http.Document.LoadFromStream(RequestBody);

  {
 if http.HTTPMethod('post',url) then
  begin
    ResultData.Clear;
    ResultData.LoadFromStream(http.Document);
    memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка отправки данных на Wialon (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка отправки данных на Wialon (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;
  }

 //http.Clear;
 //http.Document.Clear;
 //url:='https://hst-api.wialon.com/wialon/ajax.html?svc=report/select_result_rows&sid='+eid;
 //RequestBody:= TStringStream.Create('');
 //http.MimeType:= 'application/x-www-form-urlencoded';
 //RequestBody.WriteString('params={"tableIndex":0,"config":{"type":"row","data":{"rows":["0"],"level":0}}}');
 //RequestBody.WriteString('&sid='+eid);
 //http.Document.LoadFromStream(RequestBody);
 {
  if http.HTTPMethod('post',url) then
  begin
    ResultData.Clear;
    ResultData.LoadFromStream(http.Document);
    memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка отправки данных на Wialon (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка отправки данных на Wialon (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;
       }
  /////////////////////////////

end;


procedure TfmHodki.N10Click(Sender: TObject);
var
 Url,token, eid, imei, unitId,ErrorText,resourceId,TradePointNo,ReportId: string;
 ResultData:TStringList;
 RequestBody: TStringStream;
 http: THTTPSend;
 JsonObject : ISuperObject;
 JsonArray, TradePoint: TSuperArray;
 i, KolTP:integer;
 DateBegin, DateEnd: Longint;
 DateBeginHodka, DateEndHodka: TDateTime;
// tmp: string;
 fmt: TFormatSettings;
 Ini: TIniFile;
 DistanceKM: Double;
 OldDecimalSeparator: char;
begin

 http:=THTTPSend.Create;
 ResultData := TStringList.Create;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 OldDecimalSeparator:=SysUtils.DecimalSeparator;

 try
 ReportId := Ini.ReadString('Wialon','ReportId','');
 if ReportId = '' then
  begin
    MessageDlg('Не задан номер шаблога отчета!', mtError, [mbOK], 0);
    exit;
  end;


 // получить токен для авторизации на Wialon
 token := GetToken();
 if token = '' then
  begin
    MessageDlg('Не задан token!', mtError, [mbOK], 0);
    exit;
  end;

 //получить уникальный идентификатор сессии на Wialon по токену
 eid:= GetEid(token, ErrorText);
 if eid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора сессии. Получен json:' + Utf8ToAnsi(ErrorText)  , mtError, [mbOK], 0);
   exit;
  end ;

 // получение идентификатора автомобиля по IMEI
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT RTRIM(LTRIM(ISNULL(Imei,''''))) Imei FROM Cars WHERE CarNo = :CarNo');
 quWork.Prepare;
 quWork.ParamByName('CarNo').AsInteger := quHodkaMCarNo.AsInteger;
 quWork.Open;
 imei := quWork.FieldByName('Imei').AsString;
 if imei = '' then
  begin
    MessageDlg('Не задан IMEI автомобиля.' , mtError, [mbOK], 0);
    exit;
  end;

 unitId:=GetUnitId(imei,eid);
 if unitid = '' then
  begin
   MessageDlg('Ошибка получения идентификатора автомобиля по IMEI (3). IMEI '+imei+' не существует в системе Wialon' , mtError, [mbOK], 0);
   exit;
  end;

 // получение идентификатора учетной записи
 resourceId := GetResourceId(eid, ErrorText);
 if resourceId = '' then
  begin
   MessageDlg('Ошибка получения идентификатора ресурса. Получен json:' + Utf8ToAnsi(ErrorText)  , mtError, [mbOK], 0);
   exit;
  end ;

 // отправка запросов. Нужно отправить последовательно два запроса
 DateBegin:=DateTimeToUnix(LocalTimeToUTC(quHodkaMDateHodka.AsDateTime)); // дата ходки в формате unix timestamp  (смещение в секундах)
 DateEnd  := DateBegin+ 24*60*60-1;

// ShowMessage(IntToStr(DateBegin)+' '+IntToStr(DateEnd))   ;

 // первый запрос: выполнение отчета
 url:='https://hst-api.wialon.com/wialon/ajax.html?svc=report/exec_report&sid='+eid;
 RequestBody:= TStringStream.Create('');
 http.MimeType:= 'application/x-www-form-urlencoded';
 RequestBody.WriteString('params={"reportResourceId":'+resourceId+',"reportTemplateId":'+ReportId+',"reportTemplate":null,"reportObjectId":'+unitId+',"reportObjectSecId":0,"interval":{"flags":16777216,"from":'+IntToStr(DateBegin)+',"to":'+IntToStr(DateEnd)+'},"reportObjectIdList":[]}');
 RequestBody.WriteString('&sid='+eid);
 http.Document.LoadFromStream(RequestBody);

 if http.HTTPMethod('post',url) then
  begin
    ResultData.Clear;
    ResultData.LoadFromStream(http.Document);
    memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка получения отчета с Wialon (1). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка получения отчета с Wialon (2). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 // второй запрос: получение строк отчета
 http.Clear;
 http.Document.Clear;
 url:='https://hst-api.wialon.com/wialon/ajax.html?svc=report/select_result_rows&sid='+eid;
 RequestBody:= TStringStream.Create('');
 http.MimeType:= 'application/x-www-form-urlencoded';
 RequestBody.WriteString('params={"tableIndex":0,"config":{"type":"row","data":{"rows":["0"],"level":0}}}');
 RequestBody.WriteString('&sid='+eid);
 http.Document.LoadFromStream(RequestBody);

  if http.HTTPMethod('post',url) then
  begin
    ResultData.Clear;
    ResultData.LoadFromStream(http.Document);
    memo1.lines.Add(UTF8ToAnsi(ResultData.Text));
  end
 else
  begin
   MessageDlg('Ошибка получения отчета с Wialon (3). Код ошибки:'+IntToStr(Http.ResultCode)+'. '+http.ResultString, mtError, [mbOK], 0);
   exit;
  end ;

 if Http.ResultCode <> 200 then
  begin
   MessageDlg('Ошибка получения отчета с Wialon (4). ResultCode:'+IntToStr(Http.ResultCode)+'. '+http.ResultString , mtError, [mbOK], 0);
   exit;
  end;

 JsonObject := SO(ResultData.Text);
 JsonArray := JsonObject.AsArray;
 if not Assigned(JsonArray)   then
  begin
   MessageDlg('Нет данных по данному автомобилю за дату ходки' , mtError, [mbOK], 0);
   exit;
  end;

  if  JsonArray.Length <= 0  then
  begin
   MessageDlg('Нет данных по данному автомобилю за дату ходки' , mtError, [mbOK], 0);
   exit;
  end;


 quHodkaD.ParamByName('@HodkaNo').AsInteger:= quHodkaMHodkaNo.AsInteger;
 quHodkaD.Open;

 fmt.ShortDateFormat:='yyyy-mm-dd';
 fmt.DateSeparator  :='-';
 fmt.LongTimeFormat :='hh:nn:ss';
 fmt.TimeSeparator  :=':';
 DecimalSeparator:='.';

 KolTP:=0;
 DistanceKm:=0;

 for i:=0 to  JsonArray.Length-1 do
  begin
   TradePoint:= JsonArray.O[i].A['c'];
   if  Copy(TradePoint.s[1],1,AnsiPos('_',TradePoint.s[1])-1 ) = quHodkaMHodkaNo.AsString then
    begin
      try
      DistanceKm:= DistanceKm+ StrToFloat(StringReplace(TradePoint.s[3],' km','',[rfReplaceAll, rfIgnoreCase] ));
      except
      end;
      TradePointNo := Copy(TradePoint.s[1],AnsiPos('_',TradePoint.s[1])+1,100);      // код точки в файле может быть в двух форматах:  // <КодТочки> или <КодХодки>_<КодТочки>
      //      ShowMessage(TradePointNo);
      if TradePointNo = '0' then  // обработка точки "выезд со склада"
       begin
        try
        DateBeginHodka :=UTCToLocalTime(StrToDateTime(TradePoint.s[2],fmt));
        except
        end;
       end;

      if TradePointNo = '99999' then  // обработка точки "заезд на склад"
       begin
        try
        DateEndHodka :=UTCToLocalTime(StrToDateTime(TradePoint.s[2],fmt));
        except
        end;
       end;

      // записываем фактическое время по каждой торговой точке ходки
      quHodkaD.First;
      while not quHodkaD.Eof do
       begin
        if TradePointNo = quHodkaDTradePointNo.AsString    then
           begin
            quHodkaD.Edit;
            try
            quHodkaDFactDlvTime.AsDateTime := UTCToLocalTime(StrToDateTime(TradePoint.s[2],fmt));
            except
            end;
            quHodkaD.Post;
            inc(KolTP);
           end;
        quHodkaD.Next;
      end


    end;
  end;
// ShowMessage(FloatToStr(DistanceKm));
 MessageDlg('Записано фактическое время посещения для '+IntToStr(KolTP)+' накладных в ходке.' , mtInformation, [mbOK], 0);

 // запись времени начала и конца ходки, а также пройденного расстояния по ходке.
  if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
    quHodkaM.Edit;
  if DateBeginHodka <> 0 then
   quHodkaMDateBegin.AsDateTime := DateBeginHodka;
  if DateEndHodka <> 0   then
   quHodkaMDateEnd.AsDateTime   := DateEndHodka;
  quHodkaMDistanceKM.AsCurrency:= DistanceKm;
  quHodkaM.Post;

 finally
 DecimalSeparator:=OldDecimalSeparator;
 quHodkaD.Close;
 Ini.Free;
 JsonObject:=nil;
 FreeAndNil(ResultData);
 FreeAndNil(RequestBody);
// JsonArray:=nil;
 http.Free;
 end;
        
end;

end.
