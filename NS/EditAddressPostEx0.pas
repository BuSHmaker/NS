unit EditAddressPostEx0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, Db, DBCtrlsEh, RxDBComb,
  DBTables, Grids, DBGrids, RXDBCtrl, Menus, ActnList, DBGridEh, ToolEdit,
  CurrEdit;

type
  TfmEditAddressPostEx = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    deAddress: TDBEdit;
    deRegionName: TDBEdit;
    deWorkTime: TDBEdit;
    cbNotWork: TDBCheckBox;
    deLicense: TDBEdit;
    Label18: TLabel;
    Label22: TLabel;
    deTobacoLicenseNo: TDBEdit;
    deTobacoLicenseDate: TDBEdit;
    deLicenseDate: TDBEdit;
    Label19: TLabel;
    Label20: TLabel;
    deLicenseVid: TDBEdit;
    Label27: TLabel;
    deTobacoLicenseVid: TDBEdit;
    deTobacoLicenseEndDate: TDBEdit;
    Label26: TLabel;
    deLicenseEndDate: TDBEdit;
    Label25: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label23: TLabel;
    deSpravDostavka: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    deTimeDelivery: TDBEditEh;
    deCountNotCloseNaklR: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    RxdbcbWeekday: TRxDBComboBox;
    Label9: TLabel;
    RxDBcbWeekDay2: TRxDBComboBox;
    RxDBGrid1: TDBGridEh;
    Label10: TLabel;
    quAddressPostToSotrud: TQuery;
    dsAddressPostToSotrud: TDataSource;
    quAddressPostToSotrudPostNo: TSmallintField;
    quAddressPostToSotrudAddressNo: TSmallintField;
    quAddressPostToSotrudSotrudNo: TSmallintField;
    quAddressPostToSotrudSotrudName: TStringField;
    PopupMenu1: TPopupMenu;
    ActionList1: TActionList;
    acAddSotrud: TAction;
    acDelSotrud: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    UpdateAddressPostToSotrud: TUpdateSQL;
    quAddressPostToSotrudEnableOstatok: TBooleanField;
    deMaxTonnage: TRxDBCalcEdit;
    Label4: TLabel;
    lcTipAddrName: TDBLookupComboBox;
    Label11: TLabel;
    Label12: TLabel;
    deGLN: TDBEdit;
    Label34: TLabel;
    ComboEdit1: TComboEdit;
    deEMail: TDBEdit;
    Label13: TLabel;
    Label14: TLabel;
    dePhone: TDBEdit;
    Label15: TLabel;
    deAddInfo: TDBEdit;
    procedure acAddSotrudExecute(Sender: TObject);
    procedure acDelSotrudExecute(Sender: TObject);
    procedure quAddressPostToSotrudBeforeDelete(DataSet: TDataSet);
    procedure quAddressPostToSotrudBeforePost(DataSet: TDataSet);
    procedure quAddressPostToSotrudNewRecord(DataSet: TDataSet);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ComboEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure PostToDelayGroup;
  public
    { Public declarations }
  end;

var
  fmEditAddressPostEx: TfmEditAddressPostEx;
  procedure EditAddressPostEx;

implementation

uses post, data,data_tp,data_ptp,  SelectSotrud0, Sotrud,TradePoint,EditPost;

{$R *.DFM}
procedure EditAddressPostEx;
begin
 fmEditAddressPostEx:=TfmEditAddressPostEx.Create(Application);
 fmEditAddressPostEx.deCountNotCloseNaklR.ReadOnly := not GetUserEnableEditCountNotCloseNaklR;
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 fmEditAddressPostEx.bbOK.Enabled:= ((dmDataModule.quGetUsersEnableEditPost.AsBoolean) or (dmDataModule.quGetUsersEnableEditAddressPost.AsBoolean));
 try
  with DataProject do
   if fmPost.quAddressPostTradePointNo.AsString <> '' then
    begin
      quWork.SQL.Clear;
      quWork.SQL.Add('SELECT  tp.TradePointName FROM TradePoint tp where  tp.TradePointNo = '+fmPost.quAddressPostTradePointNo.AsString);
      quWork.Open;
      fmEditAddressPostEx.ComboEdit1.Text :=quWork.FieldByName('TradePointName').AsString;
      quWork.Close;
    end;
 fmEditAddressPostEx.quAddressPostToSotrud.ParamByName('PostNo').AsSmallInt:=fmPost.quAddressPostPostNo.AsInteger;
 fmEditAddressPostEx.quAddressPostToSotrud.ParamByName('AddressNo').AsSmallInt:=fmPost.quAddressPostAddressNo.AsInteger;
 fmEditAddressPostEx.quAddressPostToSotrud.Open;
 fmEditAddressPostEx.RxDBGrid1.ReadOnly:=not dmDataModule.quGetUsers.FieldByName('EnableEditPost').AsBoolean;
 fmEditAddressPostEx.ComboEdit1.ReadOnly:=not ((dmDataModule.quGetUsersEnableEditPost.AsBoolean) or (dmDataModule.quGetUsersEnableEditAddressPost.AsBoolean));
 if (fmEditAddressPostEx.ShowModal=mrOk) and
    ((dmDataModule.quGetUsersEnableEditPost.AsBoolean) or (dmDataModule.quGetUsersEnableEditAddressPost.AsBoolean)) then
  begin
   //------------ 13.11.2014 запись групп отсрочек для нового партнера----------
   fmEditAddressPostEx.PostToDelayGroup;
   // ------------- конец 13.11.2014
   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Post;
   if fmEditAddressPostEx.quAddressPostToSotrud.State in [dsInsert,dsEdit] then
    fmEditAddressPostEx.quAddressPostToSotrud.Post;
  end
 else
  begin
   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Cancel;
   if fmEditAddressPostEx.quAddressPostToSotrud.State in [dsInsert,dsEdit] then
    fmEditAddressPostEx.quAddressPostToSotrud.Cancel;
  end;
 finally
 fmEditAddressPostEx.quAddressPostToSotrud.Close;
 fmEditAddressPostEx.Free;
 end;
end;

procedure TfmEditAddressPostEx.acAddSotrudExecute(Sender: TObject);
var
 RetSotrud:TRetSotrud;
begin
if dmDataModule.quGetUsersEnableEditPost.AsBoolean then
begin
 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo>0 then
  begin
   if quAddressPostToSotrud.Locate('SotrudNo',RetSotrud.SotrudNo,[]) then
    begin
     ShowMessage('Такой агент уже есть!');
    end
   else
    begin
     //------------ 02.03.2015 запись групп отсрочек для нового партнера----------
     PostToDelayGroup;
     // ------------- конец 02.03.2015

     if fmPost.quAddressPost.State=dsInsert then fmPost.quAddressPost.Post;
     quAddressPostToSotrud.Append;
     quAddressPostToSotrudPostNo.AsInteger:=fmPost.quAddressPostPostNo.AsInteger;
     quAddressPostToSotrudAddressNo.AsInteger:=fmPost.quAddressPostAddressNo.AsInteger;
     quAddressPostToSotrudSotrudNo.AsInteger:=RetSotrud.SotrudNo;
     quAddressPostToSotrudSotrudName.AsString:=RetSotrud.SotrudName;
     quAddressPostToSotrud.Post;
    end;
  end;
end;
end;

procedure TfmEditAddressPostEx.acDelSotrudExecute(Sender: TObject);
begin
if dmDataModule.quGetUsersEnableEditPost.AsBoolean then
 if Application.MessageBox('Вы уверны ?','Удаление',MB_YESNO)=ID_YES then
  quAddressPostToSotrud.Delete;
end;

procedure TfmEditAddressPostEx.quAddressPostToSotrudBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateAddressPostToSotrud.Apply(ukDelete);
end;

procedure TfmEditAddressPostEx.quAddressPostToSotrudBeforePost(
  DataSet: TDataSet);
begin
 if quAddressPostToSotrud.State=dsInsert then
  begin
   UpdateAddressPostToSotrud.Apply(ukInsert);
  end
 else
  begin
   UpdateAddressPostToSotrud.Apply(ukModify);
  end;
end;

procedure TfmEditAddressPostEx.quAddressPostToSotrudNewRecord(
  DataSet: TDataSet);
begin
 quAddressPostToSotrudEnableOstatok.AsBoolean:=True;
end;

procedure TfmEditAddressPostEx.ComboEdit1ButtonClick(Sender: TObject);
var RetTradePoint:TRetTradePoint;PreFilter :string;
begin
  PreFilter := '(tp.TradeRegionNo in ('+DataProject_ptp.GetListTradeRegion+') and tp.TradePointNo in (select tt.TradePointNo from TradePointPlanCategory tt where tt.GroupDistributionNo  in ('+DataProject_ptp.GetListGroupGroupDistribution+')) )';
  RetTradePoint:= EnterTradePoint(True, PreFilter);
  if RetTradePoint.TradePointNo <> 0 then
    begin
      ComboEdit1.Text := RetTradePoint.TradePointName;
      if not (fmPost.quAddressPost.State in [dsEdit,dsInsert]) then fmPost.quAddressPost.Edit;
      fmPost.quAddressPostTradePointNo.AsInteger := RetTradePoint.TradePointNo;
    end;
end;
procedure TfmEditAddressPostEx.ComboEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
if Key = VK_DELETE then
    begin
      ComboEdit1.Text := '';
      if not (fmPost.quAddressPost.State in [dsEdit,dsInsert]) then fmPost.quAddressPost.Edit;
      fmPost.quAddressPostTradePointNo.AsInteger := 0;
    end;
end;

procedure TfmEditAddressPostEx.PostToDelayGroup;
begin
 if fmPost.quPost.State=dsInsert then  begin
  fmPost.quPost.Post;
  if fmEditPost.quPostToDelayGroupPostNo.AsInteger=0 then
   begin
    fmEditPost.quPostToDelayGroup.First;
    while not fmEditPost.quPostToDelayGroup.Eof do
     begin
      fmEditPost.quPostToDelayGroup.Edit;
      fmEditPost.quPostToDelayGroupPostNo.AsInteger:=fmPost.quPostPostNo.AsInteger;
      fmEditPost.quPostToDelayGroup.Post;
      fmEditPost.quPostToDelayGroup.Next;
     end;
   end;
  dmDataModule.dbDatabase.ApplyUpdates([fmEditPost.quPostToDelayGroup]);
 end;

end;

end.
