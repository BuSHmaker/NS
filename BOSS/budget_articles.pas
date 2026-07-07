unit budget_articles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, DB, DBTables, ExtCtrls, ActnList,
  ToolWin;


TYPE
  PNodeData = ^TNodeData;
  TNodeData = Record
                ID:integer;
                Parent:integer;
              end;
  TfmArticles = class(TForm)
    Panel2: TPanel;
    TreeView1: TTreeView;
    quArticles: TQuery;
    quArticlesOrderID: TSmallintField;
    quArticlesROW_ID: TSmallintField;
    quArticlesROW_PARENTID: TSmallintField;
    quArticlesArticleName: TStringField;
    quArticlesProfitID: TSmallintField;
    quArticlesMoneyID: TSmallintField;
    quArticlesBalansID: TSmallintField;
    quArticlesProfitNom: TSmallintField;
    quArticlesMoneyNom: TSmallintField;
    quArticlesNom: TSmallintField;
    quArticlesExistChild: TBooleanField;
    UpdateSQL1: TUpdateSQL;
    quGetROW_ID: TQuery;
    quGetROW_IDMAX_ID: TSmallintField;
    quProfit: TQuery;
    quMoney: TQuery;
    quProfitTipID: TSmallintField;
    quProfitTipName: TStringField;
    quMoneyTipID: TSmallintField;
    quMoneyTipName: TStringField;
    quArticlesLCMoneyID: TStringField;
    quArticlesLCProfitID: TStringField;
    quBalanc: TQuery;
    SmallintField1: TSmallintField;
    StringField1: TStringField;
    quArticlesLCBalanceID: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acInsert: TAction;
    acDelete: TAction;
    acEdit: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    quFirstLevelArticles: TQuery;
    quFirstLevelArticlesROW_ID: TSmallintField;
    quFirstLevelArticlesArticleName: TStringField;
    dsArticles: TDataSource;
    procedure CreateTreeData(ADataSet:TDataSet; ATreeView:TTreeView; FieldID,FieldDisplay,FieldParent: string);
    procedure SelectID(ID : integer);
    function  GetID:integer;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure quArticlesBeforePost(DataSet: TDataSet);
    procedure quArticlesBeforeDelete(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmArticles: TfmArticles;

function Articles(ID:integer) : integer;

implementation

uses Data0, EditArticles0;

{$R *.dfm}
function Articles(ID:integer) : integer;
begin
  Result := ID;
  fmArticles:= TfmArticles.Create(Application);
 try
    fmArticles.quArticles.Open;
//    fmArticles.quFirstLevelArticles.Open;
    fmArticles.CreateTreeData(fmArticles.quArticles,fmArticles.TreeView1,'ROW_ID','ArticleName','ROW_PARENTID');
    //fmArticles.SelectID(ID);
    if fmArticles.ShowModal = mrOK then  Result := fmArticles.GetID;
 finally
///  fmArticles.quFirstLevelArticles.Close;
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
{  quArticles.First;
  if quArticles.Locate('ROW_ID', GetID,[]) then
   begin
    if quArticlesExistChild.AsInteger = 0
       then ModalResult := mrOk
       else ShowMessage('Выберите детальную расшифровку статьи');
   end;}
end;

procedure TfmArticles.quArticlesBeforePost(DataSet: TDataSet);
begin
 if quArticles.State = dsInsert then
  begin
   quGetROW_ID.Open;
   quArticlesROW_ID.AsInteger:=quGetROW_IDMAX_ID.AsInteger+1;
   quGetROW_ID.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

procedure TfmArticles.quArticlesBeforeDelete(DataSet: TDataSet);
begin
  UpdateSQL1.Apply(ukDelete);
end;

procedure TfmArticles.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmArticles.acInsertExecute(Sender: TObject);
begin
 if Article(1) then
   begin
    CreateTreeData(fmArticles.quArticles,fmArticles.TreeView1,'ROW_ID','ArticleName','ROW_PARENTID');
    SelectID(quArticlesROW_ID.AsInteger);
   end;
end;

procedure TfmArticles.acEditExecute(Sender: TObject);
var ID : integer;
begin
  ID := GetID;
  quArticles.Locate('ROW_ID',ID,[]);
  if Article(2) then
   begin
    CreateTreeData(fmArticles.quArticles,fmArticles.TreeView1,'ROW_ID','ArticleName','ROW_PARENTID');
    SelectID(ID);
   end;
end;

procedure TfmArticles.acDeleteExecute(Sender: TObject);
begin
  if Application.MessageBox('Вы действительно хотите удалить статью затрат и расходов','Удаление',MB_YESNO) = IDYes then
    begin
      quArticles.Delete;
      CreateTreeData(fmArticles.quArticles,fmArticles.TreeView1,'ROW_ID','ArticleName','ROW_PARENTID');
    end;
end;

end.
