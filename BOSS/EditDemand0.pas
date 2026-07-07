unit EditDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  RxDBComb, DB, DBTables, ToolEdit, RXDBCtrl, Mask, DBCtrls, RxQuery,
  Grids, DBGridEh, CurrEdit, frxClass, frxDBSet;

  CONST
   FileterPointDef = 'ForDemand = 1';
type
  TRPointItog = record
           Pak    : double;
           Weight : double;
           Summa  : double;
           Volume : double;
           Palet  : double;

   end;
  TfmEditDemand = class(TForm)
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    Panel2: TPanel;
    Panel3: TPanel;
    ToolButton4: TToolButton;
    acExit: TAction;
    acAddDemandR: TAction;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    deNom: TDBEdit;
    dePost: TDBEdit;
    deDateNakl: TDBDateEdit;
    Label4: TLabel;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsNameContract: TStringField;
    quContractsFullNameContract: TStringField;
    cbContract: TRxDBComboBox;
    Label11: TLabel;
    deSpravka: TDBEdit;
    Label5: TLabel;
    DBGridEh1: TDBGridEh;
    quDemandR: TRxQuery;
    dsDemandR: TDataSource;
    quDemandRNaklNo: TIntegerField;
    quDemandRPointNo: TSmallintField;
    quDemandRDateTimeBegin: TDateTimeField;
    quDemandRDateTimeEnd: TDateTimeField;
    quDemandRDateTimeFact: TDateTimeField;
    quDemandRNaklPNo: TIntegerField;
    quDemandRSumma: TBCDField;
    quDemandRSaved: TBooleanField;
    quDemandRPointName: TStringField;
    upDemandR: TUpdateSQL;
    PopupMenuR: TPopupMenu;
    N1: TMenuItem;
    acDelDemandR: TAction;
    N4: TMenuItem;
    DBGridEh2: TDBGridEh;
    spSelectDemandTovar: TStoredProc;
    spSelectDemandTovarNaklNo: TIntegerField;
    spSelectDemandTovarPrihNo: TSmallintField;
    spSelectDemandTovarPointNo: TSmallintField;
    spSelectDemandTovarBarCode: TStringField;
    spSelectDemandTovarNameTovar: TStringField;
    spSelectDemandTovarCompanyName: TStringField;
    spSelectDemandTovarPrice: TBCDField;
    spSelectDemandTovarKol: TBCDField;
    spSelectDemandTovarEdIzm: TStringField;
    spSelectDemandTovarKolPerPak: TSmallintField;
    dsSelectDemandTovar: TDataSource;
    spSelectDemandTovarSumma: TCurrencyField;
    upSelectDemandTovar: TUpdateSQL;
    PopupMenuD: TPopupMenu;
    acAddDemandD: TAction;
    acDelDemandD: TAction;
    N5: TMenuItem;
    quGetSumDamandR: TQuery;
    quGetSumDamandRSumma: TBCDField;
    Panel4: TPanel;
    DBText1: TDBText;
    Label6: TLabel;
    N6: TMenuItem;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    acExitNoSave: TAction;
    spSelectDemandTovarWeight: TBCDField;
    spSelectDemandTovarZakazWeight: TCurrencyField;
    spSelectDemandTovarZakazPak: TCurrencyField;
    acSaveToFilials: TAction;
    acSaveToFilials1: TMenuItem;
    deDateForPlan: TDBDateEdit;
    Label7: TLabel;
    quDemandROrderNo: TSmallintField;
    quDemandRSenderGrantee: TStringField;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    acPrint: TAction;
    ToolButton10: TToolButton;
    RxDBCalcEdit1: TRxDBCalcEdit;
    ToolButton11: TToolButton;
    Label10: TLabel;
    ToolButton1: TToolButton;
    ControlBar1: TControlBar;
    StatusBar1: TStatusBar;
    gbPlan: TGroupBox;
    spGetPlanDemand: TStoredProc;
    DBEdit1: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    dsGetPlanDemand: TDataSource;
    DBEdit2: TDBEdit;
    Label12: TLabel;
    DBEdit3: TDBEdit;
    acPlan: TAction;
    ToolButton2: TToolButton;
    spGetPlanDemandSumPlan: TBCDField;
    spGetPlanDemandSumPrih: TBCDField;
    spGetPlanDemandSumNotPrih: TBCDField;
    spGetPlanDemandPercentPlanAfter: TBCDField;
    spGetPlanDemandPercentPlanBefore: TBCDField;
    Label13: TLabel;
    DBEdit4: TDBEdit;
    spSelectNaklPForDemand: TStoredProc;
    spSelectNaklPForDemandPointNo: TSmallintField;
    spSelectNaklPForDemandNaklPNo: TIntegerField;
    spSelectNaklPForDemandNom: TIntegerField;
    spSelectNaklPForDemandDateNakl: TDateTimeField;
    spSelectNaklPForDemandSumma: TBCDField;
    spSelectNaklPForDemandDateInsert: TDateTimeField;
    spSelectNaklPForDemandDateTimeFact: TDateTimeField;
    spSelectNaklPForDemandUserName: TStringField;
    quDemandRlcNaklPNo: TIntegerField;
    quDemandRlcNom: TIntegerField;
    quDemandRlcDateNakl: TDateField;
    quDemandRlcSumma: TCurrencyField;
    quDemandRlcDateInsert: TDateTimeField;
    quDemandRlcDateTimeFact: TDateTimeField;
    quDemandRlcUserName: TStringField;
    acRefreshDemandR: TAction;
    N2: TMenuItem;
    spSelectDemandTovarPointName: TStringField;
    quContractsDelayDay: TSmallintField;
    frxReport1: TfrxReport;
    spSelectDemandTovarSummaWithOutNDS: TCurrencyField;
    spSelectDemandTovarVolume: TFloatField;
    spSelectDemandTovarZakazVolume: TFloatField;
    spSelectDemandTovarZakazPalet: TCurrencyField;
    spSelectDemandTovarKolPakOnTray: TSmallintField;
    procedure acExitExecute(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure dePostDblClick(Sender: TObject);
    procedure dePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dePostEnter(Sender: TObject);
    procedure quDemandRNewRecord(DataSet: TDataSet);
    procedure quDemandRBeforePost(DataSet: TDataSet);
    procedure quDemandRBeforeDelete(DataSet: TDataSet);
    procedure acAddDemandRExecute(Sender: TObject);
    procedure acDelDemandRExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure spSelectDemandTovarCalcFields(DataSet: TDataSet);
    procedure acAddDemandDExecute(Sender: TObject);
    procedure spSelectDemandTovarBeforePost(DataSet: TDataSet);
    procedure spSelectDemandTovarBeforeDelete(DataSet: TDataSet);
    procedure spSelectDemandTovarFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure SaveSumDemandR(PointNo : Integer);
    procedure dsDemandRDataChange(Sender: TObject; Field: TField);
    procedure quDemandRAfterOpen(DataSet: TDataSet);
    procedure acDelDemandDExecute(Sender: TObject);
    procedure acExitNoSaveExecute(Sender: TObject);
    procedure acSaveToFilialsExecute(Sender: TObject);
    procedure deDateNaklExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure spSelectDemandTovarAfterPost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrintExecute(Sender: TObject);
    procedure acPlanExecute(Sender: TObject);
    procedure acRefreshDemandRExecute(Sender: TObject);
    procedure DBGridEh2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh2TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);

  private
    { Private declarations }
    Saving : Boolean;
    function GetFilterForPoints : string;
    procedure InsertDemandR(sPoints : string);
  public
    function  ReadPointItog(PointNo: integer) : TRPointItog;
    procedure ReadAndShowAllItog;
    procedure ReadContracts;
    function  GetPoints:string;
    procedure ChangePost;
    procedure SortOnColumn(ColumnNo: integer);
    procedure SortOnColumnTovar(ColumnNo: integer);
    procedure ReadDemandTables;
    procedure RefreshPointsList;
    procedure ReOpenNaklPForDemand;

    { Public declarations }
  end;

var
  fmEditDemand: TfmEditDemand;
procedure EditDemand;
procedure PrintDemand;
implementation

uses Data0, Demand0, SelectPost1, SelectPoints0, IUtils,
  OstatokAndSaleForDemand0, SaveToFilial0, FromPointToPoint0;

{$R *.dfm}
procedure EditDemand;
begin
   fmEditDemand:= TfmEditDemand.Create(Application);
   try
     with fmEditDemand do
     begin
       ReOpenNaklPForDemand;
       if fmDemand.ServiceNo = 5 then
           begin
             Caption := 'Внутреннее перемещение';
             DBGridEh1.Columns[1].Visible := True;
             DBGridEh1.FooterRowCount := 0;
             DBGridEh2.Columns[5].ReadOnly := True;
             DBGridEh2.Columns[6].ReadOnly := True;
           end;
       ReadContracts;
       ReadDemandTables;
     end;
      if fmEditDemand.ShowModal = mrOk then
        begin
          if not fmDemand.spSelectListDemandOKPO.IsNull then
           begin
           if fmDemand.spSelectListDemand.State IN [dsInsert, dsEdit]
              then fmDemand.spSelectListDemand.Post;
           end
           else
           if fmDemand.spSelectListDemand.State IN [dsInsert, dsEdit]
             then fmDemand.spSelectListDemand.Cancel;
        end
        else
           if fmDemand.spSelectListDemand.State IN [dsInsert, dsEdit]
             then fmDemand.spSelectListDemand.Cancel;
   finally
     fmEditDemand.Free;
   end;
end;
procedure PrintDemand;
begin
   fmEditDemand:= TfmEditDemand.Create(Application);
   try
     with fmEditDemand do
     begin
      // ReadContracts;
       ReadDemandTables;
       acPrint.Execute;
     end;
   finally
     fmEditDemand.Free;
   end;
end;

procedure TfmEditDemand.acExitExecute(Sender: TObject);
begin
 ModalResult := mrOk;
end;

procedure TfmEditDemand.ChangePost;
var RecPost : TRecPost;
begin
 if fmDemand.ServiceNo <> 5 then
    begin
     RecPost := SelectPostWithOKPO('(1)');
     if RecPost.OKPO = '-1' then Exit;
    end
    else
    begin
     RecPost.OKPO := dmDataModule.FirmOKPO;
     RecPost.Name := GetFirmName;
    end;
 if not (fmDemand.spSelectListDemand.State in [dsInsert, dsEdit]) then
 fmDemand.spSelectListDemand.Edit;
 fmDemand.spSelectListDemandName.AsString := RecPost.Name;
 fmDemand.spSelectListDemandOKPO.AsString := RecPost.OKPO;
 ReadContracts;
end;

procedure TfmEditDemand.ReadContracts;
var ContractIndex, i  : integer;
begin
   quContracts.Close;
    quContracts.ParamByName('OKPO').AsString:=fmDemand.spSelectListDemandOKPO.AsString;
   quContracts.Open;
   cbContract.Items.Clear;
   cbContract.Values.Clear;
   i:= 0;
   ContractIndex := 0;
   while not quContracts.Eof do
    begin
     cbContract.Items.Add(quContractsFullNameContract.AsString);
     cbContract.Values.Add(quContractsContractNo.AsString);
     if fmDemand.spSelectListDemandContractNo.AsInteger = quContractsContractNo.AsInteger then ContractIndex := i;
     quContracts.Next;
     i:=i+1;
    end;
   if cbContract.Items.Count > 0 then
     begin
      cbContract.ItemIndex := ContractIndex;
      if fmDemand.spSelectListDemand.State = dsInsert
         then fmDemand.spSelectListDemandContractNo.AsInteger := StrToInt(cbContract.Values[0]);
     end;
   quContracts.Close;
end;

procedure TfmEditDemand.Panel1Exit(Sender: TObject);
begin
 if fmDemand.spSelectListDemandOKPO.IsNull then
  begin
   fmEditDemand.ActiveControl:=dePost;
   SysUtils.Beep;
   exit;
  end;
  if fmDemand.spSelectListDemand.State = dsInsert then fmDemand.spSelectListDemand.Post;
  ReadDemandTables;
end;

procedure TfmEditDemand.dePostDblClick(Sender: TObject);
begin
  ChangePost;
end;

procedure TfmEditDemand.dePostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then  ChangePost;
end;

procedure TfmEditDemand.dePostEnter(Sender: TObject);
begin
 if fmDemand.spSelectListDemandOKPO.IsNull then ChangePost;
end;

procedure TfmEditDemand.quDemandRNewRecord(DataSet: TDataSet);
begin
   quDemandRSaved.AsBoolean := False;
end;

procedure TfmEditDemand.quDemandRBeforePost(DataSet: TDataSet);
begin
   if quDemandR.State = dsInsert then
    begin
      quDemandROrderNo.AsInteger := AutoIncrement(dmDataModule.quWork, 'OrderNo','DemandR','NaklNo',fmDemand.spSelectListDemandNaklNo.AsInteger);
      quDemandRNaklNo.AsInteger  := fmDemand.spSelectListDemandNaklNo.AsInteger;
      upDemandR.Apply(ukInsert);
    end
     else upDemandR.Apply(ukModify);
end;

procedure TfmEditDemand.quDemandRBeforeDelete(DataSet: TDataSet);
begin
  upDemandR.Apply(ukDelete);
end;

procedure TfmEditDemand.acAddDemandRExecute(Sender: TObject);
var Points  : string;
    FromPointNo, ToPointNo : integer;
    CurFiltered : boolean;
begin
 if fmDemand.ServiceNo = 3 then
   begin
     Points := SelectPointsWithFilter(GetFilterForPoints);
     if Points = '' then Exit;
   end
   else
    begin
     FromPointNo := 1;
     ToPointNo   := 1;
     CurFiltered := spSelectDemandTovar.Filtered;
     spSelectDemandTovar.Filtered := False;
     spSelectDemandTovar.First;
     if spSelectDemandTovar.RecordCount > 0 then
      begin
        ShowMessage('Изменить адресатов перемещение с набранным товаром нельзя!');
        spSelectDemandTovar.Filtered := CurFiltered;
        Exit;
      end else spSelectDemandTovar.Filtered := CurFiltered;
     if quDemandR.RecordCount > 0  then
       begin
        if quDemandR.Locate('OrderNo',1,[]) then FromPointNo := quDemandRPointNo.AsInteger;
        if quDemandR.Locate('OrderNo',2,[]) then ToPointNo := quDemandRPointNo.AsInteger;
       end;
     FromPointToPoint(FromPointNo, ToPointNo);
    end;

 if fmDemand.spSelectListDemand.State in [dsInsert, dsEdit] then fmDemand.spSelectListDemand.Post;
 try
 if fmDemand.ServiceNo = 3 then
   begin
    InsertDemandR(Points);
   end
   else
     if quDemandR.RecordCount = 0  then
       begin
         InsertDemandR('('+IntToStr(FromPointNo)+')');
         InsertDemandR('('+IntToStr(ToPointNo)+')');
       end
       else
       begin
         while not quDemandR.Eof do quDemandR.Delete;
         InsertDemandR('('+IntToStr(FromPointNo)+')');
         InsertDemandR('('+IntToStr(ToPointNo)+')');
       end;
  RefreshPointsList;

 finally
  quDemandR.Close;
  quDemandR.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quDemandR.Open;
 end;
end;

procedure TfmEditDemand.acDelDemandRExecute(Sender: TObject);
begin
 if (not quDemandR.IsEmpty) Then
  if Application.MessageBox('Вы уверены ?','Удаление филиала',MB_YESNO)=ID_YES then
   begin
     quDemandR.Delete;
     SortOnColumn(-1);
     RefreshPointsList;
     spSelectDemandTovar.Close;
     spSelectDemandTovar.Open;
   end;
end;

procedure TfmEditDemand.SortOnColumn(ColumnNo: integer);
begin
  SetSortingInDBGridEh(quDemandR,DBGridEh1, ColumnNo, 'PointNo', quDemandRPointNo.AsInteger );
end;

procedure TfmEditDemand.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SortOnColumn(ACol);
end;

procedure TfmEditDemand.spSelectDemandTovarCalcFields(DataSet: TDataSet);
begin
//  spSelectDemandTovarZakazPalet.AsCurrency :=0;
  spSelectDemandTovarSumma.AsCurrency := spSelectDemandTovarKol.AsCurrency * spSelectDemandTovarPrice.AsCurrency;
  spSelectDemandTovarSummaWithOutNDS.AsCurrency := spSelectDemandTovarKol.AsCurrency * spSelectDemandTovarPrice.AsCurrency/1.2;
  spSelectDemandTovarZakazWeight.AsCurrency := spSelectDemandTovarKol.AsCurrency * spSelectDemandTovarWeight.AsCurrency;
  if spSelectDemandTovarKolPerPak.AsCurrency <> 0     then
   begin
    spSelectDemandTovarZakazPak.AsCurrency := spSelectDemandTovarKol.AsCurrency / spSelectDemandTovarKolPerPak.AsCurrency;
    spSelectDemandTovarZakazVolume.AsFloat := spSelectDemandTovarKol.AsCurrency / spSelectDemandTovarKolPerPak.AsCurrency * spSelectDemandTovarVolume.AsFloat;
    if spSelectDemandTovarKolPakOnTray.AsCurrency <> 0 then
     spSelectDemandTovarZakazPalet.AsCurrency := spSelectDemandTovarKol.AsCurrency / spSelectDemandTovarKolPerPak.AsCurrency / spSelectDemandTovarKolPakOnTray.AsCurrency
    else
     spSelectDemandTovarZakazPalet.AsCurrency :=0;
   end
  else
   begin
    spSelectDemandTovarZakazPak.AsCurrency := 0;
    spSelectDemandTovarZakazVolume.AsFloat:= 0;
    spSelectDemandTovarZakazPalet.AsCurrency :=0;
   end
end;

procedure TfmEditDemand.ReadDemandTables;
begin
  quDemandR.Close;
  quDemandR.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quDemandR.Open;

  spSelectDemandTovar.Close;
  spSelectDemandTovar.ParamByName('@NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  spSelectDemandTovar.Open;
end;

procedure TfmEditDemand.SortOnColumnTovar(ColumnNo: integer);
begin
  SetSortingInDBGridEhSP(spSelectDemandTovar,DBGridEh2, ColumnNo, 'NaklNo;PointNo;PrihNo', VarArrayOf([spSelectDemandTovarNaklNo.AsInteger,spSelectDemandTovarPointNo.AsInteger,spSelectDemandTovarPrihNo.AsInteger]) );
end;

function TfmEditDemand.GetPoints: string;
var PointNo : integer;
begin
 quDemandR.DisableControls;
 PointNo := quDemandRPointNo.AsInteger;
 quDemandR.First;
 Result := '(';
 while not quDemandR.Eof do
   begin
     if Result <>  '(' then Result := Result+',';
     Result := Result + quDemandRPointNo.AsString;
     quDemandR.Next;
   end;
 if Result <>  '(' then Result := Result+')'
                   else Result := '';
 quDemandR.Locate('PointNo', PointNo, []);
 quDemandR.EnableControls;
end;

procedure TfmEditDemand.acAddDemandDExecute(Sender: TObject);
var Points : string;
begin
  spSelectDemandTovar.Filtered := False;
  Points := GetPoints;
  if Points = '' then Exit;
  OstatokAndSaleForDemand(Points, fmDemand.spSelectListDemandNaklNo.AsInteger);
  spSelectDemandTovar.Filtered := True;
  ReadAndShowAllItog;
end;

procedure TfmEditDemand.spSelectDemandTovarBeforePost(DataSet: TDataSet);
begin
 if spSelectDemandTovar.State = dsInsert  then
   begin
     spSelectDemandTovarNaklNo.AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
     with dmDataModule do
     begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('Select isnull(max(PrihNo),0) PrihNo from DemandD WHERE PointNo = :PointNo AND NaklNo = :NaklNo ');
        quWork.Prepare;
        quWork.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
        quWork.ParamByName('PointNo').AsInteger := spSelectDemandTovarPointNo.AsInteger;
        quWork.Open;
        spSelectDemandTovarPrihNo.AsInteger := quWork.FieldByName('PrihNo').AsInteger+1;
        quWork.Close;
     end;
     upSelectDemandTovar.Apply(ukInsert);
   end
   else
    begin
     Saving := True;
     upSelectDemandTovar.Apply(ukModify);
     Saving := False;
    end;
end;

procedure TfmEditDemand.spSelectDemandTovarBeforeDelete(DataSet: TDataSet);
begin
  upSelectDemandTovar.Apply(ukDelete);
end;

procedure TfmEditDemand.spSelectDemandTovarFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  if not Saving then
   Accept := (DataSet['PointNo']=quDemandRPointNo.AsInteger);
end;

procedure TfmEditDemand.dsDemandRDataChange(Sender: TObject;
  Field: TField);
begin
 if spSelectDemandTovar.Filtered then
   begin
     spSelectDemandTovar.Filtered := False;
     spSelectDemandTovar.Filtered := True;
   end;
end;

procedure TfmEditDemand.SaveSumDemandR(PointNo: Integer);
begin
  quGetSumDamandR.Close;
  quGetSumDamandR.ParamByName('PointNo').AsInteger := PointNo;
  quGetSumDamandR.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quGetSumDamandR.Open;
  if quDemandR.Locate('PointNo', PointNo, []) then
     begin
      quDemandR.Edit;
       quDemandRSumma.AsCurrency := quGetSumDamandRSumma.AsCurrency;
      quDemandR.Post;
     end;
  quGetSumDamandR.Close;
end;

procedure TfmEditDemand.quDemandRAfterOpen(DataSet: TDataSet);
begin
  spSelectDemandTovar.Filtered := True;
end;

procedure TfmEditDemand.acDelDemandDExecute(Sender: TObject);
begin
 if (not spSelectDemandTovar.IsEmpty) then
  if fmDemand.ServiceNo <> 5 then
    if Application.MessageBox('Вы уверены ?','Удаление товара',MB_YESNO)=ID_YES then
   begin
     Saving := True;
     spSelectDemandTovar.Delete;
     Saving := False;
     SortOnColumn(-1);
   end;
end;

procedure TfmEditDemand.acExitNoSaveExecute(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

function TfmEditDemand.ReadPointItog(PointNo: integer): TRPointItog;
var CurrentFiltered : boolean;
    i :integer;
begin
  CurrentFiltered := spSelectDemandTovar.Filtered;
  spSelectDemandTovar.Filtered := True;
  quDemandR.Locate('PointNo', PointNo, []);
  for i:=0 to DBGridEh2.Columns.Count-1 do
   begin
    if  DBGridEh2.Columns[i].FieldName = 'ZakazWeight' then  Result.Weight := DBGridEh2.Columns[i].Footer.SumValue;
    if  DBGridEh2.Columns[i].FieldName = 'ZakazPak'    then  Result.Pak    := DBGridEh2.Columns[i].Footer.SumValue;
    if  DBGridEh2.Columns[i].FieldName = 'Summa'       then  Result.Summa  := DBGridEh2.Columns[i].Footer.SumValue;
    if  DBGridEh2.Columns[i].FieldName = 'ZakazVolume' then  Result.Volume := DBGridEh2.Columns[i].Footer.SumValue;
    if  DBGridEh2.Columns[i].FieldName = 'ZakazPalet'  then  Result.Palet  := DBGridEh2.Columns[i].Footer.SumValue;
   end;
  spSelectDemandTovar.Filtered := CurrentFiltered;
end;

procedure TfmEditDemand.acSaveToFilialsExecute(Sender: TObject);
begin
   SaveDemand;
end;

procedure TfmEditDemand.deDateNaklExit(Sender: TObject);
begin
  if fmDemand.spSelectListDemand.State in [dsInsert, dsEdit] then  fmDemand.spSelectListDemandDateForPlan.AsDateTime := fmDemand.spSelectListDemandDateNakl.AsDateTime;
end;

procedure TfmEditDemand.ReadAndShowAllItog;
var PrihNo, PointNo : integer;
    W, P, V : double;
begin
  if spSelectDemandTovar.Filtered then
  begin
   PrihNo := spSelectDemandTovarPrihNo.AsInteger;
   PointNo  := spSelectDemandTovarPointNo.AsInteger;
   spSelectDemandTovar.Filtered := False;
   spSelectDemandTovar.First;
   W := DBGridEh2.Columns[4].Footer.SumValue;
   P := DBGridEh2.Columns[6].Footer.SumValue;
   V := DBGridEh2.Columns[11].Footer.SumValue;
   StatusBar1.Panels[0].Text := Format('Общий вес: %.2n',[W]);
   StatusBar1.Panels[1].Text := Format('Всего ящиков: %.2n',[P]);
   StatusBar1.Panels[2].Text := Format('Общий объем: %.4n',[V]);
   StatusBar1.Panels[3].Text := 'Документ создан: '+ fmDemand.spSelectListDemandDateInsert.AsString+
                                ' ('+fmDemand.spSelectListDemandCreateUserName.AsString+')';
   spSelectDemandTovar.Filtered := True;
   spSelectDemandTovar.Locate('PrihNo;PointNo',VarArrayOf([PrihNo,PointNo]),[]);
  end;
end;

procedure TfmEditDemand.FormShow(Sender: TObject);
begin
   ReadAndShowAllItog;
end;

procedure TfmEditDemand.spSelectDemandTovarAfterPost(DataSet: TDataSet);
begin
   ReadAndShowAllItog;
end;

procedure TfmEditDemand.FormCreate(Sender: TObject);
begin
 Saving := False;
end;
function TfmEditDemand.GetFilterForPoints: string;
begin
  Result := FileterPointDef;
  quDemandR.DisableControls;
  quDemandR.First;
   while not quDemandR.Eof do
     begin
      Result := Result + ' AND PointNo <> '+ quDemandRPointNo.AsString;
      quDemandR.Next;
     end;
  quDemandR.EnableControls;
end;

procedure TfmEditDemand.RefreshPointsList;
begin
  fmDemand.quPointList.Close;
  fmDemand.quPointList.ParamByName('NaklNo').AsInteger :=fmDemand.spSelectListDemandNaklNo.AsInteger;
  fmDemand.quPointList.Open;
  fmDemand.spSelectListDemand.Edit;
  fmDemand.spSelectListDemandPointList.AsString := fmDemand.quPointListPointList.AsString;
  fmDemand.spSelectListDemand.Post;
  fmDemand.quPointList.Close;
end;

procedure TfmEditDemand.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName = 'NameOurFirm' then Value := GetFirmName;
  if VarName = 'Otprav' then
   begin
    if quDemandR.Locate('PointNo',spSelectDemandTovarPointNo.AsInteger,[])
       then Value := quDemandRSenderGrantee.AsString
       else Value := '';
   end;
end;

procedure TfmEditDemand.acPrintExecute(Sender: TObject);
var DefFiltered : Boolean;
begin
   DefFiltered := spSelectDemandTovar.Filtered;
   spSelectDemandTovar.Filtered := False;
   spSelectDemandTovar.First;
   ChDir(ExtractFilePath(ParamStr(0)));
   if fmDemand.ServiceNo <> 5 then frxReport1.LoadFromFile('Demand0.fr3')
                              else frxReport1.LoadFromFile('Demand1.fr3');
   frxReport1.ShowReport;
   spSelectDemandTovar.Filtered := DefFiltered;
end;

procedure TfmEditDemand.acPlanExecute(Sender: TObject);
begin
  gbPlan.Visible := True;
  spGetPlanDemand.Close;
  spGetPlanDemand.ParamByName('@NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  spGetPlanDemand.Open;
end;

procedure TfmEditDemand.InsertDemandR(sPoints: string);
var PointListKey : TList;
    j:integer;
    No : ^Integer;
begin
 PointListKey := GetListFromString(sPoints);
 for j:= 0 to PointListKey.Count-1 do
   begin
     No := PointListKey[j];
     quDemandR.Append;
      quDemandRNaklNo.AsInteger          := fmDemand.spSelectListDemandNaklNo.AsInteger;
      quDemandRDateTimeBegin.AsDateTime  := fmDemand.spSelectListDemandDateNakl.AsDateTime;
      quDemandRDateTimeEnd.AsDateTime    := fmDemand.spSelectListDemandDateNakl.AsDateTime;
      quDemandRSaved.AsBoolean           := False;
      quDemandRPointNo.AsInteger         := No^;
     quDemandR.Post;
   end;
end;

procedure TfmEditDemand.ReOpenNaklPForDemand;
begin
  spSelectNaklPForDemand.Close;
  spSelectNaklPForDemand.ParamByName('@Naklno').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  spSelectNaklPForDemand.Open;
end;

procedure TfmEditDemand.acRefreshDemandRExecute(Sender: TObject);
begin
  quDemandR.Close;
  ReOpenNaklPForDemand;
  quDemandR.Open;
end;

procedure TfmEditDemand.DBGridEh2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_DELETE) and (Shift = [ssCtrl])	then Key:=0;
end;


procedure TfmEditDemand.DBGridEh2TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 spSelectDemandTovar.Close;
 case ACol of
  0:spSelectDemandTovar.ParamByName('@Order').AsString:='DemandD.PrihNo';
  1:spSelectDemandTovar.ParamByName('@Order').AsString:='DemandD.BarCode';
  2:spSelectDemandTovar.ParamByName('@Order').AsString:='NameTovar';
  3:spSelectDemandTovar.ParamByName('@Order').AsString:='CompanyName,NameTovar';
 end;
 spSelectDemandTovar.Open;
end;

end.
