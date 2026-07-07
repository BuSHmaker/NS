unit PopulatedPoint_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPopulatedPoint,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmPopulatedPoint = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    ToolButton5: TToolButton;
    aFilterRegion: TAction;
    aFilter1: TMenuItem;
    N6: TMenuItem;
    StatusBar1: TStatusBar;
    aFilterAllRegion: TAction;
    PopupMenu2: TPopupMenu;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    quPopulatedPoint: TRxQuery;
    dsPopulatedPoint: TDataSource;
    quPopulatedPointPopulatedPointNo: TSmallintField;
    quPopulatedPointPopulatedPointName: TStringField;
    quPopulatedPointTypePopulatedPointNo: TSmallintField;
    quPopulatedPointRegionNo: TSmallintField;
    quPopulatedPointTypePopulatedPointName: TStringField;
    quPopulatedPointRegionName: TStringField;
    quPopulatedPointStateName: TStringField;
    quPopulatedPointLookupName: TStringField;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aExitExecute(Sender: TObject);
    procedure aFilterRegionExecute(Sender: TObject);
    procedure aFilterAllRegionExecute(Sender: TObject);
  private

      SearchString:string;
      FilterString:string;
      StatusBarString:string;
      procedure SetFilter;
    { Private declarations }
  public
  SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetPopulatedPoint=record
   PopulatedPointNo:integer;
   PopulatedPointName:string
end;
var
  fmPopulatedPoint: TfmPopulatedPoint;
  function EnterPopulatedPoint(Select:boolean;NotShowAction : Boolean = False):TRetPopulatedPoint;
implementation
uses  data0, iutils,Region_boss;

{$R *.DFM}
function EnterPopulatedPoint(Select:boolean;NotShowAction : Boolean = False):TRetPopulatedPoint;
begin
 Result.PopulatedPointNo:=0;
 fmPopulatedPoint:=TfmPopulatedPoint.Create(Application);
 try
 fmPopulatedPoint.SelectMode := Select;
 fmPopulatedPoint.WindowState := wsMaximized;
 fmPopulatedPoint.quPopulatedPoint.Open;
 if fmPopulatedPoint.ShowModal=mrOk then
  begin
   Result.PopulatedPointNo:=fmPopulatedPoint.quPopulatedPointPopulatedPointNo.AsInteger;
   Result.PopulatedPointName:=fmPopulatedPoint.quPopulatedPointLookupName.AsString;
  end;
 finally
  if not Select then
   fmPopulatedPoint.quPopulatedPoint.Close;
  fmPopulatedPoint.Free;
 end;
end;


procedure TfmPopulatedPoint.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmPopulatedPoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmPopulatedPoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPopulatedPoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quPopulatedPoint, DBGridEh1, ACol, 'PopulatedPointNo', quPopulatedPointPopulatedPointNo.AsInteger);
end;

procedure TfmPopulatedPoint.aExitExecute(Sender: TObject);
begin
 Close;
end;
procedure TfmPopulatedPoint.SetFilter;
Var PopulatedPointNo : integer;
begin
     Screen.Cursor:=crHourGlass;
      PopulatedPointNo := quPopulatedPointPopulatedPointNo.AsInteger;
      quPopulatedPoint.Close;
      quPopulatedPoint.MacroByName('_Where').AsString := FilterString;
      quPopulatedPoint.Open;
      quPopulatedPoint.Locate('PopulatedPointNo', PopulatedPointNo , []);
      StatusBar1.Panels[1].Text := StatusBarString;
     Screen.Cursor:=crDefault;
end;
procedure TfmPopulatedPoint.aFilterRegionExecute(Sender: TObject);
var RetRegion : TRetRegion;
begin
  RetRegion := EnterRegion(True);
  if RetRegion.RegionNo <> 0  then
    begin
      FilterString := ' pp.RegionNo = '+  IntToStr(RetRegion.RegionNo);
      StatusBarString := RetRegion.RegionName + ' נאימם' ;
      aFilterRegion.Checked := True;
      aFilterAllRegion.Checked := False;
      SetFilter;
    end
end;

procedure TfmPopulatedPoint.aFilterAllRegionExecute(Sender: TObject);
begin
  FilterString := '0=0 ';
  StatusBarString := 'ֲסו נאימםû' ;
  aFilterRegion.Checked := False;
  aFilterAllRegion.Checked := True;
  SetFilter;
end;

end.
