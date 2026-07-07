unit SelectPost1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGridEh, DBTables, ComCtrls, ToolWin, ActnList,
  Menus, IUtils, StdCtrls, CheckLst, Mask, ToolEdit, DBGrids;


type
  TRecPost = record
              OKPO : String;
              Name : String;
              Points : String;
             end;
  TfmSelectPost1 = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    dsSelectPost: TDataSource;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    acSelect: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    cbePoints: TComboEdit;
    ToolButton3: TToolButton;
    clbPoints: TCheckListBox;
    acRefresh: TAction;
    ToolButton4: TToolButton;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    procedure acRefreshExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acSelectExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    SearchString, Tips : string;
    procedure SortOnColumn(ColumnNo: integer);
    { Private declarations }
  public
    clTocbePoints  : TCheckListToComboEdit;

    { Public declarations }
  end;

var
  fmSelectPost1: TfmSelectPost1;
  function SelectPostWithOKPO(sTips:string) : TRecPost;

implementation

uses Data0;

{$R *.dfm}
function SelectPostWithOKPO(sTips:string) : TRecPost;
begin
  fmSelectPost1:= TfmSelectPost1.Create(Application);
  try
   with fmSelectPost1 do
   begin
     Tips := sTips;
     clTocbePoints := TCheckListToComboEdit.Create(cbePoints, clbPoints,
         fmSelectPost1, 150, dmDataModule.quPoints,'PointNo','PointName');
     acRefresh.Execute;
     if ShowModal = mrOK then
      with dmDataModule do
         begin
           Result.OKPO   := spSelectPostOKPO.AsString;
           Result.Name   := spSelectPostName.AsString;
           Result.Points := clTocbePoints.Value;
         end
         else Result.OKPO := '-1';
   end;
  finally

    dmDataModule.spSelectPost.Open;
    fmSelectPost1.Free;
  end;
end;

procedure TfmSelectPost1.acRefreshExecute(Sender: TObject);
var OKPO : string;
begin
 Screen.Cursor:=crHourGlass;
      with dmDataModule do
         begin
           OKPO := spSelectPostOKPO.AsString;
           spSelectPost.Close;
           if clTocbePoints.Value = '' then Exit;
             spSelectPost.ParamByName('@Points').AsString := clTocbePoints.Value;
             spSelectPost.ParamByName('@Tips').AsString := Tips;
           spSelectPost.Open;
           spSelectPost.Locate('OKPO', OKPO, []);
        end;
 Screen.Cursor:=crDefault;
end;

procedure TfmSelectPost1.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SortOnColumn(ACol);
end;

procedure TfmSelectPost1.SortOnColumn(ColumnNo: integer);
var OKPO : string;
begin
OKPO := dmDataModule.spSelectPostOKPO.AsString;
with dmDataModule do
if ColumnNo <> -1 then
 begin
  if spSelectPost.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spSelectPost.Close;
        spSelectPost.ParamByName('@Points').AsString := clTocbePoints.Value;
        spSelectPost.ParamByName('@Tips').AsString := Tips;
        spSelectPost.ParamByName('@Order').AsString := spSelectPost.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
       spSelectPost.Open;
      spSelectPost.Locate('OKPO', OKPO, []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spSelectPost.Close;
    spSelectPost.Open;
    spSelectPost.Locate('OKPO', OKPO, []);
 end;
end;

procedure TfmSelectPost1.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;

begin
//  DBGridEh1.Options:= DBGridEh1.Options + [dgMultiSelect] ;
//  DBGridEh1.Options:= DBGridEh1.Options + [dgAlwaysShowSelection] ;

 case Key of
  VK_SPACE:begin
            DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
 VK_MULTIPLY:begin
              with DBGridEh1.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
              end;
             end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmSelectPost1.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
var Found : Boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (Key in SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
    Found:=DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
    Found:=False;
    SearchString:='';
   end;
   if DBGridEh1.Columns[DBGridEh1.Col-1].Field.DataType=ftString then
   if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else SearchString:='';
end;

procedure TfmSelectPost1.acSelectExecute(Sender: TObject);
begin
 ModalResult := mrOk;
end;

procedure TfmSelectPost1.acExitExecute(Sender: TObject);
begin
 ModalResult := mrCancel;
end;

procedure TfmSelectPost1.FormShow(Sender: TObject);
begin
  DBGridEh1.Col := 2;
end;

end.
