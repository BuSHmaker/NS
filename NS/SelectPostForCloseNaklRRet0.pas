unit SelectPostForCloseNaklRRet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, StdCtrls, ComCtrls, Grids, DBGrids, RXDBCtrl, ToolWin, Post,
  DB, DBTables, RxQuery;

type
  TfmSelectPostForCloseNaklRRet = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    acOk: TAction;
    acCancel: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    quPost: TRxQuery;
    dsPost: TDataSource;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostSummaR: TFloatField;
    quPostSummaP: TFloatField;
    procedure acOkExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmSelectPostForCloseNaklRRet: TfmSelectPostForCloseNaklRRet;
  function SelectPostForCloseNaklRRet:TRetPost;
implementation

uses data, ObjectForRet;

{$R *.dfm}
function SelectPostForCloseNaklRRet:TRetPost;
begin
 Result.PostNo:=0;
 fmSelectPostForCloseNaklRRet:=TfmSelectPostForCloseNaklRRet.Create(Application);
 try
 with fmSelectPostForCloseNaklRRet do
  begin
   quPost.Open;
   if fmSelectPostForCloseNaklRRet.ShowModal=mrOk then
    begin
     Result.PostNo:=quPostPostNo.AsInteger;
     Result.NamePost:=quPostName.AsString;
    end;
  end;
 finally
 fmSelectPostForCloseNaklRRet.Free;
 end
end;

procedure TfmSelectPostForCloseNaklRRet.acOkExecute(Sender: TObject);
begin
 fmSelectPostForCloseNaklRRet.Close;
 fmSelectPostForCloseNaklRRet.ModalResult:=mrOk;
end;

procedure TfmSelectPostForCloseNaklRRet.acCancelExecute(Sender: TObject);
begin
 fmSelectPostForCloseNaklRRet.Close;
 fmSelectPostForCloseNaklRRet.ModalResult:=mrCancel;
end;

procedure TfmSelectPostForCloseNaklRRet.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end; 
end;

procedure TfmSelectPostForCloseNaklRRet.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end;

end;

end.
