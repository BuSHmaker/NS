unit SelectPosts0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl;

type
  TRPost = record
     PostNo: integer;
     Name : string;
     ShortName : string
  end;
  TfmSelectPosts = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quPost: TRxQuery;
    dsPost: TDataSource;
    Panel1: TPanel;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quPostBeforeClose(DataSet: TDataSet);
    procedure quPostAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmSelectPosts: TfmSelectPosts;
  function SelectPosts:string;
  function SelectPost:TRPost;
implementation

uses data;

{$R *.DFM}
function SelectPost:TRPost;
begin
 fmSelectPosts:=TfmSelectPosts.Create(Application);
 try
 with fmSelectPosts do
  begin
   quPost.Open;
   if fmSelectPosts.ShowModal=mrOK then
    begin
      Result.PostNo := quPostPostNo.AsInteger;
      Result.Name := quPostNameLong.AsString;
      Result.ShortName := quPostName.AsString;
    end else Result.PostNo := -1;
  end;
 finally
 fmSelectPosts.quPost.Close;
 fmSelectPosts.Free;
 end;
end;

function SelectPosts:string;
var
 i:integer;
begin
 Result:='';
 fmSelectPosts:=TfmSelectPosts.Create(Application);
 try
 with fmSelectPosts do
  begin
   quPost.Open;
   if fmSelectPosts.ShowModal=mrOK then
    begin
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quPost.Bookmark:=RxDBGrid1.SelectedRows[i];
       Result:=Result+quPostPostNo.AsString+',';
      end;
     if Length(Result)>0 then
      begin
       Result:='('+Result;
       Result[Length(Result)]:=')';
      end;
    end;
  end;
 finally
 fmSelectPosts.quPost.Close;
 fmSelectPosts.Free;
 end;
end;

procedure TfmSelectPosts.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_SPACE:begin
            Key:=0;
            SearchString:='';
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmSelectPosts.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if (Key in Data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   quPost.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]);
  end
 else
  SearchString:='';
end;

procedure TfmSelectPosts.quPostBeforeClose(DataSet: TDataSet);
begin
 dmDataModule.PrevPostNo:=quPostPostNo.AsInteger;
end;

procedure TfmSelectPosts.quPostAfterOpen(DataSet: TDataSet);
begin
 quPost.Locate('PostNo',dmDataModule.PrevPostNo,[]);
end;

end.
