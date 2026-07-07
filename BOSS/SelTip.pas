unit SelTip;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBTables;

type
  TfmSelectTip = class(TForm)
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    Panel1: TPanel;
    Panel2: TPanel;
    ScrollBox1: TScrollBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTip: TfmSelectTip;
  function SelectTip:string;
implementation

uses data0;

{$R *.DFM}
function SelectTip:string;
var
 cb:TCheckBox;
 vTop,i:integer;
begin
 Result:='';
 fmSelectTip:=TfmSelectTip.Create(Application);
 try
 with fmSelectTip do
  begin
   vTop:=16;
   quTipNakl.Open;
   while not quTipNakl.Eof do
    begin
     cb:=TCheckBox.Create(fmSelectTip);
     cb.Parent:=ScrollBox1;
     cb.Top:=vTop;
     cb.Left:=16;
     cb.Caption:=quTipNaklTipName.AsString;
     cb.Tag:=quTipNaklTipNo.AsInteger;
     cb.Checked:=True;
     Inc(vTop,24);
     quTipNakl.Next;
    end;

   quTipNakl.Close;
  end;
 if fmSelectTip.ShowModal = mrOK then
  begin
     for i:=0 to fmSelectTip.ComponentCount-1 do
      begin
       if fmSelectTip.Components[i] is TCheckBox then
        begin
         cb:=TCheckBox(fmSelectTip.Components[i]);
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
 finally
 fmSelectTip.quTipNakl.Close;
 fmSelectTip.Free;
 end;
end;

end.
