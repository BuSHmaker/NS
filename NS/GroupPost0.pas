unit GroupPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, ActnList, Grids, DBGrids, RXDBCtrl,
  ComCtrls, ToolWin, Menus;

type
  TfmGroupPost = class(TForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    acExit: TAction;
    acEdit: TAction;
    acInsert: TAction;
    acDel: TAction;
    quGroupPost: TRxQuery;
    dsGroupPost: TDataSource;
    UpdateGroupPost: TUpdateSQL;
    quGroupPostGroupPostNo: TSmallintField;
    quGroupPostGroupPostName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    ToolButton3: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure quGroupPostBeforePost(DataSet: TDataSet);
    procedure quGroupPostBeforeDelete(DataSet: TDataSet);
    procedure acEditExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton3Click(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGroupPost: TfmGroupPost;
  function GroupPost:string;

implementation
uses data, EditGroupPost0;

{$R *.dfm}
function GroupPost:string;
var i:integer;
begin
 Result:='';
 fmGroupPost:=TfmGroupPost.Create(Application);
 try
 with fmGroupPost do
  begin
   quGroupPost.Open;
   RxDBGrid1.Col:=2;
   if fmGroupPost.ShowModal=mrOK then
    begin
     Result:='(';
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quGroupPost.Bookmark:=RxDBGrid1.SelectedRows[i];
       Result:=Result+quGroupPostGroupPostNo.AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     if Result <> '' then Result:=Result+')';


    end;
  end;
 finally
 fmGroupPost.quGroupPost.Close;
 fmGroupPost.Free;
 end;

end;

procedure TfmGroupPost.acExitExecute(Sender: TObject);
begin
 fmGroupPost.Close;
end;

procedure TfmGroupPost.quGroupPostBeforePost(DataSet: TDataSet);
begin
 if quGroupPost.State=dsInsert then
  begin
   dmDataModule.quWork.Close;
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select MAX(GroupPostNo) GroupPostNo FROM GroupPost');
   dmDataModule.quWork.Open;
   quGroupPostGroupPostNo.AsInteger:=dmDataModule.quWork.FieldByName('GroupPostNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateGroupPost.Apply(ukInsert);
  end
 else
  UpdateGroupPost.Apply(ukModify);

end;

procedure TfmGroupPost.quGroupPostBeforeDelete(DataSet: TDataSet);
begin
 UpdateGroupPost.Apply(ukDelete);
end;

procedure TfmGroupPost.acEditExecute(Sender: TObject);
begin
 EditGroupPost;
end;

procedure TfmGroupPost.acInsertExecute(Sender: TObject);
begin
 quGroupPost.Append;
 EditGroupPost;
end;

procedure TfmGroupPost.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('delete from PostToGroupPost where GroupPostNo=:GroupPostNo');
   dmDataModule.quWork.ParamByName('GroupPostNo').AsInteger:=quGroupPostGroupPostNo.AsInteger;
   dmDataModule.quWork.ExecSQL;

   quGroupPost.Delete;
  end;
end;

procedure TfmGroupPost.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditGroupPost;
            end;
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
 end;
          
end;

procedure TfmGroupPost.ToolButton3Click(Sender: TObject);
begin
 ModalResult:=mrOK;
end;

procedure TfmGroupPost.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 quGroupPost.Close;
 case ACol of
  0:quGroupPost.MacroByName('_order').AsString:='GroupPostNo';
  1:quGroupPost.MacroByName('_order').AsString:='GroupPostName';
 end;
 quGroupPost.Open;
end;

end.
