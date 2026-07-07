unit SelTipPlat;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  RXCtrls, ExtCtrls, Db, DBTables, RxQuery, StdCtrls, CheckLst, Buttons;

type
  TfmTipPlat1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    quTipPlatP: TRxQuery;
    quTipPlatPTipNo: TSmallintField;
    quTipPlatPTipName: TStringField;
    CheckListBox1: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTipPlat1: TfmTipPlat1;

function SelectTipPlatP : string;

implementation

{$R *.DFM}

function SelectTipPlatP : string;
var i:integer;
begin
 Result:='';
 fmTipPlat1:= TfmTipPlat1.Create(Application);
 try
   with fmTipPlat1 do
     begin
       quTipPlatP.Open;
       while not quTipPlatP.Eof do
         begin
           i:=CheckListBox1.Items.AddObject(quTipPlatPTipName.AsString,TObject(quTipPlatPTipNo.AsInteger));
           CheckListBox1.Checked[i]:=True;
           quTipPlatP.Next;
         end;
   if fmTipPlat1.ShowModal=mrOK then
        begin
           for i:=0 to CheckListBox1.Items.Count-1 do
            begin
             if CheckListBox1.Checked[i] then
              Result:=Result+IntToStr(Integer(CheckListBox1.Items.Objects[i]))+',';
            end;
           if Length(Result)>0 then
            begin
             Result:='('+Result;
             Result[Length(Result)]:=')';
            end;
        end;
     end;
 finally
   fmTipPlat1.Free;
 end;
end;


end.
