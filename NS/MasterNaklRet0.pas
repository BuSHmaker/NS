unit MasterNaklRet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Grids, DBGrids, RXDBCtrl, Mask,
  ToolEdit, ComCtrls, ExtCtrls, RxMemDS, ActnList, DBCtrls, CurrEdit,
  Buttons, Menus;

type
  TfmMasterNaklRet = class(TForm)
    Panel1: TPanel;
    PageControl1: TPageControl;
    tsPost: TTabSheet;
    edNamePost: TComboEdit;
    cbTipNakl: TComboBox;
    cbSklads: TComboBox;
    tsTovar: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    bbPrev: TButton;
    bbNext: TButton;
    btReady: TButton;
    bbCancel: TButton;
    quTovarInRashod: TQuery;
    dsTovar: TDataSource;
    edAddress: TEdit;
    quTovarInRashodTovarNo: TSmallintField;
    quTovarInRashodNameTovar: TStringField;
    mdTovar: TRxMemoryData;
    mdTovarTovarNo: TSmallintField;
    mdTovarNameTovar: TStringField;
    mdTovarKolRet: TCurrencyField;
    ActionList1: TActionList;
    acEditTovar: TAction;
    mdRashodRet: TRxMemoryData;
    mdRashodRetTovarNo: TSmallintField;
    mdRashodRetKol: TCurrencyField;
    mdRashodRetPriceOut: TCurrencyField;
    mdRashodRetPartyNo: TStringField;
    mdRashodRetRashod_NaklNo: TIntegerField;
    mdRashodRetRashod_RasNo: TIntegerField;
    tsNaklRet: TTabSheet;
    dsRashodRet: TDataSource;
    Panel2: TPanel;
    mdRashodRetNameTovar: TStringField;
    deNom: TDBEdit;
    deDateNakl: TDBEdit;
    deNamePost: TDBEdit;
    quNaklRRet: TQuery;
    quNaklRRetNaklNo: TIntegerField;
    quNaklRRetNom: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetPostNo: TSmallintField;
    quNaklRRetAddressNo: TSmallintField;
    quNaklRRetBuh: TSmallintField;
    quNaklRRetSkladNo: TSmallintField;
    quNaklRRetName: TStringField;
    dsNaklRRet: TDataSource;
    UpdateNaklRRet: TUpdateSQL;
    lcBuhName: TDBLookupComboBox;
    lcSkladName: TDBLookupComboBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    quNaklRRetSkladName: TStringField;
    quNaklRRetBuhName: TStringField;
    tsCloseRet: TTabSheet;
    quRashodRet: TQuery;
    UpdateRashodRet: TUpdateSQL;
    quRashodRetNaklNo: TIntegerField;
    quRashodRetRasNo: TSmallintField;
    quRashodRetTovarNo: TSmallintField;
    quRashodRetKol: TBCDField;
    quRashodRetPartyNo: TStringField;
    quRashodRetRashod_NaklNo: TIntegerField;
    quRashodRetRashod_RasNo: TSmallintField;
    quNaklRWithDolg: TQuery;
    quNaklRWithDolgNaklNo: TIntegerField;
    quNaklRWithDolgDateNakl: TDateTimeField;
    quNaklRWithDolgNom: TIntegerField;
    quNaklRWithDolgSumma: TBCDField;
    quNaklRWithDolgSummaDolg: TBCDField;
    quNaklRWithDolgAddress: TStringField;
    RxDBGrid2: TRxDBGrid;
    dsNaklRWithDolg: TDataSource;
    Panel3: TPanel;
    Label10: TLabel;
    ceSumma: TCurrencyEdit;
    quWork: TQuery;
    UpdateSQL1: TUpdateSQL;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    acNext: TAction;
    acPrev: TAction;
    acOK: TAction;
    acChangePostOrTip: TAction;
    PageControl2: TPageControl;
    tsNaklRRetTovar: TTabSheet;
    DBGridNaklRRetTovar: TDBGrid;
    tsNaklRRetTara: TTabSheet;
    mdRashodRetTara: TRxMemoryData;
    dsRashodRetTara: TDataSource;
    RxDBGrid3: TRxDBGrid;
    mdRashodRetTaraTaraNo: TSmallintField;
    mdRashodRetTaraKol: TBCDField;
    mdRashodRetTaraPrice: TBCDField;
    mdRashodRetTaraNameTara: TStringField;
    mdRashodRetTaraTipTara: TSmallintField;
    mdRashodRetTaraNameTipTara: TStringField;
    quRashodTaraRet: TQuery;
    UpdateRashodTaraRet: TUpdateSQL;
    quRashodTaraRetNaklNo: TIntegerField;
    quRashodTaraRetRasNo: TSmallintField;
    quRashodTaraRetTaraNo: TSmallintField;
    quRashodTaraRetPrice: TBCDField;
    quRashodTaraRetTipTara: TSmallintField;
    quRashodTaraRetKol: TBCDField;
    cbSkladsTara: TComboBox;
    Label11: TLabel;
    quNaklRRetSkladNoTara: TSmallintField;
    quNaklRRetUserNo: TSmallintField;
    spGetNomNaklRRet: TStoredProc;
    spGetNomNaklRRetNom: TStringField;
    quNaklRPrintCorr: TQuery;
    quNaklRPrintCorrNaklNo: TIntegerField;
    quNaklRPrintCorrNom: TIntegerField;
    quNaklRPrintCorrDateNakl: TDateTimeField;
    dsNaklRPrintCorr: TDataSource;
    tsPrintCorr: TTabSheet;
    ScrollBox1: TScrollBox;
    acPrintRetNakl: TAction;
    quRashodRetPriceOut: TBCDField;
    quNaklRToNaklRRet: TQuery;
    quNaklRToNaklRRetNaklR_NaklNo: TIntegerField;
    quNaklRToNaklRRetNaklRRet_NaklNo: TIntegerField;
    quNaklRToNaklRRetSumma: TBCDField;
    UpdateNaklRToNaklRRet: TUpdateSQL;
    quNaklRToNaklRRetDateClose: TDateTimeField;
    quNaklRToNaklRRetUserNo: TSmallintField;
    quNaklRWithDolgSotrudName: TStringField;
    Label12: TLabel;
    Label13: TLabel;
    edSummaOut: TCurrencyEdit;
    edSummaTara: TCurrencyEdit;
    quTovarInRashodCompanyName: TStringField;
    mdTovarCompanyName: TStringField;
    quRashodTaraRetRashodTara_NaklNo: TIntegerField;
    quRashodTaraRetRashodTara_RasNo: TSmallintField;
    mdRashodRetTaraRashodTara_NaklNo: TIntegerField;
    mdRashodRetTaraRashodTara_RasNo: TSmallintField;
    quRashodRetTipNDS: TSmallintField;
    quRashodTaraRetTipNDS: TSmallintField;
    mdRashodRetTipNDS: TSmallintField;
    mdRashodRetTaraTipNDS: TSmallintField;
    procedure bbCancelClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure edNamePostButtonClick(Sender: TObject);
    procedure tsTovarShow(Sender: TObject);
    procedure acEditTovarExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tsNaklRetShow(Sender: TObject);
    procedure cbSkladsChange(Sender: TObject);
    procedure tsNaklRetHide(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure tsCloseRetShow(Sender: TObject);
    procedure tsCloseRetHide(Sender: TObject);
    procedure ceSummaMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acNextExecute(Sender: TObject);
    procedure acPrevExecute(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
    procedure acChangePostOrTipExecute(Sender: TObject);
    procedure cbTipNaklChange(Sender: TObject);
    procedure cbSkladsTaraChange(Sender: TObject);
    procedure quNaklRRetNewRecord(DataSet: TDataSet);
    procedure edNamePostEnter(Sender: TObject);
    procedure tsPrintCorrShow(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure acPrintRetNaklExecute(Sender: TObject);
    procedure quNaklRToNaklRRetNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
    pPostNo,pAddressNo,pSkladNo,pSkladNoTara:SmallInt;
    pNaklRRetNaklNo:integer;
    pSummaNaklRet:Currency;
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmMasterNaklRet: TfmMasterNaklRet;
  procedure MasterNaklRet;
implementation

uses data, ObjectForRet, PostForRashod0, EditMasterNaklRetRashod0,
  qrRetNaklNds_Ras0, PrintNakl2;

{$R *.dfm}
procedure MasterNaklRet;
var
 i:integer;
begin
 fmMasterNaklRet:=TfmMasterNaklRet.Create(Application);
 try
 with fmMasterNaklRet do
  begin
   for i:=0 to PageControl1.PageCount-1 do
    begin
     PageControl1.Pages[i].TabVisible:=False;
    end;
   PageControl1.ActivePage:=tsPost;

   cbTipNakl.Items.Clear;
   dmDataModule.quTipNakl.Open;
   dmDataModule.quTipNakl.First;
   while not dmDataModule.quTipNakl.Eof do
    begin
     cbTipNakl.Items.Add(dmDataModule.quTipNaklTipName.AsString);
     dmDataModule.quTipNakl.Next;
    end;
   dmDataModule.quTipNakl.Close;
   cbTipNakl.ItemIndex:=1;

   //склад
   dmDataModule.quSklads.Open;
   dmDataModule.quSklads.First;
   cbSklads.Items.Clear;
   while not dmDataModule.quSklads.Eof do
    begin
     if dmDataModule.quSkladsSkladNo.AsInteger>0 then
      begin
       cbSklads.Items.AddObject(dmDataModule.quSkladsSkladName.AsString,TRetSklad.Create(dmDataModule.quSkladsSkladNo.AsInteger,dmDataModule.quSkladsSkladName.AsString));
      end;
     dmDataModule.quSklads.Next;
    end;
   dmDataModule.quSklads.Close;
   cbSklads.ItemIndex:=0;
   cbSkladsChange(nil);
   //Тарный склад
   dmDataModule.quSkladsTara.Open;
   dmDataModule.quSkladsTara.First;
   cbSkladsTara.Items.Clear;
   while not dmDataModule.quSkladsTara.Eof do
    begin
     cbSkladsTara.Items.AddObject(dmDataModule.quSkladsTaraNameOtdel.AsString,TRetSklad.Create(dmDataModule.quSkladsTaraOtdelNo.AsInteger,dmDataModule.quSkladsTaraNameOtdel.AsString));
     dmDataModule.quSkladsTara.Next;
    end;
   dmDataModule.quSkladsTara.Close;
   cbSkladsTara.ItemIndex:=0;
   cbSkladsTaraChange(nil);
   //
   fmMasterNaklRet.ActiveControl:=fmMasterNaklRet.edNamePost;
   fmMasterNaklRet.ShowModal;
  end;
 finally
 fmMasterNaklRet.mdRashodRet.Close;
 fmMasterNaklRet.Free;
 end;
end;

procedure TfmMasterNaklRet.bbCancelClick(Sender: TObject);
begin
 fmMasterNaklRet.Close;
end;

procedure TfmMasterNaklRet.acPrevExecute(Sender: TObject);
begin
 PageControl1.SelectNextPage(False,False);
end;

procedure TfmMasterNaklRet.acNextExecute(Sender: TObject);
begin
 PageControl1.SelectNextPage(True,False);
end;

procedure TfmMasterNaklRet.acOKExecute(Sender: TObject);
begin
 if PageControl1.ActivePage=tsNaklRet then
  begin
   if GetInfoDay(quNaklRRetDateNakl.AsDateTime)<>0 then
    begin
     ShowMessage('День закрыт');
     exit;
    end;

   quNaklRRetNaklNo.AsInteger:=dmDataModule.GetID('NaklRRet');
   quRashodRet.Open;
   mdRashodRet.First;
   while not mdRashodRet.Eof do
    begin
     quRashodRet.Append;
     quRashodRetNaklNo.AsInteger:=quNaklRRetNaklNo.AsInteger;
     quRashodRetRasNo.AsInteger:=mdRashodRet.RecNo;
     quRashodRetTovarNo.AsInteger:=mdRashodRetTovarNo.AsInteger;
     quRashodRetKol.AsCurrency:=mdRashodRetKol.AsCurrency;
     quRashodRetPriceOut.AsCurrency:=mdRashodRetPriceOut.AsCurrency;
     quRashodRetPartyNo.AsString:=mdRashodRetPartyNo.AsString;
     quRashodRetRashod_NaklNo.AsInteger:=mdRashodRetRashod_NaklNo.AsInteger;
     quRashodRetRashod_RasNo.AsInteger:=mdRashodRetRashod_RasNo.AsInteger;
{+TipNDS}  quRashodRetTipNDS.AsInteger:=mdRashodRetTipNDS.AsInteger;
     quRashodRet.Post;
     mdRashodRet.Next;
    end;

   quRashodTaraRet.Open;
   mdRashodRetTara.First;
   while not mdRashodRetTara.Eof do
    begin
     quRashodTaraRet.Append;
     quRashodTaraRetNaklNo.AsInteger:=quNaklRRetNaklNo.AsInteger;
     quRashodTaraRetRasNo.AsInteger:=mdRashodRetTara.RecNo;
     quRashodTaraRetTaraNo.AsInteger:=mdRashodRetTaraTaraNo.AsInteger;
     quRashodTaraRetKol.AsCurrency:=mdRashodRetTaraKol.AsCurrency;
     quRashodTaraRetPrice.AsCurrency:=mdRashodRetTaraPrice.AsCurrency;
     quRashodTaraRetTipTara.AsInteger:=mdRashodRetTaraTipTara.AsInteger;
     quRashodTaraRetRashodTara_NaklNo.AsInteger:=mdRashodRetTaraRashodTara_NaklNo.AsInteger;
     quRashodTaraRetRashodTara_RasNo.AsInteger:=mdRashodRetTaraRashodTara_RasNo.AsInteger;
{+TipNDS}     quRashodTaraRetTipNDS.AsInteger:=mdRashodRetTaraTipNDS.AsInteger;
     quRashodTaraRet.Post;
     mdRashodRetTara.Next;
    end;

   dmDataModule.dbDatabase.ApplyUpdates([quNaklRRet,quRashodRet,quRashodTaraRet]);
//   dmDataModule.dbDatabase.ApplyUpdates([quNaklRRet]);
//   dmDataModule.dbDatabase.ApplyUpdates([quRashodRet]);
//   dmDataModule.dbDatabase.ApplyUpdates([quRashodTaraRet]);

   pNaklRRetNaklNo:=quNaklRRetNaklNo.AsInteger;
   quRashodRet.Close;
   quNaklRRet.Close;
   mdRashodRet.Close;
   mdTovar.Close;
   mdRashodRetTara.Close;
   PageControl1.ActivePage:=tsPrintCorr;
  end
 else
  if PageControl1.ActivePage=tsCloseRet then
   begin
    fmMasterNaklRet.Close;
    dmDataModule.dbDatabase.ApplyUpdates([quNaklRToNaklRRet]);
   end;
end;


procedure TfmMasterNaklRet.edNamePostButtonClick(Sender: TObject);
var
 RPost:TRetPostForRashod;
begin
 RPost:=PostForRashod(0);
 if RPost.PostNo<>0 then
  begin
   edNamePost.Text:=RPost.NamePost;
   edAddress.Text:=RPost.Address;
   pPostNo:=RPost.PostNo;
   pAddressNo:=RPost.AddressNo;
   acChangePostOrTip.Execute;
  end;
end;

procedure TfmMasterNaklRet.cbSkladsChange(Sender: TObject);
begin
 pSkladNo:=TRetSklad(cbSklads.Items.Objects[cbSklads.ItemIndex]).SkladNo;
end;

procedure TfmMasterNaklRet.cbSkladsTaraChange(Sender: TObject);
begin
 pSkladNoTara:=TRetSklad(cbSkladsTara.Items.Objects[cbSkladsTara.ItemIndex]).SkladNo;
end;

procedure TfmMasterNaklRet.acChangePostOrTipExecute(Sender: TObject);
begin
 mdTovar.Close;
 quTovarInRashod.Close;
 quTovarInRashod.ParamByName('PostNo').AsInteger:=pPostNo;
 //quTovarInRashod.ParamByName('AddressNo').AsInteger:=pAddressNo;
 quTovarInRashod.ParamByName('Buh').AsInteger:=cbTipNakl.ItemIndex+1;
 quTovarInRashod.Open;
 mdTovar.Open;
 mdTovar.LoadFromDataSet(quTovarInRashod,0,lmAppend);
 mdTovar.SortOnFields('NameTovar');
 quTovarInRashod.Close;
 mdRashodRet.Close;
 mdRashodRet.Open;
end;

procedure TfmMasterNaklRet.cbTipNaklChange(Sender: TObject);
begin
 acChangePostOrTip.Execute;
end;

procedure TfmMasterNaklRet.tsTovarShow(Sender: TObject);
begin
 RxDBGrid1.Col:=3;
 RxDBGrid1.SetFocus;
end;

procedure TfmMasterNaklRet.tsNaklRetShow(Sender: TObject);
var
 SummaOut,SummaTara:Currency;
begin
 quNaklRRet.Open;
 quNaklRRet.Append;
 quNaklRRetDateNakl.AsDateTime:=Date();
 quNaklRRetPostNo.AsInteger:=pPostNo;
 quNaklRRetAddressNo.AsInteger:=pAddressNo;
 quNaklRRetSkladNo.AsInteger:=pSkladNo;
 quNaklRRetSkladNoTara.AsInteger:=pSkladNoTara;
 quNaklRRetBuh.AsInteger:=cbTipNakl.ItemIndex+1;
 quNaklRRetName.AsString:=edNamePost.Text;
 mdRashodRetTara.Close;
 mdRashodRetTara.Open;
 {расчет и добавление тары}
 mdRashodRet.First;
 while not mdRashodRet.Eof do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select RashodTara.NaklNo,RashodTara.RasNo,RashodTara.TipTara,RashodTara.TaraNo,Tara.NameTara,RashodTara.Price, Tara.TipNDS '+
                  'from TaraToTovar,RashodTara,Tara '+
                  'where RashodTara.NaklNo=:NaklNo and '+
                  '      TaraToTovar.TovarNo=:TovarNo and '+
                  '      RashodTara.TaraNo=TaraToTovar.TaraNo and '+
                  '      Tara.TipTaraNo=1 and '+
                  '      TaraToTovar.TaraNo=Tara.TaraNo');
   quWork.ParamByName('NaklNo').AsInteger:=mdRashodRetRashod_NaklNo.AsInteger;
   quWork.ParamByName('TovarNo').AsInteger:=mdRashodRetTovarNo.AsInteger;
   quWork.Open;
   if not quWork.IsEmpty then
    begin
     mdRashodRetTara.Append;
     mdRashodRetTaraNameTara.AsString:=quWork.FieldByName('NameTara').AsString;
     mdRashodRetTaraKol.AsCurrency:=mdRashodRetKol.AsCurrency;
     mdRashodRetTaraTaraNo.AsCurrency:=quWork.FieldByName('TaraNo').AsInteger;
     mdRashodRetTaraTipTara.AsInteger:=quWork.FieldByName('TipTara').AsInteger;
     mdRashodRetTaraPrice.AsCurrency:=quWork.FieldByName('Price').AsCurrency;
     mdRashodRetTaraRashodTara_NaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger;
     mdRashodRetTaraRashodTara_RasNo.AsInteger:=quWork.FieldByName('RasNo').AsInteger;
{+TipNDS}     mdRashodRetTaraTipNDS.AsInteger:=quWork.FieldByName('TipNDS').AsInteger;
     mdRashodRetTara.Post;
    end;
   quWork.Close;
   if mdRashodRetKol.AsCurrency=0 then
    begin
     mdRashodRet.Delete;
    end
   else
    begin
     mdRashodRet.Next;
    end;
  end;
 mdRashodRet.First;
 SummaOut:=0;SummaTara:=0;
 while not mdRashodRet.Eof do
  begin
   SummaOut:=SummaOut+mdRashodRetKol.AsCurrency*mdRashodRetPriceOut.AsCurrency;
   mdRashodRet.Next;
  end;
 mdRashodRet.First;

 mdRashodRetTara.First;
 while not mdRashodRetTara.Eof do
  begin
   SummaOut:=SummaOut+mdRashodRetTaraKol.AsCurrency*mdRashodRetTaraPrice.AsCurrency;
   SummaTara:=SummaTara+mdRashodRetTaraKol.AsCurrency*mdRashodRetTaraPrice.AsCurrency;
   mdRashodRetTara.Next;
  end;
 mdRashodRetTara.First;
 edSummaOut.Value:=SummaOut;
 edSummaTara.Value:=SummaTara;
end;

procedure TfmMasterNaklRet.tsNaklRetHide(Sender: TObject);
begin
 quNaklRRet.Close;
end;

procedure TfmMasterNaklRet.tsCloseRetShow(Sender: TObject);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT SummaDolg FROM NaklRRet WHERE NaklNo=:NaklNo');
 quWork.ParamByName('NaklNo').AsInteger:=pNaklRRetNaklNo;
 quWork.Open;
 pSummaNaklRet:=quWork.FieldByName('SummaDolg').AsCurrency;
 ceSumma.Value:=pSummaNaklRet;
 quWork.Close;
 quNaklRWithDolg.ParamByName('PostNo').AsInteger:=pPostNo;
 quNaklRWithDolg.ParamByName('Buh').AsInteger:=cbTipNakl.ItemIndex+1;
 quNaklRWithDolg.Open;
 quNaklRToNaklRRet.Open;
end;

procedure TfmMasterNaklRet.tsCloseRetHide(Sender: TObject);
begin
 quNaklRWithDolg.Close;
 quNaklRToNaklRRet.Close;
end;


procedure TfmMasterNaklRet.acEditTovarExecute(Sender: TObject);
begin
 fmEditMasterNaklRetRashod:=TfmEditMasterNaklRetRashod.Create(Application);
 try
 fmEditMasterNaklRetRashod.Caption:=mdTovarNameTovar.AsString;
 with fmEditMasterNaklRetRashod do
  begin
   mdRashod.Open;
   quRashod.ParamByName('PostNo').AsInteger:=pPostNo;
   quRashod.ParamByName('Buh').AsInteger:=cbTipNakl.ItemIndex+1;
   quRashod.ParamByName('TovarNo').AsInteger:=mdTovarTovarNo.AsInteger;
   quRashod.Open;
   mdRashod.LoadFromDataSet(quRashod,0,lmAppend);
   mdRashod.SortOnFields('DateNakl',True,True);
   quRashod.Close;

   mdRashodRet.First;
   while not mdRashodRet.Eof do
    begin
     if mdRashod.Locate('NaklNo;RasNo',VarArrayOf([mdRashodRetRashod_NaklNo.AsInteger,mdRashodRetRashod_RasNo.AsInteger]),[]) then
      begin
       mdRashod.Edit;
       mdRashodKolRet.AsCurrency:=mdRashodRetKol.AsCurrency;
       mdRashod.Post;
      end;
     mdRashodRet.Next;
    end;
   mdRashod.First;

   if fmEditMasterNaklRetRashod.ShowModal=mrOk then
    begin
     fmEditMasterNaklRetRashod.mdRashod.First;
     mdTovar.Edit;
     while not fmEditMasterNaklRetRashod.mdRashod.Eof do
      begin
       //mdTovarKolRet.AsCurrency:=mdTovarKolRet.AsCurrency+fmEditMasterNaklRetRashod.quRashodKolRet.AsCurrency;
       if mdRashodRet.Locate('Rashod_NaklNo;Rashod_RasNo',VarArrayOf([fmEditMasterNaklRetRashod.mdRashodNaklNo.AsInteger,fmEditMasterNaklRetRashod.mdRashodRasNo.AsInteger]),[]) then
        begin
         mdRashodRet.Edit;
         mdRashodRetKol.AsCurrency:=fmEditMasterNaklRetRashod.mdRashodKolRet.AsCurrency;
         mdRashodRet.Post;
        end
       else
        begin
         if fmEditMasterNaklRetRashod.mdRashodKolRet.AsCurrency>0 then
          begin
           mdRashodRet.Append;
           mdRashodRetNameTovar.AsString:=mdTovarNameTovar.AsString;
           mdRashodRetTovarNo.AsInteger:=fmEditMasterNaklRetRashod.mdRashodTovarNo.AsInteger;
           mdRashodRetKol.AsCurrency:=fmEditMasterNaklRetRashod.mdRashodKolRet.AsCurrency;
           mdRashodRetPartyNo.AsString:=fmEditMasterNaklRetRashod.mdRashodPartyNo.AsString;
           mdRashodRetPriceOut.AsCurrency:=fmEditMasterNaklRetRashod.mdRashodPriceOut.AsCurrency;
           mdRashodRetRashod_NaklNo.AsInteger:=fmEditMasterNaklRetRashod.mdRashodNaklNo.AsInteger;
           mdRashodRetRashod_RasNo.AsInteger:=fmEditMasterNaklRetRashod.mdRashodRasNo.AsInteger;
{+TipNDS}        mdRashodRetTipNDS.AsInteger:=fmEditMasterNaklRetRashod.mdRashodTipNDS.AsInteger;
           mdRashodRet.Post;
          end;
        end;
       fmEditMasterNaklRetRashod.mdRashod.Next;
      end;

     mdTovarKolRet.AsCurrency:=0;
     mdRashodRet.First;
     while (not mdRashodRet.Eof) do
      begin
       if mdRashodRetTovarNo.AsInteger=mdTovarTovarNo.AsInteger then
        mdTovarKolRet.AsCurrency:=mdTovarKolRet.AsCurrency+mdRashodRetKol.AsCurrency;
       mdRashodRet.Next;
      end;
     mdTovar.Post;
    end;
   mdRashod.Close;
  end;
 finally
 fmEditMasterNaklRetRashod.Free;
 end;
end;

procedure TfmMasterNaklRet.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             acEditTovar.Execute;
             SearchString:='';
            end;

  VK_UP,VK_DOWN:begin
                 SearchString:='';
                end;
 end;
end;




procedure TfmMasterNaklRet.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end;

end;


procedure TfmMasterNaklRet.ceSummaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 if ssLeft in Shift then
  ceSumma.BeginDrag(True);
end;

procedure TfmMasterNaklRet.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;
begin
 Accept:=(Source=ceSumma);
 if Source=ceSumma then
  begin
   fmMasterNaklRet.ActiveControl:=RxDBGrid2;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   RxDBGrid2.SelectedRows.CurrentRowSelected:=True;
   if ARow>=0 then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
     RxDBGrid2.Col:=5;
    end;
  end;

end;

procedure TfmMasterNaklRet.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quNaklRWithDolg.Edit;
 quNaklRToNaklRRet.Append;
 quNaklRToNaklRRetNaklR_NaklNo.AsInteger:=quNaklRWithDolgNaklNo.AsInteger;
 quNaklRToNaklRRetNaklRRet_NaklNo.AsInteger:=pNaklRRetNaklNo;
 if ceSumma.Value> quNaklRWithDolgSummaDolg.AsCurrency then
  begin
   ceSumma.Value:=ceSumma.Value-quNaklRWithDolgSummaDolg.AsCurrency;
   quNaklRToNaklRRetSumma.AsCurrency:=quNaklRWithDolgSummaDolg.AsCurrency;
   quNaklRWithDolgSummaDolg.AsCurrency:=0;
  end
 else
  begin
   quNaklRWithDolgSummaDolg.AsCurrency:=quNaklRWithDolgSummaDolg.AsCurrency-ceSumma.Value;
   quNaklRToNaklRRetSumma.AsCurrency:=ceSumma.Value;
   ceSumma.Value:=0;
  end;
 if quNaklRToNaklRRetSumma.AsCurrency>0 then
  quNaklRToNaklRRet.Post
 else
  quNaklRToNaklRRet.Cancel;
 quNaklRWithDolg.Post;
end;

procedure TfmMasterNaklRet.SpeedButton1Click(Sender: TObject);
begin
 ceSumma.Value:=pSummaNaklRet;
 quNaklRWithDolg.CancelUpdates;
 quNaklRToNaklRRet.CancelUpdates;
end;

procedure TfmMasterNaklRet.SpeedButton2Click(Sender: TObject);
begin
 quNaklRWithDolg.First;
 while (not quNaklRWithDolg.Eof) and
       (ceSumma.Value>0) do
  begin
   quNaklRWithDolg.Edit;
   quNaklRToNaklRRet.Append;
   quNaklRToNaklRRetNaklR_NaklNo.AsInteger:=quNaklRWithDolgNaklNo.AsInteger;
   quNaklRToNaklRRetNaklRRet_NaklNo.AsInteger:=pNaklRRetNaklNo;

   if ceSumma.Value> quNaklRWithDolgSummaDolg.AsCurrency then
    begin
     ceSumma.Value:=ceSumma.Value-quNaklRWithDolgSummaDolg.AsCurrency;
     quNaklRToNaklRRetSumma.AsCurrency:=quNaklRWithDolgSummaDolg.AsCurrency;
     quNaklRWithDolgSummaDolg.AsCurrency:=0;
    end
   else
    begin
     quNaklRWithDolgSummaDolg.AsCurrency:=quNaklRWithDolgSummaDolg.AsCurrency-ceSumma.Value;
     quNaklRToNaklRRetSumma.AsCurrency:=ceSumma.Value;
     ceSumma.Value:=0;
    end;
   quNaklRWithDolg.Post;
   if quNaklRToNaklRRetSumma.AsCurrency>0 then
    quNaklRToNaklRRet.Post
   else
    quNaklRToNaklRRet.Cancel;

   quNaklRWithDolg.Next;
  end;
end;

procedure TfmMasterNaklRet.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 if PageControl1.ActivePage=tsPost then
  begin
   acnext.Enabled:=(pPostNo<>0);
   acPrev.Enabled:=False;
   acOk.Enabled:=False;
  end;

 if PageControl1.ActivePage=tsTovar then
  begin
   acNext.Enabled:=not(mdRashodRet.IsEmpty);
   acPrev.Enabled:=True;
   acOk.Enabled:=False;
  end;

 if PageControl1.ActivePage=tsNaklRet then
  begin
   acPrev.Enabled:=True;
   acNext.Enabled:=False;
   acOk.Enabled:=True;
  end;

 if PageControl1.ActivePage=tsPrintCorr then
  begin
   acPrev.Enabled:=False;
   acNext.Enabled:=True;
   acOk.Enabled:=False;
  end;

 if PageControl1.ActivePage=tsCloseRet then
  begin
   acPrev.Enabled:=False;
   acNext.Enabled:=False;
   acOk.Enabled:=(ceSumma.Value=0) or (pSummaNaklRet=0);
  end;

end;


procedure TfmMasterNaklRet.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to cbSklads.Items.Count-1 do
  begin
   if Assigned(cbSklads.Items.Objects[i]) then
    TRetSklad(cbSklads.Items.Objects[i]).Free;
  end;

 for i:=0 to ScrollBox1.ComponentCount-1 do
  begin
   if (ScrollBox1.Components[i] is TBitBtn) and
      (ScrollBox1.Components[i].Tag<>0) then
    begin
     TPrintNaklRRetNDSNaklNo(ScrollBox1.Components[i].Tag).Free;
    end;
  end;
end;


procedure TfmMasterNaklRet.quNaklRRetNewRecord(DataSet: TDataSet);
begin
 quNaklRRetUserNo.AsInteger:=Data.UserNo;
 spGetNomNaklRRet.ParamByName('@DateNakl').AsDate:=Date();
 try
 spGetNomNaklRRet.Open;
 quNaklRRetNom.AsString:=spGetNomNaklRRetNom.AsString;
 finally
 spGetNomNaklRRet.Close;
 end;
end;

procedure TfmMasterNaklRet.edNamePostEnter(Sender: TObject);
begin
 if pPostNo=0 then
  edNamePostButtonClick(Sender);
end;

procedure TfmMasterNaklRet.tsPrintCorrShow(Sender: TObject);
var
 vTop:integer;
 vLabel:TLabel;
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Nom,DateNakl from NaklRRet where NaklNo=:NaklNo');
 quWork.ParamByName('NaklNo').AsInteger:=pNaklRRetNaklNo;
 quWork.Open;

 vTop:=10;
 vLabel:=TLabel.Create(ScrollBox1);
 vLabel.Caption:='Накладная №'+quWork.FieldByName('Nom').AsString+' от '+quWork.FieldByName('DateNakl').AsString;
 quWork.Close;
 vLabel.Parent:=ScrollBox1;
 vLabel.Left:=10;
 vLabel.Top:=vTop;
 with TBitBtn.Create(ScrollBox1) do
  begin
   Left:=300;
   Top:=vTop-8;
   Parent:=ScrollBox1;
   Width:=32;
   Action:=acPrintRetNakl;
   Tag:=0;
  end;
 Inc(vTop,32);
{
 quNaklRPrintCorr.ParamByName('NaklNo').AsInteger:=pNaklRRetNaklNo;
 quNaklRPrintCorr.Open;
 while not quNaklRPrintCorr.Eof do
  begin
   vLabel:=TLabel.Create(ScrollBox1);
   vLabel.Caption:='Корректировка к накл. №'+quNaklRPrintCorrNom.AsString+' от '+quNaklRPrintCorrDateNakl.AsString;
   vLabel.Parent:=ScrollBox1;
   vLabel.Left:=10;
   vLabel.Top:=vTop;
   with TBitBtn.Create(ScrollBox1) do
    begin
     Left:=300;
     Top:=vTop-8;
     Parent:=ScrollBox1;
     Width:=32;
     Caption:='';
     dmDataModule.ImageList1.GetBitmap(0,Glyph);
     //Tag:=quNaklRPrintCorrNaklNo.AsInteger;
     Tag:=Integer(TPrintNaklRRetNDSNaklNo.Create(quNaklRPrintCorrNaklNo.AsInteger,pNaklRRetNaklNo));
     OnClick:=bbPrintClick;
    end;
   Inc(vTop,32);
   quNaklRPrintCorr.Next;
  end;   }
end;

procedure TfmMasterNaklRet.bbPrintClick(Sender: TObject);
var
 i:integer;
begin
 if Sender is TBitBtn then
  begin
   PrintNaklNDSRet(TPrintNaklRRetNDSNaklNo(TBitBtn(Sender).Tag).NaklR_NaklNo,TPrintNaklRRetNDSNaklNo(TMenuItem(Sender).Tag).NaklrRet_NaklNo);

   for i:=0 to ScrollBox1.ComponentCount-1 do
    begin
     if (ScrollBox1.Components[i] is TLabel) and
        (TLabel(ScrollBox1.Components[i]).Top=(TBitBtn(Sender).Top+8)) then
      TLabel(ScrollBox1.Components[i]).Font.Style:=TLabel(ScrollBox1.Components[i]).Font.Style+[fsBold];
    end;
  end;
end;

procedure TfmMasterNaklRet.acPrintRetNaklExecute(Sender: TObject);
begin
 PrintNaklRRet(pNaklRRetNaklNo);
end;

procedure TfmMasterNaklRet.quNaklRToNaklRRetNewRecord(DataSet: TDataSet);
begin
 quNaklRToNaklRRetDateClose.AsDateTime:=Date();
 quNaklRToNaklRRetUserNo.AsInteger:=data.UserNo;
end;

procedure TfmMasterNaklRet.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 case ACol of
  0:mdTovar.SortOnFields('TovarNo');
  1:mdTovar.SortOnFields('CompanyName');
  2:mdTovar.SortOnFields('NameTovar');
  3:mdTovar.SortOnFields('KolRet;NameTovar');
 end; 
end;

end.
