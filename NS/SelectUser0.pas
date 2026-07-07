{$A+,B-,C+,D+,E-,F-,G+,H+,I+,J+,K-,L+,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
unit SelectUser0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  ExtCtrls;

type
  TRetUser = record
               UserNo   : integer;
               UserName : string;
               FIO      : string;
             end;
  TfmSelectUser = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RxDBGrid1: TRxDBGrid;
    quUser: TRxQuery;
    quUserUserNo: TSmallintField;
    quUserUserName: TStringField;
    quUserFIO: TStringField;
    dsUser: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }

  public
     SearchString:string;
     { Public declarations }
  end;

var
  fmSelectUser: TfmSelectUser;
function SelectUser(UserNo:integer):TRetUser;
implementation

uses IUtils;

{$R *.DFM}
function SelectUser(UserNo:integer):TRetUser;
begin
 Result.UserNo := -1;
 try
 fmSelectUser:=TfmSelectUser.Create(Application);
 fmSelectUser.quUser.Open;
 fmSelectUser.quUser.Locate('UserNo', UserNo, []);
 if fmSelectUser.ShowModal=mrOk then
   begin
     Result.UserNo   := fmSelectUser.quUserUserNo.AsInteger;
     Result.UserName := fmSelectUser.quUserUserName.AsString;
     Result.FIO      := fmSelectUser.quUserFIO.AsString;
   end;
 finally
   fmSelectUser.quUser.Close;
   fmSelectUser.Free;

 end;
end;
procedure TfmSelectUser.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

procedure TfmSelectUser.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1, Key, SearchString, True);
end;

procedure TfmSelectUser.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
  SetSortingInRxDBGrid(quUser, RxDBGrid1, ACol, 'UserNo', quUserUserNo.AsInteger);
end;

end.
