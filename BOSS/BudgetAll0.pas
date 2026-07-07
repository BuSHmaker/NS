unit BudgetAll0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, ExtCtrls, Menus, ActnList, Grids, DBGridEh,
  StdCtrls, RXSpin, DB, DBTables;



type
  TEhCol = Class
     FooterValueType : TFooterValueType;
     TipCalcFooter   : integer;
     FooterExist     : Boolean;
     FieldName       : string;
     ColumnExist     : Boolean;
     Width           : integer;
     Caption         : string;
     procedure SetExistForMonth(BeginMonth, EndMonth : integer;RealFieldName : string);
     function  GetColnNo(RealFieldName : string) : integer;
     function  GetColnName(ColnNo : integer) : string;
     function  GetColnNameEx(RealFieldName : string) : string;

     constructor Create(oFieldName : string);
     constructor CreateWithOutFooter(oFieldName : string;
       oWidth:integer; oCaption: string);
     constructor CreateWithFooter(oFieldName : string;
       oWidth : integer; oCaption: string; oFooterValueType : TFooterValueType;
       oTipCalcFooter : integer);
   end;
   TTypeGrid = class
     ListEhCol : TList;
     TypeId : integer;
     constructor Create(oTypeId : integer);
     destructor Destroy;override;
   end;
  TBook = class
     PageControl : TPageControl;
     TabSheet    : TTabSheet;
     constructor Create( pcPageControl : TPageControl; tsTabSheet : TTabSheet);
     function Coincidence(pcPageControl : TPageControl; tsTabSheet : TTabSheet):Boolean;
   end;
  TPageAction = class
       TabSheet   : TTabSheet;
       DBGridEh   : TDBGridEh;
       StoredProc : TStoredProc;
       TipPage    : integer;
       TypeGrid   : TTypeGrid;
       procedure OpenPage;
       procedure OpenStoreProc;
       procedure SumListAfterRecalcAll(Sender: TObject);
       procedure AfterOpen(DataSet: TDataSet);
       constructor Create(oTabSheet : TTabSheet; oDBGridEh : TDBGridEh; oStoredProc:TStoredProc; oTipPage : integer);
  end;
  TPagesAction = class
     ListPages              : TList;
     ListBooks              : TList;
     ListTypeGrid           : TList;
     MainPage               : TPageControl;
     SelectedCurrentPageAction : Boolean;
     CurrentBook            : TBook;
     CurrentPageAction      : TPageAction;
     CurrentTypeGrid        : TTypeGrid;
     procedure AddBook(Book : TBook);
     procedure AddPage(PagesAction : TPageAction);
     procedure OpenCurrentPage;
     procedure ReOpenCurrentPage;
     function FindCurrentPage:Boolean;
     procedure InitTypeGrid;
     destructor Destroy; override;
     constructor Create(oMainPage:TPageControl);
  end;
  TfmBudgetAll = class(TForm)
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    pcBudget: TPageControl;
    tsSale: TTabSheet;
    tsBuy: TTabSheet;
    pcSale: TPageControl;
    tsVolume: TTabSheet;
    tsPrimeCost: TTabSheet;
    tsMarkUp: TTabSheet;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acPrint: TAction;
    acPrint2: TAction;
    PopupMenuPrint: TPopupMenu;
    tsPercentMarkUp: TTabSheet;
    tsAdminExp: TTabSheet;
    pcBuy: TPageControl;
    ts: TTabSheet;
    ts2: TTabSheet;
    tsKredit: TTabSheet;
    DBGdEhVolume: TDBGridEh;
    seYear: TRxSpinEdit;
    acOpenCurent: TAction;
    tsSalary: TTabSheet;
    tsInvest: TTabSheet;
    tsMarketing: TTabSheet;
    tsMoney: TTabSheet;
    tsProfit: TTabSheet;
    tsBalance: TTabSheet;
    cbMonthBegin: TComboBox;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    cbMonthEnd: TComboBox;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    DBGdEhPrimeCost: TDBGridEh;
    DBGdEhMarkUp: TDBGridEh;
    DBGdEhPercentMarkUp: TDBGridEh;
    ReOpenPage: TAction;
    tsPayment: TTabSheet;
    DBGdEhPayment: TDBGridEh;
    procedure acExitExecute(Sender: TObject);
    procedure acOpenCurentExecute(Sender: TObject);
    procedure ReOpenPageExecute(Sender: TObject);
  private
    { Private declarations }
  public
     PagesAction :TPagesAction;
     procedure StartUp;
    { Public declarations }
  end;

var
  fmBudgetAll: TfmBudgetAll;
procedure BudgetAll;
implementation

uses Data0, DateUtils, Utils, Data1;

{$R *.dfm}
procedure BudgetAll;
begin
  fmBudgetAll :=  TfmBudgetAll.Create(Application);
  try
   with fmBudgetAll do
    begin
      StartUp;
//      acOpenCurent.Execute;
      ShowModal;
    end;
  finally
    fmBudgetAll.Free;
  end;

end;


procedure TfmBudgetAll.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmBudgetAll.StartUp;
begin
  seYear.Value := YearOf(Date());
  PagesAction := TPagesAction.Create(pcBudget);
  PagesAction.AddBook(TBook.Create(pcSale, tsSale));
  PagesAction.AddBook(TBook.Create(pcBuy, tsBuy));
  PagesAction.AddPage(TPageAction.Create(tsVolume, DBGdEhVolume,dmBudget.spBudget_Show_SaleVolume,1));
  PagesAction.AddPage(TPageAction.Create(tsPrimeCost, DBGdEhPrimeCost,dmBudget.spBudget_Show_SalePrimeCost,1));
  PagesAction.AddPage(TPageAction.Create(tsMarkUp, DBGdEhMarkUp,dmBudget.spBudget_Show_SaleMarkUp,1));
  PagesAction.AddPage(TPageAction.Create(tsPercentMarkUp, DBGdEhPercentMarkUp,dmBudget.spBudget_Show_SalePercentMarkUp,1));
  PagesAction.AddPage(TPageAction.Create(tsPayment, DBGdEhPayment,dmBudget.spBudget_Show_SaleVolume,1));
end;

procedure TfmBudgetAll.acOpenCurentExecute(Sender: TObject);
begin
  PagesAction.OpenCurrentPage;
// case pcBudget.ActivePageIndex of

// end;
end;

{ TPagesAction }

procedure TPagesAction.AddBook(Book: TBook);
begin
  ListBooks.Add(Book);
end;

procedure TPagesAction.AddPage(PagesAction: TPageAction);
begin
  ListPages.Add(PagesAction);
end;

constructor TPagesAction.Create(oMainPage:TPageControl);
begin
  ListPages    := TList.Create;
  ListBooks    := TList.Create;
  ListTypeGrid := TList.Create;
  MainPage     := oMainPage;
  InitTypeGrid;
end;

destructor TPagesAction.Destroy;
begin
  ListPages.Free;
  ListBooks.Free;
  ListTypeGrid.Free;
end;

function TPagesAction.FindCurrentPage : Boolean;
var i          : integer;
    Book       : TBook;
    PageAction : TPageAction;
    TypeGrid   : TTypeGrid;
begin
 SelectedCurrentPageAction := False;
 i:= 0;
 While i < ListBooks.Count do
   begin
      Book := ListBooks[i];
      if Book.TabSheet.Name = MainPage.ActivePage.Name then
        begin
          CurrentBook := Book;
          i := ListBooks.Count;
        end;
      i := i + 1;
   end;

 i:= 0;
 While i < ListPages.Count do
   begin
      PageAction := ListPages[i];
      if PageAction.TabSheet.Name = CurrentBook.PageControl.ActivePage.Name then
        begin
          CurrentPageAction := PageAction;
          SelectedCurrentPageAction := True;
          i := ListPages.Count;
        end;
      i := i + 1;
   end;

  i:= 0;
if SelectedCurrentPageAction then
 While i < ListTypeGrid.Count do
   begin
      TypeGrid := ListTypeGrid[i];
      if TypeGrid.TypeId = CurrentPageAction.TipPage then
        begin
          CurrentTypeGrid := TypeGrid;
          i := ListTypeGrid.Count;
          CurrentPageAction.TypeGrid := CurrentTypeGrid;
        end;
      i := i + 1;
   end;
 Result := SelectedCurrentPageAction;
end;

procedure TPagesAction.InitTypeGrid;
var TypeGrid : TTypeGrid;
begin
 //
 // Первый тип таблиц
 //
 TypeGrid :=  TTypeGrid.Create(1);
 TypeGrid.ListEhCol.Add(TEhCol.Create('PointNo'));
 TypeGrid.ListEhCol.Add(TEhCol.Create('OrganizationNo'));
 TypeGrid.ListEhCol.Add(TEhCol.Create('PlaceGroupNo'));
 TypeGrid.ListEhCol.Add(TEhCol.Create('PlaceNo'));
 TypeGrid.ListEhCol.Add(TEhCol.Create('PlaceGroupName'));
 TypeGrid.ListEhCol.Add(TEhCol.Create('PointName'));

 TypeGrid.ListEhCol.Add(TEhCol.CreateWithOutFooter('OrganizationName',80,'Организация'));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithOutFooter('PlaceName',80,'Город'));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithOutFooter('CompanyName',120,'Производитель'));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithOutFooter('OrganizationName',80,'Организация'));

 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PlanM', 70, 'план', fvtSum, 1));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('FactM', 70, 'факт', fvtSum, 2));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('DiffM', 70, 'откл.', fvtSum, 3));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PercM', 50, '% от плана', fvtStaticText, 4));

 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PlanQ', 70, 'план', fvtSum, 5));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('FactQ', 70, 'факт', fvtSum, 6));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('DiffQ', 70, 'откл.', fvtSum, 7));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PercQ', 50, '% от плана', fvtStaticText, 8));

 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PlanPrevYear', 70, 'план', fvtSum, 9));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('FactPrevYear', 70, 'факт', fvtSum, 10));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('DiffPrevYear', 70, 'откл.', fvtSum, 11));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PercentDiffPrevYear', 50, '% от плана', fvtStaticText, 12));

 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PlanYear', 70, 'план', fvtSum, 13));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('FactYear', 70, 'факт', fvtSum, 14));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('DiffYear', 70, 'откл.', fvtSum, 15));
 TypeGrid.ListEhCol.Add(TEhCol.CreateWithFooter('PercentDiffYear', 50, '% от плана', fvtStaticText, 16));

 ListTypeGrid.Add(TypeGrid);
 //
 //
 //
end;

procedure TPagesAction.OpenCurrentPage;
begin
 if FindCurrentPage then CurrentPageAction.OpenPage;
end;

procedure TPagesAction.ReOpenCurrentPage;
begin
 if FindCurrentPage then CurrentPageAction.OpenStoreProc;
end;

{ TPageAction }

procedure TPageAction.AfterOpen(DataSet: TDataSet);
var
 i,j:integer;
 Col:TColumnEh;
 EhCol,CurrentEhCol  : TEhCol;
begin
DBGridEh.Columns.Clear;
with TypeGrid do
 begin
 CurrentEhCol := TEhCol.Create('');
 DBGridEh.FrozenCols:=0;
 for i := 0 to StoredProc.FieldCount-1 do
  begin
    j:= 0;
    While  j < ListEhCol.Count do
     begin
      EhCol:= ListEhCol[j];
      if Copy(StoredProc.Fields[i].FieldName,1 , Length(EhCol.FieldName)) = EhCol.FieldName then
           begin
            CurrentEhCol := EhCol;
            j := ListEhCol.Count;
           end;
       j:= j + 1;
      end;

  if CurrentEhCol.GetColnNo(StoredProc.Fields[i].FieldName) <> -1
        then CurrentEhCol.ColumnExist := True;

  CurrentEhCol.SetExistForMonth(fmBudgetAll.cbMonthBegin.ItemIndex+1,
                                fmBudgetAll.cbMonthEnd.ItemIndex+1,
                                StoredProc.Fields[i].FieldName);

  if Not CurrentEhCol.ColumnExist then Continue;
  Col:=DBGridEh.Columns.Add;
  Col.Field:=StoredProc.Fields[i];
  Col.Width := CurrentEhCol.Width;
  Col.Title.Caption := CurrentEhCol.Caption;

  if CurrentEhCol.FooterExist then
    begin
      Col.Footer.ValueType := CurrentEhCol.FooterValueType;
      TFloatField(Col.Field).DisplayFormat:='0.00';
      if ((CurrentEhCol.TipCalcFooter mod 4) <> 0) then
         Col.Footer.FieldName := Col.Field.FieldName;
    end;
   if CurrentEhCol.GetColnNameEx(Col.Field.FieldName) <> '' then
      Col.Title.Caption := CurrentEhCol.GetColnNameEx(Col.Field.FieldName) +'|'+ Col.Title.Caption;
  end;
  try
    DBGridEh.FrozenCols:=3;
  except
  end;
 end;
end;

constructor TPageAction.Create(oTabSheet :TTabSheet; oDBGridEh : TDBGridEh; oStoredProc:TStoredProc ; oTipPage : integer);
begin
 TabSheet   := oTabSheet;
 DBGridEh   := oDBGridEh;
 StoredProc := oStoredProc;
 TipPage    := oTipPage;
end;

procedure TPageAction.SumListAfterRecalcAll(Sender: TObject);
var i : integer;
     d : double;
begin
 for i := 0 to DBGridEh.Columns.Count-1 do
   begin
    Case TipPage of
    1:
     begin
     if DBGridEh.Columns.Items[i].Footer.ValueType = fvtStaticText then
     if DBGridEh.Columns.Items[i-3].Footer.SumValue <> 0 then
       begin
        d:= 100*DBGridEh.Columns.Items[i-1].Footer.SumValue / DBGridEh.Columns.Items[i-3].Footer.SumValue;
        DBGridEh.Columns.Items[i].Footer.Value := Format('%8.2f',[d]);
       end;
     end;
    end;
   end;
end;


procedure TPageAction.OpenPage;
begin
 //
 if not StoredProc.Active then OpenStoreProc;
end;

procedure TPageAction.OpenStoreProc;
begin
  StoredProc.Close;
  StoredProc.ParamByName('@Year').AsInteger := fmBudgetAll.seYear.AsInteger;
  StoredProc.AfterOpen := AfterOpen;
  StoredProc.Open;
  SumListAfterRecalcAll(nil);
  SumListAfterRecalcAll(nil);
end;

{ TBook }

function TBook.Coincidence(pcPageControl: TPageControl;
  tsTabSheet: TTabSheet): Boolean;
begin
  Result := ((tsTabSheet.Name = TabSheet.Name))// and (PageControl.Name = pcPageControl.Name));
end;

constructor TBook.Create(pcPageControl: TPageControl; tsTabSheet: TTabSheet);
begin
 TabSheet := tsTabSheet;
 PageControl := pcPageControl;
end;

{ TEhCol }


function TEhCol.GetColnName(ColnNo : integer) : string;
begin
 case TipCalcFooter of
      1,2,3,4     : Result := MonthToString(ColnNo,False);
      5,6,7,8     : Result := QuarterToString(ColnNo,False);
      9,10,11,12  : Result := IntToStr(fmBudgetAll.seYear.AsInteger-1)+' год';
      13,14,15,16 : Result := fmBudgetAll.seYear.Text+' год';
      else Result := '';
 end;
end;

function TEhCol.GetColnNo(RealFieldName: string): integer;
begin
  Result := StrToIntDef(Copy(RealFieldName, Length(FieldName) + 1 , Length(RealFieldName)- Length(FieldName) ),-1);
end;


constructor TEhCol.Create(oFieldName: string);
begin
 FieldName   := oFieldName;
 ColumnExist := False;
 FooterExist := False;
end;

constructor TEhCol.CreateWithFooter(oFieldName : string;
       oWidth : integer; oCaption: string;
       oFooterValueType : TFooterValueType;
       oTipCalcFooter : integer);
begin
 FieldName       := oFieldName;
 ColumnExist     := True;
 FooterExist     := True;
 FooterValueType := oFooterValueType;
 Width           := oWidth;
 Caption         := oCaption;
 TipCalcFooter   := oTipCalcFooter;
end;

constructor TEhCol.CreateWithOutFooter(oFieldName: string; oWidth: integer;
  oCaption: string);
begin
 FieldName       := oFieldName;
 ColumnExist     := True;
 FooterExist     := False;
 Width           := oWidth;
 Caption         := oCaption;
end;

function TEhCol.GetColnNameEx(RealFieldName: string): string;
begin
  Result := GetColnName(GetColnNo(RealFieldName));
end;

procedure TEhCol.SetExistForMonth(BeginMonth, EndMonth: integer;RealFieldName : string);
begin
  case  TipCalcFooter of
  1,2,3,4: begin
            if (GetColnNo(RealFieldName) < BeginMonth) or (GetColnNo(RealFieldName) > EndMonth)
                then ColumnExist := False;
           end;

  5,6,7,8: begin
            if ((((GetColnNo(RealFieldName)-1) * 3)+3) < BeginMonth) or
                 ((GetColnNo(RealFieldName)*3-2) > EndMonth)
                 then ColumnExist := False;
           end;
  end;
end;

{ TTypeGrid }

constructor TTypeGrid.Create(oTypeId: integer);
begin
  TypeId := oTypeId;
  ListEhCol := TList.Create;
end;

destructor TTypeGrid.Destroy;
begin
  ListEhCol.Free;
end;


procedure TfmBudgetAll.ReOpenPageExecute(Sender: TObject);
begin
 PagesAction.ReOpenCurrentPage;
end;

end.
