unit GetQuarter0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Spin, GetDate0;

type
  TfmGetQuarter = class(TForm)
    seYear: TSpinEdit;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    cbQuarter: TComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetQuarter: TfmGetQuarter;
  function GetQuarter:TPeriodDate;

implementation


{$R *.DFM}
function GetQuarter:TPeriodDate;
var
 Year,Month,Day:word;
begin
 Result[1]:=0;
 Result[2]:=0;
 fmGetQuarter:=TfmGetQuarter.Create(Application);
 try
 DecodeDate(Date(),Year,Month,Day);
 fmGetQuarter.cbQuarter.ItemIndex:=0;
 fmGetQuarter.seYear.Value:=Year;
 if fmGetQuarter.ShowModal=mrOk then
  begin
   case fmGetQuarter.cbQuarter.ItemIndex of
    0:begin
       Result[1]:=EncodeDate(fmGetQuarter.seYear.Value,1,1);
       Result[2]:=EncodeDate(fmGetQuarter.seYear.Value,3,31);
      end;
    1:begin
       Result[1]:=EncodeDate(fmGetQuarter.seYear.Value,4,1);
       Result[2]:=EncodeDate(fmGetQuarter.seYear.Value,6,30);
      end;
    2:begin
       Result[1]:=EncodeDate(fmGetQuarter.seYear.Value,7,1);
       Result[2]:=EncodeDate(fmGetQuarter.seYear.Value,9,30);
      end;
    3:begin
       Result[1]:=EncodeDate(fmGetQuarter.seYear.Value,10,1);
       Result[2]:=EncodeDate(fmGetQuarter.seYear.Value,12,31);
      end;
   end;
  end;
 finally
 fmGetQuarter.Free;
 end;
end;

end.
