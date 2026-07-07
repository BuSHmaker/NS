unit SearchTP_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, ExtCtrls,PopulatedPoint_boss,
  region_boss,State_boss,TypePopulatedPoint_boss,TradeRegion_boss,PlanCategory_boss,
  TypeTradePoint_boss,Employee_boss,DayOfWeek_boss;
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
  TfmSearchTP = class(TForm)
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
    cePopulatedPoint: TComboEdit;
    ceRegion: TComboEdit;
    ceState: TComboEdit;
    ceTypePopulatedPoint: TComboEdit;
    ceTradeRegion: TComboEdit;
    cePlanCategory: TComboEdit;
    ceTypeTradePoint: TComboEdit;
    ceEmployee: TComboEdit;
    Label10: TLabel;
    ceDayOfWeek: TComboEdit;
    Label11: TLabel;
    RadioGroup1: TRadioGroup;
    bbTypePopulatedPoint: TBitBtn;
    bbRegion: TBitBtn;
    bbDatofWeek: TBitBtn;
    bbTypeTradePoint: TBitBtn;
    bbTradeRegion: TBitBtn;
    bbState: TBitBtn;
    bbPopulatedPoint: TBitBtn;
    bbFieldText: TBitBtn;
    bbPlanCategory: TBitBtn;
    bbEmployee: TBitBtn;
    procedure cePopulatedPointButtonClick(Sender: TObject);
    procedure ceRegionButtonClick(Sender: TObject);
    procedure ceStateButtonClick(Sender: TObject);
    procedure ceTypePopulatedPointButtonClick(Sender: TObject);
    procedure ceTradeRegionButtonClick(Sender: TObject);
    procedure cePlanCategoryButtonClick(Sender: TObject);
    procedure ceTypeTradePointButtonClick(Sender: TObject);
    procedure ceEmployeeButtonClick(Sender: TObject);
    procedure ceDayOfWeekButtonClick(Sender: TObject);
    procedure bbFieldTextClick(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure bbPopulatedPointClick(Sender: TObject);
    procedure bbRegionClick(Sender: TObject);
    procedure bbStateClick(Sender: TObject);
    procedure bbTypePopulatedPointClick(Sender: TObject);
    procedure bbTradeRegionClick(Sender: TObject);
    procedure bbPlanCategoryClick(Sender: TObject);
    procedure bbTypeTradePointClick(Sender: TObject);
    procedure bbEmployeeClick(Sender: TObject);
    procedure bbDatofWeekClick(Sender: TObject);
  private
    { Private declarations }
  public
    RSearch : TRetSearch;
    SelectMode : Boolean;
      { Public declarations }
    procedure LoadFromRSearch;
    procedure SaveToRetSearch(var RetSearch:TRetSearch);

  end;

var
  fmSearchTP: TfmSearchTP;
 procedure EditSearch(var RetSearch: TRetSearch; List:TStrings; SelMode : Boolean);
implementation

{$R *.dfm}
procedure EditSearch(var RetSearch: TRetSearch; List:TStrings; SelMode : Boolean);
begin
 fmSearchTP:= TfmSearchTP.Create(Application);
 try
 with fmSearchTP do
  begin
   SelectMode := SelMode;
   ComboBox1.Items.Assign(List);
   RSearch := RetSearch;
   LoadFromRSearch;
   if ShowModal=mrOk then SaveToRetSearch(RetSearch)
  end;
 finally
 fmSearchTP.Free;
 end;
end;
procedure TfmSearchTP.cePopulatedPointButtonClick(Sender: TObject);
begin
  RSearch.RetPopulatedPoint := EnterPopulatedPoint(True,SelectMode);
  if RSearch.RetPopulatedPoint.PopulatedPointNo <> 0
  then
   begin
      bbPopulatedPoint.Visible := True;
      cePopulatedPoint.Text := RSearch.RetPopulatedPoint.PopulatedPointName;
   end;
end;

procedure TfmSearchTP.ceRegionButtonClick(Sender: TObject);
begin
  RSearch.RetRegion := EnterRegion(True);
  if RSearch.RetRegion.RegionNo <> 0
  then
     begin
      bbRegion.Visible := True;
      ceRegion.Text := RSearch.RetRegion.RegionName;
     end;
end;

procedure TfmSearchTP.ceStateButtonClick(Sender: TObject);
begin
  RSearch.RetState := EnterState(True);
  if RSearch.RetState.StateNo <> 0
  then
    begin
      bbRegion.Visible := True;
      ceState.Text := RSearch.RetState.StateName;
    end;
end;

procedure TfmSearchTP.ceTypePopulatedPointButtonClick(Sender: TObject);
begin
  RSearch.RetTypePopulatedPoint := EnterTypePopulatedPoint(True);
  if RSearch.RetTypePopulatedPoint.TypePopulatedPointNo <> 0
  then
   begin
      bbTypePopulatedPoint.Visible := True;
      ceTypePopulatedPoint.Text := RSearch.RetTypePopulatedPoint.TypePopulatedPointName;
   end;
end;

procedure TfmSearchTP.ceTradeRegionButtonClick(Sender: TObject);
begin
  RSearch.RetTradeRegion := EnterTradeRegion(True);
  if RSearch.RetTradeRegion.TradeRegionNo <> 0
  then
    begin
      bbTradeRegion.Visible := True;
      ceTradeRegion.Text := RSearch.RetTradeRegion.TradeRegionName;
    end;
end;

procedure TfmSearchTP.cePlanCategoryButtonClick(Sender: TObject);
begin
  RSearch.RetPlanCategory := EnterPlanCategory(True);
  if RSearch.RetPlanCategory.PlanCategoryNo <> 0
  then
    begin
      bbPlanCategory.Visible := True;
      cePlanCategory.Text := RSearch.RetPlanCategory.PlanCategoryName;
    end;
end;

procedure TfmSearchTP.ceTypeTradePointButtonClick(Sender: TObject);
begin
  RSearch.RetTypeTradePoint := EnterTypeTradePoint(True);
  if RSearch.RetTypeTradePoint.TypeTradePointNo <> 0
  then
      begin
        bbTypeTradePoint.Visible := True;
        ceTypeTradePoint.Text := RSearch.RetTypeTradePoint.TypeTradePointName;
      end;
end;

procedure TfmSearchTP.ceEmployeeButtonClick(Sender: TObject);
begin
  RSearch.RetEmployee := EnterEmployee(True,'0=0',SelectMode);
  if RSearch.RetEmployee.EmployeeNo <> 0
  then
    begin
      bbEmployee.Visible := True;
      ceEmployee.Text := RSearch.RetEmployee.EmployeeName;
     end;
end;

procedure TfmSearchTP.ceDayOfWeekButtonClick(Sender: TObject);
begin
  RSearch.RetDayOfWeek := EnterDayOfWeek(True);
  if RSearch.RetDayOfWeek.DayOfWeekNo <> 0
  then
    begin
      bbDatofWeek.Visible := True;
      ceDayOfWeek.Text := RSearch.RetDayOfWeek.DayOfWeekName;
    end;
end;

procedure TfmSearchTP.LoadFromRSearch;
begin
  Edit.Text                 := RSearch.Text;
  bbFieldText.Visible       := (Edit.Text <> '');
  ComboBox1.ItemIndex       := RSearch.Index;
  RadioGroup1.ItemIndex     := RSearch.WorkFlag;
  cePopulatedPoint.Text     := RSearch.RetPopulatedPoint.PopulatedPointName;
  ceRegion.Text             := RSearch.RetRegion.RegionName;
  ceState.Text              := RSearch.RetState.StateName;
  ceTypePopulatedPoint.Text := RSearch.RetTypePopulatedPoint.TypePopulatedPointName;
  ceTradeRegion.Text        := RSearch.RetTradeRegion.TradeRegionName;
  cePlanCategory.Text       := RSearch.RetPlanCategory.PlanCategoryName;
  ceTypeTradePoint.Text     := RSearch.RetTypeTradePoint.TypeTradePointName;
  ceEmployee.Text           := RSearch.RetEmployee.EmployeeName;
  ceDayOfWeek.Text           := RSearch.RetDayOfWeek.DayOfWeekName;
  bbPopulatedPoint.Visible  := ( RSearch.RetPopulatedPoint.PopulatedPointNo <> 0);
  bbRegion.Visible          := (RSearch.RetRegion.RegionNo <> 0);
  bbState.Visible           := (RSearch.RetState.StateNo <> 0);
  bbTypePopulatedPoint.Visible := (RSearch.RetTypePopulatedPoint.TypePopulatedPointNo <> 0);
  bbTradeRegion.Visible     := (RSearch.RetTradeRegion.TradeRegionNo <> 0);
  bbPlanCategory.Visible    := (RSearch.RetPlanCategory.PlanCategoryNo <> 0);
  bbTypeTradePoint.Visible  := (RSearch.RetTypeTradePoint.TypeTradePointNo <> 0);
  bbEmployee.Visible        := (RSearch.RetEmployee.EmployeeNo <> 0);
  bbDatofWeek.Visible       := (RSearch.RetDayOfWeek.DayOfWeekNo <> 0);
end;

procedure TfmSearchTP.SaveToRetSearch(Var RetSearch : TRetSearch);
begin
     RetSearch := RSearch;
     RetSearch.Text := Edit.Text;
     RetSearch.Index     := ComboBox1.ItemIndex;
     RetSearch.WorkFlag  := RadioGroup1.ItemIndex;
end;

procedure TfmSearchTP.bbFieldTextClick(Sender: TObject);
begin
  Edit.Text := '';
  bbFieldText.Visible := False;
end;

procedure TfmSearchTP.EditChange(Sender: TObject);
begin
  bbFieldText.Visible := True;
end;

procedure TfmSearchTP.bbPopulatedPointClick(Sender: TObject);
begin
 RSearch.RetPopulatedPoint.PopulatedPointNo := 0;
 RSearch.RetPopulatedPoint.PopulatedPointName := '';
 cePopulatedPoint.Text := '';
 bbPopulatedPoint.Visible := False;
end;

procedure TfmSearchTP.bbRegionClick(Sender: TObject);
begin
 RSearch.RetRegion.RegionNo := 0;
 RSearch.RetRegion.RegionName := '';
 ceRegion.Text := '';
 bbRegion.Visible := False;
end;

procedure TfmSearchTP.bbStateClick(Sender: TObject);
begin
 RSearch.RetState.StateNo := 0;
 RSearch.RetState.StateName := '';
 ceState.Text := '';
 bbState.Visible := False;
end;

procedure TfmSearchTP.bbTypePopulatedPointClick(Sender: TObject);
begin
 RSearch.RetTypePopulatedPoint.TypePopulatedPointNo := 0;
 RSearch.RetTypePopulatedPoint.TypePopulatedPointName := '';
 ceTypePopulatedPoint.Text := '';
 bbTypePopulatedPoint.Visible := False;
end;

procedure TfmSearchTP.bbTradeRegionClick(Sender: TObject);
begin
 RSearch.RetTradeRegion.TradeRegionNo := 0;
 RSearch.RetTradeRegion.TradeRegionName := '';
 ceTradeRegion.Text := '';
 bbTradeRegion.Visible := False;
end;

procedure TfmSearchTP.bbPlanCategoryClick(Sender: TObject);
begin
 RSearch.RetPlanCategory.PlanCategoryNo := 0;
 RSearch.RetPlanCategory.PlanCategoryName := '';
 cePlanCategory.Text := '';
 bbPlanCategory.Visible := False;
end;

procedure TfmSearchTP.bbTypeTradePointClick(Sender: TObject);
begin
 RSearch.RetTypeTradePoint.TypeTradePointNo := 0;
 RSearch.RetTypeTradePoint.TypeTradePointName := '';
 ceTypeTradePoint.Text := '';
 bbTypeTradePoint.Visible := False;
end;

procedure TfmSearchTP.bbEmployeeClick(Sender: TObject);
begin
 RSearch.RetEmployee.EmployeeNo := 0;
 RSearch.RetEmployee.EmployeeName := '';
 ceEmployee.Text := '';
 bbEmployee.Visible := False;
end;

procedure TfmSearchTP.bbDatofWeekClick(Sender: TObject);
begin
 RSearch.RetDayOfWeek.DayOfWeekNo := 0;
 RSearch.RetDayOfWeek.DayOfWeekName := '';
 ceDayOfWeek.Text := '';
 bbDatofWeek.Visible := False;
end;

end.
