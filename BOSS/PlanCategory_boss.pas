unit PlanCategory_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPlanCategory,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmPlanCategory = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quPlanCategory: TRxQuery;
    quPlanCategoryPlanCategoryNo: TSmallintField;
    quPlanCategoryPlanCategoryName: TStringField;
    dsPlanCategory: TDataSource;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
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
uses  data0,iutils;

{$R *.DFM}
function EnterPlanCategory(Select:boolean):TRetPlanCategory;
begin
 Result.PlanCategoryNo:=0;
 fmPlanCategory:=TfmPlanCategory.Create(Application);
 try
 fmPlanCategory.quPlanCategory.Open;
 fmPlanCategory.SelectMode := Select;
 if fmPlanCategory.ShowModal=mrOk then
  begin
   Result.PlanCategoryNo:=fmPlanCategory.quPlanCategoryPlanCategoryNo.AsInteger;
   Result.PlanCategoryName:=fmPlanCategory.quPlanCategoryPlanCategoryName.AsString;
  end;
 finally
 fmPlanCategory.quPlanCategory.Close;
 fmPlanCategory.Free;
 end;
end;


procedure TfmPlanCategory.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmPlanCategory.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmPlanCategory.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlanCategory.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quPlanCategory, DBGridEh1, ACol, 'PlanCategoryNo', quPlanCategoryPlanCategoryNo.AsInteger);
end;

procedure TfmPlanCategory.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
