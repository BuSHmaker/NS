unit EditUnit0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Grids, DBGridEh,DB,CurrEdit,
  RxDBComb, Menus, ActnList, DBTables, ToolEdit, DBSumLst, DBGrids,
  RXDBCtrl;

type
  TfmEditUnit = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    GroupBox1: TGroupBox;
    deNom: TDBEdit;
    GroupBox2: TGroupBox;
    deDateUnit: TDBEdit;
    GroupBox7: TGroupBox;
    deSpravka: TDBEdit;
    GroupBox3: TGroupBox;
    deHodkaNo: TDBEdit;
    deDateHodka: TDBEdit;
    deCarName: TDBEdit;
    cbLocked: TDBCheckBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    GroupBox4: TGroupBox;
    dePalletPlan: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    dePalletFact: TDBEdit;
    cbReadyToAssemble: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    DBGridEh1: TDBGridEh;
    PopupMenu1: TPopupMenu;
    ActionList1: TActionList;
    acInsert: TAction;
    N1: TMenuItem;
    quWork: TQuery;
    quInsertUnitD: TQuery;
    GroupBox5: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    ceVolume: TCurrencyEdit;
    ceWeight: TCurrencyEdit;
    DBSumList1: TDBSumList;
    ceKolPak: TCurrencyEdit;
    Label9: TLabel;
    acDelete: TAction;
    N2: TMenuItem;
    ceSumma: TCurrencyEdit;
    bbCancel: TBitBtn;
    spCalcUnitFields: TStoredProc;
    spCalcUnitFieldsKolPoint: TIntegerField;
    spCalcUnitFieldsKolKeg: TBCDField;
    quUnitD: TStoredProc;
    quUnitDNaklNo: TIntegerField;
    quUnitDPointNo: TSmallintField;
    quUnitDName: TStringField;
    quUnitDNom: TIntegerField;
    quUnitDAddress: TStringField;
    quUnitDKolPak: TBCDField;
    quUnitDVolume: TBCDField;
    quUnitDWeight: TBCDField;
    quUnitDRegionName: TStringField;
    quUnitDTimeDelivery: TDateTimeField;
    quUnitDPrintCondition: TSmallintField;
    quUnitDDateNakl: TDateTimeField;
    quUnitDKolTrays: TBCDField;
    quUnitDSpravDostavka: TStringField;
    quUnitDSotrudName: TStringField;
    quUnitDWorkTime: TStringField;
    quUnitDGroupSotrudName: TStringField;
    quUnitDTradePointNo: TIntegerField;
    quUnitDSpravka: TStringField;
    quUnitDUnitNo: TIntegerField;
    quUnitDDetailNo: TSmallintField;
    quUnitDOrderNo: TSmallintField;
    quUnitDShortName: TStringField;
    quUnitDSumma: TBCDField;
    dsUnitD: TDataSource;
    UpdateUnitD: TUpdateSQL;
    procedure acInsertExecute(Sender: TObject);
    procedure DBSumList1AfterRecalcAll(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure quUnitDBeforeDelete(DataSet: TDataSet);
    procedure quUnitDBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    procedure ChangeLocked(Locked:boolean);
    procedure ChangeLockedNakl(Locked:boolean);

  public
    { Public declarations }
    procedure SetBackgroundColorForReadOnly;
    procedure AddNaklToUnit;
    procedure ViewCalc;

  end;

var
  fmEditUnit: TfmEditUnit;
  function EditUnit:TModalResult;


implementation
uses UnitsAssemble0,Data0,NaklsToHodka0;

{$R *.dfm}
function EditUnit:TModalResult;
begin
 fmEditUnit:=TfmEditUnit.Create(Application);
 try

 fmEditUnit.ChangeLocked(fmUnitA.quUnitMLocked.AsBoolean or (fmUnitA.quUnitMHodkaNo.AsInteger > 0) );
 fmEditUnit.ChangeLockedNakl(fmUnitA.quUnitMIsReadyToAssemble.AsBoolean);

 fmEditUnit.quUnitD.ParamByName('@UnitNo').AsInteger :=fmUnitA.quUnitMUnitNo.AsInteger;
 fmEditUnit.quUnitD.Open;

 if fmEditUnit.ShowModal=mrOk then
  begin
   if fmUnitA.quUnitM.State in [dsInsert,dsEdit] then
    begin
      fmUnitA.quUnitM.Post;
    end;
   if not fmEditUnit.quUnitD.IsEmpty then
    if fmEditUnit.quUnitD.State in [dsInsert,dsEdit] then
     fmEditUnit.quUnitD.Post;
  end
 else
  begin
   if fmUnitA.quUnitM.State in [dsInsert,dsEdit] then
    fmUnitA.quUnitM.Cancel;
   if fmEditUnit.quUnitD.State in [dsInsert,dsEdit] then
    fmEditUnit.quUnitD.Cancel;
  end;
 Result:=fmEditUnit.ModalResult;

 // Расчет некоторых полей сборки при выходе из редактирования
  if not (fmUnitA.quUnitM.State in [dsInsert,dsEdit]) then fmUnitA.quUnitM.Edit;
  fmUnitA.quUnitMWeightUnit.AsFloat:= fmEditUnit.ceWeight.Value;
  fmUnitA.quUnitMSumma.AsFloat:= fmEditUnit.ceSumma.Value;
  fmEditUnit.spCalcUnitFields.Close;
  fmEditUnit.spCalcUnitFields.ParamByName('@UnitNo').AsInteger := fmUnitA.quUnitMUnitNo.AsInteger;
  fmEditUnit.spCalcUnitFields.Open;
  fmUnitA.quUnitMKolKeg.AsInteger:= fmEditUnit.spCalcUnitFieldsKolKeg.AsInteger;
  fmUnitA.quUnitMKolPoint.AsInteger:= fmEditUnit.spCalcUnitFieldsKolPoint.asInteger;
//
 finally
 fmEditUnit.spCalcUnitFields.Close;
 fmEditUnit.quUnitD.Close;
 fmEditUnit.Free;
 end;
end;

procedure TfmEditUnit.ChangeLocked(Locked:boolean);
begin
 deDateUnit.ReadOnly        := Locked;
 deSpravka.ReadOnly         := Locked;
 dePalletPlan.ReadOnly      := Locked;
// dePalletFact.ReadOnly      := Locked;
 cbLocked.ReadOnly          := Locked and (Data0.CodeAccess<>1);
 cbReadyToAssemble.ReadOnly := Locked or  (not Data0.EnableLockedNakl);
 DBGridEh1.ReadOnly         := Locked;
 acInsert.Enabled           := not(Locked or fmUnitA.quUnitMIsReadyToAssemble.AsBoolean);
 acDelete.Enabled           := not(Locked or fmUnitA.quUnitMIsReadyToAssemble.AsBoolean);
 {acNoCar.Enabled            := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 deRouteName.Enabled        := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);
 acCalcRoute.Enabled        := not(Locked or fmHodki.quHodkaMLockedNakl.AsBoolean);}
 SetBackgroundColorForReadOnly;
end;

procedure TfmEditUnit.ChangeLockedNakl(Locked:boolean);
var i: integer;
begin
 for i:=0 to DBGridEh1.Columns.Count-1 do
   if (DBGridEh1.Columns[i].FieldName = 'FactDlvTime') or (DBGridEh1.Columns[i].FieldName = 'Spravka') then
    DBGridEh1.Columns[i].ReadOnly:=fmUnitA.quUnitMLocked.AsBoolean
   else
    if (DBGridEh1.Columns[i].FieldName = 'OrderNo') or (DBGridEh1.Columns[i].FieldName = 'Pallet') then
     DBGridEh1.Columns[i].ReadOnly:=Locked or fmUnitA.quUnitMLocked.AsBoolean
    else
     DBGridEh1.Columns[i].ReadOnly:=true;

 {RxDBGrid2.ReadOnly         := Locked or fmHodki.quHodkaMLocked.AsBoolean;
 acNoCar.Enabled            := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acAllDelete.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 deRouteName.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean);
 acCalcRoute.Enabled        := not(Locked or fmHodki.quHodkaMLocked.AsBoolean); }
 SetBackgroundColorForReadOnly;
end;


procedure TfmEditUnit.SetBackgroundColorForReadOnly;
var i : integer;
begin
  for i := 0 to ComponentCount-1 do
   begin
    if (Components[i] is TDBEdit) then
     if (Components[i] as TDBEdit).ReadOnly then (Components[i] as TDBEdit).Color := cl3DLight;
    if (Components[i] is TCurrencyEdit) then
     if (Components[i] as TCurrencyEdit).ReadOnly then (Components[i] as TCurrencyEdit).Color := cl3DLight;
    if (Components[i] is TRxDBComboBox) then
     if (Components[i] as TRxDBComboBox).ReadOnly then (Components[i] as TRxDBComboBox).Color := cl3DLight;
    if (Components[i] is TDBLookupComboBox) then
     if (Components[i] as TDBLookupComboBox).ReadOnly then (Components[i] as TDBLookupComboBox).Color := cl3DLight;
    if (Components[i] is TDBCheckBox) then
     if (Components[i] as TDBCheckBox).ReadOnly then (Components[i] as TDBCheckBox).Color := cl3DLight;
   end;
end;


procedure TfmEditUnit.acInsertExecute(Sender: TObject);
begin
   if fmUnitA.quUnitMLocked.AsBoolean then exit;
   if fmUnitA.quUnitMIsReadyToAssemble.AsBoolean then exit;
   AddNaklToUnit;
   if quUnitD.State=dsInsert then quUnitD.Cancel;
end;

procedure TfmEditUnit.AddNaklToUnit();
var ListNakl: TList;
    i: integer;
begin
   ListNakl:=TList.Create;
   try
    NaklsToHodka(fmUnitA.quUnitMDateUnit.AsDateTime,
                 fmUnitA.quUnitMDateUnit.AsDateTime,
                 ListNakl);

   with fmUnitA do
   if ListNakl.Count>0 then
    begin
     quUnitM.Edit;
	     quUnitMUserUpdateNo.AsInteger := Data0.UserNo;
    	 quUnitMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
     quUnitM.Post;
     for i:=0 to ListNakl.Count-1 do
      begin
       quWork.Close;
       quWork.SQL.Clear;
       quInsertUnitD.ParamByName('UnitNo').AsInteger :=  quUnitMUnitNo.AsInteger;
       quWork.SQL.Add('select Max(DetailNo) DetailNo from UnitD where UnitNo=:UnitNo');
       quWork.ParamByName('UnitNo').AsInteger:=quUnitMUnitNo.AsInteger;
       quWork.Open;
       quInsertUnitD.ParamByName('DetailNo').AsInteger :=  quWork.FieldByName('DetailNo').AsInteger+1;
       quWork.Close;
       quInsertUnitD.ParamByName('NaklNo').AsInteger :=  PRetNaklsToHodka(ListNakl[i])^.NaklNo;
       quInsertUnitD.ParamByName('PointNo').AsInteger :=  PRetNaklsToHodka(ListNakl[i])^.PointNo;
       quInsertUnitD.ExecSQL;
      end;
      quUnitD.Close;
      quUnitD.ParamByName('@Order').AsString:=' OrderNo,Name,Address  ';
      quUnitD.ParamByName('@UnitNo').AsInteger := quUnitMUnitNo.AsInteger;
      quUnitD.Open;
    end;
   finally
   for i:=0 to ListNakl.Count-1 do
    FreeMem(PRetNaklsToHodka(ListNakl[i]));
   ListNakl.Free;
   end;
end;

procedure TfmEditUnit.DBSumList1AfterRecalcAll(Sender: TObject);
begin
 ViewCalc;
end;

procedure TfmEditUnit.ViewCalc;
begin
 ceKolPak.Value := DBSumList1.SumCollection[0].SumValue;
 ceWeight.Value := DBSumList1.SumCollection[1].SumValue;
 ceVolume.Value := DBSumList1.SumCollection[3].SumValue;
 ceSumma.Value  := DBSumList1.SumCollection[4].SumValue;
end;


procedure TfmEditUnit.acDeleteExecute(Sender: TObject);
var First : boolean;
    Index : integer;
begin

 First := (quUnitDDetailNo.AsInteger < 2 );
 Index := quUnitDDetailNo.AsInteger - 1;
 if (fmUnitA.quUnitMLocked.AsBoolean or fmUnitA.quUnitMIsReadyToAssemble.AsBoolean) then exit;
 if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  quUnitD.Delete;
  DBSumList1.RecalcAll;
 if not First then
   begin
    quUnitD.Locate('DetailNo', Index, []);
   end;

end;

procedure TfmEditUnit.quUnitDBeforeDelete(DataSet: TDataSet);
begin
 if not (fmUnitA.quUnitM.State in [dsInsert,dsEdit]) then
 fmUnitA.quUnitM.Edit;
 fmUnitA.quUnitMUserUpdateNo.AsInteger := Data0.UserNo;
 fmUnitA.quUnitMDateTimeUpdate.AsDateTime := Data0.GetDateTime;
 fmUnitA.quUnitM.Post;
 UpdateUnitD.Apply(ukDelete);

end;

procedure TfmEditUnit.quUnitDBeforePost(DataSet: TDataSet);
begin
 if quUnitD.State=dsInsert then
  begin
   //
  end
 else
  UpdateUnitD.Apply(ukModify);

end;

end.
