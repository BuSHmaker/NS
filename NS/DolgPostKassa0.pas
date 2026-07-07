unit DolgPostKassa0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ActnList, DB, DBTables, Grids, DBGridEh, ToolWin,
  Menus, frxClass, frxDBSet;

type
  TfmDolgPostKassa = class(TForm)
    ActionList1: TActionList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    spDolgPostKassa: TStoredProc;
    dsDolgPostKassa: TDataSource;
    spDolgPostKassaNamePost: TStringField;
    spDolgPostKassaTipName: TStringField;
    spDolgPostKassaBuh: TSmallintField;
    spDolgPostKassaPostNo: TSmallintField;
    spDolgPostKassaSaldoIn: TBCDField;
    spDolgPostKassaSummaPrih: TBCDField;
    spDolgPostKassaSummaRash: TBCDField;
    spDolgPostKassaSaldo: TBCDField;
    spDolgPostKassaDateAvans: TDateTimeField;
    acExit: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acSelect: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acSelectExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrintExecute(Sender: TObject);
  private
    procedure SortOnColumn(ColumnNo: integer);
    { Private declarations }
  public
     SearchString : String;
    { Public declarations }
  end;

var
  fmDolgPostKassa: TfmDolgPostKassa;
procedure DolgPostKassa;
implementation

uses data, avans0;

{$R *.dfm}
procedure DolgPostKassa;
begin
 fmDolgPostKassa:= TfmDolgPostKassa.Create(Application);
 try
   fmDolgPostKassa.spDolgPostKassa.Open;
   fmDolgPostKassa.ShowModal;
 finally
   fmDolgPostKassa.spDolgPostKassa.Close;
   fmDolgPostKassa.Free;
 end;
end;
procedure TfmDolgPostKassa.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmDolgPostKassa.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
   SortOnColumn(ACol);
end;
procedure TfmDolgPostKassa.SortOnColumn(ColumnNo: integer);
var PostNo, Buh: integer;
begin
PostNo   := spDolgPostKassaPostNo.AsInteger;
Buh      := spDolgPostKassaBuh.AsInteger;
if ColumnNo <> -1 then
 begin
  if spDolgPostKassa.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spDolgPostKassa.Close;
        spDolgPostKassa.ParamByName('@OrderBy').AsString := spDolgPostKassa.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
       spDolgPostKassa.Open;
      spDolgPostKassa.Locate('PostNo;Buh', VarArrayOf([PostNo,Buh]), []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spDolgPostKassa.Close;
    spDolgPostKassa.Open;
    spDolgPostKassa.Locate('PostNo;Buh', VarArrayOf([PostNo,Buh]), []);
 end;
end;
procedure TfmDolgPostKassa.DBGridEh1KeyPress(Sender: TObject;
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
 else
  SearchString:='';
end;

procedure TfmDolgPostKassa.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmDolgPostKassa.acSelectExecute(Sender: TObject);
var
 AvansIn : TAvans;
begin
 AvansIn.PostNo    := spDolgPostKassaPostNo.AsInteger;
 AvansIn.PostName  := spDolgPostKassaNamePost.AsString;
 AvansIn.Buh       := spDolgPostKassaBuh.AsInteger;
 AvansIn.DateBegin := 0;
 AvansIn.BuhName   := spDolgPostKassaTipName.AsString;
 AvansIn.LastSumma := spDolgPostKassaSaldoIn.AsFloat;
 Avans(AvansIn);
 SortOnColumn(-1);
end;
procedure TfmDolgPostKassa.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then   Value:='Список подотчетных лиц с долгом на '+DateToStr(Date()); 

end;

procedure TfmDolgPostKassa.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'DolgPostKassa0.FR3');
 frxReport1.ShowReport(true);
end;

end.
