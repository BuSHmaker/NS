unit EditGroupPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, RXDBCtrl, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DB, DBTables, Menus, ActnList;

type
  TfmEditGroupPost = class(TForm)
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel3: TPanel;
    Label4: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    RxDBGrid2: TRxDBGrid;
    quPostToGroupPost: TQuery;
    dsPostToGroupPost: TDataSource;
    UpdatePostToGroupPost: TUpdateSQL;
    quPostToGroupPostPostNo: TSmallintField;
    quPostToGroupPostGroupPostNo: TSmallintField;
    quPostToGroupPostName: TStringField;
    ActionList1: TActionList;
    acIns: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure acDelExecute(Sender: TObject);
    procedure acInsExecute(Sender: TObject);
    procedure quPostToGroupPostBeforePost(DataSet: TDataSet);
    procedure quPostToGroupPostBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditGroupPost: TfmEditGroupPost;
  procedure EditGroupPost;

implementation
uses GroupPost0, Post;

{$R *.dfm}
procedure EditGroupPost;
begin
 fmEditGroupPost:=TfmEditGroupPost.Create(Application);
 try
 with fmEditGroupPost do
  begin
   quPostToGroupPost.ParamByName('GroupPostNo').AsInteger:=fmGroupPost.quGroupPostGroupPostNo.AsInteger;
   quPostToGroupPost.Open;

   if fmEditGroupPost.ShowModal=mrOk then
    begin
     if fmGroupPost.quGroupPost.State in [dsInsert,dsEdit] then
      fmGroupPost.quGroupPost.Post;
    end
   else
    begin
     if fmGroupPost.quGroupPost.State in [dsInsert,dsEdit] then
      fmGroupPost.quGroupPost.Cancel;
    end
  end
 finally
 fmEditGroupPost.quPostToGroupPost.Close;
 fmEditGroupPost.Free;
 end;

end;

procedure TfmEditGroupPost.acDelExecute(Sender: TObject);
begin
  if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
   quPostToGroupPost.Delete;
end;

procedure TfmEditGroupPost.acInsExecute(Sender: TObject);
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 if fmGroupPost.quGroupPost.State in [dsInsert] then
    fmGroupPost.quGroupPost.Post;

 quPostToGroupPost.Append;
 quPostToGroupPostPostNo.AsInteger:= RetPost.PostNo;
 quPostToGroupPostGroupPostNo.AsInteger:=fmGroupPost.quGroupPostGroupPostNo.AsInteger;
 quPostToGroupPost.Post;

 quPostToGroupPost.Close;
 quPostToGroupPost.ParamByName('GroupPostNo').AsInteger:=fmGroupPost.quGroupPostGroupPostNo.AsInteger;
 quPostToGroupPost.Open;

end;

procedure TfmEditGroupPost.quPostToGroupPostBeforePost(DataSet: TDataSet);
begin
 if quPostToGroupPost.State=dsInsert then
   UpdatePostToGroupPost.Apply(ukInsert)
 else
  UpdatePostToGroupPost.Apply(ukModify);
end;

procedure TfmEditGroupPost.quPostToGroupPostBeforeDelete(
  DataSet: TDataSet);
begin
 UpdatePostToGroupPost.Apply(ukDelete);
end;

end.
