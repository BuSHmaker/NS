unit SetupMenu0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Menus, IniFiles, Db, DBTables,
  Grids, DBGrids, ImgList;

type
  TfmSetupMenu = class(TForm)
    tvMenu: TTreeView;
    bbOk: TBitBtn;
    ImageList1: TImageList;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    bbWrite: TBitBtn;
    quMenu: TQuery;
    quMenuEnabled: TBooleanField;
    quWriteMenu: TQuery;
    quMenuItemName: TStringField;
    Button1: TButton;
    procedure tvMenuMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure bbWriteClick(Sender: TObject);
    procedure tvMenuDblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    UserNoL:SmallInt;
    procedure LoadMenu(MI:TMenuItem;UserNo:SmallInt);
    procedure ReadMenuToTree(Node:TTreeNode;MI:TMenuItem);
  public
    { Public declarations }
  end;

var
  fmSetupMenu: TfmSetupMenu;
  procedure SetupMenu(MI:TMenuItem;UserNo:SmallInt);
implementation

uses main0, CopyMenu0;

{$R *.DFM}
procedure SetupMenu(MI:TMenuItem;UserNo:SmallInt);
var
 i:integer;
begin
 fmSetupMenu:=TfmSetupMenu.Create(Application);
 try
 with fmSetupMenu do
  begin
   UserNoL:=UserNo;
   quMenu.ParamByName('UserNo').AsInteger:=UserNo;
   quMenu.Open;
   tvMenu.Items.BeginUpdate;
   tvMenu.Items.Clear;
   ReadMenuToTree(nil,MI);
   tvMenu.Items.EndUpdate;
  end;

 fmSetupMenu.ShowModal;
 finally
 fmSetupMenu.quMenu.Close;
 for i:=0 to fmSetupMenu.tvMenu.Items.Count-1 do
  begin
   if Assigned(fmSetupMenu.tvMenu.Items[i].Data) then
    StrDispose(PChar(fmSetupMenu.tvMenu.Items[i].Data));
  end;
 fmSetupMenu.Free;
 end;
end;

procedure TfmSetupMenu.ReadMenuToTree(Node:TTreeNode;MI:TMenuItem);
var
 NextNode:TTreeNode;
 i:integer;
begin
 for i:=0 to MI.Count-1 do
  begin
   NextNode:=tvMenu.Items.AddChild(Node,MI[i].Caption);
   if quMenu.Locate('ItemName',MI[i].Name,[]) and
      quMenuEnabled.AsBoolean then
    NextNode.StateIndex:=2
   else
    NextNode.StateIndex:=1;
   NextNode.Data:=StrNew(PChar(MI[i].Name));
   ReadMenuToTree(NextNode,MI[i]);
  end;
end;

procedure TfmSetupMenu.tvMenuMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
 Point:TPoint;
begin
 Point.x:=X;
 Point.y:=Y;
 tvMenu.GetNodeAt(X,Y).Selected:=True;
 Point:=tvMenu.ClientToScreen(Point);
 if Button in [mbRight] then PopupMenu1.Popup(Point.X,Point.Y);
end;

procedure TfmSetupMenu.N1Click(Sender: TObject);
begin
 tvMenu.Items.BeginUpdate;
 tvMenu.Selected.StateIndex:=2;
 if Assigned(tvMenu.Selected.Parent) then
  tvMenu.Selected.Parent.StateIndex:=2;
 tvMenu.Items.EndUpdate;
end;

procedure TfmSetupMenu.N2Click(Sender: TObject);
var
 i:integer;
begin
 tvMenu.Items.BeginUpdate;
 tvMenu.Selected.StateIndex:=1;
 for i:=0 to tvMenu.Selected.Count-1 do
  tvMenu.Selected.Item[i].StateIndex:=1;
 tvMenu.Items.EndUpdate;
end;

procedure TfmSetupMenu.bbWriteClick(Sender: TObject);
var
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 for i:=0 to tvMenu.Items.Count-1 do
  begin
   if Assigned(tvMenu.Items[i].Data) then
    begin
     quWriteMenu.ParamByName('UserNo').AsInteger:=UserNoL;
     quWriteMenu.ParamByName('ItemName').AsString:=PChar(tvMenu.Items[i].Data);
     quWriteMenu.ParamByName('Enabled').AsBoolean:=tvMenu.Items[i].StateIndex=2;
     quWriteMenu.ExecSQL;
    end;
  end;
 Screen.Cursor:=crDefault;
end;

procedure TfmSetupMenu.tvMenuDblClick(Sender: TObject);
begin
 if tvMenu.Selected.GetFirstChild=nil then
  begin
   case tvMenu.Selected.StateIndex of
    1:fmSetupMenu.N1Click(nil);
    2:fmSetupMenu.N2Click(nil);
   end;
  end;
end;

procedure TfmSetupMenu.LoadMenu(MI:TMenuItem;UserNo:SmallInt);
var
 i:integer;
begin
 for i:=0 to tvMenu.Items.Count-1 do
  begin
   if Assigned(tvMenu.Items[i].Data) then
    StrDispose(PChar(tvMenu.Items[i].Data));
  end;
 quMenu.Close;
 quMenu.ParamByName('UserNo').AsInteger:=UserNo;
 quMenu.Open;
 tvMenu.Items.BeginUpdate;
 tvMenu.Items.Clear;
 ReadMenuToTree(nil,MI);
 tvMenu.Items.EndUpdate;
end;

procedure TfmSetupMenu.Button1Click(Sender: TObject);
begin
 CopyMenu(UserNoL);
 LoadMenu(fmMain.MainMenu1.Items,UserNoL)
end;

end.
