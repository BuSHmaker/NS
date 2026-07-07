unit SelService0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBTables, CheckLst;

type
  TfmSelectService = class(TForm)
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quService: TQuery;
    quServiceServiceNo: TSmallintField;
    quServiceServiceName: TStringField;
    CheckListBox1: TCheckListBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectService: TfmSelectService;
  function SelectService:string;
implementation

{$R *.DFM}
function SelectService:string;
var
 i:integer;
begin
 Result:='';
 fmSelectService:=TfmSelectService.Create(Application);
 try
 with fmSelectService do
  begin
   quService.Open;
   while not quService.Eof do
    begin
     i:=CheckListBox1.Items.AddObject(quServiceServiceName.AsString,TObject(quServiceServiceNo.AsInteger));
     CheckListBox1.Checked[i]:=True;
     quService.Next;
    end;
   quService.Close;
  end;
 if fmSelectService.ShowModal=mrOK then
  begin
   for i:=0 to fmSelectService.CheckListBox1.Items.Count-1 do
    begin
     if fmSelectService.CheckListBox1.Checked[i] then
      Result:=Result+IntToStr(Integer(fmSelectService.CheckListBox1.Items.Objects[i]))+',';
    end;
   if Length(Result)>0 then
    begin
     Result:='('+Result;
     Result[Length(Result)]:=')';
    end;
  end;
 finally
 fmSelectService.Free;
 end;
end;

end.
