unit Cars0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons;

type
  TfmCars = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quCars: TRxQuery;
    Panel1: TPanel;
    dsCars: TDataSource;
    quCarsCarNo: TSmallintField;
    quCarsCarName: TStringField;
    UpdateCars: TUpdateSQL;
    quWork: TQuery;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quCarsPhone: TStringField;
    quCarsDescription: TStringField;
    quTipCars: TQuery;
    quTipCarsTipNo: TSmallintField;
    quTipCarsTipName: TStringField;
    quCarsTipNo: TSmallintField;
    quCarsTipCarsLC: TStringField;
    quCarsOur: TBooleanField;
    quCarsPin: TStringField;
    quCarsCalculation: TBooleanField;
    quCarsTrays: TBCDField;
    quCarsTonnage: TBCDField;
    quTipFuel: TQuery;
    quTipFuelTipFuelNo: TSmallintField;
    quTipFuelTipFuel: TStringField;
    quCarsTipFuelNo: TSmallintField;
    quCarsKFuel: TBCDField;
    quCarsKAge: TBCDField;
    quCarsTipFuelLC: TStringField;
    quCarsNotCar: TBooleanField;
    quCarsVolume: TBCDField;
    quCarsImei: TStringField;
    quCarsParkingAddress: TStringField;
    procedure quCarsBeforePost(DataSet: TDataSet);
    procedure quCarsBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quCarsNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type TRetCars=record
 CarNo   : SmallInt;
 CarName : string;
end;

var
  fmCars: TfmCars;
  function Cars(Select:boolean; CarNo : integer ):TRetCars;
  procedure EditCarEx(CarNo : integer);
implementation

uses EditCar0,IUtils;

{$R *.DFM}

function Cars(Select:boolean; CarNo : integer):TRetCars;
begin
 Result.CarNo:=0;
 fmCars:=TfmCars.Create(Application);
 try
 fmCars.bbOk.Default:=Select;
 fmCars.RxDBGrid1.Col:=2;
 fmCars.quCars.Open;
 fmCars.quTipCars.Open;
 fmCars.quCars.Locate('CarNo', CarNo, []);
 if fmCars.ShowModal=mrOk then
  begin
   Result.CarNo:=fmCars.quCarsCarNo.AsInteger;
   Result.CarName:=fmCars.quCarsCarName.AsString;
  end;
 finally
 fmCars.quCars.Close;
 fmCars.quTipCars.Close;
 fmCars.Free;
 end;

end;

procedure TfmCars.quCarsBeforePost(DataSet: TDataSet);
begin
 if quCars.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(CarNo) CarNo from Cars');
   quWork.Open;
   quCarsCarNo.AsInteger:=quWork.FieldByName('CarNo').AsInteger+1;
   quWork.Close;
   UpdateCars.Apply(ukInsert);
  end
 else
  UpdateCars.Apply(ukModify);
end;

procedure TfmCars.quCarsBeforeDelete(DataSet: TDataSet);
begin
 UpdateCars.Apply(ukDelete);
end;

procedure TfmCars.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditCar;
            end;
  VK_INSERT:begin
             Key:=0;
             quCars.Append;
             EditCar;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              quCars.Delete;
            end;
 end;

end;

procedure TfmCars.RxDBGrid1DblClick(Sender: TObject);
begin
 EditCar;
end;

procedure TfmCars.quCarsNewRecord(DataSet: TDataSet);
begin
  quCarsOur.AsBoolean    := False;
  quCarsNotCar.AsBoolean := False;
end;

procedure EditCarEx(CarNo : integer);
begin
 fmCars:=TfmCars.Create(Application);
 try
 fmCars.quTipCars.Open;
 fmCars.quCars.Open;
 fmCars.quCars.Locate('CarNo', CarNo, []);
 EditCar0.EditCar;
 finally
 fmCars.quCars.Close;
 fmCars.quTipCars.Close;
 fmCars.Free;
 end;
end;

procedure TfmCars.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
begin
//quCars.MacroByName('_orderBy').Value
 SetSortingInRxDBGrid(quCars,RxDBGrid1,ACol,'CarNo',quCarsCarNo.AsInteger);
end;

end.
