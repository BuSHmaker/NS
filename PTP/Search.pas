unit Search;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, ExtCtrls,PopulatedPoint,
  region,State,TypePopulatedPoint,TradeRegion,PlanCategory,
  TypeTradePoint,Employee,DayOfWeek;
 type
  TRetSearch=record
   FieldName:string;
   Text:string;
   Index : Integer;
   RetPopulatedPoint:TRetPopulatedPoint ;
   RetRegion :TRetRegion;
   RetState : TRetState;
   RetTypePopulatedPoint:TRetTypePopulatedPoint;
   RetTradeRegion:TRetTradeRegion;
   RetPlanCategory:TRetPlanCategory;
   RetTypeTradePoint:TRetTypeTradePoint;
   RetEmployee : TRetEmployee;
   RetDayOfWeek : TRetDayOfWeek;
   WorkFlag : integer;
end;
type
  TfmSearch = class(TForm)
    ComboBox1: TComboBox;
    Edit: TEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ComboEdit1: TComboEdit;
    ComboEdit2: TComboEdit;
    ComboEdit3: TComboEdit;
    ComboEdit4: TComboEdit;
    ComboEdit5: TComboEdit;
    ComboEdit6: TComboEdit;
    ComboEdit8: TComboEdit;
    ComboEdit7: TComboEdit;
    Label10: TLabel;
    ComboEdit9: TComboEdit;
    Label11: TLabel;
    RadioGroup1: TRadioGroup;
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ComboEdit2ButtonClick(Sender: TObject);
    procedure ComboEdit3ButtonClick(Sender: TObject);
    procedure ComboEdit4ButtonClick(Sender: TObject);
    procedure ComboEdit5ButtonClick(Sender: TObject);
    procedure ComboEdit6ButtonClick(Sender: TObject);
    procedure ComboEdit8ButtonClick(Sender: TObject);
    procedure ComboEdit7ButtonClick(Sender: TObject);
    procedure ComboEdit9ButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    RSearch : TRetSearch;
  end;

var
  fmSearch: TfmSearch;
 procedure EditSearch(var RetSearch: TRetSearch; List:TStrings);
implementation

{$R *.dfm}
procedure EditSearch(var RetSearch: TRetSearch; List:TStrings);
begin
 fmSearch:= TfmSearch.Create(Application);
 try
 with fmSearch do
  begin
   ComboBox1.Items.Assign(List);
   ComboBox1.ItemIndex := 0;
   if ShowModal=mrOk then
    begin
     RetSearch := RSearch;
     RetSearch.FieldName := ComboBox1.Text;
     RetSearch.Text      := Edit.Text;
     RetSearch.Index     := ComboBox1.ItemIndex;
     RetSearch.WorkFlag  := RadioGroup1.ItemIndex;
    end
   else
    begin
     RetSearch.Index    := -1;
    end;
  end;
 finally
 fmSearch.Free;
 end;
end;
procedure TfmSearch.ComboEdit1ButtonClick(Sender: TObject);
begin
  RSearch.RetPopulatedPoint := EnterPopulatedPoint(True);
  if RSearch.RetPopulatedPoint.PopulatedPointNo <> 0
  then ComboEdit1.Text := RSearch.RetPopulatedPoint.PopulatedPointName;
end;

procedure TfmSearch.ComboEdit2ButtonClick(Sender: TObject);
begin
  RSearch.RetRegion := EnterRegion(True);
  if RSearch.RetRegion.RegionNo <> 0
  then ComboEdit2.Text := RSearch.RetRegion.RegionName;
end;

procedure TfmSearch.ComboEdit3ButtonClick(Sender: TObject);
begin
  RSearch.RetState := EnterState(True);
  if RSearch.RetState.StateNo <> 0
  then ComboEdit3.Text := RSearch.RetState.StateName;
end;

procedure TfmSearch.ComboEdit4ButtonClick(Sender: TObject);
begin
  RSearch.RetTypePopulatedPoint := EnterTypePopulatedPoint(True);
  if RSearch.RetTypePopulatedPoint.TypePopulatedPointNo <> 0
  then ComboEdit4.Text := RSearch.RetTypePopulatedPoint.TypePopulatedPointName;
end;

procedure TfmSearch.ComboEdit5ButtonClick(Sender: TObject);
begin
  RSearch.RetTradeRegion := EnterTradeRegion(True);
  if RSearch.RetTradeRegion.TradeRegionNo <> 0
  then ComboEdit5.Text := RSearch.RetTradeRegion.TradeRegionName;
end;

procedure TfmSearch.ComboEdit6ButtonClick(Sender: TObject);
begin
  RSearch.RetPlanCategory := EnterPlanCategory(True);
  if RSearch.RetPlanCategory.PlanCategoryNo <> 0
  then ComboEdit6.Text := RSearch.RetPlanCategory.PlanCategoryName;
end;

procedure TfmSearch.ComboEdit8ButtonClick(Sender: TObject);
begin
  RSearch.RetTypeTradePoint := EnterTypeTradePoint(True);
  if RSearch.RetTypeTradePoint.TypeTradePointNo <> 0
  then ComboEdit8.Text := RSearch.RetTypeTradePoint.TypeTradePointName;
end;

procedure TfmSearch.ComboEdit7ButtonClick(Sender: TObject);
begin
  RSearch.RetEmployee := EnterEmployee(True,'0=0');
  if RSearch.RetEmployee.EmployeeNo <> 0
  then ComboEdit7.Text := RSearch.RetEmployee.EmployeeName;
end;

procedure TfmSearch.ComboEdit9ButtonClick(Sender: TObject);
begin
  RSearch.RetDayOfWeek := EnterDayOfWeek(True);
  if RSearch.RetDayOfWeek.DayOfWeekNo <> 0
  then ComboEdit9.Text := RSearch.RetDayOfWeek.DayOfWeekName;
end;

end.
