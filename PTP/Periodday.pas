unit periodday;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, ExtCtrls,PopulatedPoint,
  region,State,TypePopulatedPoint,TradeRegion,PlanCategory,
  TypeTradePoint,Employee,DayOfWeek, CurrEdit;
 type
  TRetPeriodDay=record
   FirstDay : Integer;
   LastDay : Integer;
   Caption : string;
end;
type
  TfmPeriodDay = class(TForm)
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    RxCalcEdit1: TRxCalcEdit;
    RxCalcEdit2: TRxCalcEdit;
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  fmPeriodDay: TfmPeriodDay;
 procedure EnterPeriodDay(var RetPeriodDay: TRetPeriodDay);
implementation

{$R *.dfm}
procedure EnterPeriodDay(var RetPeriodDay: TRetPeriodDay);
begin
 fmPeriodDay:= TfmPeriodDay.Create(Application);
 try
 with fmPeriodDay do
  begin
     RxCalcEdit1.Value := RetPeriodDay.FirstDay;
     RxCalcEdit2.Value := RetPeriodDay.LastDay;
     fmPeriodDay.Caption:= RetPeriodDay.Caption;
   if ShowModal=mrOk then
    begin
     RetPeriodDay.FirstDay := Trunc(RxCalcEdit1.Value);
     RetPeriodDay.LastDay := Trunc(RxCalcEdit2.Value);
    end
   else
    begin
     RetPeriodDay.FirstDay    := -1;
    end;
  end;
 finally
 fmPeriodDay.Free;
 end;
end;
end.
