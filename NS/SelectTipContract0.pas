unit SelectTipContract0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, CheckLst, Db, DBTables;

type
  TfmSelectTipContract = class(TForm)
    quTipContract: TQuery;
    CheckListBox1: TCheckListBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quTipContractTipContract: TSmallintField;
    quTipContractNameTipContract: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTipContract: TfmSelectTipContract;
 function SelTipContract:string;
implementation

{$R *.DFM}
function SelTipContract:string;
var
 i:integer;
begin
 Result:='';
 fmSelectTipContract := TfmSelectTipContract.Create(Application);
 try
 with fmSelectTipContract do
  begin
   quTipContract.Open;
   while not quTipContract.Eof do
    begin
     i:=CheckListBox1.Items.AddObject(quTipContractNameTipContract.AsString,TObject(quTipContractTipContract.AsInteger));
     CheckListBox1.Checked[i]:=True;
     quTipContract.Next;
    end;
   quTipContract.Close;
  end;
 if fmSelectTipContract.ShowModal=mrOK then
  begin
   for i:=0 to fmSelectTipContract.CheckListBox1.Items.Count-1 do
    begin
     if fmSelectTipContract.CheckListBox1.Checked[i] then
      Result:=Result+IntToStr(Integer(fmSelectTipContract.CheckListBox1.Items.Objects[i]))+',';
    end;
   if Length(Result)>0 then
    begin
     Result:='('+Result;
     Result[Length(Result)]:=')';
    end;
  end;
 finally
 fmSelectTipContract.Free;
 end;
end;

end.
