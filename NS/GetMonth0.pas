unit GetMonth0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Spin,GetDate0;

type
  TfmGetMonth = class(TForm)
    seYear: TSpinEdit;
    cbMonth: TComboBox;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetMonth: TfmGetMonth;
  function GetMonth:TPeriodDate;
  function GetMonthPred:TPeriodDate;
implementation


{$R *.DFM}

function GetMonth:TPeriodDate;
var
 Year,Month,Day:word;
begin
 Result[1]:=0;
 Result[2]:=0;
 DecodeDate(Date,Year,Month,Day);
 fmGetMonth:=TfmGetMonth.Create(Application);
 try
 fmGetMonth.cbMonth.ItemIndex:=Month-1;
 fmGetMonth.seYear.Value:=Year;
 if fmGetMonth.ShowModal=mrOK then
  begin
   Result[1]:=EncodeDate(fmGetMonth.seYear.Value,fmGetMonth.cbMonth.ItemIndex+1,1);
   if fmGetMonth.cbMonth.ItemIndex+1=12 then
    begin
     Result[2]:=EncodeDate(fmGetMonth.seYear.Value+1,1,1)-1;
    end
   else
    Result[2]:=EncodeDate(fmGetMonth.seYear.Value,fmGetMonth.cbMonth.ItemIndex+2,1)-1;
  end;
 finally
// ShowMessage(DateToStr(result[1])+'/'+DateToStr(Result[2]));
 fmGetMonth.Free;
 end;
end;

function GetMonthPred:TPeriodDate;
var
 Year,Month,Day:word;
begin
 Result[1]:=0;
 Result[2]:=0;
 DecodeDate(Date,Year,Month,Day);
 fmGetMonth:=TfmGetMonth.Create(Application);
 {if Month > 1 then Month := Month -1
              else
               begin
                 Month := 12;
                 Year := Year - 1;
               end;
 fmGetMonth.cbMonth.ItemIndex:=Month-1;
 fmGetMonth.seYear.Value:=Year;}
 try
 if Month=1 then
  begin
   Month:=12;
   Year:=Year-1;
  end
 else
  begin
   Month:=Month-1;
  end;
 fmGetMonth.cbMonth.ItemIndex:=Month-1;
 fmGetMonth.seYear.Value:=Year;
 if fmGetMonth.ShowModal=mrOK then
  begin
   Result[1]:=EncodeDate(fmGetMonth.seYear.Value,fmGetMonth.cbMonth.ItemIndex+1,1);
   if fmGetMonth.cbMonth.ItemIndex+1=12 then
    begin
     Result[2]:=EncodeDate(fmGetMonth.seYear.Value+1,1,1)-1;
    end
   else
    Result[2]:=EncodeDate(fmGetMonth.seYear.Value,fmGetMonth.cbMonth.ItemIndex+2,1)-1;
  end;
 finally
// ShowMessage(DateToStr(result[1])+'/'+DateToStr(Result[2]));
 fmGetMonth.Free;
 end;
end;

end.
