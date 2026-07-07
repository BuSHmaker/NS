unit contracts0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, DBTables, ActnList, Grids, DBGridEh, Menus,
  ToolWin;

type
  TfmContracts = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    DBGridEh1: TDBGridEh;
    acExit: TAction;
    acInsert: TAction;
    acDelete: TAction;
    acUpdate: TAction;
    dsSelectContracts: TDataSource;
    spSelectContracts: TStoredProc;
    ToolButton1: TToolButton;
    spSelectContractsPointNo: TSmallintField;
    spSelectContractsOKPO: TStringField;
    spSelectContractsName: TStringField;
    spSelectContractsNameLong: TStringField;
    spSelectContractsContractNo: TSmallintField;
    spSelectContractsNomContract: TStringField;
    spSelectContractsDateContract: TDateTimeField;
    spSelectContractsDateEndContract: TDateTimeField;
    spSelectContractsNameContract: TStringField;
    upContracts: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N7: TMenuItem;
    spSelectContractsDelayDay: TSmallintField;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure spSelectContractsBeforePost(DataSet: TDataSet);
    procedure spSelectContractsBeforeDelete(DataSet: TDataSet);
    procedure acInsertExecute(Sender: TObject);
    procedure acUpdateExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
  private
    SearchString: string;
    procedure SortOnColumn(ColumnNo: integer);
    { Private declarations }
  public

    { Public declarations }
  end;

var
  fmContracts: TfmContracts;

procedure Contracts;

implementation

uses Data0, EditContractAppendix0;

{$R *.dfm}
procedure Contracts;
begin
 fmContracts := TfmContracts.Create(Application);
 try
  with  fmContracts do
   begin
     spSelectContracts.ParamByName('@Tips').AsString :='(1)';
     spSelectContracts.ParamByName('@Points').AsString :='';
     spSelectContracts.ParamByName('@Order').AsString :='';
     spSelectContracts.ParamByName('@Where').AsString :='0=0';
     spSelectContracts.Open;
     ShowModal;
   end;
 finally
   fmContracts.Free;
 end;
end;
procedure TfmContracts.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmContracts.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmContracts.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
  var Found : Boolean;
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

procedure TfmContracts.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 SortOnColumn(ACol);
end;

procedure TfmContracts.SortOnColumn(ColumnNo: integer);
var ContractNo: integer;
   AddString : string;
begin
ContractNo := spSelectContractsContractNo.AsInteger;
if ColumnNo <> -1 then
 begin
  case DBGridEh1.Columns[ColumnNo].Title.SortMarker of
   smNoneEh : AddString := '';
   smDownEh : AddString := '';
   smUpEh   : AddString := ' DESC ';
  end;
  if spSelectContracts.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spSelectContracts.Close;
        spSelectContracts.ParamByName('@Order').AsString := spSelectContracts.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin + AddString;
       spSelectContracts.Open;
      spSelectContracts.Locate('ContractNo', ContractNo, []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spSelectContracts.Close;
    spSelectContracts.Open;
    spSelectContracts.Locate('ContractNo', ContractNo, []);
 end;
end;

procedure TfmContracts.spSelectContractsBeforePost(DataSet: TDataSet);
begin
 if spSelectContracts.State = dsInsert then
     begin
       dmDataModule.quWork.SQL.Clear;
       dmDataModule.quWork.Close;
        dmDataModule.quWork.SQL.Add('select isnull(max(ContractNo),0) ContractNo from Contracts ');
       dmDataModule.quWork.Open;
       spSelectContractsContractNo.AsInteger := dmDataModule.quWork.FieldByName('ContractNo').AsInteger+1;
       dmDataModule.quWork.Close;
       dmDataModule.quWork.SQL.Clear;
       upContracts.Apply(ukInsert);
     end
     else upContracts.Apply(ukModify);
end;

procedure TfmContracts.spSelectContractsBeforeDelete(DataSet: TDataSet);
begin
  upContracts.Apply(ukDelete);
end;

procedure TfmContracts.acInsertExecute(Sender: TObject);
begin
  spSelectContracts.Insert;
  EditContractAppendix;
  SortOnColumn(-1);
end;

procedure TfmContracts.acUpdateExecute(Sender: TObject);
begin
  EditContractAppendix;
  SortOnColumn(-1);
end;

procedure TfmContracts.acDeleteExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
    spSelectContracts.Delete;
    SortOnColumn(-1);
  end;
end;

end.
