unit Users;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, DBTables, Db,
  RxQuery;

type
  TfmUsers = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbExit: TBitBtn;
    dsUsers: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quUserNo: TQuery;
    quUserNoUserNo: TSmallintField;
    quUsers: TRxQuery;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassword: TStringField;
    quUsersNotWork: TBooleanField;
    quUsersEnableLockedNakl: TBooleanField;
    quUsersEnableEditNaklRFromHodka: TBooleanField;
    quUsersEnableViewRoute: TBooleanField;
    quUsersEnableChangeRoute: TBooleanField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quUsersBeforePost(DataSet: TDataSet);
    procedure quUsersBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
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
  SearchString:string;
  procedure ShowUsers;
implementation

uses data0, EditUser0, IUtils;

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
  VK_RETURN:begin
              quUsers.Edit;
              fmUsers.RxDBGrid1DblClick(Nil);
            end;
  VK_INSERT:begin
             quUsers.Insert;
             fmUsers.RxDBGrid1DblClick(Nil);
            end;
  VK_DELETE:if Application.MessageBox('Вы уверены?','Увольнение',MB_YESNO)=IDYES then
             begin
              quUsers.Edit;
               quUsersNotWork.AsBoolean := True;
              quUsers.Post;
             end;
  VK_DOWN,VK_UP:SearchString:='';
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

procedure TfmUsers.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   SearchInRxDBGridKeyPress(RxDBGrid1, Key, SearchString, True);
end;

procedure TfmUsers.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
begin
   SetSortingInRxDBGrid(quUsers, RxDBGrid1,ACol, 'UserNo', quUsersUserNo.AsInteger);
end;

procedure TfmUsers.quUsersNewRecord(DataSet: TDataSet);
begin
 quUsersNotWork.AsBoolean := False;
 quUsersEnableLockedNakl.AsBoolean:= False;
 quUsersEnableEditNaklRFromHodka.AsBoolean:= False;
 quUsersEnableViewRoute.AsBoolean:=False;
 quUsersEnableChangeRoute.AsBoolean:=False;
end;

procedure TfmUsers.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
  if quUsersNotWork.AsBoolean then AFont.Color := clRed;
end;

end.
