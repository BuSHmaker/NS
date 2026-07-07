unit ImportKBNew0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Db, RxMemDS, Grids, DBGrids, RXDBCtrl, ComCtrls, ToolWin,
  DBTables, Menus, StdCtrls, DBGridEh;

type
  TfmImportKBNew = class(TForm)
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    RxDBGrid1: TDBGridEH;
    taImport: TRxMemoryData;
    taImportNom: TStringField;
    taImportNamePost: TStringField;
    taImportDatePlat: TDateField;
    taImportSumma: TBCDField;
    taImportTip: TSmallintField;
    dsImport: TDataSource;
    taImportNameTip: TStringField;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    taImportNP: TStringField;
    taImportOKPO: TStringField;
    quPost: TQuery;
    quPostPostNo: TIntegerField;
    quPostName: TStringField;
    quPostOKPO: TStringField;
    taImportNamePostSelf: TStringField;
    acSetPost: TAction;
    PopupMenu1: TPopupMenu;
    N2: TMenuItem;
    taImportPostNo: TSmallintField;
    quWork: TQuery;
    ProgressBar1: TProgressBar;
    acDelete: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    acOpenImport: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    cbBanks: TComboBox;
    acEdit: TAction;
    cbRS: TComboBox;
    ToolButton2: TToolButton;
    Label1: TLabel;
    ToolButton5: TToolButton;
    Label2: TLabel;
    ToolButton6: TToolButton;
    taImportRSSelf: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure taImportCalcFields(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acSetPostExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acOpenImportExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbBanksChange(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure acEditExecute(Sender: TObject);
    procedure cbRSChange(Sender: TObject);
    procedure taImportFilterRecord(DataSet: TDataSet; var Accept: Boolean);
  private
    { Private declarations }
    NameDll,ImportParam0:string;
    BankNo:SmallInt;
  public
    { Public declarations }
  end;
type
  TInfoBank=class(TObject)
   BankNo:SmallInt;
   ImportDll:string;
   ImportParam0:string;
   constructor Create(fBankNo:SmallInt;fImportDll,fImportParam0:string);
   //destructor Destroy:override;
end;

var
  fmImportKBNew: TfmImportKBNew;
  procedure ImportKBNew;

implementation

uses Data, GetDate0, post, EditPost, EditImportKB0;

{$R *.DFM}

procedure ImportKBNew;
begin

 Screen.Cursor:=crHourGlass;
 fmImportKBNew:=TfmImportKBNew.Create(Application);
 try
 with fmImportKBNew do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select BankNo,NameBank,ImportDll,ImportParam0 '+
                  'from Banks '+
                  'order by NameBank');
   cbBanks.Items.Clear;

   quWork.Open;
   while not quWork.Eof do
    begin
     cbBanks.Items.AddObject(quWork.FieldByName('NameBank').AsString,
                             TInfoBank.Create(quWork.FieldByName('BankNo').AsInteger,
                                              quWork.FieldByName('ImportDll').AsString,
                                              quWork.FieldByName('ImportParam0').AsString));
     quWork.Next;
    end;
   quWork.Close;
   if cbBanks.Items.Count>0 then
    begin
     cbBanks.ItemIndex:=0;
     cbBanksChange(nil);
    end;
  end;
 fmImportKBNew.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmImportKBNew.taImport.Close;
 fmImportKBNew.quPost.Close;
 fmImportKBNew.Free;
 end;
end;

procedure TfmImportKBNew.cbBanksChange(Sender: TObject);
begin
 NameDll:=TInfoBank(cbBanks.Items.Objects[cbBanks.ItemIndex]).ImportDll;
 ImportParam0:=TInfoBank(cbBanks.Items.Objects[cbBanks.ItemIndex]).ImportParam0;
 BankNo:=TInfoBank(cbBanks.Items.Objects[cbBanks.ItemIndex]).BankNo;
 cbRS.Items.Clear;
 if Data.CodeAccess=1 then
  cbRS.Items.Add('Все Р/С');
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select RS from BanksRS where BankNo=:BankNo');
 quWork.ParamByName('BankNo').AsInteger:=BankNo;
 quWork.Open;
 while not quWork.Eof do
  begin
   cbRS.Items.Add(quWork.FieldByName('RS').AsString);
   quWork.Next;
  end;
 quWork.Close;
 if cbRS.Items.Count>0 then
  cbRS.ItemIndex:=0;
 taImport.Close;
 quPost.Close;
end;


constructor TInfoBank.Create(fBankNo:SmallInt;fImportDll,fImportParam0:string);
begin
 BankNo:=fBankNo;
 ImportDll:=fImportDll;
 ImportParam0:=fImportParam0;
end;

procedure TfmImportKBNew.acExitExecute(Sender: TObject);
begin
 fmImportKBNew.Close;
end;

procedure TfmImportKBNew.taImportCalcFields(DataSet: TDataSet);
begin
 if taImportTip.AsInteger=1 then
  taImportNameTip.AsString:='Д';
 if taImportTip.AsInteger=-1 then
  taImportNameTip.AsString:='К';

end;

procedure TfmImportKBNew.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acSetPost.Enabled:=(taImport.Active) and (not taImport.IsEmpty) and (taImportPostNo.AsInteger=0);
 acDelete.Enabled:=(taImport.Active)  and (not taImport.IsEmpty);
 acOpenImport.Enabled:=NameDll<>'';
end;

procedure TfmImportKBNew.acSetPostExecute(Sender: TObject);
var
 RetPost:TRetPost;
begin
 RetPost:=Post.EditPost(True,True);
 if (RetPost.OKPO<>'') and
    (RetPost.OKPO<>taImportOKPO.AsString) then
  begin
   ShowMessage('У '+RetPost.NamePost+' другой код ОКПО!');
   exit;
  end;

 if RetPost.PostNo>0 then
  begin
   if Application.MessageBox(PChar('Назначить '+RetPost.NamePost+' тот же код ОКПО что и у '+taImportNamePost.AsString),'Клиент банк',MB_YESNO)=ID_YES then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('update Post set OKPO=:OKPO where PostNo=:PostNo');
     quWork.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
     quWork.ParamByName('OKPO').AsString:=taImportOKPO.AsString;
     quWork.ExecSQL;

     quPost.Close;
     quPost.Open;

     taImportNamePostSelf.RefreshLookupList;
    end;
  end;
end;

procedure TfmImportKBNew.acDeleteExecute(Sender: TObject);
begin
 taImport.Delete;
end;

procedure TfmImportKBNew.acOpenImportExecute(Sender: TObject);
type
 TOpenImportKB    = function (PathValue:ShortString):SmallInt;StdCall;
 TCloseImportKB   = function ():SmallInt;StdCall;
 TFetchFromKB     = function ():SmallInt;StdCall;
 TReadValueFromKB = function (ParName:ShortString):ShortString;StdCall;
var
 nLib:THandle;
 OpenImportKB:TOpenImportKB;
 CloseImportKB:TCloseImportKB;
 FetchFromKB:TFetchFromKB;
 ReadValueFromKB:TReadValueFromKB;
 i:integer;
begin
 nLib:=LoadLibrary(PChar(NameDll));
 if nLib<=0 then
  begin
   ShowMessage('Ошибка загрузки '+NameDLL);
   exit;
  end;
 Screen.Cursor:=crHourGlass;
 try
 OpenImportKB:=TOpenImportKB(GetProcAddress(nLib,'OpenImportKB'));
 CloseImportKB:=TCloseImportKB(GetProcAddress(nLib,'CloseImportKB'));
 FetchFromKB:=TFetchFromKB(GetProcAddress(nLib,'FetchFromKB'));
 ReadValueFromKB:=TReadValueFromKB(GetProcAddress(nLib,'ReadValueFromKB'));
 if (not Assigned(OpenImportKB))  or
    (not Assigned(CloseImportKB)) or
    (not Assigned(FetchFromKB))   or
    (not Assigned(ReadValueFromKB)) then
  begin
   raise Exception.Create('Ошибка загрузки функции из DLL');
  end;
 ProgressBar1.Visible:=False;
 quPost.Open;
 taImport.DisableControls;
 taImport.Close;
 taImport.Open;

 if OpenImportKB(ImportParam0)<>0 then
  begin
   raise EInOutError.Create('Ошибка открытия '+ImportParam0);
  end;

 while (FetchFromKB=0) do
  begin
   taImport.Append;
   for i:=0 to taImport.FieldCount-1 do
    taImport.Fields[i].AsString:=ReadValueFromKB(taImport.Fields[i].FieldName);
   taImport.Post;

   //Проверка на принятость
   if (taImportTip.AsInteger=1) or
      (taImportTip.AsInteger=-1) then
   begin
   quWork.SQL.Clear;
   if taImportTip.AsInteger=1 then
    begin
     quWork.SQL.Add('select PlatNo from PlatP where PostNo=:PostNo and DatePlat=:DatePlat and Summa=:Summa and Buh=2' );
    end;
   if taImportTip.AsInteger=-1 then
    begin
     quWork.SQL.Add('select PlatNo from PlatR where PostNo=:PostNo and DatePlat=:DatePlat and Summa=:Summa and Buh=2' );
    end;
   quWork.ParamByName('PostNo').AsInteger:=taImportPostNo.AsInteger;
   quWork.ParamByName('DatePlat').AsDate:=taImportDatePlat.AsDateTime;
   quWork.ParamByName('Summa').AsCurrency:=taImportSumma.AsCurrency;
   quWork.Open;

   if not quWork.IsEmpty then
    taImport.Delete;
   quWork.Close;
   end;
   ////
  end;
 taImport.SortOnFields('Tip;DatePlat');
 taImport.EnableControls;
 CloseImportKB;
 finally
 FreeLibrary(nLib);
 Screen.Cursor:=crDefault;
 end;
 RxDBGrid1.SetFocus;
end;

procedure TfmImportKBNew.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to cbBanks.Items.Count-1 do
  cbBanks.Items.Objects[i].Free;
end;

procedure TfmImportKBNew.RxDBGrid1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
 if not(gdSelected in State) and
    (taImportPostNo.AsInteger=0) then
  AFont.Color:=clRed;
end;

procedure TfmImportKBNew.acEditExecute(Sender: TObject);
begin
 EditImportKB;
end;

procedure TfmImportKBNew.cbRSChange(Sender: TObject);
begin
 taImport.Filtered:=False;
 if Pos('Все',cbRS.Text)=0 then
  taImport.Filtered:=True;
end;

procedure TfmImportKBNew.taImportFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=taImportRSSelf.AsString=cbRS.Text;
end;

end.
