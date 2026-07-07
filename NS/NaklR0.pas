unit NaklR0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, SelNakl0,
  StdCtrls, data, Buttons, DBCtrls, Menus, ActnList,IniFiles, ComCtrls, ToolWin,
  frxClass, frxDBSet;

type
  TfmNaklR = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quNaklR: TRxQuery;
    dsNaklR: TDataSource;
    bbExit: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    bbLoadCar: TBitBtn;
    bbPrint: TBitBtn;
    Label10: TLabel;
    Label13: TLabel;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quUsers: TQuery;
    quService: TQuery;
    quServiceServiceNo: TSmallintField;
    quServiceServiceName: TStringField;
    quWork: TQuery;
    quPost: TQuery;
    quPostPostNo: TIntegerField;
    quPostName: TStringField;
    quNaklRNaklNo: TIntegerField;
    quNaklRNom: TIntegerField;
    quNaklRPostNo: TSmallintField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRSummaDolg: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRUserNo: TSmallintField;
    quNaklRLocked: TBooleanField;
    quNaklRPostNoFirst: TSmallintField;
    quNaklRUserNoLocked: TSmallintField;
    quNaklRServiceNo: TSmallintField;
    quNaklRColnPrice: TSmallintField;
    quNaklRColorLocked: TIntegerField;
    quNaklRBuhName: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRSummaAll: TBCDField;
    quNaklRUserName: TStringField;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quNaklRNamePost: TStringField;
    quNaklRNameFirst: TStringField;
    quNaklRTaraOtdelNo: TSmallintField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quNaklRSkladNo: TSmallintField;
    quNaklRSkladName: TStringField;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quNaklRSotrudNo: TSmallintField;
    quNaklRSotrudName: TStringField;
    quNaklRAsk: TBooleanField;
    quNaklRAskSpravka: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    quNaklRToArh: TBooleanField;
    quNaklRDateToArh: TDateTimeField;
    N8: TMenuItem;
    quNaklRUserToArh: TSmallintField;
    N9: TMenuItem;
    N10: TMenuItem;
    quNaklRDateOpl: TDateTimeField;
    quNaklRAddressNo: TSmallintField;
    quVidNaklR: TQuery;
    quVidNaklRVidNaklNo: TSmallintField;
    quVidNaklRVidNaklName: TStringField;
    quNaklRVidNaklNo: TSmallintField;
    quNaklRVidNaklName: TStringField;
    quNaklRDiscountCardNo: TStringField;
    N11: TMenuItem;
    quNaklRDiscountCardNoShort: TStringField;
    quNaklRSummaAdd: TBCDField;
    quNaklRSummaSub: TBCDField;
    ActionList1: TActionList;
    PrintPaketDoc: TAction;
    acTest: TAction;
    quNaklRContractNo: TSmallintField;
    quNaklRFromKPK: TBooleanField;
    quDocToDoc: TQuery;
    quDocToDocDocDNo: TIntegerField;
    acNaklTara: TAction;
    N12: TMenuItem;
    acCopyToNaklP: TAction;
    N13: TMenuItem;
    spCopyNaklRTaraToNaklP: TStoredProc;
    acPrintTaraDOS: TAction;
    Label1: TLabel;
    quNaklRRegionName: TStringField;
    acPrintTaraReturnDOS: TAction;
    acOurNakl: TAction;
    N14: TMenuItem;
    N15: TMenuItem;
    acFilteronSotrud: TAction;
    N7: TMenuItem;
    acAll: TAction;
    N16: TMenuItem;
    acListTovar: TAction;
    acListTara: TAction;
    N17: TMenuItem;
    N18: TMenuItem;
    StatusBar1: TStatusBar;
    acExit: TAction;
    acFilterwithOutTara: TAction;
    N19: TMenuItem;
    quNaklRAddress: TStringField;
    acAddressView: TAction;
    acColFirstName: TAction;
    N20: TMenuItem;
    acFilterHodka: TAction;
    N21: TMenuItem;
    acToXML: TAction;
    XML1: TMenuItem;
    acFilterFact: TAction;
    acFilterTTN: TAction;
    N22: TMenuItem;
    N23: TMenuItem;
    spGetDayDelay: TStoredProc;
    spGetDayDelayDayDelayBank: TSmallintField;
    spGetDayDelayDayDelayKASSA: TSmallintField;
    quUpdateNaklRAsk: TRxQuery;
    acPutAsk: TAction;
    acRemoveAsk: TAction;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    acPrintChekSkladFRF: TAction;
    acPrintNaklR: TAction;
    acPrintNalog: TAction;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    acPrintTTN: TAction;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsFullNameContract: TStringField;
    quNaklRFullNameContract: TStringField;
    quNaklRSummaRetTara: TBCDField;
    quNaklRSummaSaleTara: TBCDField;
    frxDBData1: TfrxDBDataset;
    frxReport1: TfrxReport;
    quNaklRNalogNom: TStringField;
    quNaklRDateReestr: TDateTimeField;
    quNaklRReestrNo: TIntegerField;
    eXite1: TMenuItem;
    N30: TMenuItem;
    acShowFoto: TAction;
    acShowFoto1: TMenuItem;
    quNaklRCountFoto: TIntegerField;
    quNaklRIsAlcohol: TBooleanField;
    mmo1: TMenuItem;
    eXite2: TMenuItem;
    acCreateNaklPTara: TAction;
    N31: TMenuItem;
    COMDOC6: TMenuItem;
    AutoSend: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quNaklRBeforePost(DataSet: TDataSet);
    procedure quNaklRCalcFields(DataSet: TDataSet);
    procedure quNaklRBeforeDelete(DataSet: TDataSet);
    procedure bbLoadCarClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure quNaklRLockedChange(Sender: TField);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure N1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure PrintPaketDocExecute(Sender: TObject);
    procedure acTestExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure quNaklRDateNaklChange(Sender: TField);
    procedure acNaklTaraExecute(Sender: TObject);
    procedure acCopyToNaklPExecute(Sender: TObject);
    procedure acPrintTaraDOSExecute(Sender: TObject);
    procedure acPrintTaraReturnDOSExecute(Sender: TObject);
    procedure acOurNaklExecute(Sender: TObject);
    procedure acFilteronSotrudExecute(Sender: TObject);
    procedure acAllExecute(Sender: TObject);
    procedure acListTovarExecute(Sender: TObject);
    procedure acListTaraExecute(Sender: TObject);
    procedure ReCountList;
    procedure acFilterwithOutTaraExecute(Sender: TObject);
    procedure acAddressViewExecute(Sender: TObject);
    procedure acColFirstNameExecute(Sender: TObject);
    procedure acAddressViewUpdate(Sender: TObject);
    procedure acFilterHodkaExecute(Sender: TObject);
    procedure acToXMLExecute(Sender: TObject);
    procedure acFilterFactExecute(Sender: TObject);
    procedure acFilterTTNExecute(Sender: TObject);
    procedure quNaklRDateOplChange(Sender: TField);
    procedure acPutAskExecute(Sender: TObject);
    procedure acRemoveAskExecute(Sender: TObject);
    procedure acPrintChekSkladFRFExecute(Sender: TObject);
    procedure acPrintNaklRExecute(Sender: TObject);
    procedure acPrintNalogExecute(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure acPrintTTNExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure quNaklRAfterEdit(DataSet: TDataSet);
    procedure quNaklRAfterPost(DataSet: TDataSet);
    procedure PrintKorrectirovkaNDS(NaklNo: Integer);
    procedure eXite1Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure acShowFotoExecute(Sender: TObject);
    procedure mmo1Click(Sender: TObject);
    procedure eXite2Click(Sender: TObject);
    procedure ExportEDI(TipDoc:integer);
    procedure acCreateNaklPTaraExecute(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure COMDOC6Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N33Click(Sender: TObject);
  private
    { Private declarations }
    SearchString, SQLString:string;
    lAll : Boolean;
    bmHelp:TBitmap;
    bmKPK:TBitmap;
    bmAttach:TBitMap;
    RetSelN:TRetSelNakl;
    lTara : Boolean;
    FirstCaption : string;
    DateOpl_OldValue :  TDateTime;
    Locked_OldValue : Boolean;
    DateNakl_OldValue: TDateTime;
    PostNo_OldValue,AddressNo_OldValue  : integer;
    PostName_OldValue: string;
    BuhName_OldValue : string;

  public
    procedure PrintList(tip:integer);
    procedure PrintNaklTara(NaklNo:integer);
    function CopyToNaklP(NaklNo, OtdelTaraNo, UserNo : integer): integer;
    function CheckExistsKoreshok(NaklNo : integer): Boolean;
    function CheckExistsNalogNakl(NaklNo : integer): Boolean;
    procedure EnabledFilters(lEnabled:Boolean; AddCaption:string);
    function DelayDay:integer;
    procedure SetAsk(Ask:integer);
    function EnableEditNaklR: Boolean;
    { Public declarations }

  end;

var
  fmNaklR: TfmNaklR;
  procedure NaklR(RetSelNakl:TRetSelNakl);
  procedure EditNaklREx(NaklNo:integer);

implementation

uses EditNaklR0, qrLoadCar0, SelectItem0, qrCheckSklad0,
     qrNaklNdsNew, PasswArhiv, PrintNaklR,  Otchets0,
     EditHistoryDoc0, qrSchet, EditHodka0, qrRetNaklNds_Ras0, InfoPlat0,
     qrNaklR0, PrintNaklRNal0, zrCheckSklad0, PrintNakl2, zrNalogNakl0,
     zrPrintNaklR, GetSpravkaForPaketDoc0, qrNaklTT0, MakeNaklRFromOrder0,
     NaklP0, PrintNaklRasTara0, otchets8, SelectSotrud0, PrintNaklPList0,
  qunaklTTNew, WriteHistoryDoc0, SelectHodka0, NaklRinXML0, Otchet10,
  ExportNakl0, PrintTTN0, NaklNDS2011, dataPrint,EDI0, PrintDoc0, ShowDocFoto0, ExportMmo0, ReturnTaraNam0;


{$R *.DFM}
procedure NaklR(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklR:=TfmNaklR.Create(Application);
 fmNaklR.RetSelN := RetSelNakl;


 try
 fmNaklR.lAll := True;
 if (RetSelNakl.DateBegin=0) and
    (RetSelNakl.PostNo=0) then
  begin
   RetSelNakl.DateBegin:=EncodeDate(2002,01,01);
   RetSelNakl.DateEnd:=Date()+10;
  end;
{ if Data.CodeAccess>2 then
  begin
   fmNaklR.N1.Enabled:=False;
   fmNaklR.N1.Visible:=False;
  end;
 }
 TmpSql:=' (NaklR.ToArh=0) ';

 if Data.CodeAccess>2 then
  TmpSql:=TmpSql+' and (IsArh=0) ';

 if RetSelNakl.PostNo>0 then
  TmpSql:=TmpSql+' and (NaklR.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

 if (Data.SotrudNoForOrder <> 0) then
  TmpSql:=TmpSql+' and NaklR.SotrudNo= '+IntToStr(Data.SotrudNoForOrder);

 if data.UsersGroups <> '' then
  TmpSql:=TmpSql+' and Sotrud.GroupNo in '+data.UsersGroups;

 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
  end;
  if RetSelNakl.Tara then
   begin
    fmNaklR.lTara := True;
    if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
    if RetSelNakl.TipTaraNo <> 2 then
       TmpSql:=TmpSql+' (exists(select * from RashodTara where NaklR.NaklNo=RashodTara.NaklNo))'
      else
       TmpSql:=TmpSql+' (exists(select * from RashodTara, Tara where NaklR.NaklNo=RashodTara.NaklNo and RashodTara.TaraNo = Tara.TaraNo and Tara.TipNo = 2 ))';
    fmNaklR.acCopyToNaklP.Visible := True;
    fmNaklR.acCopyToNaklP.Enabled := True;
   end
  else
   begin
    fmNaklR.lTara := False;
//    if Length(TmpSql)>0 then TmpSql:=TmpSql + ' and ';
//    TmpSql:=TmpSql+' (exists(select * from Rashod where NaklR.NaklNo=Rashod.NaklNo) or (not exists(select * from RashodTara where NaklR.NaklNo=RashodTara.NaklNo)) )';
    fmNaklR.acCopyToNaklP.Visible := False;
    fmNaklR.acCopyToNaklP.Enabled := False;
   end;
 case RetSelNakl.TipQueryNo of
   1: begin
        if Length(TmpSql)>0 then TmpSql:=TmpSql + ' and ';
        TmpSql:=TmpSql+' (exists(select * from AddressPost where (NaklR.PostNo=AddressPost.PostNo) and (NaklR.AddressNo=AddressPost.AddressNo) and (SubString(AddressPost.RegionName,1,1) IN (''М'',''м''))))';
      end;
 end;
 //
 if Length(TmpSql)>0 then
  fmNaklR.quNaklR.MacroByName('_where').AsString:=TmpSQL;
 fmNaklR.quNaklR.Prepare;
 if (RetSelNakl.DateBegin>0) then
  begin
   fmNaklR.quNaklR.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
   fmNaklR.quNaklR.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
  end;

 fmNaklR.quTipNakl.Open;
 fmNaklR.quUsers.Open;
 fmNaklR.quService.Open;
 //fmNaklR.quPost.Open;
 fmNaklR.quNaklR.Open;
 fmNaklR.quNaklR.Last;
 Screen.Cursor:=crDefault;
 fmNaklR.SQLString :=fmNaklR.quNaklR.MacroByName('_where').AsString;
 fmNaklR.ReCountList;
 fmNaklR.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklR.quNaklR.Close;
 fmNaklR.quTipNakl.Close;
 fmNaklR.quUsers.Close;
 fmNaklR.quService.Close;
 fmNaklR.quPost.Close;
 fmNaklR.quSklads.Close;
 fmNaklR.quSotrud.Close;
 fmNaklR.quVidNaklR.Close;
 fmNaklR.Free;
 end;
end;

procedure EditNaklREx(NaklNo:integer);
//var
//countComp: Integer;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklR:=TfmNaklR.Create(Application);
 try
 fmNaklR.quNaklR.MacroByName('_where').AsString:='NaklNo=:NaklNo';
 fmNaklR.quNaklR.Prepare;
 fmNaklR.quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;

 fmNaklR.quTipNakl.Open;
 fmNaklR.quUsers.Open;
 fmNaklR.quService.Open;
 fmNaklR.quNaklR.Open;
 Screen.Cursor:=crDefault;

 dmDataModule.BlockRashodEDIT:=False;

  EditNaklR;
 finally
 Screen.Cursor:=crDefault;
 fmNaklR.quNaklR.Close;
 fmNaklR.quTipNakl.Close;
 fmNaklR.quUsers.Close;
 fmNaklR.quService.Close;
 fmNaklR.quPost.Close;
 fmNaklR.quSklads.Close;
 fmNaklR.quSotrud.Close;
 fmNaklR.Free;
 end;
end;


procedure TfmNaklR.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklRNaklNo.AsInteger;
 quNaklR.Close;
 case ACol of
  0:quNaklR.MacroByName('_order').AsString:='NaklNo';
  1:quNaklR.MacroByName('_order').AsString:='Nom,DateNakl';
  2:quNaklR.MacroByName('_order').AsString:='Buh,NamePost,DateNakl,Nom';
  3:quNaklR.MacroByName('_order').AsString:='NamePost,AddressPost.Address,DateNakl,NaklNo';
  4:quNaklR.MacroByName('_order').AsString:='AddressPost.Address,NamePost,DateNakl';
  5:quNaklR.MacroByName('_order').AsString:='DateNakl,NamePost';
  6:quNaklR.MacroByName('_order').AsString:='SummaDolg';
  7:quNaklR.MacroByName('_order').AsString:='NaklR.Summa';
  8:quNaklR.MacroByName('_order').AsString:='NameFirst,DateNakl';
  9:quNaklR.MacroByName('_order').AsString:='ServiceNo,DateNakl';
  10:quNaklR.MacroByName('_order').AsString:='RegionName,DateNakl';
  11:quNaklR.MacroByName('_order').AsString:='NaklR.Ask,NaklR.DateNakl';
  12:quNaklR.MacroByName('_order').AsString:='NaklR.FromKPK,NaklR.DateNakl';
//  13:quNaklR.MacroByName('_order').AsString:='NaklR.CountFoto,NaklR.DateNakl';
  14:quNaklR.MacroByName('_order').AsString:='Reestr.NalogNom,NaklR.DateNakl';
 end;
 quNaklR.Prepare;
 quNaklR.Open;
 ReCountList;
 quNaklR.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklR.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklR;
end;

procedure TfmNaklR.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 s:string;
 NaklNo:integer;
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNaklR;
            end;
  VK_DELETE:begin
            if (GetInfoDay(fmNaklR.quNaklRDateNakl.AsDateTime)<>0) then
             Exit;
            if (not fmNaklR.EnableEditNaklR) then
             Exit;
            if CheckNaklRInHodka(fmNaklR.quNaklRNaklNo.AsInteger) then begin
              Application.MessageBox('Накладная добавлена в ходку. Удаление невозможно!','Информация',MB_OK);
              exit;
            end;
            if quNaklRCountFoto.AsInteger > 0 then begin
              Application.MessageBox('К накладной добавлены фото. Удаление невозможно!','Информация',MB_OK);
              exit;
            end;  
            if CheckExistsNaklTara(fmNaklR.quNaklRNaklNo.AsInteger) then
              Application.MessageBox('Удалите сначала тарную накладную!','Информация',MB_OK)
              else
               if CheckExistsNalogNakl(fmNaklR.quNaklRNaklNo.AsInteger) then
                  Application.MessageBox('Удалите сначала налоговую накладную!','Информация',MB_OK)
               else
                begin
                 if CheckExistsKoreshok(fmNaklR.quNaklRNaklNo.AsInteger) then
                   Application.MessageBox('Есть корешок, связанный с этой накладной. Удаление не возможно!','Информация',MB_OK)
                    else
                     begin
                     Key:=0;
                     if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                      begin
                       NaklNo:=quNaklRNaklNo.AsInteger;
                       S:='Удалена накладная №'+quNaklRNom.AsString+' от'+
                          quNaklRDateNakl.AsString+' '+quNaklRNamePost.AsString+ ' тип '+quNaklRBuhName.AsString;
                       try
                       quNaklR.Delete;
                       ReCountList;
                       WriteHistoryDoc(2,NaklNo,S,4);
                       except
                         Application.MessageBox('Удаление накладной не удалось!','Информация',MB_OK)
                       end;
                     end;
                  end
              end;
            end;
  VK_DOWN,VK_UP:SearchString:='';
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            Key:=0;
           end;
 end;
end;

procedure TfmNaklR.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quNaklR.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmNaklR.quNaklRBeforePost(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukModify);

end;

procedure TfmNaklR.quNaklRCalcFields(DataSet: TDataSet);
begin
 quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat+quNakLRSummaTara.AsFloat;
 quNaklRDiscountCardNoShort.AsString:=Copy(quNaklRDiscountCardNo.AsString,8,5);
end;

procedure TfmNaklR.quNaklRBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmNaklR.bbLoadCarClick(Sender: TObject);
var
 ListNakl:TStringList;
 i:integer;
begin
 ListNakl:=TStringList.Create;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quNaklR.Bookmark:=RxDBGrid1.SelectedRows[i];
   ListNakl.Add(quNaklRNaklNo.AsString);
  end;
// LoadCar(ListNakl);
 LoadCarNew(ListNakl);

 ListNakl.Free;
end;

procedure TfmNaklR.bbPrintClick(Sender: TObject);
var
 i:integer;
 INI:TIniFile;
 TT:integer;
 TTstr:String;
 fmPrintDoc: TfmPrintDoc;
begin
  Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
  TT:=INI.ReadInteger('PRINTSETUP','BlankTT',0);
  Case TT of
   0:TTstr:='Старый бланк';
   1:TTstr:='Новый бланк';
   2:TTstr:='Самый новый бланк';
  end;
  TTstr:={TTstr+}'(F8)';
  quDocToDoc.Close;
  quDocToDoc.ParamByName('NaklNo').AsInteger := fmNaklR.quNaklRNaklNo.AsInteger;
  quDocToDoc.Open;
 if (quDocToDoc.RecordCount > 0) or fmNaklR.lTara then
 i:=SelectItem('Печать',['Расходная','Налоговая','Чек на склад',
               'Скидка','Счет','Корректировки НДС','Список','Чек на склад DOS',
               'ЯЩИКИ','Акт боя','Акт списания','TTН '+TTstr,'Контрольный лист перевозки','Возвратная тарная','ТТН (ЛВИ)','ТТН (не ЛВИ)','Тарная накладная'])
  else
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT COUNT(*) CC FROM RASHODTARA, Tara WHERE NaklNo = :NaklNo and Tara.TaraNo = RashodTara.TaraNo and Tara.TipNo > 1 ');
   quWork.Prepare;
   quWork.ParamByName('NaklNo').AsInteger := fmNaklR.quNaklRNaklNo.AsInteger;
   quWork.Open;
  if quWork.FieldByName('CC').AsInteger = 0 then
    i:=SelectItem('Печать',['Расходная','Налоговая','Чек на склад',
                 'Скидка','Счет','Корректировки НДС','Список','Чек на склад DOS',
                 'ЯЩИКИ','Акт боя','Акт списания','TTН '+TTstr,'Контрольный лист перевозки','Возвратная тарная','ТТН (ЛВИ)','ТТН (не ЛВИ)'])
   else
    i:=SelectItem('Печать',['Расходная','Налоговая','Чек на склад',
                  'Скидка','Счет','Корректировки НДС','Список','Чек на склад DOS',
                  'ЯЩИКИ','Акт боя','Акт списания','TTН '+TTstr,'Контрольный лист перевозки','Возвратная тарная','ТТН (ЛВИ)','ТТН (не ЛВИ)','Тарная накладная']);

  quWork.Close;
  end;

 case i of
  0:begin
    PrintNaklRGlobal_Fr(fmNaklR.quNaklRNaklNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);
 {     if quNaklRBuh.AsInteger=3 then
      PrintNaklRNakl(fmNaklR.quNaklRNaklNo.AsInteger)
     else
      PrintNaklRFR(fmNaklR.quNaklRNaklNo.AsInteger);}
    end;
//  1:PrintNaklNdsNew(fmNaklR.quNaklRNaklNo.AsInteger);
//  1:PrintNaklNds2011(fmNaklR.quNaklRNaklNo.AsInteger);
  1:begin
     if quNaklRNalogNom.AsString = '' then
      begin
       Application.MessageBox('Создайте налоговую накладную к данной расходной','Внимание',MB_OK);
       exit;
      end;
      PrintNaklNds2011Svod(quNaklRReestrNo.AsInteger);
    end;
  2:PrintCheckSkladFRF(fmNaklR.quNaklRNaklNo.AsInteger);
  3:PrintSurprice(fmNaklR.quNaklRNaklNo.AsInteger);
  4:PrintSchetFR3(quNaklRNaklNo.AsInteger);
//  5:PrintRetNaklNDSRas(quNaklRNaklNo.AsInteger);
  5: PrintKorrectirovkaNDS(quNaklRNaklNo.AsInteger);
//  PrintNaklNDSRet(quNaklRNaklNo.AsInteger, -1);
  6:begin
//     with dmPrint do
      begin
       fmNaklR.frxDBData1.DataSet := quNaklR;
       fmNaklR.frxReport1.LoadFromFile(PathFR3+'NaklRList0.fr3',true);
       fmNaklR.frxReport1.Variables.Clear;
       fmNaklR.frxReport1.ShowReport;
     end;
     {qrNaklR:=TqrNaklR.Create(Application);
     try
     qrNaklR.Preview;
     finally
     qrNaklR.Free;
     end;}
    end;
  7:PrintCheckDos(quNaklRNaklNo.AsInteger,True);
  8:PrintNaklPak(quNaklRNaklNo.AsInteger);
  9:PrintActBreak(quNaklRNaklNo.AsInteger);
  10:PrintActSpis(quNaklRNaklNo.AsInteger);
  11:Begin
     if quNaklRIsAlcohol.AsBoolean then
      PrintTTN_Alcogol(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true)
     else 
       Case TT of
   //     0: PrintNaklTT(quNaklRNaklNo.AsInteger);
   //     1: PrintNaklTTNew(quNaklRNaklNo.AsInteger);
        0,1,2: PrintNaklTTNew2(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
       end;
     end;
  12:ControlList(quNaklRNaklNo.AsInteger);
//  13:PrintNaklTaraReturn(quNaklRNaklNo.AsInteger);
  13: begin
       fmPrintDoc:=TfmPrintDoc.Create(Application);
       try
       fmPrintDoc.GetSetupParam(data.DataBaseName,PathFr3);
       fmPrintDoc.PrintNaklTaraReturn_Global(quNaklRNaklNo.AsInteger, data.DataBaseName, true,true, PathFr3, dmDataModule.NaklRKassaReceiverName);
       finally
       fmPrintDoc.Free;
       end;
      end;
//  14:PrintNaklTTNew(quNaklRNaklNo.AsInteger);
  14:PrintTTN_Alcogol(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
  15:PrintNaklTTNew2(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
  16:PrintNaklTara(quNaklRNaklNo.AsInteger);
 end;
end;

procedure TfmNaklR.quNaklRLockedChange(Sender: TField);
 Var Empty: boolean;
     OldOnChange : TFieldNotifyEvent;
begin

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select * from Rashod where NaklNo=:NaklNo and (ISNULL(KolSub,0)+ISNULL(KolAdd,0)) > 0 and ReasonNo is null');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 quWork.Open;
 Empty := true;
 if not quWork.IsEmpty then Empty := false;
 quWork.Close;
 quWork.SQL.Clear;
 if (not Empty) and (quNaklRLocked.OldValue = false) then
  begin
   Application.MessageBox('Не указана причина излишка / недовоза', 'Внимание!', MB_ICONWARNING);
   OldOnChange := quNaklRLocked.OnChange;
   quNaklRLocked.OnChange := nil;
   quNaklRLocked.Value := quNaklRLocked.OldValue;
   quNaklRLocked.OnChange := OldOnChange;
   exit;
  end;

 {dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;

 if (not dmDataModule.quGetUsersEnableUnlock.AsBoolean) and
    (not quNaklRLocked.AsBoolean) then
  begin
//   quNaklR.RevertRecord;
   OldOnChange := quNaklRLocked.OnChange;
   quNaklRLocked.OnChange := nil;
   quNaklRLocked.Value := quNaklRLocked.OldValue;
   quNaklRLocked.OnChange := OldOnChange;
   exit;
  end;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Password2,ColorLocked from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
 quWork.Open;
 if not (
    (quWork.FieldByName('Password2').AsString<>'' ) and
    (GetPasswordArhiv=quWork.FieldByName('Password2').AsString)
    ) then
  begin
//   quNaklR.RevertRecord;
   quWork.Close;
   OldOnChange := quNaklRLocked.OnChange;
   quNaklRLocked.OnChange := nil;
   quNaklRLocked.Value := quNaklRLocked.OldValue;
   quNaklRLocked.OnChange := OldOnChange;
   exit;
  end;
   }
 quNaklRUserNoLocked.AsInteger:=data.UserNo;
 quNaklRColorLocked.AsInteger:= data.ColorLocked;//quWork.FieldByName('ColorLocked').AsInteger;
 quWork.Close;
end;

procedure TfmNaklR.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (quNaklRLocked.AsBoolean) then
  begin
   AFont.Color:=quNaklRColorLocked.AsInteger;
  end;

end;

procedure TfmNaklR.N1Click(Sender: TObject);
begin
 EditHistoryDoc(2,fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N3Click(Sender: TObject);
begin
 //PrintNaklRFR(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N5Click(Sender: TObject);
begin
 PrintCheckSklad(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N4Click(Sender: TObject);
begin
 PrintNaklNdsNew(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N6Click(Sender: TObject);
begin
 PrintSurprice(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.PopupMenu1Popup(Sender: TObject);
begin
  acNaklTara.Visible := CheckExistsNaklTara(fmNaklR.quNaklRNaklNo.AsInteger);
  acNaklTara.Enabled := acNaklTara.Visible;
end;

procedure TfmNaklR.N8Click(Sender: TObject);
begin
 PrintSchetFR3(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N9Click(Sender: TObject);
begin
 EditHodka(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N10Click(Sender: TObject);
begin
 //PrintRetNaklNDSRas(quNaklRNaklNo.AsInteger);
 //PrintNaklNDSRet(quNaklRNaklNo.AsInteger, -1);
 PrintKorrectirovkaNDS(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.N11Click(Sender: TObject);
begin
 InfoPlat(1,quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.PrintPaketDocExecute(Sender: TObject);
begin
 GetSpravkaForPaketDoc0.PrintPaketDoc(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.acTestExecute(Sender: TObject);
begin
 PrintCheckKOplat(quNaklRPostNo.AsInteger,quNaklRAddressNo.AsInteger,quNaklRDateNakl.AsDateTime,True);
end;

procedure TfmNaklR.FormCreate(Sender: TObject);
begin
 bmHelp:=TBitmap.Create;
 bmHelp.LoadFromResourceName(HInstance,'BM_HELP');
 bmKPK:=TBitmap.Create;
 bmKPK.LoadFromResourceName(HInstance,'BM_KPK');
 bmAttach:=TBitmap.Create;
 bmAttach.LoadFromResourceName(HInstance,'BM_ATTACH');
 FirstCaption := Caption;
end;

procedure TfmNaklR.FormDestroy(Sender: TObject);
begin
 bmHelp.Free;
 bmKPK.Free;
end;

procedure TfmNaklR.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 case DataCol of
   11: if quNaklRAsk.AsBoolean then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmHelp);
    end;
   12: if quNaklRFromKPK.AsBoolean then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmKPK);
    end;
   13: if (quNaklRCountFoto.AsInteger > 0) then
    begin
     RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmATTACH);
    end;

 end;
end;

procedure TfmNaklR.quNaklRDateNaklChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(fmNaklR.quNaklRDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   fmNaklR.quNaklR.RevertRecord;
  end;
end;

procedure TfmNaklR.acNaklTaraExecute(Sender: TObject);
var TmpSQL : string;
    CurrentNaklNo : integer;
begin
  CurrentNaklNo := fmNaklR.quNaklRNaklNo.AsInteger;
  quDocToDoc.Close;
  quDocToDoc.ParamByName('NaklNo').AsInteger := CurrentNaklNo;
  quDocToDoc.Open;
  if quDocToDoc.RecordCount > 0 then
   begin
      TmpSQL := fmNaklR.quNaklR.MacroByName('_where').AsString;
      fmNaklR.quNaklR.Close;
      fmNaklR.quNaklR.MacroByName('_where').AsString:='NaklNo=:NaklNo';
      fmNaklR.quNaklR.Prepare;
      fmNaklR.quNaklR.ParamByName('NaklNo').AsInteger:=quDocToDocDocDNo.AsInteger;
      fmNaklR.quNaklR.Open;
      Screen.Cursor:=crDefault;
      EditNaklR;
      fmNaklR.quNaklR.Close;
      fmNaklR.quNaklR.MacroByName('_where').AsString:=TmpSQL;
      fmNaklR.quNaklR.Prepare;
       if (RetSelN.DateBegin>0) then
        begin
         fmNaklR.quNaklR.ParamByName('DateBegin').AsDate:=RetSelN.DateBegin;
         fmNaklR.quNaklR.ParamByName('DateEnd').AsDate:=RetSelN.DateEnd;
        end;
      fmNaklR.quNaklR.Open;
      quNaklR.Locate('NaklNo',CurrentNaklNo,[]);
   end;
quDocToDoc.Close;
end;

procedure TfmNaklR.PrintNaklTara(NaklNo:integer);
var  Ini:TIniFile;
begin
  quDocToDoc.Close;
  quDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
  quDocToDoc.Open;
  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  if quDocToDoc.RecordCount > 0 then
   begin
    case Ini.ReadInteger('Options','VidTaraNakl',0) of
    // 0 : PrintNaklRFR(quDocToDocDocDNo.AsInteger);
     0 : PrintNaklRGlobal_Fr(quDocToDocDocDNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);
     1 : PrintNaklRTaraFR(quDocToDocDocDNo.AsInteger);
    end;
   end
   else
    case Ini.ReadInteger('Options','VidTaraNakl',0) of
    // 0 : PrintNaklRFR(NaklNo);
     0 : PrintNaklRGlobal_Fr(NaklNo, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);
     1 : PrintNaklRTaraFR(NaklNo);
    end;
  Ini.Free;
  quDocToDoc.Close;
end;
procedure TfmNaklR.acCopyToNaklPExecute(Sender: TObject);
var
 i, j :integer;
 str, s : string;
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  RxDBGrid1.SelectedRows.CurrentRowSelected:=True;

 if RxDBGrid1.SelectedRows.Count=1 then
  str := 'Копировать расходную накладную в приходную?'
 else
  str := 'Копировать расходные накладные в приходные?';

 if Application.MessageBox(PChar(str),'Копирование',MB_YESNO)=IDYES then
  begin
   SkladsTara;
   s:='';
   i := SelectItem('Выберите склад',data.TaraSklads);
   if i<>-1 then
    begin
     for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklR.Bookmark:=RxDBGrid1.SelectedRows[j];
       if S<>'' then S := S + ',';
        S:=S + IntToStr(CopyToNaklP(quNaklRNaklNo.AsInteger,i+1,Data.UserNo));
      end;
    end;
   NaklPEx('('+S+')');
  end
end;

function TfmNaklR.CopyToNaklP(NaklNo, OtdelTaraNo,
  UserNo: integer): integer;
begin
   spCopyNaklRTaraToNaklP.ParamByName('@NaklNo').AsInteger:=NaklNo;
   spCopyNaklRTaraToNaklP.ParamByName('@OtdelNoTara').AsInteger:=OtdelTaraNo;
   spCopyNaklRTaraToNaklP.ParamByName('@UserNo').AsInteger:=UserNo;
   spCopyNaklRTaraToNaklP.ExecProc;
   Result := spCopyNaklRTaraToNaklP.ParamByName('Result').AsInteger;
end;

procedure TfmNaklR.acPrintTaraDOSExecute(Sender: TObject);
begin
 PrintTaraNaklDOS(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.acPrintTaraReturnDOSExecute(Sender: TObject);
begin
 PrintTaraNaklReturnDOS(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.acOurNaklExecute(Sender: TObject);
begin
     quNaklR.Close;
   //  SQLString :=quNaklR.MacroByName('_where').AsString;
     if Length(quNaklR.MacroByName('_where').AsString)>0 then
     quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
     quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+'(NaklR.UserNo = :UserNo)';
     quNaklR.Prepare;
     quNaklR.ParamByName('UserNo').AsInteger := data.UserNo;
     quNaklR.Open;
     EnabledFilters(False, acOurNakl.Caption);
end;

procedure TfmNaklR.acFilteronSotrudExecute(Sender: TObject);
var Sotruds : string;
begin
     Sotruds := SelectSotrud;
     if Sotruds = '' then Exit;
     quNaklR.Close;
    // SQLString :=quNaklR.MacroByName('_where').AsString;
     if Length(quNaklR.MacroByName('_where').AsString)>0 then
     quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
     quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+'(NaklR.SotrudNo IN '+Sotruds+')';
     quNaklR.Prepare;
     quNaklR.Open;
     EnabledFilters(False, acFilteronSotrud.Caption);
end;

procedure TfmNaklR.acAllExecute(Sender: TObject);
begin
     quNaklR.Close;
     quNaklR.MacroByName('_where').AsString:=SQLString;
     quNaklR.Prepare;
     quNaklR.Open;
     EnabledFilters(True,'');
end;

procedure TfmNaklR.acListTovarExecute(Sender: TObject);
begin
 PrintList(1);
end;

procedure TfmNaklR.PrintList(tip: integer);
var ListNakl:TStringList;
    i : integer;
begin
   ListNakl:=TStringList.Create;
   try
   for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     quNaklR.Bookmark:=RxDBGrid1.SelectedRows[i];
     ListNakl.Add(quNaklRNaklNo.AsString);
    end;
   case tip of
    1:PrintNaklRList(ListNakl);
    2:PrintNaklRListTara(ListNakl);
    3:PrintNaklRListByAddress(ListNakl);
   end;
   finally
   ListNakl.Free;
   end;
end;

procedure TfmNaklR.acListTaraExecute(Sender: TObject);
begin
  PrintList(2);
end;

procedure TfmNaklR.ReCountList;
begin
   StatusBar1.Panels[0].Text := 'Всего :' + IntToStr(quNaklR.RecordCount);
end;

function TfmNaklR.CheckExistsKoreshok(NaklNo: integer): Boolean;
begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('SELECT COUNT(*) CC FROM KoreshokNakl WHERE NaklNo = :NaklNo ');
  quWork.Prepare;
  quWork.ParamByName('NaklNo').AsInteger := fmNaklR.quNaklRNaklNo.AsInteger;
  quWork.Open;
  if quWork.FieldByName('CC').AsInteger > 0 then Result := True
                                            else Result := False;
end;

procedure TfmNaklR.acFilterwithOutTaraExecute(Sender: TObject);
begin
  quNaklR.Close;
  // SQLString :=quNaklR.MacroByName('_where').AsString;
  if Length(quNaklR.MacroByName('_where').AsString)>0 then
  quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
  quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+
  ' (exists(select * from Rashod where NaklR.NaklNo=Rashod.NaklNo) or (not exists(select * from RashodTara where NaklR.NaklNo=RashodTara.NaklNo)) )';
  quNaklR.Prepare;
  quNaklR.Open;
  EnabledFilters(False, acFilterwithOutTara.Caption);
end;

procedure TfmNaklR.acAddressViewExecute(Sender: TObject);
begin
   RxDBGrid1.Columns[4].Visible := not RxDBGrid1.Columns[4].Visible; // Колонка Адрес
end;

procedure TfmNaklR.acColFirstNameExecute(Sender: TObject);
begin
 RxDBGrid1.Columns[8].Visible:=not RxDBGrid1.Columns[8].Visible; // Колонака с первым название
end;

procedure TfmNaklR.acAddressViewUpdate(Sender: TObject);
begin
  if RxDBGrid1.Columns[4].Visible then acAddressView.Caption := 'Спрятать адрес торговой точки'
                                  else acAddressView.Caption := 'Показать адрес торговой точки';
end;

procedure TfmNaklR.acFilterHodkaExecute(Sender: TObject);
var HodkaNo : integer;
begin
     HodkaNo := SelectHodka;
     if HodkaNo = -1 then Exit;
     quNaklR.Close;
    // SQLString :=quNaklR.MacroByName('_where').AsString;
     if Length(quNaklR.MacroByName('_where').AsString)>0 then
     quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
     quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+
     '((NaklR.NaklNo IN (Select NaklNo from HodkaD where HodkaNo = '+IntToStr(HodkaNo)+' )) OR '+
     '(NaklR.NaklNo IN (Select DocDNo from DocToDoc, HodkaD where (TipDocMNo=2) AND (TipDocMNo=2) AND (DocToDoc.DocMNo = HodkaD.NaklNo) AND  HodkaNo = '+IntToStr(HodkaNo)+' )))  ';
     quNaklR.Prepare;
     quNaklR.Open;
     EnabledFilters(False, acFilterHodka.Caption);
end;

procedure TfmNaklR.EnabledFilters(lEnabled: Boolean; AddCaption:string);
begin
     acOurNakl.Enabled := lEnabled;
     acFilterHodka.Enabled :=lEnabled;
     acFilterwithOutTara.Enabled := lEnabled;
     acFilteronSotrud.Enabled := lEnabled;
     acFilterFact.Enabled := lEnabled;
     acFilterTTN.Enabled := lEnabled;
     acAll.Enabled := not lEnabled;
     if acAll.Enabled then Caption := FirstCaption + '( Включен фильтр: '+AddCaption+')'
                      else Caption := FirstCaption;
end;

procedure TfmNaklR.acToXMLExecute(Sender: TObject);
begin
  NaklRinXML(quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.acFilterFactExecute(Sender: TObject);
begin
   quNaklR.Close;
   if Length(quNaklR.MacroByName('_where').AsString)>0 then
   quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
   quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+'((P1.DayDelayKASSA = 0) or (NaklR.DateOpl=NaklR.DateNakl))';
   quNaklR.Prepare;
   quNaklR.Open;
   EnabledFilters(False, acFilterFact.Caption);
end;

procedure TfmNaklR.acFilterTTNExecute(Sender: TObject);
begin
   quNaklR.Close;
   if Length(quNaklR.MacroByName('_where').AsString)>0 then
   quNaklR.MacroByName('_where').AsString:=quNaklR.MacroByName('_where').AsString+' and ';
   quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString+'((P1.TTN = 1) AND (NaklR.Buh <> 3) AND EXISTS(SELECT * FROM Rashod, Tovar, VidTov WHERE Rashod.NaklNo = NaklR.NaklNo AND Rashod.TovarNo = Tovar.TovarNo AND Tovar.VidNo =  VidTov.VidNo AND VidTov.Spirt = 1))';
   quNaklR.Prepare;
   quNaklR.Open;
   EnabledFilters(False, acFilterTTN.Caption);
end;

function TfmNaklR.DelayDay: integer;
begin
 {quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select DayDelayKASSA,DayDelayBank from Post where PostNo=:PostNo');
 quWork.ParamByName('PostNo').AsInteger:=fmNaklR.quNaklRPostNo.AsInteger;
 quWork.Open;
 if (fmNaklR.quNaklRBuh.AsInteger in [1,3])
  then Result := quWork.FieldByName('DayDelayKassa').AsInteger
   else Result := quWork.FieldByName('DayDelayBank').AsInteger;
 quWork.Close;
 quWork.SQL.Clear;}
 spGetDayDelay.Close;
 spGetDayDelay.ParamByName('@Tip').AsInteger:=1;
 spGetDayDelay.ParamByName('@NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 spGetDayDelay.Open;
 if fmNaklR.quNaklRBuh.AsInteger=3 then
  Result:=spGetDayDelayDayDelayKASSA.AsInteger
 else
  Result:=spGetDayDelayDayDelayBank.AsInteger;
 spGetDayDelay.Close;

end;


procedure TfmNaklR.quNaklRDateOplChange(Sender: TField);
begin
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if not dmDataModule.quGetUsersEnableNaklRForDebtor.AsBoolean then
  begin
    if fmNaklR.quNaklRDateOpl.AsDateTime > (fmNaklR.quNaklRDateNakl.AsDateTime+DelayDay)
      then
        begin
          Application.MessageBox('Дата оплаты не может быть больше заранее заданой','Внимание',MB_OK);
          fmNaklR.quNaklR.Edit;
          fmNaklR.quNaklRDateOpl.AsDateTime := fmNaklR.quNaklRDateNakl.AsDateTime + DelayDay;
        end;
  end;
 dmDataModule.quGetUsers.Close;
end;

procedure TfmNaklR.SetAsk(Ask: integer);
var i, NaklNo : integer;
    Nakls : string;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklRNaklNo.AsInteger;
 if RxDBGrid1.SelectedRows.Count=0 then
     Nakls := '('+quNaklRNaklNo.AsString+')'
    else
    begin
     Nakls := '';
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklR.Bookmark:=RxDBGrid1.SelectedRows[i];
       if Nakls<>'' then Nakls := Nakls + ',';
        Nakls:=Nakls + quNaklRNaklNo.AsString;
      end;
    Nakls:='('+Nakls+')';
    end;
 RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
 quUpdateNaklRAsk.ParamByName('Ask').AsInteger := Ask;
 quUpdateNaklRAsk.MacroByName('Nakls').AsString := Nakls;
 quUpdateNaklRAsk.ExecSQL;
 quNaklR.Close;
 quNaklR.Open;
 quNaklR.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklR.acPutAskExecute(Sender: TObject);
begin
  SetAsk(1);
end;

procedure TfmNaklR.acRemoveAskExecute(Sender: TObject);
begin
  SetAsk(0);
end;

procedure TfmNaklR.acPrintChekSkladFRFExecute(Sender: TObject);
begin
 PrintCheckSkladFRF(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmNaklR.acPrintNaklRExecute(Sender: TObject);
begin
 PrintNaklRGlobal_Fr(fmNaklR.quNaklRNaklNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);
{ if quNaklRBuh.AsInteger=3 then
  PrintNaklRNakl(fmNaklR.quNaklRNaklNo.AsInteger)
 else
  PrintNaklRFR(fmNaklR.quNaklRNaklNo.AsInteger);  }
end;

procedure TfmNaklR.acPrintNalogExecute(Sender: TObject);
begin
//  PrintNaklNdsNew(fmNaklR.quNaklRNaklNo.AsInteger);
{ if (quNaklRBuh.AsInteger = 3) then  exit;

 if (quNaklRNalogNom.AsString = '') then
  begin
   if (GetInfoDay(fmNaklR.quNaklRDateNakl.AsDateTime)<> 0 ) then
    begin
     Application.MessageBox('День закрыт. Создание налоговой накладной невозможно?','Внимание',MB_OK);
     exit;
    end;
   if (Application.MessageBox('Создать налоговую накладную к данной расходной?','Внимание',MB_YESNO) = IDYES) then
    begin
     Screen.Cursor:=crHourGlass;
     Res:=CreateNalogNakl(quNaklRNaklNo.AsInteger,quNaklRDateNakl.asDateTime);
     if Res = -1 then
      begin
       Application.MessageBox('Не удалось создать налоговую накладную','Внимание',MB_OK);
       exit;
      end;
     NaklNo:=quNaklRNaklNo.AsInteger;
     quNaklR.Close;
     quNaklR.Prepare;
     quNaklR.Open;
     quNaklR.Locate('NaklNo',NaklNo,[]);
     Screen.Cursor:=crDefault;
    end
     else exit;
  end;
 PrintNaklNds2011Svod(quNaklRReestrNo.AsInteger);
  }
 if quNaklRNalogNom.AsString = '' then
  begin
   Application.MessageBox('Создайте налоговую накладную к данной расходной','Внимание',MB_OK);
   exit;
  end;

 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 quWork.ExecSQL;
 if data.InsertHistoryDoc then
   begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                    'values '+
                    ' (2,:NaklNo,''Печать налоговой накладной'',:UserNo,14)');
     quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
  end;

 PrintNaklNds2011Svod(quNaklRReestrNo.AsInteger);
// PrintNaklNds2011(fmNaklR.quNaklRNaklNo.AsInteger);

end;


procedure TfmNaklR.acPrintTTNExecute(Sender: TObject);
var
 Ini:TIniFile;
 TT:integer;
begin
  Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
  TT:=INI.ReadInteger('PRINTSETUP','BlankTT',0);
  if quNaklRIsAlcohol.AsBoolean then
      PrintTTN_Alcogol(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true)
  else
   case TT of
   //  0: PrintNaklTT(quNaklRNaklNo.AsInteger);
   //  1: PrintNaklTTNew(quNaklRNaklNo.AsInteger);
   0,1, 2: PrintNaklTTNew2(quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
   end;
end;


procedure TfmNaklR.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if (VarName = 'PrintCurrRow') then
  if (RxDBGrid1.SelectedRows.Count > 0) then
   Value:= RxDBGrid1.SelectedRows.CurrentRowSelected
  else
   Value:= true;

end;


procedure TfmNaklR.quNaklRAfterEdit(DataSet: TDataSet);
begin
 DateOpl_OldValue := quNaklRDateOpl.AsDateTime;
 Locked_OldValue  := quNaklRLocked.AsBoolean;
 DateNakl_OldValue:= quNaklRDateNakl.AsDateTime;
 PostNo_OldValue  := quNaklRPostNo.AsInteger;
 PostName_OldValue:= quNaklRNamePost.AsString;
 BuhName_OldValue := quNaklRBuhName.AsString;
 AddressNo_OldValue:=quNaklRAddressNo.asInteger;

end;

procedure TfmNaklR.quNaklRAfterPost(DataSet: TDataSet);
begin
// if quNaklR.State =dsEdit then
   if ((Locked_OldValue <> quNaklRLocked.NewValue) and (quNaklRLocked.NewValue = False)) then
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo,TipChange) '+
                           ' VALUES(2, :DocNo, :Spravka,:UserNo,:TipChange)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Разблокирована ';
            quWork.ParamByName('TipChange').AsInteger := 8;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;

  begin
   if DateOpl_OldValue <> quNaklRDateOpl.NewValue then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo,TipChange) '+
                           ' VALUES(2, :DocNo, :Spravka,:UserNo,11)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменена дата оплаты в накладной с '+ DateTimeToStr(DateOpl_OldValue)+  ' на '+ string(quNaklRDateOpl.NewValue);
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

   if DateNakl_OldValue <> quNaklRDateNakl.NewValue then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(2, :DocNo, :Spravka,:UserNo, 6)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DateNakl_OldValue)+
                                                       ' на '+quNaklRDateNakl.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

   if ((PostNo_OldValue <> quNaklRPostNo.NewValue) or (AddressNo_OldValue <> quNaklRAddressNo.NewValue)) then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(2, :DocNo, :Spravka,:UserNo, 9)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменен покупатель с <'+ PostName_OldValue+'> (код '+IntToStr(PostNo_OldValue)+
                                                       ' адр '+IntToStr(AddressNo_OldValue)+') '+
                                                       ' на <'+quNaklRNamePost.AsString+'> (код '+quNaklRPostNo.AsString+
                                                       ' адр '+ quNaklRAddressNo.AsString+')';
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
      end;

   if BuhName_OldValue <> quNaklRBuhName.AsString then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(2, :DocNo, :Spravka,:UserNo, 10)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменен тип документа с '+ BuhName_OldValue+
                                                       ' на '+quNaklRBuhName.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

   if ((Locked_OldValue <> quNaklRLocked.NewValue) and (quNaklRLocked.NewValue = True)) then
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo,TipChange) '+
                           ' VALUES(2, :DocNo, :Spravka,:UserNo,:TipChange)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklRNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Заблокирована ';
            quWork.ParamByName('TipChange').AsInteger := 7;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;

  end;

end;

function TfmNaklR.CheckExistsNalogNakl(NaklNo: integer): Boolean;
begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('SELECT COUNT(*) CC FROM ReestrNalogNaklM M, ReestrNalogNaklD D WHERE D.DocNo = :NaklNo  and D.ReestrNo = M.ReestrNo and M.TipReestr = 1 ');
  quWork.Prepare;
  quWork.ParamByName('NaklNo').AsInteger := fmNaklR.quNaklRNaklNo.AsInteger;
  quWork.Open;
  if quWork.FieldByName('CC').AsInteger > 0 then Result := True
                                            else Result := False;
end;

procedure TfmNaklR.PrintKorrectirovkaNDS(NaklNo:Integer);
begin
 if (quNaklRDateNakl.AsDateTime <= GetDateForPrintNalog) then
  begin
   PrintNaklNDSRet(quNaklRNaklNo.AsInteger, -1);
   exit;
  end;
 try
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT ISNULL(KolSub,0)+ISNULL(KolAdd,0)+ISNULL(KolBreak,0)Summa FROM Rashod WHERE NaklNo=:NaklNo ');
 quWork.Prepare;
 quWork.ParamByName('NaklNo').AsInteger := NaklNo;
 quWork.Open;
 if quWork.FieldByName('Summa').AsInteger = 0 then
  begin
   Application.MessageBox('В данной накладной отсутствуют боя, недовозы, излишки','Внимание!',MB_OK);
   exit;
  end;
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT M.ReestrNo FROM ReestrNalogNaklM M, ReestrNalogNaklD D WHERE M.ReestrNo=D.ReestrNo and M.TipReestr=2 and M.TipDocNo=2 and D.DocNo=:NaklNo ');
 quWork.Prepare;
 quWork.ParamByName('NaklNo').AsInteger := NaklNo;
 quWork.Open;
 if quWork.RecordCount = 0 then
  begin
   Application.MessageBox('Создайте корректировку к накладной','Внимание!',MB_OK);
   exit;
  end
 else
   PrintNaklRetNds2011Svod(quWork.FieldByName('ReestrNo').AsInteger);
 finally
 quWork.Close;
 end;
end;

function TfmNaklR.EnableEditNaklR:Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 EnableEditNaklR:= dmDataModule.quGetUsersEnableEditNaklR.AsBoolean;
 dmDataModule.quGetUsers.close;
end;


procedure TfmNaklR.N30Click(Sender: TObject);
begin
 PrintList(3);
end;


procedure TfmNaklR.acShowFotoExecute(Sender: TObject);
begin
 ShowDocFoto(2,quNaklRNaklNo.AsInteger,'', (GetInfoDay(fmNaklR.quNaklRDateNakl.AsDateTime)=0) and fmNaklR.EnableEditNaklR);

end;

procedure TfmNaklR.mmo1Click(Sender: TObject);
var ListNakl:TStringList;
    i : integer;
begin
   if RxDBGrid1.SelectedRows.Count=0 then begin
    ShowMessage('Выделите накладные, по которым будут формироваться файлы');
    exit;
   end;
   ListNakl:=TStringList.Create;
   try
   for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     quNaklR.Bookmark:=RxDBGrid1.SelectedRows[i];
     ListNakl.Add(quNaklRNaklNo.AsString);
    end;
   ExportMMO(ListNakl);

   finally
   ListNakl.Free;
   end;
end;

procedure TfmNaklR.ExportEDI(TipDoc:integer);
var ListNakl:TStringList;
    i : integer;
begin
   ListNakl:=TStringList.Create;
   try
   if RxDBGrid1.SelectedRows.Count=0 then
     ListNakl.Add(quNaklRNaklNo.AsString)
   else
    for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
     begin
      quNaklR.Bookmark:=RxDBGrid1.SelectedRows[i];
      ListNakl.Add(quNaklRNaklNo.AsString);
     end;

   ExiteDocExport(ListNakl, TipDoc);

   finally
   ListNakl.Free;
   end;
end;

procedure TfmNaklR.N29Click(Sender: TObject);
begin
 ExportEDI(1);  // уведомление об отгрузке (DESADV)
end;

procedure TfmNaklR.eXite1Click(Sender: TObject);
begin
 ExportEDI(2);;    // подтверждение заказа (ORDRSP)
end;

procedure TfmNaklR.eXite2Click(Sender: TObject);
begin
 ExportEDI(3);    // счет (INVOICE)
end;

procedure TfmNaklR.acCreateNaklPTaraExecute(Sender: TObject);
var i : integer;
begin
 i:=GetInfoDay(quNaklRDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('Создание прихода невозможно! День '+quNaklRDateNakl.AsString+ ' не открыт!')
   else
    ShowMessage('Создание прихода невозможно! День '+quNaklRDateNakl.AsString+' закрыт!');
  end
 else
  ReturnTaraNamFromNaklR;
end;

procedure TfmNaklR.N31Click(Sender: TObject);
begin
 ExportEDI(4);  // уведомление об отгрузке (DESADV) с сохранением в файл
end;

procedure TfmNaklR.COMDOC6Click(Sender: TObject);
begin
 ExportEDI(5);  // Расходная накладная (COMDOC6)
end;

procedure TfmNaklR.N32Click(Sender: TObject);
begin
 ExportEDI(6);  // Расходная накладная (COMDOC6) с сохранением в файл
end;

procedure TfmNaklR.N33Click(Sender: TObject);
begin
 ExportEDI(7);
end;

end.
