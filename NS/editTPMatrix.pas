unit EditTPMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, ExtCtrls,
  ToolEdit, CurrEdit, RXDBCtrl, Grids, DBGridEh, Menus, ActnList, ComCtrls,
  ToolWin;

type
  TfmEditTPMatrix = class(TForm)
    Panel1: TPanel;
    Label7: TLabel;
    Label1: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    RxDBLookupCombo4: TRxDBLookupCombo;
    Label8: TLabel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    DBLookupComboBox1: TDBLookupComboBox;
    acPrint: TAction;
    N6: TMenuItem;
    ToolButton5: TToolButton;
    procedure aAddExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function GetListTovarInMatrix:string;
    procedure aEditExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acPrintExecute(Sender: TObject);
  private
     SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTPMatrix: TfmEditTPMatrix;
   procedure EnterEditTPMatrix;

implementation
 uses  data_ptp,data_tp, iutils,Tovar0,EnterNumber,dataPrint,data;
{$R *.dfm}
procedure EnterEditTPMatrix;
begin
 fmEditTPMatrix:= TfmEditTPMatrix.Create(Application);
 if not (DataProject_ptp.quTPMatrix.State in [dsInsert]) then
   begin
     DataProject_ptp.quTPMatrixDetail.MacroByName('_Where').AsString := ' md.TPMatrixNo = '+DataProject_ptp.quTPMatrixTPMatrixNo.AsString;
     DataProject_ptp.quTPMatrixDetail.Close;
     DataProject_ptp.quTPMatrixDetail.Open;
   end;

 try
   PostWithMessage(DataProject_ptp.quTPMatrix,fmEditTPMatrix.ShowModal=mrOk);
 finally
   DataProject_ptp.quTPMatrixDetail.Close;
   fmEditTPMatrix.Free;
 end;

end;
procedure TfmEditTPMatrix.aAddExecute(Sender: TObject);
var ListTovar : TList;
    Tovar : TTovar;
    i : integer;
    STovarNo : string;
    PlanCount : double;

begin

  if not PostWithMessageExepted(DataProject_ptp.quTPMatrix) then
  begin
  ListTovar := TovarMultiSelect(GetListTovarInMatrix);

  if ListTovar.Count > 0 then
  begin
   PlanCount := EnterNumberValue('Введите планируемое количество',100.0);
   if PlanCount <> -1 then
     begin
       DataProject_ptp.quTPMatrixDetail.Close;
       DataProject_ptp.quTPMatrixDetail.MacroByName('_Where').AsString := ' md.TPMatrixNo = '+DataProject_ptp.quTPMatrixTPMatrixNo.AsString;
       DataProject_ptp.quTPMatrixDetail.Open;
      STovarNo := '';
      for i:=0 to ListTovar.Count-1 do
        begin
          Tovar := ListTovar[i];
          DataProject_ptp.quTPMatrixDetail.Append;
          DataProject_ptp.quTPMatrixDetailTPMatrixNo.AsInteger := DataProject_ptp.quTPMatrixTPMatrixNo.AsInteger;
          DataProject_ptp.quTPMatrixDetailTovarNo.AsInteger := Tovar.TovarNo;
          DataProject_ptp.quTPMatrixDetailPlanCount.AsFloat :=PlanCount;
          PostWithMessage(DataProject_ptp.quTPMatrixDetail);
        end;
        DataProject_ptp.quTPMatrixDetail.Close;
        DataProject_ptp.quTPMatrixDetail.Open;
     end;
  end;
  end;
end;

procedure TfmEditTPMatrix.aExitExecute(Sender: TObject);
begin

Close;
end;

procedure TfmEditTPMatrix.aDelExecute(Sender: TObject);
begin
DeleteWithMessage('товар из матрицы',DataProject_ptp.quTPMatrixDetail);
end;

procedure TfmEditTPMatrix.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if (DataProject_ptp.quTPMatrix.State in [dsInsert,dsEdit]) or (DataProject_ptp.quTPMatrixDetail.State in [dsInsert,dsEdit]) then
  if (Application.MessageBox('Сохранить изменения?','Выход с сохранением',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
   begin
    if DataProject_ptp.quTPMatrix.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPMatrix);
    if DataProject_ptp.quTPMatrixDetail.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPMatrixDetail);
   end
   else
   begin
    if DataProject_ptp.quTPMatrix.State in [dsInsert,dsEdit] then DataProject_ptp.quTPMatrix.Cancel;
    if DataProject_ptp.quTPMatrixDetail.State in [dsInsert,dsEdit] then DataProject_ptp.quTPMatrixDetail.Cancel;
   end;
end;

function TfmEditTPMatrix.GetListTovarInMatrix: string;
var TovarList : string;
begin
  TovarList := '';
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select TovarNo from TPMatrixDetail where TPMatrixNo = '+quTPMatrixTPMatrixNo.AsString);
     quWork.Open;
     quWork.First;
     while not quWork.Eof do
       begin
         TovarList := TovarList + quWork.FieldByName('TovarNo').AsString + ',';
         quWork.Next;
       end;
     quWork.Close;
     if TovarList <> '' then TovarList := Copy(TovarList,1, Length(TovarList)-1);
  end;
  Result := TovarList;
end;

procedure TfmEditTPMatrix.aEditExecute(Sender: TObject);
var RetTovar:TRetTovar;
    PlanCount : double;
    Number : Integer;
begin
  if DBGridEh1.Focused then
  if DataProject_ptp.quTPMatrixDetail.RecordCount > 0 then
  begin
   RetTovar:= Tovar(True,GetListTovarInMatrix,DataProject_ptp.quTPMatrixDetailTovarNo.AsInteger );
   if RetTovar.TovarNo > 0 then
   begin
    PlanCount := EnterNumberValue('Введите планируемое количество',DataProject_ptp.quTPMatrixDetailPlanCount.AsFloat);
    if PlanCount <> -1 then
     begin
      if not PostWithMessageExepted(DataProject_ptp.quTPMatrix) then
      begin
      if not (DataProject_ptp.quTPMatrixDetail.State  in [dsInsert,dsEdit]) then  DataProject_ptp.quTPMatrixDetail.Edit;
      DataProject_ptp.quTPMatrixDetailTovarNo.AsInteger := RetTovar.TovarNo;
      DataProject_ptp.quTPMatrixDetailPlanCount.AsFloat :=PlanCount;
      PostWithMessage(DataProject_ptp.quTPMatrixDetail);
      Number := DataProject_ptp.quTPMatrixDetailNumber.AsInteger;
      DataProject_ptp.quTPMatrixDetail.Close;
      DataProject_ptp.quTPMatrixDetail.Open;
      DataProject_ptp.quTPMatrixDetail.Locate('Number', Number,[]);
      end;
     end;
   end;
  end;
end;

procedure TfmEditTPMatrix.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmEditTPMatrix.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
if DBGridEh1.Col in  [2,3] then
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEditTPMatrix.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject_ptp.quTPMatrixDetail, DBGridEh1, ACol, 'Number', DataProject_ptp.quTPMatrixDetailNumber.AsInteger);
end;

procedure TfmEditTPMatrix.acPrintExecute(Sender: TObject);
var RepTitle:string;
begin
 with dmPrint do
  begin
   RepTitle:= 'Матрица планов за '+DBLookupComboBox1.Text+' '+RxDBCalcEdit1.DisplayText+' г. для категории точек "'+RxDBLookupCombo4.DisplayValue+'"';
   frxDBData1.DataSet := DataProject_ptp.quTPMatrixDetail;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'PlanForCategoryTT.fr3');
   frxReport1.Variables.Clear;
   frxReport1.Script.Variables['RepTitle']:= RepTitle;
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;

end;

end.
