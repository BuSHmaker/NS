unit Setup0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, IniFiles, ExtCtrls, ComCtrls, Mask, ToolEdit, CurrEdit,
  Db, DBTables, frxDesgn, frxClass;

type
  TfmSetup = class(TForm)
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Bevel1: TBevel;
    pcSetup: TPageControl;
    tsPrice: TTabSheet;
    Memo1: TMemo;
    Label1: TLabel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    btnApply: TBitBtn;
    tsCommon: TTabSheet;
    tsDataBase: TTabSheet;
    Label2: TLabel;
    edAliasName: TEdit;
    Label3: TLabel;
    edServer: TEdit;
    Label4: TLabel;
    edAppTitle: TEdit;
    Label5: TLabel;
    edFirm: TEdit;
    quPost: TQuery;
    quPostName: TStringField;
    btnFirm: TButton;
    Label7: TLabel;
    edLastPotr: TEdit;
    btnLastPotr: TButton;
    Label8: TLabel;
    edVnesok: TEdit;
    btnVnesok: TButton;
    tsRegim: TTabSheet;
    rgAutoDelZakaz: TRadioGroup;
    rgAutoTara: TRadioGroup;
    rgVidTaraNakl: TRadioGroup;
    rgBlankTT: TRadioGroup;
    tsPath: TTabSheet;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    dePathForPictures: TDirectoryEdit;
    dePathContracts: TDirectoryEdit;
    feFileNameContract1: TFilenameEdit;
    feFileNameContract3: TFilenameEdit;
    feFileNameContract2: TFilenameEdit;
    tsBuh: TTabSheet;
    tsEquipment: TTabSheet;
    tsBlocks: TTabSheet;
    GroupBox1: TGroupBox;
    Label15: TLabel;
    edPoint: TCurrencyEdit;
    Label9: TLabel;
    cedPortCash: TCurrencyEdit;
    Label16: TLabel;
    cedBaudCash: TCurrencyEdit;
    Label17: TLabel;
    cbxCashName: TComboBox;
    GroupBox2: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    cedPortBarCode: TCurrencyEdit;
    cedBaudBarCode: TCurrencyEdit;
    label100: TLabel;
    edFIONaklNDSRet: TEdit;
    gbActTara: TGroupBox;
    cedSrok: TCurrencyEdit;
    Label18: TLabel;
    Label21: TLabel;
    cedLastSrok: TCurrencyEdit;
    Label22: TLabel;
    Label23: TLabel;
    edTitul: TEdit;
    Label24: TLabel;
    cbxedBuhUser: TComboEdit;
    Label26: TLabel;
    cbxedDirUser: TComboEdit;
    Label25: TLabel;
    quUsers: TQuery;
    GroupBox3: TGroupBox;
    Label30: TLabel;
    cedCountSD: TCurrencyEdit;
    Label31: TLabel;
    cedCountD: TCurrencyEdit;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    GroupBox4: TGroupBox;
    Label27: TLabel;
    cedCountKASSANaklR: TCurrencyEdit;
    Label28: TLabel;
    quUsersFIO: TStringField;
    tsConst: TTabSheet;
    cedTimeUnLoad: TCurrencyEdit;
    Label35: TLabel;
    edVinesok: TEdit;
    Label36: TLabel;
    btnVinesok: TButton;
    Label37: TLabel;
    dePathForFR3: TDirectoryEdit;
    rgInsertHistoryDocPrint: TRadioGroup;
    rgMultiBase: TRadioGroup;
    rgPrintNalogNakl: TRadioGroup;
    Label38: TLabel;
    edAddress: TEdit;
    btnAddress: TButton;
    quAddressPost: TQuery;
    quAddressPostAddress: TStringField;
    frxDesigner1: TfrxDesigner;
    frxReport1: TfrxReport;
    tsTTN: TTabSheet;
    quSetup: TQuery;
    dsSetup: TDataSource;
    UpdateSetup: TUpdateSQL;
    GroupBox5: TGroupBox;
    Label42: TLabel;
    edTTN_Buh: TEdit;
    Label43: TLabel;
    edTTN_resolution: TEdit;
    Label44: TLabel;
    edTTN_pass: TEdit;
    GroupBox6: TGroupBox;
    Label39: TLabel;
    edFIONaklR: TEdit;
    Label40: TLabel;
    edWorkNaklR: TEdit;
    Label41: TLabel;
    edPlace: TEdit;
    edTTN_Text: TEdit;
    edCarrier: TEdit;
    Label6: TLabel;
    btnCarrier: TButton;
    quWork: TQuery;
    Label45: TLabel;
    rgSvedOrder: TRadioGroup;
    Label46: TLabel;
    dePathDocFoto: TDirectoryEdit;
    edBaseID: TCurrencyEdit;
    Label29: TLabel;
    Label47: TLabel;
    dePathTPFoto: TDirectoryEdit;
    Label48: TLabel;
    edGroupDistr: TCurrencyEdit;
    edInternetShop: TEdit;
    btnInternetShop: TButton;
    Label49: TLabel;
    quSetupSetupNo: TSmallintField;
    quSetupSetupName: TStringField;
    quSetupValueInt: TSmallintField;
    quSetupValueStr: TStringField;
    quSetupComment: TStringField;
    procedure btnApplyClick(Sender: TObject);
    procedure btnFirmClick(Sender: TObject);
    procedure btnCarrierClick(Sender: TObject);
    procedure btnLastPotrClick(Sender: TObject);
    procedure btnVnesokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbxedDirUserButtonClick(Sender: TObject);
    procedure cbxedBuhUserChange(Sender: TObject);
    procedure edAliasNameChange(Sender: TObject);
    procedure btnVinesokClick(Sender: TObject);
    procedure btnAddressClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quSetupBeforePost(DataSet: TDataSet);
    procedure edBaseIDExit(Sender: TObject);
    procedure btnInternetShopClick(Sender: TObject);
  private
//    TTN_1,TTN_2,TTN_3:string;
    procedure SaveSetup;
    procedure ReadSetup;
    procedure SelectFromPost(var Edit:TEdit; var PostNo : integer);
    procedure SelectFromAddress(var Edit:TEdit; iPostNo : integer; var iAddressNo : integer);
    function  FindPostName(PostNo:integer):string;
    function  FindAddressName(AddressNo, PostNo:integer):string;
    function  FindUserName(UserNo:integer):string;
    procedure UnVisibleAllPages;
    function CashNameIndex(CashName:string) : integer;
    procedure Editing;
    { Private declarations }
  public
    Mode : Byte;
    LastPotrNo,VnesokNo,VinesokNo, FirmNo, CarrierNo, AddressNo,
    DirUserNo, BuhUserNo, InternetShopNo : integer;
    { Public declarations }
  end;

var
  fmSetup: TfmSetup;
  procedure Setup(Mode:Byte);
implementation

uses data, SelectPosts0, SelNaklForReestr0, SelectUser0, setuppwd,
  SelectAddress0;

{$R *.DFM}
procedure Setup(Mode:Byte);
begin
 try
 fmSetup:=TfmSetup.Create(Application);
 fmSetup.Mode := Mode;
 fmSetup.ReadSetup;
 if fmSetup.ShowModal=mrOk then  fmSetup.SaveSetup;
 finally
   fmSetup.Free;
 end;
end;

{ TfmSetup }

procedure TfmSetup.ReadSetup;
var
 Ini:TIniFile;
begin
   ChDir(ExtractFilePath(ParamStr(0)));
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   // Шапка прайса
   Memo1.Lines.Clear;
   try
    Memo1.Lines.LoadFromFile('Title.txt');
   except
    Memo1.Lines.Clear;
   end;

   // База данных
   edAliasName.Text := INI.ReadString('Options','AliasName','NSLtd');
   edServer.Text := INI.ReadString('Options','Server','XEON');

   // Общие настройки
   edAppTitle.Text := INI.ReadString('Options','AppTitle','Учет товара');

   // Конечный потребитель
   LastPotrNo := INI.ReadInteger('Options','LastPotr',1);
   edLastPotr.Text := FindPostName(LastPotrNo);

     // ВНЕСОК
     VnesokNo := INI.ReadInteger('Options','VnesokNo',1);
     edVnesok.Text := FindPostName(VnesokNo);

     // ВЫНЕСОК
     VinesokNo := INI.ReadInteger('Options','VinesokNo',1);
     edVinesok.Text := FindPostName(VinesokNo);

    //PointNo
     edPoint.Value := INI.ReadInteger('Options','PointNo',1);


    // Автоудаление заказа
     rgAutoDelZakaz.ItemIndex:=INI.ReadInteger('Options','AutoDelZakaz',0);

    // Автодобавление тары
     rgAutoTara.ItemIndex:=INI.ReadInteger('Options','AutoTara',0);

    // Вход с выбором базы данных
     rgMultiBase.ItemIndex:=INI.ReadInteger('Options','MultiBase',0);

    // Вид тарной накладной
     rgVidTaraNakl.ItemIndex:=INI.ReadInteger('Options','VidTaraNakl',0);

    // Печати налоговых накладных в пакете документов
     rgPrintNalogNakl.ItemIndex:=INI.ReadInteger('Options','PrintNalogNakl',1);

    // Тип бланка ТТН
     rgBlankTT.ItemIndex:=INI.ReadInteger('PRINTSETUP','BlankTT',0);

    // Пути
     dePathForPictures.Text := INI.ReadString('Options','PathForPictures','');
     dePathContracts.Text   := INI.ReadString('Options','PathContracts'  ,'');
     dePathForFR3.Text      := Ini.ReadString('Options','PathFR3','');

    // Файлы договоров
     feFileNameContract1.Text := INI.ReadString('Options','FileNameContract1','');
     feFileNameContract2.Text := INI.ReadString('Options','FileNameContract2','');
     feFileNameContract3.Text := INI.ReadString('Options','FileNameContract3','');

    // Кассовый аппрат
      cedPortCash.Value := INI.ReadInteger('CashRegister','Port',1);
      cedBaudCash.Value := INI.ReadInteger('CashRegister','Baud',4800);
      cbxCashName.ItemIndex  := CashNameIndex(INI.ReadString('CashRegister','CashName','MARIA'));

     // Сканер штрих-кода
      cedPortBarCode.Value := INI.ReadInteger('BarCode','Port',1);
      cedBaudBarCode.Value := INI.ReadInteger('BarCode','Baud',9600);

    // Бухгалтерские
      edFIONaklNDSRet.Text := INI.ReadString('Options','FIONaklNDSRet','');

      DirUserNo := INI.ReadInteger('Options','DirUserNo',1);
      cbxedDirUser.Text := FindUserName(DirUserNo);

      BuhUserNo := INI.ReadInteger('Options','BuhUserNo',1);
      cbxedBuhUser.Text := FindUserName(BuhUserNo);


    // Акты тары
      edTitul.Text := INI.ReadString('TaraAct','Titul','');
      cedSrok.Value := INI.ReadInteger('TaraAct','Srok',7);
      cedLastSrok.Value := INI.ReadInteger('TaraAct','LastSrok',30);

    // Блокировки
 //     cedCountSD.Value := INI.ReadInteger('Options','CountSD',300);
 //     cedCountD.Value := INI.ReadInteger('Options','CountD',2);
      cedCountKASSANaklR.Value := INI.ReadInteger('Options','CountKASSANaklR',2);

    // Константы
      cedTimeUnLoad.Value := INI.ReadInteger('Options','TimeUnLoad',60);

    // Чтение данных из таблицы Setup
    quSetup.Close;
    quSetup.Open;
    quSetup.First;
    while not quSetup.Eof do begin
     if (quSetupSetupName.AsString = 'FirmNo') then begin
       FirmNo := quSetupValueInt.AsInteger;
       edFirm.Text := FindPostName(FirmNo);
     end;
     if (quSetupSetupName.AsString = 'TTN_1') then edTTN_Buh.Text:= quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'TTN_2') then edTTN_resolution.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'TTN_3') then edTTN_pass.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'TTNText') then edTTN_Text.Text:= quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'FIONaklR') then edFIONaklR.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'WorkNaklR') then edWorkNaklR.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'PlaceCreation') then edPlace.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'PathDocFoto') then dePathDocFoto.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'InsertHistoryDocPrint') then rgInsertHistoryDocPrint.ItemIndex:=quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'SvedOrderMode') then rgSvedOrder.ItemIndex:=quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'CarrierNo') then begin
       CarrierNo:=quSetupValueInt.AsInteger;
       edCarrier.Text := FindPostName(CarrierNo);
     end;
     if (quSetupSetupName.AsString = 'BaseID') then edBaseID.AsInteger:= quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'CountSD') then cedCountSD.Value := quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'CountD')  then cedCountD.Value := quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'PathTPFoto') then dePathTPFoto.Text:=quSetupValueStr.AsString;
     if (quSetupSetupName.AsString = 'GroupDistr') then edGroupDistr.AsInteger:= quSetupValueInt.AsInteger;
     if (quSetupSetupName.AsString = 'InternetShopNo') then begin
       InternetShopNo:=quSetupValueInt.AsInteger;
       edInternetShop.Text := FindPostName(InternetShopNo);
     end;
     if (quSetupSetupName.AsString = 'AddressNo') then begin
       AddressNo:=quSetupValueInt.AsInteger;
       edAddress.Text := FindAddressName(AddressNo,FirmNo);
     end;
     quSetup.Next;
    end;
    quSetup.Close;

   Ini.Free;
end;

procedure TfmSetup.SaveSetup;
var
 Ini:TIniFile;
begin
 if btnApply.Enabled then
  begin
   if (mode = 2) then if not SetupPassWord then Exit;
   try
    ChDir(ExtractFilePath(ParamStr(0)));
    Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');

   // Шапка прайса
    Memo1.Lines.SaveToFile('Title.txt');

    // Автоудаление заказа
    INI.WriteInteger('Options','AutoDelZakaz', rgAutoDelZakaz.ItemIndex);

    // Автодобавление тары
    INI.WriteInteger('Options','AutoTara', rgAutoTara.ItemIndex);

    // Вид тарной накладной
    INI.WriteInteger('Options','VidTaraNakl', rgVidTaraNakl.ItemIndex);

   // Тип бланка ТТН
    INI.WriteInteger('PRINTSETUP','BlankTT', rgBlankTT.ItemIndex);

     // Печати налоговых накладных в пакете документов
    INI.WriteInteger('Options','PrintNalogNakl',rgPrintNalogNakl.ItemIndex);

    // Вход с выбором базы данных
    INI.WriteInteger('Options','MultiBase',rgMultiBase.ItemIndex);

   // База данных
    INI.WriteString('Options','AliasName',edAliasName.Text);
    INI.WriteString('Options','Server',edServer.Text);

   // Общие настройки
    INI.WriteInteger('Options','PointNo', edPoint.AsInteger);
    INI.WriteInteger('Options','PointNo', edPoint.AsInteger);
    INI.WriteString('Options','AppTitle', edAppTitle.Text);
//    INI.WriteInteger('Options','FirmNo', FirmNo);
//    INI.WriteInteger('Options','AddressNo', AddressNo);
    INI.WriteInteger('Options','LastPotr', LastPotrNo);
    INI.WriteInteger('Options','VnesokNo', VnesokNo);
    INI.WriteInteger('Options','VinesokNo', VinesokNo);

     // Пути
     INI.WriteString('Options','PathForPictures',dePathForPictures.Text);
     INI.WriteString('Options','PathContracts',dePathContracts.Text);
     INI.WriteString('Options','PathFR3',dePathForFR3.Text);

     // Файлы договоров
     INI.WriteString('Options','FileNameContract1',feFileNameContract1.Text);
     INI.WriteString('Options','FileNameContract2',feFileNameContract2.Text);
     INI.WriteString('Options','FileNameContract3',feFileNameContract3.Text);

     // Кассовый аппрат

      INI.WriteInteger('CashRegister','Port', cedPortCash.AsInteger);
      INI.WriteInteger('CashRegister','Baud', cedBaudCash.AsInteger);
      INI.WriteString('CashRegister','CashName',cbxCashName.Text);

     // Сканер штрих-кода
      INI.WriteInteger('BarCode','Port', cedPortBarCode.AsInteger);
      INI.WriteInteger('BarCode','Baud', cedBaudBarCode.AsInteger);

    // Бухгалтерские
      INI.WriteString('Options','FIONaklNDSRet',edFIONaklNDSRet.Text);

      INI.WriteInteger('Options','DirUserNo', DirUserNo);
      INI.WriteInteger('Options','BuhUserNo', BuhUserNo);

      INI.WriteString('Options','FIONaklR',edFIONaklR.Text);
      INI.WriteString('Options','WorkNaklR',edWorkNaklR.Text);
      INI.WriteString('Options','PlaceCreation',edPlace.Text);

    // Акты тары
      INI.WriteString('TaraAct','Titul',edTitul.Text);
      INI.WriteInteger('TaraAct','Srok', cedSrok.AsInteger);
      INI.WriteInteger('TaraAct','LastSrok', cedLastSrok.AsInteger);

    // Блокировки
 //     INI.WriteInteger('Options','CountSD', cedCountSD.AsInteger);
 //     INI.WriteInteger('Options','CountD', cedCountD.AsInteger);
      INI.WriteInteger('Options','CountKASSANaklR', cedCountKASSANaklR.AsInteger);

    // Константы
      INI.WriteInteger('Options','TimeUnLoad', cedTimeUnLoad.AsInteger);

    // Записано
      btnApply.Enabled := False;

    // Запись в таблицу Setup
    quSetup.Open;
    quSetup.First;
    while not quSetup.Eof do begin
     quSetup.Edit;
     if (quSetupSetupName.AsString = 'TTN_1') then quSetupValueStr.AsString:=edTTN_Buh.Text ;
     if (quSetupSetupName.AsString = 'TTN_2') then quSetupValueStr.AsString:=edTTN_resolution.Text;
     if (quSetupSetupName.AsString = 'TTN_3') then  quSetupValueStr.AsString:=edTTN_pass.Text;
     if (quSetupSetupName.AsString = 'TTNText') then  quSetupValueStr.AsString:=edTTN_Text.Text;
     if (quSetupSetupName.AsString = 'FIONaklR') then  quSetupValueStr.AsString:=edFIONaklR.Text;
     if (quSetupSetupName.AsString = 'WorkNaklR') then  quSetupValueStr.AsString:=edWorkNaklR.Text;
     if (quSetupSetupName.AsString = 'PlaceCreation') then  quSetupValueStr.AsString:=edPlace.Text;
     if (quSetupSetupName.AsString = 'PathDocFoto') then  quSetupValueStr.AsString:=dePathDocFoto.Text;
     if (quSetupSetupName.AsString = 'FirmNo') then  quSetupValueInt.AsInteger:=FirmNo;
     if (quSetupSetupName.AsString = 'CarrierNo') then  quSetupValueInt.AsInteger:=CarrierNo;
     if (quSetupSetupName.AsString = 'InsertHistoryDocPrint') then  quSetupValueInt.AsInteger:=rgInsertHistoryDocPrint.ItemIndex;
     if (quSetupSetupName.AsString = 'SvedOrderMode') then  quSetupValueInt.AsInteger:=rgSvedOrder.ItemIndex;
     if (quSetupSetupName.AsString = 'BaseID') then  quSetupValueInt.AsInteger:=edBaseID.AsInteger;
     if (quSetupSetupName.AsString = 'CountSD') then  quSetupValueInt.AsInteger:=cedCountSD.AsInteger;
     if (quSetupSetupName.AsString = 'CountD')  then  quSetupValueInt.AsInteger:=cedCountD.AsInteger;
     if (quSetupSetupName.AsString = 'PathTPFoto') then  quSetupValueStr.AsString:=dePathTPFoto.Text;
     if (quSetupSetupName.AsString = 'GroupDistr') then  quSetupValueInt.AsInteger:=edGroupDistr.AsInteger;
     if (quSetupSetupName.AsString = 'InternetShopNo') then  quSetupValueInt.AsInteger:=InternetShopNo;
     if (quSetupSetupName.AsString = 'AddressNo') then  quSetupValueInt.AsInteger:=AddressNo;
     quSetup.Next;
    end;

    quSetup.Edit;
    quSetup.Post;
    quSetup.Close;

   INI.Free;
   except on E:Exception do
     Application.MessageBox(PChar('Ошибка записи данных: '+ e.Message), 'Запись настроек', MB_OK);
   end;
  end;
end;

procedure TfmSetup.btnApplyClick(Sender: TObject);
begin
  fmSetup.SaveSetup;
end;

function TfmSetup.FindPostName(PostNo: integer): string;
begin
If mode =  1 then
 begin
  quPost.close;
  quPost.ParamByName('PostNo').AsInteger := PostNo;
  quPost.Open;
  Result := quPostName.AsString;
 end;
end;

procedure TfmSetup.SelectFromPost(var Edit: TEdit; var PostNo: integer);
var RPost: TRPost;
begin
 RPost := SelectPost;
 if RPost.PostNo <> -1 then
   begin
    PostNo := RPost.PostNo;
    Edit.Text := RPost.ShortName;
    Editing;
   end;
end;

procedure TfmSetup.btnFirmClick(Sender: TObject);
begin
 SelectFromPost(edFirm, FirmNo);
end;

procedure TfmSetup.btnCarrierClick(Sender: TObject);
begin
   SelectFromPost(edCarrier, CarrierNo);
end;

procedure TfmSetup.btnLastPotrClick(Sender: TObject);
begin
  SelectFromPost(edLastPotr, LastPotrNo);
end;

procedure TfmSetup.btnVnesokClick(Sender: TObject);
begin
  SelectFromPost(edVnesok, VnesokNo);
end;

procedure TfmSetup.FormShow(Sender: TObject);
begin
  btnApply.Enabled := False;
  case Mode of
    1: // Обычный режим
     if data.CodeAccess > 1 then
     begin
       pcSetup.ActivePageIndex := 0;
       UnVisibleAllPages;
       tsPrice.TabVisible := True;
       if data.CodeAccess = 2 then begin
        tsBuh.TabVisible := True;
        tsTTN.TabVisible := True;
       end;
     end;
    2: // Не удачный старт
      begin
        UnVisibleAllPages;
        tsDataBase.TabVisible := True;
      end;
  end;
end;

function TfmSetup.CashNameIndex(CashName: string): integer;
var i : integer;
begin
 Result:=-1;
 for i:= 0 to cbxCashName.Items.Count-1 do
     if CashName = cbxCashName.Items[i] then Result:=i;
end;

function TfmSetup.FindUserName(UserNo: integer): string;
begin
 If mode =  1 then
 begin
  quUsers.close;
  quUsers.ParamByName('UserNo').AsInteger := UserNo;
  quUsers.Open;
  Result := quUsersFIO.AsString;
 end else Result := '';
end;

procedure TfmSetup.cbxedDirUserButtonClick(Sender: TObject);
var RetUser : TRetUser;
begin
RetUser := SelectUser(DirUserNo);
if RetUser.UserNo <> -1 then
  begin
    cbxedDirUser.Text := RetUser.FIO;
    DirUserNo := RetUser.UserNo;
    Editing;
  end;
end;

procedure TfmSetup.cbxedBuhUserChange(Sender: TObject);
var RetUser : TRetUser;
begin
RetUser := SelectUser(BuhUserNo);
if RetUser.UserNo <> -1 then
  begin
    cbxedBuhUser.Text := RetUser.FIO;
    BuhUserNo := RetUser.UserNo;
    Editing;
  end;
end;

procedure TfmSetup.UnVisibleAllPages;
var i :integer;
begin
for i:=0 to pcSetup.PageCount-1 do
   begin
     pcSetup.Pages[i].TabVisible := False;
   end;
end;

procedure TfmSetup.Editing;
begin
   btnApply.Enabled := True;
end;

procedure TfmSetup.edAliasNameChange(Sender: TObject);
begin
  Editing;
end;

procedure TfmSetup.btnVinesokClick(Sender: TObject);
begin
   SelectFromPost(edVinesok, VinesokNo);
end;

function TfmSetup.FindAddressName(AddressNo, PostNo: integer): string;
begin
If mode =  1 then
 begin
  quAddressPost.close;
  quAddressPost.ParamByName('PostNo').AsInteger := PostNo;
  quAddressPost.ParamByName('AddressNo').AsInteger := AddressNo;
  quAddressPost.Open;
  Result := quAddressPostAddress.AsString;
 end;
end;

procedure TfmSetup.btnAddressClick(Sender: TObject);
begin
 SelectFromAddress(edAddress, FirmNo, AddressNo);
end;

procedure TfmSetup.SelectFromAddress(var Edit: TEdit; iPostNo: integer;
  var iAddressNo: integer);
var _AddressNo : integer;
begin
 _AddressNo := SelectAddress(iPostNo);
 if _AddressNo <> -1 then
   begin
    iAddressNo := _AddressNo;
    Edit.Text := FindAddressName(iAddressNo, iPostNo);
    Editing;
   end;
end;

procedure TfmSetup.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key=VK_F4) then
  frxReport1.DesignReport;
end;

procedure TfmSetup.quSetupBeforePost(DataSet: TDataSet);
begin
 UpdateSetup.Apply(ukModify);
end;

procedure TfmSetup.edBaseIDExit(Sender: TObject);
begin
 if (edBaseID.AsInteger > 999) or (edBaseID.AsInteger < 1) then
  begin
   ShowMessage('Значение должно быть в диапазоне 1..999');
   edBaseID.SetFocus;
  end

end;

procedure TfmSetup.btnInternetShopClick(Sender: TObject);
begin
   SelectFromPost(edInternetShop, InternetShopNo);
end;

end.
