unit PopulatedPoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPopulatedPoint,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmPopulatedPoint = class(TForm)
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
uses  data_tp, iutils,editPopulatedPoint,Region;

{$R *.DFM}
function EnterPopulatedPoint(Select:boolean;NotShowAction : Boolean = False):TRetPopulatedPoint;
begin
 Result.PopulatedPointNo:=0;
 fmPopulatedPoint:=TfmPopulatedPoint.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmPopulatedPoint.DBGridEh1.Col:=2;
 fmPopulatedPoint.SelectMode := Select;
 //if not Select then
 fmPopulatedPoint.aFilterAllRegionExecute(Session);
 fmPopulatedPoint.WindowState := wsMaximized;
 DataProject.SaveLog(1,7);
 if fmPopulatedPoint.SelectMode then fmPopulatedPoint.aEdit.ShortCut := VK_F4	;
 if NotShowAction  then
  begin
    fmPopulatedPoint.aEdit.Enabled := False;
    fmPopulatedPoint.aAdd.Enabled  := False;
    fmPopulatedPoint.aDel.Enabled  := False;
  end;
 if fmPopulatedPoint.ShowModal=mrOk then
  begin
   Result.PopulatedPointNo:=DataProject.quPopulatedPointPopulatedPointNo.AsInteger;
   Result.PopulatedPointName:=DataProject.quPopulatedPointLookupName.AsString;
  end;
 finally
  if not Select then
   DataProject.quPopulatedPoint.Close;
  DataProject.SaveLog(2,7);
  fmPopulatedPoint.Free;
 end;
end;


procedure TfmPopulatedPoint.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditPopulatedPoint else ModalResult := mrOk;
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
    SetSortingInDBGridEh(DataProject.quPopulatedPoint, DBGridEh1, ACol, 'PopulatedPointNo', DataProject.quPopulatedPointPopulatedPointNo.AsInteger);
end;

procedure TfmPopulatedPoint.aAddExecute(Sender: TObject);
begin
  DataProject.quPopulatedPoint.Append;
 EnterEditPopulatedPoint;
 SetSortingInDBGridEh(DataProject.quPopulatedPoint, DBGridEh1, -1, 'PopulatedPointNo', DataProject.quPopulatedPointPopulatedPointNo.AsInteger);
end;

procedure TfmPopulatedPoint.aEditExecute(Sender: TObject);
begin
   EnterEditPopulatedPoint;
   SetSortingInDBGridEh(DataProject.quPopulatedPoint, DBGridEh1, -1, 'PopulatedPointNo', DataProject.quPopulatedPointPopulatedPointNo.AsInteger);
end;

procedure TfmPopulatedPoint.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('населенный пункт',DataProject.quPopulatedPoint);
end;

procedure TfmPopulatedPoint.aExitExecute(Sender: TObject);
begin
 Close;
end;
procedure TfmPopulatedPoint.SetFilter;
Var PopulatedPointNo : integer;
begin
     Screen.Cursor:=crHourGlass;
      PopulatedPointNo := DataProject.quPopulatedPointPopulatedPointNo.AsInteger;
      DataProject.quPopulatedPoint.Close;
      DataProject.quPopulatedPoint.MacroByName('_Where').AsString := FilterString;
      DataProject.quPopulatedPoint.Open;
      DataProject.quPopulatedPoint.Locate('PopulatedPointNo', PopulatedPointNo , []);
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
      StatusBarString := RetRegion.RegionName + ' район' ;
      aFilterRegion.Checked := True;
      aFilterAllRegion.Checked := False;
      SetFilter;
    end
end;

procedure TfmPopulatedPoint.aFilterAllRegionExecute(Sender: TObject);
begin
  FilterString := '0=0 ';
  StatusBarString := 'Все районы' ;
  aFilterRegion.Checked := False;
  aFilterAllRegion.Checked := True;
  SetFilter;
end;

end.
