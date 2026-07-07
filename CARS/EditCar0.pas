unit EditCar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, ToolEdit, CurrEdit,
  RXDBCtrl;

type
  TfmEditCar = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deCarNo: TDBEdit;
    deCarName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dePhone: TDBEdit;
    deDescription: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dblcbTipCars: TDBLookupComboBox;
    DBCheckBox1: TDBCheckBox;
    Label6: TLabel;
    dblcbTipFuel: TDBLookupComboBox;
    Label7: TLabel;
    dbceKAge: TRxDBCalcEdit;
    dbceKFuel: TRxDBCalcEdit;
    Label8: TLabel;
    dblcbTonnage: TRxDBCalcEdit;
    Label9: TLabel;
    dbceTrays: TRxDBCalcEdit;
    Label10: TLabel;
    edPin: TDBEdit;
    Label11: TLabel;
    DBCheckBox2: TDBCheckBox;
    dblcbVolume: TRxDBCalcEdit;
    Label12: TLabel;
    edImei: TDBEdit;
    Label13: TLabel;
    ParkingAddress: TDBEdit;
    Label15: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditCar: TfmEditCar;
  procedure EditCar;
implementation

uses Cars0;

{$R *.DFM}

procedure EditCar;
begin
 fmEditCar:=TfmEditCar.Create(Application);
 try
 if fmEditCar.ShowModal=mrOk then
  begin
   if fmCars.quCars.State in [dsInsert,dsEdit] then
    fmCars.quCars.Post;
  end
 else
  begin
   if fmCars.quCars.State in [dsInsert,dsEdit] then
    fmCars.quCars.Cancel;
  end;
 finally
 fmEditCar.Free;
 end;
end;

end.
