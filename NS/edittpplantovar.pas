unit EditTPPlanTovar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, ExtCtrls,
  ToolEdit, CurrEdit, RXDBCtrl, Grids, DBGridEh, Menus, ActnList, ComCtrls,
  ToolWin;

type
  TfmEditTPPlanTovar = class(TForm)
    Panel1: TPanel;
    Label7: TLabel;
    Label1: TLabel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    Label8: TLabel;
    DBText6: TDBText;
    aReCulcAVGPrice: TAction;
    ToolButton2: TToolButton;
    procedure aReCulcExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aReCulcAVGPriceExecute(Sender: TObject);
  private
          SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTPPlanTovar: TfmEditTPPlanTovar;
   procedure EnterEditTPPlanTovar;

implementation
 uses  data_ptp,data_tp, iutils,Tovar0,EnterNumber,TradePoint;
{$R *.dfm}
procedure EnterEditTPPlanTovar;
begin
 fmEditTPPlanTovar:= TfmEditTPPlanTovar.Create(Application);
 fmEditTPPlanTovar.WindowState := wsMaximized;
 with  DataProject_ptp do
   begin
     spFillMonthPlanTovar.Close;
     spFillMonthPlanTovar.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
     spFillMonthPlanTovar.ParamByName('@Mode').AsInteger:=3;
     spFillMonthPlanTovar.ParamByName('@TovarNo').AsInteger:=DataProject_ptp.spFillMonthPlanGroupTovarNo.AsInteger;
     spFillMonthPlanTovar.ParamByName('@Order').AsString :=  'tp.TradePointNo';
     spFillMonthPlanTovar.Open;
   end;
 try
   PostWithMessageSP(DataProject_ptp.spFillMonthPlanTovar,fmEditTPPlanTovar.ShowModal=mrOk);
 finally
   DataProject_ptp.spFillMonthPlanTovar.Close;
   fmEditTPPlanTovar.Free;
 end;

end;
procedure TfmEditTPPlanTovar.aReCulcExecute(Sender: TObject);
var ReCulc : Boolean;
begin
with DataProject_ptp do
 begin
  if DataProject_ptp.spFillMonthPlanGroup.IsEmpty then Reculc := True;
    ReCulc := (Application.MessageBox('План месяца будут пересчитан автоматически. Пересчитать?','Заполнение',MB_YESNO or MB_DEFBUTTON2)=ID_YES);
  if ReCulc then
    if not PostWithMessageExepted(DataProject_ptp.quTPPlan) then
      begin
        spFillMonthPlanGroup.Close;
        spFillMonthPlanGroup.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanGroup.ParamByName('@Mode').AsInteger:=1;

        spFillMonthPlanGroup.Open;
      end;
 end;
end;

procedure TfmEditTPPlanTovar.aExitExecute(Sender: TObject);
begin

Close;
end;

procedure TfmEditTPPlanTovar.aDelExecute(Sender: TObject);
begin
DeleteWithMessageSP('товар из списка',DataProject_ptp.spFillMonthPlanTovar);
end;

procedure TfmEditTPPlanTovar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if (DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit]) or (DataProject_ptp.spFillMonthPlanTovar.State in [dsInsert,dsEdit]) then
  if (Application.MessageBox('Сохранить изменения?','Выход с сохранением',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
   begin
    if DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPPlan);
    if DataProject_ptp.spFillMonthPlanTovar.State in [dsInsert,dsEdit] then PostWithMessageSP(DataProject_ptp.spFillMonthPlanTovar);
   end
   else
   begin
    if DataProject_ptp.quTPPlan.State in [dsInsert,dsEdit] then DataProject_ptp.quTPPlan.Cancel;
    if DataProject_ptp.spFillMonthPlanTovar.State in [dsInsert,dsEdit] then DataProject_ptp.spFillMonthPlanTovar.Cancel;
   end;
end;

procedure TfmEditTPPlanTovar.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
if DBGridEh1.Col in  [1,2,3] then
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEditTPPlanTovar.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmEditTPPlanTovar.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEhSP(DataProject_ptp.spFillMonthPlanTovar, DBGridEh1, ACol, 'TradePointNo', DataProject_ptp.spFillMonthPlanTovarTradePointNo.AsInteger);
end;



procedure TfmEditTPPlanTovar.aReCulcAVGPriceExecute(Sender: TObject);
var koef : double;
    TradePointNo : Integer;
begin
  if DataProject_ptp.spFillMonthPlanTovar.RecordCount > 0 then
  begin
    koef := EnterNumberValue('Введите коеффициент пересчета',1.0);
    if koef <> -1 then
    with DataProject_ptp do
     begin
        TradePointNo := spFillMonthPlanTovarTradePointNo.AsInteger;
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('update TPPlanDetail set AVGPrice = AVGPrice * '+StringReplace(FloatToStr(koef),',','.',[rfReplaceAll])+' where TPPlanNo = '+quTPPlanTPPlanNo.AsString+' and TovarNo = '+DataProject_ptp.spFillMonthPlanGroupTovarNo.AsString);
        quWork.ExecSQL;
        spFillMonthPlanTovar.Close;
        spFillMonthPlanTovar.ParamByName('@TPPlanNo').AsInteger:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
        spFillMonthPlanTovar.ParamByName('@Mode').AsInteger:=3;
        spFillMonthPlanTovar.ParamByName('@TovarNo').AsInteger:=DataProject_ptp.spFillMonthPlanGroupTovarNo.AsInteger;
        spFillMonthPlanTovar.ParamByName('@Order').AsString :=  'tp.TradePointNo';
        spFillMonthPlanTovar.Open;
        spFillMonthPlanTovar.Locate('TradePointNo', TradePointNo, [])
     end;
  end;
end;

end.
