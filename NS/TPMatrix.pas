unit TPMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTPMatrix,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTPMatrix = class(TForm)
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
  TRetTPMatrix=record
   TPMatrixNo:integer;
   TPMatrixName:string
end;
var
  fmTPMatrix: TfmTPMatrix;
  function EnterTPMatrix(Select:boolean):TRetTPMatrix;
implementation
uses  data_tp,data_ptp, iutils,EditTPMatrix;

{$R *.DFM}
function EnterTPMatrix(Select:boolean):TRetTPMatrix;
begin
 Result.TPMatrixNo:=0;
 fmTPMatrix:=TfmTPMatrix.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTPMatrix.DBGridEh1.Col:=2;
 fmTPMatrix.SelectMode := Select;
 DataProject_ptp.quMonth.Open;
 DataProject.quPlanCategory.Open;
 fmTPMatrix.DefStrFilter := '0=0';
 if fmTPMatrix.SelectMode then fmTPMatrix.aEdit.ShortCut := VK_F4	;

 fmTPMatrix.SetFilter('0=0');
 if fmTPMatrix.ShowModal=mrOk then
  begin
   Result.TPMatrixNo:=DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger;
   Result.TPMatrixName:=DataProject_ptp.quTPMatrixMonthNo.AsString;
  end;
 finally
 DataProject_ptp.quMonth.Close;
 DataProject.quPlanCategory.Close;
 DataProject_ptp.quTPMatrix.Close;
 fmTPMatrix.Free;
 end;
end;


procedure TfmTPMatrix.DBGridEh1DblClick(Sender: TObject);
begin
 if not SelectMode then EnterEditTPMatrix else ModalResult := mrOk;
end;

procedure TfmTPMatrix.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTPMatrix.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTPMatrix.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject_ptp.quTPMatrix, DBGridEh1, ACol, 'TPMatrixNo', DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger);
end;

procedure TfmTPMatrix.aAddExecute(Sender: TObject);
begin
 DataProject_ptp.quTPMatrix.Append;
 EnterEditTPMatrix;
 SetSortingInDBGridEh(DataProject_ptp.quTPMatrix, DBGridEh1, -1, 'TPMatrixNo', DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger);
end;

procedure TfmTPMatrix.aEditExecute(Sender: TObject);
begin
 EnterEditTPMatrix;
 SetSortingInDBGridEh(DataProject_ptp.quTPMatrix, DBGridEh1, -1, 'TPMatrixNo', DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger);
end;

procedure TfmTPMatrix.aDelExecute(Sender: TObject);
begin
 DeleteWithMessage('месяц',DataProject_ptp.quTPMatrix);
end;

procedure TfmTPMatrix.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmTPMatrix.SetFilter(StrFilter:string) ;
begin
     Screen.Cursor:=crHourGlass;
      DataProject_ptp.quTPMatrix.Close;
      DataProject_ptp.quTPMatrix.MacroByName('_Where').AsString := StrFilter;
      DataProject_ptp.quTPMatrix.Open;
      //DataProject.quTPMatrix.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
end  ;
procedure TfmTPMatrix.aCopyExecute(Sender: TObject);
var PlanCategoryNo,MonthNo, YearNo,TPMatrixNoFrom, TPMatrixNoTo  : integer;
begin
if (Application.MessageBox('Вы хотите произвести копирование матрицы плана?','Копирование',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
with DataProject_ptp do
 begin
    if not quTPMatrix.IsEmpty then
     begin
      PlanCategoryNo := quTPMatrixPlanCategoryNo.AsInteger;
      TPMatrixNoFrom := quTPMatrixTPMatrixNo.AsInteger;
      quTPMatrix.Append;
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('SELECT MonthNo, YearNo FROM TPMatrix where TPMatrixNo = (select max(TPMatrixNo) from TPMatrix)');
      quWork.Open;
      MonthNo := quWork.FieldByName('MonthNo').AsInteger;
      YearNo  := quWork.FieldByName('YearNo').AsInteger;
      MonthNo := MonthNo +1;
      if MonthNo > 12 then begin MonthNo := 1; YearNo := YearNo + 1; end;
      quTPMatrixMonthNo.AsInteger := MonthNo;
      quTPMatrixYearNo.AsInteger  := YearNo;
      quTPMatrixPlanCategoryNo.AsInteger := PlanCategoryNo;
      if not PostWithMessageExepted(DataProject_ptp.quTPMatrix) then
        begin
         TPMatrixNoTo := quTPMatrixTPMatrixNo.AsInteger;
         quWork.Close;
         quWork.SQL.Clear;
         quWork.SQL.Add('INSERT INTO TPMatrixDetail(TPMatrixNo, Number, TovarNo, PlanCount) SELECT '+IntToStr(TPMatrixNoTo)+', Number, TovarNo, PlanCount FROM TPMatrixDetail where TPMatrixNo = '+IntToStr(TPMatrixNoFrom));
         quWork.ExecSQL;
         SetSortingInDBGridEh(DataProject_ptp.quTPMatrix, DBGridEh1, -1, 'TPMatrixNo', DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger);
         EnterEditTPMatrix;
        end
     end;
 end;
 SetSortingInDBGridEh(DataProject_ptp.quTPMatrix, DBGridEh1, -1, 'TPMatrixNo', DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger);
end;

end.
