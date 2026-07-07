unit EditTPPlan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, ExtCtrls,
  ToolEdit, CurrEdit, RXDBCtrl, Grids, DBGridEh, Menus, ActnList, ComCtrls,
  ToolWin;

type
  TfmEditTPPlan = class(TForm)
    Panel1: TPanel;
    Label7: TLabel;
    RxDBLookupCombo3: TRxDBLookupCombo;
    Label1: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    aReCulc: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N9: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    aDelAll: TAction;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    aAddTradePoint: TAction;
    Label2: TLabel;
    Label3: TLabel;
    DBDateEdit1: TDBDateEdit;
    DBDateEdit2: TDBDateEdit;
    Label4: TLabel;
    Label5: TLabel;
    dbceVidNaklR: TRxDBComboEdit;
    Label6: TLabel;
    N6: TMenuItem;
    N7: TMenuItem;
    ToolButton5: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    aAddTovar: TAction;
    ToolButton10: TToolButton;
    N8: TMenuItem;
    N10: TMenuItem;
    aReCulcPrice: TAction;
    N11: TMenuItem;
    N12: TMenuItem;
    ToolButton11: TToolButton;
    procedure aReCulcExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function  GetListTovarInPlan:string;
    procedure aEditExecute(Sender: TObject);
    procedure aDelAllExecute(Sender: TObject);
    procedure aAddTradePointExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure dbceVidNaklRButtonClick(Sender: TObject);
    procedure FilldbceVidNaklR;
    function GetListTradePoint: string;
    procedure aAddTovarExecute(Sender: TObject);
    procedure aReCulcPriceExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
          SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTPPlan: TfmEditTPPlan;
   procedure EnterEditTPPlan;

implementation
 uses  data_ptp,data_tp, iutils,Tovar0,EnterNumber,SelectVidNakl0,EditTPPlanTovar,TradePoint;
{$R *.dfm}
procedure EnterEditTPPlan;
begin
 fmEditTPPlan:= TfmEditTPPlan.Create(Application);
 fmEditTPPlan.WindowState := wsMaximized;
 if not (DataProject_ptp.quTPPlan.State in [dsInsert]) then
   begin
     DataProject_ptp.spFillMonthPlanGroup.Close;
     DataProject_ptp.spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
     DataProject_ptp.spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=2;
     DataProject_ptp.spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
     DataProject_ptp.spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
     DataProject_ptp.spFillMonthPlanGroup.Open;
   end
   else  fmEditTPPlan.FilldbceVidNaklR;

 try
   PostWithMessage(DataProject_ptp.quTPPlan,fmEditTPPlan.ShowModal=mrOk);
 finally
   DataProject_ptp.spFillMonthPlanGroup.Close;
   fmEditTPPlan.Free;
 end;

end;
procedure TfmEditTPPlan.aReCulcExecute(Sender: TObject);
var ReCulc : Boolean;
begin
with DataProject_ptp do
 begin
  if DataProject_ptp.spFillMonthPlanGroup.IsEmpty then Reculc := True
     else ReCulc := (Application.MessageBox('План месяца будут пересчитан автоматически. Пересчитать?','Заполнение',MB_YESNO or MB_DEFBUTTON2)=ID_YES);
  if ReCulc then
    if not PostWithMessageExepted(DataProject_ptp.quTPPlan) then
      begin
        spFillMonthPlanGroup.Close;
        spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=1;
        spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
        spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
        spFillMonthPlanGroup.Open;
      end;
 end;
end;

procedure TfmEditTPPlan.aExitExecute(Sender: TObject);
begin

Close;
end;

procedure TfmEditTPPlan.aDelExecute(Sender: TObject);
begin
  if (Application.MessageBox('Вы хотите удалить этот товар полностью из плана?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('delete from TPPlanDetail where TPPlanNo = '+quTPPlanTPPlanNo.AsString + ' and TovarNo = '+spFillMonthPlanGroupTovarNo.AsString);
     quWork.ExecSQL;
     spFillMonthPlanGroup.Delete;
  end;

end;

procedure TfmEditTPPlan.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if (DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit])  then
  if (Application.MessageBox('Сохранить изменения?','Выход с сохранением',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
   begin
    if DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPPlan);

   end
   else
   begin
    if DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit] then DataProject_ptp.quTPPlan.Cancel;

   end;
end;

function TfmEditTPPlan.GetListTovarInPlan: string;
var TovarList : string;
begin
  TovarList := '';
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select distinct TovarNo from TPPlanDetail where TPPlanNo = '+quTPPlanTPPlanNo.AsString);
     quWork.Open;
     quWork.First;
     while not quWork.Eof do
       begin
         TovarList := TovarList + quWork.FieldByName('TovarNo').AsString + ',';
         quWork.Next;
       end;
     quWork.Close;
     if TovarList <> '' then TovarList := Copy(TovarList,1, Length(TovarList)-1);
  end;
  Result := TovarList;
end;

procedure TfmEditTPPlan.aEditExecute(Sender: TObject);
var TovarNo : Integer;
begin
  TovarNo := DataProject_ptp.spFillMonthPlanGroupTovarNo.asInteger;
  EnterEditTPPlanTovar;
  DataProject_ptp.spFillMonthPlanGroup.Close;
  DataProject_ptp.spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
  DataProject_ptp.spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
  DataProject_ptp.spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=2;
  DataProject_ptp.spFillMonthPlanGroup.Open;
  DataProject_ptp.spFillMonthPlanGroup.Locate('TovarNo', TovarNo, [])

end;

procedure TfmEditTPPlan.aDelAllExecute(Sender: TObject);
begin
  if (Application.MessageBox('Вы хотите очистить план на месяц полностью?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('delete from TPPlanDetail where TPPlanNo = '+quTPPlanTPPlanNo.AsString );
     quWork.ExecSQL;
     spFillMonthPlanGroup.Close;
     spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
     spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
     spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=2;
     spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
     spFillMonthPlanGroup.Open;
  end;
end;

procedure TfmEditTPPlan.aAddTradePointExecute(Sender: TObject);
var TradePoints, SearchStr :string;
    RetTradePoint : TRetTradePoint;
begin
   TradePoints := GetListTradePoint;
   if TradePoints = '' then SearchStr := '0=1'
                       else SearchStr :=  '(tp.TradePointNo in ('+TradePoints+'))';
   RetTradePoint := EnterTradePoint(True, SearchStr);
   if  RetTradePoint.TradePointNo <> 0  then
    begin
     with DataProject_ptp do
      begin
        spFillMonthPlanGroup.Close;
        spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=5;
        spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
        spFillMonthPlanGroup.ParamByName('@TradePointNo').AsInteger:=RetTradePoint.TradePointNo;
        spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
        spFillMonthPlanGroup.Open;
       end;
    end;
end;

procedure TfmEditTPPlan.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
if DBGridEh1.Col in  [1,2,3] then
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEditTPPlan.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmEditTPPlan.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEhSP(DataProject_ptp.spFillMonthPlanGroup, DBGridEh1, ACol, 'TovarNo', DataProject_ptp.spFillMonthPlanGroupTovarNo.AsInteger);
end;

procedure TfmEditTPPlan.dbceVidNaklRButtonClick(Sender: TObject);
begin
  if not (DataProject_ptp.quTPPlan.State  in [dsInsert,dsEdit]) then DataProject_ptp.quTPPlan.Edit;
  DataProject_ptp.quTPPlanVidRashNakl.AsString := SelectVidNakl(DataProject_ptp.quTPPlanVidRashNakl.AsString);
  if DataProject_ptp.quTPPlanVidRashNakl.AsString = '' then
    begin
      DataProject_ptp.quTPPlanVidRashNakl.AsString := '(1)' ;
      Application.MessageBox('Виды накладных должны быть введены. Выбран вид накладных товар, если нужно измените.','Внимание!',MB_OK);
    end;
  FilldbceVidNaklR;
end;

procedure TfmEditTPPlan.FilldbceVidNaklR;
begin
with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select dbo.GetVidNaklR('''+DataProject_ptp.quTPPlanVidRashNakl.AsString+''') VidNaklR');
     quWork.Open;
     dbceVidNaklR.Text := quWork.FieldByName('VidNaklR').AsString ;
     quWork.Close;
  end;

end;
function TfmEditTPPlan.GetListTradePoint: string;
var TradePoints : string;
begin
  TradePoints := '';
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select distinct tp.TradePointNo from tradepoint tp left outer join TPPlanDetail pd on pd.TradePointNo = tp.TradePointNo and pd.TPPlanNo = '+quTPPlanTPPlanNo.AsString+' where pd.TradePointNo is null ');
     quWork.Open;
     quWork.First;
     while not quWork.Eof do
       begin
         TradePoints := TradePoints + quWork.FieldByName('TradePointNo').AsString + ',';
         quWork.Next;
       end;
     quWork.Close;
     if TradePoints <> '' then TradePoints := Copy(TradePoints,1, Length(TradePoints)-1);
  end;
  Result := TradePoints;
end;

procedure TfmEditTPPlan.aAddTovarExecute(Sender: TObject);
var RetTovar:TRetTovar; 
begin
  with DataProject_ptp do
  begin
   RetTovar:= Tovar(True,GetListTovarInPlan);
   if RetTovar.TovarNo > 0 then
   begin
        spFillMonthPlanGroup.Close;
        spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=4;
        spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=RetTovar.TovarNo;
        spFillMonthPlanGroup.ParamByName('@TradePointNo').AsInteger:=-1;
        spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
        spFillMonthPlanGroup.Open;
        spFillMonthPlanGroup.Locate('TovarNo', RetTovar.TovarNo,[]);
     end;
  end;
end;

procedure TfmEditTPPlan.aReCulcPriceExecute(Sender: TObject);
var koef : double;
    TovarNo : Integer;
begin
  if DataProject_ptp.spFillMonthPlanGroup.RecordCount > 0 then
  begin
    koef := EnterNumberValue('Введите коеффициент пересчета',1.0);
    if koef <> -1 then
    with DataProject_ptp do
     begin
        TovarNo := spFillMonthPlanGroupTovarNo.AsInteger;
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('update TPPlanDetail set AVGPrice = AVGPrice * '+StringReplace(FloatToStr(koef),',','.',[rfReplaceAll])+' where TPPlanNo = '+quTPPlanTPPlanNo.AsString);
        quWork.ExecSQL;
        spFillMonthPlanGroup.Close;
        spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=2;
        spFillMonthPlanGroup.ParamByName('@TovarNo').AsInteger:=-1;
        spFillMonthPlanGroup.ParamByName('@Order').AsString :=  'c.CompanyName,  t.NameTovar';
        spFillMonthPlanGroup.Open;
        spFillMonthPlanGroup.Locate('TovarNo', TovarNo, [])
     end;
  end;
end;

procedure TfmEditTPPlan.FormShow(Sender: TObject);
begin
 DBGridEh1.Columns[4].Footer.DisplayFormat := '#,##0.00';
 DBGridEh1.Columns[5].Footer.DisplayFormat := '#,##0.00';
 DBGridEh1.Columns[6].Footer.DisplayFormat := '#,##0.00';
 DBGridEh1.Columns[7].Footer.DisplayFormat := '#,##0.00';
end;

end.
