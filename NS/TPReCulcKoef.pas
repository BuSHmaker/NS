unit TPReCulcKoef;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTPReCulcKoef,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTPReCulcKoef = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N9: TMenuItem;
    aCopy: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    N4: TMenuItem;
    N6: TMenuItem;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aCopyExecute(Sender: TObject);
  private
      SearchString:string;

     Procedure SetFilter(StrFilter: string);
    { Private declarations }
  public
   SelectMode : boolean;
   DefStrFilter : string;
    { Public declarations }
  end;
type
  TRetTPReCulcKoef=record
   TPReCulcKoefNo:integer;
   TPReCulcKoefName:string
end;
var
  fmTPReCulcKoef: TfmTPReCulcKoef;
  function EnterTPReCulcKoef(Select:boolean):TRetTPReCulcKoef;
implementation
uses  data_tp,data_ptp, iutils,EditTPReCulcKoef;

{$R *.DFM}
function EnterTPReCulcKoef(Select:boolean):TRetTPReCulcKoef;
begin
 Result.TPReCulcKoefNo:=0;
 fmTPReCulcKoef:=TfmTPReCulcKoef.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTPReCulcKoef.DBGridEh1.Col:=2;
 fmTPReCulcKoef.SelectMode := Select;
 DataProject_ptp.quMonth.Open;
 fmTPReCulcKoef.DefStrFilter := '0=0';
 if fmTPReCulcKoef.SelectMode then fmTPReCulcKoef.aEdit.ShortCut := VK_F4	;

 fmTPReCulcKoef.SetFilter('0=0');
 if fmTPReCulcKoef.ShowModal=mrOk then
  begin
   Result.TPReCulcKoefNo:=DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger;
   Result.TPReCulcKoefName:=DataProject_ptp.quTPReCulcKoefMonthNo.AsString;
  end;
 finally
 DataProject_ptp.quMonth.Close;
 DataProject_ptp.quTPReCulcKoef.Close;
 fmTPReCulcKoef.Free;
 end;
end;


procedure TfmTPReCulcKoef.DBGridEh1DblClick(Sender: TObject);
begin
 if not SelectMode then EnterEditTPReCulcKoef else ModalResult := mrOk;
end;

procedure TfmTPReCulcKoef.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTPReCulcKoef.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTPReCulcKoef.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoef, DBGridEh1, ACol, 'TPReCulcKoefNo', DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger);
end;

procedure TfmTPReCulcKoef.aAddExecute(Sender: TObject);
begin
 DataProject_ptp.quTPReCulcKoef.Append;
 EnterEditTPReCulcKoef;
 SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoef, DBGridEh1, -1, 'TPReCulcKoefNo', DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger);
end;

procedure TfmTPReCulcKoef.aEditExecute(Sender: TObject);
begin
 EnterEditTPReCulcKoef;
 SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoef, DBGridEh1, -1, 'TPReCulcKoefNo', DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger);
end;

procedure TfmTPReCulcKoef.aDelExecute(Sender: TObject);
begin
 DeleteWithMessage('месяц',DataProject_ptp.quTPReCulcKoef);
end;

procedure TfmTPReCulcKoef.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmTPReCulcKoef.SetFilter(StrFilter:string) ;
begin
     Screen.Cursor:=crHourGlass;
      DataProject_ptp.quTPReCulcKoef.Close;
      DataProject_ptp.quTPReCulcKoef.MacroByName('_Where').AsString := StrFilter;
      DataProject_ptp.quTPReCulcKoef.Open;
      //DataProject.quTPReCulcKoef.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
end  ;
procedure TfmTPReCulcKoef.aCopyExecute(Sender: TObject);
var MonthNo, YearNo,TPReCulcKoefNoFrom, TPReCulcKoefNoTo  : integer;
begin
if (Application.MessageBox('Вы хотите произвести копирование коеффициентов пересчета?','Копирование',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
with DataProject_ptp do
 begin
    if not quTPReCulcKoef.IsEmpty then
     begin
      TPReCulcKoefNoFrom := quTPReCulcKoefTPReCulcKoefNo.AsInteger;
      quTPReCulcKoef.Append;
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('SELECT MonthNo, YearNo FROM TPReCulcKoef where TPReCulcKoefNo = (select max(TPReCulcKoefNo) from TPReCulcKoef)');
      quWork.Open;
      MonthNo := quWork.FieldByName('MonthNo').AsInteger;
      YearNo  := quWork.FieldByName('YearNo').AsInteger;
      MonthNo := MonthNo +1;
      if MonthNo > 12 then begin MonthNo := 1; YearNo := YearNo + 1; end;
      quTPReCulcKoefMonthNo.AsInteger := MonthNo;
      quTPReCulcKoefYearNo.AsInteger  := YearNo;
      PostWithMessage(DataProject_ptp.quTPReCulcKoef);
      TPReCulcKoefNoTo := quTPReCulcKoefTPReCulcKoefNo.AsInteger;
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('INSERT INTO TPReCulcKoefDetail(TPReCulcKoefNo, Number, TovarNo, ReCulcKoef) SELECT '+IntToStr(TPReCulcKoefNoTo)+', Number, TovarNo, ReCulcKoef FROM TPReCulcKoefDetail where TPReCulcKoefNo = '+IntToStr(TPReCulcKoefNoFrom));
      quWork.ExecSQL;
      SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoef, DBGridEh1, -1, 'TPReCulcKoefNo', DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger);
      EnterEditTPReCulcKoef;
     end;
 end;
 SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoef, DBGridEh1, -1, 'TPReCulcKoefNo', DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger);
end;

end.
