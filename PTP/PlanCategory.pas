unit PlanCategory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPlanCategory,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmPlanCategory = class(TForm)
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
    N4: TMenuItem;
    N5: TMenuItem;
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
  private
      SearchString:string;

    { Private declarations }
  public
      SelectMode:boolean;
    { Public declarations }
  end;
type
  TRetPlanCategory=record
   PlanCategoryNo:integer;
   PlanCategoryName:string
end;
var
  fmPlanCategory: TfmPlanCategory;
  function EnterPlanCategory(Select:boolean):TRetPlanCategory;
implementation
uses  data_tp,iutils,editPlanCategory;

{$R *.DFM}
function EnterPlanCategory(Select:boolean):TRetPlanCategory;
begin
 Result.PlanCategoryNo:=0;
 fmPlanCategory:=TfmPlanCategory.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmPlanCategory.DBGridEh1.Col:=2;
 DataProject.quPlanCategory.Open;
 DataProject.SaveLog(1,6);
 fmPlanCategory.SelectMode := Select;
 if fmPlanCategory.SelectMode then
   begin
     fmPlanCategory.aEdit.ShortCut := VK_F4;
     fmPlanCategory.aEdit.Enabled := False;
     fmPlanCategory.aDel.Enabled := False;
     fmPlanCategory.aAdd.Enabled := False;
   end;
 if fmPlanCategory.ShowModal=mrOk then
  begin
   Result.PlanCategoryNo:=DataProject.quPlanCategoryPlanCategoryNo.AsInteger;
   Result.PlanCategoryName:=DataProject.quPlanCategoryPlanCategoryName.AsString;
  end;
 finally
 DataProject.quPlanCategory.Close;
 DataProject.SaveLog(2,6);
 fmPlanCategory.Free;
 end;
end;


procedure TfmPlanCategory.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditPlanCategory else ModalResult := mrOk;
end;

procedure TfmPlanCategory.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmPlanCategory.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlanCategory.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quPlanCategory, DBGridEh1, ACol, 'PlanCategoryNo', DataProject.quPlanCategoryPlanCategoryNo.AsInteger);
end;

procedure TfmPlanCategory.aAddExecute(Sender: TObject);
begin
  DataProject.quPlanCategory.Append;
 EnterEditPlanCategory;
end;

procedure TfmPlanCategory.aEditExecute(Sender: TObject);
begin
   EnterEditPlanCategory;
//    SetSortingInDBGridEh(DataProject.quPlanCategory, DBGridEh1, -1, 'PlanCategoryNo', DataProject.quPlanCategoryPlanCategoryNo.AsInteger);
end;

procedure TfmPlanCategory.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('категорию планирования',DataProject.quPlanCategory);
end;

procedure TfmPlanCategory.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
