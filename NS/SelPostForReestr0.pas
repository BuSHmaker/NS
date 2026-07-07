unit SelPostForReestr0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl, IniFiles;

type
  TfmSelPostForReestr = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quPost: TRxQuery;
    Panel1: TPanel;
    dsPost: TDataSource;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quPostPostNo: TSmallintField;
    quPostForNalog: TRxQuery;
    dsPostForNalog: TDataSource;
    quPostForNalogName: TStringField;
    quPostForNalogNameLong: TStringField;
    quPostForNalogPostNo: TSmallintField;
    quPostForPril2: TRxQuery;
    dsPostForPril2: TDataSource;
    quPostForPril2Name: TStringField;
    quPostForPril2NameLong: TStringField;
    quPostForPril2PostNo: TSmallintField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

type
 TRetPostForReestr=record
  PostNo  : integer;
  NamePost: string;
end;

var
  fmSelPostForReestr: TfmSelPostForReestr;
  function SelPostForReestr(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;
  function SelPostForReestrNalog(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;
  function SelPostForReestrPril2(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;

implementation

uses Data;

{$R *.DFM}

function SelPostForReestr(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;
begin
 Result.PostNo:=0;
 Screen.Cursor:=crHourGlass;
 fmSelPostForReestr:=TfmSelPostForReestr.Create(Application);
 try
 with fmSelPostForReestr do
  begin
   quPost.ParamByName('DateBegin').AsDate:=DateBegin;
   quPost.ParamByName('DateEnd').AsDate:=DateEnd;
   quPost.ParamByName('TipDoc').AsSmallInt:=TipDoc;
   quPost.Open;
   Screen.Cursor:=crDefault;
   if ShowModal=mrOk then
    begin
     Result.PostNo:=quPostPostNo.AsInteger;
     Result.NamePost:=quPostName.AsString;
    end
  end
 finally
 Screen.Cursor:=crDefault;
 fmSelPostForReestr.quPost.Close;
 fmSelPostForReestr.Free;
 end;

end;

function SelPostForReestrNalog(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;
begin
 Result.PostNo:=0;
 Screen.Cursor:=crHourGlass;
 fmSelPostForReestr:=TfmSelPostForReestr.Create(Application);

 try
 with fmSelPostForReestr do
  begin
   quPostForNalog.ParamByName('DateBegin').AsDate:=DateBegin;
   quPostForNalog.ParamByName('DateEnd').AsDate:=DateEnd;
   quPostForNalog.ParamByName('TipDoc').AsSmallInt:=TipDoc;
   quPostForNalog.Open;
   Screen.Cursor:=crDefault;
   fmSelPostForReestr.RxDBGrid1.DataSource:=dsPostForNalog;
   if ShowModal=mrOk then
    begin
     Result.PostNo:=quPostForNalogPostNo.AsInteger;
     Result.NamePost:=quPostForNalogName.AsString;
    end
  end
 finally
 Screen.Cursor:=crDefault;
 fmSelPostForReestr.quPostForNalog.Close;
 fmSelPostForReestr.Free;
 end;
end;

function SelPostForReestrPril2(DateBegin,DateEnd:TDate;TipDoc:Integer):TRetPostForReestr;
begin
 Result.PostNo:=0;
 Screen.Cursor:=crHourGlass;
 fmSelPostForReestr:=TfmSelPostForReestr.Create(Application);

 try
 with fmSelPostForReestr do
  begin
   quPostForPril2.ParamByName('DateBegin').AsDate:=DateBegin;
   quPostForPril2.ParamByName('DateEnd').AsDate:=DateEnd;
   quPostForPril2.ParamByName('TipDoc').AsSmallInt:=TipDoc;
   quPostForPril2.Open;
   Screen.Cursor:=crDefault;
   fmSelPostForReestr.RxDBGrid1.DataSource:=dsPostForPril2;
   if ShowModal=mrOk then
    begin
     Result.PostNo:=quPostForPril2PostNo.AsInteger;
     Result.NamePost:=quPostForPril2Name.AsString;
    end
  end
 finally
 Screen.Cursor:=crDefault;
 fmSelPostForReestr.quPostForPril2.Close;
 fmSelPostForReestr.Free;
 end;
end;


procedure TfmSelPostForReestr.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if quPost.Active then
    if not quPost.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]) then
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   if quPostForNalog.Active then
    if not quPostForNalog.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]) then
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   if quPostForPril2.Active then
    if not quPostForPril2.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]) then
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);

  end;

end;

procedure TfmSelPostForReestr.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

end.
