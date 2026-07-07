unit Region_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditRegion,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmRegion = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quRegion: TRxQuery;
    dsRegion: TDataSource;
    quRegionRegionNo: TSmallintField;
    quRegionRegionName: TStringField;
    quRegionStateName: TStringField;
    quRegionStateNo: TSmallintField;
    quRegionRegionOfState: TStringField;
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
  TRetRegion=record
   RegionNo:integer;
   RegionName:string
end;
var
  fmRegion: TfmRegion;
  function EnterRegion(Select:boolean):TRetRegion;
implementation
uses  data0, iutils;

{$R *.DFM}
function EnterRegion(Select:boolean):TRetRegion;
begin
 Result.RegionNo:=0;
 fmRegion:=TfmRegion.Create(Application);
 try
 fmRegion.quRegion.Open;
  fmRegion.SelectMode := Select;
 if fmRegion.ShowModal=mrOk then
  begin
   Result.RegionNo:=fmRegion.quRegionRegionNo.AsInteger;
   Result.RegionName:=fmRegion.quRegionRegionName.AsString;
  end;
 finally
 fmRegion.Free;
 end;
end;


procedure TfmRegion.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmRegion.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmRegion.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmRegion.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(quRegion, DBGridEh1, ACol, 'RegionNo', quRegionRegionNo.AsInteger);
end;

procedure TfmRegion.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
