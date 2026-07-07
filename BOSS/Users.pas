unit Users;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, DBTables, Db;

type
  TfmUsers = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbExit: TBitBtn;
    quUsers: TQuery;
    dsUsers: TDataSource;
    quUsersCodeAccess: TSmallintField;
    UpdateSQL1: TUpdateSQL;
    quUserNo: TQuery;
    quUsersUserNo: TSmallintField;
    quUserNoUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quUsersPassw: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quUsersBeforePost(DataSet: TDataSet);
    procedure quUsersBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUsers: TfmUsers;
  procedure ShowUsers;
implementation

uses data0, EditUser0;

{$R *.DFM}
procedure ShowUsers;
begin
 fmUsers:=TfmUsers.Create(Application);
 try
 fmUsers.quUsers.Open;
 fmUsers.ShowModal;
 finally
 fmUsers.quUsers.Close;
 fmUsers.Free;
 end;
end;

procedure TfmUsers.RxDBGrid1DblClick(Sender: TObject);
begin
 fmEditUser:=TfmEditUser.Create(Application);
 try
 fmEditUser.ShowModal;
 finally
 fmEditUser.Free;
 end;
end;

procedure TfmUsers.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:fmUsers.RxDBGrid1DblClick(Nil);
  VK_INSERT:begin
             quUsers.Insert;
             fmUsers.RxDBGrid1DblClick(Nil);
            end;
  VK_DELETE:if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
             quUsers.Delete;
 end;
end;

procedure TfmUsers.quUsersBeforePost(DataSet: TDataSet);
begin
 if quUsers.State = dsInsert then
  begin
   quUserNo.Open;
   quUsersUserNo.AsInteger:=quUserNoUserNo.AsInteger+1;
   quUserNo.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

procedure TfmUsers.quUsersBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

end.
