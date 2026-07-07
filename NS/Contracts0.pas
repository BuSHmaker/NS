unit Contracts0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,DB, DBTables,
  Menus, ActnList, ComCtrls, Grids, DBGrids, RXDBCtrl, ToolWin, frxClass,
  RxQuery, frxDBSet, GetDate0;

type
  TfmContracts = class(TForm)
    CoolBar1: TCoolBar;
    RxDBGrid1: TRxDBGrid;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acAdd: TAction;
    acEdit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    ToolButton1: TToolButton;
    acExit: TAction;
    acDel: TAction;
    N3: TMenuItem;
    ToolButton2: TToolButton;
    acPrint: TAction;
    frxDB1: TfrxDBDataset;
    N4: TMenuItem;
    acStoreCheck: TAction;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    acPrintDog: TAction;
    N13: TMenuItem;
    spStoreCheckForGroup: TStoredProc;
    frxDBStoreCheckForGroup: TfrxDBDataset;
    dsStoreCheckForGroup: TDataSource;
    acFilterPostavka: TAction;
    acFilterProdaga: TAction;
    acFilterMerchendayzing: TAction;
    acDisableFilter: TAction;
    frxDBStoreCheckForCompany: TfrxDBDataset;
    spStoreCheckForCompany: TStoredProc;
    dsStoreCheckForCompany: TDataSource;
    acPrintCompany: TAction;
    N14: TMenuItem;
    acCopy: TAction;
    N15: TMenuItem;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    procedure acEditExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acStoreCheckExecute(Sender: TObject);
    procedure acPrintDogExecute(Sender: TObject);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure SetFilterToTip(TipNo:integer);
    procedure acFilterPostavkaExecute(Sender: TObject);
    procedure acFilterProdagaExecute(Sender: TObject);
    procedure acFilterMerchendayzingExecute(Sender: TObject);
    procedure acDisableFilterExecute(Sender: TObject);
    procedure acPrintCompanyExecute(Sender: TObject);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure acCopyExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    SearchString:string;
    Period:TPeriodDate;
    EnableEditContractMerch:boolean;
    function MakeNomContract(NomContract:String):string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContracts: TfmContracts;
  procedure Contracts;
  function Contracts1:integer;
implementation

uses data, EditContract0,StoreChekForContract0,  SelectGroupSotrud0, utils,
  CopyContract0, SelNakl0;

{$R *.DFM}
function Contracts1: integer;
var s : string;
begin
 fmContracts:=TfmContracts.Create(Application);
 fmContracts.RxDBGrid1.Columns[1].Visible := False;
 s :=  dmDataModule.dsContracts.DataSet.FieldByName('Name').asString;
 if s <> '' then fmContracts.Caption := fmContracts.Caption + ' ('+s+')';
 fmContracts.Width := 349;
 try
 with fmContracts do
  begin
   fmContracts.ShowModal;
  end;
 finally
 Result := dmDataModule.quContracts.FieldByName('ContractNo').AsInteger;
 fmContracts.Free;
 end;
end;

procedure Contracts;
var
 RetSelNakl:TRetSelNakl;
 TmpSql : string;
begin

 RetSelNakl:=SelectNakl;
 if RetSelNakl.PostNo = -1 then Exit;
 fmContracts:=TfmContracts.Create(Application);
 try
 with fmContracts do
  begin
   dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
   dmDataModule.quGetUsers.Open;
   EnableEditContractMerch := dmDataModule.quGetUsersEnableEditContractMerch.AsBoolean;
   dmDataModule.quGetUsers.Close;

   dmDataModule.quContracts.Close;
   if (EnableEditContractMerch) then
    TmpSql := '0=0'
   else  begin
    TmpSql := 'TipContracts.TipContract <> 3';
    acFilterMerchendayzing.Enabled:=false;
   end;

   if RetSelNakl.PostNo>0 then
     TmpSql:=TmpSql+' and (Contracts.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

   if (RetSelNakl.DateBegin>0) then
      begin
       if Length(TmpSql)>0 then
        TmpSql:=TmpSql+' and ';
        TmpSql:=TmpSql+' (Contracts.DateContract>=:DateBegin) and (Contracts.DateContract<=:DateEnd) ';
      end;
   dmDataModule.quContracts.MacroByName('_where').AsString:=TmpSql;
   if (RetSelNakl.DateBegin>0) then
    begin
     dmDataModule.quContracts.Prepare;
     dmDataModule.quContracts.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     dmDataModule.quContracts.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   dmDataModule.quContracts.Open;
   fmContracts.ShowModal;
  end;
 finally
 dmDataModule.quContracts.Close;
 fmContracts.Free;
 end;
end;

procedure TfmContracts.acEditExecute(Sender: TObject);
begin
 dmDataModule.quContracts.Edit;
 EditContract;
end;

procedure TfmContracts.acAddExecute(Sender: TObject);
begin
 dmDataModule.quContracts.Append;
 EditContract;
end;

procedure TfmContracts.acExitExecute(Sender: TObject);
begin
 fmContracts.Close;
end;

procedure TfmContracts.acDelExecute(Sender: TObject);
begin
 if (not dmDataModule.quContracts.IsEmpty) and (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES) then
  dmDataModule.quContracts.Delete;
end;

procedure TfmContracts.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
 var ContractNo:integer;
begin
with dmDataModule do
 begin
   Screen.Cursor:=crHourGlass;
   ContractNo:=quContractsContractNo.AsInteger;
   quContracts.Close;
   case ACol of
    0:quContracts.MacroByName('_order').AsString:='ContractNo';
    1:quContracts.MacroByName('_order').AsString:='NomContract';
    2:quContracts.MacroByName('_order').AsString:='Name';
    3:quContracts.MacroByName('_order').AsString:='DateContract,NomContract';
    4:quContracts.MacroByName('_order').AsString:='NameContract';
    5:quContracts.MacroByName('_order').AsString:='AddressPost.Address';
   end;
   quContracts.Prepare;
   quContracts.Open;
   quContracts.Locate('ContractNo',ContractNo,[]);
   Screen.Cursor:=crDefault;
 end;
end;

procedure TfmContracts.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var Found:boolean;
begin
 if (Key in Data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if RxDBGrid1.Columns[1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  fmContracts.SearchString:='';
end;

procedure TfmContracts.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
with dmDataModule do
 case Key of
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          Rec:=quContracts.Bookmark;
          quContracts.DisableControls;
          quContracts.First;
          while not quContracts.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            quContracts.Next;
           end;
          quContracts.Bookmark:=Rec;
          quContracts.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quContracts.Bookmark;
               quContracts.DisableControls;
               quContracts.First;
               while not quContracts.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 quContracts.Next;
                end;
               quContracts.Bookmark:=Rec;
               quContracts.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=quContracts.Bookmark;
               quContracts.DisableControls;
               quContracts.First;
               while not quContracts.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 quContracts.Next;
                end;
               quContracts.Bookmark:=Rec;
               quContracts.EnableControls;
             end;
  VK_RETURN: acEdit.Execute;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmContracts.acPrintExecute(Sender: TObject);
var sResult : string;
    i : integer;
begin
   sResult := '';
   if RxDBGrid1.SelectedRows.Count>0 then
    begin
     sResult:='(';
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       dmDataModule.quContracts.Bookmark:=RxDBGrid1.SelectedRows[i];
       sResult:=sResult+dmDataModule.quContractsContractNo.AsString+',';
      end;
     sResult:=Copy(sResult,1,Length(sResult)-1);
     sResult:=sResult+')';
    end;
 if sResult <> '' then
 begin
   dmDataModule.quContracts.Close;
   dmDataModule.quContracts.MacroByName('_where').asString := 'ContractNo in '+sResult;
   dmDataModule.quContracts.Prepare;
   dmDataModule.quContracts.Open;
   dmDataModule.quContracts.DisableControls;
   try
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Contract0.fr3');
   frxReport1.ShowReport;
   finally
   dmDataModule.quContracts.EnableControls;
   dmDataModule.quContracts.Close;
   dmDataModule.quContracts.MacroByName('_where').asString := '0=0';
   dmDataModule.quContracts.Prepare;
   dmDataModule.quContracts.Open;
   end;
 end
 else Application.MessageBox('Выберите договора  для печати !','Внимание!',MB_OK);
end;

procedure TfmContracts.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:= 'Список договоров';
  end;
end;


procedure TfmContracts.acStoreCheckExecute(Sender: TObject);
begin
// StoreCheckForContract(dmDataModule.quContractsContractNo.AsInteger,dmDataModule.quContractsDateContract.AsDateTime,Date);
end;

procedure TfmContracts.acPrintDogExecute(Sender: TObject);
var
 Period:TPeriodDate;
 GroupsSotrud: string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;
   spStoreCheckForGroup.ParamByName('@DateBegin').AsDate:=Period[1];
   spStoreCheckForGroup.ParamByName('@DateEnd').AsDate:=Period[2];
   spStoreCheckForGroup.ParamByName('@GroupNo').AsString:=GroupsSotrud;
   spStoreCheckForGroup.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'StoreCheckForGroup0.fr3');
   frxReport2.ShowReport;
   spStoreCheckForGroup.Close;
end;

procedure TfmContracts.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then  ParValue:='Договора по группам менеджеров';
end;

procedure TfmContracts.SetFilterToTip(TipNo: integer);
begin
  dmDataModule.quContracts.Close;
  dmDataModule.quContracts.MacroByName('_where').AsString:='Contracts.TipContract = '+IntToStr(TipNo);
  dmDataModule.quContracts.Open;
  acStoreCheck.Enabled := (dmDataModule.quContractsTipContract.AsInteger =  3);
end;

procedure TfmContracts.acFilterPostavkaExecute(Sender: TObject);
begin
  SetFilterToTip(1);
end;

procedure TfmContracts.acFilterProdagaExecute(Sender: TObject);
begin
  SetFilterToTip(2);
end;

procedure TfmContracts.acFilterMerchendayzingExecute(Sender: TObject);
begin
  SetFilterToTip(3);
end;

procedure TfmContracts.acDisableFilterExecute(Sender: TObject);
var Tmp:string;
begin
  dmDataModule.quContracts.Close;
  if (EnableEditContractMerch) then
   Tmp := '0=0'
  else  begin
   Tmp := 'TipContracts.TipContract <> 3';
   acFilterMerchendayzing.Enabled:=false;
  end;

  dmDataModule.quContracts.MacroByName('_where').AsString:=Tmp;
  dmDataModule.quContracts.Open;
end;

procedure TfmContracts.acPrintCompanyExecute(Sender: TObject);
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
   spStoreCheckForCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spStoreCheckForCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spStoreCheckForCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'StoreCheckForCompany0.fr3');
   frxReport3.ShowReport;
   spStoreCheckForCompany.Close;
end;

procedure TfmContracts.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then  ParValue:='Объемы продаж по производителям c ' +
    DateToStr(Period[1])+ ' по '+DateToStr(Period[2]) ;
end;

procedure TfmContracts.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 // CellBorder(1,RxDBGrid1, Rect);
end;

procedure TfmContracts.acCopyExecute(Sender: TObject);
var NewContractNo,i : integer;
    NomContract : string;
begin
with dmDataModule do
 begin
   NewContractNo := quContractsContractNo.AsInteger;
   if RxDBGrid1.SelectedRows.Count>0 then
       begin
        for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
        begin
         quContracts.Bookmark:=RxDBGrid1.SelectedRows[i];
         NomContract := MakeNomContract(quContractsNomContract.AsString);
         NewContractNo := CopyContractSQL(quContractsContractNo.AsInteger,NomContract,Date());
        end;
         quContracts.Close;
         quContracts.MacroByName('_order').AsString:='NomContract';
         quContracts.Prepare;
       end
       else
        begin
         NewContractNo := CopyContract(quContractsContractNo.AsInteger,MakeNomContract(quContractsNomContract.asString));
         quContracts.Close;
        end;
   quContracts.Open;
   quContracts.Locate('ContractNo',NewContractNo ,[]);
 end;
end;


function TfmContracts.MakeNomContract(NomContract: String): string;
var Part, sNum : string;
    Num : integer;
begin
 Result := Copy(NomContract, 1, Length(NomContract)-2);
 Part := Copy(NomContract, Length(NomContract)-1, 2);
 Num := StrToIntDef(Part,999);
 if Num = 999 then Result := Result + 'копия'
              else
              begin
               if Num = 12 then Num := 1
                           else Num := Num+1;
               if Num < 10 then sNum := '0'+IntToStr(Num)
                           else sNum := IntToStr(Num);
               Result := Result + sNum;
              end;
end;



procedure TfmContracts.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCopy.Enabled := (dmDataModule.quContractsTipContract.AsInteger =  3) and EnableEditContractMerch;
end;

end.
