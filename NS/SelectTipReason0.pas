unit SelectTipReason0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, DB, DBTables;

type
  TfmSelectTipReason = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel2: TPanel;
    ScrollBox1: TScrollBox;
    quReason: TQuery;
    quReasonTipNo: TSmallintField;
    quReasonReasonName: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTipReason: TfmSelectTipReason;
  function SelectTipReason:string;

implementation

{$R *.dfm}
function SelectTipReason:string;
var
 cb:TCheckBox;
 vTop,i:integer;
begin
 Result:='';
 fmSelectTipReason:=TfmSelectTipReason.Create(Application);
 try
 with fmSelectTipReason do
  begin
   vTop:=16;
   quReason.Open;
   fmSelectTipReason.Height:=40+quReason.RecordCount*30+fmSelectTipReason.Panel1.Height;
   while not quReason.Eof do
    begin
     cb:=TCheckBox.Create(fmSelectTipReason);
     cb.Parent:=ScrollBox1;
     cb.Top:=vTop;
     cb.Left:=16;
     cb.Width:= 150;
     cb.Caption:=quReasonReasonName.AsString;
     cb.Tag:=quReasonTipNo.AsInteger;
     cb.Checked:=True;
     Inc(vTop,24);
     quReason.Next;
    end;
   if fmSelectTipReason.ShowModal=mrOk then
    begin
     for i:=0 to fmSelectTipReason.ComponentCount-1 do
      begin
       if fmSelectTipReason.Components[i] is TCheckBox then
        begin
         cb:=TCheckBox(fmSelectTipReason.Components[i]);
         if cb.Checked then
          Result:=Result+IntToStr(cb.Tag)+',';
        end;
      end;
     if Length(Result)>0 then
      begin
       Result[Length(Result)]:=')';
       Result:='('+Result;
      end;  
    end;
   quReason.Close;
  end;
 finally
 fmSelectTipReason.Free;
 end;
end;


end.
