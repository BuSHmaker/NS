unit DolgPostKassa1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, DB, DBTables, Menus, Grids, DBGridEh, ComCtrls,
  ToolWin, StdCtrls, Mask, ToolEdit, DateUtil, frxClass, frxDBSet, CheckLst, IUtils;

type
  TfmDolgPostKassaForPeriod = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    spDolgPostKassa2: TStoredProc;
    dsDolgPostKassa2: TDataSource;
    acRefresh: TAction;
    acPrint: TAction;
    acExit: TAction;
    spDolgPostKassa2NamePost: TStringField;
    spDolgPostKassa2TipName: TStringField;
    spDolgPostKassa2Buh: TSmallintField;
    spDolgPostKassa2PostNo: TSmallintField;
    spDolgPostKassa2SaldoIn: TBCDField;
    spDolgPostKassa2SummaPrih: TBCDField;
    spDolgPostKassa2SummaRash: TBCDField;
    spDolgPostKassa2Saldo: TBCDField;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    deDateEnd: TDateEdit;
    ToolButton5: TToolButton;
    deDateBegin: TDateEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    acSelect: TAction;
    N5: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    clbBuhs: TCheckListBox;
    cbeBuhs: TComboEdit;
    frxReport1: TfrxReport;
    procedure FormCreate(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acSelectExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
   procedure SortOnColumn(ColumnNo: integer);
    { Private declarations }
  public
    SearchString : String;
    clTocbeBuhs  : TCheckListToComboEdit;
    { Public declarations }
  end;

var
  fmDolgPostKassaForPeriod: TfmDolgPostKassaForPeriod;

procedure DolgPostKassaForPeriod;
implementation

uses data, avans0;

{$R *.dfm}
procedure DolgPostKassaForPeriod;
begin
 fmDolgPostKassaForPeriod:= TfmDolgPostKassaForPeriod.Create(Application);
 try
   with fmDolgPostKassaForPeriod do
    begin
      clTocbeBuhs := TCheckListToComboEdit.Create(cbeBuhs,clbBuhs,
                     fmDolgPostKassaForPeriod, 150,
                     dmDataModule.quTipNakl,'TipNo','TipName');
      acRefresh.Execute;
      ShowModal;
    end;
 finally
   fmDolgPostKassaForPeriod.spDolgPostKassa2.Close;
   fmDolgPostKassaForPeriod.Free;
 end;
end;

procedure TfmDolgPostKassaForPeriod.FormCreate(Sender: TObject);
begin
  deDateBegin.Date := LastDayOfPrevMonth+1;
  deDateEnd.Date   := FirstDayOfNextMonth-1;
end;

procedure TfmDolgPostKassaForPeriod.acRefreshExecute(Sender: TObject);
begin
  spDolgPostKassa2.Close;
  spDolgPostKassa2.ParamByName('@DateBegin').AsDate := deDateBegin.Date;
  spDolgPostKassa2.ParamByName('@DateEnd').AsDate := deDateEnd.Date;
  spDolgPostKassa2.ParamByName('@Buhs').AsString := clTocbeBuhs.Value;
  spDolgPostKassa2.Open;
end;
procedure TfmDolgPostKassaForPeriod.SortOnColumn(ColumnNo: integer);
var PostNo, Buh: integer;
begin
PostNo   := spDolgPostKassa2PostNo.AsInteger;
Buh      := spDolgPostKassa2Buh.AsInteger;
if ColumnNo <> -1 then
 begin
  if spDolgPostKassa2.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spDolgPostKassa2.Close;
        spDolgPostKassa2.ParamByName('@DateBegin').AsDate := deDateBegin.Date;
        spDolgPostKassa2.ParamByName('@DateEnd').AsDate := deDateEnd.Date;
         spDolgPostKassa2.ParamByName('@Buhs').AsString := clTocbeBuhs.Value;
        spDolgPostKassa2.ParamByName('@OrderBy').AsString := spDolgPostKassa2.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
       spDolgPostKassa2.Open;
      spDolgPostKassa2.Locate('PostNo;Buh', VarArrayOf([PostNo,Buh]), []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spDolgPostKassa2.Close;
    spDolgPostKassa2.Open;
    spDolgPostKassa2.Locate('PostNo;Buh', VarArrayOf([PostNo,Buh]), []);
 end;
end;


procedure TfmDolgPostKassaForPeriod.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SortOnColumn(ACol);
end;

procedure TfmDolgPostKassaForPeriod.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmDolgPostKassaForPeriod.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
  var Found : Boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (Key in SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
    Found:=DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
    Found:=False;
    SearchString:='';
   end;
   if DBGridEh1.Columns[DBGridEh1.Col-1].Field.DataType=ftString then
   if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else SearchString:='';
end;

procedure TfmDolgPostKassaForPeriod.acSelectExecute(Sender: TObject);
var
 AvansIn : TAvans;
begin
 AvansIn.PostNo    := spDolgPostKassa2PostNo.AsInteger;
 AvansIn.PostName  := spDolgPostKassa2NamePost.AsString;
 AvansIn.Buh       := spDolgPostKassa2Buh.AsInteger;
 AvansIn.DateBegin := deDateBegin.Date;
 AvansIn.DateEnd   := deDateEnd.Date;
 AvansIn.BuhName   := spDolgPostKassa2TipName.AsString;
 Avans(AvansIn);
 SortOnColumn(-1);
end;

procedure TfmDolgPostKassaForPeriod.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmDolgPostKassaForPeriod.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'DolgPostKassa1.FR3');
 frxReport1.ShowReport(true);
end;

procedure TfmDolgPostKassaForPeriod.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName='RepTitle' then
  begin
   Value:='Движение денежных средств по прочим партнерам за ';
   if deDateBegin.Date <> deDateEnd.Date then
   Value:=Value + 'период с '+DateToStr(deDateBegin.Date) +' по '+ DateToStr(deDateEnd.Date)
     else Value:=Value + DateToStr(deDateBegin.Date);
  end;
end;

end.
