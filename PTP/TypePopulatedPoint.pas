unit TypePopulatedPoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, EditTypePopulatedPoint, DB,
  DBTables, RxQuery, DBGrids, RXDBCtrl,
  ActnList, Menus;

type
  TfmTypePopulatedPoint = class(TForm)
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
   SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetTypePopulatedPoint=record
   TypePopulatedPointNo:integer;
   TypePopulatedPointName:string
end;
var
  fmTypePopulatedPoint: TfmTypePopulatedPoint;
  function EnterTypePopulatedPoint(Select:boolean):TRetTypePopulatedPoint;
implementation
uses  data_tp, iutils;

{$R *.DFM}
function EnterTypePopulatedPoint(Select:boolean):TRetTypePopulatedPoint;
begin
 Result.TypePopulatedPointNo:=0;
 fmTypePopulatedPoint:=TfmTypePopulatedPoint.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTypePopulatedPoint.DBGridEh1.Col:=2;
  DataProject.quTypePopulatedPoint.Open;
  DataProject.SaveLog(1,13);
  fmTypePopulatedPoint.SelectMode := Select;
  if fmTypePopulatedPoint.SelectMode then
   begin
     fmTypePopulatedPoint.aEdit.ShortCut := VK_F4;
     fmTypePopulatedPoint.aEdit.Enabled  := False;
     fmTypePopulatedPoint.aDel.Enabled   := False;
     fmTypePopulatedPoint.aAdd.Enabled   := False;
   end;
 if fmTypePopulatedPoint.ShowModal=mrOk then
  begin
   Result.TypePopulatedPointNo:=DataProject.quTypePopulatedPointTypePopulatedPointNo.AsInteger;
   Result.TypePopulatedPointName:=DataProject.quTypePopulatedPointTypePopulatedPointName.AsString;
  end;
 finally
 DataProject.quTypePopulatedPoint.Close;
 DataProject.SaveLog(2,13);
 fmTypePopulatedPoint.Free;
 end;
end;


procedure TfmTypePopulatedPoint.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditTypePopulatedPoint else ModalResult := mrOk;
end;

procedure TfmTypePopulatedPoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTypePopulatedPoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTypePopulatedPoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quTypePopulatedPoint, DBGridEh1, ACol, 'TypePopulatedPointNo', DataProject.quTypePopulatedPointTypePopulatedPointNo.AsInteger);
end;

procedure TfmTypePopulatedPoint.aAddExecute(Sender: TObject);
begin
  DataProject.quTypePopulatedPoint.Append;
  EnterEditTypePopulatedPoint;
end;

procedure TfmTypePopulatedPoint.aEditExecute(Sender: TObject);
begin
    EnterEditTypePopulatedPoint;
//    SetSortingInDBGridEh(DataProject.quTypePopulatedPoint, DBGridEh1, -1, 'TypePopulatedPointNo', DataProject.quTypePopulatedPointTypePopulatedPointNo.AsInteger);
end;

procedure TfmTypePopulatedPoint.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('тип населенного пункта',DataProject.quTypePopulatedPoint);
end;

procedure TfmTypePopulatedPoint.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
