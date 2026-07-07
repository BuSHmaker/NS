unit Data0;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, RxQuery, OrderHodkaForm, SysTools, inifiles, ImgList,
  frxExportText, frxExportImage, frxExportCSV, frxExportMail, frxChBox,
  frxClass, frxGZip, frxExportXML, frxExportXLS, frxExportRTF,
  frxExportHTML, frxExportPDF, frxDMPExport, frxBDEComponents, frxCross,
  frxOLE, frxDCtrl, frxChart, frxRich, frxBarcode, frxExportBaseDialog;

type
  TdmDataModule = class(TDataModule)
    dbDataBase: TDatabase;
    rxqryOrderHodka1: TRxQuery;
    dsOrderHodka: TDataSource;
    rxqryOrderHodka1OrderNo: TIntegerField;
    rxqryOrderHodka1DateOrder: TDateTimeField;
    rxqryOrderHodka1Kol: TBCDField;
    rxqryOrderHodka1Note: TStringField;
    rxqryOrderHodka1PostNo: TSmallintField;
    rxqryOrderHodka1AddressNo: TSmallintField;
    UpdateSQLOrderHodka: TUpdateSQL;
    qryPost1: TQuery;
    qryPost1PostNo: TSmallintField;
    qryPost1Name: TStringField;
    rxqryOrderHodka1Name: TStringField;
    rxqryOrderHodka1Address: TStringField;
    rxqryOrderHodka1Marked: TBooleanField;
    qryAddressPost1: TQuery;
    qryAddressPost1PostNo: TSmallintField;
    qryAddressPost1AddressNo: TSmallintField;
    qryAddressPost1Address: TStringField;
    qryAddressPost1RegionName: TStringField;
    qryAddressPost1WorkTime: TStringField;
    rxqryOrderHodka1Expense: TBooleanField;
    rxqryOrderHodka1ExpDate: TDateTimeField;
    rxqryOrderHodka1RegionName: TStringField;
    spSelectNaklToHodka: TStoredProc;
    qryContainer: TQuery;
    qryContainerCNT_ID: TAutoIncField;
    qryContainerCNT_LEFT: TIntegerField;
    qryContainerCNT_TOP: TIntegerField;
    qryContainerCNT_NAME: TStringField;
    qryContainerCNT_DATE: TDateTimeField;
    qryContainerCNT_SIGN: TIntegerField;
    qryContainerCNT_OBJID: TIntegerField;
    qryContainerCNT_OBJNAME: TStringField;
    spSelectNaklToHodkaNaklNo: TIntegerField;
    spSelectNaklToHodkaNom: TIntegerField;
    spSelectNaklToHodkaSumma: TBCDField;
    spSelectNaklToHodkaName: TStringField;
    spSelectNaklToHodkaAddress: TStringField;
    spSelectNaklToHodkaKolPak: TBCDField;
    spSelectNaklToHodkaRegionName: TStringField;
    spSelectNaklToHodkaWeight: TBCDField;
    spSelectNaklToHodkaDateNakl: TDateTimeField;
    spSelectNaklToHodkaTip: TSmallintField;
    spSelectNaklToHodkaPostNo: TSmallintField;
    spSelectNaklToHodkaAddressNo: TSmallintField;
    quWork: TQuery;
    quDrivers: TRxQuery;
    dsDrivers: TDataSource;
    UpdateDrivers: TUpdateSQL;
    quDriversDriverNo: TSmallintField;
    quDriversDriverName: TStringField;
    quDriversPhone: TStringField;
    quDriversAddress: TStringField;
    quDriversDescription: TStringField;
    spSelectNaklToHodkaMark: TSmallintField;
    spSelectNaklToHodkaCategorName: TStringField;
    ImageList1: TImageList;
    quTariffs: TRxQuery;
    quTariffsCarNo: TSmallintField;
    quTariffsDriverNo: TSmallintField;
    quTariffsFirstCity: TBCDField;
    quTariffsSecondCity: TBCDField;
    quTariffsCostOfkm: TBCDField;
    quTariffsCarName: TStringField;
    quTariffsDriverName: TStringField;
    dsTariffs: TDataSource;
    UpdateTariffs: TUpdateSQL;
    quCars: TRxQuery;
    quCarsCarNo: TSmallintField;
    quCarsCarName: TStringField;
    quCarsPhone: TStringField;
    quCarsDescription: TStringField;
    dsCars: TDataSource;
    quTariffsCarNoLC: TStringField;
    quTariffsDriverNoLC: TStringField;
    spGetSummaHodka: TStoredProc;
    spGetSummaHodkaSumma: TBCDField;
    quTariffsExpeditor: TQuery;
    quTariffsExpeditorTipHodkaNo: TSmallintField;
    quTariffsExpeditorTipCarsNo: TSmallintField;
    quTariffsExpeditorParam1: TSmallintField;
    quTariffsExpeditorParam2: TSmallintField;
    quTariffsExpeditorCost: TBCDField;
    quTariffsDrivers: TQuery;
    quTariffsDriversTipHodkaNo: TSmallintField;
    quTariffsDriversParam1: TSmallintField;
    quTariffsDriversParam2: TSmallintField;
    quTariffsDriversCost: TBCDField;
    quTariffsDriversOpt: TBooleanField;
    quTipCars: TQuery;
    quTipCarsTipNo: TSmallintField;
    quTipCarsTipName: TStringField;
    quTipCarsTipCalc: TSmallintField;
    quTipHodka: TQuery;
    quTipHodkaTipNo: TSmallintField;
    quTipHodkaTipName: TStringField;
    quTipHodkaTipCalc: TSmallintField;
    quGetPost: TQuery;
    rxqryOrderHodka1PointNo: TSmallintField;
    qryAddressPost1PointNo: TSmallintField;
    qryAddressPost1TimeDelivery: TDateTimeField;
    qryAddressPost1LicenseNo: TStringField;
    qryAddressPost1LicenseDate: TDateTimeField;
    qryAddressPost1LicenseVidNo: TSmallintField;
    qryAddressPost1TobacoLicenseNo: TStringField;
    qryAddressPost1TobacoLicenseDate: TDateTimeField;
    qryAddressPost1TobacoLicenseVidNo: TSmallintField;
    qryAddressPost1SpravDostavka: TStringField;
    spSelectNaklToHodkaWorkTime: TStringField;
    spSelectNaklToHodkaSpravDostavka: TStringField;
    spSelectNaklToHodkaTimeDelivery: TDateTimeField;
    spSelectNaklToHodkaPrintCondition: TSmallintField;
    spSelectNaklToHodkaPointNo: TSmallintField;
    spSelectNaklToHodkaShortName: TStringField;
    rxqryOrderHodka: TStoredProc;
    qryAddressPost: TStoredProc;
    qryPost: TStoredProc;
    rxqryOrderHodkaPointNo: TSmallintField;
    rxqryOrderHodkaPostNo: TIntegerField;
    rxqryOrderHodkaAddressNo: TSmallintField;
    rxqryOrderHodkaRegionName: TStringField;
    rxqryOrderHodkaAddress: TStringField;
    rxqryOrderHodkaShortName: TStringField;
    rxqryOrderHodkaOrderNo: TIntegerField;
    rxqryOrderHodkaDateOrder: TDateTimeField;
    rxqryOrderHodkaKol: TBCDField;
    rxqryOrderHodkaNote: TStringField;
    rxqryOrderHodkaMarked: TBooleanField;
    rxqryOrderHodkaExpense: TBooleanField;
    rxqryOrderHodkaExpDate: TDateTimeField;
    qryAddressPostPointNo: TSmallintField;
    qryAddressPostPostNo: TIntegerField;
    qryAddressPostAddressNo: TSmallintField;
    qryAddressPostTimeDelivery: TDateTimeField;
    qryAddressPostRegionName: TStringField;
    qryAddressPostAddress: TStringField;
    qryAddressPostLicenseNo: TStringField;
    qryAddressPostLicenseDate: TDateTimeField;
    qryAddressPostLicenseVidNo: TSmallintField;
    qryAddressPostTobacoLicenseNo: TStringField;
    qryAddressPostTobacoLicenseDate: TDateTimeField;
    qryAddressPostTobacoLicenseVidNo: TSmallintField;
    qryAddressPostWorkTime: TStringField;
    qryAddressPostSpravDostavka: TStringField;
    qryAddressPostShortName: TStringField;
    qryPostPostNo: TIntegerField;
    qryPostPointNo: TSmallintField;
    qryPostName: TStringField;
    qryPostOKPO: TStringField;
    qryPostNameLong: TStringField;
    qryPostAddress: TStringField;
    qryPostPhone: TStringField;
    qryPostCodeNDS: TStringField;
    qryPostNoSvidNDS: TStringField;
    qryPostCategorNo: TSmallintField;
    qryPostAddressFact: TStringField;
    qryPostShortName: TStringField;
    rxqryOrderHodkaPointPostNo: TIntegerField;
    qryAddressPostPointPostNo: TIntegerField;
    qryPostPointPostNo: TIntegerField;
    rxqryOrderHodkaName: TStringField;
    quTariffsCostOfHour: TSmallintField;
    frxBarCodeObject1: TfrxBarCodeObject;
    frxRichObject1: TfrxRichObject;
    frxChartObject1: TfrxChartObject;
    frxDialogControls1: TfrxDialogControls;
    frxOLEObject1: TfrxOLEObject;
    frxCrossObject1: TfrxCrossObject;
    frxBDEComponents1: TfrxBDEComponents;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    frxPDFExport1: TfrxPDFExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxRTFExport1: TfrxRTFExport;
    frxXLSExport1: TfrxXLSExport;
    frxXMLExport1: TfrxXMLExport;
    frxBMPExport1: TfrxBMPExport;
    frxJPEGExport1: TfrxJPEGExport;
    frxTIFFExport1: TfrxTIFFExport;
    frxGZipCompressor1: TfrxGZipCompressor;
    frxCheckBoxObject1: TfrxCheckBoxObject;
    frxMailExport1: TfrxMailExport;
    frxCSVExport1: TfrxCSVExport;
    frxGIFExport1: TfrxGIFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    quLocked: TQuery;
    quBottle: TQuery;
    quBottleNameTara: TStringField;
    quGetSummaHodka: TQuery;
    quGetSummaHodkaSumma: TBCDField;
    quGetOstatokFuel: TQuery;
    quGetOstatokFuelostatok: TBCDField;
    quPoints: TQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    quPointsDataBasename: TStringField;
    quPointsShortName: TStringField;
    rxqryOrderHodkaLCPointName: TStringField;
    SaveDialogForExcel: TSaveDialog;
    quMenu: TQuery;
    quMenuUserNo: TSmallintField;
    quMenuItemName: TStringField;
    quMenuEnabled: TBooleanField;
    procedure rxqryOrderHodka1NewRecord(DataSet: TDataSet);
    procedure rxqryOrderHodka1BeforeDelete(DataSet: TDataSet);
    procedure rxqryOrderHodka1BeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure quDriversBeforePost(DataSet: TDataSet);
    procedure quDriversBeforeDelete(DataSet: TDataSet);
    procedure quTariffsBeforeDelete(DataSet: TDataSet);
    procedure quTariffsBeforePost(DataSet: TDataSet);
    procedure dbDataBaseBeforeConnect(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FirmNo:integer;
    //Таблица Заказы
    procedure SelectFromOrderHodka(var List: TStringList; SetOrderHodka: TSetOrderHodka; EditType: TEditType);
    //Таблица Накладные
    procedure SelectFromInvoiceHodka(var List: TStringList; SetOrderHodka: TSetOrderHodka);
    //Таблица Контейнеры
    procedure SelectFromContainer(var List: TStringList; OpenDate: TDateTime);
    procedure SelectFromContainerWidthDate(var List: TStringList; SetOrderHodka: TSetOrderHodka);
    procedure SelectFromContainerWidthDateToOpen(var List: TStringList; SetOrderHodka: TSetOrderHodka);
    function  tblContainer_Insert(Left, Top: Integer; const iName: String; OpenDate: TDateTime; Sign: Integer; var ObjID: Integer; var ObjName: String; var ID: Integer): Boolean;
    function  tblContainer_Update(ID: Integer; Left, Top: Integer; const iName: String; OpenDate: TDateTime; Sign: Integer): Boolean;
    function  tblContainer_SavePos(ID: Integer; Left, Top: Integer): Boolean;
    function  tblContainer_Delete(ID: Integer): Boolean;
    procedure CloseContainer;
    //Таблица Контейнеры машин
    procedure SelectFromContainerCarsWidthDate(var List: TStringList; SetOrderHodka: TSetOrderHodka);
    //function  tblContainerCars_Insert(Left, Top: Integer; const iName: String; OpenDate: TDateTime; CarNo, Sign: Integer; var ObjID: Integer; var ObjName: String; var ID: Integer): Boolean;
    //function  tblContainerCars_Delete(CarNo: Integer; CurDate: TDateTime): Boolean;

    //Таблица Данные контейнера
    procedure SelectFromContainerData(var List: TStringList; CntID: Integer);
    function  tblContainerData_Insert(CntID, OrderNo: Integer; var ID: Integer): Boolean;
    function  tblContainerData_Update(ID: Integer; CntID, OrderNo: Integer): Boolean;
    function  tblContainerData_Delete(ID, OrderNo: Integer): Boolean;
    function  DeleteContainerData(CntID: Integer): Boolean;
    function  GetTotalKolFromContainerData(CntID: Integer): Integer;

    //Таблица Данные контейнера машин
    procedure SelectFromContainerCarsData(var List: TStringList; CntID: Integer);
    function  tblContainerCarsData_Insert(CntID, NaklNo, PointNo : Integer; var ID: Integer): Boolean;
    function  tblContainerCarsData_Delete(NaklNo: Integer): Boolean;
    function  GetTotalKolFromContainerCarsData(CntID: Integer): Integer;

    //Таблица Данные контейнера заказов
    procedure SelectFromContainerOrderData(var List: TStringList; CntID: Integer);
    function  tblContainerOrderData_Insert(HodkaNo, OrderNo: Integer; var ID: Integer): Boolean;
    function  tblContainerOrderData_Delete(ID: Integer): Boolean;
    function  GetTotalKolFromContainerOrderData(CntID: Integer): Integer;

    //Подобрать накладные под заказы или наоборот
    function NaklToOrder(SetOrderHodka: TSetOrderHodka): Boolean;


    function GetOstatokFuel(DateEnd:TDate;CarNo : integer):Double;
  end;
  function PrePrintNaklR(NaklNo, PointNo : integer):Boolean;
  function GetDateTime: TDateTime;
  function GetDate: TDate;
  procedure SelectFromAddressPost(var List: TStringList; PostNo: Integer);
  procedure SelectFromCustomer(var List: TStringList);
  procedure ReadBottle;
  function GetNameBottle(Index:integer):string;
  function GetSummaHodka(HodkaNo:integer):Double;
//  function Coder(Value:string):string;

  function GetGP():PChar; stdcall; external 'NSDLL';
  function GetGL():Pchar; stdcall; external 'NSDLL';

const
  SearchSet = ['A'..'Z','a'..'z','а'..'я','А'..'Я','0'..'9'];


var
 dmDataModule: TdmDataModule;
 UserNo,CodeAccess :SmallInt;
 EnableLockedNakl,EnableViewRoute,EnableChangeRoute: boolean;
 PartDistanceWithCargo : Double;
 AppTitle, UserName : string;
 InputOrderDate: TDateTime;
 BottleList : TStringList;
 PrivateDir:string;


implementation

{$R *.DFM}

uses ObjTable, MessageOwn;

function PrePrintNaklR(NaklNo, PointNo : integer):Boolean;
var PrintCondition : integer;
    BaseName :string;
begin
with dmDataModule do
 begin
  Result := True;
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('SELECT PrintCondition FROM NaklR WHERE NaklNo=:NaklNo');
  quWork.Prepare;
  quWork.ParamByName('NaklNo').AsInteger := NaklNo;
  quWork.Open;
  PrintCondition := quWork.FieldByName('PrintCondition').AsInteger;
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('SELECT DataBaseName FROM Points WHERE PointNo=:PointNo');
  quWork.Prepare;
  quWork.ParamByName('PointNo').AsInteger := PointNo;
  quWork.Open;
  BaseName := quWork.FieldByName('DataBaseName').AsString;
  quWork.Close;
    if PrintCondition = 1 then
     begin
      if Application.MessageBox('Печатать еще раз?', 'Печать', MB_YESNO) <> ID_YES then Result := False
     end
    else
   begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('UPDATE '+BaseName+'.dbo.NaklR SET  PrintCondition = :PrintCondition WHERE NaklNo=:NaklNo');
      quWork.Prepare;
      quWork.ParamByName('NaklNo').AsInteger := NaklNo;
      quWork.ParamByName('PrintCondition').AsInteger := 1;
      quWork.ExecSQL;
   end;
 end;
end;

procedure TdmDataModule.SelectFromOrderHodka(var List: TStringList; SetOrderHodka: TSetOrderHodka; EditType: TEditType);
var
  TmpStr: String;
begin
{  if EditType = etAppend then
    TmpStr:= ' OrderHodka.PostNo=Post.PostNo AND OrderHodka.PostNo=AddressPost.PostNo AND OrderHodka.AddressNo=AddressPost.AddressNo AND Expense= 0 ';
  if EditType = etEdit then
    TmpStr:= ' OrderHodka.PostNo=Post.PostNo AND OrderHodka.PostNo=AddressPost.PostNo AND OrderHodka.AddressNo=AddressPost.AddressNo AND Expense= 0 ';
 }
 { if SetOrderHodka.DateBegin > 0 then
    TmpStr:= TmpStr + ' AND (OrderHodka.DateOrder>=:DateBegin) ';
  if SetOrderHodka.DateEnd > 0 then
    TmpStr:= TmpStr + ' AND (OrderHodka.DateOrder<=:DateEnd) ';  }
    TmpStr:= '0=0';
  if SetOrderHodka.PostNo > 0 then
    TmpStr:= TmpStr + ' AND OrderHodka.PostNo=' + IntToStr(SetOrderHodka.PostNo)
    +' AND OrderHodka.PointNo=' + IntToStr(SetOrderHodka.PointNo);

  try
    rxqryOrderHodka.Close;
    rxqryOrderHodka.ParamByName('@where').AsString:= TmpStr;
    rxqryOrderHodka.Prepare;

    if SetOrderHodka.DateBegin > 0 then
      rxqryOrderHodka.ParamByName('@DateBegin').AsDate:= SetOrderHodka.DateBegin;
    if SetOrderHodka.DateEnd > 0 then
      rxqryOrderHodka.ParamByName('@DateEnd').AsDate:= SetOrderHodka.DateEnd;

    rxqryOrderHodka.Open;
    While not rxqryOrderHodka.Eof do
      begin
        List.AddObject(IntToStr(rxqryOrderHodkaOrderNo.Value),
          TOrderHodka.Create(rxqryOrderHodkaOrderNo.Value, rxqryOrderHodkaDateOrder.Value, rxqryOrderHodkaRegionName.Value,
          rxqryOrderHodkaName.Value + ' ,  ' + rxqryOrderHodkaAddress.Value, rxqryOrderHodkaKol.AsInteger, rxqryOrderHodkaMarked.Value));
        rxqryOrderHodka.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы заказов', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromInvoiceHodka(var List: TStringList; SetOrderHodka: TSetOrderHodka);
begin
  try
    spSelectNaklToHodka.Close;

    spSelectNaklToHodka.ParamByName('@DateBegin').AsDate:= SetOrderHodka.DateBegin;
    spSelectNaklToHodka.ParamByName('@DateEnd').AsDate:= SetOrderHodka.DateEnd;

    spSelectNaklToHodka.Open;

    While not spSelectNaklToHodka.Eof do
      begin
        List.AddObject(IntToStr(spSelectNaklToHodkaNom.AsInteger),
          TInvoice.Create(spSelectNaklToHodkaNaklNo.AsInteger, spSelectNaklToHodkaNom.AsInteger, spSelectNaklToHodkaName.AsString, spSelectNaklToHodkaAddress.AsString,
          spSelectNaklToHodkaRegionName.AsString, spSelectNaklToHodkaCategorName.AsString,spSelectNaklToHodkaShortName.AsString, spSelectNaklToHodkaKolPak.AsInteger, spSelectNaklToHodkaTip.AsInteger,
          spSelectNaklToHodkaPostNo.AsInteger, spSelectNaklToHodkaAddressNo.AsInteger,spSelectNaklToHodkaMark.asInteger,spSelectNaklToHodkaPointNo.asInteger));
        spSelectNaklToHodka.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы накладных', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromContainer(var List: TStringList; OpenDate: TDateTime);
var
  TmpContainer: TQuery;

begin
  try
    TmpContainer:= TQuery.Create(nil);
    TmpContainer.DatabaseName:= 'Base';
    TmpContainer.SQL.Add('SELECT CNT_ID, CNT_LEFT, CNT_TOP, CNT_NAME, CNT_DATE, CNT_SIGN, CNT_OBJID, CNT_OBJNAME FROM CONTAINER WHERE CNT_DATE=:CNT_DATE ORDER BY CNT_NAME');
    TmpContainer.ParamByName('CNT_DATE').AsDate:= OpenDate;
    TmpContainer.Open;
    TmpContainer.First;
    While not TmpContainer.Eof do
      begin
        List.AddObject(TmpContainer.FieldByName('CNT_NAME').AsString,
          TContainer.Create(TmpContainer.FieldByName('CNT_ID').AsInteger, TmpContainer.FieldByName('CNT_LEFT').AsInteger, TmpContainer.FieldByName('CNT_TOP').AsInteger,
          TmpContainer.FieldByName('CNT_NAME').AsString, TmpContainer.FieldByName('CNT_SIGN').AsInteger, TmpContainer.FieldByName('CNT_OBJNAME').AsString + IntToStr(TmpContainer.FieldByName('CNT_ID').AsInteger), 0));
        TmpContainer.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы контейнеров', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromContainerWidthDate(var List: TStringList; SetOrderHodka: TSetOrderHodka);
var
  TmpContainer: TQuery;
  TmpStr: String;

begin
  TmpStr:= '';

 if SetOrderHodka.DateBegin > 0 then
    TmpStr:= TmpStr + ' (CNT_DATE>=:DateBegin) ';
  if SetOrderHodka.DateEnd > 0 then
    TmpStr:= TmpStr + ' AND (CNT_DATE<=:DateEnd) ';

  try
    TmpContainer:= TQuery.Create(nil);
    TmpContainer.DatabaseName:= 'Base';
    TmpContainer.SQL.Add('SELECT CNT_ID, CNT_LEFT, CNT_TOP, CNT_NAME, CNT_DATE, CNT_SIGN, CNT_OBJID, CNT_OBJNAME FROM CONTAINER ');
    if TmpStr <> '' then
      TmpContainer.SQL.Add('WHERE ' + TmpStr + ' AND CNT_SIGN = 1 ORDER BY CNT_NAME')
    else
      TmpContainer.SQL.Add('WHERE CNT_SIGN = 1 ORDER BY CNT_NAME');

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').DataType:= ftDate;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').DataType:= ftDate;

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;

    TmpContainer.Open;
    TmpContainer.First;
    While not TmpContainer.Eof do
      begin
        List.AddObject(TmpContainer.FieldByName('CNT_NAME').AsString,
          TContainer.Create(TmpContainer.FieldByName('CNT_ID').AsInteger, TmpContainer.FieldByName('CNT_LEFT').AsInteger, TmpContainer.FieldByName('CNT_TOP').AsInteger,
          TmpContainer.FieldByName('CNT_NAME').AsString, TmpContainer.FieldByName('CNT_SIGN').AsInteger, TmpContainer.FieldByName('CNT_OBJNAME').AsString + IntToStr(TmpContainer.FieldByName('CNT_ID').AsInteger), 0));
        TmpContainer.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы контейнеров', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromContainerWidthDateToOpen(var List: TStringList; SetOrderHodka: TSetOrderHodka);
var
  TmpContainer: TQuery;
  TmpStr: String;

begin
  TmpStr:= '';

  if SetOrderHodka.DateBegin > 0 then
    TmpStr:= TmpStr + ' (CNT_DATE>=:DateBegin) ';
  if SetOrderHodka.DateEnd > 0 then
    TmpStr:= TmpStr + ' AND (CNT_DATE<=:DateEnd) ';

  try
    TmpContainer:= TQuery.Create(nil);
    TmpContainer.DatabaseName:= 'Base';
    TmpContainer.SQL.Add('SELECT CNT_ID, CNT_LEFT, CNT_TOP, CNT_NAME, CNT_DATE, CNT_SIGN, CNT_OBJID, CNT_OBJNAME FROM CONTAINER ');
    if TmpStr <> '' then
      TmpContainer.SQL.Add('WHERE ' + TmpStr + ' AND CNT_SIGN = 0 ORDER BY CNT_NAME')
    else
      TmpContainer.SQL.Add('WHERE CNT_SIGN = 0 ORDER BY CNT_NAME');

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').DataType:= ftDate;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').DataType:= ftDate;

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;

    TmpContainer.Open;
    TmpContainer.First;
    While not TmpContainer.Eof do
      begin
        List.AddObject(TmpContainer.FieldByName('CNT_NAME').AsString,
          TContainer.Create(TmpContainer.FieldByName('CNT_ID').AsInteger, TmpContainer.FieldByName('CNT_LEFT').AsInteger, TmpContainer.FieldByName('CNT_TOP').AsInteger,
          TmpContainer.FieldByName('CNT_NAME').AsString, TmpContainer.FieldByName('CNT_SIGN').AsInteger, TmpContainer.FieldByName('CNT_OBJNAME').AsString + IntToStr(TmpContainer.FieldByName('CNT_ID').AsInteger), 0));
        TmpContainer.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы контейнеров', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.tblContainer_Insert(Left, Top: Integer; const iName: String; OpenDate: TDateTime; Sign: Integer; var ObjID: Integer; var ObjName: String; var ID: Integer): Boolean;
var
  qryCnt, CntInsert: TQuery;
  CountName: Integer;

begin
  Result:= False;

  if iName = '' then
  begin
    MessageDlg('Наименование должно быть задано', mtError, [mbOK], 0);
    Exit;
  end;

  //проверка на текущую дату
  qryCnt:= TQuery.Create(nil);
  qryCnt.DatabaseName:= 'Base';
  qryCnt.SQL.Add('SELECT COUNT(*) AS CountName FROM CONTAINER WHERE CNT_NAME=:CNT_NAME AND CNT_DATE=:CNT_DATE');
  qryCnt.ParamByName('CNT_NAME').AsString:= iName;
  qryCnt.ParamByName('CNT_DATE').AsDate:= OpenDate;
  try
    qryCnt.Open;
    CountName:= qryCnt.FieldByName('CountName').AsInteger;
  finally
    qryCnt.Free;
  end;
  if CountName > 0 then
  begin
    MessageDlg('Такая запись уже существует', mtError, [mbOK], 0);
    Exit;
  end;

  CntInsert:= TQuery.Create(nil);
  CntInsert.DatabaseName:= 'Base';
  CntInsert.SQL.Add('INSERT INTO CONTAINER (CNT_LEFT, CNT_TOP, CNT_NAME, CNT_SIGN, CNT_DATE, CNT_OBJID, CNT_OBJNAME) ');
  CntInsert.SQL.Add('VALUES (:Left, :Top, :Name, :Sign, :Date, :ObjID, :ObjName)');
  CntInsert.ParamByName('Left').AsInteger:= Left;
  CntInsert.ParamByName('Top').AsInteger:= Top;
  CntInsert.ParamByName('Name').AsString:= iName;
  CntInsert.ParamByName('Sign').AsInteger:= Sign;
  CntInsert.ParamByName('Date').AsDate:= OpenDate;
  CntInsert.ParamByName('ObjID').AsInteger:= 1;
  CntInsert.ParamByName('ObjName').AsString:= 'Cnt';
  try
    dbDataBase.StartTransaction;
    try
      CntInsert.ExecSQL;
      dbDataBase.Commit;
    finally
      CntInsert.Free;
    end;
    qryContainer.Close;
    qryContainer.Open;
    qryContainer.Last;
    ID:= qryContainerCNT_ID.Value;
    ObjID:= qryContainerCNT_ID.Value;
    ObjName:= 'Cnt';
    qryContainer.Close;
    Result:= True;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function  TdmDataModule.tblContainer_Update(ID: Integer; Left, Top: Integer; const iName: String; OpenDate: TDateTime; Sign: Integer): Boolean;
var
  qryCnt, CntUpdate: TQuery;
  CountName: Integer;

begin
  Result:= False;

  if iName = '' then
  begin
    MessageDlg('Наименование должно быть задано', mtError, [mbOK], 0);
    Exit;
  end;

  qryCnt:= TQuery.Create(nil);
  qryCnt.DatabaseName:= 'Base';
  qryCnt.SQL.Add('SELECT COUNT(*) AS CountName FROM CONTAINER WHERE CNT_NAME=:CNT_NAME AND CNT_DATE=:CNT_DATE AND CNT_ID <> :CNT_ID');
  qryCnt.ParamByName('CNT_ID').AsInteger:= ID;
  qryCnt.ParamByName('CNT_NAME').AsString:= iName;
  qryCnt.ParamByName('CNT_DATE').AsDate:= OpenDate;
  try
    qryCnt.Open;
    CountName:= qryCnt.FieldByName('CountName').AsInteger;
  finally
    qryCnt.Free;
  end;
  if CountName > 0 then
  begin
    MessageDlg('Такая запись уже существует', mtError, [mbOK], 0);
    Exit;
  end;

  CntUpdate:= TQuery.Create(nil);
  CntUpdate.DatabaseName:= 'Base';
  CntUpdate.SQL.Add('UPDATE CONTAINER SET CNT_SIGN=:Sign, CNT_LEFT=:Left, CNT_TOP=:Top, CNT_NAME=:Name WHERE CNT_ID=:ID');
  CntUpdate.ParamByName('ID').AsInteger:= ID;
  CntUpdate.ParamByName('Sign').AsInteger:= Sign;
  CntUpdate.ParamByName('Top').AsInteger:= Top;
  CntUpdate.ParamByName('Left').AsInteger:= Left;
  CntUpdate.ParamByName('Name').AsString:= iName;

  try
    dbDataBase.StartTransaction;
    try
      CntUpdate.ExecSQL;
      dbDataBase.Commit;
    finally
      CntUpdate.Free;
    end;
    Result:= True;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;

end;

function  TdmDataModule.tblContainer_Delete(ID: Integer): Boolean;
var
  CntDelete: TQuery;

begin
  Result:= False;
  qryContainer.Open;
  try
    if qryContainer.Locate('CNT_ID', ID, []) then
    begin
      if DeleteContainerData(ID) then
      begin
        CntDelete:= TQuery.Create(nil);
        CntDelete.DatabaseName:= 'Base';
        CntDelete.SQL.Add('DELETE CONTAINER WHERE CNT_ID= :CNT_ID');
        CntDelete.ParamByName('CNT_ID').AsInteger:= ID;
        dbDataBase.StartTransaction;
        try
          CntDelete.ExecSQL;
          dbDataBase.Commit;
          Result:= True;
        finally
          CntDelete.Free;
        end;
      end;
    end;
    qryContainer.Close;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.DeleteContainerData(CntID: Integer): Boolean;
var
  CntDelete: TQuery;

begin
  Result:= True;
  CntDelete:= TQuery.Create(nil);
  CntDelete.DatabaseName:= 'Base';
  CntDelete.SQL.Add('SELECT COUNT(*) AS RecCount FROM CONTAINERDATA WHERE CNT_ID= :CNT_ID');
  CntDelete.ParamByName('CNT_ID').AsInteger:= CntID;
  try
    try
      CntDelete.Open;
      if CntDelete.FieldByName('RecCount').AsInteger > 0 then
      begin
        MessageDlg('Контейнер содержит данные и не может быть удален', mtWarning, [mbOK], 0);
        Result:= False;
      end;
    finally
      CntDelete.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.CloseContainer;
var
  CntUpdate: TQuery;

begin
  CntUpdate:= TQuery.Create(nil);
  CntUpdate.DatabaseName:= 'Base';
  CntUpdate.SQL.Add('UPDATE CONTAINER SET CNT_SIGN=0');
  try
    try
      CntUpdate.ExecSQL;
    finally
      CntUpdate.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromContainerData(var List: TStringList; CntID: Integer);
var
  TmpContainerData: TQuery;

begin
  try
    TmpContainerData:= TQuery.Create(nil);
    try
      TmpContainerData.DatabaseName:= 'Base';
      TmpContainerData.SQL.Add('SELECT CNTDATA_ID, CD.CNT_ID, CD.OrderNo, AP.RegionName, P.Name, AP.Address, OH.DateOrder, OH.Kol, ');
      TmpContainerData.SQL.Add('OH.Note FROM CONTAINERDATA CD, ORDERHODKA OH, POST P, ADDRESSPOST AP ');
      TmpContainerData.SQL.Add('WHERE CD.OrderNo=OH.OrderNo AND OH.PostNo=P.PostNo AND OH.PostNo=AP.PostNo AND OH.AddressNo=AP.AddressNo AND ');
      TmpContainerData.SQL.Add('CD.CNT_ID= :CntID ORDER BY CD.OrderNo');
      TmpContainerData.ParamByName('CntID').AsInteger:= CntID;
      TmpContainerData.Open;
      TmpContainerData.First;
      While not TmpContainerData.Eof do
        begin
          List.AddObject(IntToStr(TmpContainerData.FieldByName('OrderNo').AsInteger),
            TContainerData.Create(TmpContainerData.FieldByName('CNTDATA_ID').AsInteger, TmpContainerData.FieldByName('CNT_ID').AsInteger,
            TmpContainerData.FieldByName('OrderNo').AsInteger, TmpContainerData.FieldByName('DateOrder').AsDateTime,
            TmpContainerData.FieldByName('RegionName').AsString, TmpContainerData.FieldByName('Name').AsString, TmpContainerData.FieldByName('Kol').AsInteger));
          TmpContainerData.Next;
        end;
    finally
      TmpContainerData.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы данных контейнеров', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

function  TdmDataModule.tblContainerData_Insert(CntID, OrderNo: Integer; var ID: Integer): Boolean;
var
  CntDataInsert: TQuery;
  OrderHodkaUpdate: TQuery;

begin
  Result:= False;
  CntDataInsert:= TQuery.Create(nil);
  CntDataInsert.DatabaseName:= 'Base';
  OrderHodkaUpdate:= TQuery.Create(nil);
  OrderHodkaUpdate.DatabaseName:= 'Base';
  CntDataInsert.SQL.Add('INSERT INTO CONTAINERDATA (CNT_ID, OrderNo) ');
  CntDataInsert.SQL.Add('VALUES (:CntID, :OrderNo)');
  CntDataInsert.ParamByName('CntID').AsInteger:= CntID;
  CntDataInsert.ParamByName('OrderNo').AsInteger:= OrderNo;
  OrderHodkaUpdate.SQL.Add('UPDATE ORDERHODKA SET EXPENSE=:Expense, EXPDATE=:ExpDate WHERE ORDERNO=:OrderNo');
  OrderHodkaUpdate.ParamByName('Expense').AsBoolean:= True;
  OrderHodkaUpdate.ParamByName('ExpDate').AsDateTime:= Now();
  OrderHodkaUpdate.ParamByName('OrderNo').AsInteger:= OrderNo;
  try
    dbDataBase.StartTransaction;
    try
      CntDataInsert.ExecSQL;
      OrderHodkaUpdate.ExecSQL;
      dbDataBase.Commit;
      Result:= True;
    finally
      CntDataInsert.Free;
      OrderHodkaUpdate.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function  TdmDataModule.tblContainerData_Update(ID: Integer; CntID, OrderNo: Integer): Boolean;
var
  CntDataUpdate: TQuery;
  CntDataSelect: TQuery;
  OrderHodkaUpdate: TQuery;
  Old_OrderNo: Integer;

begin
  Result:= False;
  CntDataUpdate:= TQuery.Create(nil);
  CntDataUpdate.DatabaseName:= 'Base';
  CntDataSelect:= TQuery.Create(nil);
  CntDataSelect.DatabaseName:= 'Base';
  OrderHodkaUpdate:= TQuery.Create(nil);
  OrderHodkaUpdate.DatabaseName:= 'Base';

  CntDataSelect.SQL.Add('SELECT OrderNo FROM CONTAINERDATA WHERE CNTDATA_ID=:ID');
  CntDataSelect.ParamByName('ID').AsInteger:= ID;

  CntDataUpdate.SQL.Add('UPDATE CONTAINERDATA SET CNT_ID=:CntID, OrderNo=:OrderNo WHERE CNTDATA_ID=:ID');
  CntDataUpdate.ParamByName('ID').AsInteger:= ID;
  CntDataUpdate.ParamByName('CntID').AsInteger:= CntID;
  CntDataUpdate.ParamByName('OrderNo').AsInteger:= OrderNo;

  OrderHodkaUpdate.SQL.Add('UPDATE ORDERHODKA SET EXPENSE=:Expense, EXPDATE=:ExpDate WHERE ORDERNO=:OrderNo');

  try
    dbDataBase.StartTransaction;
    try
      CntDataSelect.Open;
      Old_OrderNo:= CntDataSelect.FieldByName('OrderNo').AsInteger;
      CntDataSelect.Close;
      OrderHodkaUpdate.ParamByName('Expense').AsBoolean:= False;
      OrderHodkaUpdate.ParamByName('ExpDate').AsDateTime:= Now();
      OrderHodkaUpdate.ParamByName('OrderNo').AsInteger:= Old_OrderNo;
      OrderHodkaUpdate.ExecSQL;
      OrderHodkaUpdate.ParamByName('Expense').AsBoolean:= True;
      OrderHodkaUpdate.ParamByName('ExpDate').AsDateTime:= Now();
      OrderHodkaUpdate.ParamByName('OrderNo').AsInteger:= OrderNo;
      OrderHodkaUpdate.ExecSQL;
      CntDataUpdate.ExecSQL;
      dbDataBase.Commit;
      Result:= True;
    finally
      CntDataSelect.Free;
      CntDataUpdate.Free;
      OrderHodkaUpdate.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function  TdmDataModule.tblContainerData_Delete(ID, OrderNo: Integer): Boolean;
var
  CntDataDelete: TQuery;
  OrderHodkaUpdate: TQuery;

begin
  Result:= False;
  CntDataDelete:= TQuery.Create(nil);
  CntDataDelete.DatabaseName:= 'Base';
  OrderHodkaUpdate:= TQuery.Create(nil);
  OrderHodkaUpdate.DatabaseName:= 'Base';
  CntDataDelete.SQL.Add('DELETE CONTAINERDATA WHERE CNTDATA_ID= :CNTDATA_ID');
  CntDataDelete.ParamByName('CNTDATA_ID').AsInteger:= ID;
  OrderHodkaUpdate.SQL.Add('UPDATE ORDERHODKA SET EXPENSE=:Expense, EXPDATE=:ExpDate WHERE ORDERNO=:OrderNo');
  OrderHodkaUpdate.ParamByName('Expense').AsBoolean:= False;
  OrderHodkaUpdate.ParamByName('ExpDate').AsDateTime:= Now();
  OrderHodkaUpdate.ParamByName('OrderNo').AsInteger:= OrderNo;
  try
    dbDataBase.StartTransaction;
    try
      OrderHodkaUpdate.ExecSQL;
      CntDataDelete.ExecSQL;
      dbDataBase.Commit;
      Result:= True;
    finally
      CntDataDelete.Free;
      OrderHodkaUpdate.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.GetTotalKolFromContainerData(
  CntID: Integer): Integer;
var
  Cnt: TQuery;

begin
  Result:= 0;
  Cnt:= TQuery.Create(nil);
  Cnt.DatabaseName:= 'Base';
  Cnt.SQL.Add('SELECT SUM(OH.KOL) AS K FROM CONTAINERDATA CD, OrderHodka OH ');
  Cnt.SQL.Add('WHERE CD.OrderNo=OH.OrderNo AND CD.CNT_ID= :CNT_ID');
  try
    try
      Cnt.ParamByName('CNT_ID').AsInteger:= CntID;
      Cnt.Open;
      Result:= Cnt.FieldByName('K').AsInteger;
    finally
      Cnt.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

//Инициализация полей при добавлении записи
procedure TdmDataModule.rxqryOrderHodka1NewRecord(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT MAX(OrderNo) OrderNo FROM OrderHodka');
 quWork.Open;
 rxqryOrderHodkaOrderNo.AsInteger:=quWork.FieldByName('OrderNo').AsInteger + 1;
 quWork.Close;
end;



procedure SelectFromAddressPost(var List: TStringList; PostNo: Integer);
var
  TmpQuery: TQuery;

begin
  with dmDataModule do
    try
      TmpQuery:= TQuery.Create(nil);
      TmpQuery.DatabaseName:= 'Base';
      TmpQuery.SQL.Add('SELECT AP.PostNo, AP.AddressNo, AP.Address, AP.RegionName FROM AddressPost AP WHERE AP.NotWork = 0 AND AP.PostNo=:NewPostNo ORDER BY Address');
      TmpQuery.ParamByName('NewPostNo').AsInteger:= PostNo;
      try
        TmpQuery.Open;
        while not TmpQuery.Eof do
        begin
          List.AddObject(TmpQuery.FieldByname('Address').AsString, TPostAddress.Create(TmpQuery.FieldByname('AddressNo').AsInteger,
            TmpQuery.FieldByName('Address').AsString, TmpQuery.FieldByName('RegionName').AsString));
          TmpQuery.Next;
        end;
      finally
        TmpQuery.Free;
      end;
    except
      MessageDlg('Ошибка чтения записей из таблицы адресов', mtError, [mbOK], 0);
    end;
end;

procedure SelectFromCustomer(var List: TStringList);
var
  TmpQuery: TQuery;

begin
  with dmDataModule do
    try
      TmpQuery:= TQuery.Create(nil);
      TmpQuery.DatabaseName:= 'Base';
      TmpQuery.SQL.Add('SELECT P.PostNo, P.Name FROM Post P ORDER BY Name');
      try
        TmpQuery.Open;
        while not TmpQuery.Eof do
        begin
          List.AddObject(TmpQuery.FieldByname('Name').AsString, TCustomer.Create(TmpQuery.FieldByname('PostNo').AsInteger));
          TmpQuery.Next;
        end;
      finally
        TmpQuery.Free;
      end;
    except
      MessageDlg('Ошибка чтения записей из таблицы заказчиков', mtError, [mbOK], 0);
    end;
end;

//Удалить запись из заказов
procedure TdmDataModule.rxqryOrderHodka1BeforeDelete(DataSet: TDataSet);
begin
  UpdateSQLOrderHodka.Apply(ukDelete);
end;

//Проверяем наличие значений в полях заказа
procedure TdmDataModule.rxqryOrderHodka1BeforePost(DataSet: TDataSet);
var
  TmpQuery: TQuery;

begin
  if rxqryOrderHodkaDateOrder.Value = 0 then
  begin
    raise EDataBaseError.Create('Дата заказа должна быть задана');
  end;
  if rxqryOrderHodkaPostNo.Value = 0 then
  begin
    raise EDataBaseError.Create('Наименование заказчика должно быть задано');
  end;
  if rxqryOrderHodkaAddressNo.Value = 0 then
  begin
    raise EDataBaseError.Create('Адрес заказчика должн быть задан');
  end;
  if rxqryOrderHodkaKol.Value = 0 then
  begin
    raise EDataBaseError.Create('Количество должно быть задано');
  end;
  //проверка на дубликат заказа по наимен.заказчика и его адреса
  TmpQuery:= TQuery.Create(nil);
  TmpQuery.DatabaseName:= 'Base';
  try
    if DataSet.State = dsInsert then
    begin
      TmpQuery.SQL.Add('SELECT COUNT(*) AS CountName FROM OrderHodka WHERE PostNo=:PostNo AND AddressNo=:AddressNo AND DateOrder=:DateOrder');
      TmpQuery.ParamByName('PostNo').AsInteger:= rxqryOrderHodkaPostNo.Value;
      TmpQuery.ParamByName('AddressNo').AsInteger:= rxqryOrderHodkaAddressNo.Value;
      TmpQuery.ParamByName('DateOrder').AsDate:= InputOrderDate;
      TmpQuery.Open;
      if TmpQuery.FieldByName('CountName').AsInteger > 0 then
        MessageDlg('Заказ на заказчика: ' +  rxqryOrderHodkaName.Value + #13'уже существует', mtWarning, [mbOK], 0);
    end;
    if DataSet.State = dsEdit then
    begin

    end;
  finally
    TmpQuery.Free;
  end;
end;

function TdmDataModule.tblContainer_SavePos(ID, Left,
  Top: Integer): Boolean;
var
  CntUpdate: TQuery;

begin
  Result:= False;

  CntUpdate:= TQuery.Create(nil);
  CntUpdate.DatabaseName:= 'Base';
  CntUpdate.SQL.Add('UPDATE CONTAINER SET CNT_LEFT=:Left, CNT_TOP=:Top WHERE CNT_ID=:ID');
  CntUpdate.ParamByName('ID').AsInteger:= ID;
  CntUpdate.ParamByName('Top').AsInteger:= Top;
  CntUpdate.ParamByName('Left').AsInteger:= Left;

  try
    dbDataBase.StartTransaction;
    try
     try
      CntUpdate.ExecSQL;
      dbDataBase.Commit;
     except
       CntUpdate.Free;
     end;
    finally
      CntUpdate.Free;
    end;
    Result:= True;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

{function TdmDataModule.tblContainerCars_Insert(Left, Top: Integer;
  const iName: String; OpenDate: TDateTime; CarNo, Sign: Integer;
  var ObjID: Integer; var ObjName: String; var ID: Integer): Boolean;
var
  qryCnt, CntInsert: TQuery;
  CountName: Integer;

begin
  Result:= False;

  if iName = '' then
  begin
    MessageDlg('Наименование автомобиля должно быть задано', mtError, [mbOK], 0);
    Exit;
  end;


  //проверка на текущую дату
  qryCnt:= TQuery.Create(nil);
  qryCnt.DatabaseName:= 'Base';
  qryCnt.SQL.Add('SELECT COUNT(*) AS CountName FROM CONTAINER WHERE CNT_NAME=:CNT_NAME AND CNT_DATE=:CNT_DATE');
  qryCnt.ParamByName('CNT_NAME').AsString:= iName;
  qryCnt.ParamByName('CNT_DATE').AsDate:= OpenDate;
  try
    qryCnt.Open;
    CountName:= qryCnt.FieldByName('CountName').AsInteger;
  finally
    qryCnt.Free;
  end;
  if CountName > 0 then
  begin
    MessageDlg('Такая запись уже существует', mtError, [mbOK], 0);
    Exit;
  end;


  CntInsert:= TQuery.Create(nil);
  CntInsert.DatabaseName:= 'Base';
  CntInsert.SQL.Add('INSERT INTO CONTAINERCARS (CNT_LEFT, CNT_TOP, CNT_NAME, CNT_SIGN, CNT_DATE, CNT_OBJID, CNT_OBJNAME, CarNo) ');
  CntInsert.SQL.Add('VALUES (:Left, :Top, :Name, :Sign, :Date, :ObjID, :ObjName, :CarNo)');
  CntInsert.ParamByName('Left').AsInteger:= Left;
  CntInsert.ParamByName('Top').AsInteger:= Top;
  CntInsert.ParamByName('Name').AsString:= iName;
  CntInsert.ParamByName('Sign').AsInteger:= Sign;
  CntInsert.ParamByName('Date').AsDate:= OpenDate;
  CntInsert.ParamByName('ObjID').AsInteger:= 1;
  CntInsert.ParamByName('ObjName').AsString:= 'Cnt';
  CntInsert.ParamByName('CarNo').AsInteger:= CarNo;
  try
    dbDataBase.StartTransaction;
    try
      CntInsert.ExecSQL;
      dbDataBase.Commit;
    finally
      CntInsert.Free;
    end;
    qryContainerCars.Close;
    qryContainerCars.Open;
    qryContainerCars.Last;
    ID:= qryContainerCarsCNT_ID.Value;
    ObjID:= qryContainerCarsCNT_ID.Value;
    ObjName:= 'Cnt';
    qryContainerCars.Close;
    Result:= True;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;}

procedure TdmDataModule.SelectFromContainerCarsWidthDate(
  var List: TStringList; SetOrderHodka: TSetOrderHodka);
var
  TmpContainer: TQuery;
  TmpStr: String;

begin
  TmpStr:= '';

  if SetOrderHodka.DateBegin > 0 then
    TmpStr:= TmpStr + ' (DateHodka>=:DateBegin) ';
  if SetOrderHodka.DateEnd > 0 then
    TmpStr:= TmpStr + ' AND (DateHodka<=:DateEnd) ';

  try
    TmpContainer:= TQuery.Create(nil);
    TmpContainer.DatabaseName:= 'Base';
    TmpContainer.SQL.Add('SELECT HodkaNo, DateHodka, CarName, CNT_LEFT, CNT_TOP FROM HodkaM, Cars ');
    if TmpStr <> '' then
      TmpContainer.SQL.Add('WHERE HodkaM.CarNo=Cars.CarNo AND ' + TmpStr + ' ORDER BY CarName')
    else
      TmpContainer.SQL.Add('WHERE HodkaM.CarNo=Cars.CarNo ORDER BY CarName');

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').DataType:= ftDate;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').DataType:= ftDate;

    if SetOrderHodka.DateBegin > 0 then
      TmpContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
    if SetOrderHodka.DateEnd > 0 then
      TmpContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;

    TmpContainer.Open;
    TmpContainer.First;
    While not TmpContainer.Eof do
      begin
        List.AddObject(TmpContainer.FieldByName('CarName').AsString,
          TContainerCars.Create(TmpContainer.FieldByName('HodkaNo').AsInteger, TmpContainer.FieldByName('CNT_LEFT').AsInteger, TmpContainer.FieldByName('CNT_TOP').AsInteger,
          TmpContainer.FieldByName('CarName').AsString, 1, 'Cnt' + IntToStr(TmpContainer.FieldByName('HodkaNo').AsInteger), 0));
        TmpContainer.Next;
      end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы контейнеров машин', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.GetTotalKolFromContainerCarsData(
  CntID: Integer): Integer;
var
  Cnt: TQuery;

begin
  Result:= 0;
  Cnt:= TQuery.Create(nil);
  Cnt.DatabaseName:= 'Base';
  Cnt.SQL.Add('SELECT CONVERT(Decimal(10,0), SUM(RS.Kol/TV.KolPerPak)) KolPak FROM HodkaD HD, NaklR NR, Rashod RS, Tovar TV ');
  Cnt.SQL.Add('WHERE HD.NaklNo=NR.NaklNo AND RS.NaklNo=NR.NaklNo AND RS.TovarNo=TV.TovarNo AND HD.HodkaNo= :HodkaNo');
  Cnt.ParamByName('HodkaNo').AsInteger:= CntID;
  try
    try
      Cnt.Open;
      Result:= Cnt.FieldByName('KolPak').AsInteger;
    finally
      Cnt.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.SelectFromContainerCarsData(var List: TStringList;
  CntID: Integer);
var
  TmpContainerData: TQuery;

begin
  try
    TmpContainerData:= TQuery.Create(nil);
    try
      TmpContainerData.DatabaseName:= 'Base';
      TmpContainerData.SQL.Add('SELECT NR.NaklNo, NR.Nom, P.Name, AP.Address, AP.RegionName, CONVERT(Decimal(10,0), SUM(RS.Kol/TV.KolPerPak)) KolPak ');
      TmpContainerData.SQL.Add('FROM HodkaD HD, POST P, ADDRESSPOST AP, NaklR NR, Rashod RS, Tovar TV ');
      TmpContainerData.SQL.Add('WHERE HD.NaklNo=NR.NaklNo AND NR.PostNo=P.PostNo AND NR.PostNo=AP.PostNo AND NR.AddressNo=AP.AddressNo AND ');
      TmpContainerData.SQL.Add('NR.NaklNo=RS.NaklNo AND RS.TovarNo=TV.TovarNo AND HD.HodkaNo= :HodkaNo ');
      TmpContainerData.SQL.Add('GROUP BY NR.NaklNo, NR.Nom, P.Name, AP.Address, AP.RegionName ');
      TmpContainerData.SQL.Add('ORDER BY NR.NaklNo');
      TmpContainerData.ParamByName('HodkaNo').AsInteger:= CntID;
      TmpContainerData.Open;
      TmpContainerData.First;
      While not TmpContainerData.Eof do
        begin
          List.AddObject(IntToStr(TmpContainerData.FieldByName('Nom').AsInteger),
            TContainerCarsData.Create(TmpContainerData.FieldByName('NaklNo').AsInteger, 1,
            TmpContainerData.FieldByName('Nom').AsInteger, TmpContainerData.FieldByName('Name').AsString,
            TmpContainerData.FieldByName('Address').AsString, TmpContainerData.FieldByName('RegionName').AsString, TmpContainerData.FieldByName('KolPak').AsInteger));
          TmpContainerData.Next;
        end;
    finally
      TmpContainerData.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы данных контейнеров накладных', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
    on E: Exception do
    begin
      MessageDlg(E.Message, mtError, [mbOK], 0);
      Exit;
    end;
  end;
end;

function TdmDataModule.tblContainerCarsData_Delete(NaklNo: Integer): Boolean;
var
  CntDataDelete: TQuery;
  qryLocked: TQuery;

begin
  Result:= False;
  CntDataDelete:= TQuery.Create(nil);
  CntDataDelete.DatabaseName:= 'Base';
  qryLocked:= TQuery.Create(nil);
  qryLocked.DatabaseName:= 'Base';
  qryLocked.SQL.Add('SELECT Locked FROM HodkaM, HodkaD WHERE HodkaM.HodkaNo=HodkaD.HodkaNo AND HodkaD.NaklNo= :NaklNo');
  qryLocked.ParamByName('NaklNo').AsInteger:= NaklNo;
  try
    qryLocked.Open;
    if qryLocked.FieldByName('Locked').AsBoolean then
    begin
      MessageDlg('Данная поставка заблокирована' + #13'Накладную невозможно удалить', mtInformation, [mbOK], 0);
      Exit;
    end;
  finally
    qryLocked.Free;
  end;
  CntDataDelete.SQL.Add('DELETE HodkaD WHERE NaklNo= :NaklNo');
  CntDataDelete.ParamByName('NaklNo').AsInteger:= NaklNo;
  try
    dbDataBase.StartTransaction;
    try
      CntDataDelete.ExecSQL;
      dbDataBase.Commit;
      Result:= True;
    finally
      CntDataDelete.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.tblContainerCarsData_Insert(CntID, NaklNo, PointNo: Integer;
  var ID: Integer): Boolean;
var
  CntDataInsert, quWork, quHodkaM: TQuery;
  DetailNo: Integer;
  Lk: Boolean;

begin
  Result:= False;
  Lk:= True;
  DetailNo:= 0;

  quHodkaM:= TQuery.Create(nil);
  quHodkaM.DatabaseName:= 'Base';
  quHodkaM.SQL.Add('select Locked from HodkaM where HodkaNo=:HodkaNo');
  quHodkaM.ParamByName('HodkaNo').AsInteger:= CntID;
  try
    quHodkaM.Open;
    Lk:= quHodkaM.FieldByName('Locked').AsBoolean;
  finally
    quHodkaM.Free;
  end;
  if Lk then
  begin
    MessageDlg('Данная поставка заблокирована' + #13'Изменения невозможны', mtInformation, [mbOK], 0);
    Exit;
  end;

  quWork:= TQuery.Create(nil);
  quWork.DatabaseName:= 'Base';
  quWork.SQL.Add('select Max(DetailNo) DetailNo from HodkaD where HodkaNo=:HodkaNo');
  quWork.ParamByName('HodkaNo').AsInteger:=CntID;
  try
    quWork.Open;
    DetailNo:= quWork.FieldByName('DetailNo').AsInteger+1;
  finally
    quWork.Free;
  end;
  CntDataInsert:= TQuery.Create(nil);
  CntDataInsert.DatabaseName:= 'Base';
  CntDataInsert.SQL.Add('INSERT INTO HodkaD (HodkaNo, DetailNo, NaklNo, PointNo, DocIsOk) ');
  CntDataInsert.SQL.Add('VALUES (:HodkaNo, :DetailNo, :NaklNo, :PointNo, :DocIsOk)');
  CntDataInsert.ParamByName('HodkaNo').AsInteger:= CntID;
  CntDataInsert.ParamByName('DetailNo').AsInteger:= DetailNo;
  CntDataInsert.ParamByName('NaklNo').AsInteger:= NaklNo;
  CntDataInsert.ParamByName('PointNo').AsInteger:= PointNo;
  CntDataInsert.ParamByName('DocIsOk').AsInteger:= 0;

  try
    dbDataBase.StartTransaction;
    try
      CntDataInsert.ExecSQL;
      dbDataBase.Commit;
      ID:= NaklNo;

      Result:= True;
    finally
      CntDataInsert.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

{function TdmDataModule.tblContainerCars_Delete(CarNo: Integer; CurDate: TDateTime): Boolean;
var
  CntDelete, CntSelect: TQuery;

begin
  Result:= False;
  CntSelect:= TQuery.Create(nil);
  CntSelect.DatabaseName:= 'Base';
  try

    CntSelect.SQL.Add('SELECT CNT_ID FROM CONTAINERCARS WHERE CarNo= :CarNo AND CNT_DATE=:CurDate');
    CntSelect.ParamByName('CarNo').AsInteger:= CarNo;
    CntSelect.ParamByName('CurDate').AsDate:= CurDate;
    CntSelect.Open;

    if DeleteContainerCarsData(CntSelect.FieldByName('CNT_ID').AsInteger) then
    begin
      CntDelete:= TQuery.Create(nil);
      CntDelete.DatabaseName:= 'Base';
      CntDelete.SQL.Add('DELETE CONTAINERCARS WHERE CNT_ID= :CNT_ID');
      CntDelete.ParamByName('CNT_ID').AsInteger:= CntSelect.FieldByName('CNT_ID').AsInteger;
      dbDataBase.StartTransaction;
      try
        CntDelete.ExecSQL;
        dbDataBase.Commit;
      finally
        CntDelete.Free;
        CntSelect.Free;
      end;
    end;
    Result:= True;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.DeleteContainerCarsData(CntID: Integer): Boolean;
var
  CntDelete: TQuery;

begin
  Result:= False;
  CntDelete:= TQuery.Create(nil);
  CntDelete.DatabaseName:= 'Base';
  CntDelete.SQL.Add('DELETE CONTAINERCARSDATA WHERE CNT_ID= :CNT_ID');
  CntDelete.ParamByName('CNT_ID').AsInteger:= CntID;
  try
    try
      CntDelete.ExecSQL;
      Result:= True;
    finally
      CntDelete.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;
}

procedure TdmDataModule.DataModuleCreate(Sender: TObject);
var
 Ini:TIniFile;

begin
  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  try
   FirmNo:=Ini.ReadInteger('Options','FirmNo',1);
   PartDistanceWithCargo :=Ini.ReadFloat('Options','PartDistanceWithCargo',0.7);
   AppTitle :=Ini.ReadString('Options','AppTitle','Ходки');
  finally
   Ini.Free;
  end;
end;

procedure TdmDataModule.SelectFromContainerOrderData(var List: TStringList;
  CntID: Integer);
var
  TmpContainerData: TQuery;

begin
  try
    TmpContainerData:= TQuery.Create(nil);
    try
      TmpContainerData.DatabaseName:= 'Base';
      TmpContainerData.SQL.Add('SELECT HDO.HodkaNo, HDO.OrderNo, AP.RegionName, P.Name, AP.Address, OH.DateOrder, OH.Kol, ');
      TmpContainerData.SQL.Add('OH.Note,AP.WorkTime FROM HodkaDOrder HDO, ORDERHODKA OH, POST P, ADDRESSPOST AP ');
      TmpContainerData.SQL.Add('WHERE HDO.OrderNo=OH.OrderNo AND OH.PostNo=P.PostNo AND OH.PostNo=AP.PostNo AND OH.AddressNo=AP.AddressNo AND ');
      TmpContainerData.SQL.Add('HDO.HodkaNo= :HodkaNo ORDER BY HDO.OrderNo');
      TmpContainerData.ParamByName('HodkaNo').AsInteger:= CntID;
      TmpContainerData.Open;
      TmpContainerData.First;
      While not TmpContainerData.Eof do
        begin
          List.AddObject(IntToStr(TmpContainerData.FieldByName('OrderNo').AsInteger),
            TCONTAINER_ORDER_DATA.Create(TmpContainerData.FieldByName('OrderNo').AsInteger,
            TmpContainerData.FieldByName('OrderNo').AsInteger, TmpContainerData.FieldByName('DateOrder').AsDateTime,
            TmpContainerData.FieldByName('RegionName').AsString, TmpContainerData.FieldByName('Name').AsString,
            TmpContainerData.FieldByName('Address').AsString,
            TmpContainerData.FieldByName('WorkTime').AsString,
            TmpContainerData.FieldByName('Kol').AsInteger));
          TmpContainerData.Next;
        end;
    finally
      TmpContainerData.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MessageDlg('Ошибка чтения данных из таблицы данных контейнеров для заказов', mtError, [mbOK], 0);
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.tblContainerOrderData_Delete(ID: Integer): Boolean;
var
  CntDelete: TQuery;

begin
  Result:= False;
  CntDelete:= TQuery.Create(nil);
  CntDelete.DatabaseName:= 'Base';
  CntDelete.SQL.Add('DELETE HodkaDOrder WHERE OrderNo= :OrderNo');
  CntDelete.ParamByName('OrderNo').AsInteger:= ID;
  try
    dbDataBase.StartTransaction;
    try
      CntDelete.ExecSQL;
      dbDataBase.Commit;
      Result:= True;
    finally
      CntDelete.Free;
    end;
  except
    on E: EDataBaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.tblContainerOrderData_Insert(HodkaNo,
  OrderNo: Integer; var ID: Integer): Boolean;
var
  CntDataInsert, quWork: TQuery;
  DetailNo: Integer;

begin
  Result:= False;
  DetailNo:= 0;
  quWork:= TQuery.Create(nil);
  quWork.DatabaseName:= 'Base';
  quWork.SQL.Add('select Max(DetailNo) DetailNo from HodkaDOrder where HodkaNo=:HodkaNo');
  quWork.ParamByName('HodkaNo').AsInteger:= HodkaNo;
  try
    quWork.Open;
    DetailNo:= quWork.FieldByName('DetailNo').AsInteger+1;
  finally
    quWork.Free;
  end;

  CntDataInsert:= TQuery.Create(nil);
  CntDataInsert.DatabaseName:= 'Base';
  CntDataInsert.SQL.Add('INSERT INTO HodkaDOrder (HodkaNo, DetailNo, OrderNo) ');
  CntDataInsert.SQL.Add('VALUES (:HodkaNo, :DetailNo, :OrderNo)');
  CntDataInsert.ParamByName('HodkaNo').AsInteger:= HodkaNo;
  CntDataInsert.ParamByName('DetailNo').AsInteger:= DetailNo;
  CntDataInsert.ParamByName('OrderNo').AsInteger:= OrderNo;

  try
    dbDataBase.StartTransaction;
    try
      CntDataInsert.ExecSQL;
      dbDataBase.Commit;
      ID:= OrderNo;

      Result:= True;
    finally
      CntDataInsert.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      dbDataBase.RollBack;
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.GetTotalKolFromContainerOrderData(
  CntID: Integer): Integer;
var
  Cnt: TQuery;

begin
  Result:= 0;
  Cnt:= TQuery.Create(nil);
  Cnt.DatabaseName:= 'Base';
  Cnt.SQL.Add('SELECT SUM(OH.KOL) AS K FROM HodkaDOrder HDO, OrderHodka OH ');
  Cnt.SQL.Add('WHERE HDO.OrderNo=OH.OrderNo AND HDO.HodkaNo= :CNT_ID');
  try
    try
      Cnt.ParamByName('CNT_ID').AsInteger:= CntID;
      Cnt.Open;
      Result:= Cnt.FieldByName('K').AsInteger;
    finally
      Cnt.Free;
    end;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

function TdmDataModule.NaklToOrder(SetOrderHodka: TSetOrderHodka): Boolean;
var
  TmpContainer, TmpOrder, TmpNaklR : TQuery;
  TmpStr: String;
  NewID, i: Integer;
  NewList: TStringList;

begin
  Result:= False;
  TmpStr:= '';

  if SetOrderHodka.DateBegin > 0 then
    TmpStr:= TmpStr + ' (DateHodka>=:DateBegin) ';
  if SetOrderHodka.DateEnd > 0 then
    TmpStr:= TmpStr + ' AND (DateHodka<=:DateEnd) ';

  TmpContainer:= TQuery.Create(nil);
  TmpContainer.DatabaseName:= 'Base';
  TmpContainer.SQL.Add('SELECT HodkaNo, DateHodka FROM HodkaM ');
  if TmpStr <> '' then
    TmpContainer.SQL.Add('WHERE ' + TmpStr);

  if SetOrderHodka.DateBegin > 0 then
    TmpContainer.ParamByName('DateBegin').DataType:= ftDate;
  if SetOrderHodka.DateEnd > 0 then
    TmpContainer.ParamByName('DateEnd').DataType:= ftDate;

  if SetOrderHodka.DateBegin > 0 then
    TmpContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
  if SetOrderHodka.DateEnd > 0 then
    TmpContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;

  TmpOrder:= TQuery.Create(nil);
  TmpOrder.DatabaseName:= 'Base';
  TmpOrder.SQL.Add('SELECT HDO.OrderNo, OH.PostNo, OH.AddressNo, OH.DateOrder, OH.Kol, AP.Address, AP.RegionName ');
  TmpOrder.SQL.Add('FROM HodkaDOrder HDO, OrderHodka OH, Post P, AddressPost AP ');
  TmpOrder.SQL.Add('WHERE HDO.OrderNo=OH.OrderNo AND OH.PostNo=P.PostNo AND OH.PostNo=AP.PostNo AND OH.AddressNo=AP.AddressNo ');
  TmpOrder.SQL.Add('AND HDO.HodkaNo=:HodkaNo');

  NewList:= TStringList.Create;
  try
    try
      SelectFromInvoiceHodka(NewList, SetOrderHodka);
      TmpContainer.Open;
      TmpContainer.First;
      While not TmpContainer.Eof do
        begin
          TmpOrder.Close;
          TmpOrder.ParamByName('HodkaNo').AsInteger:= TmpContainer.FieldByName('HodkaNo').AsInteger;
          TmpOrder.Open;
          for i:= 0 to NewList.Count - 1 do
          begin
            if TmpOrder.Locate('PostNo;AddressNo', VarArrayOf([TInvoice(NewList.Objects[i]).PostNo, TInvoice(NewList.Objects[i]).AddressNo]), []) then
            begin
              tblContainerCarsData_Insert(TmpContainer.FieldByName('HodkaNo').AsInteger, TInvoice(NewList.Objects[i]).NaklNo, TInvoice(NewList.Objects[i]).PointNo, NewID);
            end;
          end;
          TmpContainer.Next;
        end;
    finally
      TmpContainer.Free;
      TmpOrder.Free;
      NewList.Free;
    end;
    Result:= True;
  except
    on E: EDatabaseError do
    begin
      MsgDBError(E.Message);
    end;
  end;
end;

procedure TdmDataModule.quDriversBeforePost(DataSet: TDataSet);
begin
 if quDrivers.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select MAX(DriverNo) DriverNo from Drivers');
   quWork.Open;
   quDriversDriverNo.AsInteger:=quWork.FieldByName('DriverNo').AsInteger+1;
   quWork.Close;
   UpdateDrivers.Apply(ukInsert);
  end
 else
  UpdateDrivers.Apply(ukModify);
end;

procedure TdmDataModule.quDriversBeforeDelete(DataSet: TDataSet);
begin
 UpdateDrivers.Apply(ukDelete);
end;

procedure TdmDataModule.quTariffsBeforeDelete(DataSet: TDataSet);
begin
 UpdateTariffs.Apply(ukDelete);
end;

procedure TdmDataModule.quTariffsBeforePost(DataSet: TDataSet);
begin
 if quTariffs.State=dsInsert then
  begin
   UpdateTariffs.Apply(ukInsert);
  end
 else
  UpdateTariffs.Apply(ukModify);
end;
function GetDateTime;
begin
 with dmDataModule do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('Select GetDate() as DT');
     quWork.Open;
     Result := quWork.FieldByName('DT').AsDateTime;
     quWork.Close;
     quWork.SQL.Clear;
   end;
end;
function GetDate: TDate;
begin
 with dmDataModule do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('Select GetDate() as DT');
     quWork.Open;
     Result := Trunc(quWork.FieldByName('DT').AsDateTime);
     quWork.Close;
     quWork.SQL.Clear;
   end;
end;
procedure ReadBottle;
begin
  BottleList := TStringList.Create;
  with dmDataModule do
  begin
  quBottle.Open;
  while not quBottle.eof do
    begin
      BottleList.Add(quBottleNameTara.AsString);
      quBottle.Next;
    end;
  quBottle.Close;
  end;    // with
end;
function GetNameBottle(Index:integer): string;
begin
  if Index <=(BottleList.Count-1) then Result :=BottleList[Index]
                                  else Result :='';
end;


function GetSummaHodka(HodkaNo:integer): Double;
begin
with dmDataModule do
  begin
    quGetSummaHodka.ParamByName('HodkaNo').AsInteger := HodkaNo;
    quGetSummaHodka.Open;
    Result := quGetSummaHodkaSumma.AsFloat;
    quGetSummaHodka.close;
  end;
end;


procedure TdmDataModule.dbDataBaseBeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  try
   dbDataBase.Connected:= False;
   dbDataBase.Close;
   with dbDataBase do
    begin
      if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
      if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
      Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
      Params.Values['DATABASE NAME']:=Ini.ReadString('Options','DataBase','NSLtd');
      Params.Values['USER NAME']:= GetGL ;
      Params.Values['PASSWORD'] := GetGP ;

    end;
   Session.PrivateDir:=Data0.PrivateDir;
 //  dbDataBase.Params.Add('USER NAME='+Coder('лЦкГГМЖА'));
 //  dbDataBase.Params.Add('PASSWORD='+Coder('оДЙИЬО'));
  finally
   Ini.Free;
  end;
end;
{function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
  Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;
}

function TdmDataModule.GetOstatokFuel(DateEnd: TDate;
  CarNo: integer): Double;
begin
   quGetOstatokFuel.Close;
   quGetOstatokFuel.ParamByName('DateEnd').AsDate := DateEnd;
   quGetOstatokFuel.ParamByName('CarNo').AsInteger := CarNo;
   quGetOstatokFuel.Open;
   Result := quGetOstatokFuelostatok.AsFloat;
   quGetOstatokFuel.Close;

end;

end.
