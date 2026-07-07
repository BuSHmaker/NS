unit SelectVidNakl1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectVidNaklP = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    ScrollBox1: TScrollBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quVidNakl: TQuery;
    quVidNaklVidNaklNo: TSmallintField;
    quVidNaklVidNaklName: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectVidNaklP: TfmSelectVidNaklP;
  function SelectVidNaklP:string;
implementation

{$R *.DFM}

function SelectVidNaklP:string;
var
 cb:TCheckBox;
 vTop,i:integer;
begin
 Result:='';
 fmSelectVidNaklP:=TfmSelectVidNaklP.Create(Application);
 try
 with fmSelectVidNaklP do
  begin
   vTop:=16;
   quVidNakl.Open;
   fmSelectVidNaklP.Height:=40+quVidNakl.RecordCount*30+fmSelectVidNaklP.Panel1.Height;
   while not quVidNakl.Eof do
    begin
     cb:=TCheckBox.Create(fmSelectVidNaklP);
     cb.Parent:=ScrollBox1;
     cb.Top:=vTop;
     cb.Left:=16;
     cb.Caption:=quVidNaklVidNaklName.AsString;
     cb.Tag:=quVidNaklVidNaklNo.AsInteger;
     cb.Checked:=True;
     Inc(vTop,24);
     quVidNakl.Next;
    end;
   if fmSelectVidNaklP.ShowModal=mrOk then
    begin
     for i:=0 to fmSelectVidNaklP.ComponentCount-1 do
      begin
       if fmSelectVidNaklP.Components[i] is TCheckBox then
        begin
         cb:=TCheckBox(fmSelectVidNaklP.Components[i]);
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
   quVidNakl.Close;
  end;
 finally
 fmSelectVidNaklP.Free;
 end;
end;

end.
