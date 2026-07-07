unit Contracts1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,DB, DBTables,
  Menus, ActnList, ComCtrls, Grids, DBGrids, RXDBCtrl, ToolWin, frxDBSet, frxClass;

type
  TfmContracts_ = class(TForm)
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
    acPrint: TAction;
    N4: TMenuItem;
    ToolButton2: TToolButton;
    frxDBContracts: TfrxDBDataset;
    frxReport1: TfrxReport;
    quWork: TQuery;
    procedure acEditExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    PostNo : integer;
    ContractNo : integer;
    SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContracts_: TfmContracts_;
  function Contracts_:integer;
implementation

uses data, EditContract1,EditPost, post;

{$R *.DFM}
function Contracts_: integer;
var s : string;
begin
 fmContracts_:=TfmContracts_.Create(Application);
 fmContracts_.acAdd.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
 fmContracts_.acDel.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;

 s :=  fmEditPost.dsContracts.DataSet.FieldByName('Name').asString;
 fmContracts_.PostNo := fmEditPost.quContractsPostNo.AsInteger;
 if s <> '' then fmContracts_.Caption := fmContracts_.Caption + ' ('+s+')';
 try
 with fmContracts_ do
  begin
   fmContracts_.ShowModal;
  end;
 finally
 Result := fmEditPost.quContracts.FieldByName('ContractNo').AsInteger;
 fmContracts_.Free;
 end;
end;

procedure TfmContracts_.acEditExecute(Sender: TObject);
var lNotActive : Boolean;
begin
 lNotActive := False;
 ContractNo := fmEditPost.quContracts.FieldByName('ContractNo').AsInteger;
 if not dmDataModule.quContracts.Active then
                                         begin
                                          lNotActive := True;
                                          dmDataModule.quContracts.Open;
                                         end;
 dmDataModule.quContracts.Locate('ContractNo',ContractNo,[]);
 fmEditPost.quContracts.Edit;
 EditContract_;
 fmEditPost.quContracts.Locate('ContractNo',ContractNo,[]);

 if lNotActive then dmDataModule.quContracts.Close;
end;

procedure TfmContracts_.acAddExecute(Sender: TObject);
begin
 // ------------ 14.11.2014 --------------
 if fmPost.quPostPostNo.AsInteger=0 then begin
  ShowMessage('Нет фактических адресов. Создание договора невозможно');
  exit;
 end;
 try
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT * FROM AddressPost WHERE PostNo= :PostNo ');
 quWork.ParamByName('PostNo').AsInteger := fmPost.quPostPostNo.AsInteger;
 quWork.Open;
 if quWork.RecordCount = 0 then begin
  ShowMessage('Нет фактических адресов. Создание договора невозможно');
  exit;
 end;
 finally
 quWork.Close;
 end;
 // ------------ 14.11.2014 конец --------------

 fmEditPost.quContracts.Append;
 fmEditPost.quContractsPostNo.AsInteger := PostNo;
 EditContract_;
end;

procedure TfmContracts_.acExitExecute(Sender: TObject);
begin
 fmContracts_.Close;
end;

procedure TfmContracts_.acDelExecute(Sender: TObject);
begin
 if (not fmEditPost.quContracts.IsEmpty) and (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES) then
  fmEditPost.quContracts.Delete;
end;

procedure TfmContracts_.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
 var ContractNo:integer;
begin
with fmEditPost do
 begin
   Screen.Cursor:=crHourGlass;
   ContractNo:=quContractsContractNo.AsInteger;
   quContracts.Close;
   case ACol of
    0:quContracts.MacroByName('_order').AsString:='ContractNo';
    1:quContracts.MacroByName('_order').AsString:='DateContract';
    2:quContracts.MacroByName('_order').AsString:='NomContract';
    3:quContracts.MacroByName('_order').AsString:='NameContract';
    4:quContracts.MacroByName('_order').AsString:='AddressPost.Address';
   end;
   quContracts.Prepare;
   quContracts.Open;
   quContracts.Locate('ContractNo',ContractNo,[]);
   Screen.Cursor:=crDefault;
 end;
end;

procedure TfmContracts_.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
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
   if RxDBGrid1.Columns[2].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  fmContracts_.SearchString:='';
end;

procedure TfmContracts_.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Rec : string;  
begin
 case Key of
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          Rec:=fmEditPost.quContracts.Bookmark;
          fmEditPost.quContracts.DisableControls;
          fmEditPost.quContracts.First;
          while not fmEditPost.quContracts.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            fmEditPost.quContracts.Next;
           end;
          fmEditPost.quContracts.Bookmark:=Rec;
          fmEditPost.quContracts.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=fmEditPost.quContracts.Bookmark;
               fmEditPost.quContracts.DisableControls;
               fmEditPost.quContracts.First;
               while not fmEditPost.quContracts.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 fmEditPost.quContracts.Next;
                end;
               fmEditPost.quContracts.Bookmark:=Rec;
               fmEditPost.quContracts.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=fmEditPost.quContracts.Bookmark;
               fmEditPost.quContracts.DisableControls;
               fmEditPost.quContracts.First;
               while not fmEditPost.quContracts.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 fmEditPost.quContracts.Next;
                end;
               fmEditPost.quContracts.Bookmark:=Rec;
               fmEditPost.quContracts.EnableControls;
             end;

  VK_RETURN: acEdit.Execute;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmContracts_.acPrintExecute(Sender: TObject);
var sResult,TmpStr : string;
    i : integer;
begin
   sResult := '';
   if RxDBGrid1.SelectedRows.Count=0 then
    RxDBGrid1.SelectAll;
   if RxDBGrid1.SelectedRows.Count>0 then
    begin
     sResult:='(';
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       fmEditPost.quContracts.Bookmark:=RxDBGrid1.SelectedRows[i];
       sResult:=sResult+fmEditPost.quContractsContractNo.AsString+',';
      end;
     sResult:=Copy(sResult,1,Length(sResult)-1);
     sResult:=sResult+')';
    end;

 if sResult <> '' then
 begin
   with fmEditPost do
    begin
     quContracts.Close;
     quContracts.MacroByName('_where').asString := 'ContractNo in '+sResult;
     quContracts.Prepare;
     quContracts.Open;
     quContracts.DisableControls;
    end;
   try
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Contract1.fr3');
   frxReport1.ShowReport;
   finally
   with fmEditPost do
    begin
     quContracts.EnableControls;
     quContracts.Close;
     dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
     dmDataModule.quGetUsers.Open;
     if (not dmDataModule.quGetUsersEnableEditContractMerch.AsBoolean) then
         TmpStr:=' and TipContracts.TipContract <> 3';
     quContracts.MacroByName('_where').asString := 'Contracts.PostNo = '+IntToStr(fmPost.quPostPostNo.AsInteger)+TmpStr;
     dmDataModule.quGetUsers.Close;
     quContracts.Prepare;
     quContracts.Open;
    end;
   end;
 end
 else Application.MessageBox('Выберите договора  для печати !','Внимание!',MB_OK);
end;
procedure TfmContracts_.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:= 'Список договоров '+fmEditPost.dsContracts.DataSet.FieldByName('Name').asString;  end;
end;

procedure TfmContracts_.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
// acAdd.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
// acDel.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
end;

end.
