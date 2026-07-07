unit EditNaklR0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, Grids, DBGrids,
  RXDBCtrl, Db, DBTables, RxDBComb, RxQuery, ActnList, Menus, ToolWin, inifiles;

type
  TfmEditNaklR = class(TForm)
    paTop: TPanel;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    paBottom: TPanel;
    deNom: TDBEdit;
    deDateNakl: TDBEdit;
    deName: TDBEdit;
    deSumma: TDBEdit;
    deSummaDolg: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quRashod: TRxQuery;
    quRashodTara: TQuery;
    dsRashod: TDataSource;
    dsRashodTara: TDataSource;
    quRashodNaklNo: TIntegerField;
    quRashodRasNo: TSmallintField;
    quRashodTovarNo: TSmallintField;
    RxDBGridTovar: TRxDBGrid;
    RxDBGrid1: TRxDBGrid;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraRasNo: TSmallintField;
    deSummaTara: TDBEdit;
    Label6: TLabel;
    UpdateRashod: TUpdateSQL;
    UpdateRashodTara: TUpdateSQL;
    quRashodTaraTaraNo: TSmallintField;
    deSummAll: TDBEdit;
    Label9: TLabel;
    lcBuhName: TDBLookupComboBox;
    Label10: TLabel;
    lcUserName: TDBLookupComboBox;
    cbLocked: TDBCheckBox;
    quRashodKol: TBCDField;
    quRashodKolBreak: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodBasePrice: TBCDField;
    quRashodPriceIn: TBCDField;
    quRashodNameTovar: TStringField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraKolDolg: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraKolBreak: TBCDField;
    lcSkladName: TDBLookupComboBox;
    lcSotrudName: TDBLookupComboBox;
    Label11: TLabel;
    Label12: TLabel;
    cbAsk: TDBCheckBox;
    quRashodSurPrice: TBCDField;
    quRashodPriceOutFirst: TBCDField;
    DBMemo1: TDBMemo;
    quRashodKolOpl: TBCDField;
    quRashodSkladNo: TSmallintField;
    ScrollBox1: TScrollBox;
    deDateOpl: TDBEdit;
    Label13: TLabel;
    lcVidNaklName: TDBLookupComboBox;
    Label8: TLabel;
    Image1: TImage;
    DBText1: TDBText;
    quRashodKolAdd: TBCDField;
    quRashodKolSub: TBCDField;
    quWork: TQuery;
    quRashodTaraKolSub: TBCDField;
    quRashodTaraKolAdd: TBCDField;
    quRashodSkladName: TStringField;
    quRashodColnPrice: TSmallintField;
    quRashodColnPriceName: TStringField;
    ActionList1: TActionList;
    acAddTovar: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDelTovar: TAction;
    N2: TMenuItem;
    Panel1: TPanel;
    cbOtdelNo: TRxDBComboBox;
    Label14: TLabel;
    quRashodTovarTip: TSmallintField;
    Label15: TLabel;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsNameContract: TStringField;
    quContractsFullNameContract: TStringField;
    imKPK: TImage;
    quRashodTaraKolOpl: TBCDField;
    quRashodPartyNo: TStringField;
    N3: TMenuItem;
    acEditParty: TAction;
    acAddPercent: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    quDocToDoc: TQuery;
    quDocToDocDocDNo: TIntegerField;
    quRashodTaraTipTara: TSmallintField;
    quRashodTaraNameTipTara: TStringField;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    acAddPak: TAction;
    ToolButton1: TToolButton;
    tbPrint: TToolButton;
    acPrintNaklLaser: TAction;
    PopupMenu3: TPopupMenu;
    MenuItem1: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    acPrintPaketDoc1: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    ActionList2: TActionList;
    acPrintNaklR: TAction;
    acPrintNalogNakl: TAction;
    acCheckSklad: TAction;
    acPrintSurprice: TAction;
    acPrintSchet: TAction;
    acPrintTT: TAction;
    acPrintPaketDoc: TAction;
    acZaberiJaschikiKozel: TAction;
    acPrintAct: TAction;
    N12: TMenuItem;
    quRashodSeriesNumber: TStringField;
    quRashodInventoryNumber: TStringField;
    acPrintNaklREquipment: TAction;
    N13: TMenuItem;
    acPrintTTNNew2: TAction;
    N14: TMenuItem;
    DBLookupComboBox1: TDBLookupComboBox;
    quRashodReasonNo: TSmallintField;
    quRashodReasonName: TStringField;
    quRashodTipNDS: TSmallintField;
    quRashodNameTipNDS: TStringField;
    quRashodTaraTipNDS: TSmallintField;
    quRashodTaraNameTipNDS: TStringField;
    lcServiceName: TDBLookupComboBox;
    N15: TMenuItem;
    N16: TMenuItem;
    procedure RxDBGridTovarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quRashodBeforePost(DataSet: TDataSet);
    procedure quRashodBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quRashodTaraNewRecord(DataSet: TDataSet);
    procedure quRashodTaraBeforePost(DataSet: TDataSet);
    procedure quRashodTaraAfterPost(DataSet: TDataSet);
    procedure quRashodTaraBeforeDelete(DataSet: TDataSet);
    procedure PageControl1Exit(Sender: TObject);
    procedure deNameDblClick(Sender: TObject);
    procedure deNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quRashodNewRecord(DataSet: TDataSet);
    procedure quRashodAfterPost(DataSet: TDataSet);
    procedure paTopExit(Sender: TObject);
    procedure paTopEnter(Sender: TObject);
    procedure cbOtdelNoEnter(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure ChangePost;
    procedure RxDBGridTovarTitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure tsTaraShow(Sender: TObject);
    procedure acAddTovarExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acDelTovarExecute(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure acEditPartyExecute(Sender: TObject);
    procedure acAddPercentExecute(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure acAddPakExecute(Sender: TObject);
    procedure acPrintNaklRExecute(Sender: TObject);
    procedure acPrintNalogNaklExecute(Sender: TObject);
    procedure acCheckSkladExecute(Sender: TObject);
    procedure acPrintSurpriceExecute(Sender: TObject);
    procedure acPrintSchetExecute(Sender: TObject);
    procedure acPrintTTExecute(Sender: TObject);
    procedure acPrintPaketDocExecute(Sender: TObject);
    procedure acZaberiJaschikiKozelExecute(Sender: TObject);
    procedure acPrintActExecute(Sender: TObject);
    procedure acPrintNaklREquipmentExecute(Sender: TObject);
    procedure acPrintTTNNew2Execute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure quRashodAfterEdit(DataSet: TDataSet);
    procedure quRashodTaraAfterEdit(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
  private
   DayClosed:Boolean;
   Rashod_OldValue, RashodTara_OldValue : currency;
   KolBreak_OldValue, KolSub_OldValue, KolAdd_OldValue : currency;
   KolBreakTara_OldValue, KolSubTara_OldValue, KolAddTara_OldValue : currency;
   PriceOut_OldValue : currency;
//   temp:string;
    { Private declarations }
  public
     function NoNaklTara(NaklNo:integer):integer;

    { Public declarations }
  end;

var
  fmEditNaklR: TfmEditNaklR;
  procedure EditNaklR;
implementation

uses NaklR0, data, Ostatok, TaraForPrih0, PostForRashod0, qrNaklTT0, NaklP0,
  MakeNaklRFromOrder0,PrintNaklR, OborotTovarBuh0, PrintNaklRNal0, zrCheckSklad0,
  GetSpravkaForPaketDoc0 ,  StrUtils, qrNaklNdsNew, qrCheckSklad0, qrSchet,
  otchets8, qunaklTTNew , PrintTTN0, NaklNDS2011,PrintDoc0;
{$R *.DFM}

procedure EditNaklR;
Var TT:integer;
    Ini: TIniFile;
begin
fmEditNaklR:=TfmEditNaklR.Create(Application);

If dmDataModule.BlockRashodEDIT = False Then
 begin
 If Data.CodeAccess <> 1 Then
   begin
    fmEditNaklR.ScrollBox1.Enabled:=false;
    fmEditNaklR.RxDBGridTovar.ReadOnly:=true;
    fmEditNaklR.RxDBGrid1.ReadOnly:=true;
    fmEditNaklR.Panel1.Enabled:=false;
    fmEditNaklR.RxDBGridTovar.PopupMenu:=nil;
    fmEditNaklR.RxDBGrid1.PopupMenu:=nil;

    fmEditNaklR.RxDBGridTovar.Options:=[dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
    fmEditNaklR.RxDBGrid1.Options:=[dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
   end
      else
          begin
           fmEditNaklR.ScrollBox1.Enabled:=true;
           fmEditNaklR.RxDBGridTovar.ReadOnly:=false;
           fmEditNaklR.RxDBGrid1.ReadOnly:=false;
           fmEditNaklR.Panel1.Enabled:=true;
           fmEditNaklR.RxDBGridTovar.PopupMenu:=fmEditNaklR.PopupMenu1;
           fmEditNaklR.RxDBGrid1.PopupMenu:=nil;
           fmEditNaklR.RxDBGridTovar.Options:=[dgEditing, dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
           fmEditNaklR.RxDBGrid1.Options:=[dgEditing,dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
           dmDataModule.BlockRashodEDIT:= True;
          end;
 end;


 //
 try
 //Редактировать партию можно только при первовом уровне доступа
 if data.CodeAccess = 1 then fmEditNaklR.acEditParty.Enabled := True
                        else fmEditNaklR.acEditParty.Enabled := False;
 // Проверка заркыт ли день
 fmEditNaklR.DayClosed:=(GetInfoDay(fmNaklR.quNaklRDateNakl.AsDateTime)<>0);

 // Если день закрыт, то нельзя изменить тип накладной (Касса, Банк, КАССА)
 if fmEditNaklR.DayClosed then fmEditNaklR.lcBuhName.ReadOnly := True;
 // Если день закрыт, то нельзя изменить тип тары
 if fmEditNaklR.DayClosed then fmEditNaklR.RxDBGrid1.Columns[8].ReadOnly := True;
 if fmEditNaklR.cbLocked.Checked then fmEditNaklR.RxDBGrid1.Columns[8].ReadOnly := True;
 // Высветить кнопку "Выписать ящики"
 fmEditNaklR.acAddPak.Visible :=
 //fmEditNaklR.bbTara.Visible :=
 AutoTara and ((CheckExistsPakTaraInNakl(fmNaklR.quNaklRNaklNo.AsInteger)
    and (not CheckExistsNaklTara(fmNaklR.quNaklRNaklNo.AsInteger))));
 fmEditNaklR.acAddPak.Enabled :=fmEditNaklR.acAddPak.Visible;
 fmEditNaklR.Image1.Visible:=(fmNaklR.quNaklRDiscountCardNo.AsString<>'');

 if (Data.CodeAccess<>1) then  fmEditNaklR.lcServiceName.Visible:=false;
 if (Data.CodeAccess<>1) and (fmNaklR.quNaklRBuh.AsInteger<>4) then
  begin
   fmEditNaklR.RxDBGridTovar.Columns[2].ReadOnly:=True;//Кол-во
   fmEditNaklR.RxDBGridTovar.Columns[3].ReadOnly:=True;//цена
   fmEditNaklR.RxDBGridTovar.Columns[7].ReadOnly:=True;//баз цена
   fmEditNaklR.RxDBGridTovar.Columns[8].ReadOnly:=True;//SurPrice
  end;

  with fmEditNaklR do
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
 if Data.CodeAccess>2 then
  begin
   fmEditNaklR.deDateNakl.ReadOnly:=True;
   fmEditNaklR.RxDBGridTovar.Columns[4].ReadOnly:=True;//KolBreak
   fmEditNaklR.lcSotrudName.ReadOnly:=True;
//   fmEditNaklR.deDateOpl.ReadOnly:=True;
//   fmEditNaklR.lcVidNaklName.ReadOnly := True;
  end;

 // Редактирование цен
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (dmDataModule.quGetUsersEnableChangePrice.AsBoolean) then
  begin
    fmEditNaklR.RxDBGridTovar.Columns[3].ReadOnly:=False;//цена
    fmEditNaklR.RxDBGridTovar.Columns[8].ReadOnly:=False;//:) цена
  end;
 fmEditNaklR.acAddPercent.Enabled := dmDataModule.quGetUsersEnableDiscount.AsBoolean and (not fmNaklR.quNaklRLocked.AsBoolean) and (not fmEditNaklR.DayClosed) ; // скидка
 dmDataModule.quGetUsers.close;
 //
 fmEditNaklR.SetReadOnly(fmNaklR.quNaklRLocked.AsBoolean or fmEditNaklR.DayClosed or (not fmNaklR.EnableEditNaklR));

 if fmNaklR.quNaklRFromKPK.AsBoolean then fmEditNaklR.imKPK.Visible := True
                                     else fmEditNaklR.imKPK.Visible := False;
 fmEditNaklR.quRashod.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 fmEditNaklR.quRashodTara.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 fmEditNaklR.quRashod.Open;
 fmEditNaklR.quRashodTara.Open;

 fmNaklR.quContracts.Close;
 fmNaklR.quContracts.ParamByName('PostNo').AsInteger:= fmNaklR.quNaklRPostNo.AsInteger;
 fmNaklR.quContracts.Open;


 if fmEditNaklR.quRashod.IsEmpty then
  fmEditNaklR.PageControl1.ActivePage:=fmEditNaklR.tsTara;
 if fmEditNaklR.ShowModal=mrOk then
  begin
   if fmNaklR.quNaklR.State in [dsEdit] then
    fmNaklR.quNaklR.Post;
   if fmEditNaklR.quRashod.State in [dsEdit,dsInsert] then
    fmEditNaklR.quRashod.Post;
   if fmEditNaklR.quRashodTara.State in [dsEdit,dsInsert] then
    fmEditNaklR.quRashodTara.Post;
   if (not fmNaklR.quNaklRLocked.AsBoolean) and (not fmEditNaklR.DayClosed) and(AutoTara and ((CheckExistsPakTaraInNakl(fmNaklR.quNaklRNaklNo.AsInteger)
    and (not CheckExistsNaklTara(fmNaklR.quNaklRNaklNo.AsInteger))))) then
      MakeNaklTaraFromNaklR(fmNaklR.quNaklRNaklNo.AsInteger);

    if (GetPostTTN(fmNaklR.quNaklRPostNo.AsInteger)) and
       (fmNaklR.quNaklRBuh.AsInteger <> 3) and
       (not (GetExistTTN(fmNaklR.quNaklRNaklNo.AsInteger))) then
       if Application.MessageBox('Необходима печать ТТН','Внимание',MB_YESNO or MB_DEFBUTTON2)=IDYES then
       Begin
       Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
       TT:=INI.ReadInteger('PRINTSETUP','BlankTT',0);
       Case TT of
     //   0:PrintNaklTT(fmNaklR.quNaklRNaklNo.AsInteger);
        0,1,2:PrintNaklTTNew2(fmNaklR.quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
       end;
       end;
  end
 else
  begin
   if fmNaklR.quNaklR.State in [dsEdit] then
    fmNaklR.quNaklR.Cancel;
   if fmEditNaklR.quRashod.State in [dsEdit,dsInsert] then
    fmEditNaklR.quRashod.Cancel;
   if fmEditNaklR.quRashodTara.State in [dsEdit,dsInsert] then
    fmEditNaklR.quRashodTara.Cancel;
  end

 finally
 fmEditNaklR.quRashod.Close;
 fmEditNaklR.quRashodTara.Close;
 fmEditNaklR.quContracts.Close;
 dmDataModule.BlockRashodEDIT:= True;
 fmEditNaklR.Free;
 end;
end;

procedure TfmEditNaklR.RxDBGridTovarKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
// if (fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (dmDataModule.BlockRashodEDIT = False)) then fmEditNaklR.temp:='T' else fmEditNaklR.Temp:='F';
// ShowMessage(fmEditNaklR.temp);

 case Key of
  VK_DELETE:if not (quRashod.State in [dsEdit,dsInsert]) then
             begin
             if (fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (dmDataModule.BlockRashodEDIT = False) or (not fmNaklR.EnableEditNaklR)) then
              exit;
             Key:=0;
             AcDelTovar.Execute;
             end;
  VK_INSERT:begin
             Key:=0;
             if (fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (dmDataModule.BlockRashodEDIT = False) or (not fmNaklR.EnableEditNaklR)) then
              exit;
             acAddTovar.Execute;
            end
 end;


end;

procedure TfmEditNaklR.quRashodBeforePost(DataSet: TDataSet);
var StrMessage:string;
begin
 if quRashod.State in [dsInsert] then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(RasNo) RasNo from Rashod where NaklNo=:NaklNo');
   dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
   dmDataModule.quWork.Open;
   quRashodRasNo.AsInteger:=dmDataModule.quWork.FieldByName('RasNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateRashod.Apply(ukInsert);

   if (fmNaklR.quNaklRBuh.AsInteger <> 4)  then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,1)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Добавлена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                             ' (код '+quRashodTovarNo.AsString+')'+ '   Кол-во '+quRashodKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end
  end
 else
  begin
   try
   UpdateRashod.Apply(ukModify);
   except
   on E: EDatabaseError do
    begin
     StrMessage:='Ошибка изменения расхода';
     if Pos('CK_Rashod',E.Message)<>0 then
      StrMessage:='Изменение невозможно, количество недовоза (боя) не может быть больше, чем количество расхода';
     if Pos('CK_Rashod_KolRet',E.Message) <>0 then
      StrMessage:='Изменение невозможно, по данной позиции уже проведен возврат от покупателя';
     if Pos('Позиция была пробита через РРО',E.Message) <>0 then
      StrMessage:=E.Message;

     raise EDatabaseError.Create(StrMessage);
    end;
   end;

   if (fmNaklR.quNaklRBuh.AsInteger <> 4) then
    begin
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
      end;

     if (KolBreak_OldValue <> quRashodKolBreak.AsCurrency) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
       quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
       quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                               ' (код '+quRashodTovarNo.AsString+')'+
                                               '   Кол-во боя c '+ FloatToStr(KolBreak_OldValue)+ ' на '+quRashodKolBreak.AsString;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
       quWork.Close;
      end;

     if (KolSub_OldValue <> quRashodKolSub.AsCurrency) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
       quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
       quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                               ' (код '+quRashodTovarNo.AsString+')'+
                                               '   Кол-во недовоза c '+ FloatToStr(KolSub_OldValue)+ ' на '+quRashodKolSub.AsString;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
       quWork.Close;
      end ;

     if (KolAdd_OldValue <> quRashodKolAdd.AsCurrency) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
       quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
       quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                               ' (код '+quRashodTovarNo.AsString+')'+
                                               '   Кол-во излишка c '+ FloatToStr(KolAdd_OldValue)+ ' на '+quRashodKolAdd.AsString;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
       quWork.Close;
      end ;

     if (PriceOut_OldValue <> quRashodPriceOut.AsCurrency) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
       quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
       quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                               ' (код '+quRashodTovarNo.AsString+')'+
                                               '   Цена c '+ FloatToStr(PriceOut_OldValue)+ ' на '+quRashodPriceOut.AsString;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
       quWork.Close;
      end ;

    end;
  end;
end;

procedure TfmEditNaklR.quRashodBeforeDelete(DataSet: TDataSet);
var StrMessage:string;
begin
 try
 UpdateRashod.Apply(ukDelete);
 except
  on E: EDatabaseError do
   begin
    StrMessage:='Ошибка удаления в расходной накладной';
    if Pos('FK_RashodRet_Rashod',E.Message) <>0 then
     StrMessage:='Удаление невозможно, по данной позиции уже проведен возврат от покупателя';
    raise EDatabaseError.Create(StrMessage);
   end;
 end;

 if (fmNaklR.quNaklRBuh.AsInteger <> 4) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,2)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quRashodRasNo.AsString+ '  '+quRashodNameTovar.AsString+
                                           ' (код '+quRashodTovarNo.AsString+')'+'   Кол-во '+quRashodKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;
  end;
end;

procedure TfmEditNaklR.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 PrihTara:TPrihTara;
begin

 case Key of
  VK_DELETE:if not (quRashodTara.State in [dsEdit,dsInsert]) then
             begin
              Key:=0;
             if (fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (dmDataModule.BlockRashodEDIT = false) or (not fmNaklR.EnableEditNaklR)) then
              exit;
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
               quRashodTara.Delete;
             end;

  VK_INSERT:begin
             Key:=0;
             if (fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (dmDataModule.BlockRashodEDIT = false) or (not fmNaklR.EnableEditNaklR)) then
              exit;
             PrihTara:=PrihodTara(quRashodTaraTipTara.AsInteger);
             if PrihTara.TaraNo>0 then
              begin

               quRashodTara.Append;
               quRashodTaraTaraNo.AsInteger:=PrihTara.TaraNo;
               quRashodTaraKol.AsFloat:=PrihTara.Kol;
               quRashodTaraPrice.AsFloat:=PrihTara.PriceIn;
               quRashodTaraKolDolg.AsFloat:=PrihTara.Kol;
               quRashodTaraNameTara.AsString:=PrihTara.NameTara;
               quRashodTaraTipTara.AsInteger:=PrihTara.TipTara;
               quRashodTaraTipNDS.AsInteger :=PrihTara.TipNDS;
               quRashodTara.Post;
              end;
            end;
 end;

end;

procedure TfmEditNaklR.quRashodTaraNewRecord(DataSet: TDataSet);
begin
 quRashodTaraNaklNo.AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 quRashodTaraKolBreak.AsFloat:=0;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Max(RasNo) RasNo from RashodTara where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 quRashodTaraRasNo.AsInteger:=dmDataModule.quWork.FieldByName('RasNo').AsInteger+1;
 dmDataModule.quWork.Close;
 quRashodTaraKolAdd.AsCurrency:=0;
 quRashodTaraKolSub.AsCurrency:=0;
 quRashodTaraKolBreak.AsCurrency:=0;
end;

procedure TfmEditNaklR.quRashodTaraBeforePost(DataSet: TDataSet);
var StrMessage: string;
begin
 if quRashodTara.State in [dsInsert] then
  begin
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
   try
   UpdateRashodTara.Apply(ukModify);
   except
   on E: EDatabaseError do
    begin
     StrMessage:='Ошибка изменения расхода тары';
     if Pos('CK_RashodTara',E.Message)<>0 then
      StrMessage:='Изменение невозможно, количество недовоза (боя) не может быть больше, чем количество расхода';
     raise EDatabaseError.Create(StrMessage);
    end;
   end;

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
    end;

   if (KolBreakTara_OldValue <> quRashodTaraKolBreak.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                             ' (код '+quRashodTaraTaraNo.AsString+')'+
                                             '   Кол-во боя c '+ FloatToStr(KolBreakTara_OldValue)+ ' на '+quRashodTaraKolBreak.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;

   if (KolSubTara_OldValue <> quRashodTaraKolSub.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                             ' (код '+quRashodTaraTaraNo.AsString+')'+
                                             '   Кол-во недовоза c '+ FloatToStr(KolSubTara_OldValue)+ ' на '+quRashodTaraKolSub.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;

   if (KolAddTara_OldValue <> quRashodTaraKolAdd.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (2, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quRashodTaraRasNo.AsString+ '  '+quRashodTaraNameTara.AsString+
                                             ' (код '+quRashodTaraTaraNo.AsString+')'+
                                             '   Кол-во излишков c '+ FloatToStr(KolAddTara_OldValue)+ ' на '+quRashodTaraKolAdd.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;

  end;
end;

procedure TfmEditNaklR.quRashodTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklR.ParamByName('@NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklR.Open;
 fmNaklR.quNaklR.Edit;
 fmNaklR.quNaklRSummaTara.AsFloat:=dmDataModule.spGetSummaNaklRSummaTara.AsCurrency;
 fmNaklR.quNaklRSummaDolg.AsFloat:=dmDataModule.spGetSummaNaklRSummaDolg.AsCurrency;
 fmNaklR.quNaklRSumma.AsFloat:=dmDataModule.spGetSummaNaklRSummaOut.AsCurrency;
 fmNaklR.quNaklR.Post;
 dmDataModule.spGetSummaNaklR.Close;
end;

procedure TfmEditNaklR.quRashodTaraBeforeDelete(DataSet: TDataSet);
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

procedure TfmEditNaklR.PageControl1Exit(Sender: TObject);
begin
 if fmNaklR.quNaklR.State in [dsInsert,dsEdit] then
  fmNaklR.quNaklR.Post;
end;

procedure TfmEditNaklR.deNameDblClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmEditNaklR.deNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
   Key:=0;
   deNameDblClick(nil);
  end;

end;

procedure TfmEditNaklR.quRashodNewRecord(DataSet: TDataSet);
begin
 quRashodNaklNo.AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 quRashodKolBreak.AsCurrency:=0;
end;

procedure TfmEditNaklR.quRashodAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklR.ParamByName('@NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklR.Open;
 fmNaklR.quNaklR.Edit;
 fmNaklR.quNaklRSummaDolg.AsCurrency:=dmDataModule.spGetSummaNaklRSummaDolg.AsCurrency;
 fmNaklR.quNaklRSumma.AsCurrency:=dmDataModule.spGetSummaNaklRSummaOut.AsCurrency;
 fmNaklR.quNaklRSummaBreak.AsCurrency:=dmDataModule.spGetSummaNaklRSummaBreak.AsCurrency;
 fmNaklR.quNaklRSummaTara.AsCurrency:=dmDataModule.spGetSummaNaklRSummaTara.AsCurrency;

 fmNaklR.quNaklR.Post;
 dmDataModule.spGetSummaNaklR.Close;
end;

procedure TfmEditNaklR.paTopExit(Sender: TObject);
begin
 try
 if fmNaklR.quNaklR.State in [dsEdit,dsInsert] then
  fmNaklR.quNaklR.Post;
 except
 on E : Exception do
  begin
   ShowMessage(E.Message);
   deNom.SetFocus;
  end;
 end;
 SetReadOnly(fmNaklR.quNaklRLocked.AsBoolean or DayClosed or (not fmNaklR.EnableEditNaklR));
end;

procedure TfmEditNaklR.paTopEnter(Sender: TObject);
begin
 //lcSkladName.ReadOnly:=not quRashod.IsEmpty;
end;

procedure TfmEditNaklR.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quRashodTara.IsEmpty;
end;

procedure TfmEditNaklR.SetReadOnly(ReadOnly:boolean);
begin
 fmEditNaklR.deDateNakl.ReadOnly := ReadOnly;
 fmEditNaklR.RxDBGridTovar.ReadOnly := ReadOnly;
 fmEditNaklR.RxDBGridTovar.Columns[7].ReadOnly := ReadOnly; // колонка причина
 fmEditNaklR.RxDBGridTovar.Columns[16].ReadOnly := ReadOnly; // колонка тип НДС товар
 fmEditNaklR.RxDBGrid1.Columns[9].ReadOnly := ReadOnly; // колонка тип НДС тара
 fmEditNaklR.RxDBGrid1.ReadOnly := ReadOnly;
 fmEditNaklR.lcBuhName.ReadOnly := ReadOnly;
 fmEditNaklR.deNom.ReadOnly := ReadOnly;
// fmEditNaklR.deDateOpl.ReadOnly := ReadOnly;
// fmEditNaklR.lcUserName.ReadOnly := ReadOnly;
 fmEditNaklR.lcSkladName.ReadOnly := ReadOnly;
// fmEditNaklR.lcSotrudName.ReadOnly := ReadOnly;
 fmEditNaklR.lcVidNaklName.ReadOnly := ReadOnly;
// fmEditNaklR.cbContract.ReadOnly := ReadOnly;
 if (Data.CodeAccess<>1) or (not fmNaklR.EnableEditNaklR) then
  begin
   fmEditNaklR.RxDBGridTovar.Columns[16].ReadOnly := True; // колонка тип НДС товар
   fmEditNaklR.RxDBGrid1.Columns[9].ReadOnly := True; // колонка тип НДС тара
  end;
 if (not fmNaklR.EnableEditNaklR) then
  begin
   fmEditNaklR.deDateOpl.ReadOnly := True;
   fmEditNaklR.cbLocked.ReadOnly := True;
   fmEditNaklR.cbAsk.ReadOnly := True;
   fmEditNaklR.DBMemo1.ReadOnly := True;
   fmEditNaklR.DBLookupComboBox1.ReadOnly := True;
   fmEditNaklR.lcSotrudName.ReadOnly := True;
  end;

end;

procedure TfmEditNaklR.ChangePost;
var
 RetPostForRashod:TRetPostForRashod;
 lSum : Boolean;
 //StrMessage : string;
 Info:TRInfoAddressPost;
begin
 fmEditNaklR.bbOk.SetFocus;
 if (fmNaklR.quNaklRLocked.AsBoolean) or (Data.CodeAccess<>1) or (not fmNaklR.EnableEditNaklR) then exit;
 RetPostForRashod:=PostForRashod(0);
 lSum := False;

 if CheckAllLocksForOrderNew(-1, RetPostForRashod.PostNo, RetPostForRashod.AddressNo,1,true,Info,lSum  ) then exit;

 {if LockKASSANaklR(RetPostForRashod.AddressNo,
                   RetPostForRashod.PostNo,
                   RetPostForRashod.SotrudNo, lSum, True, StrMessage) then  exit;

 if not CheckDolg(RetPostForRashod.PostNo,
              RetPostForRashod.AddressNo,
              RetPostForRashod.SotrudNo,lSum, True, StrMessage, -1 ) then exit;
  }
 if RetPostForRashod.PostNo>0 then
  begin
   if not (fmNaklR.quNaklR.State in [dsEdit,dsInsert]) then
    fmNaklR.quNaklR.Edit;
    fmNaklR.quNaklRPostNo.AsInteger:=RetPostForRashod.PostNo;
    fmNaklR.quNaklRNamePost.AsString:=RetPostForRashod.NamePost;
    fmNaklR.quNaklRAddressNo.AsInteger:=RetPostForRashod.AddressNo;
    fmNaklR.quNaklRAddress.AsString:= RetPostForRashod.Address;
    fmNaklR.quNaklRContractNo.AsInteger:=0;
    {
    quContracts.Close;
     quContracts.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
    quContracts.Open;
    cbContract.Items.Clear;
    cbContract.Values.Clear;
    if not quContracts.Eof then fmNaklR.quNaklRContractNo.AsInteger := quContractsContractNo.AsInteger;
    while not quContracts.Eof do
     begin
       cbContract.Items.Add(quContractsFullNameContract.AsString);
       cbContract.Values.Add(quContractsContractNo.AsString);
       quContracts.Next;
     end;}
  end;
   if lSum then
    begin
     deName.Font.Color:=clRed;
     deName.Font.Style:=deName.Font.Style+[fsBold];
    end;
end;

procedure TfmEditNaklR.RxDBGridTovarTitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 RasNo:SmallInt;
begin
 Screen.Cursor:=crDefault;
 RasNo:=quRashodRasNo.AsInteger;
 quRashod.Close;
 case ACol of
  0:quRashod.MacroByName('_order').AsString:='RasNo';
  1:quRashod.MacroByName('_order').AsString:='NameTovar';
  2:quRashod.MacroByName('_order').AsString:='Kol,NameTovar';
 end;
 quRashod.Open;
 quRashod.Locate('RasNo',RasNo,[]);
 Screen.Cursor:=crHourGlass;
end;

procedure TfmEditNaklR.tsTaraShow(Sender: TObject);
begin
 quRashodTara.Close;
 quRashodTara.Open;
end;

procedure TfmEditNaklR.acAddTovarExecute(Sender: TObject);
var
 Ost:TOstRet;
 ListTovar:TList;
 i:integer;
begin
 ListTovar:=TList.Create;
 if fmNaklR.quNaklRLocked.AsBoolean or DayClosed then
  exit;
 try
 if fmNaklR.quNaklRBuh.AsInteger=4 then
  OstatokBuhForRashod(fmNaklR.quNaklRDateNakl.AsDateTime,ListTovar)
 else
  GetOstatok(fmNaklR.quNaklRColnPrice.AsInteger,
             fmNaklR.quNaklRServiceNo.AsInteger,
             fmNaklR.quNaklRSkladNo.AsInteger,
             fmNaklR.quNaklRBuh.AsInteger,
             fmNaklR.quNaklRPostNo.AsInteger,
             False,1,
             ListTovar);

 for i:=0 to ListTovar.Count-1 do
  begin
   Ost:=POstRet(ListTovar[i])^;
   if (Ost.TovarNo>0)  then
    begin
     quRashod.Append;
     quRashodTovarNo.AsInteger:=Ost.TovarNo;
     quRashodKol.AsFloat:=Ost.Kol;
     quRashodPriceOut.AsFloat:=Ost.Price;
     quRashodBasePrice.AsFloat:=Ost.BasePrice;
     quRashodPriceIn.AsFloat:=Ost.AvgPriceIn;
     quRashodNameTovar.AsString:=Ost.NameTovar;
     quRashodPriceOutFirst.AsFloat:=Ost.Price;
     quRashodSurPrice.AsFloat:=Ost.SurPrice;
     quRashodSkladNo.AsInteger:=Ost.SkladNo;
     quRashodColnPrice.AsInteger:=Ost.ColnPrice;
     quRashodTovarTip.AsInteger:=Ost.TovarTip;
     quRashodPartyNo.AsString:=Ost.PartyNo;
     quRashodInventoryNumber.AsString:=Ost.InventoryNumber;
     quRashodSeriesNumber.AsString:=Ost.SeriesNumber;
     quRashodTipNDS.AsInteger:=Ost.TipNDS;
     quRashod.Post;
    end;
  end;
 finally
 for i:=0 to ListTovar.Count-1 do
  FreeMem(POstRet(ListTovar[i]));
 ListTovar.Free;
 end;

end;

procedure TfmEditNaklR.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acAddTovar.Enabled:=not (fmNaklR.quNaklRLocked.AsBoolean or DayClosed);
 acDelTovar.Enabled:=(not fmNaklR.quNaklRLocked.AsBoolean) and (not quRashod.IsEmpty) and (not DayClosed);

end;

procedure TfmEditNaklR.acDelTovarExecute(Sender: TObject);
begin
if fmNaklR.quNaklRLocked.AsBoolean or DayClosed then
   exit;
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  quRashod.Delete;
end;

procedure TfmEditNaklR.Panel1Exit(Sender: TObject);
begin
 if fmNaklR.quNaklR.State in [dsInsert,dsEdit] then
  fmNaklR.quNaklR.Post;
end;

procedure TfmEditNaklR.acEditPartyExecute(Sender: TObject);
var s : string;
begin
   s := quRashodPartyNo.AsString;
  if InputQuery('Введите название партии', ' > ', s) then
   begin
    quRashod.Edit;
     quRashodPartyNo.AsString := s;
    quRashod.Post;
   end;
end;

procedure TfmEditNaklR.acAddPercentExecute(Sender: TObject);
var
 S:string;
 Percent:Currency;
begin
 S:=format('%.2f',[0.00]);
 if InputQuery('Надбавка','Введите % надбавки',S) then
  begin
   Percent:=StrToFloat(S);
   if Percent<>0 then
    begin
     Screen.Cursor:=crHourGlass;
   {  quWork.SQL.Clear;
     quWork.SQL.Add('update Rashod set PriceOut=CONVERT(Decimal(10,2),PriceOut*(( :Percent /100)+1)) where NaklNo=:NaklNo');
     quWork.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
     quWork.ParamByName('Percent').AsCurrency:=Percent;
     quWork.ExecSQL;
     quRashod.Close;
     quRashod.Open;     }
     quRashod.First;
     while not quRashod.Eof do
      begin
       quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT CONVERT(Decimal(10,2), :PriceOut *(( :Percent /100)+1)) as NewPriceOut');   // округление не функциями delphi
       quWork.ParamByName('PriceOut').AsCurrency:=quRashodPriceOut.AsCurrency;
       quWork.ParamByName('Percent').AsCurrency:=Percent;
       quWork.Open;

       quRashod.Edit;
       quRashodPriceOut.AsCurrency:=quWork.FieldByName('NewPriceOut').AsCurrency;
       quRashod.Post;
       quRashod.Next;
      end;
    { quRashod.Edit;
     quRashod.Post;}
     Screen.Cursor:=crDefault;
    end;
  end;
end;

procedure TfmEditNaklR.N5Click(Sender: TObject);
begin
  if data.CodeAccess < 3 then
  with dmDataModule do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add(' Select NaklP.NaklNo from NaklP,Prihod '+
                     ' Where NaklP.NaklNo=Prihod.NaklNo and '+
                     '       Prihod.PartyNo = :PartyNo');
      quWork.Prepare;
      quWork.ParamByName('PartyNo').AsString := fmEditNaklR.quRashodPartyNo.AsString;
      quWork.Open;
      EditNaklPEx(quWork.FieldByName('NaklNo').AsInteger);
      quWork.Close;
      quWork.SQL.Clear;
    end;
end;

function TfmEditNaklR.NoNaklTara(NaklNo: integer): integer;
begin
  quDocToDoc.Close;
  quDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
  quDocToDoc.Open;
  if quDocToDoc.RecordCount > 0 then Result := quDocToDocDocDNo.AsInteger
                                else Result := 0;
end;


procedure TfmEditNaklR.acAddPakExecute(Sender: TObject);
begin
  MakeNaklTaraFromNaklR(fmNaklR.quNaklRNaklNo.AsInteger);
   acAddPak.Visible := AutoTara and ((CheckExistsPakTaraInNakl(fmNaklR.quNaklRNaklNo.AsInteger)
    and (not CheckExistsNaklTara(fmNaklR.quNaklRNaklNo.AsInteger))));
   acAddPak.Enabled :=  acAddPak.Visible
end;

procedure TfmEditNaklR.acPrintNaklRExecute(Sender: TObject);
begin
 PrintNaklRGlobal_Fr(fmNaklR.quNaklRNaklNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,false);

{ if fmNaklR.quNaklRBuh.AsInteger=3 then
  PrintNaklRNakl(fmNaklR.quNaklRNaklNo.AsInteger)
 else
  PrintNaklRFR(fmNaklR.quNaklRNaklNo.AsInteger);}
end;

procedure TfmEditNaklR.acPrintNalogNaklExecute(Sender: TObject);
begin
 //PrintNaklNdsNew(fmNaklR.quNaklRNaklNo.AsInteger);
 //  PrintNaklNds2011(fmNaklR.quNaklRNaklNo.AsInteger);
  if fmNaklR.quNaklRNalogNom.AsString = '' then
  begin
   Application.MessageBox('Создайте налоговую накладную к данной расходной','Внимание',MB_OK);
   exit;
  end;
 PrintNaklNds2011Svod(fmNaklR.quNaklRReestrNo.AsInteger);


end;

procedure TfmEditNaklR.acCheckSkladExecute(Sender: TObject);
begin
  PrintCheckSkladFRF(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintSurpriceExecute(Sender: TObject);
begin
  PrintSurprice(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintSchetExecute(Sender: TObject);
begin
   PrintSchet(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintTTExecute(Sender: TObject);
begin
  PrintNaklTT(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintPaketDocExecute(Sender: TObject);
begin
 PrintPaketDoc(fmNaklR.quNaklRNaklNo.AsInteger)
end;

procedure TfmEditNaklR.acZaberiJaschikiKozelExecute(Sender: TObject);
begin
   PrintNaklPak(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintActExecute(Sender: TObject);
begin
 PrintNaklRAsActR(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintNaklREquipmentExecute(Sender: TObject);
begin
 PrintNaklRGlobal_Fr(fmNaklR.quNaklRNaklNo.AsInteger, data.DataBaseName, true, '', data.UserNo,PathFr3,true,true,true,true,true);
 //PrintNaklREquipment(fmNaklR.quNaklRNaklNo.AsInteger);
end;

procedure TfmEditNaklR.acPrintTTNNew2Execute(Sender: TObject);
begin
  PrintNaklTTNew2(fmNaklR.quNaklRNaklNo.AsInteger,data.DataBaseName,PathFr3,true,true);
end;

procedure TfmEditNaklR.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
 {if not(fmEditNaklR.DayClosed) then
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select * from Rashod where NaklNo=:NaklNo and (ISNULL(KolSub,0)+ISNULL(KolAdd,0)) > 0 and ReasonNo is null');
   quWork.ParamByName('NaklNo').AsInteger:=fmNaklR.quNaklRNaklNo.AsInteger;
   quWork.Open;
   if not quWork.IsEmpty then
    Application.MessageBox('Не указана причина излишка / недовоза', 'Внимание!', MB_ICONWARNING);
   quWork.Close;
   quWork.SQL.Clear;
  end;
   }
end;

procedure TfmEditNaklR.quRashodAfterEdit(DataSet: TDataSet);
begin
 Rashod_OldValue :=  quRashodKol.AsCurrency;
 KolBreak_OldValue := quRashodKolBreak.AsCurrency;
 KolSub_OldValue := quRashodKolSub.AsCurrency;
 KolAdd_OldValue := quRashodKolAdd.AsCurrency;
 PriceOut_OldValue := quRashodPriceOut.asCurrency;
end;

procedure TfmEditNaklR.quRashodTaraAfterEdit(DataSet: TDataSet);
begin
 RashodTara_OldValue :=  quRashodTaraKol.AsCurrency;
 KolBreakTara_OldValue := quRashodTaraKolBreak.AsCurrency;
 KolSubTara_OldValue := quRashodTaraKolSub.AsCurrency;
 KolAddTara_OldValue := quRashodTaraKolAdd.AsCurrency;

end;

procedure TfmEditNaklR.FormCreate(Sender: TObject);
begin
 if fmNaklR.quNaklRLocked.AsBoolean = false then
  begin
   if data.EnableLockDoc then cbLocked.Enabled:= true else cbLocked.Enabled:= false;
  end
 else
   if data.EnableUnLockDoc then cbLocked.Enabled:= true else cbLocked.Enabled:= false;

end;

procedure TfmEditNaklR.N15Click(Sender: TObject);
begin
 PrintNaklRAsActCarlsberg(fmNaklR.quNaklRNaklNo.AsInteger);     // акт приемки-передачи Карлсберг
end;

procedure TfmEditNaklR.N16Click(Sender: TObject);
begin
 PrintDopCarlsberg(fmNaklR.quNaklRNaklNo.AsInteger);     // адополнительное соглашение на оборудование Карлсберг
end;

end.
