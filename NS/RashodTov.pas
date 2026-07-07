unit RashodTov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, Mask, ExtCtrls, Buttons,
  DBTables, Menus, IniFiles, ComCtrls, RXDBCtrl, RxDBComb, ActnList,
  ToolWin, ComPort0;


type
  TfmRashodTov = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    EditDate: TDBEdit;
    Label4: TLabel;
    EditSumma: TDBEdit;
    Label5: TLabel;
    EditSummaDolg: TDBEdit;
    paTop: TPanel;
    DBGrid1: TDBGrid;
    paBottom: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    lcSotrud: TDBLookupComboBox;
    Label2: TLabel;
    EditDateOpl: TDBEdit;
    Label6: TLabel;
    edNom: TDBEdit;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    lcBuh: TDBLookupComboBox;
    Label10: TLabel;
    deSumTara: TDBEdit;
    Label8: TLabel;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    deSummaAll: TDBEdit;
    Label12: TLabel;
    cbColnPrice: TRxDBComboBox;
    Label11: TLabel;
    quNaklR: TQuery;
    quNaklRNaklNo: TIntegerField;
    quNaklRNom: TIntegerField;
    quNaklRPostNo: TSmallintField;
    quNaklRPostNoFirst: TSmallintField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSumma: TBCDField;
    quNaklRSummaDolg: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaDolgTara: TBCDField;
    quNaklRSotrudNo: TSmallintField;
    quNaklRDateOpl: TDateTimeField;
    quNaklRBuh: TSmallintField;
    quNaklRVidNakl: TSmallintField;
    quNaklRUserNo: TSmallintField;
    quNaklRServiceNo: TSmallintField;
    quNaklRColnPrice: TSmallintField;
    dsNaklR: TDataSource;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quNaklRBuhName: TStringField;
    quNaklRSummaAll: TBCDField;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quNaklRSotrudName: TStringField;
    UpdateNaklR: TUpdateSQL;
    quWork: TQuery;
    quRashod: TQuery;
    quRashodNaklNo: TIntegerField;
    quRashodRasNo: TSmallintField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodKolBreak: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodBasePrice: TBCDField;
    quRashodPriceIn: TBCDField;
    quRashodNameTovar: TStringField;
    dsRashod: TDataSource;
    UpdateRashod: TUpdateSQL;
    quOstatokForSkidka: TQuery;
    quOstatokForSkidkaEnableSkidka: TBooleanField;
    quRashodTara: TQuery;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraRasNo: TSmallintField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraKolDolg: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraKolBreak: TBCDField;
    dsRashodTara: TDataSource;
    UpdateRashodTara: TUpdateSQL;
    cbOtdelNo: TRxDBComboBox;
    quNaklRTaraOtdelNo: TSmallintField;
    quRashodPriceOutFirst: TBCDField;
    quRashodSurPrice: TBCDField;
    quNaklRSummaBonus: TBCDField;
    quNaklRSummaSurprice: TBCDField;
    deSummaBonus: TDBEdit;
    deSummaSurprice: TDBEdit;
    Label15: TLabel;
    Label16: TLabel;
    spCountSurprice: TStoredProc;
    quNaklRSkladNo: TSmallintField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quNaklRSkladName: TStringField;
    lcSkladName: TDBLookupComboBox;
    Label17: TLabel;
    spCountSurprice2: TStoredProc;
    deNamePost: TDBEdit;
    quNaklRNamePost: TStringField;
    quRashodSkladNo: TSmallintField;
    quNaklRClosed: TBooleanField;
    quNaklRAddressNo: TSmallintField;
    quVidNaklR: TQuery;
    quVidNaklRVidNaklNo: TSmallintField;
    quVidNaklRVidNaklName: TStringField;
    lcVidNaklName: TDBLookupComboBox;
    Label18: TLabel;
    quNaklRVidNaklNo: TSmallintField;
    quNaklRVidNaklName: TStringField;
    quNaklRDiscountCardNo: TStringField;
    Image1: TImage;
    quDolgPost: TQuery;
    quDolgPostKolNakl: TIntegerField;
    quTaraToTovar: TQuery;
    quTaraToTovarNameTara: TStringField;
    quTaraToTovarTaraNo: TSmallintField;
    quTaraToTovarPrice: TBCDField;
    quTaraToTovarKol: TBCDField;
    cbAddTaraAuto: TDBCheckBox;
    quNaklRAddTaraAuto: TBooleanField;
    quRashodSkladName: TStringField;
    quRashodColnPrice: TSmallintField;
    quDolgPostSummaDolg: TBCDField;
    spSetDiscountColnPrice: TStoredProc;
    quRashodColnPriceName: TStringField;
    quNaklRAsk: TBooleanField;
    quNaklRDiscountCardNoShort: TStringField;
    DBText1: TDBText;
    quRashodTovarTip: TSmallintField;
    Panel2: TPanel;
    Label19: TLabel;
    Label9: TLabel;
    cbContract: TRxDBComboBox;
    quNaklRContractNo: TSmallintField;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsNameContract: TStringField;
    quContractsFullNameContract: TStringField;
    quNaklRFromKPK: TBooleanField;
    quRashodPartyNo: TStringField;
    ActionList1: TActionList;
    acAddTovar: TAction;
    quNaklROrderNo: TIntegerField;
    acAddTara: TAction;
    quNaklRDefaultTipTara: TSmallintField;
    acDelTovar: TAction;
    acDelTara: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    quRashodTaraTipTara: TSmallintField;
    quRashodTaraNameTipTara: TStringField;
    acSurPrice: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    acMakeNaklRTara: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PopupMenu3: TPopupMenu;
    acPrintNaklR: TAction;
    acPrintNalogNakl: TAction;
    acCheckSklad: TAction;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    acPrintSurprice: TAction;
    N8: TMenuItem;
    acPrintSchet: TAction;
    acPrintTT: TAction;
    N9: TMenuItem;
    N10: TMenuItem;
    acPrintPaketDoc: TAction;
    acZaberiJaschikiKozel: TAction;
    N11: TMenuItem;
    acPrintPaketDoc1: TMenuItem;
    spGetDayDelay: TStoredProc;
    spGetDayDelayDayDelayBank: TSmallintField;
    spGetDayDelayDayDelayKASSA: TSmallintField;
    spGetTovarNoFromBarCode: TStoredProc;
    spGetTovarNoFromBarCodeTovarNo: TSmallintField;
    spGetTovarNoFromBarCodeNameTovar: TStringField;
    spGetOstatokForRashod: TStoredProc;
    spGetOstatokForRashodSkladNo: TSmallintField;
    spGetOstatokForRashodKol: TBCDField;
    spGetOstatokForRashodPartyNo: TStringField;
    spGetOstatokForRashodPriceIn: TBCDField;
    spGetTovarNoFromBarCodeTip: TSmallintField;
    spGetTovarNoFromBarCodeSpirt: TBooleanField;
    spGetTovarNoFromBarCodeIsTobaco: TBooleanField;
    spGetTovarNoFromBarCodePrice1: TBCDField;
    spGetTovarNoFromBarCodeSurPrice1: TBCDField;
    quRashodSeriesNumber: TStringField;
    quRashodInventoryNumber: TStringField;
    quRashodTipNDS: TSmallintField;
    spGetTovarNoFromBarCodeTipNDS: TSmallintField;
    quRashodTaraTipNDS: TSmallintField;
    procedure ScrollBoxExit(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbCancelClick(Sender: TObject);
    procedure DBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklRNewRecord(DataSet: TDataSet);
    procedure quNaklRBeforePost(DataSet: TDataSet);
    procedure quNaklRCalcFields(DataSet: TDataSet);
    procedure quRashodBeforePost(DataSet: TDataSet);
    procedure quRashodNewRecord(DataSet: TDataSet);
    procedure quNaklRBeforeDelete(DataSet: TDataSet);
    procedure quRashodAfterPost(DataSet: TDataSet);
    procedure quRashodBeforeDelete(DataSet: TDataSet);
    procedure quRashodTaraAfterPost(DataSet: TDataSet);
    procedure quRashodTaraBeforePost(DataSet: TDataSet);
    procedure quRashodTaraNewRecord(DataSet: TDataSet);
    procedure quRashodTaraBeforeDelete(DataSet: TDataSet);
    procedure dsNaklRDataChange(Sender: TObject; Field: TField);
    procedure DBGrid1Enter(Sender: TObject);
    procedure quNaklRDateNaklChange(Sender: TField);
    procedure ChangePost;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure deNamePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklRColnPriceChange(Sender: TField);
    procedure quNaklRDiscountCardNoChange(Sender: TField);
    procedure cbOtdelNoEnter(Sender: TObject);
    procedure tsTaraShow(Sender: TObject);
    procedure EditDateOplExit(Sender: TObject);
    procedure acAddTovarExecute(Sender: TObject);
    procedure acAddTaraExecute(Sender: TObject);
    procedure acDelTovarExecute(Sender: TObject);
    procedure acDelTaraExecute(Sender: TObject);
    procedure acSurPriceExecute(Sender: TObject);
    procedure acMakeNaklRTaraExecute(Sender: TObject);
    procedure acPrintNaklRExecute(Sender: TObject);
    procedure acPrintNalogNaklExecute(Sender: TObject);
    procedure acCheckSkladExecute(Sender: TObject);
    procedure acPrintSurpriceExecute(Sender: TObject);
    procedure acPrintSchetExecute(Sender: TObject);
    procedure acPrintPaketDocExecute(Sender: TObject);
    procedure acZaberiJaschikiKozelExecute(Sender: TObject);
    procedure acPrintTTExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure quRashodAfterEdit(DataSet: TDataSet);
    procedure quRashodTaraAfterEdit(DataSet: TDataSet);
  private
    { private declarations }
    Slavik:boolean;
    ServiceNoL:SmallInt;
    DogovorExist,
    TobacoLicenseExist,TobacoLicenseIsOk,LicenseExist,LicenseIsOk:boolean;
    DayWeekDisableOplat:string;
    ReceiveThread:TReceiveThread;
    Rashod_OldValue, RashodTara_OldValue : currency;

  public
    AutoSet : Boolean;
    ServiceNoGlob:integer;
    function DelayDay: integer;
    procedure SetMakeTara;
    { public declarations }
  end;
var
  fmRashodTov: TfmRashodTov;
  procedure SaleTovar(ServiceNo:integer;Slavik:boolean);
implementation

uses data, Ostatok, qrNaklNdsNew, qrCheckSklad0,
     SelectItem0, TaraForPrih0, PrintNaklR, qrSchet, PostForRashod0,
     PrintNaklRNal0, zrCheckSklad0, GetSpravkaForPaketDoc0 ,
     StrUtils, qrNaklTT0, OborotTovarBuh0, MakeNaklRFromOrder0, otchets8,
  EditKolForRashod0,PrintDoc0;

{$R *.DFM}
function SetDiscountCardNo(S:string):integer;forward;
function ToRashodFromBarCode(S:string):integer;forward;

procedure SaleTovar(ServiceNo:integer;Slavik:boolean);
var
 Ini:TIniFile;
begin
 fmRashodTov:=TfmRashodTov.Create(Application);
 fmRashodTov.AutoSet := False;
 fmRashodTov.ServiceNoGlob:= ServiceNo;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 InitComPort(Ini.ReadInteger('BarCode','Port',1),Ini.ReadInteger('BarCode','Baud',9600));
 fmRashodTov.DayWeekDisableOplat:=Ini.ReadString('Options','DayWeekDisableOplat','1,7');
 Ini.Free;
 fmRashodTov.ReceiveThread:=TReceiveThread.Create(True);
 fmEditKolForRashod:=TfmEditKolForRashod.Create(Application);
 try
 fmRashodTov.ServiceNoL:=ServiceNo;
 fmRashodTov.ReceiveThread.Priority:=tpIdle;
 //ReceiveThread.P:=SetDiscountCardNo;
 fmRashodTov.ReceiveThread.P:=ToRashodFromBarCode;
 //ReceiveThread.Resume; //в ScroolBoxExit включаем
 fmRashodTov.Image1.Visible:=(fmRashodTov.quNaklRDiscountCardNo.AsString<>'');
 fmRashodTov.PageControl1.ActivePage:=fmRashodTov.tsTovar;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmRashodTov.lcBuh.Enabled:=True;
 fmRashodTov.Slavik:=Slavik;
 fmRashodTov.ActiveControl:=fmRashodTov.deNamePost;
 fmRashodTov.cbColnPrice.Items.Clear;
 fmRashodTov.cbColnPrice.Values.Clear;

 fmRashodTov.quSotrud.Open;
 fmRashodTov.quTipNakl.Open;
 fmRashodTov.quNaklR.Open;
 fmRashodTov.quNaklR.Insert;
 fmRashodTov.cbAddTaraAuto.ReadOnly:=(Data.CodeAccess>2);
 fmRashodTov.quNaklRBuh.AsInteger:=3;
 fmRashodTov.SetMakeTara;
 with fmRashodTov do
  begin
    dmDataModule.quSkladsTara.Open;
    dmDataModule.quSkladsTara.First;
    cbOtdelNo.Items.Clear;
    cbOtdelNo.Values.Clear;
    while not dmDataModule.quSkladsTara.Eof do
     begin
      cbOtdelNo.Items.Add(dmDataModule.quSkladsTara.FieldByName('NameOtdel').AsString);
      cbOtdelNo.Values.Add(dmDataModule.quSkladsTara.FieldByName('OtdelNo').AsString);
      dmDataModule.quSkladsTara.Next;
     end;
  end;
 case ServiceNo of
  1  :begin //внешняя
       fmRashodTov.cbColnPrice.Items.Add(Ini.ReadString('Options','Price1','2'));
       fmRashodTov.cbColnPrice.Values.Add('1');
       fmRashodTov.cbColnPrice.Items.Add(Ini.ReadString('Options','Price2','3'));
       fmRashodTov.cbColnPrice.Values.Add('2');
       fmRashodTov.quNaklRColnPrice.AsInteger:=1;
      end;
  2  :begin  //склад
       fmRashodTov.cbColnPrice.Items.Add(Ini.ReadString('Options','Price0','1'));
       fmRashodTov.cbColnPrice.Values.Add('5');
       fmRashodTov.quNaklRColnPrice.AsInteger:=5;

    {   fmRashodTov.cbColnPrice.Items.Add('Розница');
       fmRashodTov.cbColnPrice.Values.Add('6'); }
       fmRashodTov.quNaklRBuh.AsInteger:=1;
       fmRashodTov.lcBuh.ReadOnly := true;
       //fmRashodTov.quNaklRAddTaraAuto.AsBoolean:=False;
      end;
3,4,5,6:begin//Оптовая,Эванс,Магазины НС,Подарки
       fmRashodTov.quNaklRColnPrice.AsInteger:=0;

       dmDataModule.quColnPrice.Open;
       if dmDataModule.quColnPrice.Locate('ColnPriceNo',0,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('0');
        end;

       if dmDataModule.quColnPrice.Locate('ColnPriceNo',1,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('1');
        end;

       if dmDataModule.quColnPrice.Locate('ColnPriceNo',2,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('2');
        end;

       if dmDataModule.quColnPrice.Locate('ColnPriceNo',3,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('3');
        end;

       if dmDataModule.quColnPrice.Locate('ColnPriceNo',4,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('4');
        end;

       if dmDataModule.quColnPrice.Locate('ColnPriceNo',5,[]) then
        begin
         fmRashodTov.cbColnPrice.Items.Add(dmDataModule.quColnPriceColnPriceName.AsString);
         fmRashodTov.cbColnPrice.Values.Add('5');
        end;

       fmRashodTov.cbColnPrice.Items.Add('Входная');
       fmRashodTov.cbColnPrice.Values.Add('-1');

       fmRashodTov.cbColnPrice.Items.Add('Входная+2%');
       fmRashodTov.cbColnPrice.Values.Add('-2');
      end;
 end;
 fmRashodTov.quNaklRServiceNo.AsInteger:=ServiceNo;
 Ini.Free;

 if Slavik then
  begin
   fmRashodTov.cbColnPrice.Enabled:=False;
   fmRashodTov.quNaklRColnPrice.AsInteger:=4;
  end;
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (dmDataModule.quGetUsersEnableChangePrice.AsBoolean) then
      fmRashodTov.DBGrid1.Columns[3].ReadOnly:=False;//цена
 dmDataModule.quGetUsers.close;
 if ServiceNo=6 then
  fmRashodTov.quNaklRVidNaklNo.AsInteger:=5;//Подарки
 fmRashodTov.ShowModal;
 if (GetPostTTN(fmRashodTov.quNaklRPostNo.AsInteger)) and
    (fmRashodTov.quNaklRBuh.AsInteger <> 3) and
    (not (GetExistTTN(fmRashodTov.quNaklRNaklNo.AsInteger))) then
     if Application.MessageBox('Необходима печать ТТН','Внимание',MB_YESNO or MB_DEFBUTTON2)=IDYES then
        PrintNaklTT(fmRashodTov.quNaklRNaklNo.AsInteger);
 finally
 fmRashodTov.ReceiveThread.Terminate;
 fmRashodTov.quRashod.Close;
 fmRashodTov.quNaklR.Close;
 fmRashodTov.quSotrud.Close;
 fmRashodTov.quTipNakl.Close;
 fmRashodTov.ReceiveThread.Free;
 fmRashodTov.Free;
 fmEditKolForRashod.Free;
 CloseComPort;
 end;
end;

{procedure TfmRashodTov.ChangePostOld;
var
 RetPostForRashod:TRetPostForRashod;
 OldPostNo, LimitDolg:integer;
 lSum : Boolean;
 StrMessage : string;
begin


 OldPostNo:=quNaklRPostNo.AsInteger;
 RetPostForRashod:=PostForRashod(0);

 if (RetPostForRashod.PostNo<>OldPostNo) and
    (OldPostNo<>0) and
    (quRashod.Active) and
    (not quRashod.IsEmpty) then
  begin
   ShowMessage('Запрещено изменять партнера!');
   exit;
  end;


 lSum := False;
 if quNaklRBuh.AsInteger = 3 then
 if LockKASSANaklR(RetPostForRashod.AddressNo,
                   RetPostForRashod.PostNo,
                   RetPostForRashod.SotrudNo, lSum, True, StrMessage) then  Exit;

 if not CheckDolg(RetPostForRashod.PostNo,
              RetPostForRashod.AddressNo,
              RetPostForRashod.SotrudNo,lSum, True, StrMessage, -1 ) then Exit;

 //////////   Блокировка по лимиту долга на клиента  ////////////
  dmDataModule.quGetOrderM.Close;
  dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
  dmDataModule.quGetPost.Open;
  LimitDolg:= dmDataModule.quGetPost.FieldByName('LimitDolg').AsInteger;
  if ( LimitDolg > 0) then begin
   dmDataModule.quGetDolgPost.Close;
   dmDataModule.quGetDolgPost.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
   dmDataModule.quGetDolgPost.Open;
   if (dmDataModule.quGetDolgPost.FieldByName('SummaDolg').AsInteger > LimitDolg) then begin
    ShowMessage('Превышен лимит долга по партнеру. Лимит долга ='+IntToStr(LimitDolg)+', Долг по партнеру ='+dmDataModule.quGetDolgPost.FieldByName('SummaDolg').AsString );
    if (not GetUserEnabledNaklRForDeptor) then exit
    else lSum:= true;
   end;
   dmDataModule.quGetDolgPost.Close;
  end;
  dmDataModule.quGetOrderM.Close;
 ///////////////////////

 if lSum then
    begin
     deNamePost.Font.Color:=clRed;
     deNamePost.Font.Style:=deNamePost.Font.Style+[fsBold];
    end;

 if (RetPostForRashod.PostNo>0) then
  begin
   if RetPostForRashod.OKPO='' then
    begin
     ShowMessage('Отсутствует код ОКПО! Отпуск запрещен!');
     exit;
    end;

   if not (quNaklR.State in [dsEdit,dsInsert]) then
    quNaklR.Edit;
   quNaklRPostNo.AsInteger:=RetPostForRashod.PostNo;
   quNaklRPostNoFirst.AsInteger:=RetPostForRashod.PostNo;
   quNaklRNamePost.AsString:=RetPostForRashod.NamePost;
   quNaklRAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   quNaklRColnPriceChange(nil);
   quNaklRSotrudNo.AsInteger:=RetPostForRashod.SotrudNo;

   ReadContractAndLicense(RetPostForRashod.PostNo, RetPostForRashod.AddressNo,
                          DogovorExist, LicenseExist, LicenseIsOk,
                          TobacoLicenseExist, TobacoLicenseIsOk);

   quNaklRContractNo.AsInteger:=0;
   quContracts.Close;
    quContracts.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
   quContracts.Open;
   cbContract.Items.Clear;
   cbContract.Values.Clear;
   if not quContracts.Eof then quNaklRContractNo.AsInteger := quContractsContractNo.AsInteger;
   while not quContracts.Eof do
    begin
     cbContract.Items.Add(quContractsFullNameContract.AsString);
     cbContract.Values.Add(quContractsContractNo.AsString);
     quContracts.Next;
    end;
  end
end;
}
function SetDiscountCardNo(S:string):integer;
begin
 Result:=0;
 if Copy(S,1,6)='237241' then //дисконтная карта
  begin
   fmRashodTov.quWork.SQL.Clear;
   fmRashodTov.quWork.SQL.Add('select Locked from DiscountCards where DiscountCardNo=:DiscountCardNo');
   fmRashodTov.quWork.ParamByName('DiscountCardNo').AsString:=Copy(S,8,5);
   fmRashodTov.quWork.Open;
   if fmRashodTov.quWork.IsEmpty then
    begin
     fmRashodTov.quWork.Close;
     ShowMessage('Нет такой карточки!');
     exit;
    end;
   if fmRashodTov.quWork.Fields[0].AsBoolean then
    begin
     fmRashodTov.quWork.Close;
     ShowMessage('Карточка заблокирована!');
     exit;
    end;
   fmRashodTov.quWork.Close;
   fmRashodTov.quNaklR.Edit;
   fmRashodTov.quNaklRDiscountCardNo.AsString:=S;
  end;
end;


procedure TfmRashodTov.ScrollBoxExit(Sender: TObject);
var i:integer;
begin
 if quNaklRPostNo.AsInteger=0 then
  begin
   fmRashodTov.ActiveControl:=deNamePost;
   SysUtils.Beep;
   exit;
  end;

 if quNaklRNom.AsInteger=0 then
  begin
   if not (quNaklR.State in [dsEdit,dsInsert]) then
    quNaklR.Edit;
   quNaklRNom.AsInteger:=GetNomNaklR(quNaklRBuh.AsInteger);
  end;
 i:=GetInfoDay(quNaklRDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
    fmRashodTov.ActiveControl:=EditDate;
   exit;
  end;

 try
 if quNaklR.State in [dsEdit,dsInsert] then
  quNaklR.Post;
 except
 edNom.SetFocus;
 end;

 if not quRashod.Active then
  begin
   quRashod.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
   quRashod.Open;
  end;

 if not quRashodTara.Active then
  begin
   quRashodTara.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
   quRashodTara.Open;
  end;

 DBGrid1.Columns[2].ReadOnly:=(quNaklRBuh.AsInteger<>4);//кол
 DBGrid1.Columns[3].ReadOnly:=(quNaklRBuh.AsInteger<>4);//цена
 ReceiveThread.Resume;
end;

procedure TfmRashodTov.bbOkClick(Sender: TObject);
begin
 if quRashodTara.State in [dsInsert,dsEdit] then
  quRashodTara.Post;
 if quRashod.State in [dsInsert,dsEdit] then
  quRashod.Post;
 if quNaklR.State in [dsInsert,dsEdit] then
  quNaklR.Post;
 if acMakeNaklRTara.Visible then
     acMakeNaklRTaraExecute(Sender);
end;


procedure TfmRashodTov.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if DBGrid1.DataSource.DataSet.State in [dsInsert,dsEdit] then
  DBGrid1.DataSource.DataSet.Cancel;
 if quNaklR.State in [dsInsert,dsEdit] then
  quNaklR.Cancel;
 if (not quNaklR.IsEmpty) then
  begin
   quNaklR.Edit;
   quNaklRClosed.AsBoolean:=True;
   quNaklR.Post;
  end;
end;

procedure TfmRashodTov.bbCancelClick(Sender: TObject);
begin
 if Application.MessageBox('Удалить накладную ?','Расход',MB_YESNO or MB_DEFBUTTON2)=IDYES then
  begin
   if quNaklR.State =dsInsert then
    begin
     quNaklR.Cancel;
    end
   else
    begin
     quRashod.First;
     while not quRashod.Eof do
      quRashod.Delete;
     quRashodTara.Close;
     quRashodTara.Open;
     while not quRashodTara.Eof do
      quRashodTara.Delete;
     quNaklR.Delete;
    end;
   fmRashodTov.Close;
  end;
end;

procedure TfmRashodTov.DBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (DBGrid1.DataSource.DataSet.State in [dsInsert]) then
  acAddTovar.Execute;
end;
procedure TfmRashodTov.lcSotrudKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_DELETE then
  begin
   if not (quNaklR.State in [dsInsert,dsEdit]) then
    quNaklR.Edit;
   quNaklRSotrudNo.AsInteger:=0;
  end;
end;

procedure TfmRashodTov.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and
 (quRashodTara.State in [dsInsert]) then
  acAddTara.Execute;
end;

procedure TfmRashodTov.quNaklRNewRecord(DataSet: TDataSet);
begin
 quNaklRDateNakl.AsDateTime:=Date();
 quNaklRBuh.AsInteger:=1;
 quNaklrDateOpl.AsDateTime:=Date()+7;
 quNaklRUserNo.AsInteger:=UserNo;
 quNaklRSumma.AsCurrency:=0;
 quNaklRSummaDolg.AsCurrency:=0;
 quNaklRSummaTara.AsCurrency:=0;
 quNaklRSummaDolgTara.AsCurrency:=0;
 quNaklRVidNakl.AsInteger:=0;
 quNaklRVidNaklNo.AsInteger:=1;
 quNaklRTaraOtdelNo.AsInteger:=1;
 if ServiceNoGlob=2 then
  quNaklRSkladNo.AsInteger:=6
 else
  quNaklRSkladNo.AsInteger:=-1;
 quNaklRClosed.AsBoolean:=False;
 quNaklRAddTaraAuto.AsBoolean:=True;
 quNaklRAsk.AsBoolean:=False;
 quNaklRFromKPK.AsBoolean:=False;
end;

procedure TfmRashodTov.quNaklRBeforePost(DataSet: TDataSet);
begin
 {if quNaklR.State =dsEdit then
   if quNaklRDateOpl.OldValue <> quNaklRDateOpl.NewValue then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo) '+
                           ' VALUES(2, :DocNo, :Spravka,:UserNo)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменена дата оплаты в накладной с '+ string(quNaklRDateOpl.OldValue)+  ' на '+ string(quNaklRDateOpl.NewValue);
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;    }
 if quNaklR.State =dsInsert then
  begin
   dmDataModule.spGetNaklNoNaklR.Open;
   quNaklRNaklNo.AsInteger:=dmDataModule.spGetNaklNoNaklRNaklNo.AsInteger;
   dmDataModule.spGetNaklNoNaklR.Close;
   UpdateNaklR.Apply(ukInsert);
  end
 else
    UpdateNaklR.Apply(ukModify);
end;

procedure TfmRashodTov.quNaklRCalcFields(DataSet: TDataSet);
begin
 quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat+quNaklRSummaTara.AsFloat;
 quNaklRDiscountCardNoShort.AsString:=Copy(quNaklRDiscountCardNo.AsString,8,5);
end;

procedure TfmRashodTov.quRashodBeforePost(DataSet: TDataSet);
begin
 if quRashod.State=dsInsert then
  begin
   quRashodNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(RasNo) RasNo from Rashod where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
   quWork.Open;
   quRashodRasNo.AsInteger:=quWork.FieldByName('RasNo').AsInteger+1;
   quWork.Close;

   UpdateRashod.Apply(ukInsert);

   if (quNaklRBuh.AsInteger <> 4)   then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,1)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Добавлена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                             ' (код '+quRashodTovarNo.AsString+')'+ '   Кол-во '+quRashodKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;
  end
 else
  begin
   UpdateRashod.Apply(ukModify);
   if (Rashod_OldValue <> quRashodKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                             ' (код '+quRashodTovarNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(Rashod_OldValue)+ ' на '+quRashodKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmRashodTov.quRashodNewRecord(DataSet: TDataSet);
begin
 quRashodKolBreak.AsCurrency:=0;
end;

procedure TfmRashodTov.quNaklRBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklR.Apply(ukDelete);
end;

procedure TfmRashodTov.quRashodAfterPost(DataSet: TDataSet);
var
 RasNo:SmallInt;
begin
 if quNaklRServiceNo.AsInteger=2 then //магазин
  begin
   spSetDiscountColnPrice.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
   spSetDiscountColnPrice.ExecProc;
   RasNo:=quRashodRasNo.AsInteger;
   quRashod.Close;
   quRashod.Open;
   quRashod.Locate('RasNo',RasNo,[]);
  end;

 dmDataModule.spGetSummaNaklR.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklR.Open;
 quNaklR.Edit;
 quNaklRSumma.AsFloat:=dmDataModule.spGetSummaNaklRSummaOut.AsFloat;
 quNaklRSummaDolg.AsFloat:=dmDataModule.spGetSummaNaklRSummaDolg.AsFloat;
 quNaklRSummaBonus.AsFloat:=dmDataModule.spGetSummaNaklRSummaBonus.AsFloat;
 quNaklRSummaSurprice.AsFloat:=dmDataModule.spGetSummaNaklRSummaSurprice.AsFloat;
 quNaklRSummaTara.AsCurrency:=dmDataModule.spGetSummaNaklRSummaTara.AsCurrency;
 dmDataModule.spGetSummaNaklR.Close;

 spGetDayDelay.ParamByName('@Tip').AsSmallInt:=1;
 spGetDayDelay.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
 spGetDayDelay.Open;
 if quNaklRBuh.AsInteger=3 then
  quNaklRDateOpl.AsDateTime:=quNaklRDateNakl.AsDateTime+spGetDayDelayDayDelayKASSA.AsInteger
 else
  quNaklRDateOpl.AsDateTime:=quNaklRDateNakl.AsDateTime+spGetDayDelayDayDelayBank.AsInteger;
 spGetDayDelay.Close;

 quNaklR.Post;
end;

procedure TfmRashodTov.quRashodBeforeDelete(DataSet: TDataSet);
begin
 UpdateRashod.Apply(ukDelete);
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                         ' (код '+quRashodTovarNo.AsString+')'+'   Кол-во '+quRashodKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmRashodTov.quRashodTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklR.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklR.Open;
 quNaklR.Edit;
 quNaklRSummaTara.AsFloat:=dmDataModule.spGetSummaNaklRSummaTara.AsCurrency;
 quNaklRSummaDolg.AsCurrency:=dmDataModule.spGetSummaNaklRSummaDolg.AsCurrency;
 dmDataModule.spGetSummaNaklR.Close;
 quNaklR.Post;
end;

procedure TfmRashodTov.quRashodTaraBeforePost(DataSet: TDataSet);
begin
 if quRashodTara.State in [dsInsert] then
  begin
   quRashodTaraNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(RasNo) RasNo from RashodTara where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
   quWork.Open;
   quRashodTaraRasNo.AsInteger:=quWork.FieldByName('RasNo').AsInteger+1;
   quWork.Close;
   UpdateRashodTara.Apply(ukInsert);

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                           ' (код '+quRashodTaraTaraNo.AsString+')'+'   Кол-во '+quRashodTaraKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;

  end
 else
  begin
   UpdateRashodTara.Apply(ukModify);

   if (RashodTara_OldValue <> quRashodTaraKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                             ' (код '+quRashodTaraTaraNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(RashodTara_OldValue)+ ' на '+quRashodTaraKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmRashodTov.quRashodTaraNewRecord(DataSet: TDataSet);
begin
 quRashodTaraKolBreak.AsCurrency:=0;
end;

procedure TfmRashodTov.quRashodTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateRashodTara.Apply(ukDelete);
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                         ' (код '+quRashodTaraTaraNo.AsString+')'+ '   Кол-во '+quRashodTaraKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmRashodTov.dsNaklRDataChange(Sender: TObject; Field: TField);
begin
 if quNaklRSummaBonus.AsFloat>quNaklRSummaSurprice.AsFloat then
  deSummaBonus.Font.Color:=clRed
 else
  deSummaBonus.Font.Color:=clBlack;
end;

procedure TfmRashodTov.DBGrid1Enter(Sender: TObject);
begin
 if (quNaklRColnPrice.AsInteger=3) or (quNaklRColnPrice.AsInteger<0) then
  DBGrid1.Columns[5].ReadOnly:=False//Surprice
 else
  DBGrid1.Columns[5].ReadOnly:=True;
end;

procedure TfmRashodTov.quNaklRDateNaklChange(Sender: TField);
var
 CurDate:TDate;
begin
 if Data.CodeAccess<>1 then
  begin
   CurDate:=GetDateFromSQL;
   if quNaklRDateNakl.AsDateTime<CurDate then
    begin
     quNaklRDateNakl.OnChange:=nil;
     try
     quNaklRDateNakl.AsDateTime:=CurDate;
     finally
     quNaklRDateNakl.OnChange:=quNaklRDateNaklChange;
     end;
     ShowMessage('Отпуск задним числом запрещен !');
    end;
  end;
 quNaklRColnPriceChange(Nil);
end;

procedure TfmRashodTov.deNamePostEnter(Sender: TObject);
begin
 if quNaklRPostNo.AsInteger=0 then
  ChangePost;
end;

procedure TfmRashodTov.deNamePostDblClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmRashodTov.deNamePostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  ChangePost;
end;

procedure TfmRashodTov.quNaklRColnPriceChange(Sender: TField);
begin
 if quNaklRBuh.AsInteger=3 then
  quNaklRDefaultTipTara.AsInteger:=3
 else
  quNaklRDefaultTipTara.AsInteger:=1;

 begin
 quNaklRDateOpl.AsDateTime:=quNaklRDateNakl.AsDateTime+DelayDay;
 quWork.Close;
  while pos(IntToStr(DayOfWeek(quNaklRDateOpl.AsDateTime)),DayWeekDisableOplat)<>0 do
  begin
   quNaklRDateOpl.AsDateTime:=quNaklRDateOpl.AsDateTime+1;
  end
 end;
end;

procedure TfmRashodTov.quNaklRDiscountCardNoChange(Sender: TField);
begin
 Image1.Visible:=(quNaklRDiscountCardNo.AsString<>'');
 if Image1.Visible then
  begin
  try
   fmRashodTov.quWork.SQL.Clear;
   fmRashodTov.quWork.SQL.Add('select DiscountCardName from DiscountCards where DiscountCardNo=:DiscountCardNo');
   fmRashodTov.quWork.ParamByName('DiscountCardNo').AsString:=Copy(fmRashodTov.quNaklRDiscountCardNo.AsString,8,5);
   fmRashodTov.quWork.Open;
   Image1.Hint:=fmRashodTov.quWork.Fields[0].AsString;
   fmRashodTov.quWork.SQL.Clear;
   fmRashodTov.quWork.Close;
  except
  end;
  end;
end;

procedure TfmRashodTov.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quRashodTara.IsEmpty;
end;

procedure TfmRashodTov.tsTaraShow(Sender: TObject);
begin
 quRashodTara.Close;
 quRashodTara.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
 quRashodTara.Open;
end;


function TfmRashodTov.DelayDay: integer;
begin
 spGetDayDelay.Close;
 spGetDayDelay.ParamByName('@Tip').AsInteger:=1;
 spGetDayDelay.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
 spGetDayDelay.Open;
 if quNaklRBuh.AsInteger=3 then
  Result:=spGetDayDelayDayDelayKASSA.AsInteger
 else
  Result:=spGetDayDelayDayDelayBank.AsInteger;
 spGetDayDelay.Close;
end;

procedure TfmRashodTov.EditDateOplExit(Sender: TObject);
begin
  dmDataModule.quGetUsers.Close;
  dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
  dmDataModule.quGetUsers.Open;
 if not dmDataModule.quGetUsersEnableNaklRForDebtor.AsBoolean then
  begin
    if fmRashodTov.quNaklRDateOpl.AsDateTime > (fmRashodTov.quNaklRDateNakl.AsDateTime+DelayDay)
      then
        begin
          Application.MessageBox('Дата оплаты не может быть больше заранее заданой','Внимание',MB_OK);
          fmRashodTov.quNaklRDateOpl.AsDateTime := fmRashodTov.quNaklRDateNakl.AsDateTime + DelayDay;
        end;
  end;
  dmDataModule.quGetUsers.Close;
end;

procedure TfmRashodTov.acAddTovarExecute(Sender: TObject);
var
 Ost:TOstRet;
 i,j:integer;
 ListTovar:TList;
begin
   if (quNaklRBuh.AsInteger=2) and (not DogovorExist) then
    begin
     ShowMessage('Нет договора!');
     exit;
    end;
   ListTovar:=TList.Create;
   try
   if quNaklRBuh.AsInteger=4 then
    OstatokBuhForRashod(quNaklRDateNakl.AsDateTime,ListTovar)
   else
    GetOstatok(quNaklRColnPrice.Asinteger,
               quNaklRServiceNo.AsInteger,
               quNaklRSkladNo.AsInteger,
               quNaklRBuh.AsInteger,
               quNaklRPostNo.AsInteger,
               fmRashodTov.Slavik,1,
               ListTovar);
   if quNaklR.State=dsEdit then quNaklR.Post;
   for j:=0 to ListTovar.Count-1 do
    begin
     Ost:=POstRet(ListTovar[j])^;
     if (Ost.TovarNo<>0) and (Ost.Kol > 0) then
      begin
       if (Ost.TaraExists) and (quNaklRSummaTara.AsCurrency=0) and (quNaklRAddTaraAuto.AsBoolean) then
        begin
         if quNaklRBuh.AsInteger=3 then
          begin
           quNaklR.Edit;
           quNaklRDefaultTipTara.AsInteger:=3;
           quNaklR.Post;
          end
         else
          begin
           repeat
           i:=SelectItem('Укажите тип тары!',['Продажа тары (c НДС)','Возвратная']);
           until i<>-1;
           quNaklR.Edit;
           case i of
            1:begin
               quNaklRDefaultTipTara.AsInteger:=1;
              end;
            0:quNaklRDefaultTipTara.AsInteger:=3;
           end;
           quNaklR.Post;
          end;
        end;
       if (quNaklRBuh.AsInteger=2) and
          (((Ost.IsSpirt) and (not LicenseExist)) or
           ((Ost.IsTobaco) and (not TobacoLicenseExist))) then
        begin
         ShowMessage('Нет лицензии!');
        end
       else
        begin
         if (quNaklRBuh.AsInteger=2) and
          (((Ost.IsSpirt) and (not LicenseIsOk)) or
           ((Ost.IsTobaco) and (not TobacoLicenseIsOk))) then
          begin
           ShowMessage('Просрочена лицензия!');
           LicenseIsOk:=True;
           TobacoLicenseIsOk:=True;
          end;
         quRashod.Append;
         quRashodTovarNo.AsInteger:=Ost.TovarNo;
         quRashodNameTovar.AsString:=Ost.NameTovar;
         quRashodKol.AsFloat:=Ost.Kol;
         quRashodPriceOut.AsFloat:=Ost.Price;
         quRashodPriceIn.AsFloat:=Ost.AvgPriceIn;
         quRashodBasePrice.AsFloat:=Ost.BasePrice;
         quRashodPriceOutFirst.AsFloat:=Ost.Price;
         quRashodSurPrice.AsFloat:=Ost.SurPrice;
         quRashodSkladNo.AsInteger:=Ost.SkladNo;
         quRashodColnPrice.AsInteger:=Ost.ColnPrice;
         quRashodTovarTip.AsInteger:=Ost.TovarTip;
         quRashodPartyNo.AsString:=Ost.PartyNo;
         quRashodInventoryNumber.AsString:=Ost.InventoryNumber;
         quRashodSeriesNumber.AsString:=Ost.SeriesNumber;
         quRashodTipNDS.AsInteger:= Ost.TipNDS;
         quRashod.Post;
        end;
      end;
     if quRashod.State=dsInsert then quRashod.Cancel;
   end
   finally
   for j:=0 to ListTovar.Count-1 do
    FreeMem(POstRet(ListTovar[j]));
   ListTovar.Free;
   end;
 SetMakeTara;
end;

function ToRashodFromBarCode(S:string):integer;
begin
 Result:=0;
 if not fmEditKolForRashod.Showing then
  begin
   fmRashodTov.spGetTovarNoFromBarCode.ParamByName('@BarCode').AsString:=S;
   fmRashodTov.spGetTovarNoFromBarCode.Open;
   fmEditKolForRashod.teNameTovar.Text:=fmRashodTov.spGetTovarNoFromBarCodeNameTovar.AsString;
   fmEditKolForRashod.ceKol.Value:=0;
   if not fmRashodTov.spGetTovarNoFromBarCode.IsEmpty then
    begin
     if (fmEditKolForRashod.ShowModal=mrOk) and
        (fmEditKolForRashod.ceKol.Value>0) then
      begin
       with fmRashodTov do
        begin
         spGetOstatokForRashod.ParamByName('@TovarNo').AsSmallInt:=fmRashodTov.spGetTovarNoFromBarCodeTovarNo.AsInteger;
         spGetOstatokForRashod.ParamByName('@Kol').AsCurrency:=fmEditKolForRashod.ceKol.Value;
         spGetOstatokForRashod.ParamByName('@Buh').AsCurrency:=fmRashodTov.quNaklRBuh.AsInteger;
         spGetOstatokForRashod.Open;
         while not spGetOstatokForRashod.Eof do
          begin
           quRashod.Append;
           quRashodTovarNo.AsInteger:=spGetTovarNoFromBarCodeTovarNo.AsInteger;
           quRashodTipNDS.AsInteger:=spGetTovarNoFromBarCodeTipNDS.AsInteger;
           quRashodNameTovar.AsString:=spGetTovarNoFromBarCodeNameTovar.AsString;
           quRashodKol.AsFloat:=spGetOstatokForRashodKol.AsCurrency;
          quRashodPriceOut.AsFloat:=spGetTovarNoFromBarCodePrice1.AsCurrency;//Ost.Price;
           quRashodPriceIn.AsFloat:=spGetOstatokForRashodPriceIn.AsCurrency;
           quRashodBasePrice.AsFloat:=spGetTovarNoFromBarCodePrice1.AsCurrency;
          quRashodPriceOutFirst.AsFloat:=spGetTovarNoFromBarCodePrice1.AsCurrency;//Ost.Price;
           quRashodSurPrice.AsFloat:=spGetTovarNoFromBarCodeSurPrice1.AsCurrency;
           quRashodSkladNo.AsInteger:=spGetOstatokForRashodSkladNo.AsInteger;
           quRashodColnPrice.AsInteger:=quNaklRColnPrice.AsInteger;//Ost.ColnPrice;
           quRashodTovarTip.AsInteger:=spGetTovarNoFromBarCodeTip.AsInteger;
           quRashodPartyNo.AsString:=spGetOstatokForRashodPartyNo.AsString;
           quRashod.Post;
           spGetOstatokForRashod.Next;
          end;
         spGetOstatokForRashod.Close;
         if quRashod.State=dsInsert then quRashod.Cancel;
        end //with
      end; //ShowModal
    end; //is empty
   fmRashodTov.spGetTovarNoFromBarCode.Close;
  end;//not Showing
end;

procedure TfmRashodTov.acAddTaraExecute(Sender: TObject);
var
 PrihTara:TPrihTara;
begin
   PrihTara:=PrihodTara(quNaklRDefaultTipTara.AsInteger);
   if PrihTara.TaraNo>0 then
    begin
     quRashodTara.Append;
     quRashodTaraTaraNo.AsInteger:=PrihTara.TaraNo;
     quRashodTaraNameTara.AsString:=PrihTara.NameTara;
     quRashodTaraKol.AsCurrency:=PrihTara.Kol;
     quRashodTaraPrice.AsCurrency:=PrihTara.PriceIn;
     quRashodTaraTipTara.AsInteger:=PrihTara.TipTara;
     quRashodTaraTipNDS.AsInteger :=PrihTara.TipNDS; 
     quRashodTara.Post;
    end;
   if quRashodTara.State=dsInsert then quRashodTara.Cancel;
 SetMakeTara;
end;

procedure TfmRashodTov.acDelTovarExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   quRashod.Delete;
  end;
end;

procedure TfmRashodTov.acDelTaraExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   quRashodTara.Delete;
  end;
end;

procedure TfmRashodTov.acSurPriceExecute(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Подарок',['На одной позиции','Равномерно']);
 case i of
  0:begin
     spCountSurprice.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
     spCountSurprice.ExecProc;
    end;
  1:begin
     spCountSurprice2.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
     spCountSurprice2.ExecProc;
    end;
 end;
 quRashod.Close;
 quRashod.Open;
 quRashodAfterPost(quRashod);
end;

procedure TfmRashodTov.acMakeNaklRTaraExecute(Sender: TObject);
begin
 MakeNaklTaraFromNaklR(quNaklRNaklNo.AsInteger);
 SetMakeTara;
 quRashodTaraAfterPost(quRashodTara);
end;

procedure TfmRashodTov.acPrintNaklRExecute(Sender: TObject);
begin
 PrintNaklRGlobal_Fr(quNaklRNaklNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);

{ if quNaklRBuh.AsInteger=3 then
  PrintNaklRNakl(quNaklRNaklNo.AsInteger)
 else
  PrintNaklRFR(quNaklRNaklNo.AsInteger);}
end;

procedure TfmRashodTov.acPrintNalogNaklExecute(Sender: TObject);
begin
 PrintNaklNdsNew(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.acCheckSkladExecute(Sender: TObject);
begin
 PrintCheckSkladFRF(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.acPrintSurpriceExecute(Sender: TObject);
begin
 PrintSurprice(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.acPrintSchetExecute(Sender: TObject);
begin
 PrintSchet(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.acPrintPaketDocExecute(Sender: TObject);
begin
 PrintPaketDoc(quNaklRNaklNo.AsInteger)
end;

procedure TfmRashodTov.acZaberiJaschikiKozelExecute(Sender: TObject);
begin
 PrintNaklPak(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.acPrintTTExecute(Sender: TObject);
begin
 PrintNaklTT(quNaklRNaklNo.AsInteger);
end;

procedure TfmRashodTov.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acDelTovar.Enabled:=not quRashod.IsEmpty;
 acDelTara.Enabled:=not quRashodTara.IsEmpty;
 acPrintNalogNakl.Enabled:=(quNaklRBuh.AsInteger<>3);
end;

procedure TfmRashodTov.SetMakeTara;
begin
  acMakeNaklRTara.Visible := ((CheckExistsPakTaraInNakl(quNaklRNaklNo.AsInteger)
    and (not CheckExistsNaklTara(quNaklRNaklNo.AsInteger))));
  acMakeNaklRTara.Enabled :=  acMakeNaklRTara.Visible;
end;

procedure TfmRashodTov.FormCreate(Sender: TObject);
begin
 AutoSet := True;
end;

procedure TfmRashodTov.quRashodAfterEdit(DataSet: TDataSet);
begin
 Rashod_OldValue :=  quRashodKol.AsCurrency;
end;

procedure TfmRashodTov.quRashodTaraAfterEdit(DataSet: TDataSet);
begin
 RashodTara_OldValue :=  quRashodTaraKol.AsCurrency;
end;

procedure TfmRashodTov.ChangePost;
var
 RetPostForRashod:TRetPostForRashod;
 OldPostNo:integer;
 lSum : Boolean;
 Info:TRInfoAddressPost;
begin
 OldPostNo:=quNaklRPostNo.AsInteger;
 RetPostForRashod:=PostForRashod(0);

 if (RetPostForRashod.PostNo<>OldPostNo) and
    (OldPostNo<>0) and
    (quRashod.Active) and
    (not quRashod.IsEmpty) then
  begin
   ShowMessage('Запрещено изменять партнера!');
   exit;
  end;

 if CheckAllLocksForOrderNew(-1, RetPostForRashod.PostNo, RetPostForRashod.AddressNo,1,true,Info,lSum  ) then exit;

 if lSum then
    begin
     deNamePost.Font.Color:=clRed;
     deNamePost.Font.Style:=deNamePost.Font.Style+[fsBold];
    end;

 if (RetPostForRashod.PostNo>0) then
  begin
   if RetPostForRashod.OKPO='' then
    begin
     ShowMessage('Отсутствует код ОКПО! Отпуск запрещен!');
     exit;
    end;

   if not (quNaklR.State in [dsEdit,dsInsert]) then
    quNaklR.Edit;
   quNaklRPostNo.AsInteger:=RetPostForRashod.PostNo;
   quNaklRPostNoFirst.AsInteger:=RetPostForRashod.PostNo;
   quNaklRNamePost.AsString:=RetPostForRashod.NamePost;
   quNaklRAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   quNaklRColnPriceChange(nil);
   quNaklRSotrudNo.AsInteger:=RetPostForRashod.SotrudNo;

   CheckAllLocksForOrderNew(-1, RetPostForRashod.PostNo, RetPostForRashod.AddressNo,2,false,Info,lSum );
   DogovorExist:= Info.DogovorExist;
   LicenseExist:= Info.LicenseExist;
   LicenseIsOk := Info.LicenseIsOk;
   TobacoLicenseExist:= Info.TobacoLicenseExist;
   TobacoLicenseIsOk := Info.TobacoLicenseIsOk;

   quNaklRContractNo.AsInteger:=0;
   quContracts.Close;
    quContracts.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
   quContracts.Open;
   cbContract.Items.Clear;
   cbContract.Values.Clear;
   if not quContracts.Eof then quNaklRContractNo.AsInteger := quContractsContractNo.AsInteger;
   while not quContracts.Eof do
    begin
     cbContract.Items.Add(quContractsFullNameContract.AsString);
     cbContract.Values.Add(quContractsContractNo.AsString);
     quContracts.Next;
    end;
  end
end;

end.

