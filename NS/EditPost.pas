unit EditPost;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, Dialogs, Grids,
  DBGrids, RXDBCtrl, ComCtrls, DBTables, DBGridEh, RxDBComb, RxQuery,
  ActnList, Menus, StrUtils;

type
  TfmEditPost = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    PageControl1: TPageControl;
    tsGeneral: TTabSheet;
    tsExtension: TTabSheet;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Bevel1: TBevel;
    Label13: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Label24: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    deUserName: TDBText;
    EditName: TDBEdit;
    EditNameLong: TDBEdit;
    EditNoSvidNDS: TDBEdit;
    EditCodeNds: TDBEdit;
    EditAddress: TDBEdit;
    EditPhone: TDBEdit;
    EditRS: TDBEdit;
    EditMFO: TDBEdit;
    EditNameBank: TDBEdit;
    EditAddressBank: TDBEdit;
    EditOKPO: TDBEdit;
    cbSotrud: TDBCheckBox;
    EditDopNo: TDBEdit;
    EditDateDop: TDBEdit;
    cbSaldo: TDBCheckBox;
    cbNotShowMonopol: TDBCheckBox;
    cbArhiv: TDBCheckBox;
    lcCategorName: TDBLookupComboBox;
    RxDBGrid1: TRxDBGrid;
    deDayDelay: TDBEdit;
    deTovarKredit: TDBEdit;
    cbAsk: TDBCheckBox;
    deCommentAsk: TDBEdit;
    Panel3: TPanel;
    Label35: TLabel;
    quPostColnPrice: TQuery;
    dsPostColnPrice: TDataSource;
    quPostColnPriceCompanyNo: TSmallintField;
    quPostColnPriceCompanyName: TStringField;
    DBGridEh1: TDBGridEh;
    quPostColnPriceColn1: TBooleanField;
    quPostColnPriceColn3: TBooleanField;
    quPostColnPriceColn4: TBooleanField;
    quPostColnPriceColn5: TBooleanField;
    UpdateSQL1: TUpdateSQL;
    quUpdatePostColnPrice: TQuery;
    quPostColnPriceColn0: TBooleanField;
    lcTipNDS: TRxDBComboBox;
    Label4: TLabel;
    quPostColnPriceColn2: TBooleanField;
    quPostColnPriceColn6: TBooleanField;
    quPostColnPriceColn7: TBooleanField;
    quPostColnPriceColn8: TBooleanField;
    Label18: TLabel;
    RxDBGrid2: TRxDBGrid;
    quContracts: TRxQuery;
    quContractsContractNo: TSmallintField;
    quContractsPostNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsDateContract: TDateTimeField;
    quContractsNameContract: TStringField;
    quContractsDateEndContract: TDateTimeField;
    quContractsTipContract: TSmallintField;
    quContractsName: TStringField;
    quContractsNameTipContract: TStringField;
    dsContracts: TDataSource;
    UpdateContracts: TUpdateSQL;
    quContractsNameTipContractLC: TStringField;
    quWork: TQuery;
    quContractsAddressNo: TSmallintField;
    quContractsAddress: TStringField;
    quContractsAddressLC: TStringField;
    dePostNo: TDBEdit;
    Label14: TLabel;
    EditTitul: TDBEdit;
    EditSurname: TDBEdit;
    Label15: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    EditPatronymic: TDBEdit;
    EditFoundation: TDBEdit;
    Label23: TLabel;
    EditFirstName: TDBEdit;
    cbTTN: TDBCheckBox;
    Label25: TLabel;
    edeMail: TDBEdit;
    cbTipTara: TComboBox;
    Label26: TLabel;
    quPostColnPriceColn_1: TBooleanField;
    quContractsSotrudNo: TSmallintField;
    quContractsSotrudLC: TStringField;
    quPostToDelayGroup: TQuery;
    dsPostToDelayGroup: TDataSource;
    RxDBGrid3: TRxDBGrid;
    quPostToDelayGroupPostNo: TSmallintField;
    quPostToDelayGroupDayDelayBank: TSmallintField;
    quPostToDelayGroupDayDelayKASSA: TSmallintField;
    quPostToDelayGroupDelayNo: TStringField;
    Label27: TLabel;
    quPostToDelayGroupDelayName: TStringField;
    UpdatePostDelayGroup: TUpdateSQL;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    quPostColnPriceColn9: TBooleanField;
    quPostColnPriceColn10: TBooleanField;
    quPostColnPriceColn11: TBooleanField;
    quPostColnPriceColn12: TBooleanField;
    quPostColnPriceColn13: TBooleanField;
    quColnPrice: TQuery;
    quColnPriceColnPriceNo: TSmallintField;
    quColnPriceColnPriceNameShort: TStringField;
    quPostColnPriceColn14: TBooleanField;
    quPostColnPriceColn15: TBooleanField;
    quPostColnPriceColn16: TBooleanField;
    Label32: TLabel;
    EditGLN: TDBEdit;
    EditLimitPost: TDBEdit;
    Label33: TLabel;
    spUpdatePostColnPrice: TStoredProc;
    deDateInsert: TDBText;
    procedure lcCategorNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbOkClick(Sender: TObject);
    procedure RxDBGrid1Enter(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure quPostColnPriceColn0Change(Sender: TField);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure quPostColnPriceBeforePost(DataSet: TDataSet);
    procedure DBGridEh1Exit(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid2DblClick(Sender: TObject);
    procedure quContractsTipContractChange(Sender: TField);
    procedure quContractsBeforeDelete(DataSet: TDataSet);
    procedure quContractsBeforePost(DataSet: TDataSet);
    procedure quContractsNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure cbTipTaraExit(Sender: TObject);
    procedure LockOKPO;
    procedure quPostToDelayGroupBeforeDelete(DataSet: TDataSet);
    procedure quPostColnPriceBeforeDelete(DataSet: TDataSet);
    procedure quPostToDelayGroupAfterEdit(DataSet: TDataSet);
    procedure quPostToDelayGroupBeforePost(DataSet: TDataSet);
  private
    { private declarations }
    SearchString:string;
    _EnableEditPost:boolean;
    DayDelayBank_OldValue,DayDelayKASSA_OldValue: integer;
  public
    { public declarations }
  end;

var
  fmEditPost: TfmEditPost;
  procedure KartPost;
implementation

uses post, EditAddressPost0, data,Contracts1, EditContract1,TaraForPrih0;

{$R *.DFM}




procedure KartPost;
var
 i:integer;
 TmpStr:string;
begin
 fmEditPost:=TfmEditPost.Create(Application);
 try
 fmEditPost.PageControl1.ActivePage:=fmEditPost.tsGeneral;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditPost.AsBoolean) then
  begin
   for i:=0 to fmEditPost.ComponentCount-1 do
    begin
     if fmEditPost.Components[i] is TDbEdit then
      TDBEdit(fmEditPost.Components[i]).ReadOnly:=True;
     if fmEditPost.Components[i] is TDBCheckBox then
      TDBCheckBox(fmEditPost.Components[i]).ReadOnly:=True;
     if fmEditPost.Components[i] is TDBLookupComboBox then
      TDBLookupComboBox(fmEditPost.Components[i]).ReadOnly:=True;
     if fmEditPost.Components[i] is TDBLookupComboBox then
      TDBLookupComboBox(fmEditPost.Components[i]).ReadOnly:=True;
     if fmEditPost.Components[i] is TComboBox then
      TDBLookupComboBox(fmEditPost.Components[i]).Enabled:=False;
    end;
  end;
 if (not dmDataModule.quGetUsersEnableEditLimitDolg.AsBoolean) then fmEditPost.EditLimitPost.Enabled:= False;
 fmEditPost.DBGridEh1.ReadOnly:=not dmDataModule.quGetUsersEnableEditPostColnPrice.AsBoolean;
 fmEditPost.RxDBGrid3.ReadOnly:=not dmDataModule.quGetUsersEnableEditDelay.AsBoolean;


 fmEditPost.LockOkpo;

 fmPost.quAddressPost.Close;
 fmPost.quAddressPost.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
 fmPost.quAddressPost.Open;
 fmEditPost.quContracts.Close;
 TmpStr:='';
 if (not dmDataModule.quGetUsersEnableEditContractMerch.AsBoolean) then
  TmpStr:=' and TipContracts.TipContract <> 3';
 fmEditPost.quContracts.MacroByName('_where').AsString:='Contracts.PostNo = '+IntToStr(fmPost.quPostPostNo.AsInteger)+TmpStr;
 fmEditPost.quContracts.Open;

 fmEditPost.quPostToDelayGroup.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
 fmEditPost.quPostToDelayGroup.Open;
 if fmPost.quPost.State=dsInsert then
  begin
   fmPost.quAddressPost.Insert;
   fmPost.quAddressPostAddress.AsString:='*';

   dmDataModule.quDelayGroup.Open;
   dmDataModule.quDelayGroup.First;
   while not dmDataModule.quDelayGroup.Eof do
    begin
     fmEditPost.quPostToDelayGroup.Append;
     fmEditPost.quPostToDelayGroupPostNo.AsInteger:=fmPost.quPostPostNo.AsInteger;
     fmEditPost.quPostToDelayGroupDelayNo.AsString:=dmDataModule.quDelayGroupDelayNo.AsString;
     fmEditPost.quPostToDelayGroupDelayName.AsString:=dmDataModule.quDelayGroupDelayName.AsString;
     fmEditPost.quPostToDelayGroupDayDelayBank.AsInteger:=dmDataModule.quDelayGroupDefaultDayDelayBank.AsInteger;
     fmEditPost.quPostToDelayGroupDayDelayKASSA.AsInteger:=dmDataModule.quDelayGroupDefaultDayDelayKASSA.AsInteger;
     fmEditPost.quPostToDelayGroup.Post;
     dmDataModule.quDelayGroup.Next;
    end
  end;

 fmEditPost._EnableEditPost:= dmDataModule.quGetUsersEnableEditPost.AsBoolean;
 if (fmEditPost.ShowModal=mrOk) and
    (fmEditPost._EnableEditPost) then
  begin
   if fmPost.quPost.State in [dsInsert,dsEdit] then
    fmPost.quPost.Post;

   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Post;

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
  end
 else
  begin
   if fmPost.quPost.State in [dsInsert,dsEdit] then
    fmPost.quPost.Cancel;
   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Cancel;
  end;
 finally
 fmEditPost.quContracts.Close;
 fmEditPost.quContracts.MacroByName('_where').AsString:='0=0';
 fmPost.quAddressPost.Close;
 dmDataModule.quGetUsers.Close;
 fmEditPost.quPostToDelayGroup.Close;
 fmEditPost.Free;
 end;
end;

procedure TfmEditPost.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
 if (Key in Data.SearchSet) and
    (DbGridEh1.Col=1) then
  begin
   SearchString:=SearchString+Key;
   Key:=CHR(0);
   if not quPostColnPrice.Locate('CompanyName',SearchString,[loCaseInsensitive, loPartialKey]) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;


procedure TfmEditPost.lcCategorNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (fmPost.quPost.State in [dsInsert,dsEdit]) then
    fmPost.quPost.Edit;
   fmPost.quPostCategorNo.AsInteger:=0;
  end;
end;

procedure TfmEditPost.bbOkClick(Sender: TObject);
var
 acClose:boolean;
begin
 acClose:=True;
 if (fmPost.quPost.State in [dsInsert,dsEdit]) and
    (fmPost.quPostOKPO.AsString<>'') then
  begin
   if fmPost.quPost.State = dsInsert then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('select PostNo,Name '+
                    'from Post '+
                    'where OKPO=:OKPO');
     quWork.ParamByName('OKPO').AsString:=fmPost.quPostOKPO.AsString;
    end;
   if fmPost.quPost.State = dsEdit then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('select PostNo,Name '+
                    'from Post '+
                    'where OKPO=:OKPO and '+
                    '      PostNo<>:PostNo');
     quWork.ParamByName('OKPO').AsString:=fmPost.quPostOKPO.AsString;
     quWork.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsVariant;
    end;
   quWork.Open;
   if (not quWork.IsEmpty) and
      (Application.MessageBox(PChar('Аналогичный код ОКПО у '+quWork.FieldByName('Name').AsString+' Код '+quWork.FieldByName('PostNo').AsString+' Продолжить?'),'Внимание!',MB_YESNO or MB_DEFBUTTON2)<>ID_YES) then
    begin
     acClose:=False;
    end;
   quWork.Close;
  end;
 if acClose then
  begin
   fmEditPost.Close;
   if (fmPost.quPost.State in [dsInsert,dsEdit]) and
      (Application.MessageBox('Сохранить изменения ?','Карточка',MB_YESNO or MB_DEFBUTTON1)<>IDYES) then
    fmEditPost.ModalResult:=mrCancel
   else
    fmEditPost.ModalResult:=mrOk;
  end;
end;

procedure TfmEditPost.RxDBGrid1Enter(Sender: TObject);
begin
 RxDBGrid1.Col:=1;
 fmEditAddressPost:=TfmEditAddressPost.Create(Application);
 try
 fmEditAddressPost.RxDBGrid1.Col:=2;
 if (fmEditAddressPost.ShowModal=mrOk) and
     (dmDataModule.quGetUsersEnableEditPost.AsBoolean) then
  begin
   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Post;
  end
 else
  begin
   if fmPost.quAddressPost.State in [dsInsert,dsEdit] then
    fmPost.quAddressPost.Cancel;
  end
 finally
 fmEditAddressPost.Free;
 end;
end;

procedure TfmEditPost.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if not (fmPost.quAddressPost.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
                fmPost.quAddressPost.Delete;
              end;
            end;
 end;
end;

procedure TfmEditPost.RxDBGrid1Exit(Sender: TObject);
begin
 if (fmPost.quAddressPost.State in [dsInsert,dsEdit]) and
    (fmPost.quAddressPostAddress.AsString='') then
  fmPost.quAddressPost.Cancel;
end;

procedure TfmEditPost.PageControl1Change(Sender: TObject);
begin
 if PageControl1.ActivePage=tsExtension then
  begin
   fmEditPost.WindowState := wsMaximized;
   Screen.Cursor:=crHourGlass;
   quPostColnPrice.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
   quPostColnPrice.Open;

   DBGridEh1.Columns.Clear;
   with DBGridEh1.Columns.Add do
    begin
     FieldName:='CompanyName';
     Width:=170;
     Title.Caption:='Производитель';
    end;

   quColnPrice.Open;
   quColnPrice.First;
   while not quColnPrice.Eof do
    begin
     with DBGridEh1.Columns.Add do
      begin
       FieldName:='Coln'+AnsiReplaceStr(quColnPriceColnPriceNo.AsString,'-','_');
       Width:=Canvas.TextWidth(quColnPriceColnPriceNameShort.AsString)+5;
       Title.Caption:=quColnPriceColnPriceNameShort.AsString;
       Title.TitleButton:=True;
      end;
     quColnPrice.Next;
    end;
   Screen.Cursor:=crDefault;
  end
 else
  begin
   quPostColnPrice.Close;
   fmEditPost.WindowState := wsNormal;
  end;
end;


procedure TfmEditPost.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var
 CompanyNo,ColnNo:SmallInt;
 P:integer;
begin
 if (not DBGridEh1.ReadOnly) and
    (Application.MessageBox(PChar('Проставить колонку '+Column.Title.Caption+'?'),PChar(Column.Title.Caption),MB_YESNO or MB_DEFBUTTON2)=IDYES) then
  begin
   CompanyNo:=quPostColnPriceCompanyNo.AsInteger;
   quPostColnPrice.Close;

 {  fmPost.quWork.SQL.Clear;
   fmPost.quWork.SQL.Add('delete from PostColnPrice where PostNo=:PostNo');
   fmPost.quWork.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
   fmPost.quWork.ExecSQL;

   fmPost.quWork.SQL.Clear;
   fmPost.quWork.SQL.Add('insert into PostColnPrice '+
                         ' (PostNo,CompanyNo,ColnPrice ) '+
                         'select :PostNo,Company.CompanyNo,:ColnPrice '+
                         'from Company ');
   fmPost.quWork.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;    }

   ColnNo:=-1;
   P:=Pos('COLN',AnsiUpperCase(Column.FieldName));
   if P>0 then
    begin
     if Copy(Column.FieldName,5,1)='_' then
      ColnNo:=-1
     else
      ColnNo:=StrToInt(Copy(Column.FieldName,5,2));
    end;
 {  fmPost.quWork.ParamByName('ColnPrice').AsInteger:=ColnNo;
   fmPost.quWork.ExecSQL;    }

   spUpdatePostColnPrice.ParamByName('@PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
   spUpdatePostColnPrice.ParamByName('@CompanyNo').AsInteger:=0;
   spUpdatePostColnPrice.ParamByName('@ColnPrice').AsInteger:=ColnNo;
   spUpdatePostColnPrice.ParamByName('@UserNo').AsInteger:= Data.UserNo;
   spUpdatePostColnPrice.ParamByName('@Mode').AsInteger:=2;
   spUpdatePostColnPrice.ExecProc;

   quPostColnPrice.Open;
   quPostColnPrice.Locate('CompanyNo',CompanyNo,[]);
  end;
end;

procedure TfmEditPost.quPostColnPriceColn0Change(Sender: TField);
var
 i:integer;
 OldOnChange:TFieldNotifyEvent;
begin
 if Sender.AsBoolean then
  begin
   for i:=0 to quPostColnPrice.FieldCount-1 do
    begin
     if quPostColnPrice.Fields[i].DataType=ftBoolean then
      begin
       OldOnChange:=quPostColnPrice.Fields[i].OnChange;
       quPostColnPrice.Fields[i].OnChange:=nil;
       try
       if AnsiUpperCase(quPostColnPrice.Fields[i].FieldName)<>AnsiUpperCase(Sender.FieldName) then
        quPostColnPrice.Fields[i].AsBoolean:=False;
       finally
       quPostColnPrice.Fields[i].OnChange:=OldOnChange;
       end;
      end;
    end;
  end;
end;

procedure TfmEditPost.quPostColnPriceBeforePost(DataSet: TDataSet);
var
 i:integer;
 ColnPrice:String;
begin
 if quPostColnPrice.State=dsEdit then
  begin
   ColnPrice:='-2';
   for i:=0 to quPostColnPrice.FieldCount-1 do
    begin
     if (quPostColnPrice.Fields[i].DataType=ftBoolean) and quPostColnPrice.Fields[i].AsBoolean then
      begin
       if Copy(quPostColnPrice.Fields[i].FieldName,5,1)='_' then
        ColnPrice:='-1'
       else
        ColnPrice:=Copy(quPostColnPrice.Fields[i].FieldName,5,2);
      end;
    end;
   {quUpdatePostColnPrice.ParamByName('PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
   quUpdatePostColnPrice.ParamByName('CompanyNo').AsInteger:=quPostColnPriceCompanyNo.AsInteger;
   quUpdatePostColnPrice.ParamByName('ColnPrice').AsString:=ColnPrice;
   quUpdatePostColnPrice.ExecSQL;}

   spUpdatePostColnPrice.ParamByName('@PostNo').AsInteger:=fmPost.quPostPostNo.AsInteger;
   spUpdatePostColnPrice.ParamByName('@CompanyNo').AsInteger:=quPostColnPriceCompanyNo.AsInteger;
   spUpdatePostColnPrice.ParamByName('@ColnPrice').AsInteger:=StrToInt(ColnPrice);
   spUpdatePostColnPrice.ParamByName('@UserNo').AsInteger:= Data.UserNo;
   spUpdatePostColnPrice.ParamByName('@Mode').AsInteger:=1;
   spUpdatePostColnPrice.ExecProc;
  end;
end;

procedure TfmEditPost.DBGridEh1Exit(Sender: TObject);
begin
 if quPostColnPrice.State=dsEdit then
  quPostColnPrice.Post;
end;

procedure TfmEditPost.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmEditPost.RxDBGrid2DblClick(Sender: TObject);
begin
Contracts_;
end;

procedure TfmEditPost.quContractsTipContractChange(Sender: TField);
begin
 if quContracts.State=dsInsert then
  quContractsNameContract.AsString:=quContractsNameTipContractLC.AsString;
end;

procedure TfmEditPost.quContractsBeforeDelete(DataSet: TDataSet);
begin
 UpdateContracts.Apply(ukDelete);
end;

procedure TfmEditPost.quContractsBeforePost(DataSet: TDataSet);
 var lUpdateNom: Boolean;
begin
 quContractsNameTipContract.AsString:=quContractsNameTipContractLC.AsString;
 if quContracts.State=dsInsert then
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ContractNo) ContractNo from Contracts');
   quWork.Open;
   quContractsContractNo.AsInteger:=quWork.FieldByName('ContractNo').AsInteger+1;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select count(*) ContractCount from Contracts where DateContract = :DateContract and NomContract = :NomContract');
   quWork.ParamByName('DateContract').asDate := Date();
   quWork.ParamByName('NomContract').asString := quContractsNomContract.AsString;
   quWork.Open;
   if 0<>quWork.FieldByName('ContractCount').AsInteger then
     begin
        dmDataModule.spGetNomContract.Open;
        quContractsNomContract.AsString :=dmDataModule.spGetNomContractNomContract.AsString;
        dmDataModule.spGetNomContract.Close;
        lUpdateNom := True;
     end else lUpdateNom := False;
   quWork.Close;
   UpdateContracts.Apply(ukInsert);
   if lUpdateNom then
       Application.MessageBox('Был изменен номер договора на следующий!','Внимание', MB_OK);
  end
 else
  UpdateContracts.Apply(ukModify);
end;

procedure TfmEditPost.quContractsNewRecord(DataSet: TDataSet);
begin
 quContractsDateContract.AsDateTime:=Date();
 quContractsTipContract.AsInteger:=2;
 dmDataModule.spGetNomContract.Open;
 quContractsNomContract.AsString :=dmDataModule.spGetNomContractNomContract.AsString;
 dmDataModule.spGetNomContract.Close;
// quContracts.Post;
end;

procedure TfmEditPost.FormShow(Sender: TObject);
var i,j : integer;
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (dmDataModule.quGetUsersEnableEditCode.AsBoolean) then
    begin
      dePostNo.ReadOnly := False;
      dePostNo.Color := clWindow;
    end;
 dmDataModule.quTipsTara.Open;
 dmDataModule.quTipsTara.First;
 cbTipTara.Items.Clear;
 i:=1;
 while not dmDataModule.quTipsTara.Eof do
  begin
   j:=cbTipTara.Items.AddObject(dmDataModule.quTipsTaraNameTipTara.AsString,TTipTara.Create(dmDataModule.quTipsTaraTipTara.AsInteger,dmDataModule.quTipsTaraNameTipTara.AsString));
   if fmPost.quPostDefaultTipTaraNo.AsInteger=dmDataModule.quTipsTaraTipTara.AsInteger then
    begin
     i:=j;
    end;
   dmDataModule.quTipsTara.Next;
  end;
 cbTipTara.ItemIndex:=i;
end;

procedure TfmEditPost.cbTipTaraExit(Sender: TObject);
begin
if cbTipTara.Enabled then
 begin
  if  not (fmPost.quPost.State in [dsInsert,dsEdit]) then fmPost.quPost.Edit;
  fmPost.quPostDefaultTipTaraNo.AsInteger :=  TTipTara(cbTipTara.Items.Objects[cbTipTara.ItemIndex]).TipNo;
 end;
end;

procedure TfmEditPost.LockOKPO;
begin
 if fmPost.quPost.State in [dsInsert] then Exit;
 quWork.SQL.Clear();
 quWork.SQL.Add('select PostNo from NaklR    where PostNo = :PostNo union all ' +
                'select PostNo from NaklP    where PostNo = :PostNo union all ' +
                'select PostNo from PlatP_   where PostNo = :PostNo union all ' +
                'select PostNo from PlatR    where PostNo = :PostNo union all ' +
                'select PostNo from NaklRRet where PostNo = :PostNo' );
 quWork.ParamByName('PostNo').AsInteger := fmPost.quPostPostNo.AsInteger;
 quWork.Open;

 if (quWork.RecordCount > 0) and (Data.CodeAccess <> 1) then
  EditOKPO.ReadOnly := true;

 quWork.Close;
end;

procedure TfmEditPost.quPostToDelayGroupBeforeDelete(DataSet: TDataSet);
begin
 Abort;
end;

procedure TfmEditPost.quPostColnPriceBeforeDelete(DataSet: TDataSet);
begin
 Abort;
end;

procedure TfmEditPost.quPostToDelayGroupAfterEdit(DataSet: TDataSet);
begin
 DayDelayBank_OldValue :=  quPostToDelayGroupDayDelayBank.AsInteger;
 DayDelayKASSA_OldValue := quPostToDelayGroupDayDelayKASSA.AsInteger;

end;

procedure TfmEditPost.quPostToDelayGroupBeforePost(DataSet: TDataSet);
begin
 if quPostToDelayGroup.State <> dsInsert  then
  begin
   if (DayDelayBank_OldValue <> quPostToDelayGroupDayDelayBank.AsInteger)  then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (19, :PostNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('PostNo').AsInteger:= fmPost.quPostPostNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена отсрочка Банк по группе '+ quPostToDelayGroupDelayName.AsString+ ' по партнеру <'+fmPost.quPostName.AsString+'>' +
                                             ' c '+ IntToStr(DayDelayBank_OldValue)+ ' на '+quPostToDelayGroupDayDelayBank.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;

   if (DayDelayKASSA_OldValue <> quPostToDelayGroupDayDelayKASSA.AsInteger)  then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (19, :PostNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('PostNo').AsInteger:= fmPost.quPostPostNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена отсрочка КАССА по группе '+ quPostToDelayGroupDelayName.AsString+ ' по партнеру <'+fmPost.quPostName.AsString+'>'+
                                             ' c '+ IntToStr(DayDelayKASSA_OldValue)+ ' на '+quPostToDelayGroupDayDelayKASSA.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;
  end
end;

end.
