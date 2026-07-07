unit SelectSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables,
  RxQuery;

type
  TfmSelectSotrud = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel3: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quSotrud: TRxQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    dsSotrud: TDataSource;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    SearchString : string;
    { Public declarations }
  end;

var
  fmSelectSotrud: TfmSelectSotrud;
  function SelectSotrud:string;
 // function SelectSotrud1:string;
implementation
uses SelectGroupSotrud0, IUtils, data;
{$R *.DFM}
{
function SelectSotrud1:string;
var
 i:integer;
 s:string;
begin
 //s:= SelectGroupSotrud;
 Result:='';
 fmSelectSotrud:=TfmSelectSotrud.Create(Application);
 try
 with fmSelectSotrud do
  begin
   quSotrud.Close;
   if s <> '' then quSotrud.MacroByName('_where').AsString:='GroupNo IN '+s;
   quSotrud.Open;
   if fmSelectSotrud.ShowModal=mrOk then
    begin
     if RxDBGrid1.SelectedRows.Count>0 then
         begin
          Result:='(';
          for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
           begin
             quSotrud.Bookmark:=RxDBGrid1.SelectedRows[i];
             Result:=Result+quSotrudSotrudNo.AsString+',';
           end;
           Result[Length(Result)]:=')';
         end;
    end;
  end;
 finally
 fmSelectSotrud.quSotrud.Close;
 fmSelectSotrud.quSotrud.MacroByName('_where').AsString:='0=0';
 fmSelectSotrud.Free;
 end;
end;
}

function SelectSotrud:string;
var
 i:integer;
 GroupSotrud : string;
begin
 Result:='';
 fmSelectSotrud:=TfmSelectSotrud.Create(Application);
 try
 with fmSelectSotrud do
  begin
   quSotrud.Close;
   GroupSotrud:= GetGroupSotrudDefault;
   if GroupSotrud <> '' then
     begin
      quSotrud.MacroByName('_where').AsString := ' GroupNo IN '+GroupSotrud+'  and NotWork=0';
     end
   else
     begin
      quSotrud.MacroByName('_where').AsString :='NotWork=0';
     end;

   quSotrud.Open;
   if fmSelectSotrud.ShowModal=mrOk then
    begin
     Result:='(';
     if RxDBGrid1.SelectedRows.Count=0 then RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quSotrud.Bookmark:=RxDBGrid1.SelectedRows[i];
       Result:=Result+quSotrudSotrudNo.AsString+',';
      end;
     Result[Length(Result)]:=')';
    end;
  end;
 finally
 fmSelectSotrud.quSotrud.Close;
 fmSelectSotrud.Free;
 end;
end;

procedure TfmSelectSotrud.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
             Key:=0;
             RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            end;
  VK_DOWN,VK_UP:SearchString:='';
  VK_ADD:begin
          Rec:=quSotrud.Bookmark;
          quSotrud.DisableControls;
          quSotrud.First;
          while not quSotrud.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            quSotrud.Next;
           end;
          quSotrud.Bookmark:=Rec;
          quSotrud.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quSotrud.Bookmark;
               quSotrud.DisableControls;
               quSotrud.First;
               while not quSotrud.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 quSotrud.Next;
                end;
               quSotrud.Bookmark:=Rec;
               quSotrud.EnableControls;
              end;     


 end;
end;

procedure TfmSelectSotrud.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1, Key, SearchString, False);
end;

end.
