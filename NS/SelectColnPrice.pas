unit SelectColnPrice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, CheckLst, Db, DBTables;

type
  TfmSelectColnPrice = class(TForm)
    CheckListBox1: TCheckListBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    procedure CheckListBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectColnPrice: TfmSelectColnPrice;
 function SelColnPrice(DataSet:TDataSet):string;
implementation

uses data;

{$R *.DFM}
function SelColnPrice(DataSet:TDataSet ):string;
var
 i:integer;
begin
 Result:='';
 fmSelectColnPrice := TfmSelectColnPrice.Create(Application);
 try
 with fmSelectColnPrice do
  begin
  { dmDataModule.quColnPrice.Open;
   dmDataModule.quColnPrice.First;
   while not dmDataModule.quColnPrice.Eof do
    begin
     if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
      begin
       i:=CheckListBox1.Items.AddObject(dmDataModule.quColnPriceColnPriceName.AsString,TObject(dmDataModule.quColnPriceColnPriceNo.AsInteger));
       CheckListBox1.Checked[i]:=True;
      end;
     dmDataModule.quColnPrice.Next;
    end;
   dmDataModule.quColnPrice.Close;
  end;}
   DataSet.Open;
   DataSet.First;
   while not DataSet.Eof do
    begin
     if DataSet.FieldbyName('ColnPriceNo').AsInteger<>-1 then
      begin
       i:=CheckListBox1.Items.AddObject(DataSet.FieldbyName('ColnPricename').AsString,TObject(DataSet.FieldbyName('ColnPriceNo').AsInteger));
       CheckListBox1.Checked[i]:=True;
      end;
     DataSet.Next;
    end;
   DataSet.Close;
  end;

 if fmSelectColnPrice.ShowModal=mrOK then
  begin
   for i:=0 to fmSelectColnPrice.CheckListBox1.Items.Count-1 do
    begin
     if fmSelectColnPrice.CheckListBox1.Checked[i] then
      Result:=Result+IntToStr(Integer(fmSelectColnPrice.CheckListBox1.Items.Objects[i]))+',';
    end;
   if Length(Result)>0 then
    begin
     Result:='('+Result;
     Result[Length(Result)]:=')';
    end;
  end;
 finally
 fmSelectColnPrice.Free;
 end;
end;



procedure TfmSelectColnPrice.CheckListBox1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var i: integer;
begin
 case Key of
  VK_SUBTRACT:   for i:=0 to CheckListBox1.Items.Count-1 do  CheckListBox1.Checked[i] := false;
  VK_ADD:        for i:=0 to CheckListBox1.Items.Count-1 do  CheckListBox1.Checked[i] := true;

 end;

end;

end.
