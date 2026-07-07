unit TypePopulatedPoint_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh,  DB,
  DBTables, RxQuery, DBGrids, RXDBCtrl,
  ActnList, Menus;

type
  TfmTypePopulatedPoint = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quTypePopulatedPoint: TRxQuery;
    quTypePopulatedPointTypePopulatedPointNo: TSmallintField;
    quTypePopulatedPointTypePopulatedPointName: TStringField;
    dsTypePopulatedPoint: TDataSource;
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
uses  data0, iutils;

{$R *.DFM}
function EnterTypePopulatedPoint(Select:boolean):TRetTypePopulatedPoint;
begin
 Result.TypePopulatedPointNo:=0;
 fmTypePopulatedPoint:=TfmTypePopulatedPoint.Create(Application);
 try
  fmTypePopulatedPoint.quTypePopulatedPoint.Open;
  fmTypePopulatedPoint.SelectMode := Select;

 if fmTypePopulatedPoint.ShowModal=mrOk then
  begin
   Result.TypePopulatedPointNo:=fmTypePopulatedPoint.quTypePopulatedPointTypePopulatedPointNo.AsInteger;
   Result.TypePopulatedPointName:=fmTypePopulatedPoint.quTypePopulatedPointTypePopulatedPointName.AsString;
  end;
 finally
 fmTypePopulatedPoint.quTypePopulatedPoint.Close;
 fmTypePopulatedPoint.Free;
 end;
end;


procedure TfmTypePopulatedPoint.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmTypePopulatedPoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmTypePopulatedPoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTypePopulatedPoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quTypePopulatedPoint, DBGridEh1, ACol, 'TypePopulatedPointNo', quTypePopulatedPointTypePopulatedPointNo.AsInteger);
end;

procedure TfmTypePopulatedPoint.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
