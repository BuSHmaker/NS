unit TypeTradePoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTypeTradePoint,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTypeTradePoint = class(TForm)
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
  TRetTypeTradePoint=record
   TypeTradePointNo:integer;
   TypeTradePointName:string
end;
var
  fmTypeTradePoint: TfmTypeTradePoint;
  function EnterTypeTradePoint(Select:boolean):TRetTypeTradePoint;
implementation
uses  data_tp,iutils,editTypeTradePoint;

{$R *.DFM}
function EnterTypeTradePoint(Select:boolean):TRetTypeTradePoint;
begin
 Result.TypeTradePointNo:=0;
 fmTypeTradePoint:=TfmTypeTradePoint.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTypeTradePoint.DBGridEh1.Col:=2;
 DataProject.quTypeTradePoint.Open;
 DataProject.SaveLog(1,12);
 fmTypeTradePoint.SelectMode := Select;
 if fmTypeTradePoint.SelectMode then
   begin
     fmTypeTradePoint.aEdit.ShortCut := VK_F4;
     fmTypeTradePoint.aEdit.Enabled  := False;
     fmTypeTradePoint.aDel.Enabled   := False;
     fmTypeTradePoint.aAdd.Enabled   := False;
   end;
 if fmTypeTradePoint.ShowModal=mrOk then
  begin
   Result.TypeTradePointNo:=DataProject.quTypeTradePointTypeTradePointNo.AsInteger;
   Result.TypeTradePointName:=DataProject.quTypeTradePointTypeTradePointName.AsString;
  end;
 finally
 DataProject.quTypeTradePoint.Close;
 DataProject.SaveLog(2,12);
 fmTypeTradePoint.Free;
 end;
end;


procedure TfmTypeTradePoint.DBGridEh1DblClick(Sender: TObject);
begin
  if not SelectMode then EnterEditTypeTradePoint else ModalResult := mrOk;
end;

procedure TfmTypeTradePoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTypeTradePoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTypeTradePoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quTypeTradePoint, DBGridEh1, ACol, 'TypeTradePointNo', DataProject.quTypeTradePointTypeTradePointNo.AsInteger);
end;

procedure TfmTypeTradePoint.aAddExecute(Sender: TObject);
begin
  DataProject.quTypeTradePoint.Append;
 EnterEditTypeTradePoint;
end;

procedure TfmTypeTradePoint.aEditExecute(Sender: TObject);
begin
   EnterEditTypeTradePoint;
//    SetSortingInDBGridEh(DataProject.quTypeTradePoint, DBGridEh1, -1, 'TypeTradePointNo', DataProject.quTypeTradePointTypeTradePointNo.AsInteger);
end;

procedure TfmTypeTradePoint.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('тип торговой точки',DataProject.quTypeTradePoint);
end;

procedure TfmTypeTradePoint.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
