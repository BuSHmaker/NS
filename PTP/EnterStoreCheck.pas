unit EnterStoreCheck;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, StdCtrls, Buttons, Mask, DBCtrls, ExtCtrls, DB,
  DBTables, RxQuery, DBGrids, RXDBCtrl, DBCtrlsEh, Menus, ActnList;

type
  TfmEnterStoreCheck = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    deDateStore: TDBEdit;
    deNamePost: TDBEdit;
    Panel2: TPanel;
    bbPrint: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridEh1: TDBGridEh;
    RxDBGrid1: TRxDBGrid;
    UpdateStoreCheckDetail: TUpdateSQL;
    quStoreCheckD: TRxQuery;
    dsStoreCheckDetail: TDataSource;
    Label2: TLabel;
    deAddress: TDBEdit;
    deSpravka: TDBEdit;
    Label4: TLabel;
    quStoreCheckDNaklNo: TIntegerField;
    quStoreCheckDCompanyNo: TSmallintField;
    quStoreCheckDKol: TIntegerField;
    quStoreCheckDCompanyName: TStringField;
    ActionList1: TActionList;
    acAdd: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quWork: TQuery;
    lcSotrudName: TDBLookupComboBox;
    Label12: TLabel;
    procedure deDateStoreExit(Sender: TObject);
    procedure deNamePostEnter(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure deNamePostDblClick(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure quStoreCheckDBeforePost(DataSet: TDataSet);
    procedure acDelExecute(Sender: TObject);
    procedure quStoreCheckDBeforeDelete(DataSet: TDataSet);
    procedure acAddUpdate(Sender: TObject);
    procedure acDelUpdate(Sender: TObject);

  private
    DayClosed : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEnterStoreCheck: TfmEnterStoreCheck;
  procedure EditStoreCheck;

implementation
uses StoreChekList0,DateUtils, PostForRashod0,CompanyForStoreCheck0;

{$R *.dfm}
procedure EditStoreCheck;
begin
 fmEnterStoreCheck:=TfmEnterStoreCheck.Create(Application);

 try

 fmEnterStoreCheck.DayClosed :=(DaysBetween(fmStoreCheckList.quStoreCheckDateStore.AsDateTime, Date()) >= 7)  ;
 fmEnterStoreCheck.SetReadOnly(fmEnterStoreCheck.DayClosed);

 with fmEnterStoreCheck do
  begin

   quStoreCheckD.ParamByName('NaklNo').AsInteger:= fmStoreCheckList.quStoreCheckNaklNo.AsInteger;
   quStoreCheckD.Open;

   if ShowModal=mrOk then
    begin
     if fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit] then
      fmStoreCheckList.quStoreCheck.Post;
     if quStoreCheckD.State in [dsInsert,dsEdit] then
      quStoreCheckD.Post;
    end
   else
    begin
     if fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit] then
      fmStoreCheckList.quStoreCheck.Cancel;
     if quStoreCheckD.State in [dsInsert,dsEdit] then
      quStoreCheckD.Cancel;
    end;
  end
 finally
 fmEnterStoreCheck.quStoreCheckD.Close;
 fmEnterStoreCheck.Free;
 end;
end;

procedure TfmEnterStoreCheck.deDateStoreExit(Sender: TObject);
begin
 if  (fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit]) and (DaysBetween(fmStoreCheckList.quStoreCheckDateStore.AsDateTime, Date()) >= 7) then begin
  deDateStore.SetFocus;
  ShowMessage('Нельзя создать документ этой датой ');
  if (fmStoreCheckList.quStoreCheck.State in [dsInsert]) then
    fmStoreCheckList.quStoreCheckDateStore.AsDateTime:=Date()
   else
    fmStoreCheckList.quStoreCheckDateStore.AsDateTime:=fmStoreCheckList.DateStore_Old;

 end ;
end;

procedure TfmEnterStoreCheck.deNamePostEnter(Sender: TObject);
var  RetPostForRashod:TRetPostForRashod;
begin
 if fmStoreCheckList.quStoreCheckPostNo.AsInteger=0 then begin
  RetPostForRashod:=PostForRashod(0);
  if RetPostForRashod.PostNo>0 then
  begin
   if not (fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit]) then
    fmStoreCheckList.quStoreCheck.Edit;
   fmStoreCheckList.quStoreCheckPostNo.AsInteger:=RetPostForRashod.PostNo;
   fmStoreCheckList.quStoreCheckNamePost.AsString:=RetPostForRashod.NamePost;
   fmStoreCheckList.quStoreCheckAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   fmStoreCheckList.quStoreCheckAddress.AsString:=RetPostForRashod.Address;
  end;

 end;
end;

procedure TfmEnterStoreCheck.SetReadOnly(ReadOnly:boolean);
begin
 deDateStore.ReadOnly := ReadOnly;
 RxDBGrid1.ReadOnly := ReadOnly;
 deNamePost.ReadOnly := ReadOnly;
 deAddress.ReadOnly := ReadOnly;
 deSpravka.ReadOnly := ReadOnly;
 BitBtn1.Enabled:= not ReadOnly;
// BitBtn2.Enabled:= not ReadOnly;

// acAddDoc.Enabled:= not ReadOnly;
// acDelDoc.Enabled:= not ReadOnly;
end;

procedure TfmEnterStoreCheck.deNamePostDblClick(Sender: TObject);
var  RetPostForRashod:TRetPostForRashod;
begin
  if DayClosed then exit;
  RetPostForRashod:=PostForRashod(0);
  if RetPostForRashod.PostNo>0 then
  begin
   if not (fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit]) then
    fmStoreCheckList.quStoreCheck.Edit;
   fmStoreCheckList.quStoreCheckPostNo.AsInteger:=RetPostForRashod.PostNo;
   fmStoreCheckList.quStoreCheckNamePost.AsString:=RetPostForRashod.NamePost;
   fmStoreCheckList.quStoreCheckAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   fmStoreCheckList.quStoreCheckAddress.AsString:=RetPostForRashod.Address;
  end;

end;

procedure TfmEnterStoreCheck.Panel1Exit(Sender: TObject);
begin
 if fmStoreCheckList.quStoreCheckPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;
// if fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit] then
//  fmStoreCheckList.quStoreCheck.Post;
end;

procedure TfmEnterStoreCheck.acAddExecute(Sender: TObject);
var
 ListCompany:TList;
 i:integer;
 OK:boolean;
begin
 if DayClosed then exit;
 if fmStoreCheckList.quStoreCheck.State in [dsInsert,dsEdit] then
  fmStoreCheckList.quStoreCheck.Post;

 if not quStoreCheckD.Active then
  quStoreCheckD.Open;

 ListCompany:=TList.Create;
 try
 CompanyForStoreCheck(fmStoreCheckList.quStoreCheckNaklNo.AsInteger,ListCompany, OK);
 if OK then begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('delete from StoreCheckD where NaklNo=:NaklNo');
  quWork.ParamByName('NaklNo').AsInteger:=fmStoreCheckList.quStoreCheckNaklNo.AsInteger;
  quWork.ExecSQL;
  quWork.Close;
  quStoreCheckD.Close;
  quStoreCheckD.Open;
 end;
 for i:=0 to ListCompany.Count-1 do
  begin
   quStoreCheckD.Append;
   quStoreCheckDNaklNo.AsInteger:= fmStoreCheckList.quStoreCheckNaklNo.AsInteger;
   quStoreCheckDCompanyNo.AsInteger:=TReturnCompany(ListCompany.Items[i]).CompanyNo;
   quStoreCheckDKol.AsInteger:=TReturnCompany(ListCompany.Items[i]).Kol;
   quStoreCheckDCompanyName.AsString:=TReturnCompany(ListCompany.Items[i]).CompanyName;
   quStoreCheckD.Post;
  end;

 finally
 for i:=0 to ListCompany.Count-1 do
  begin
   if Assigned(ListCompany.Items[i]) then
    TReturnCompany(ListCompany.Items[i]).Free;
  end;
 ListCompany.Free;
 end;


end;

procedure TfmEnterStoreCheck.quStoreCheckDBeforePost(DataSet: TDataSet);
begin
 if quStoreCheckD.State=dsInsert then
  begin
   UpdateStoreCheckDetail.Apply(ukInsert);
  end
 else
  UpdateStoreCheckDetail.Apply(ukModify);

end;

procedure TfmEnterStoreCheck.acDelExecute(Sender: TObject);
begin
 if DayClosed then exit;
 if not RxDBGrid1.Focused then exit;
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quStoreCheckD.Delete;
end;

procedure TfmEnterStoreCheck.quStoreCheckDBeforeDelete(DataSet: TDataSet);
begin
 UpdateStoreCheckDetail.Apply(ukDelete);
end;

procedure TfmEnterStoreCheck.acAddUpdate(Sender: TObject);
begin
 acAdd.Enabled:= not DayClosed;
end;

procedure TfmEnterStoreCheck.acDelUpdate(Sender: TObject);
begin
 acDel.Enabled:= not DayClosed;
end;

end.
