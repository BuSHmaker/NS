unit CarInMap0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,  ToolEdit, CurrEdit, RXDBCtrl, Mask, DBCtrls,
  Buttons, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, DB,
  cxMaskEdit, cxDropDownEdit, cxColorComboBox, cxDBColorComboBox, ShowCarsForLogistic0,
  ComCtrls;

type
  TfmCarInMap = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    gbCarsHodka: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    deCarName: TDBEdit;
    deNomHodka: TDBEdit;
    deCarId: TDBEdit;
    deType: TDBEdit;
    deNumber: TDBEdit;
    deDriver: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    deCapacity: TRxDBCalcEdit;
    cxDBColorComboBox2: TcxDBColorComboBox;
    deComment: TDBEdit;
    Label9: TLabel;
    cbReturn: TDBCheckBox;
    cbUseInDst: TDBCheckBox;
    deMaxPoint: TRxDBCalcEdit;
    Label10: TLabel;
    deFuelCons: TRxDBCalcEdit;
    Label11: TLabel;
    deMidSpeed: TRxDBCalcEdit;
    Label12: TLabel;
    cbCarOptim: TDBCheckBox;
    Label13: TLabel;
    deRaceDate: TDBEdit;
    procedure gbCarsHodkaDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure SelectCarsAndNumHodka(CarNo, NumHodkaOld: integer);
    { Public declarations }
  end;

var
  fmCarInMap: TfmCarInMap;

procedure CarInMap(dMode:integer);
implementation

uses Cars0, NumHodka0;


{$R *.dfm}
procedure CarInMap(dMode:integer);
begin
 fmCarInMap:= TfmCarInMap.Create(Application);
 try
 if dMode = 2 then
   begin
     fmShowCarsForLogistic.spShowCarsForLogistic.Insert;
     fmCarInMap.SelectCarsAndNumHodka(0,1);
   end;
 if fmCarInMap.ShowModal=mrOk then
  begin
   if fmShowCarsForLogistic.spShowCarsForLogistic.State in [dsInsert,dsEdit] then
    fmShowCarsForLogistic.spShowCarsForLogistic.Post;
  end
 else
  begin
   if fmShowCarsForLogistic.spShowCarsForLogistic.State in [dsInsert,dsEdit] then
    fmShowCarsForLogistic.spShowCarsForLogistic.Cancel;
  end;
 finally
   fmCarInMap.Free;
 end;
end;
{ TfmCarInMap }

procedure TfmCarInMap.SelectCarsAndNumHodka(CarNo, NumHodkaOld: integer);
var RetCars: TRetCars;
    NumHodkaNew : integer;
    sCarNo : String;

begin
  RetCars := Cars(True,CarNo);
 if RetCars.CarNo <> 0 then
  begin
   NumHodkaNew := GetNumHodka(NumHodkaOld);
    if NumHodkaNew > 0 then
     begin
       sCarNo := IntToStr(RetCars.CarNo);
       if not(fmShowCarsForLogistic.spShowCarsForLogistic.State in [dsInsert,dsEdit]) then
          fmShowCarsForLogistic.spShowCarsForLogistic.Edit;
       fmShowCarsForLogistic.spShowCarsForLogisticCarNo.AsInteger := RetCars.CarNo;
       fmShowCarsForLogistic.spShowCarsForLogisticCarName.AsString:=RetCars.CarName;
       fmShowCarsForLogistic.spShowCarsForLogisticNomHodka.AsInteger := NumHodkaNew;
       fmShowCarsForLogistic.spShowCarsForLogisticCarId.AsString :=
       sCarNo+StringOfChar(' ', 9-Length(sCarNo))+IntToStr(NumHodkaNew);
     end;
  end;
end;

procedure TfmCarInMap.gbCarsHodkaDblClick(Sender: TObject);
begin
  SelectCarsAndNumHodka(fmShowCarsForLogistic.spShowCarsForLogisticCarNo.AsInteger,
                        fmShowCarsForLogistic.spShowCarsForLogisticNomHodka.AsInteger);
end;

end.
