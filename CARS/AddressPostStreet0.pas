unit AddressPostStreet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, DB, DBTables, RxQuery, Grids, DBGridEh, ComCtrls,
  ToolWin, StdCtrls, CheckLst, Mask, ToolEdit, IUtils, DBCtrls, IniFiles;

type
  TfmAddressPostStreet = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    acExit: TAction;
    acRefresh: TAction;
    acChoice: TAction;
    cbePoint: TComboEdit;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    clbPoint: TCheckListBox;
    ToolButton3: TToolButton;
    spShowAddressPostStreet: TStoredProc;
    spShowAddressPostStreetPointNo: TSmallintField;
    spShowAddressPostStreetPostNo: TSmallintField;
    spShowAddressPostStreetAddressNo: TSmallintField;
    spShowAddressPostStreetName: TStringField;
    spShowAddressPostStreetAddress: TStringField;
    spShowAddressPostStreetSTRNAME: TStringField;
    spShowAddressPostStreetBUILDNAME: TStringField;
    dsShowAddressPostStreet: TDataSource;
    spShowAddressPostStreetPointName: TStringField;
    UpdateSQL1: TUpdateSQL;
    quStreets: TQuery;
    quBuilds: TQuery;
    quBuildsStreetID: TStringField;
    quBuildsBuildID: TStringField;
    quBuildsBuildName: TStringField;
    quStreetsStreetID: TStringField;
    quStreetsStrName: TStringField;
    dsStreets: TDataSource;
    dsBuilds: TDataSource;
    spShowAddressPostStreetStreetID: TStringField;
    spShowAddressPostStreetBuildID: TStringField;
    deAdress: TDBText;
    quStreetsTip: TSmallintField;
    spShowAddressPostStreetTip: TSmallintField;
    acDelete: TAction;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure spShowAddressPostStreetBeforePost(DataSet: TDataSet);
    procedure acChoiceExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SortOnColumn(ColumnNo : integer);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure spShowAddressPostStreetBeforeDelete(DataSet: TDataSet);
    procedure acDeleteExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    SearchString : string;
    clTocbePoint  : TCheckListToComboEdit;
  end;

var
  fmAddressPostStreet: TfmAddressPostStreet;

procedure AddressPostStreet;
implementation

uses Data0, ChoiceAddress0;

{$R *.dfm}
procedure AddressPostStreet;
begin
 fmAddressPostStreet := TfmAddressPostStreet.Create(Application);

 try
 with  fmAddressPostStreet do
  begin
   clTocbePoint  := TCheckListToComboEdit.Create(cbePoint,clbPoint, fmAddressPostStreet,
                   225,dmDataModule.quPoints,'PointNo','PointName');
   quStreets.Open;
  end;
   fmAddressPostStreet.ShowModal;
 finally
   fmAddressPostStreet.Free;
 end;
end;
procedure TfmAddressPostStreet.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmAddressPostStreet.acRefreshExecute(Sender: TObject);
begin
  spShowAddressPostStreet.Close;
  spShowAddressPostStreet.ParamByName('@Points').AsString := clTocbePoint.Value;
  spShowAddressPostStreet.ParamByName('@Order').AsString := ' PointName, Name, Address ';
  spShowAddressPostStreet.Open;
end;

procedure TfmAddressPostStreet.spShowAddressPostStreetBeforePost(
  DataSet: TDataSet);
begin
if spShowAddressPostStreet.State=dsEdit then UpdateSQL1.Apply(ukModify);
if spShowAddressPostStreet.State=dsInsert then UpdateSQL1.Apply(ukInsert);
end;

procedure TfmAddressPostStreet.acChoiceExecute(Sender: TObject);
begin
  deAdress.Visible := True;
  ChoiceAddress;
  deAdress.Visible := False;
end;

procedure TfmAddressPostStreet.FormShow(Sender: TObject);
Var ini:TIniFile;
begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  try
   spShowAddressPostStreet.Close;
   spShowAddressPostStreet.ParamByName('@Points').AsString := Ini.ReadString('Options','PointNo','(1)');
   spShowAddressPostStreet.ParamByName('@Order').AsString := ' PointName, Name, Address ';
   spShowAddressPostStreet.Open;
  finally
   Ini.Free;
  end;
end;

procedure TfmAddressPostStreet.SortOnColumn(ColumnNo: integer);
var PointNo,  PostNo, AddressNo : integer;
begin
PointNo   := spShowAddressPostStreetPointNo.asinteger;
PostNo    := spShowAddressPostStreetPostNo.asinteger;
AddressNo := spShowAddressPostStreetAddressNo.asinteger;
if ColumnNo <> -1 then
 begin
  if spShowAddressPostStreet.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
     Screen.Cursor:=crHourGlass;
      spShowAddressPostStreet.Close;
       spShowAddressPostStreet.ParamByName('@Order').AsString := spShowAddressPostStreet.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
      spShowAddressPostStreet.Open;
      spShowAddressPostStreet.Locate('PointNo; PostNo; AddressNo', VarArrayOf([PointNo, PostNo, AddressNo]), []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spShowAddressPostStreet.Close;
    spShowAddressPostStreet.Open;
    spShowAddressPostStreet.Locate('PointNo; PostNo; AddressNo', VarArrayOf([PointNo, PostNo, AddressNo]), []);
 end;

end;

procedure TfmAddressPostStreet.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SortOnColumn(ACol);
end;

procedure TfmAddressPostStreet.spShowAddressPostStreetBeforeDelete(
  DataSet: TDataSet);
begin
  UpdateSQL1.Apply(ukDelete);
end;

procedure TfmAddressPostStreet.acDeleteExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы хотите удалить привязку улицы? ','Удаление',MB_YESNO)=ID_YES then
  begin
    spShowAddressPostStreet.Delete;
    SortOnColumn(-1);
  end;
end;

procedure TfmAddressPostStreet.DBGridEh1KeyPress(Sender: TObject;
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

procedure TfmAddressPostStreet.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

end.
