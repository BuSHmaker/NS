unit StoreChekForContract0;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGridEh, ActnList, ExtCtrls, ComCtrls, ImgList,
  ToolWin, StdCtrls, Buttons, Menus, DBGrids, RXDBCtrl, frxClass, 
  frxDBSet, RxQuery ;
const
  PathForPictures = '\\XEON\ISL\Коллекция картинок\';
  CountColumnsInGroup = 4;
  FirstColumn = 7;
type

  TRetColnName=record
   CompanyNo   :SmallInt;
   CompanyName :string;
   TipNo            :SmallInt;
   TipName          :string;
end;
  TfmStroreCheckForContract = class(TForm)
    spStoreCheckForContract: TStoredProc;
    dsStoreCheckForContract: TDataSource;
    ActionList: TActionList;
    aExit: TAction;
    PopupMenu: TPopupMenu;
    N1: TMenuItem;
    DBGridEh: TDBGridEh;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    aPrint: TAction;
    N2: TMenuItem;
    N3: TMenuItem;
    ilPhoto: TImageList;
    guPhotosFileName: TQuery;
    frxDBStoreCheckForContract: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    spStoreCheckForContractCompanyNo: TSmallintField;
    spStoreCheckForContractCompanyName: TStringField;
    spStoreCheckForContractPhotoExist: TBooleanField;
    spStoreCheckForContractCP: TBCDField;
    spStoreCheckForContractCF: TBCDField;
    spStoreCheckForContractSP: TBCDField;
    spStoreCheckForContractSF: TBCDField;
    acNakl: TAction;
    acNakl1: TMenuItem;
    spStoreCheckForContractOplata: TBCDField;
    spStoreCheckForContractPostNo: TSmallintField;
    spStoreCheckForContractAddressNo: TSmallintField;
    spStoreCheckForContractITOG: TBCDField;
    spStoreCheckForContractSummaConst: TBCDField;
    spStoreCheckForContractSummaOplat: TBCDField;
    spStoreCheckForContractSummaOplatV: TBCDField;
    spStoreCheckForContractBonusOnOplat: TBCDField;
    spStoreCheckForContractPercentOplat: TBCDField;
    frxReport1: TfrxReport;
    procedure aExitExecute(Sender: TObject);
    procedure aPhotoExecute(Sender: TObject);
    procedure aPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acNaklExecute(Sender: TObject);
  private
    { Private declarations }
  public
    Path : string;
    Coln,PostNo,AddrNo : integer;
    DateBegin, DateEnd : TDateTime;
    arGroupValue : array of Real;
    CountColGroup:integer;
    { Public declarations }
  end;

var
  fmStroreCheckForContract: TfmStroreCheckForContract;
  procedure StoreCheckForContract(ContractNo:integer;dDateBegin,dDateEnd:TDateTime);
implementation

uses GetDate0, SelectCompany0, data, PictureView, Contracts0,SelectSotrud0,SelectGroupSotrud0,
  EditNaklForContract0;

{$R *.DFM}
procedure StoreCheckForContract(ContractNo:integer;dDateBegin,dDateEnd:TDateTime);
var
 Period:TPeriodDate;

begin
  Period:=ZapDate(4);   // Надо убрать со временем
 if Period[1]=0 then exit;
 fmStroreCheckForContract:=TfmStroreCheckForContract.Create(Application);
 try
 with fmStroreCheckForContract do
  begin
   DateBegin := Period[1];//dDateBegin;
   DateEnd   := Period[2];//dDateEnd;
   spStoreCheckForContract.ParamByName('@DateBegin').AsDate:=DateBegin;
   spStoreCheckForContract.ParamByName('@DateEnd').AsDate:=DateEnd;
   spStoreCheckForContract.ParamByName('@ContractNo').AsInteger:=ContractNo;
   spStoreCheckForContract.Open;
   fmStroreCheckForContract.Caption := fmStroreCheckForContract.Caption+ ' № '+
   dmDataModule.quContractsNomContract.AsString+ ' от  ' + dmDataModule.quContractsDateContract.AsString+
   ' ('+dmDataModule.quContractsName.AsString + ') за период с '+DateToStr(DateBegin)+ ' по '+DateToStr(DateEnd);
   fmStroreCheckForContract.ShowModal;
  end;
 finally
 fmStroreCheckForContract.Free;
 end;
end;

procedure TfmStroreCheckForContract.aExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmStroreCheckForContract.aPhotoExecute(Sender: TObject);
var AddressNo,PostNo : integer;
begin
 with  dsStoreCheckForContract.DataSet do
  if FieldByName('PhotoExist').asBoolean then
  begin
   Screen.Cursor := crHourGlass;
   AddressNo := FieldByName('AddressNo').asInteger;
   PostNo := FieldByName('PostNo').asInteger;
   fmStroreCheckForContract.AddrNo := AddressNo;
   fmStroreCheckForContract.PostNo := PostNo;
   Screen.Cursor := crDefault;
   PictureView1;
  end;
end;

procedure TfmStroreCheckForContract.aPrintExecute(Sender: TObject);
begin
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'StoreCheckForContract0.fr3');
   frxReport1.ShowReport;
end;

procedure TfmStroreCheckForContract.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then  ParValue:=Caption;
end;

procedure TfmStroreCheckForContract.acNaklExecute(Sender: TObject);
begin
  EditNaklForContract(dmDataModule.quContractsPostNo.AsInteger,DateBegin,DateEnd);
end;

end.
