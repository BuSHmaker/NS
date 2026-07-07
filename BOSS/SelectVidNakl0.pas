unit SelectVidNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectVidNakl = class(TForm)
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
  fmSelectVidNakl: TfmSelectVidNakl;
  function SelectVidNakl(TipDoc:SmallInt):string;
implementation

{$R *.DFM}

function SelectVidNakl(TipDoc:SmallInt):string;
var
 cb:TCheckBox;
 vTop,i:integer;
begin
 Result:='';
 fmSelectVidNakl:=TfmSelectVidNakl.Create(Application);
 try
 with fmSelectVidNakl do
  begin
   vTop:=16;
   quVidNakl.SQL.Clear;
   if TipDoc=1 then
    quVidNakl.SQL.Add('select VidNaklNo,VidNaklName from VidNaklP order by VidNaklNo')
   else
    quVidNakl.SQL.Add('select VidNaklNo,VidNaklName from VidNaklR order by VidNaklNo');
   quVidNakl.Open;
   fmSelectVidNakl.Height:=40+quVidNakl.RecordCount*30+fmSelectVidNakl.Panel1.Height;
   while not quVidNakl.Eof do
    begin
     cb:=TCheckBox.Create(fmSelectVidNakl);
     cb.Parent:=ScrollBox1;
     cb.Top:=vTop;
     cb.Left:=16;
     cb.Caption:=quVidNaklVidNaklName.AsString;
     cb.Tag:=quVidNaklVidNaklNo.AsInteger;
     cb.Checked:=True;
     cb.Width := 160;
     Inc(vTop,24);
     quVidNakl.Next;
    end;
   if fmSelectVidNakl.ShowModal=mrOk then
    begin
     for i:=0 to fmSelectVidNakl.ComponentCount-1 do
      begin
       if fmSelectVidNakl.Components[i] is TCheckBox then
        begin
         cb:=TCheckBox(fmSelectVidNakl.Components[i]);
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
 fmSelectVidNakl.Free;
 end;
end;

end.
