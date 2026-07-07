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
    quUsersPrinterTip: TSmallintField;
    quUsersGroupNo: TSmallintField;
    quUsersEnableOnlyReadPlatKassa: TBooleanField;
    quUsersNotWork: TBooleanField;
    quUsersFinCentreNo: TSmallintField;
    quUsersGroups: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quUsersBeforePost(DataSet: TDataSet);
    procedure quUsersBeforeDelete(DataSet: TDataSet);
    procedure quUsersNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUsers: TfmUsers;
  procedure ShowUsers;
implementation

uses data, EditUser0;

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
 EditUsers;
end;

procedure TfmUsers.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:EditUsers;
  VK_INSERT:begin
             quUsers.Insert;
             EditUsers;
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

procedure TfmUsers.quUsersNewRecord(DataSet: TDataSet);
begin
   quUsersPrinterTip.AsInteger :=  1;
   quUsersEnableOnlyReadPlatKassa.AsBoolean := False;
end;

procedure TfmUsers.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if quUsersNotWork.AsBoolean then AFont.Color := clRed;
end;

end.
