unit TipCars0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, ExtCtrls;

type
  TfmTipCars = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quTipCars: TRxQuery;
    quTipCarsTipNo: TSmallintField;
    quTipCarsTipName: TStringField;
    quTipCarsTipCalc: TSmallintField;
    quTipCarsFixCosts: TBCDField;
    quTipCarsVarCosts: TBCDField;
    quTipCarsSumWeight: TBCDField;
    quTipCarsSumPak: TIntegerField;
    quTipCarsCarWeight: TIntegerField;
    quTipCarsCarLength: TBCDField;
    quTipCarsCarWidth: TBCDField;
    quTipCarsCarHeight: TBCDField;
    dsTipCars: TDataSource;
    UpdateTipCars: TUpdateSQL;
    quWork: TQuery;
    procedure quTipCarsBeforePost(DataSet: TDataSet);
    procedure quTipCarsBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type TRetTipCars=record
 TipNo   : SmallInt;
 TipName : string;
end;

var
  fmTipCars: TfmTipCars;
  function TipCars(Select:boolean; TipNo : integer ):TRetTipCars;

implementation
uses EditTipCar0,IUtils;

{$R *.dfm}
function TipCars(Select:boolean; TipNo : integer):TRetTipCars;
begin
 Result.TipNo:=0;
 fmTipCars:=TfmTipCars.Create(Application);
 try
 fmTipCars.bbOk.Default:=Select;
 fmTipCars.RxDBGrid1.Col:=2;
 fmTipCars.quTipCars.Open;
 fmTipCars.quTipCars.Locate('TipNo', TipNo, []);
 if fmTipCars.ShowModal=mrOk then
  begin
   Result.TipNo:=fmTipCars.quTipCarsTipNo.AsInteger;
   Result.TipName:=fmTipCars.quTipCarsTipName.AsString;
  end;
 finally
 fmTipCars.quTipCars.Close;
 fmTipCars.Free;
 end;

end;

procedure TfmTipCars.quTipCarsBeforePost(DataSet: TDataSet);
begin
 if quTipCars.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TipNo) TipNo from TipCars');
   quWork.Open;
   quTipCarsTipNo.AsInteger:=quWork.FieldByName('TipNo').AsInteger+1;
   quWork.Close;
   UpdateTipCars.Apply(ukInsert);
  end
 else
  UpdateTipCars.Apply(ukModify);

end;

procedure TfmTipCars.quTipCarsBeforeDelete(DataSet: TDataSet);
begin
 UpdateTipCars.Apply(ukDelete);
end;

procedure TfmTipCars.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditTipCar;
            end;
  VK_INSERT:begin
             Key:=0;
             quTipCars.Append;
             EditTipCar;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              quTipCars.Delete;
            end;
 end;


end;

procedure TfmTipCars.RxDBGrid1DblClick(Sender: TObject);
begin
 EditTipCar;
end;

procedure TfmTipCars.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
begin
 SetSortingInRxDBGrid(quTipCars,RxDBGrid1,ACol,'TipNo',quTipCarsTipNo.AsInteger);
end;

end.
