unit SelectPeriod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, ToolEdit;

type
  TfmSelectPeriod = class(TForm)
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Bevel1: TBevel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  TRetPeriod = record
   DateBegin:TDate;
   DateEnd  :TDate;
end;

var
  fmSelectPeriod: TfmSelectPeriod;
  function SelectPeriod(DefDateBegin,DefDateEnd:TDate):TRetPeriod;
implementation

{$R *.DFM}

function SelectPeriod(DefDateBegin,DefDateEnd:TDate):TRetPeriod;
var
 Year,Month,Day:word;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 fmSelectPeriod:=TfmSelectPeriod.Create(Application);
 try
 DecodeDate(Date(),Year,Month,Day);
 with fmSelectPeriod do
  begin
   if DefDateBegin<>-1 then
    deDateBegin.Date:=DefDateBegin
   else
    deDateBegin.Date:=EncodeDate(Year,Month,1);

   if DefDateEnd<>-1 then
    deDateEnd.Date:=DefDateEnd
   else
    begin
     if Month=12 then
      deDateEnd.Date:=EncodeDate(Year+1,1,1)-1
     else
      deDateEnd.Date:=EncodeDate(Year,Month+1,1)-1
    end;

   if fmSelectPeriod.ShowModal=mrOk then
    begin
     Result.DateBegin:=deDateBegin.Date;
     Result.DateEnd:=deDateEnd.Date;
    end;
  end;
 finally
 fmSelectPeriod.Free;
 end;
end;

end.
