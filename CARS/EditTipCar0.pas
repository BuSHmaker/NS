unit EditTipCar0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,  Dialogs,
    StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, ToolEdit, CurrEdit,
  RXDBCtrl;

type
  TfmEditTipCar = class(TForm)
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel1: TPanel;
    deTipNo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    deTipName: TDBEdit;
    Label3: TLabel;
    dblcbCarWeight: TRxDBCalcEdit;
    dblcbCarLength: TRxDBCalcEdit;
    Label4: TLabel;
    dblcbCarWidth: TRxDBCalcEdit;
    Label5: TLabel;
    dblcbCarHeight: TRxDBCalcEdit;
    Label6: TLabel;
    dblcbFixCosts: TRxDBCalcEdit;
    Label7: TLabel;
    dblcbVarCosts: TRxDBCalcEdit;
    Label8: TLabel;
    dblcbSumWeight: TRxDBCalcEdit;
    Label9: TLabel;
    Label10: TLabel;
    dblcbSumPak: TRxDBCalcEdit;
    Label11: TLabel;
    deTipCalc: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTipCar: TfmEditTipCar;
  procedure EditTipCar;

implementation
uses TipCars0;


{$R *.dfm}
procedure EditTipCar;
begin
 fmEditTipCar:=TfmEditTipCar.Create(Application);
 try
 if fmEditTipCar.ShowModal=mrOk then
  begin
   if fmTipCars.quTipCars.State in [dsInsert,dsEdit] then
    fmTipCars.quTipCars.Post;
  end
 else
  begin
   if fmTipCars.quTipCars.State in [dsInsert,dsEdit] then
    fmTipCars.quTipCars.Cancel;
  end;
 finally
 fmEditTipCar.Free;
 end;
end;

end.
