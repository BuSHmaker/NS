unit SelectTara0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RXCtrls, StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectTara = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxCheckListBox1: TRxCheckListBox;
    quTara: TQuery;
    quTaraTaraNo: TSmallintField;
    quTaraNameTara: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTara: TfmSelectTara;
function SelectTara:string;
implementation

uses data;

{$R *.dfm}
function SelectTara:string;
var i : integer;
begin
 Result:='';
 fmSelectTara:= TfmSelectTara.Create(Application);
 try
   with fmSelectTara do
    begin
     quTara.Open;
     while not quTara.Eof do
     begin
       RxCheckListBox1.Checked[RxCheckListBox1.Items.AddObject(quTaraNameTara.AsString,TObject(quTaraTaraNo.AsInteger))] := True;
       quTara.Next;
     end;    // while
      if fmSelectTara.ShowModal = mrOK then
       for i:=0 to RxCheckListBox1.Items.Count-1 do
        begin
         if RxCheckListBox1.Checked[i] then
            Result:=Result+IntToStr(Integer(RxCheckListBox1.Items.Objects[i]))+',';
        end;
      if Length(Result)>0 then
      begin
        Result:='('+Result;
        Result[Length(Result)]:=')';
      end;
    end;// with
 finally
  fmSelectTara.quTara.Close;
  fmSelectTara.Free;
 end;

end;
end.
