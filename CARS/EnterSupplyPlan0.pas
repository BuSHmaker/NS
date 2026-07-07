unit EnterSupplyPlan0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, RxLookup, Mask, ToolEdit, CurrEdit, RXDBCtrl,
  DBCtrls, DB, DBTables;

type
  TfmEnterSupplyPlan = class(TForm)
    Label3: TLabel;
    DBText1: TDBText;
    Label4: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Label1: TLabel;
    RxDBLookupCombo2: TRxDBLookupCombo;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEnterSupplyPlan: TfmEnterSupplyPlan;
  procedure EnterSupplyPlan;

implementation
uses iUtils, SupplyPlan0  ;

{$R *.dfm}
procedure EnterSupplyPlan;
begin
 fmEnterSupplyPlan:= TfmEnterSupplyPlan.Create(Application);
 try
 PostWithMessage(fmSupplyPlan.quSupplyPlan,fmEnterSupplyPlan.ShowModal=mrOk);
 finally
 fmEnterSupplyPlan.Free;
 end;

end;

end.
