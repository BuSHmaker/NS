unit data;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, IniFiles, ExtCtrls,  RxQuery, ComObj, ImgList,
  ADODB, frxExportXLS, frxClass, frxExportPDF, RxMemDS, frxExportRTF,
  frxExportImage, frxExportXML, frxExportHTML, Variants, ActiveX,
  frxExportBaseDialog;

Const
   DefArticleIDRash = 256;
   DefArticleIDPrih = 237;

type
 TRetSelNakl=record
     DateBegin  : TDateTime;
     DateEnd    : TDateTime;
     PostNo     : integer;
     Tara       : boolean;
     TipTaraNo  : integer;
     TipQueryNo : integer;
  end;

 TRContract = record
                 NomContract  : string;
                 ContractNo   : integer;
                 DateContract : string;
                 Address      : string;
                 TipContract  : SmallInt;
               end;
  TRInfoAddressPost = record
                DogovorExist :Boolean;
                LicenseExist :Boolean;
                LicenseIsOk  :Boolean;
                TobacoLicenseExist: Boolean;
                TobacoLicenseIsOk : Boolean;
                end;

  TdmDataModule = class(TDataModule)
    dsTovar: TDataSource;
    dsVidTov: TDataSource;
    quWork: TQuery;
    dbDatabase: TDatabase;
    quTovar: TRxQuery;
    quTovarTovarNo: TSmallintField;
    quTovarNameTovar: TStringField;
    quTovarVidNo: TSmallintField;
    quTovarEdIzm: TStringField;
    quTovarMonVidNo: TSmallintField;
    quTovarLiters: TBCDField;
    quTovarNameCash: TStringField;
    quTovarCompanyNo: TSmallintField;
    quTovarVidName: TStringField;
    quMonopolVidNo: TQuery;
    quMonopolVidNoMonVidNo: TSmallintField;
    quMonopolVidNoMonVidName: TStringField;
    quTovarMonVidName: TStringField;
    UpdateTovar: TUpdateSQL;
    quTovarCompanyNameLC: TStringField;
    quTovarCompanyName: TStringField;
    quVidTov: TRxQuery;
    quVidTovVidNo: TSmallintField;
    quVidTovVidName: TStringField;
    quVidTovPrintToPrice: TBooleanField;
    quVidTovSpirt: TBooleanField;
    quVidTovPodval: TBooleanField;
    quTovarVidNameLC: TStringField;
    quVidTovNamePrintToPrice: TStringField;
    quVidTovNamePodval: TStringField;
    quVidTovNameSpirt: TStringField;
    UpdateVidTov: TUpdateSQL;
    quTara: TRxQuery;
    quTaraTaraNo: TSmallintField;
    quTaraNameTara: TStringField;
    quTaraPrice: TBCDField;
    dsTara: TDataSource;
    spGetSummaNaklR: TStoredProc;
    UpdateTara: TUpdateSQL;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyOrderColn: TSmallintField;
    UpdateCompany: TUpdateSQL;
    dsCompany: TDataSource;
    quTovarTip: TSmallintField;
    spGetSummaNaklRSummaBonus: TBCDField;
    spGetSummaNaklRSummaSurprice: TBCDField;
    quCompanyIsBrand: TBooleanField;
    spGetSummaNaklRSummaDolg: TBCDField;
    quCompanyToPrice: TBooleanField;
    quVidTovOrderColn: TSmallintField;
    quVidTovPrintAkziz: TBooleanField;
    spGetSummaNaklRSummaOut: TBCDField;
    spGetSummaNaklRSummaBreak: TBCDField;
    quCompanyNotDiscount: TBooleanField;
    quTovarMonVidNoTobaco: TSmallintField;
    quMonVidTovTobaco: TQuery;
    quMonVidTovTobacoMonVidNoTobaco: TSmallintField;
    quMonVidTovTobacoMonVidNameTobaco: TStringField;
    quTovarMonVidNameTobaco: TStringField;
    quTovarSpirt: TBooleanField;
    quTovarIsTobaco: TBooleanField;
    quTovarKolPerPakCigaret: TSmallintField;
    spGetSummaNaklP: TStoredProc;
    spGetSummaNaklPSummaIn: TBCDField;
    spGetSummaNaklPSummaBreak: TBCDField;
    spGetSummaNaklPSummaDolg: TBCDField;
    quTovarWeight: TBCDField;
    spGetNaklNoNaklR: TStoredProc;
    spGetNaklNoNaklRNaklNo: TIntegerField;
    spGetPlatNoPlatP: TStoredProc;
    spGetPlatNoPlatPPlatNo: TIntegerField;
    quPlatP: TRxQuery;
    quPlatPPlatNo: TIntegerField;
    quPlatPNom: TIntegerField;
    quPlatPPostNo: TSmallintField;
    quPlatPName: TStringField;
    quPlatPSpravka: TStringField;
    quPlatPBuh: TSmallintField;
    quPlatPBuhName: TStringField;
    quPlatPSumma: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    UpdatePlatP: TUpdateSQL;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quMenu: TQuery;
    quMenuUserNo: TSmallintField;
    quMenuItemName: TStringField;
    quMenuEnabled: TBooleanField;
    spGetSummaNaklRSummaTara: TBCDField;
    quSkladsTara: TQuery;
    quSkladsTaraOtdelNo: TSmallintField;
    quSkladsTaraNameOtdel: TStringField;
    quGetUsers: TQuery;
    quGetUsersEnableEditPost: TBooleanField;
    quGetUsersUserName: TStringField;
    spGetSummaNaklPSummaTara: TBCDField;
    spGetSummaNaklPSummaDolgTara: TBCDField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quCompanyGroup: TRxQuery;
    quCompanyGroupCompanyGroupNo: TSmallintField;
    quCompanyGroupCompanyGroupName: TStringField;
    dsCompanyGroup: TDataSource;
    UpdateCompanyGroup: TUpdateSQL;
    quCompanyCompanyGroupNo: TSmallintField;
    quCompanyCompanyGroupName: TStringField;
    quCompanyCompanyGroupNameLC: TStringField;
    quColnPrice: TQuery;
    quColnPriceColnPriceNo: TSmallintField;
    quColnPriceColnPriceName: TStringField;
    quColnPriceColnPriceNameShort: TStringField;
    spGetPriceOutForPost: TStoredProc;
    spGetPriceOutForPostColnPrice: TSmallintField;
    quTovarPrice0: TBCDField;
    quTovarPrice1: TBCDField;
    quTovarPrice3: TBCDField;
    quTovarTipNDS: TSmallintField;
    quTipNDS: TQuery;
    quTipNDSTipNDS: TSmallintField;
    quTipNDSNameTipNDS: TStringField;
    quTipNDSTipNDSValue: TBCDField;
    quTovarNameTipNDS: TStringField;
    quTovarTimeLife: TBCDField;
    quService: TQuery;
    quServiceServiceNo: TSmallintField;
    quServiceServiceName: TStringField;
    quGetPost: TQuery;
    quContracts: TRxQuery;
    quContractsContractNo: TSmallintField;
    quContractsPostNo: TSmallintField;
    quContractsDateContract: TDateTimeField;
    quContractsNameContract: TStringField;
    quContractsName: TStringField;
    dsContracts: TDataSource;
    UpdateContracts: TUpdateSQL;
    quContractsNomContract: TStringField;
    quContractsDateEndContract: TDateTimeField;
    ImageList1: TImageList;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quUsers: TQuery;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quTovarKolPerPak: TBCDField;
    quContractsTipContract: TSmallintField;
    quContractsNameTipContract: TStringField;
    quContractsNameTipContractLC: TStringField;
    quContractsAddressNo: TSmallintField;
    quContractsAddress: TStringField;
    quAddressPost: TQuery;
    quAddressPostPostNo: TSmallintField;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    quContractsAddressLC: TStringField;
    ADOConnection: TADOConnection;
    ADODelZakaz1: TADOQuery;
    ADOTZakaz1: TADOTable;
    quTovarBarCode: TStringField;
    ADOTZakaz1TovarNo: TIntegerField;
    ADOTZakaz1BarCode: TStringField;
    ADOTZakaz1FirmNo: TSmallintField;
    ADOTZakaz1Kol: TBCDField;
    ADOTZakaz1KolB: TBCDField;
    ADOTZakaz1DateZakaz: TDateTimeField;
    ADODelZakaz: TQuery;
    ADOTZakaz: TTable;
    ADOTZakazTovarNo: TIntegerField;
    ADOTZakazNameTovar: TStringField;
    ADOTZakazKol: TBCDField;
    ADOTZakazBarCode: TStringField;
    ADOTZakazFirmNo: TSmallintField;
    ADOTZakazKolB: TBCDField;
    ADOTZakazDateZakaz: TDateTimeField;
    quGetUsersEnableEditCode: TBooleanField;
    ADOTZakaz2: TADOTable;
    ADOTZakaz1AddressNo: TSmallintField;
    ADOTZakazAddressNo: TSmallintField;
    quTovarMulyazh: TBooleanField;
    ADOTZakaz1Buh: TWordField;
    quGetSotrud: TQuery;
    quGetSotrudSotrudName: TStringField;
    quTovarSertificat: TStringField;
    spGetNomContract: TStoredProc;
    spGetNomContractNomContract: TStringField;
    quTovarDateSertificat: TDateTimeField;
    quGetUsersUserNo: TSmallintField;
    quGetUsersCodeAccess: TSmallintField;
    quGetUsersPassword: TStringField;
    quGetUsersPassword2: TStringField;
    quGetUsersColorLocked: TIntegerField;
    quGetUsersFIO: TStringField;
    quGetUsersNotWork: TBooleanField;
    quGetUsersDateNotWork: TDateTimeField;
    quGetUsersEnableOpenDay: TBooleanField;
    quGetUsersEnableCloseDay: TBooleanField;
    quGetUsersEnableNewDay: TBooleanField;
    quDolgPost: TQuery;
    quDolgPostKolNakl: TIntegerField;
    quDolgPostSummaDolg: TBCDField;
    spGetPartyNo: TStoredProc;
    spGetPartyNoPartyNo: TStringField;
    quTaraTipNo: TSmallintField;
    quTovarKolPakOnTray: TSmallintField;
    quTovarMakeWeight: TBCDField;
    quGetUsersGroupNo: TSmallintField;
    quGetUsersEnableUnlock: TBooleanField;
    quGetUsersEnableChangePrice: TBooleanField;
    quTipsTara: TQuery;
    quTipsTaraTipTara: TSmallintField;
    quTipsTaraNameTipTara: TStringField;
    quPlatR: TRxQuery;
    quPlatRPlatNo: TIntegerField;
    quPlatRSumma: TBCDField;
    quPlatRSummaDolg: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRBuh: TSmallintField;
    quPlatRNom: TIntegerField;
    quPlatRTipPlat: TSmallintField;
    quPlatRUserNo: TSmallintField;
    quPlatRServiceNo: TSmallintField;
    quPlatRSpravka: TStringField;
    quPlatRPostNo: TSmallintField;
    quPlatRName: TStringField;
    quPlatRBuhName: TStringField;
    dsPlatR: TDataSource;
    UpdatePlatR: TUpdateSQL;
    quPlatPSummaDolg: TBCDField;
    quPlatPUserNo: TSmallintField;
    quTaraTip2: TQuery;
    quTaraTip2TaraNo: TSmallintField;
    quTaraTip2NameTara: TStringField;
    quPoints: TQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    dsPoints: TDataSource;
    quTovarNotBuy: TBooleanField;
    quTaraTipTaraNo: TSmallintField;
    quCountKassaDolgNaklR: TQuery;
    quCountKassaDolgNaklRc: TIntegerField;
    quGetUsersEnableNaklRForDebtor: TBooleanField;
    quGetUsersEnableDiscount: TBooleanField;
    quGetCountNotCloseNaklR: TQuery;
    quGetCountNotCloseNaklRCountNotCloseNaklR: TSmallintField;
    dsSkladsTara: TDataSource;
    dsSkladsTovar: TDataSource;
    quSkladsTovar: TQuery;
    quSkladsTovarSkladNo: TSmallintField;
    quSkladsTovarSkladName: TStringField;
    quTaraEdIzm: TStringField;
    quVidNaklP: TQuery;
    quVidNaklPVidNaklNo: TSmallintField;
    quVidNaklPVidNaklName: TStringField;
    quReadNameColnPrice: TQuery;
    quReadNameColnPriceColnPriceName: TStringField;
    spGetNomNaklP: TStoredProc;
    spGetNomNaklPNom: TIntegerField;
    spGetNomNaklR: TStoredProc;
    spGetNomNaklRNom: TIntegerField;
    frxPDFExport1: TfrxPDFExport;
    frxXLSExport1: TfrxXLSExport;
    quGetUsersGroups: TStringField;
    quGetUsersEnableEditAddressPost: TBooleanField;
    quOrderInNaklR: TQuery;
    quOrderInNaklRNaklNo: TIntegerField;
    quPlatRKassa: TRxQuery;
    quPlatRKassaPlatNo: TIntegerField;
    quPlatRKassaDatePlat: TDateTimeField;
    quPlatRKassaNom: TIntegerField;
    quPlatRKassaPostNo: TSmallintField;
    quPlatRKassaSumma: TBCDField;
    quPlatRKassaTipNo: TSmallintField;
    quPlatRKassaSpravka: TStringField;
    quPlatRKassaNamePost: TStringField;
    quPlatRKassaArticleID: TIntegerField;
    quPlatRKassaBuh: TSmallintField;
    dsPlatRKassa: TDataSource;
    UpdatePlatRKassa: TUpdateSQL;
    UpdatePlatPKassa: TUpdateSQL;
    dsPlatPKassa: TDataSource;
    quPlatPKassa: TRxQuery;
    quPlatPKassaPlatNo: TIntegerField;
    quPlatPKassaDatePlat: TDateTimeField;
    quPlatPKassaNom: TIntegerField;
    quPlatPKassaSumma: TBCDField;
    quPlatPKassaSpravka: TStringField;
    quPlatPKassaPostNo: TSmallintField;
    quPlatPKassaNamePost: TStringField;
    quPlatPKassaTipNo: TSmallintField;
    quPlatPKassaArticleID: TIntegerField;
    quPlatPKassaBuh: TSmallintField;
    quGetArticleName: TQuery;
    quGetArticleNameDESCR: TStringField;
    quUsersKassa: TQuery;
    quUsersKassaUserNo: TSmallintField;
    quUsersKassaUserName: TStringField;
    quUsersKassaCodeAccess: TSmallintField;
    quUsersKassaPassw: TStringField;
    quUsersKassaPrinterTip: TSmallintField;
    quUsersKassaGroupNo: TSmallintField;
    quUsersKassaEnableOnlyReadPlatKassa: TBooleanField;
    quTipPlat: TQuery;
    quTipPlatTipNo: TSmallintField;
    quTipPlatTipName: TStringField;
    quTipPlatKassa: TQuery;
    quTipPlatKassaTipNo: TSmallintField;
    quTipPlatKassaTipName: TStringField;
    quPlatPKassaTipName: TStringField;
    quPlatRKassaTipName: TStringField;
    quContractsSotrudNo: TSmallintField;
    quContractsSotrudLC: TStringField;
    quSotrud_: TQuery;
    quSotrud_SotrudNo: TIntegerField;
    quSotrud_SotrudName: TStringField;
    spRecountKassa: TStoredProc;
    quMenuKassa: TQuery;
    quMenuKassaUserNo: TSmallintField;
    quMenuKassaItemName: TStringField;
    quMenuKassaEnabled: TBooleanField;
    quGetMINAddressPost: TQuery;
    quGetMINAddressPostAddressNo: TSmallintField;
    quCompanyDelayNo: TStringField;
    quDelayGroup: TQuery;
    quDelayGroupDelayNo: TStringField;
    quDelayGroupDelayName: TStringField;
    quDelayGroupDefaultDayDelayBank: TSmallintField;
    quDelayGroupDefaultDayDelayKASSA: TSmallintField;
    quCompanyDelayName: TStringField;
    dsDelayGroup: TDataSource;
    quCompanyDefaultDayDelayBank: TSmallintField;
    quCompanyDefaultDayDelayKASSA: TSmallintField;
    UpdateDelayGroup: TUpdateSQL;
    quGetUsersEnableOnlyReadPlatKassa: TBooleanField;
    quGetUsersEnableLockOrder: TBooleanField;
    quGetOrderM: TQuery;
    quGetOrderMPostNo: TSmallintField;
    quGetOrderMAddressNo: TSmallintField;
    quGetOrderMSotrudNo: TSmallintField;
    quGetOrderMBuh: TSmallintField;
    quGetOrderMSummaOutB: TBCDField;
    quGetOrderMNom: TStringField;
    quGetOrderMDateNakl: TDateTimeField;
    quGetOrderMName: TStringField;
    quGetOrderMSummaOut: TBCDField;
    mdLockMessages: TRxMemoryData;
    mdLockMessagesTitle: TStringField;
    mdLockMessagesMessage: TStringField;
    quTaraBarCode: TStringField;
    quVidNaklR: TQuery;
    quVidNaklRVidNaklNo: TSmallintField;
    quVidNaklRVidNaklName: TStringField;
    spGetID: TStoredProc;
    quGetPostNo: TRxQuery;
    quGetPostNoPostNo: TSmallintField;
    quGetPostNoName: TStringField;
    quGetTovar: TRxQuery;
    quGetTovarTovarNo: TSmallintField;
    quGetTovarNameTovar: TStringField;
    quGetUsersEnableEditDelay: TBooleanField;
    quGetUsersEnableEditPostColnPrice: TBooleanField;
    quGetUsersEnableEditCountNotCloseNaklR: TBooleanField;
    spCheckDolg: TStoredProc;
    spCheckDolgKolNakl: TIntegerField;
    spCheckDolgSummaDolg: TBCDField;
    quTovarTovarGroupName: TStringField;
    QTovarGroup: TRxQuery;
    QTovarGroupTovarGroupNo: TIntegerField;
    QTovarGroupTovarGroupName: TStringField;
    QTovarGroupColor: TStringField;
    dsTovarGroup: TDataSource;
    quTovarTovarGroupNo: TIntegerField;
    quTovarTovarGroupNameLC: TStringField;
    quGetUsersEnableEditColnPrice: TBooleanField;
    quGetUsersFinCentreNo: TSmallintField;
    quPlatPFinCentreNo: TSmallintField;
    quPlatRFinCentreNo: TSmallintField;
    quPlatPKassaFinCentreNo: TSmallintField;
    quPlatRKassaFinCentreNo: TSmallintField;
    quFinCentre: TRxQuery;
    quFinCentreFinCentreNo: TSmallintField;
    quFinCentreFinCentreName: TStringField;
    dsFinCentre: TDataSource;
    UpdateFinCentre: TUpdateSQL;
    quPlatPKassaFinCentreNameLC: TStringField;
    quPlatRKassaFinCentreNameLC: TStringField;
    quTovarVolume: TFloatField;
    quReason: TQuery;
    quReasonTipNo: TSmallintField;
    quReasonReasonName: TStringField;
    quTaraTipNDS: TSmallintField;
    quTaraNameTipNDS: TStringField;
    quGetUsersEnableEditTovar: TBooleanField;
    quPlatPKassaUserNo: TSmallintField;
    quPlatRKassaUserNo: TSmallintField;
    quPlatPKassaBuhName: TStringField;
    quPlatRKassaBuhName: TStringField;
    quVidTovIsImport: TBooleanField;
    quVidTovNameImport: TStringField;
    quVidTovNameAkziz: TStringField;
    spGetGlobalNomForDoc: TStoredProc;
    quGetUsersSotrudNo: TIntegerField;
    quGetUsersEnableEditNaklR: TBooleanField;
    quGetUsersEnableEditNaklP: TBooleanField;
    quGetUsersEnableEditNaklRRet: TBooleanField;
    quGetUsersEnableEditAct: TBooleanField;
    quTovarNameTovarFull: TStringField;
    quGetUsersEnableCreateSvodNalog: TBooleanField;
    quTovarCodeUKT: TStringField;
    quTovarOldPoz: TBooleanField;
    quGetDolgPost: TQuery;
    quGetDolgPostSummaDolg: TBCDField;
    quGetUsersEnableEditLimitDolg: TBooleanField;
    quPlaceDisl: TRxQuery;
    dsPlaceDisl: TDataSource;
    quPlaceDislPlaceNo: TSmallintField;
    quPlaceDislPlaceName: TStringField;
    UpdatePlaceDisl: TUpdateSQL;
    quCompanyAddKey1: TBooleanField;
    quCompanyAddKey2: TBooleanField;
    quUnits: TRxQuery;
    dsUnits: TDataSource;
    UpdateUnits: TUpdateSQL;
    quUnitsUnitNo: TSmallintField;
    quUnitsUnitName: TStringField;
    quUnitsUnitOrder: TSmallintField;
    quTovarUnitNo: TSmallintField;
    quTovarUnitNameLC: TStringField;
    quGetUsersEnableEditContractMerch: TBooleanField;
    quTipContracts: TRxQuery;
    quTipContractsTipContract: TSmallintField;
    quTipContractsNameTipContract: TStringField;
    quKlassEdIzm: TRxQuery;
    dsKlassEdIzm: TDataSource;
    UpdateKlassEdIzm: TUpdateSQL;
    quKlassEdIzmKlassNo: TStringField;
    quKlassEdIzmKlassName: TStringField;
    quKlassEdIzmSymbolUkr: TStringField;
    quKlassEdIzmSymbolWord: TStringField;
    ADOTZakazbuh: TSmallintField;
    quGetUsersEnableEditSotrudPassword: TBooleanField;
    spLockCreateNaklR: TStoredProc;
    spLockCreateNaklRTextMessage: TStringField;
    spLockCreateNaklRIsLock: TSmallintField;
    spLockCreateNaklRTipLock: TSmallintField;
    frxJPEGExport1: TfrxJPEGExport;
    frxRTFExport1: TfrxRTFExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxXMLExport1: TfrxXMLExport;
    frxTIFFExport1: TfrxTIFFExport;
    frxGIFExport1: TfrxGIFExport;
    quCompanyIsEquip: TBooleanField;
    quTovarKolPerPakLogistic: TBCDField;
    quTovarKolMaxOnSklad: TBCDField;
    quTovarKolLogisticOnSklad: TBCDField;
    quTovarKolPakOnRow: TSmallintField;
    quTovarIsImportN: TBooleanField;
    procedure dmDataModuleCreate(Sender: TObject);
    procedure quTovarBeforePost(DataSet: TDataSet);
    procedure quTovarNameTovarChange(Sender: TField);
    procedure quTovarBeforeDelete(DataSet: TDataSet);
    procedure quVidTovCalcFields(DataSet: TDataSet);
    procedure quVidTovBeforePost(DataSet: TDataSet);
    procedure quVidTovBeforeDelete(DataSet: TDataSet);
    procedure quTaraBeforePost(DataSet: TDataSet);
    procedure quTaraBeforeDelete(DataSet: TDataSet);
    procedure quTovarBeforeClose(DataSet: TDataSet);
    procedure quTovarAfterOpen(DataSet: TDataSet);
    procedure quCompanyBeforePost(DataSet: TDataSet);
    procedure quCompanyBeforeDelete(DataSet: TDataSet);
    procedure quTaraBeforeClose(DataSet: TDataSet);
    procedure quTaraAfterOpen(DataSet: TDataSet);
    procedure quVidTovNewRecord(DataSet: TDataSet);
    procedure quTovarNewRecord(DataSet: TDataSet);
    procedure quCompanyNewRecord(DataSet: TDataSet);
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPBeforeDelete(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure quCompanyGroupBeforePost(DataSet: TDataSet);
    procedure quCompanyGroupBeforeDelete(DataSet: TDataSet);
    procedure quContractsNewRecord(DataSet: TDataSet);
    procedure quContractsBeforePost(DataSet: TDataSet);
    procedure quContractsBeforeDelete(DataSet: TDataSet);
    procedure quContractsTipContractChange(Sender: TField);
    procedure quContractsAfterPost(DataSet: TDataSet);
    procedure quTaraNewRecord(DataSet: TDataSet);
    procedure quPlatRBeforePost(DataSet: TDataSet);
    procedure quPlatRNewRecord(DataSet: TDataSet);
    procedure dbDatabaseBeforeConnect(Sender: TObject);
    function ExistOrderInNaklR(OrderNo:integer):Boolean;
    function GetArticleName(ID: integer): string;
    function GetUsersReadOnlyPlatKassa: Boolean;
    procedure quPlatPKassaBeforeDelete(DataSet: TDataSet);
    procedure quPlatPKassaBeforePost(DataSet: TDataSet);
    procedure quPlatPKassaNewRecord(DataSet: TDataSet);
    procedure quPlatRKassaBeforeDelete(DataSet: TDataSet);
    procedure quPlatRKassaBeforePost(DataSet: TDataSet);
    procedure quPlatRKassaNewRecord(DataSet: TDataSet);
    procedure quDelayGroupBeforePost(DataSet: TDataSet);
    procedure quDelayGroupBeforeDelete(DataSet: TDataSet);
    procedure quFinCentreBeforePost(DataSet: TDataSet);
    procedure quFinCentreBeforeDelete(DataSet: TDataSet);
    procedure quPlatPKassaAfterEdit(DataSet: TDataSet);
    procedure quPlatRKassaAfterEdit(DataSet: TDataSet);
    procedure quPlaceDislBeforeDelete(DataSet: TDataSet);
    procedure quPlaceDislBeforePost(DataSet: TDataSet);
    procedure quUnitsBeforePost(DataSet: TDataSet);
    procedure quUnitsBeforeDelete(DataSet: TDataSet);
    procedure quKlassEdIzmBeforeDelete(DataSet: TDataSet);
    procedure quKlassEdIzmBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    PrevTovarNo:integer;
    DatePlatP_OldValue,DatePlatR_OldValue : TDateTime;
    PostNameP_OldValue,PostNameR_OldValue : String;
    PostNoP_OldValue,PostNoR_OldValue   : Integer;

  public
    { Public declarations }
    FirmNo,CountSD,CountD:integer;
    PrevPostNo,PrevTaraNo:integer;
    PercentNDS:Currency;
    FP:OleVariant;
    PointNo:SmallInt;
    FinCentreNo:SmallInt;
//    UsersGroups: String;
    {UserNo_Sklad: integer;
    UserName_Sklad: String;}
    BlockRashodEDIT, BlocKartochka:Boolean;
    CountR1,CountR2,CountR3: Integer;
    NaklRKassaReceiverName:string;
    PrintingMode, NaklRKassaSenderNo: integer;
    procedure ContractToWord(_quContracts:TRxQuery);
    function ReadNameColnPrice(ColnPriceNo : integer):string;
    function GetID(tableName:string):integer;

  end;
ECashError = class (Exception);
const
 SearchSet = ['A'..'Z','a'..'z','а'..'я','А'..'Я','0'..'9'];
 SearchSetWithoutDigits = ['A'..'Z','a'..'z','а'..'я','А'..'Я'];
 Ver = '4.3.3';

var
  dmDataModule: TdmDataModule;
  CodeAccess, UserNo, PrinterTip, GroupNo, SPID, SotrudNoForOrder,ColorLocked :integer;
  UsersGroups: String;
  EnableLockDoc,EnableUnLockDoc,EnableNaklRForDebtor: boolean;
  {Groups,} DataBaseName : string;
  ProgrammID: smallint;
  PrivateDir:string;
  TaraSklads : array of string;
  PathFR3:String;
  function AutoTara : Boolean;
//  function Coder(Value:string):string;
  procedure TestCash;
  function LockKASSANaklR(AddressNo,PostNo,SotrudNo:integer;var lSum: Boolean; lShowMessage: Boolean; var StrMessage :string):Boolean;
  function GetPostTTN(PostNo:integer):Boolean;
  function GetExistTTN(NaklNo:integer):Boolean;
  procedure SetModeCash(Mode:integer);
  function GetDateFromSQL:TDate;
  function InsertHistoryDoc:Boolean;
  function GetDateTimeFromSQL:TDateTime;
  function GetDBUserFIO(UserNo: integer): string;
  function GetDBUserName(UserNo:integer):string;
  function GetDBUserKassaName(UserNo: integer): string;
  function GetOurFirmName:string;
  function GetOurFirmOKPO:string;
  function GetBuhName(Buh:integer):string;
  function GetInfoDay(DateDay:TDate):SmallInt;
  function GetPostNoVnesok : integer;
  function GetNextPlatNo : integer;
  Function GetMINAddressNo(PostNo:integer) : integer;
  procedure SkladsTara;
  function GetGroupSotrudDefault: string;
  function GetPostNo(OKPO:string):integer;
  function GetCarrierNo():integer;
  function GetTovarNo(BarCode: string): integer;
  function GetUserEnabledNaklRForDeptor : Boolean;
  function GetUserEnableEditPostColnPrice : Boolean;
  function GetUserEnableEditCountNotCloseNaklR : Boolean;
  function GetUserEnableLockOrder : Boolean;
  function ShowInfoDay(dDate:Tdate):Boolean;
  function GetNomNaklR(Buh : integer) : integer;
 // function CheckAllLocksForOrder(NaklNo : integer;lShow:Boolean=True):Boolean;
  function CheckAllLocksForOrderNew(NaklNo, PostNo, AddressNo,Regim: integer;lShow:Boolean;var Info:TRInfoAddressPost; Var ExistsBlock: boolean ):Boolean;

  function CheckDolg(PostNo,AddressNo,SotrudNo: integer;var lSum: Boolean; lShowMessage: Boolean; var StrMessage : string; OrderNo : integer) :Boolean;
  function ShowCheckDolg(var lSum: Boolean; lShowMessage: Boolean; var StrMessage : string; SumDolg : double; IniSummaDolg : double; CountDays : integer):Boolean;
  procedure ReadContractAndLicense(PostNo, AddressNo : integer;
            var DogovorExist, LicenseExist, LicenseIsOk,
                TobacoLicenseExist, TobacoLicenseIsOk : Boolean);
  function FirstColumnExistsForOrder(OrderNaklNo: Integer): Boolean;
  function SpirtExistsForOrder(OrderNaklNo: Integer): Boolean;
  function TobacoExistsForOrder(OrderNaklNo: Integer): Boolean;
  procedure SetSessionSQL;

  function GetGP():PChar; stdcall; external 'NSDLL';
  function GetGL():PChar; stdcall; external 'NSDLL';
  function InitFiscalReg_Maria():integer;


implementation

uses IUtils, Utils, SelectGroupSotrud0, ShowListLock0, WriteHistoryDoc0;

{ VidNaklNo - для NaklP
  1-обычная
  2-приход возврат тары
  3-возврат товара
}

{$R *.DFM}

procedure TestCash;
type
 TSetComPortProc = function(Numb,Speed:Integer):Integer;StdCall ;
 TCloseComPortProc=function(Numb:integer):integer;StdCall ;
 TResetCashesProc= function:integer;StdCall ;
 TIsCashProc     = function(NumCash:integer):integer;StdCall;
 TStrPrntCashProc= function(NumCash:integer;str1,str2,str3,str4,str5:PChar):integer;StdCall;
 TSellArtCashProc= function(NumCash:integer;Art:PChar):integer;StdCall;
 TCloseReceiptProc=function(Numb:integer):integer;StdCall;

var
 nLib:THandle;
 SetComPortProc  :TSetComPortProc;
 CloseComPortProc:TCloseComPortProc;
 ResetCashesProc :TResetCashesProc;
 IsCashProc      :TIsCashProc;
 StrPrntCashProc :TStrPrntCashProc;
 CloseReceiptProc:TCloseReceiptProc;
 Res,Port,Baud:Integer;
 Ini:TIniFile;
begin
 Screen.Cursor:=crHourGlass;
 nLib:=LoadLibrary('fisc.dll');
 if nLib<32 then
  begin
   ShowMessage('Не могу загрузить fisc.dll');
   exit;
  end;
 SetComPortProc:=TSetComPortProc(GetProcAddress(nLib,'SetComPort'));
 CloseComPortProc:=TCloseComPortProc(GetProcAddress(nLib,'CloseComPort'));
 ResetCashesProc:=TResetCashesProc(GetProcAddress(nLib,'ResetCashes'));
 IsCashProc:=TIsCashProc(GetProcAddress(nLib,'IsCash'));
 StrPrntCashProc:=TStrPrntCashProc(GetProcAddress(nLib,'StrPrntCash'));
 CloseReceiptProc:=TCloseReceiptProc(GetProcAddress(nLib,'CloseReceipt'));
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Port:=Ini.ReadInteger('CashRegister','Port',2);
 Baud:=Ini.ReadInteger('CashRegister','Baud',4800);
 Ini.Free;
 try
 Res:=SetComPortProc(Port,Baud);
 if(Res < 0) then
  raise ECashError.Create('Ошибка открытия порта '+IntToStr(Res));
 ResetCashesProc;
 Res:=IsCashProc(1);
 if(Res < 0) then
   raise ECashError.Create('Ошибка подключения кассы '+IntToStr(Res));

 Res:=StrPrntCashProc(1,'Проверка кассы',
                        'Проверка кассы',
                        'Проверка кассы',
                        'Проверка кассы',
                        'Проверка кассы');
 if(Res < 0) then
   raise ECashError.Create('Ошибка печати '+IntToStr(Res));

 Res:=CloseReceiptProc(1);
 if(Res < 0) then
   raise ECashError.Create('Ошибка закрытия чека '+IntToStr(Res));
 finally
 CloseComPortProc(Port);
 FreeLibrary(nLib);
 Screen.Cursor:=crDefault;
 end;
end;
function GetInfoDay(DateDay:TDate):SmallInt;
begin
 Result:=0;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Closed from DaysM where DateDay=:DateDay');
 dmDataModule.quWork.ParamByName('DateDay').AsDate:=DateDay;
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.IsEmpty then
  Result:=-1
 else
  if dmDataModule.quWork.Fields[0].AsBoolean then
   Result:=-2;
 dmDataModule.quWork.Close;
end;


procedure SetModeCash(Mode:integer);
type
 TSetModeProc    = function(NumCash,Mode:integer):integer;StdCall;
 TSetComPortProc = function(Numb,Speed:Integer):Integer;StdCall ;
 TCloseComPortProc=function(Numb:integer):integer;StdCall ;
var
 nLib:THandle;
 SetModeProc     :TSetModeProc;
 SetComPortProc  :TSetComPortProc;
 CloseComPortProc:TCloseComPortProc;
 Port,Baud,Res:integer;
 Ini:TIniFile;
begin
 Screen.Cursor:=crHourGlass;
 nLib:=LoadLibrary('fisc.dll');
 if nLib<32 then
  begin
   ShowMessage('Не могу загрузить fisc.dll');
   Screen.Cursor:=crDefault;
   exit;
  end;
 SetComPortProc:=TSetComPortProc(GetProcAddress(nLib,'SetComPort'));
 CloseComPortProc:=TCloseComPortProc(GetProcAddress(nLib,'CloseComPort'));
 SetModeProc:=TSetModeProc(GetProcAddress(nLib,'SetMode'));

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Port:=Ini.ReadInteger('CashRegister','Port',2);
 Baud:=Ini.ReadInteger('CashRegister','Baud',4800);
 Ini.Free;
 try
 Res:=SetComPortProc(Port,Baud);
 if(Res < 0) then
  raise ECashError.Create('Ошибка открытия порта '+IntToStr(Res));

 Res:=SetModeProc(1,Mode) ;
 if(Res < 0) then
  raise ECashError.Create('Ошибка установки режима '+IntToStr(Res));

 Res:=CloseComPortProc(Port);
 if(Res < 0) then
  raise ECashError.Create('Ошибка закрытия порта '+IntToStr(Res));
 finally
 FreeLibrary(nLib);
 Screen.Cursor:=crDefault;
 end;
end;


function GetGroupSotrudDefault: string;
var Groups : string;
begin
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GroupNo, Groups from users where UserNo =:UserNo');
 dmDataModule.quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quWork.Open;
 Groups := '';
 Result := '';
 if not dmDataModule.quWork.FieldByName('Groups').IsNull then
  begin
   Groups :=dmDataModule.quWork.FieldByName('Groups').AsString;
   if length(Groups) > 2 then Result := Groups;
  end;

 if Result = '' then
  begin
   if Data.GroupNo > 0 then Result := '('+IntToStr(Data.GroupNo)+')';
  end;
 dmDataModule.quWork.Close;
end;

{function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
   Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;
 }
procedure ReadContractAndLicense(PostNo, AddressNo : integer;
          var DogovorExist, LicenseExist, LicenseIsOk,
              TobacoLicenseExist, TobacoLicenseIsOk : Boolean);
begin
 with dmDataModule do
 begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Contracts.NomContract,Contracts.DateContract '+
                  'from Contracts  '+
                  'where Contracts.PostNo=:PostNo and '+
                  '      Contracts.TipContract in (2,4) ');
   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.Open;
   DogovorExist:=(quWork.FieldByName('NomContract').AsString<>'');
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add(' select AddressPost.LicenseNo,AddressPost.LicenseEndDate,AddressPost.TobacoLicenseNo,AddressPost.TobacoLicenseEndDate '+
                  ' from AddressPost '+
                  ' where AddressPost.PostNo=:PostNo and '+
                  '       AddressPost.AddressNo=:AddressNo ');

   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.ParamByName('AddressNo').AsInteger:=AddressNo;

   quWork.Open;

   LicenseExist:=(quWork.FieldByName('LicenseNo').AsString<>'');
   LicenseIsOk:=(quWork.FieldByName('LicenseNo').AsString<>'')
                and (quWork.FieldByName('LicenseEndDate').AsDateTime>=Date());
   TobacoLicenseExist:= (quWork.FieldByName('TobacoLicenseNo').AsString<>'');
   TobacoLicenseIsOk:=(quWork.FieldByName('TobacoLicenseNo').AsString<>'') and (quWork.FieldByName('TobacoLicenseEndDate').AsDateTime>=Date());
   quWork.Close;
 end;
end;

function ShowCheckDolg(var lSum: Boolean; lShowMessage: Boolean; var StrMessage : string; SumDolg : double; IniSummaDolg : double; CountDays : integer):Boolean;
begin
if SumDolg > IniSummaDolg then
     begin
      lSum := True;
      if (not GetUserEnabledNaklRForDeptor) then
         begin
          Result := False;
          StrMessage := ' У клиента есть долг '+ format('%.2f',[SumDolg])+' грн., который просрочен более чем на '+ IntToStr(CountDays)+ ' дн.! Отпуск запрещен!';
          if lShowMessage then Application.MessageBox(PChar(StrMessage),'Создание накладной',MB_OK);
          StrMessage := StrMessage + '1';
         end
         else
         begin
           Result := True;
           StrMessage := 'ВНИМАНИЕ! У клиента есть долг '+ format('%.2f',[SumDolg])+' грн., который просрочен более чем на '+ IntToStr(CountDays)+ ' дн.!';
           if lShowMessage then Application.MessageBox(PChar(StrMessage),'Создание накладной',MB_OK);;
           StrMessage := StrMessage + '0';
         end;
     end else Result := True;
end;

function CheckDolg(PostNo,AddressNo,SotrudNo: integer;var lSum: Boolean;
                   lShowMessage: Boolean; var StrMessage : string; OrderNo : integer) : Boolean;
var  Ini:TIniFile;
     SummaDolga, CountDays:integer;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 SummaDolga:=Ini.ReadInteger('Options','CountSD',100);
 CountDays:=Ini.ReadInteger('Options','CountD',0);
 Ini.Free;
 with dmDataModule do
 begin
 if OrderNo = -1 then
  begin
  quDolgPost.Close;
  quDolgPost.ParamByName('PostNo').AsInteger := PostNo;
 quDolgPost.ParamByName('AddressNo').AsInteger := AddressNo;
//  quDolgPost.ParamByName('SotrudNo').AsInteger := SotrudNo;
  quDolgPost.ParamByName('CountDays').AsInteger := CountDays;
  quDolgPost.Prepare;
  quDolgPost.Open;
  Result := ShowCheckDolg(lSum, lShowMessage,  StrMessage , quDolgPostSummaDolg.AsCurrency , SummaDolga ,CountDays);
  quDolgPost.Close;
  end
  else
  begin
   // новые отсрочки
    spCheckDolg.Close;
    spCheckDolg.ParamByName('@OrderNo').AsInteger := OrderNo;
    spCheckDolg.ParamByName('@CountDays').AsInteger := CountDays;
    spCheckDolg.Open;
    Result := ShowCheckDolg(lSum, lShowMessage,  StrMessage, spCheckDolgSummaDolg.AsCurrency, SummaDolga ,CountDays);
    spCheckDolg.Close;
  end;
 end;

end;

function TdmDataModule.GetID(TableName:string):integer;
begin
 spGetID.ParamByName('@TableName').AsString:=TableName;
 spGetID.ExecProc;
 Result:=spGetID.ParamByName('@nNewId').AsInteger;
end;


procedure TdmDataModule.dmDataModuleCreate(Sender: TObject);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
// FirmNo:=Ini.ReadInteger('Options','FirmNo',1);
 ADOConnection.DefaultDatabase := Ini.ReadString('Options','AliasName','NS');
 ADOConnection.ConnectionString :='Provider=SQLOLEDB.1;Password='+GetGP+';Persist Security Info=True;User ID='+GetGL+';'+
 'Initial Catalog='+Ini.ReadString('Options','AliasName','NS')+';Data Source='+Ini.ReadString('Options','Server','XEON');
 dbDatabase.Close;
 PercentNDS:=20;
 PointNo:=Ini.ReadInteger('Options','PointNo',1);
 PathFR3:=Ini.ReadString('Options','PathFR3',ExtractFilePath(Application.ExeName)+'FR3\');
 Session.PrivateDir:=Data.PrivateDir;
 Ini.Free;

 CountR1:=0;
 CountR2:=0;
 CountR3:=0;

 BlockRashodEDIT:=True;
 BlocKartochka:=false;


 //**************************************************************************************************************
 //********** Чтение данных из таблицы Setup и заполнение некоторых констант для работы программы ***************

 // значения по умолчанию
 FirmNo:=1  ;
 PrintingMode:=0;
 NaklRKassaSenderNo:=1;
 NaklRKassaReceiverName:='Конечный потребитель';

 // основная фирма
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,1) ValueInt from Setup where SetupName = ''FirmNo ''');
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.RecordCount > 0 then FirmNo:= dmDataModule.quWork.FieldByName('ValueInt').AsInteger;

 //---------- Режим печати расходной накладной КАССА  -----------------
 // 0 - обычный режим
 // 1 - меняется отправитель в распечатке расходной накладной КАССА
 // 2 - меняется отправитель и получатель в распечатке расходной накладной КАССА
 // 3 - для накладных КАССА: если в накладной есть алкогольные изделия, то обычный режим, иначе меняется отправитель
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''PrintNaklRKASSA ''');
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.RecordCount > 0 then PrintingMode:= dmDataModule.quWork.FieldByName('ValueInt').AsInteger;
 if PrintingMode <> 0 then begin  // меняется отправитель в распечатке расходной накладной КАССА
  dmDataModule.quWork.Close;
  dmDataModule.quWork.SQL.Clear;
  dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''NaklRKassaSender''');
  dmDataModule.quWork.Open;
  if dmDataModule.quWork.RecordCount > 0 then NaklRKassaSenderNo:= dmDataModule.quWork.FieldByName('ValueInt').AsInteger;
 end;
 if PrintingMode = 2 then begin  // меняется и получатель в распечатке расходной накладной КАССА
  dmDataModule.quWork.Close;
  dmDataModule.quWork.SQL.Clear;
  dmDataModule.quWork.SQL.Add('select ISNULL(ValueStr,''Конечный потребитель'') ValueStr from Setup where SetupName = ''NaklRKassaReceiver''');
  dmDataModule.quWork.Open;
  if dmDataModule.quWork.RecordCount > 0 then NaklRKassaReceiverName:= dmDataModule.quWork.FieldByName('ValueStr').AsString;
 end;
 dmDataModule.quWork.Close;

 //--------------- Блокировки расходных накладных --------------------
 CountD:=0;
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''CountD''');
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.RecordCount > 0 then CountD:= dmDataModule.quWork.FieldByName('ValueInt').AsInteger;

 CountSD:=0;
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''CountSD''');
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.RecordCount > 0 then CountSD:= dmDataModule.quWork.FieldByName('ValueInt').AsInteger;
 dmDataModule.quWork.Close;

 // ------------------------------------------------------------------

end;

procedure SetSessionSQL;
begin
 try
 with dmDataModule do
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT @@SPID SPID');
   quWork.Open;
   SPID:= quWork.FieldByName('SPID').AsInteger;
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('IF exists(SELECT * FROM SessionsSQL WHERE SessionID = :SPID) '+
                  ' UPDATE SessionsSQL SET UserNo = :UserNo WHERE SessionID = :SPID '+
                  'ELSE '+
                  ' INSERT INTO SessionsSQL(SessionID, UserNo) '+
                  ' VALUES(:SPID, :UserNo)');
   quWork.ParamByName('SPID').AsInteger := SPID;
   quWork.ParamByName('UserNo').AsInteger := UserNo;
   quWork.ExecSQL;
   quWork.Close;
  end;
 finally
 dmDataModule.quWork.Close;
 end

end;


function GetDateFromSQL:TDate;
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GetDate() CurrentDate');
 dmDataModule.quWork.Open;
 Result:=Trunc(dmDataModule.quWork.FieldByName('CurrentDate').AsDateTime);
 dmDataModule.quWork.Close;
end;

procedure TdmDataModule.quTovarBeforePost(DataSet: TDataSet);
begin
 quTovarCompanyName.AsString:=quTovarCompanyNameLC.AsString;
 quTovarVidName.AsString:=quTovarVidNameLC.AsString;
 if quTovar.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TovarNo) TovarNo from Tovar');
   quWork.Open;
   quTovarTovarNo.AsInteger:=quWork.FieldByName('TovarNo').AsInteger+1;
   quWork.Close;
   UpdateTovar.Apply(ukInsert);
  end
 else
  UpdateTovar.Apply(ukModify);

end;

procedure TdmDataModule.quTovarNameTovarChange(Sender: TField);
begin
 if quTovarNameCash.AsString='' then
  quTovarNameCash.AsString:=quTovarNameTovar.AsString;
 if quTovarNameTovarFull.AsString='' then
  quTovarNameTovarFull.AsString:=quTovarNameTovar.AsString;
end;

procedure TdmDataModule.quTovarBeforeDelete(DataSet: TDataSet);
begin
 UpdateTovar.Apply(ukDelete);
end;

procedure TdmDataModule.quVidTovCalcFields(DataSet: TDataSet);
begin
 if quVidTovPrintToPrice.AsBoolean then
  quVidTovNamePrintToPrice.AsString:='ДА'
 else
  quVidTovNamePrintToPrice.AsString:='НЕТ';

 if quVidTovSpirt.AsBoolean then
  quVidTovNameSpirt.AsString:='+'
 else
  quVidTovNameSpirt.AsString:='-';

 if quVidTovPodval.AsBoolean then
  quVidTovNamePodval.AsString:='+'
 else
  quVidTovNamePodval.AsString:='-';

 if quVidTovIsImport.AsBoolean then
  quVidTovNameImport.AsString:='+'
 else
  quVidTovNameImport.AsString:='-';

 if quVidTovPrintAkziz.AsBoolean then
  quVidTovNameAkziz.AsString:='+'
 else
  quVidTovNameAkziz.AsString:='-';

end;

procedure TdmDataModule.quVidTovBeforePost(DataSet: TDataSet);
begin
 if quVidTov.State =dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(VidNo) VidNo from VidTov');
   quWork.Open;
   quVidTovVidNo.AsInteger:=quWork.FieldByName('VidNo').AsInteger+1;
   quWork.Close;
   UpdateVidTov.Apply(ukInsert);
  end
 else
  UpdateVidTov.Apply(ukModify);
end;

procedure TdmDataModule.quVidTovBeforeDelete(DataSet: TDataSet);
begin
 UpdateVidTov.Apply(ukDelete);
end;

procedure TdmDataModule.quTaraBeforePost(DataSet: TDataSet);
begin
 if quTara.State in [dsInsert] then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(TaraNo) TaraNo from Tara');
   quWork.Open;
   quTaraTaraNo.AsInteger:=quWork.FieldByName('TaraNo').AsInteger+1;
   quWork.Close;
   UpdateTara.Apply(ukInsert);
  end
 else
  UpdateTara.Apply(ukModify);
end;

procedure TdmDataModule.quTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateTara.Apply(ukDelete);
end;

procedure TdmDataModule.quTovarBeforeClose(DataSet: TDataSet);
begin
 PrevTovarNo:=quTovarTovarNo.AsInteger;
end;

procedure TdmDataModule.quTovarAfterOpen(DataSet: TDataSet);
begin
 quTovar.Locate('TovarNo',PrevTovarNo,[]);
end;

procedure TdmDataModule.quCompanyBeforePost(DataSet: TDataSet);
begin
 quCompanyCompanyGroupName.AsString:=quCompanyCompanyGroupNameLC.AsString;
 if quCompany.State=dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(CompanyNo) CompanyNo from Company');
   dmDataModule.quWork.Open;
   quCompanyCompanyNo.AsInteger:=dmDataModule.quWork.FieldByName('CompanyNo').AsInteger+1;
   UpdateCompany.Apply(ukInsert);
   dmDataModule.quWork.Close;
  end
 else
  UpdateCompany.Apply(ukModify)

end;

procedure TdmDataModule.quCompanyBeforeDelete(DataSet: TDataSet);
begin
 UpdateCompany.Apply(ukDelete);
end;

procedure TdmDataModule.quTaraBeforeClose(DataSet: TDataSet);
begin
 PrevTaraNo:=quTaraTaraNo.AsInteger;
end;

procedure TdmDataModule.quTaraAfterOpen(DataSet: TDataSet);
begin
 quTara.Locate('TaraNo',PrevTaraNo,[]);
end;

procedure TdmDataModule.quVidTovNewRecord(DataSet: TDataSet);
begin
 quVidTovPodval.AsBoolean:=False;
 quVidTovSpirt.AsBoolean:=False;
 quVidTovPrintToPrice.AsBoolean:=True;
 quVidTovPrintAkziz.AsBoolean:=False;
 quVidTovIsImport.AsBoolean:=False;
end;

procedure TdmDataModule.quTovarNewRecord(DataSet: TDataSet);
begin
 quTovarTip.AsInteger:=1;
 quTovarTipNDS.AsInteger:=1;
 quTovarMulyazh.AsBoolean:=False;
 quTovarNotBuy.AsBoolean:=False;
 quTovarOldPoz.AsBoolean:=False;
 quTovarIsImportN.AsBoolean:=False;
end;

procedure TdmDataModule.quCompanyNewRecord(DataSet: TDataSet);
begin
 quCompanyIsBrand.AsBoolean:=False;
 quCompanyToPrice.AsBoolean:=True;
 quCompanyNotDiscount.AsBoolean:=False;
 quCompanyAddKey1.AsBoolean:=False;
 quCompanyAddKey2.AsBoolean:=False;
 quCompanyIsEquip.AsBoolean:=False;
end;

procedure TdmDataModule.quPlatPBeforePost(DataSet: TDataSet);
begin
 if quPlatP.State in [dsInsert] then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatP_ ');
   quWork.Open;
   quPlatPPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdatePlatP.Apply(ukInsert);
  end
 else
  UpdatePlatP.Apply(ukModify);
end;

procedure TdmDataModule.quPlatPBeforeDelete(DataSet: TDataSet);
begin
 UpdatePlatP.Apply(ukDelete);
end;

procedure TdmDataModule.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Date();
 quPlatPBuh.AsInteger:=1;
 quPlatPUserNo.AsInteger:=Data.UserNo;

 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;

end;

procedure TdmDataModule.quCompanyGroupBeforePost(DataSet: TDataSet);
begin
 if quCompanyGroup.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(CompanyGroupNo) CompanyGroup from CompanyGroup');
   quWork.Open;
   quCompanyGroupCompanyGroupNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateCompanyGroup.Apply(ukInsert);
  end
 else
  UpdateCompanyGroup.Apply(ukModify);
end;

procedure TdmDataModule.quCompanyGroupBeforeDelete(DataSet: TDataSet);
begin
 UpdateCompanyGroup.Apply(ukDelete);
end;

procedure TdmDataModule.quContractsNewRecord(DataSet: TDataSet);
begin
 quContractsDateContract.AsDateTime:=Date();
 quContractsTipContract.AsInteger:=2;
 spGetNomContract.Open;
 quContractsNomContract.AsString :=spGetNomContractNomContract.AsString;
 spGetNomContract.Close;
// quContracts.Post;

end;

procedure TdmDataModule.quContractsBeforePost(DataSet: TDataSet);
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
   quWork.ParamByName('NomContract').asString := quContractsNomContract.AsString;
   quWork.ParamByName('Datecontract').asDate := Date();
   quWork.Open;
   if 0<>quWork.FieldByName('ContractCount').AsInteger then
       begin
          spGetNomContract.Open;
          quContractsNomContract.AsString :=spGetNomContractNomContract.AsString;
          spGetNomContract.Close;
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

procedure TdmDataModule.quContractsBeforeDelete(DataSet: TDataSet);
begin
 UpdateContracts.Apply(ukDelete);
end;

procedure TdmDataModule.quContractsTipContractChange(Sender: TField);
begin
 if quContracts.State=dsInsert then
  quContractsNameContract.AsString:=quContractsNameTipContractLC.AsString;
end;

procedure TdmDataModule.quContractsAfterPost(DataSet: TDataSet);
var ContractNo : integer;
begin
   Screen.Cursor:=crHourGlass;
   ContractNo:=quContractsContractNo.AsInteger;
   quContracts.Close;
   quContracts.Open;
   quContracts.Locate('ContractNo',ContractNo,[]);
   Screen.Cursor:=crDefault;
end;
procedure TdmDataModule.ContractToWord(_quContracts:TRxQuery);
var APPWord:TWord;
    Ini:TIniFile;
    FileNameContract, CreatedFile, sPribil:string;
    y,m,d : word;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 FileNameContract:=Ini.ReadString('Options','FileNameContract'+_quContracts.FieldByName('TipContract').asString,'contract.doc');
 CreatedFile := Ini.ReadString('Options','PathContracts','CONTRACTS');
 APPWord:=TWord.Create;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 APPWord.OpenReadOnly(FileNameContract);
 with _quContracts do
   begin
    quGetPost.Close;
    quGetPost.ParamByName('PostNo').AsInteger := FieldByName('PostNo').AsInteger;
    quGetPost.Prepare;
    quGetPost.Open;
    quGetSotrud.Close;
    quGetSotrud.ParamByName('PostNo').AsInteger := FieldByName('PostNo').AsInteger;
    quGetSotrud.ParamByName('AddressNo').AsInteger := FieldByName('AddressNo').AsInteger;
    quGetSotrud.Prepare;
    quGetSotrud.Open;
    APPWord.SaveAs(CreatedFile+'\'+FieldByName('ContractNo').AsString+'.doc');
    APPWord.Replace('[Num]', FieldByName('NomContract').asString );
    DecodeDate(FieldByName('DateContract').asDateTime,y,m,d);
    APPWord.Replace('[dd]', IntToStr(d) );
    APPWord.Replace('[mmmm]', MonthToString(m ,True ));
    APPWord.Replace('[yy]', IntToStr(y) );
    APPWord.Replace('[PostLongName]', quGetPost.FieldByName('NameLong').asString);
    if quGetPost.FieldByName('Foundation').asString <> '' then
    APPWord.Replace('[Osnovanie]', quGetPost.FieldByName('Foundation').asString )
    else APPWord.Replace('[Osnovanie]', '__________________________________________' );
    if quGetPost.FieldByName('Surname').asString <> '' then
    APPWord.Replace('[FIO]', quGetPost.FieldByName('Titul').asString+
    ' '+ quGetPost.FieldByName('Surname').asString +
    ' '+ quGetPost.FieldByName('FirstName').asString+
    ' '+ quGetPost.FieldByName('Patronymic').asString )
    else APPWord.Replace('[FIO]', '_____________________________________________________' );
    APPWord.Replace('[PostShortName]', quGetPost.FieldByName('NameLong').asString);
    APPWord.Replace('[Address]', quGetPost.FieldByName('Address').asString );
    APPWord.Replace('[R/s]', quGetPost.FieldByName('RS').asString );
    APPWord.Replace('[Bank]', quGetPost.FieldByName('NameBank').asString );
    APPWord.Replace('[MFO]', quGetPost.FieldByName('MFO').asString );
    APPWord.Replace('[OKPO]', quGetPost.FieldByName('OKPO').asString );
    APPWord.Replace('[Svid]', quGetPost.FieldByName('NoSvidNDS').asString );
    APPWord.Replace('[INN]', quGetPost.FieldByName('CodeNDS').asString );
    if quGetPost.FieldByName('Phone').asString <> '' then
    APPWord.Replace('[Telephon]', quGetPost.FieldByName('Phone').asString )
    else APPWord.Replace('[Telephon]', '');
    if quGetPost.FieldByName('Titul').asString <> '' then
    APPWord.Replace('[Title]', quGetPost.FieldByName('Titul').asString )
    else APPWord.Replace('[Title]', '_____________');
    if quGetPost.FieldByName('Surname').asString <> '' then
    APPWord.Replace('FIO', quGetPost.FieldByName('Surname').asString +
    ' '+ Copy(quGetPost.FieldByName('FirstName').asString,1,1)+
    '. '+ Copy(quGetPost.FieldByName('Patronymic').asString,1,1)+'.' )
    else APPWord.Replace('FIO', '______________');
    case quGetPost.FieldByName('TipNDS').asInteger of
       1:sPribil := 'является плательщиком налога на прибыль и НДС на общих основаниях';
       2:sPribil := 'является плательщиком единого налога по ставке 10%';
       3:sPribil := 'является плательщиком единого налога по ставке 6% и НДС';
       4:sPribil := 'является плательщиком единого налога';
       5:sPribil := 'является плательщиком налогов на общих основаниях';
       6:sPribil := 'является плательщиком фиксированного налога'
       else sPribil := '__________________________________________';
    end;
    APPWord.Replace('[Pribil]', sPribil );
    if quGetSotrudSotrudName.asString = 'ОФИС' then
      APPWord.DeleteFindLine('[Sotrud]')
    else
      APPWord.Replace('[Sotrud]', quGetSotrudSotrudName.asString);
    quGetPost.Close;
    quGetSotrud.close;
   end;
    APPWord.Save;
    APPWord.Show;
    APPWord.Free;
  except
     on E: Exception do
      begin
       Application.MessageBox(PChar(E.Message),'Ошибка!',MB_OK);
       APPWord.XWord.Quit;
      end;
  end;
    ChDir(ExtractFilePath(ParamStr(0)));
end;

function GetDBUserName(UserNo: integer): string;
begin
  with dmDataModule do
   begin
      quGetUsers.Close;
      quGetUsers.ParamByName('UserNo').asInteger := UserNo;
      quGetUsers.Open;
      Result := quGetUsers.FieldByName('UserName').asString;
      quGetUsers.Close;
   end;
end;
function GetDBUserKassaName(UserNo: integer): string;
begin
  with dmDataModule do
   begin
      quUsersKassa.Close;
      quUsersKassa.ParamByName('UserNo').asInteger := UserNo;
      quUsersKassa.Open;
      Result := quUsersKassa.FieldByName('UserName').asString;
      quUsersKassa.Close;
   end;
end;
function GetDBUserFIO(UserNo: integer): string;
begin
  with dmDataModule do
   begin
      quGetUsers.Close;
      quGetUsers.ParamByName('UserNo').asInteger := UserNo;
      quGetUsers.Open;
      Result := quGetUsers.FieldByName('FIO').asString;
      quGetUsers.Close;
   end;
end;

function  GetDateTimeFromSQL:TDateTime;
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GetDate() CurrentDate');
 dmDataModule.quWork.Open;
 Result:=dmDataModule.quWork.FieldByName('CurrentDate').AsDateTime;
 dmDataModule.quWork.Close;
end;
function GetPostNoVnesok:integer;
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  Result:=Ini.ReadInteger('Options','VnesokNo',2495);
 Ini.Free;
end;
function GetOurFirmName:string;
begin
  with dmDataModule do
   begin
     quGetPost.Close;
     quGetPost.ParamByName('PostNo').AsInteger := FirmNo;
     quGetPost.Open;
     Result := quGetPost.FieldByName('Name').AsString;
     quGetPost.Close;
   end;
end;
function GetOurFirmOKPO:string;
begin
  with dmDataModule do
   begin
     quGetPost.Close;
     quGetPost.ParamByName('PostNo').AsInteger := FirmNo;
     quGetPost.Open;
     Result := quGetPost.FieldByName('OKPO').AsString;
     quGetPost.Close;
   end;
end;

function GetPostTTN(PostNo:integer):Boolean;
begin
  with dmDataModule do
   begin
     quGetPost.Close;
     quGetPost.ParamByName('PostNo').AsInteger := PostNo;
     quGetPost.Open;
     Result := quGetPost.FieldByName('TTN').AsBoolean;
     quGetPost.Close;
   end;
end;
function GetExistTTN(NaklNo:integer):Boolean;
begin
  with dmDataModule do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select * from TT where NaklNo=:NaklNo');
     quWork.Prepare;
     quWork.ParamByName('NaklNo').AsInteger := NaklNo;
     quWork.Open;
     Result := (quWork.RecordCount>0);
     quWork.Close;
   end;
end;
function GetNextPlatNo : integer;
begin
  with dmDataModule do
   begin
     spGetPlatNoPlatP.Open;
       Result := spGetPlatNoPlatPPlatNo.AsInteger;
     spGetPlatNoPlatP.Close;
   end;
end;
procedure SkladsTara;
var j : integer;
begin
with dmDataModule do
 begin
   quSkladsTara.Close;
   quSkladsTara.Open;
   SetLength(TaraSklads,0);
   SetLength(TaraSklads,quSkladsTara.RecordCount);
   j := 0;
   while not quSkladsTara.Eof do
     begin
      TaraSklads[j] := 'Склад '+quSkladsTaraNameOtdel.AsString;
      j := j + 1;
      quSkladsTara.Next;
     end;
   quSkladsTara.Close;
 end;
end;
procedure TdmDataModule.quTaraNewRecord(DataSet: TDataSet);
begin
 quTaraTipNo.AsInteger := 1;
 quTaraTipNDS.AsInteger:= 1;
end;
function AutoTara : Boolean;
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Result := (Ini.ReadInteger('Options','AutoTara',0) = 1) ;
 Ini.Free;
end;

procedure TdmDataModule.quPlatRBeforePost(DataSet: TDataSet);
begin
 if quPlatR.State=dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatR');
   dmDataModule.quWork.Open;
   quPlatRPlatNo.AsInteger:=dmDataModule.quWork.FieldByName('PlatNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdatePlatR.Apply(ukInsert)
  end
 else
  UpdatePlatR.Apply(ukModify);
end;

procedure TdmDataModule.quPlatRNewRecord(DataSet: TDataSet);
begin
 quPlatRDatePlat.AsDateTime:=Date();
 quPlatRSumma.AsFloat:=0;
 quPlatRUserNo.AsInteger:=Data.UserNo;
 quPlatRFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

function LockKASSANaklR(AddressNo,PostNo,SotrudNo:integer;var lSum: Boolean; lShowMessage: Boolean; var StrMessage : string):Boolean;
var
 Ini:TIniFile;
 CountKASSANaklR : integer;
begin
     with dmDataModule do
      begin
       quCountKassaDolgNaklR.Close;
       quCountKassaDolgNaklR.ParamByName('AddressNo').AsInteger := AddressNo;
       quCountKassaDolgNaklR.ParamByName('PostNo').AsInteger := PostNo;
       quCountKassaDolgNaklR.ParamByName('SotrudNo').AsInteger := SotrudNo;
       quCountKassaDolgNaklR.Open;
       quGetCountNotCloseNaklR.Close;
       quGetCountNotCloseNaklR.ParamByName('AddressNo').AsInteger := AddressNo;
       quGetCountNotCloseNaklR.ParamByName('PostNo').AsInteger := PostNo;
       quGetCountNotCloseNaklR.Open;
       CountKASSANaklR := quGetCountNotCloseNaklRCountNotCloseNaklR.AsInteger;
       quGetCountNotCloseNaklR.Close;
       if CountKASSANaklR = 0 then
          begin
           Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
           CountKASSANaklR := Ini.ReadInteger('Options', 'CountKASSANaklR', 2);
           Ini.Free;
          end;
       if quCountKassaDolgNaklRc.AsInteger >= CountKASSANaklR then lSum := True;
       if (quCountKassaDolgNaklRc.AsInteger >= CountKASSANaklR) then
        begin
         if (not GetUserEnabledNaklRForDeptor) then
         begin
          Result := True;
          StrMessage := 'Есть '+ IntTOStr(quCountKassaDolgNaklRc.AsInteger)+' не закрытых КАССОВЫХ накладных! Создание накладной не возможно!';
           if lShowMessage then
              Application.MessageBox(PChar(StrMessage),'Создание накладной',MB_OK);
          StrMessage :=StrMessage+'1';
         end
         else
         begin
          Result := False;
          StrMessage := 'ВНИМАНИЕ! Есть '+ IntTOStr(quCountKassaDolgNaklRc.AsInteger)+' не закрытых КАССОВЫХ накладных!';
           if lShowMessage then
              Application.MessageBox(PChar(StrMessage),'Создание накладной',MB_OK);
          StrMessage :=StrMessage+'0';
         end
        end else Result := False;
       quCountKassaDolgNaklR.Close;
      end;
  //    Result:=false;
end;

function GetUserEnabledNaklRForDeptor : Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 Result := dmDataModule.quGetUsersEnableNaklRForDebtor.AsBoolean;
 dmDataModule.quGetUsers.close;
end;

function TdmDataModule.ReadNameColnPrice(ColnPriceNo: integer): string;
begin
  quReadNameColnPrice.Close;
  quReadNameColnPrice.ParamByName('ColnPriceNo').AsInteger := ColnPriceNo;
  quReadNameColnPrice.Open;
  Result := quReadNameColnPriceColnPriceName.AsString;
end;

function GetNomNaklR(Buh : integer) : integer;
begin
 dmDataModule.spGetNomNaklR.Close;
 dmDataModule.spGetNomNaklR.ParamByName('@Buh').AsInteger := Buh;
 dmDataModule.spGetNomNaklR.Open;
 Result := dmDataModule.spGetNomNaklRNom.AsInteger + 1;
 dmDataModule.spGetNomNaklR.close;
end;


procedure TdmDataModule.dbDatabaseBeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 with dbDatabase do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    if Params.IndexOfName('USER NAME') <> -1 then Params.Delete(Params.IndexOfName('USER NAME'));
    if Params.IndexOfName('PASSWORD') <> -1 then Params.Delete(Params.IndexOfName('PASSWORD'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','AliasName','NS');
    Params.Add('USER NAME='+GetGL);
    Params.Add('PASSWORD='+GetGP);
    data.DataBaseName:=Ini.ReadString('Options','AliasName','NS');;
  end;
 ini.Free;
end;

function InsertHistoryDoc:Boolean;
//var  Ini:TIniFile;
begin
 {Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   Result:= (Ini.ReadInteger('Options','InsertHistoryDocPrint',1)=1);
 Ini.Free;}
 Result:=true;
 dmDataModule.quWork.Close;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select ISNULL(ValueInt,1) ValueInt from Setup where SetupName = ''InsertHistoryDocPrint''');
 dmDataModule.quWork.Open;
 if dmDataModule.quWork.RecordCount > 0 then
   if (dmDataModule.quWork.FieldByName('ValueInt').AsInteger <> 1)
    then Result:=false;
 dmDataModule.quWork.Close;
end;

function TdmDataModule.ExistOrderInNaklR(OrderNo: integer): Boolean;
begin
  quOrderInNaklR.Close;
    quOrderInNaklR.ParamByName('OrderNo').AsInteger :=OrderNo;
    quOrderInNaklR.Open;
    Result := (quOrderInNaklR.RecordCount > 0);
  quOrderInNaklR.Close;
end;

function TdmDataModule.GetArticleName(ID: integer): string;
begin
  quGetArticleName.Close;
  quGetArticleName.ParamByName('ROW_ID').AsInteger := ID;
  quGetArticleName.Open;
  if not quGetArticleName.IsEmpty
    then Result := quGetArticleNameDESCR.AsString
    else Result := '';
  quGetArticleName.Close;
end;

function TdmDataModule.GetUsersReadOnlyPlatKassa: Boolean;
begin
  quUsersKassa.Close;
  quUsersKassa.ParamByName('UserNo').AsInteger := data.UserNo;
  quUsersKassa.Open;
  if quUsersKassaEnableOnlyReadPlatKassa.IsNull then
      Result := False
      else Result := quUsersKassaEnableOnlyReadPlatKassa.AsBoolean;
  quUsersKassa.Close;
end;


procedure TdmDataModule.quPlatPKassaBeforeDelete(DataSet: TDataSet);
begin
 UpdatePlatPKassa.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                ' VALUES(14, :DocNo, :Spravka,:UserNo, 4,:TipProgram)');
 quWork.Prepare;
 quWork.ParamByName('DocNo').AsInteger := quPlatPKassaPlatNo.AsInteger;
 quWork.ParamByName('Spravka').AsString := 'Удален прочий приходный ордер |'+quPlatPKassaTipName.AsString+' | '+quPlatPKassaBuhName.AsString+
                 ' | на сумму '+quPlatPKassaSumma.AsString+' грн | <'+quPlatPKassaNamePost.AsString+ '> от '+ quPlatPKassaDatePlat.AsString;
 quWork.ParamByName('UserNo').AsInteger := data.UserNo;
 quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
 quWork.ExecSQL;

// WriteHistoryDoc(14,quPlatPKassaPlatNo.AsInteger,'Удален прочий приходный ордер |'+quPlatPKassaTipName.AsString+' | '+quPlatPKassaBuhName.AsString+
//                 ' | на сумму '+quPlatPKassaSumma.AsString+' грн | <'+quPlatPKassaNamePost.AsString+ '> от '+ quPlatPKassaDatePlat.AsString,4);

end;

procedure TdmDataModule.quPlatPKassaBeforePost(DataSet: TDataSet);
begin
 if quPlatPKassa.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(PlatNo) PlatNo from PlatPKassa');
   quWork.Open;
   quPlatPKassaPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdatePlatPKassa.Apply(ukInsert);
  end
 else
  begin
   if DatePlatP_OldValue <> quPlatPKassaDatePlat.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                       ' VALUES(14, :DocNo, :Spravka,:UserNo, 6,:TipProgram)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatPKassaPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DatePlatP_OldValue)+
                                                  ' на '+quPlatPKassaDatePlat.AsString;
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
        quWork.ExecSQL;
       end;

   if PostNoP_OldValue <> quPlatPKassaPostNo.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                       ' VALUES(14, :DocNo, :Spravka,:UserNo, 9, :TipProgram)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatPKassaPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменен партнер с <'+ PostNameP_OldValue+'> (код '+IntToStr(PostNoP_OldValue)+') '+
                                                  ' на <'+quPlatPKassaNamePost.AsString+'> (код '+quPlatPKassaPostNo.AsString+')';
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
        quWork.ExecSQL;
       end;

   UpdatePlatPKassa.Apply(ukModify);
  end;
end;

procedure TdmDataModule.quPlatPKassaNewRecord(DataSet: TDataSet);
begin
 quPlatPKassaDatePlat.AsDateTime:=GetDateFromSQL;
 quPlatPKassaArticleID.AsInteger := DefArticleIDPrih;
 quPlatPKassaFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatPKassaUserNo.AsInteger:=Data.UserNo;
end;

procedure TdmDataModule.quPlatRKassaBeforeDelete(DataSet: TDataSet);
begin
 UpdatePlatRKassa.Apply(ukDelete);

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                ' VALUES(15, :DocNo, :Spravka,:UserNo, 4,:TipProgram)');
 quWork.Prepare;
 quWork.ParamByName('DocNo').AsInteger := quPlatRKassaPlatNo.AsInteger;
 quWork.ParamByName('Spravka').AsString := 'Удален прочий расходный ордер |'+quPlatRKassaTipName.AsString+' | '+quPlatRKassaBuhName.AsString+
                 ' | на сумму '+quPlatRKassaSumma.AsString+' грн | <'+quPlatRKassaNamePost.AsString+ '> от '+ quPlatRKassaDatePlat.AsString;
 quWork.ParamByName('UserNo').AsInteger := data.UserNo;
 quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
 quWork.ExecSQL;

// WriteHistoryDoc(15,quPlatRKassaPlatNo.AsInteger,'Удален прочий расходный ордер |'+quPlatRKassaTipName.AsString+' | '+quPlatRKassaBuhName.AsString+
//                 ' | на сумму '+quPlatRKassaSumma.AsString+' грн | <'+quPlatRKassaNamePost.AsString+ '> от '+ quPlatRKassaDatePlat.AsString,4);

end;

procedure TdmDataModule.quPlatRKassaBeforePost(DataSet: TDataSet);
begin
 if quPlatRKassa.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(PlatNo) PlatNo from PlatRKassa');
   quWork.Open;
   quPlatRKassaPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdatePlatRKassa.Apply(ukInsert);
  end
 else
  begin
   if DatePlatR_OldValue <> quPlatRKassaDatePlat.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                       ' VALUES(15, :DocNo, :Spravka,:UserNo, 6,:TipProgram)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatRKassaPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DatePlatR_OldValue)+
                                                  ' на '+quPlatRKassaDatePlat.AsString;
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
        quWork.ExecSQL;
       end;

   if PostNoR_OldValue <> quPlatRKassaPostNo.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange, TipProgram) '+
                       ' VALUES(15, :DocNo, :Spravka,:UserNo, 9,:TipProgram)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatRKassaPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменен партнер с <'+ PostNameR_OldValue+'> (код '+IntToStr(PostNoR_OldValue)+') '+
                                                  ' на <'+quPlatRKassaNamePost.AsString+'> (код '+quPlatRKassaPostNo.AsString+')';
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ParamByName('TipProgram').AsInteger := data.ProgrammID;
        quWork.ExecSQL;
       end;

   UpdatePlatRKassa.Apply(ukModify);
  end;
end;

procedure TdmDataModule.quPlatRKassaNewRecord(DataSet: TDataSet);
begin
 quPlatRKassaDatePlat.AsDateTime:=GetDateFromSQL;
 quPlatRKassaArticleID.AsInteger := DefArticleIDRash;
 quPlatRKassaFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatRKassaUserNo.AsInteger:=Data.UserNo;
end;

function GetMINAddressNo(PostNo : integer) : integer;
begin
 with dmDataModule do
  begin
    quGetMINAddressPost.Close;
    quGetMINAddressPost.ParamByName('PostNo').AsInteger := PostNo;
    quGetMINAddressPost.Open;
    Result := quGetMINAddressPostAddressNo.AsInteger;
    quGetMINAddressPost.Close;
  end;
end;

procedure TdmDataModule.quDelayGroupBeforePost(DataSet: TDataSet);
begin
 if quDelayGroup.State=dsInsert then
  UpdateDelayGroup.Apply(ukInsert)
 else
  UpdateDelayGroup.Apply(ukModify);
end;

procedure TdmDataModule.quDelayGroupBeforeDelete(DataSet: TDataSet);
begin
 UpdateDelayGroup.Apply(ukDelete);
end;

function GetUserEnableEditCountNotCloseNaklR : Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 Result := dmDataModule.quGetUsersEnableEditCountNotCloseNaklR.AsBoolean;
 dmDataModule.quGetUsers.close;
end;

function GetUserEnableEditPostColnPrice : Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 Result := dmDataModule.quGetUsersEnableEditPostColnPrice.AsBoolean;
 dmDataModule.quGetUsers.close;
end;

function GetUserEnableLockOrder : Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 Result := dmDataModule.quGetUsersEnableLockOrder.AsBoolean;
 dmDataModule.quGetUsers.close;
end;

function ShowInfoDay(dDate:Tdate) :Boolean;
var i : integer;
begin
   i:=GetInfoDay(dDate);
   if i<>0 then
    begin
     if i=-1 then ShowMessage('День не открыт!')
             else ShowMessage('День закрыт!');
      Result := True; // Выход из процесса
    end
     else Result := False; // Не выход из процесса
end;

function FirstColumnExistsForOrder(OrderNaklNo: Integer): Boolean;
begin
with dmDataModule do
 begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CASE WHEN exists( '+
                  ' SELECT * FROM OrderD '+
                  ' WHERE KolToNakl > 0 and '+
                  '       NaklNo = :NaklNo'+
                  ' ) THEN 1 ELSE 0 END B ');
   quWork.Prepare;
   quWork.ParamByName('NaklNo').AsInteger:=OrderNaklNo;
   quWork.Open;
   Result := (quWork.FieldByName('B').AsInteger = 1);
   quWork.Close;
 end;
end;

function SpirtExistsForOrder(OrderNaklNo: Integer): Boolean;
begin
with dmDataModule do
 begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CASE WHEN exists( '+
                  ' SELECT * FROM OrderD, Tovar, VidTov '+
                  ' WHERE OrderD.KolToNakl > 0 and '+
                  '       OrderD.NaklNo = :NaklNo and '+
                  '       OrderD.TovarNo = Tovar.TovarNo and '+
                  '       VidTov.VidNo = Tovar.VidNo and '+
                  '       VidTov.Spirt = 1 '+
                  ' ) THEN 1 ELSE 0 END B ');
   quWork.Prepare;
   quWork.ParamByName('NaklNo').AsInteger:=OrderNaklNo;
   quWork.Open;
   Result := (quWork.FieldByName('B').AsInteger = 1);
   quWork.Close;
 end;
end;

function TobacoExistsForOrder(OrderNaklNo: Integer): Boolean;
begin
with dmDataModule do
 begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CASE WHEN exists( '+
                  ' SELECT * FROM OrderD, Tovar, VidTov '+
                  ' WHERE OrderD.KolToNakl > 0 and '+
                  '       OrderD.NaklNo = :NaklNo and '+
                  '       OrderD.TovarNo = Tovar.TovarNo and '+
                  '       VidTov.VidNo = Tovar.VidNo and '+
                  '       VidTov.IsTobaco = 1 '+
                  ' ) THEN 1 ELSE 0 END B ');
   quWork.Prepare;
   quWork.ParamByName('NaklNo').AsInteger:=OrderNaklNo;
   quWork.Open;
   Result := (quWork.FieldByName('B').AsInteger = 1);
   quWork.Close;
 end;
end;
{
function CheckAllLocksForOrder(NaklNo : integer;lShow:Boolean=True):Boolean;
var PostNo, AddressNo, SotrudNo, Buh, i, LimitDolg : integer;
    SummaOutB, SummaOut : double;
    lSum, DogovorExist, LicenseExist, LicenseIsOk,
    TobacoLicenseExist, TobacoLicenseIsOk : boolean;
    ListMessage : TStringList;
    StrMessage, Title, TStr : string;
begin
  dmDataModule.quGetOrderM.Close;
   dmDataModule.quGetOrderM.ParamByName('NaklNo').AsInteger := NaklNo;
  dmDataModule.quGetOrderM.Open;
  ListMessage := TStringList.Create;
   PostNo := dmDataModule.quGetOrderMPostNo.AsInteger;
   AddressNo := dmDataModule.quGetOrderMAddressNo.AsInteger;
   SotrudNo := dmDataModule.quGetOrderMSotrudNo.AsInteger;
   Buh := dmDataModule.quGetOrderMBuh.AsInteger;
   SummaOutB := dmDataModule.quGetOrderMSummaOutB.AsFloat;
   SummaOut := dmDataModule.quGetOrderMSummaOut.AsFloat;
   if (SummaOut = 0) and (SummaOutB > 0) then Buh := 3;

   Title := 'Заказ '+dmDataModule.quGetOrderMName.AsString+
     ' № '+ dmDataModule.quGetOrderMNom.AsString +
     ' от '+ dmDataModule.quGetOrderMDateNakl.AsString;

  ///////////// Блокировка по привязке к БТТ ////////////////
  dmDataModule.quWork.Close;
  dmDataModule.quWork.SQL.Clear;
  dmDataModule.quWork.SQL.Add('SELECT ISNULL(TradePointNo,0) TPN FROM AddressPost WHERE PostNo=:PostNo and AddressNo=:AddressNo');
  dmDataModule.quWork.ParamByName('PostNo').AsInteger:= PostNo;
  dmDataModule.quWork.ParamByName('AddressNo').AsInteger:= AddressNo;
  dmDataModule.quWork.Open;
  if ((dmDataModule.quWork.FieldByName('TPN').AsInteger = 0) and (PostNo <> dmDataModule.FirmNo)) then begin
    ListMessage.Add('Отсутствует привязка точки в базе торговых точек!' +'0');
 //   Result := false;
  end;

  dmDataModule.quWork.Close;

  ///////////////////

  dmDataModule.quGetOrderM.Close;
  Result := False;
  dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=PostNo;
  dmDataModule.quGetPost.Open;
  if dmDataModule.quGetPost.FieldByName('OKPO').AsString='' then
   begin
    ListMessage.Add('Отсутствует код ОКПО! Отпуск запрещен!'+'1');
    Result := True;
   end;
  if (dmDataModule.quGetPost.FieldByName('CodeNds').AsString='') and (Buh<>3) then
   begin
    ListMessage.Add('Отсутствует код плательщика НДС! Отпуск по банку запрещен!'+'1');
    Result := True;
   end;
  if (dmDataModule.quGetPost.FieldByName('NoSvidNDS').AsString='') and (Buh<>3) then
   begin
    ListMessage.Add('Отсутствует № свидетельства! Отпуск по банку запрещен!'+'1');
    Result := True;
   end;
 //////////   Блокировка по лимиту долга на клиента  ////////////
  LimitDolg:= dmDataModule.quGetPost.FieldByName('LimitDolg').AsInteger;
  if ( LimitDolg > 0) then begin
   dmDataModule.quGetDolgPost.Close;
   dmDataModule.quGetDolgPost.ParamByName('PostNo').AsInteger:=PostNo;
   dmDataModule.quGetDolgPost.Open;
   Tstr:='0';
   if (dmDataModule.quGetDolgPost.FieldByName('SummaDolg').AsInteger + SummaOut +SummaOutB) > LimitDolg then begin
    if (not GetUserEnabledNaklRForDeptor) then begin
     Result := True;
     Tstr:='1';
    end ;
  //   else Result:= false;
    ListMessage.Add('Превышен лимит долга по партнеру. Лимит долга ='+IntToStr(LimitDolg)+', Долг по партнеру ='+dmDataModule.quGetDolgPost.FieldByName('SummaDolg').AsString+', Сумма заказа ='+FloatToStr(SummaOut +SummaOutB)+TStr );
   end;
   dmDataModule.quGetDolgPost.Close;
  end;

 ///////////////////////
  dmDataModule.quGetPost.Close;


  StrMessage := '';

  if ((Buh = 3) or (SummaOutB > 0)) then
         if LockKASSANaklR(AddressNo, PostNo, SotrudNo, lSum, False, StrMessage) then  Result := True;
  if  StrMessage <> '' then ListMessage.Add(StrMessage);

  StrMessage := '';
  if not CheckDolg(PostNo, AddressNo, SotrudNo, lSum, False, StrMessage, NaklNo ) then Result := True;
  if  StrMessage <> '' then ListMessage.Add(StrMessage);

   ReadContractAndLicense(PostNo, AddressNo, DogovorExist, LicenseExist, LicenseIsOk,
                          TobacoLicenseExist, TobacoLicenseIsOk);
   if (Buh=2) then
    begin
      if not DogovorExist then
          if FirstColumnExistsForOrder(NaklNo) then
               begin
                 ListMessage.Add('Нет договора! Создание накладной не возможно!'+'1');
                 Result := True;
               end;
      if (not LicenseExist) then
         begin
          if SpirtExistsForOrder(NaklNo) then
               begin
                 ListMessage.Add('Нет ликеро-водочной лицензии! Создание накладной не возможно.'+'1');
                 Result := True;
               end;
         end else if (not LicenseIsOk) then
                   if SpirtExistsForOrder(NaklNo) then
                     begin
                      ListMessage.Add('Ликеро-водочная лицензии просрочена! Создание накладной не возможно!'+'1');
                      Result := True;
                     end;
      if (not TobacoLicenseExist) then
         begin
          if TobacoExistsForOrder(NaklNo) then
               begin
                ListMessage.Add('Нет табачной лицензии! Создание накладной не возможно!'+'1');
                Result := True;
               end;
         end else if (not LicenseIsOk) then
                   if TobacoExistsForOrder(NaklNo) then
                     begin
                       ListMessage.Add('Табачная лицензии просрочена! Создание накладной не возможно!'+'1');
                       Result := True;
                     end;
    end;
  if lShow then ShowListLock(ListMessage, Title)
           else
           begin
            with dmDataModule do
             begin
              if not mdLockMessages.Active then mdLockMessages.Open;
              for i := 0 to ListMessage.Count-1 do
                begin
                   mdLockMessages.Append;
                    mdLockMessagesTitle.AsString := Title;
                    mdLockMessagesMessage.AsString := Copy(ListMessage[i],1, Length(ListMessage[i])-1) ;
                   mdLockMessages.Post;
                end;
             end;

           end;

end;
}
function GetBuhName(Buh:integer):string;
begin
  with dmDataModule do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select TipName from TipNakl where TipNo=:TipNo');
     quWork.Prepare;
     quWork.ParamByName('TipNo').AsInteger := Buh;
     quWork.Open;
     Result := quWork.FieldByName('TipName').AsString;
     quWork.Close;
   end;
end;

function GetPostNo(OKPO:string):integer;
begin
 with dmDataModule do
 begin
   Result := -1;
   quGetPostNo.Close;
   quGetPostNo.ParamByName('OKPO').AsString := OKPO;
   quGetPostNo.Open;
   if quGetPostNo.RecordCount > 0 then
     begin
      Result := quGetPostNoPostNo.AsInteger;
     end;
   quGetPostNo.Close;
 end;
end;

function GetTovarNo(BarCode: string): integer;
begin
 with dmDataModule do
 begin
   Result := -1;
   quGetTovar.Close;
   quGetTovar.ParamByName('BarCode').AsString := BarCode;
   quGetTovar.Open;
   if quGetTovar.RecordCount > 0 then
     begin
      Result := quGetTovarTovarNo.AsInteger;
     end;
   quGetTovar.Close;
 end;

end;

function GetCarrierNo(): integer;
begin
 with dmDataModule do
 begin
   Result := dmDataModule.FirmNo;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''CarrierNo''');
   quWork.Open;
   if (quWork.RecordCount > 0) and (quWork.FieldByName('ValueInt').AsInteger > 0) then
     begin
      Result := quWork.FieldByName('ValueInt').AsInteger;
     end;
   quWork.Close;
 end;

end;


procedure TdmDataModule.quFinCentreBeforePost(DataSet: TDataSet);
begin
 if quFinCentre.State=dsInsert then
  begin
   quFinCentreFinCentreNo.AsInteger:=GetId('FinCentre');
   UpdateFinCentre.Apply(ukInsert);
  end
 else
  begin
   UpdateFinCentre.Apply(ukModify);
  end;
end;

procedure TdmDataModule.quFinCentreBeforeDelete(DataSet: TDataSet);
begin
 UpdateFinCentre.Apply(ukDelete);
end;


procedure TdmDataModule.quPlatPKassaAfterEdit(DataSet: TDataSet);
begin
 DatePlatP_OldValue:= quPlatPKassaDatePlat.AsDateTime;
 PostNameP_OldValue:= quPlatPKassaNamePost.AsString;
 PostNoP_OldValue  := quPlatPKassaPostNo.AsInteger;
end;

procedure TdmDataModule.quPlatRKassaAfterEdit(DataSet: TDataSet);
begin
 DatePlatR_OldValue:= quPlatRKassaDatePlat.AsDateTime;
 PostNameR_OldValue:= quPlatRKassaNamePost.AsString;
 PostNoR_OldValue  := quPlatRKassaPostNo.AsInteger;
end;


procedure TdmDataModule.quPlaceDislBeforeDelete(DataSet: TDataSet);
begin
 UpdatePlaceDisl.Apply(ukDelete);
end;

procedure TdmDataModule.quPlaceDislBeforePost(DataSet: TDataSet);
begin
 if quPlaceDisl.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlaceNo) Place from PlaceDisl');
   quWork.Open;
   quPlaceDislPlaceNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdatePlaceDisl.Apply(ukInsert);
  end
 else
  UpdatePlaceDisl.Apply(ukModify);

end;

procedure TdmDataModule.quUnitsBeforePost(DataSet: TDataSet);
begin
 if quUnits.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(UnitNo) UnitNo from Units');
   quWork.Open;
   quUnitsUnitNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateUnits.Apply(ukInsert);
  end
 else
  UpdateUnits.Apply(ukModify);

end;

procedure TdmDataModule.quUnitsBeforeDelete(DataSet: TDataSet);
begin
 UpdateUnits.Apply(ukDelete);
end;

procedure TdmDataModule.quKlassEdIzmBeforeDelete(DataSet: TDataSet);
begin
 UpdateKlassEdIzm.Apply(ukDelete);

end;

procedure TdmDataModule.quKlassEdIzmBeforePost(DataSet: TDataSet);
begin
 if quKlassEdIzm.State = dsInsert then
  begin
   UpdateKlassEdIzm.Apply(ukInsert);
  end
 else
  UpdateKlassEdIzm.Apply(ukModify);

end;

function CheckAllLocksForOrderNew(NaklNo, PostNo, AddressNo,Regim: integer;lShow:Boolean;var Info:TRInfoAddressPost; Var ExistsBlock: boolean  ):Boolean;
var
 ListMessage : TStringList;
 Title: string;
 i:integer;
begin
 try
 with dmDataModule do
  begin
   Info.DogovorExist:=true;
   Info.LicenseExist:=true;
   Info.LicenseIsOk:=true;
   Info.TobacoLicenseExist:=true;
   Info.TobacoLicenseIsOk:=true;

   if NaklNo <> -1 then
    begin
     quGetOrderM.Close;
     quGetOrderM.ParamByName('NaklNo').AsInteger := NaklNo;
     quGetOrderM.Open;
     Title := 'Заказ '+dmDataModule.quGetOrderMName.AsString+
              ' № '+ dmDataModule.quGetOrderMNom.AsString +
              ' от '+ dmDataModule.quGetOrderMDateNakl.AsString;
    end
   else
    Title := 'Блоки по накладной';


   ListMessage := TStringList.Create;

   Result:=false;
   ExistsBlock:= false;
   spLockCreateNaklR.Close;
   spLockCreateNaklR.ParamByName('@NaklNo').AsInteger:= NaklNo;
   spLockCreateNaklR.ParamByName('@PostNo').AsInteger:= PostNo;
   spLockCreateNaklR.ParamByName('@AddressNo').AsInteger:= AddressNo;
   spLockCreateNaklR.ParamByName('@CountD').AsInteger:= dmDataModule.CountD;
   spLockCreateNaklR.ParamByName('@CountSD').AsInteger:= dmDataModule.CountSD;
   spLockCreateNaklR.ParamByName('@Regim').AsInteger:= Regim;
   spLockCreateNaklR.ParamByName('@UserEnabledNaklRForDeptor').AsBoolean:= Data.EnableNaklRForDebtor;
   spLockCreateNaklR.Open;
   if spLockCreateNaklR.RecordCount > 0 then
     ExistsBlock:= true;
   spLockCreateNaklR.First;
   while not spLockCreateNaklR.Eof do
    begin
     if (spLockCreateNaklRIsLock.AsInteger = 1) then
      Result:=true;
     ListMessage.Add(spLockCreateNaklRTextMessage.AsString+spLockCreateNaklRIsLock.AsString);

     case spLockCreateNaklRTipLock.AsInteger of
      3: Info.DogovorExist:=false;
      4: Info.LicenseExist:=false;
      5: Info.TobacoLicenseExist:=false;
      6: Info.LicenseIsOk:=false;
      7: Info.TobacoLicenseIsOk:=false;
     end;
     spLockCreateNaklR.Next;
    end;

  if lShow then ShowListLock(ListMessage, Title)
           else
           begin
            with dmDataModule do
             begin
              if not mdLockMessages.Active then mdLockMessages.Open;
              for i := 0 to ListMessage.Count-1 do
                begin
                   mdLockMessages.Append;
                    mdLockMessagesTitle.AsString := Title;
                    mdLockMessagesMessage.AsString := Copy(ListMessage[i],1, Length(ListMessage[i])-1) ;
                   mdLockMessages.Post;
                end;
             end;
           end;

  end;
 finally
 dmDataModule.quGetOrderM.Close;
 dmDataModule.spLockCreateNaklR.Close;
 end;
end;

function InitFiscalReg_Maria():integer;
var
 PortName,cashierName,rroPassword,OleObjectName: string;
 showStatusDialogs: integer;
 Ini:TIniFile;
 ClassID: TCLSID;
 Rez : HRESULT;

begin
 try
 Result:=0; // Результат: 1 - успіх, 0 - помилка
 OleObjectName:= 'M304Manager.Application';

  Rez := CLSIDFromProgID(PWideChar(WideString(OleObjectName)), ClassID);
  if Rez <> S_OK then  // Объект не найден
   begin
    ShowMessage(OleObjectName+' не установлен.');
    exit;
   end;

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 PortName:=Ini.ReadString('CashRegister','Port','COM2');
 cashierName:= '1';
 rroPassword:= '1111111111';
 showStatusDialogs:= 0;

 if VarIsEmpty(dmDataModule.FP) then
   dmDataModule.FP:=CreateOleObject(OleObjectName);

 dmDataModule.FP.ShowErrorMessages:=1 ;
 // dmDataModule.FP.Init(PortName,'1','1111111111',0,Application.Title);
  Result:=dmDataModule.FP.Init(PortName,cashierName,rroPassword,showStatusDialogs);

 //  ShowMessage(IntToStr(Result));
 //  ShowMessage(PortName) ;
 finally
 Ini.Free;
 end;
end;

end.
