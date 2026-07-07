unit budget_articles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, DB, DBTables, ExtCtrls;


TYPE
  PNodeData = ^TNodeData;
  TNodeData = Record
                ID:integer;
                Parent:integer;
              end;
  TfmArticles = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    TreeView1: TTreeView;
    quArticles: TQuery;
    quArticlesROW_ID: TAutoIncField;
    quArticlesDESCR: TStringField;
    quArticlesROW_PARENTID: TIntegerField;
    quArticlesExistChild: TIntegerField;
    procedure CreateTreeData(ADataSet:TDataSet; ATreeView:TTreeView; FieldID,FieldDisplay,FieldParent: string);
    procedure SelectID(ID : integer);
    function  GetID:integer;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmArticles: TfmArticles;

function Articles(ID:integer) : integer;

implementation

uses Data;

{$R *.dfm}
function Articles(ID:integer) : integer;
begin
  Result := ID;
  fmArticles:= TfmArticles.Create(Application);
 try
  with fmArticles do
   begin
    quArticles.Open;
    CreateTreeData(quArticles,TreeView1,'ROW_ID','DESCR','ROW_PARENTID');
    SelectID(ID);
    if ShowModal = mrOK then  Result :=GetID;
   end;
 finally
  fmArticles.quArticles.Close;
  fmArticles.Free;
 end;

end;

Procedure TfmArticles.CreateTreeData(ADataSet:TDataSet;
ATreeView:TTreeView; FieldID,FieldDisplay,FieldParent: string);
VAR NodeData : PNodeData;
    ND:TTreeNode;
 function AddTreeNodes(ParentNode:TtreeNode; ParentID:string):TtreeNode;
 Var b:TBookmark;
 Begin
  ADataSet.Filter:=FieldParent+' = '+ParentID;
  ADataSet.Filtered:=true;
  While not(AdataSet.Eof) do
  Begin
   NEW(NodeData);
   NodeData^.ID:=ADataSet.FieldByName(FieldID).AsInteger;
   NodeData^.Parent:=ADataSet.FieldByName(FieldParent).AsInteger;
   ND:=ATreeView.Items.AddChildObject(ParentNode,ADataSet.fieldByName(FieldDisplay).AsString,NodeData);
   ND.ImageIndex:=29;
   ND.SelectedIndex:=30;
   b:=AdataSet.GetBookmark;
   AddTreeNodes(ND,IntToStr(NodeData.ID));
   ADataSet.Filter:=FieldParent+' = '+ParentID;
   ADataSet.Filtered:=true;
   ADataSet.GotoBookmark(b);
   ADataSet.Next;
  end;
 end;
Begin
 ATreeView.Items.Clear;
 ND:=AddTreeNodes(Nil,'0');
 ADataSet.Filter:='';
 ADataSet.Filtered:=False;
end;
procedure TfmArticles.SelectID(ID: integer);
var TreeNode:TTreeNode;
    i : integer;
    NodeData : PNodeData;
begin
 i:=0;
 while i < TreeView1.Items.Count do
  begin
    TreeNode :=  TreeView1.Items[i];
    NodeData := TreeNode.Data;
    if NodeData^.ID = ID then
     begin
       TreeNode.Selected := True;
       i:= TreeView1.Items.Count
     end;
    i:=i+1;
  end;
end;

function TfmArticles.GetID:integer;
var NodeData : PNodeData;
begin
 NodeData := TreeView1.Selected.Data;
 Result   := NodeData^.ID;
end;

procedure TfmArticles.FormShow(Sender: TObject);
begin
 TreeView1.SetFocus;
end;

procedure TfmArticles.BitBtn1Click(Sender: TObject);
begin
  quArticles.First;
  if quArticles.Locate('ROW_ID', GetID,[]) then
   begin
    if quArticlesExistChild.AsInteger = 0
       then ModalResult := mrOk
       else ShowMessage('Выберите детальную расшифровку статьи');
   end;
end;

end.
