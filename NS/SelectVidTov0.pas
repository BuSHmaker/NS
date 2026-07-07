unit SelectVidTov0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, Db, DBTables, StdCtrls, Buttons,
  RxQuery;

type
  TfmSelectVidTov = class(TForm)
    quVidTov: TRxQuery;
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quVidTovVidNo: TSmallintField;
    quVidTovVidName: TStringField;
    dsVidTov: TDataSource;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quVidTovOrderColn: TSmallintField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
   SearchString:string; 
  public
    { Public declarations }
  end;

var
  fmSelectVidTov: TfmSelectVidTov;
  function SelectVidTov:string;
implementation

uses data;

{$R *.DFM}
function SelectVidTov:string;
var
 i:integer;
begin
 Result:='';
 fmSelectVidTov:=TfmSelectVidTov.Create(Application);
 try
 fmSelectVidTov.quVidTov.Open;
 fmSelectVidTov.RxDBGrid1.Col:=2;
 if fmSelectVidTov.ShowModal=mrOk then
  begin
   if fmSelectVidTov.RxDBGrid1.SelectedRows.Count>0 then
    begin
     Result:='(';
     for i:=0 to fmSelectVidTov.RxDBGrid1.SelectedRows.Count-1 do
      begin
       fmSelectVidTov.quVidTov.Bookmark:=fmSelectVidTov.RxDBGrid1.SelectedRows[i];
       Result:=Result+fmSelectVidTov.quVidTovVidNo.AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     Result:=Result+')';
    end;
  end;
 finally
 fmSelectVidTov.quVidTov.Close;
 fmSelectVidTov.Free;
 end;

end;

procedure TfmSelectVidTov.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_UP,VK_DOWN:SearchString:='';
  VK_ADD:begin
          Rec:=quVidTov.Bookmark;
          quVidTov.DisableControls;
          quVidTov.First;
          while not quVidTov.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            quVidTov.Next;
           end;
          quVidTov.Bookmark:=Rec;
          quVidTov.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quVidTov.Bookmark;
               quVidTov.DisableControls;
               quVidTov.First;
               while not quVidTov.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 quVidTov.Next;
                end;
               quVidTov.Bookmark:=Rec;
               quVidTov.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=quVidTov.Bookmark;
               quVidTov.DisableControls;
               quVidTov.First;
               while not quVidTov.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 quVidTov.Next;
                end;
               quVidTov.Bookmark:=Rec;
               quVidTov.EnableControls;
             end;
 end;
end;

procedure TfmSelectVidTov.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not quVidTov.Locate('VidName',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmSelectVidTov.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 VidNo:Integer;
begin
 Screen.Cursor:=crHourGlass;
 VidNo:=quVidTovVidNo.AsInteger;
 quVidTov.Close;
 case ACol of
  0:quVidTov.MacroByName('_order').AsString:='VidNo';
  1:quVidTov.MacroByName('_order').AsString:='VidName';
  2:quVidTov.MacroByName('_order').AsString:='OrderColn';
 end;
 quVidTov.Open;
 quVidTov.Locate('VidNo',VidNo,[]);
 Screen.Cursor:=crDefault;
end;

end.
