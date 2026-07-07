unit EditHodka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Mask, DBCtrls, Buttons, DB,
  DBTables, ComCtrls, Menus, RxDBComb, ActnList, ToolEdit, CurrEdit,
  DBSumLst;

type
  TfmEditHodka = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    quRashodTara: TQuery;
    dsRashodTara: TDataSource;
    RxDBGrid2: TRxDBGrid;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quHodkaNotComplete: TQuery;
    N3: TMenuItem;
    N4: TMenuItem;
    X1: TMenuItem;
    ActionList1: TActionList;
    acSelected: TAction;
    acNoCar: TAction;
    acPrintCheck: TAction;
    acPrintCheckDos: TAction;
    acRequirement: TAction;
    acPrintList: TAction;
    acUp: TAction;
    acDn: TAction;
    quInsertHodkaD: TQuery;
    DBSumList1: TDBSumList;
    acMrshrutkaDOS: TAction;
    DOS1: TMenuItem;
    N5: TMenuItem;
    acRequirementDOS: TAction;
    DOS2: TMenuItem;
    acRequirementzDOS: TAction;
    zDOS1: TMenuItem;
    ScrollBox1: TScrollBox;
    cbLocked: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    GroupBox1: TGroupBox;
    deNom: TDBEdit;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    deCarName: TDBEdit;
    lcExpeditorName: TDBLookupComboBox;
    lcDriverName: TDBLookupComboBox;
    GroupBox5: TGroupBox;
    deDateHodka: TDBEdit;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    GroupBox8: TGroupBox;
    GroupBox9: TGroupBox;
    deDateBegin: TDBEdit;
    deDateEnd: TDBEdit;
    deSpravka: TDBEdit;
    GroupBox10: TGroupBox;
    GroupBox11: TGroupBox;
    GroupBox12: TGroupBox;
    gbExpedition: TGroupBox;
    deLoadBegin: TDBEdit;
    deLoadEnd: TDBEdit;
    lcTipHodki: TRxDBComboBox;
    gbSalary: TGroupBox;
    GroupBox15: TGroupBox;
    gbFuel: TGroupBox;
    deCostHodka: TDBEdit;
    ceCalcFuel: TCurrencyEdit;
    Label24: TLabel;
    deAddFuel: TDBEdit;
    Label29: TLabel;
    deOstatokFuel: TDBEdit;
    Label30: TLabel;
    deWorkHours: TDBEdit;
    GroupBox17: TGroupBox;
    GroupBox18: TGroupBox;
    deSum: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    deAddSumma: TDBEdit;
    dePercent: TDBEdit;
    Label19: TLabel;
    deDistanceKM: TDBEdit;
    deDistanceWithCargo: TDBEdit;
    Label16: TLabel;
    Label27: TLabel;
    GroupBox19: TGroupBox;
    gbWieght: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ceWeight: TCurrencyEdit;
    deAddWeight: TDBEdit;
    cePercentWeight: TCurrencyEdit;
    ceKolPak: TCurrencyEdit;
    Label8: TLabel;
    cePercentTrays: TCurrencyEdit;
    Label23: TLabel;
    deSalaryDriver: TDBEdit;
    lDriver: TLabel;
    deSalaryExpeditor: TDBEdit;
    lExpedition: TLabel;
    deCostExpedition: TDBEdit;
    quDeleteHodkaD: TQuery;
    acAllDelete: TAction;
    N6: TMenuItem;
    N7: TMenuItem;
    cbUnProfitable: TDBCheckBox;
    acAct: TAction;
    N8: TMenuItem;
    acAct1: TMenuItem;
    gbPlanDistance: TGroupBox;
    Label6: TLabel;
    dePlanDistanceKM: TDBEdit;
    gbVolume: TGroupBox;
    Label7: TLabel;
    Label9: TLabel;
    ceVolume: TCurrencyEdit;
    cePercentVolume: TCurrencyEdit;
    cbLockedNakl: TDBCheckBox;
    gbRoute: TGroupBox;
    deRouteName: TDBEdit;
    acCalcRoute: TAction;
    N9: TMenuItem;
    spSetOrderNoToHodkaD: TStoredProc;
    spSetOrderNoToHodkaDOrderNo: TBCDField;
    spSetOrderNoToHodkaDNaklNo: TIntegerField;
    spSetOrderNoToHodkaDPointNo: TSmallintField;
    acSetOrderNo: TAction;
    acSetOrderNo1: TMenuItem;
    spSetOrderNoToHodkaDDetailNo: TSmallintField;
    tsUnit: TTabSheet;
    RxDBGrid3: TRxDBGrid;
    ActionListUnit: TActionList;
    acInsertUnit: TAction;
    PopupMenuUnit: TPopupMenu;
    acInsertUnit1: TMenuItem;
    acDeleteUnit: TAction;
    N10: TMenuItem;
    spUpdateUnitOnHodka: TStoredProc;
    gbCarrier: TGroupBox;
    lcCarrierName: TDBLookupComboBox;
    procedure Panel1Exit(Sender: TObject);
    procedure ChangeCar;
    procedure ChangeRoute;
    procedure deCarNameEnter(Sender: TObject);
    procedure deCarNameDblClick(Sender: TObject);
    procedure deCarNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure deDateBeginEnter(Sender: TObject);
    procedure deDateEndEnter(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure deLoadBeginEnter(Sender: TObject);
    procedure deLoadEndEnter(Sender: TObject);
    procedure lcTipHodkiExit(Sender: TObject);
    procedure deCarNameExit(Sender: TObject);
    procedure deDistanceKMExit(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure X1Click(Sender: TObject);
    procedure acSelectedExecute(Sender: TObject);
    procedure acNoCarExecute(Sender: TObject);
    procedure acPrintCheckExecute(Sender: TObject);
    procedure acPrintCheckDosExecute(Sender: TObject);
    procedure acPrintListExecute(Sender: TObject);
    procedure acRequirementExecute(Sender: TObject);
    procedure DBSumList1AfterRecalcAll(Sender: TObject);
    procedure acMrshrutkaDOSExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acRequirementDOSExecute(Sender: TObject);
    procedure acRequirementzDOSExecute(Sender: TObject);
    procedure cbLockedExit(Sender: TObject);
    procedure deDateHodkaExit(Sender: TObject);
    procedure deAddFuelExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acAllDeleteExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure acActExecute(Sender: TObject);
    procedure cbLockedNaklExit(Sender: TObject);
    procedure deRouteNameDblClick(Sender: TObject);
    procedure deRouteNameEnter(Sender: TObject);
    procedure deRouteNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acCalcRouteExecute(Sender: TObject);
    procedure acSetOrderNoExecute(Sender: TObject);
    procedure acInsertUnitExecute(Sender: TObject);
    procedure acDeleteUnitExecute(Sender: TObject);
  private
    bmAct:TBitmap;
    { Private declarations }
    procedure ChangeLocked(Locked:boolean);
    procedure ChangeLockedNakl(Locked:boolean);
  public
    { Public declarations }

    procedure SaveFuel;
    procedure ViewCalc;
    procedure SetCostHodka;
    procedure Requirement(NotDOS : Byte);
    procedure LoadCars;
    procedure SetBackgroundColorForReadOnly;
    procedure AddNaklToHodka(Mode: byte);
    procedure AddUnitToHodka;
    procedure SetOrderNoToHodka;
  end;

var
  fmEditHodka: TfmEditHodka;
  function EditHodka:TModalResult;
implementation

uses Hodka0, Cars0, NaklsToHodka0, Otchets0, SelectItem0, NaklsTaraToHodka0,
   GetSpravka0, List,  Data0, qrCheckSklad0, qrLoadCar0, zrCheckSklad0,
  otchets8, Act0, uBasicRoutes, UnitsToHodka0;

{$R *.DFM}

function EditHodka:TModalResult;
begin
 fmEditHodka:=TfmEditHodka.Create(Application);
 try
 fmEditHodka.ChangeLocked(fmHodki.quHodkaMLocked.AsBoolean);
 fmEditHodka.ChangeLockedNakl(fmHodki.quHodkaMLockedNakl.AsBoolean);

 fmHodki.quHodkaD.ParamByName('@HodkaNo').AsInteger :=fmHodki.quHodkaMHodkaNo.AsInteger;
 fmHodki.quHodkaD.Open;
 fmHodki.quHodkaDTara.Open;
 fmHodki.quUnitM.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
 fmHodki.quUnitM.Open;

// fmEditHodka.quRashod.Open;

 if fmEditHodka.ShowModal=mrOk then
  begin
   if fmHodki.quHodkaM.State in [dsInsert,dsEdit] then
    begin
      fmEditHodka.SaveFuel;
      fmHodki.quHodkaM.Post;
    end;
   if not fmHodki.quHodkaD.IsEmpty then if fmHodki.quHodkaD.State in [dsInsert,dsEdit] then
    fmHodki.quHodkaD.Post;
   if not fmHodki.quHodkaDTara.IsEmpty then if fmHodki.quHodkaDTara.State in [dsInsert,dsEdit] then
    fmHodki.quHodkaDTara.Post;
  end
 else
  begin
   if fmHodki.quHodkaM.State in [dsInsert,dsEdit] then
    fmHodki.quHodkaM.Cancel;
   if fmHodki.quHodkaD.State in [dsInsert,dsEdit] then
    fmHodki.quHodkaD.Cancel;
   if fmHodki.quHodkaD.State in [dsInsert,dsEdit] then
    fmHodki.quHodkaDTara.Cancel;
  end;
 Result:=fmEditHodka.ModalResult;
 finally
 fmHodki.quUnitM.Close;
 fmHodki.quHodkaD.Close;
 fmHodki.quHodkaDTara.Close;
 fmEditHodka.Free;
 end;
end;

procedure TfmEditHodka.ChangeLocked(Locked:boolean);
begin
 deDistanceWithCargo.ReadOnly  := Locked;
 deNom.ReadOnly             := Locked;
 deAddSumma.ReadOnly        := Locked;
 deCarName.ReadOnly         := Locked;
 lcExpeditorName.ReadOnly   := Locked;
 lcCarrierName.ReadOnly     := Locked;
 lcDriverName.ReadOnly      := Locked;
 deDateHodka.ReadOnly       := Locked;
 lcTipHodki.ReadOnly        := Locked;
 deDateBegin.ReadOnly       := Locked;
 deDateEnd.ReadOnly         := Locked;
 deLoadBegin.ReadOnly       := Locked;
 deLoadEnd.ReadOnly         := Locked;
 deSpravka.ReadOnly         := Locked;
 deSalaryDriver.ReadOnly    := Locked;
 deSalaryExpeditor.ReadOnly := Locked;
 deAddWeight.ReadOnly       := Locked;
 deAddFuel.ReadOnly         := Locked;
 deCostHodka.ReadOnly       := Locked or (data0.CodeAccess > 1);
 deCostExpedition.ReadOnly  := Locked;
 deDistanceKM.ReadOnly      := Locked; // or (fmHodki.quHodkaMTipNo.AsInteger <> 2);
 deWorkHours.ReadOnly       := Locked; // or (fmHodki.quHodkaMTipNo.AsInteger <> 2);
 RxDBGrid1.ReadOnly         := Locked; // or fmHodki.quHodkaMLockedNakl.AsBoolean;
 RxDBGrid2.ReadOnly         := Locked or fmHodki.quHodkaMLockedNakl.AsBoolean;;
 cbLocked.ReadOnly          := Locked and (Data0.CodeAccess<>1);
 cbLockedNakl.ReadOnly      := Locked or  (not Data0.EnableLockedNakl);
 cbUnProfitable.ReadOnly    := Locked;

 acNoCar.Enabled            := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 acAllDelete.Enabled        := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 deRouteName.Enabled        := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 acCalcRoute.Enabled        := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);

 acInsertUnit.Enabled       := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 acDeleteUnit.Enabled       := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);

 SetBackgroundColorForReadOnly;
end;

procedure TfmEditHodka.ChangeLockedNakl(Locked:boolean);
var i: integer;
begin
 for i:=0 to RxDBGrid1.Columns.Count-1 do
   if (RxDBGrid1.Columns[i].FieldName = 'FactDlvTime') or (RxDBGrid1.Columns[i].FieldName = 'Spravka') then
    RxDBGrid1.Columns[i].ReadOnly:=fmHodki.quHodkaMLocked.AsBoolean
   else
    if (RxDBGrid1.Columns[i].FieldName = 'OrderNo') or (RxDBGrid1.Columns[i].FieldName = 'Pallet') then
     RxDBGrid1.Columns[i].ReadOnly:=Locked or fmHodki.quHodkaMLocked.AsBoolean
    else
     RxDBGrid1.Columns[i].ReadOnly:=true;

 RxDBGrid2.ReadOnly         := Locked or fmHodki.quHodkaMLocked.AsBoolean;
 acNoCar.Enabled            := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acAllDelete.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 deRouteName.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acCalcRoute.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acInsertUnit.Enabled       := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acDeleteUnit.Enabled       := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);

 SetBackgroundColorForReadOnly;
end;


procedure TfmEditHodka.Panel1Exit(Sender: TObject);
begin
 if fmHodki.quHodkaMCarNo.AsInteger=0 then
  begin
   fmEditHodka.ActiveControl:=fmEditHodka.deCarName;
   exit;
  end;
 if fmHodki.quHodkaM.State in [dsInsert,dsEdit] then
  fmHodki.quHodkaM.Post;
end;


procedure TfmEditHodka.ChangeCar;
var
 RetCars:TRetCars;
begin
 if fmHodki.quHodkaMLocked.AsBoolean then exit;
 RetCars:=Cars(True,fmHodki.quHodkaMCarNo.AsInteger);
 if RetCars.CarNo<>0 then
  begin
   if not(fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
    fmHodki.quHodkaM.Edit;
   fmHodki.quHodkaMCarNo.AsInteger:=RetCars.CarNo;
   fmHodki.quHodkaMCarName.AsString:=RetCars.CarName;
  end;
end;

procedure TfmEditHodka.deCarNameEnter(Sender: TObject);
begin
 if fmHodki.quHodkaMCarNo.AsInteger=0 then
  ChangeCar;
end;

procedure TfmEditHodka.deCarNameDblClick(Sender: TObject);
begin
 if not deCarName.ReadOnly then ChangeCar;
end;

procedure TfmEditHodka.deCarNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if not deCarName.ReadOnly then ChangeCar;
 if Key=VK_RETURN then
  ChangeCar;
end;

procedure TfmEditHodka.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var First : boolean;
      Index : integer;
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             First := (fmHodki.quHodkaDDetailNo.AsInteger < 2 );
             Index := fmHodki.quHodkaDDetailNo.AsInteger - 1;
             if (fmHodki.quHodkaMLocked.AsBoolean or fmHodki.quHodkaMLockedNakl.AsBoolean) then exit;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              fmHodki.quHodkaD.Delete;
              DBSumList1.RecalcAll;
             if not First then
               begin
                fmHodki.quHodkaD.Locate('DetailNo', Index, []);
               end;
            end;
 end;
end;

procedure TfmEditHodka.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
//var
// ListNakl:TList;
// i:integer;
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (RxDBGrid1.DataSource.DataSet.State in [dsInsert])
  then
  begin
   Key:=0;

   if fmHodki.quHodkaMLocked.AsBoolean then exit;
   if fmHodki.quHodkaMLockedNakl.AsBoolean then exit;
   AddNaklToHodka(1);
   if fmHodki.quHodkaD.State=dsInsert then fmHodki.quHodkaD.Cancel;
  end;
     
end;

procedure TfmEditHodka.deDateBeginEnter(Sender: TObject);
begin
 deDateBegin.SelStart:=11;
end;

procedure TfmEditHodka.deDateEndEnter(Sender: TObject);
begin
 deDateEnd.SelStart:=11;
end;

procedure TfmEditHodka.bbPrintClick(Sender: TObject);
var
 ListNakl:TStringList;
 i:integer;
begin
 i:=SelectItem('Печать',['Маршрутка','Маршрутка DOS','Развернуто','Путевой лист', 'Чек на склад', 'Чек на склад DOS',  'Требование на погрузку'],0);
 case i of
  0: PrintLoadCarShortFRF(fmHodki.quHodkaMHodkaNo.AsInteger);//PrintLoadCarShort(fmHodki.quHodkaMHodkaNo.AsInteger);
  1: PrintLoadCarShortDOS(fmHodki.quHodkaMHodkaNo.AsInteger);
  2:begin
     ListNakl:=TStringList.Create;
     try
     fmHodki.quHodkaD.First;
     while not fmHodki.quHodkaD.EOF do
      begin
       ListNakl.Add(fmHodki.quHodkaDNaklNo.AsString);
       fmHodki.quHodkaD.Next;
      end;
     PrintLoadCar(fmHodki.quHodkaMHodkaNo.AsInteger,ListNakl);
     finally
     ListNakl.Free;
     end;
    end;
  3: acPrintList.Execute;
  4: acPrintCheck.Execute;
  5: acPrintCheckDos.Execute;
  6: acRequirement.Execute;
 end;
end;


procedure TfmEditHodka.RxDBGrid2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 ListNakl:TList;
 i:integer;
begin
// (Key= VK_DOWN) or
 if ( (Key = VK_INSERT)) and (RxDBGrid2.DataSource.DataSet.State in [dsInsert]) then
  begin
   Key:=0;
   if fmHodki.quHodkaMLocked.AsBoolean then exit;
   ListNakl:=TList.Create;
   try
   NaklsTaraToHodka(fmHodki.quHodkaMDateHodka.AsDateTime,
                fmHodki.quHodkaMDateHodka.AsDateTime,
                ListNakl);
   if ListNakl.Count>0 then
    begin
     with fmHodki do
     for i:=0 to ListNakl.Count-1 do
      begin
      fmHodki.quHodkaDTara.Append;
       fmHodki.quHodkaDTaraNaklNo.AsInteger:=PRetNaklsTaraToHodka(ListNakl[i])^.NaklNo;
       fmHodki.quHodkaDTaraPointNo.AsInteger:=PRetNaklsTaraToHodka(ListNakl[i])^.PointNo;
       fmHodki.quHodkaDTaraName.AsString:=PRetNaklsTaraToHodka(ListNakl[i])^.NamePost;
       fmHodki.quHodkaDTaraNom.AsInteger:=PRetNaklsTaraToHodka(ListNakl[i])^.Nom;
       fmHodki.quHodkaDTaraAddress.AsString:=PRetNaklsTaraToHodka(ListNakl[i])^.AddresFact;
       fmHodki.quHodkaDTaraTipDoc.AsInteger:=PRetNaklsTaraToHodka(ListNakl[i])^.TipDoc;
       fmHodki.quHodkaDTara.Post;
      end;
    end;
   finally

   for i:=0 to ListNakl.Count-1 do
    FreeMem(PRetNaklsTaraToHodka(ListNakl[i]));
   ListNakl.Free;
   end;
   if fmHodki.quHodkaD.State=dsInsert then fmHodki.quHodkaD.Cancel;
  end;
end;

procedure TfmEditHodka.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if fmHodki.quHodkaDTara.IsEmpty then exit;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              fmHodki.quHodkaDTara.Delete;

            end;
 end;
end;

procedure TfmEditHodka.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (fmHodki.quHodkaDPrintCondition.AsInteger=1) then
    AFont.Color:=clDkGray;
 if (fmHodki.quHodkaDDocIsOk.AsInteger<>1) and
    (not Highlight) then
  begin
   AFont.Color:=clRed;
  end;
 if (fmHodki.quHodkaDOverload.AsString <> '') then
    Background:=clSkyBlue;

end;

procedure TfmEditHodka.PopupMenu1Popup(Sender: TObject);
begin
 if fmHodki.quHodkaDDocIsOk.AsInteger<>0 then
  N1.Caption:='Снять пометку'
 else
  N1.Caption:='Пометить';
end;

procedure TfmEditHodka.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 DetailNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 DetailNo:=fmHodki.quHodkaDDetailNo.AsInteger;
 fmHodki.quHodkaD.Close;
 case ACol of
  0:fmHodki.quHodkaD.ParamByName('@Order').AsString:='HodkaD.OrderNo,Name,Address';
  1:fmHodki.quHodkaD.ParamByName('@Order').AsString:='HodkaD.PointNo';
  2:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Pallet';
  3:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' Nom ';
  4:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Name,Address';
  5:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Address';
  6:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' WorkTime ';
  7:fmHodki.quHodkaD.ParamByName('@Order').AsString:='KolPak,RegionName,Address';
  8:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Weight';
  9:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Volume';
  10:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' FactDlvTime,Name,Address ';
  11:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' Act DESC ';
  12:fmHodki.quHodkaD.ParamByName('@Order').AsString:='RegionName,Address';
  13:fmHodki.quHodkaD.ParamByName('@Order').AsString:='GroupSotrudName';
  14:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' SotrudName ';
  15:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' SpravDostavka ';
  16:fmHodki.quHodkaD.ParamByName('@Order').AsString:=' PlanDlvTime,Name,Address  ';
  18:fmHodki.quHodkaD.ParamByName('@Order').AsString:='Overload desc';

 end;
 fmHodki.quHodkaD.Open;
 fmHodki.quHodkaD.Locate('DetailNo',DetailNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmEditHodka.deLoadBeginEnter(Sender: TObject);
begin
 TDBEdit(Sender).SelStart:=11;
end;

procedure TfmEditHodka.deLoadEndEnter(Sender: TObject);
begin
 TDBEdit(Sender).SelStart:=11;
end;

procedure TfmEditHodka.lcTipHodkiExit(Sender: TObject);
begin
 SetCostHodka;
end;

procedure TfmEditHodka.SetCostHodka;
begin
 if fmHodki.quHodkaMLocked.AsBoolean then exit;
  with dmDataModule, fmHodki do
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add(' SELECT DriverNo, FirstCity,SecondCity, CostOfkm, CostOfHour '+
                  ' FROM Tariffs '+
                  ' WHERE CarNo = :CarNo ');
   quWork.Prepare;
   quWork.ParamByName('CarNo').AsInteger :=quHodkaMCarNo.AsInteger;
   quWork.Open;
   if quWork.RecordCount > 0 then
   begin
   if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then quHodkaM.Edit;
    case quHodkaMTipNo.AsInteger of    //
     1:begin
         if (quHodkaMNom.AsInteger = 1) or (quHodkaMNom.IsNull)
         then
             quHodkaMCostHodka.AsCurrency := quWork.FieldByName('FirstCity').AsCurrency
         else
             quHodkaMCostHodka.AsCurrency := quWork.FieldByName('SecondCity').AsCurrency;
       end;
     2:begin
         quHodkaMCostHodka.AsCurrency := quWork.FieldByName('CostOfkm').AsCurrency*
         quHodkaMDistanceKM.AsCurrency;
       end;
     3:begin
         quHodkaMCostHodka.AsCurrency := quWork.FieldByName('CostOfHour').AsCurrency*
         quHodkaMWorkHours.AsCurrency;
       end;
    end;    // case
   end;
  end;
  ViewCalc;
end;

procedure TfmEditHodka.deCarNameExit(Sender: TObject);
begin
  SetCostHodka;
end;

procedure TfmEditHodka.deDistanceKMExit(Sender: TObject);
begin
  SetCostHodka;
  SaveFuel;
end;

procedure TfmEditHodka.LoadCars;
var
 ListNakl:TStringList;
 i:integer;
begin
 ListNakl:=TStringList.Create;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   fmHodki.quHodkaD.Bookmark:=RxDBGrid1.SelectedRows[i];
   ListNakl.Add(fmHodki.quHodkaDNaklNo.AsString);
  end;
 LoadCar(ListNakl);
 ListNakl.Free;
end;
procedure TfmEditHodka.N4Click(Sender: TObject);
begin
 LoadCars;
end;

procedure TfmEditHodka.X1Click(Sender: TObject);
begin
  acPrintCheck.Execute;
end;

procedure TfmEditHodka.acSelectedExecute(Sender: TObject);
begin
if NOT fmHodki.quHodkaMLocked.AsBoolean then
  BEGIN
  if not (fmHodki.quHodkaD.State in [dsInsert,dsEdit]) then
   fmHodki.quHodkaD.Edit;
  if fmHodki.quHodkaDDocIsOK.AsInteger=0 then
   fmHodki.quHodkaDDocIsOK.AsInteger:=1
  else
   fmHodki.quHodkaDDocIsOK.AsInteger:=0;
   fmHodki.quHodkaD.Post;
  END;
end;

procedure TfmEditHodka.acNoCarExecute(Sender: TObject);
begin
if fmHodki.quHodkaMLocked.AsBoolean then exit;
 if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  begin
   fmGetSpravka:=TfmGetSpravka.Create(Application);
   try
   fmGetSpravka.ShowModal;
   quHodkaNotComplete.ParamByName('DateHodka').AsDate:=fmHodki.quHodkaMDateHodka.AsDateTime;
   quHodkaNotComplete.ParamByName('NaklNo').AsInteger:=fmHodki.quHodkaDNaklNo.AsInteger;
   quHodkaNotComplete.ParamByName('PointNo').AsInteger:=fmHodki.quHodkaDPointNo.AsInteger;
   quHodkaNotComplete.ParamByName('Spravka').AsString:=fmGetSpravka.Edit1.Text;
   quHodkaNotComplete.ExecSQL;
   finally
   fmGetSpravka.Free;
   end;
   fmHodki.quHodkaD.Delete;
  end;
end;

procedure TfmEditHodka.acPrintCheckExecute(Sender: TObject);
var DetailNo : integer;
begin
 PrintCheckSkladFRF(fmHodki.quHodkaDNaklNo.asinteger, fmHodki.quHodkaDPointNo.AsInteger, True);
 DetailNo:=fmHodki.quHodkaDDetailNo.AsInteger;
 fmHodki.quHodkaD.Close;
 fmHodki.quHodkaD.Open;
 fmHodki.quHodkaD.Locate('DetailNo',DetailNo,[]);
end;

procedure TfmEditHodka.acPrintCheckDosExecute(Sender: TObject);
var DetailNo : integer;
begin
 PrintCheckDos(fmHodki.quHodkaDNaklNo.asinteger, fmHodki.quHodkaDPointNo.AsInteger);
 DetailNo:=fmHodki.quHodkaDDetailNo.AsInteger;
 fmHodki.quHodkaD.Close;
 fmHodki.quHodkaD.Open;
 fmHodki.quHodkaD.Locate('DetailNo',DetailNo,[]);
end;

procedure TfmEditHodka.acPrintListExecute(Sender: TObject);
begin
   PrintList(fmHodki.quHodkaMHodkaNo.AsInteger);
end;

procedure TfmEditHodka.acRequirementExecute(Sender: TObject);
begin
  Requirement(0);
end;

procedure TfmEditHodka.DBSumList1AfterRecalcAll(Sender: TObject);
begin
//if fmHodki.quHodkaMLocked.AsBoolean then exit;
 ViewCalc;
 SaveFuel;
end;

procedure TfmEditHodka.ViewCalc;
var DistanceWithCargo : double;
begin
 ceKolPak.Value := DBSumList1.SumCollection[0].SumValue;
 ceWeight.Value := DBSumList1.SumCollection[1].SumValue+fmHodki.quHodkaMAddWeight.AsFloat;
 ceVolume.Value := DBSumList1.SumCollection[3].SumValue;
 if fmHodki.quHodkaMTonnage.AsFloat <> 0  then
      cePercentWeight.Value := 100 * ceWeight.Value / fmHodki.quHodkaMTonnage.AsFloat
 else cePercentWeight.Value := 0;
 if fmHodki.quHodkaMVolume.AsFloat <> 0 then
      cePercentVolume.Value := 100 * ceVolume.Value / fmHodki.quHodkaMVolume.AsFloat;
 if fmHodki.quHodkaMTrays.AsFloat <> 0  then
      cePercentTrays.Value := 100 * DBSumList1.SumCollection[2].SumValue / fmHodki.quHodkaMTrays.AsFloat
 else cePercentTrays.Value := 0;
 if fmHodki.quHodkaMDistanceWithCargo.IsNull then
    DistanceWithCargo := fmHodki.quHodkaMDistanceKM.AsFloat*data0.PartDistanceWithCargo
    else
     begin
       if fmHodki.quHodkaMDistanceWithCargo.AsFloat <= fmHodki.quHodkaMDistanceKM.AsFloat
           then DistanceWithCargo := fmHodki.quHodkaMDistanceWithCargo.AsFloat
           else DistanceWithCargo := fmHodki.quHodkaMDistanceKM.AsFloat;
     end;
 ceCalcFuel.Value := (fmHodki.quHodkaMDistanceKM.AsFloat*fmHodki.quHodkaMKFuel.AsFloat+
 DistanceWithCargo*fmHodki.quHodkaMKoef.AsFloat*ceWeight.Value/1000)*
 (1+(fmHodki.quHodkaMKAge.AsFloat+fmHodki.quHodkaMKcountry.AsFloat)/100)/100;
end;



procedure TfmEditHodka.acMrshrutkaDOSExecute(Sender: TObject);
begin
 PrintLoadCarShortDOS(fmHodki.quHodkaMHodkaNo.AsInteger);
end;

procedure TfmEditHodka.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
// if Application.MessageBox('Вы уверены ? ','Закрыть',MB_YESNO)<>ID_YES then Action := caNone;
   if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then fmHodki.quHodkaM.Edit;
   fmHodki.quHodkaMWeightHodka.AsFloat:= ceWeight.Value;
end;

procedure TfmEditHodka.Requirement(NotDOS: Byte);
var
    Nakls : string;
    i:integer;
begin
 Nakls := '';
 if RxDBGrid1.SelectedRows.Count > 0 then
  begin
  fmHodki.quHodkaD.Bookmark:=RxDBGrid1.SelectedRows[0];
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   fmHodki.quHodkaD.Bookmark:=RxDBGrid1.SelectedRows[i];
   if Nakls <> '' then Nakls := Nakls + ';';
   Nakls := Nakls + '('+fmHodki.quHodkaDPointNo.AsString+','+fmHodki.quHodkaDNaklNo.AsString+')';
  end
  end
  else
   begin
     i:=SelectItem('Печать',['Всю ходку','Текущую накладную'],1);
     case i of
          0: Nakls := '(-1,'+fmHodki.quHodkaDHodkaNo.AsString+')';
          1: Nakls := '('+fmHodki.quHodkaDPointNo.AsString+','+fmHodki.quHodkaDNaklNo.AsString+')';
     end;
   end;
 if Nakls <> '' then
//     PrintRequirementSkladFRF( Nakls, NotDOS);    печать требования с группировкой по складам
     PrintRequirementSkladFRF_New( Nakls, NotDOS,fmHodki.quHodkaMHodkaNo.AsInteger );  // печать требования с группировкой по местам хранения
end;

procedure TfmEditHodka.acRequirementDOSExecute(Sender: TObject);
begin
  Requirement(1);
end;

procedure TfmEditHodka.acRequirementzDOSExecute(Sender: TObject);
begin
  Requirement(2);
end;

procedure TfmEditHodka.cbLockedExit(Sender: TObject);
begin
  ChangeLocked(fmHodki.quHodkaMLocked.AsBoolean);
end;

procedure TfmEditHodka.deDateHodkaExit(Sender: TObject);
begin
 if (fmHodki.quHodkaMDateHodka.AsDateTime < data0.GetDate) and
    (data0.CodeAccess <> 1) then
      begin
       Application.MessageBox('Нельзя вводить ходки задним числом!!!','Внимание!',MB_OK);
       deDateHodka.SetFocus;
      end;
end;

procedure TfmEditHodka.SaveFuel;
var Fuel : Double;
begin
 if fmHodki.quHodkaMLocked.AsBoolean then exit;
  if fmHodki.quHodkaMFuel.IsNull then Fuel := 0
                                 else Fuel := fmHodki.quHodkaMFuel.AsFloat;

  if ( (Fuel = 0) and (Fuel <> ceCalcFuel.Value))  then
   BEGIN
    if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then fmHodki.quHodkaM.Edit;
    fmHodki.quHodkaMFuel.AsFloat := ceCalcFuel.Value
   END
     else
      if  int(1000*(Fuel - ceCalcFuel.Value)) <> 0 then
        if Application.MessageBox('Топливо было пересчитано записывать новое значение ? ','Пересчет топлива',MB_YESNO)=ID_YES then
           BEGIN
            if not (fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then fmHodki.quHodkaM.Edit;
            fmHodki.quHodkaMFuel.AsFloat := ceCalcFuel.Value;
           END

end;

procedure TfmEditHodka.deAddFuelExit(Sender: TObject);
begin
  SaveFuel;
end;

procedure TfmEditHodka.SetBackgroundColorForReadOnly;
var i : integer;
begin
  for i := 0 to ComponentCount-1 do
   begin
    if (Components[i] is TDBEdit) then
     if (Components[i] as TDBEdit).ReadOnly then (Components[i] as TDBEdit).Color := cl3DLight;
    if (Components[i] is TCurrencyEdit) then
     if (Components[i] as TCurrencyEdit).ReadOnly then (Components[i] as TCurrencyEdit).Color := cl3DLight;
    if (Components[i] is TRxDBComboBox) then
     if (Components[i] as TRxDBComboBox).ReadOnly then (Components[i] as TRxDBComboBox).Color := cl3DLight;
    if (Components[i] is TDBLookupComboBox) then
     if (Components[i] as TDBLookupComboBox).ReadOnly then (Components[i] as TDBLookupComboBox).Color := cl3DLight;
    if (Components[i] is TDBCheckBox) then
     if (Components[i] as TDBCheckBox).ReadOnly then (Components[i] as TDBCheckBox).Color := cl3DLight;
   end;
  if deRouteName.Enabled then deRouteName.Color:= clWindow else deRouteName.Color:= cl3DLight;
end;

procedure TfmEditHodka.FormShow(Sender: TObject);
var
 i:integer;
begin

 if Screen.Width > 1200 then
   begin
     if (Screen.Width / Screen.Height) > 1.34 then
      begin
       Panel1.Height  := 235;
       for i:=0 to RxDBGrid1.Columns.Count-1 do
        RxDBGrid1.Columns[i].Width := Trunc(RxDBGrid1.Columns[i].Width *1.25);
        RxDBGrid1.Font.Name:= 'Microsoft Sans Serif';
      end
     else
      begin
       Panel1.Height  := 220 ;
       RxDBGrid1.Font.Name:= 'MS Sans Serif';
      end;

     gbWieght.Left  := GroupBox5.Left+GroupBox5.Width+4;
     gbWieght.Top   := GroupBox5.Top;

     gbFuel.Left    := gbWieght.Left;
     gbFuel.Top     := GroupBox15.Top;

     gbVolume.Left  := gbWieght.Left;
     gbVolume.Top   := GroupBox12.Top;

     gbExpedition.Left   := gbVolume.Left+ gbVolume.Width +5;
     gbExpedition.Top    := gbVolume.Top;

  //   cbUnProfitable.Left := 900;
  //   cbUnProfitable.Top := 145;

     gbSalary.Left   := gbWieght.Left;;
     gbSalary.Top    := GroupBox11.Top;

     gbPlanDistance.Left   := gbSalary.Left+ gbSalary.Width +4 ;
     gbPlanDistance.Top    := gbSalary.Top;

     gbRoute.Top    := GroupBox12.Top+GroupBox12.Height +3;
     gbCarrier.Top  := gbRoute.Top;
     gbCarrier.Left := gbRoute.Left+gbRoute.Width+4 ;

   end
   else
   if Screen.Width > 800 then
     begin
       Panel1.Height   := 270;
       gbSalary.Left   := 777;
       gbSalary.Top    := 8;
       gbSalary.Width  := 145;
       gbSalary.Height := 68;

       gbRoute.Top     := 215;
    //   cbUnProfitable.Left := 775;
    //   cbUnProfitable.Top := 135;

       lDriver.Left    := 8;
       lDriver.Top     := 16;

       lExpedition.Left    := 8;
       lExpedition.Top     := 41;

       deSalaryDriver.Left   := 72;
       deSalaryDriver.Top    := 14;
       deSalaryDriver.Width  := 65;
       deSalaryDriver.Height := 21;

       deSalaryExpeditor.Left   := 72;
       deSalaryExpeditor.Top    := 38;
       deSalaryExpeditor.Width  := 65;
       deSalaryExpeditor.Height := 21;

       gbExpedition.Left   := 777;
       gbExpedition.Top    := 78;
       gbExpedition.Width  := 145;
       gbExpedition.Height := 42;

       deCostExpedition.Left   := 8;
       deCostExpedition.Top    := 14;
       deCostExpedition.Width  := 129;
       deCostExpedition.Height := 21;

       gbFuel.Left     := 777;
       gbFuel.Top      := gbExpedition.Top +  gbExpedition.Height +  4;
       gbFuel.Width    := 145;
       gbFuel.Height   := 92;

       ceCalcFuel.Left := 60 ;
       label29.Left    := label24.Left;
       label29.Top     := label24.Top + 25;
       deAddFuel.Left  := ceCalcFuel.Left;
       deAddFuel.Top   := label29.Top;
       label30.Left    := label24.Left;
       label30.Top     := label24.Top + 50;
       deOstatokFuel.Left := ceCalcFuel.Left;
       deOstatokFuel.Top  := label30.Top;


 //      gbPlanDistance.Left   := 777;
 //      gbPlanDistance.Top    := 157;
     end;
end;

procedure TfmEditHodka.acAllDeleteExecute(Sender: TObject);
begin
 if not (fmHodki.quHodkaMLocked.AsBoolean or fmHodki.quHodkaMLockedNakl.AsBoolean) then
 if Application.MessageBox('Вы хотите удалить все накладные из ходки ? ','Очистка ходки',MB_YESNO)=ID_YES then
   begin
     quDeleteHodkaD.Close;
     quDeleteHodkaD.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
     quDeleteHodkaD.ExecSQL;
     fmHodki.quHodkaD.Close;
     fmHodki.quHodkaD.open;
   end;

end;

procedure TfmEditHodka.FormCreate(Sender: TObject);
begin
  bmAct:=TBitmap.Create;
  bmAct.LoadFromResourceName(HInstance,'BM_ACT');
end;

procedure TfmEditHodka.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if DataCol = 11 then
    if fmHodki.quHodkaDAct.AsInteger = 1 then
           RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmAct);
end;

procedure TfmEditHodka.acActExecute(Sender: TObject);
var
 DetailNo:integer;
begin
 if Act(fmHodki.quHodkaMLocked.AsBoolean) then
   begin
     Screen.Cursor:=crHourGlass;
     DetailNo:=fmHodki.quHodkaDDetailNo.AsInteger;
     fmHodki.quHodkaD.Close;
     fmHodki.quHodkaD.Open;
     fmHodki.quHodkaD.Locate('DetailNo',DetailNo,[]);
     Screen.Cursor:=crDefault;
   end;
end;


procedure TfmEditHodka.cbLockedNaklExit(Sender: TObject);
begin
  ChangeLockedNakl(fmHodki.quHodkaMLockedNakl.AsBoolean);
end;

procedure TfmEditHodka.deRouteNameDblClick(Sender: TObject);
begin
 if deRouteName.Enabled then ChangeRoute;
end;

procedure TfmEditHodka.ChangeRoute;
var
 Route:TRoute;
begin
 if fmHodki.quHodkaMLocked.AsBoolean then exit;
 Route:=BasicRoutes(True);
 if Route.RouteId <> 0 then
  begin
   if not(fmHodki.quHodkaM.State in [dsInsert,dsEdit]) then
    fmHodki.quHodkaM.Edit;
   fmHodki.quHodkaMRouteId.AsInteger:=Route.RouteId;
   fmHodki.quHodkaMRouteName.AsString:=Route.RouteName;
  end;
end;

procedure TfmEditHodka.deRouteNameEnter(Sender: TObject);
begin
 if (fmHodki.quHodkaMRouteId.AsInteger=0) and deRouteName.Enabled then
  ChangeRoute;
end;

procedure TfmEditHodka.deRouteNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
// if deRouteName.Enabled then ChangeRoute;
 if (Key=VK_RETURN) and deRouteName.Enabled then
  ChangeRoute;
end;

procedure TfmEditHodka.acCalcRouteExecute(Sender: TObject);
begin
 if fmHodki.quHodkaMRouteId.AsInteger = 0 then
  begin
   ShowMessage('Не указан базовый маршрут в ходке');
   exit;
  end;
 if Application.MessageBox('Перед заполнением все накладные из ходки будут удалены. Продолжить? ','Очистка ходки',MB_YESNO)=ID_YES then
  begin
   quDeleteHodkaD.Close;
   quDeleteHodkaD.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
   quDeleteHodkaD.ExecSQL;

   AddNaklToHodka(2);
   SetOrderNoToHodka;
  end;
end;

procedure TfmEditHodka.AddNaklToHodka(Mode: byte);
// Mode=1 добавление накладных в ходку вручную
// Mode=2 автоматическое добавление накладных в текущую ходку по расписанию поставок
// Mode=3 автоматическое добавление накладных в ходку при автоматическом создании ходок по расписанию

var ListNakl: TList;
    i: integer;
begin
   ListNakl:=TList.Create;
   try
   if Mode=1 then
    NaklsToHodka(fmHodki.quHodkaMDateHodka.AsDateTime,
                 fmHodki.quHodkaMDateHodka.AsDateTime,
                 ListNakl)
   else
    NaklsRouteToHodka(fmHodki.quHodkaMDateHodka.AsDateTime,
                 fmHodki.quHodkaMDateHodka.AsDateTime,
                 fmHodki.quHodkaMRouteId.AsInteger,
                 ListNakl);

   with fmHodki do
   if ListNakl.Count>0 then
    begin
     quHodkaM.Edit;
       quHodkaMOptimized.AsBoolean := False;
	     quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
    	 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
     quHodkaM.Post;
     for i:=0 to ListNakl.Count-1 do
      begin
       quWork.Close;
       quWork.SQL.Clear;
       quInsertHodkaD.ParamByName('HodkaNo').AsInteger :=  quHodkaMHodkaNo.AsInteger;
       quWork.SQL.Add('select Max(DetailNo) DetailNo from HodkaD where HodkaNo=:HodkaNo');
       quWork.ParamByName('HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
       quWork.Open;
       quInsertHodkaD.ParamByName('DetailNo').AsInteger :=  quWork.FieldByName('DetailNo').AsInteger+1;
       quWork.Close;
       quInsertHodkaD.ParamByName('NaklNo').AsInteger :=  PRetNaklsToHodka(ListNakl[i])^.NaklNo;
       quInsertHodkaD.ParamByName('PointNo').AsInteger :=  PRetNaklsToHodka(ListNakl[i])^.PointNo;
       if (Mode =2) or (Mode=3) then
        quInsertHodkaD.ParamByName('PlanDlvTime').AsDateTime :=  PRetNaklsToHodka(ListNakl[i])^.PlanDlvTime;
       quInsertHodkaD.ExecSQL;
      end;
      fmHodki.quHodkaD.Close;
      fmHodki.quHodkaD.ParamByName('@Order').AsString:=' OrderNo,PlanDlvTime,Name,Address  ';
      fmHodki.quHodkaD.ParamByName('@HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
      fmHodki.quHodkaD.Open;
    end
   else
    if Mode =2 then
     begin
    //  fmHodki.quHodkaD.Close;
    //  fmHodki.quHodkaD.ParamByName('@HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
    //  fmHodki.quHodkaD.Open;
      ShowMessage('Накладные отсутствуют.');
     end;
   finally
   for i:=0 to ListNakl.Count-1 do
    FreeMem(PRetNaklsToHodka(ListNakl[i]));
   ListNakl.Free;
   end;
end;

procedure TfmEditHodka.acSetOrderNoExecute(Sender: TObject);
begin
 if Application.MessageBox('Будет установлен новый порядок следования накладных. Продолжить? ','Установка',MB_YESNO)=ID_YES then
  begin
   SetOrderNoToHodka;
  end;
end;

procedure TfmEditHodka.SetOrderNoToHodka;
begin
   try
    spSetOrderNoToHodkaD.Close;
    spSetOrderNoToHodkaD.ParamByName('@HodkaNo').AsInteger:=fmHodki.quHodkaMHodkaNo.AsInteger;
    spSetOrderNoToHodkaD.Open;
    while not spSetOrderNoToHodkaD.Eof do
     begin
      fmHodki.quHodkaD.Locate('DetailNo',spSetOrderNoToHodkaDDetailNo.AsInteger,[]);
      fmHodki.quHodkaD.Edit;
      fmHodki.quHodkaDOrderNo.AsInteger:= spSetOrderNoToHodkaDOrderNo.AsInteger;
      fmHodki.quHodkaD.Post;
      spSetOrderNoToHodkaD.Next;
     end;
   finally
   spSetOrderNoToHodkaD.Close;
   fmHodki.quHodkaD.Close;
   fmHodki.quHodkaD.ParamByName('@HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
   fmHodki.quHodkaD.Open;
   end ;

end;

procedure TfmEditHodka.acInsertUnitExecute(Sender: TObject);
begin
   if fmHodki.quHodkaMLocked.AsBoolean then exit;
   if fmHodki.quHodkaMLockedNakl.AsBoolean then exit;
   AddUnitToHodka;
//   if fmHodki.quHodkaD.State=dsInsert then fmHodki.quHodkaD.Cancel;
end;

procedure TfmEditHodka.AddUnitToHodka;
var ListNakl: TList;
    i: integer;
begin
   ListNakl:=TList.Create;
   try
   UnitsToHodka(fmHodki.quHodkaMDateHodka.AsDateTime,
                 fmHodki.quHodkaMDateHodka.AsDateTime,
                 ListNakl)  ;

   with fmHodki do
   if ListNakl.Count>0 then
    begin
     quHodkaM.Edit;
     quHodkaMUserUpdateNo.AsInteger := Data0.UserNo;
   	 quHodkaMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
     quHodkaM.Post;
     for i:=0 to ListNakl.Count-1 do
      begin
       {quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('Update UnitM set HodkaNo=:HodkaNo where UnitNo=:UnitNo');
       quWork.ParamByName('HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
       quWork.ParamByName('UnitNo').AsInteger:=PRetUnitsToHodka(ListNakl[i])^.UnitNo;
       quWork.ExecSQL;
       quWork.Close;}

       spUpdateUnitOnHodka.Close;
       spUpdateUnitOnHodka.ParamByName('@HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
       spUpdateUnitOnHodka.ParamByName('@UnitNo').AsInteger:=PRetUnitsToHodka(ListNakl[i])^.UnitNo;;
       spUpdateUnitOnHodka.ParamByName('@Mode').AsInteger := 0;
       spUpdateUnitOnHodka.ExecProc;

      end;
      fmHodki.quHodkaD.Close;
      fmHodki.quHodkaD.ParamByName('@Order').AsString:=' OrderNo,PlanDlvTime,Name,Address  ';
      fmHodki.quHodkaD.ParamByName('@HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
      fmHodki.quHodkaD.Open;

      fmHodki.quUnitM.Close;
      fmHodki.quUnitM.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
      fmHodki.quUnitM.Open;

      DBSumList1.RecalcAll;
     end;
   finally
   for i:=0 to ListNakl.Count-1 do
    FreeMem(PRetNaklsToHodka(ListNakl[i]));
   ListNakl.Free;
   spUpdateUnitOnHodka.Close;
   end;
end;

procedure TfmEditHodka.acDeleteUnitExecute(Sender: TObject);
var First : boolean;
    Index : integer;
begin
 if (fmHodki.quHodkaMLocked.AsBoolean or fmHodki.quHodkaMLockedNakl.AsBoolean) then exit;
 with fmHodki do
  begin
   if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
    begin
     try
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('Update UnitM set HodkaNo=null where HodkaNo=:HodkaNo and UnitNo=:UnitNo');
     quWork.ParamByName('HodkaNo').AsInteger:=quHodkaMHodkaNo.AsInteger;
     quWork.ParamByName('UnitNo').AsInteger:=quUnitMUnitNo.asInteger;
     quWork.ExecSQL;
     quWork.Close;

     quUnitM.Close;
     quUnitM.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaMHodkaNo.AsInteger;
     quUnitM.Open;

     DBSumList1.RecalcAll;
     finally
     end;

    end;
  end;


end;

end.
