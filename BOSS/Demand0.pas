unit Demand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGridEh, ComCtrls, ToolWin, Menus,
  ActnList, SelectDemand0;

type
  TfmDemand = class(TForm)
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    spSelectListDemand: TStoredProc;
    acExit: TAction;
    acInsert: TAction;
    acEdit: TAction;
    acDelete: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    upSelectListDemand: TUpdateSQL;
    dsSelectListDemand: TDataSource;
    spSelectListDemandOKPO: TStringField;
    spSelectListDemandName: TStringField;
    spSelectListDemandNameLong: TStringField;
    spSelectListDemandNaklNo: TIntegerField;
    spSelectListDemandDateNakl: TDateTimeField;
    spSelectListDemandNom: TIntegerField;
    spSelectListDemandSumma: TBCDField;
    spSelectListDemandUserNo: TSmallintField;
    spSelectListDemandDateInsert: TDateTimeField;
    spSelectListDemandDateNeedOplat: TDateTimeField;
    spSelectListDemandContractNo: TSmallintField;
    spSelectListDemandTipTara: TSmallintField;
    spSelectListDemandLocked: TBooleanField;
    spSelectListDemandUserNoLocked: TSmallintField;
    spSelectListDemandDateTimeLastUpdate: TDateTimeField;
    spSelectListDemandUserNoLastUpdate: TSmallintField;
    spSelectListDemandSpravka: TStringField;
    spSelectListDemandDateForPlan: TDateTimeField;
    spSelectListDemandPointList: TStringField;
    quPointList: TQuery;
    quPointListPointList: TStringField;
    spSelectListDemandServiceNo: TSmallintField;
    acPrint: TAction;
    N6: TMenuItem;
    ToolButton6: TToolButton;
    spSelectListDemandDelayDay: TSmallintField;
    spSelectListDemandCreateUserName: TStringField;
    quGetDefDelayDay: TQuery;
    quGetDefDelayDayDelayDay: TSmallintField;
    spSelectListDemandSaved: TBooleanField;
    spSelectListDemandEmail: TStringField;
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acEditExecute(Sender: TObject);
    procedure spSelectListDemandNewRecord(DataSet: TDataSet);
    procedure spSelectListDemandBeforePost(DataSet: TDataSet);
    procedure spSelectListDemandBeforeDelete(DataSet: TDataSet);
    procedure acDeleteExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure spSelectListDemandContractNoChange(Sender: TField);
  private
    { Private declarations }
  public
    SearchString:string;
    ServiceNo : integer;
    SelectDemand : TRSelectDemand;
    procedure SortOnColumn(ColumnNo: integer);
    { Public declarations }
  end;

var
  fmDemand: TfmDemand;

procedure   ListDemand(_ServiceNo : integer; rSelectDemand:TRSelectDemand);
procedure NewDemand(_ServiceNo : integer);

implementation

uses Data0, IUtils, EditDemand0;

{$R *.dfm}
procedure NewDemand(_ServiceNo : integer);
begin
  fmDemand := TfmDemand.Create(Application);
  try
    fmDemand.ServiceNo := _ServiceNo;
    if fmDemand.ServiceNo = 5 then fmDemand.Caption := 'Внутреннее перемещение';
    fmDemand.SortOnColumn(-1);
    fmDemand.acInsert.Execute;
  finally
    fmDemand.Free;
  end;
end;

procedure ListDemand(_ServiceNo : integer;rSelectDemand:TRSelectDemand);
begin
  fmDemand := TfmDemand.Create(Application);
  try
    with fmDemand do
    begin
      ServiceNo := _ServiceNo;
      if ServiceNo = 5 then Caption := 'Внутренние перемещения';
      SelectDemand := rSelectDemand;
      SortOnColumn(-1);
      ShowModal;
    end;
  finally
    fmDemand.Free;
  end;
end;
procedure TfmDemand.SortOnColumn(ColumnNo: integer);
begin
  spSelectListDemand.Close;
  spSelectListDemand.ParamByName('@Where').AsString := 'IsNull(ServiceNo,3)='+IntToStr(ServiceNo);
  if SelectDemand.DateBegin <> 0 then
   begin
    spSelectListDemand.ParamByName('@Where').AsString := spSelectListDemand.ParamByName('@Where').AsString +
     ' AND DemandM.DateNakl >= @DateBegin AND DemandM.DateNakl <= @DateEnd ';
    spSelectListDemand.ParamByName('@DateBegin').AsDate := SelectDemand.DateBegin;
    spSelectListDemand.ParamByName('@DateEnd').AsDate := SelectDemand.DateEnd;
   end;
  if SelectDemand.OKPO <> '-1' then
   begin
    spSelectListDemand.ParamByName('@Where').AsString := spSelectListDemand.ParamByName('@Where').AsString +
     ' AND DemandM.OKPO = '''+SelectDemand.OKPO+'''';
   end;
  if SelectDemand.Points <> '' then
   begin
    spSelectListDemand.ParamByName('@Where').AsString := spSelectListDemand.ParamByName('@Where').AsString +
     ' AND EXISTS (Select * FROM DemandR WHERE DemandR.NaklNo = DemandM.NaklNo  AND DemandR.PointNo IN '+SelectDemand.Points+')';
   end;
   SetSortingInDBGridEhSP(spSelectListDemand, DBGridEh1, ColumnNo,'NaklNo', spSelectListDemandNaklNo.AsInteger);
end;

procedure TfmDemand.DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEh);
begin
 SortOnColumn(ACol);
end;

procedure TfmDemand.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
 SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmDemand.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmDemand.acEditExecute(Sender: TObject);
begin
 EditDemand;
end;

procedure TfmDemand.spSelectListDemandNewRecord(DataSet: TDataSet);
begin
   spSelectListDemandNom.AsInteger := AutoIncrement(dmDataModule.quWork,'Nom','DemandM');
   spSelectListDemandUserNo.AsInteger := data0.UserNo;
   spSelectListDemandDelayDay.AsInteger := 0;
   spSelectListDemandServiceNo.AsInteger := ServiceNo;
   spSelectListDemandDateNakl.AsDateTime := GetDateFromSQL;
   spSelectListDemandDateForPlan.AsDateTime := GetDateFromSQL;
   spSelectListDemandDateInsert.AsDateTime := GetDateTimeFromSQL;
   spSelectListDemandLocked.AsBoolean := False;
end;

procedure TfmDemand.spSelectListDemandBeforePost(DataSet: TDataSet);
begin
 if spSelectListDemand.State = dsInsert then
    begin
       dmDataModule.quWork.SQL.Clear;
       dmDataModule.quWork.Close;
       dmDataModule.quWork.SQL.Add('select isnull(max(NaklNo),0) NaklNo from DemandM ');
       dmDataModule.quWork.Open;
        quPointList.Close;
        spSelectListDemandNaklNo.AsInteger := dmDataModule.quWork.FieldByName('NaklNo').AsInteger + 1;
       dmDataModule.quWork.Close;
       dmDataModule.quWork.SQL.Clear;
        upSelectListDemand.Apply(ukInsert);
    end
     else upSelectListDemand.Apply(ukModify);
end;

procedure TfmDemand.spSelectListDemandBeforeDelete(DataSet: TDataSet);
begin
 upSelectListDemand.Apply(ukDelete);
end;

procedure TfmDemand.acDeleteExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
    spSelectListDemand.Delete;
    SortOnColumn(-1);
  end;
end;

procedure TfmDemand.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmDemand.acInsertExecute(Sender: TObject);
begin
  spSelectListDemand.Append;
  EditDemand;
end;

procedure TfmDemand.acPrintExecute(Sender: TObject);
begin
 PrintDemand;
end;

procedure TfmDemand.spSelectListDemandContractNoChange(Sender: TField);
begin
 quGetDefDelayDay.Close;
 quGetDefDelayDay.ParamByName('ContractNo').AsInteger := spSelectListDemandContractNo.AsInteger;
 quGetDefDelayDay.Open;
 if quGetDefDelayDay.RecordCount > 0 then
   spSelectListDemandDelayDay.AsInteger := quGetDefDelayDayDelayDay.AsInteger;
 quGetDefDelayDay.Close;
end;



end.
