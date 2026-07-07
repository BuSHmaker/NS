unit ShowCarsForLogistic0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, Grids, DBGridEh, DB, DBTables, ToolWin;

type
  TfmShowCarsForLogistic = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    spShowCarsForLogistic: TStoredProc;
    dsShowCarsForLogistic: TDataSource;
    DBGridEh1: TDBGridEh;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acEdit: TAction;
    spShowCarsForLogisticCarId: TStringField;
    spShowCarsForLogisticDriver: TStringField;
    spShowCarsForLogisticCapacity: TIntegerField;
    spShowCarsForLogisticNumber: TStringField;
    spShowCarsForLogisticType: TStringField;
    spShowCarsForLogisticColour: TStringField;
    spShowCarsForLogisticComment: TStringField;
    spShowCarsForLogisticbReturn: TBooleanField;
    spShowCarsForLogisticMaxPoint: TIntegerField;
    spShowCarsForLogisticFuelCons: TBCDField;
    spShowCarsForLogisticUseInDst: TBooleanField;
    spShowCarsForLogisticRaceDate: TDateTimeField;
    spShowCarsForLogisticMidSpeed: TIntegerField;
    spShowCarsForLogisticCarOptim: TBooleanField;
    spShowCarsForLogisticCarNo: TSmallintField;
    spShowCarsForLogisticCarName: TStringField;
    spShowCarsForLogisticPhone: TStringField;
    spShowCarsForLogisticDescription: TStringField;
    spShowCarsForLogisticOur: TBooleanField;
    spShowCarsForLogisticTipNo: TSmallintField;
    spShowCarsForLogisticPin: TStringField;
    spShowCarsForLogisticCalculation: TBooleanField;
    spShowCarsForLogisticTrays: TBCDField;
    spShowCarsForLogisticTonnage: TBCDField;
    spShowCarsForLogisticTipFuelNo: TSmallintField;
    spShowCarsForLogisticKFuel: TBCDField;
    spShowCarsForLogisticKAge: TBCDField;
    spShowCarsForLogisticNotCar: TBooleanField;
    spShowCarsForLogisticNomHodka: TIntegerField;
    UpdateSQL1: TUpdateSQL;
    acCar: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acInsert: TAction;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    acDelete: TAction;
    ToolButton7: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure spShowCarsForLogisticBeforePost(DataSet: TDataSet);
    procedure spShowCarsForLogisticNewRecord(DataSet: TDataSet);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acCarExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure spShowCarsForLogisticBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    SearchString : String;
    procedure SortOnColumn(ColumnNo: integer);
    
    { Public declarations }
  end;

var
  fmShowCarsForLogistic: TfmShowCarsForLogistic;

procedure ShowCarsForLogistic;

implementation

uses Data0, CarInMap0, Cars0;

{$R *.dfm}
procedure ShowCarsForLogistic;
begin
 fmShowCarsForLogistic := TfmShowCarsForLogistic.Create(Application);
 try
  with fmShowCarsForLogistic do
    begin
      SortOnColumn(1);
      ShowModal;
    end;
 finally
  fmShowCarsForLogistic.Free;
 end;
end;

procedure TfmShowCarsForLogistic.SortOnColumn(ColumnNo: integer);
var CardID: string;
begin
CardID   := spShowCarsForLogisticCarId.AsString;
if ColumnNo <> -1 then
 begin
  if spShowCarsForLogistic.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spShowCarsForLogistic.Close;
        spShowCarsForLogistic.ParamByName('@Order').AsString := spShowCarsForLogistic.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
       spShowCarsForLogistic.Open;
      spShowCarsForLogistic.Locate('CarID', CardID, []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spShowCarsForLogistic.Close;
    spShowCarsForLogistic.Open;
    spShowCarsForLogistic.Locate('CarID', CardID, []);
 end;
end;

procedure TfmShowCarsForLogistic.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmShowCarsForLogistic.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 SortOnColumn(ACol);
end;

procedure TfmShowCarsForLogistic.DBGridEh1DblClick(Sender: TObject);
begin
 acEdit.Execute;
end;

procedure TfmShowCarsForLogistic.acEditExecute(Sender: TObject);
begin
  CarInMap(1);
end;

procedure TfmShowCarsForLogistic.spShowCarsForLogisticBeforePost(
  DataSet: TDataSet);
begin
  if spShowCarsForLogistic.State = dsEdit then  UpdateSQL1.Apply(ukModify);
  if spShowCarsForLogistic.State = dsInsert then  UpdateSQL1.Apply(ukInsert);
end;

procedure TfmShowCarsForLogistic.spShowCarsForLogisticNewRecord(
  DataSet: TDataSet);
begin
  spShowCarsForLogisticbReturn.AsBoolean  := True;
  spShowCarsForLogisticUseInDst.AsBoolean := False;
  spShowCarsForLogisticCarOptim.AsBoolean := False;
end;


procedure TfmShowCarsForLogistic.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
  var Found:boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (Key in SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if DBGridEh1.Columns[DBGridEh1.Col-1].Field.DataType=ftString then
   if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure TfmShowCarsForLogistic.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmShowCarsForLogistic.acCarExecute(Sender: TObject);
begin
  EditCarEx(spShowCarsForLogisticCarNo.AsInteger);
end;

procedure TfmShowCarsForLogistic.acInsertExecute(Sender: TObject);
begin
    CarInMap(2);
end;

procedure TfmShowCarsForLogistic.acDeleteExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы хотите удалить машину из программы карты? ','Удаление',MB_YESNO)=ID_YES then
  begin
    spShowCarsForLogistic.Delete;
    SortOnColumn(-1);
  end;
end;

procedure TfmShowCarsForLogistic.spShowCarsForLogisticBeforeDelete(
  DataSet: TDataSet);
begin
   UpdateSQL1.Apply(ukDelete);
end;

end.
