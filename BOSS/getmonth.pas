unit GetMonth;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Spin;

type
  TfmGetMonth = class(TForm)
    seYear: TSpinEdit;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    cbMonth: TComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type TMonthDate=record
 MonthNo    : integer;
 MonthName  : string;
 YearNo     : integer;
end;


var
  fmGetMonth: TfmGetMonth;
  function GetMonthYear:TMonthDate;

implementation


{$R *.DFM}
function GetMonthYear:TMonthDate;
var
 Year,Month,Day:word;
begin
 Result.MonthNo:=0;
 Result.YearNo:=0;
 fmGetMonth:=TfmGetMonth.Create(Application);
 try
 DecodeDate(Date(),Year,Month,Day);
 fmGetMonth.cbMonth.ItemIndex:=Month-1;
 fmGetMonth.seYear.Value:=Year;
 if fmGetMonth.ShowModal=mrOk then
  begin
     Result.MonthNo:=fmGetMonth.cbMonth.ItemIndex+1;
     Result.YearNo :=fmGetMonth.seYear.Value;
     Result.MonthName :=fmGetMonth.cbMonth.Items[fmGetMonth.cbMonth.ItemIndex];
  end;
 finally
 fmGetMonth.Free;
 end;
end;

end.
