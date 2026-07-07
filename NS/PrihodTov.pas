unit PrihodTov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, Mask, ExtCtrls, Buttons,
  DBTables, ComCtrls, RxDBComb, ToolEdit, RXDBCtrl, ActnList, Menus;


type
  TfmPrihodTov = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    EditDate: TDBEdit;
    Label4: TLabel;
    EditSumma: TDBEdit;
    Label5: TLabel;
    EditSummaDolg: TDBEdit;
    paTop: TPanel;
    paBottom: TPanel;
    bbOK: TBitBtn;
    bbcancel: TBitBtn;
    bbPrint: TBitBtn;
    edNom: TDBEdit;
    lcBuh: TDBLookupComboBox;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    deSumTara: TDBEdit;
    Label2: TLabel;
    deSummaAll: TDBEdit;
    Label6: TLabel;
    RxDBComboBox1: TRxDBComboBox;
    lcVidName: TDBLookupComboBox;
    Label7: TLabel;
    quNaklP: TQuery;
    dsNaklP: TDataSource;
    UpdateNaklP: TUpdateSQL;
    quNaklPNaklNo: TIntegerField;
    quNaklPNom: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPBuh: TSmallintField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPSumma: TBCDField;
    quNaklPSummaTara: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPName: TStringField;
    quVidNaklP: TQuery;
    quVidNaklPVidNaklNo: TSmallintField;
    quVidNaklPVidNaklName: TStringField;
    quNaklPVidNaklName: TStringField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quNaklPBuhName: TStringField;
    quNaklPSummaAll: TBCDField;
    deNamePost: TDBEdit;
    Label8: TLabel;
    quNaklPServiceNo: TSmallintField;
    quNaklPPostNo: TSmallintField;
    quWork: TQuery;
    quPrihod: TQuery;
    dsPrihod: TDataSource;
    quPrihodNaklNo: TIntegerField;
    quPrihodPrihNo: TSmallintField;
    quPrihodTovarNo: TSmallintField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodKolBreak: TBCDField;
    quPrihodNameTovar: TStringField;
    UpdatePrihod: TUpdateSQL;
    quNaklPTipTara: TSmallintField;
    quPrihodTara: TQuery;
    dsPrihodTara: TDataSource;
    UpdatePrihodTara: TUpdateSQL;
    quPrihodTaraNaklNo: TIntegerField;
    quPrihodTaraPrihNo: TSmallintField;
    quPrihodTaraTaraNo: TSmallintField;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraKolDolg: TBCDField;
    quPrihodTaraPrice: TBCDField;
    quPrihodTaraNameTara: TStringField;
    quNaklPSummaDolgTara: TBCDField;
    quNaklPUserNo: TSmallintField;
    quNaklPOtdelNoTara: TSmallintField;
    cbOtdelNo: TDBLookupComboBox;
    quPrihodPriceOut: TBCDField;
    quPrihodPriceOut3: TBCDField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quNaklPSkladNo: TSmallintField;
    lcSkladName: TDBLookupComboBox;
    Label10: TLabel;
    quNaklPSkladName: TStringField;
    quNaklPNameOtdelTara: TStringField;
    cbPriceWithoutNDS: TCheckBox;
    quPrihodExpDate: TDateTimeField;
    quPrihodSurPriceIn: TBCDField;
    quNaklPContractNo: TSmallintField;
    Label11: TLabel;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsNameContract: TStringField;
    quContractsFullNameContract: TStringField;
    quNaklPFullNameContract: TStringField;
    cbContract: TRxDBComboBox;
    quPrihodPrice0: TBCDField;
    quPrihodPartyNo: TStringField;
    Panel2: TPanel;
    Label9: TLabel;
    Label14: TLabel;
    lcbExpeditor: TDBLookupComboBox;
    lbExpeditor: TLabel;
    quExpeditors: TQuery;
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    quNaklPExpeditorNo: TSmallintField;
    quNaklPlcExpeditor: TStringField;
    quExpeditorsPhone: TStringField;
    quExpeditorsDescription: TStringField;
    quPrihodTaraNo: TSmallintField;
    quPrihodNameTara: TStringField;
    ActionList1: TActionList;
    acAddTovar: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acAddTara: TAction;
    acDelTovar: TAction;
    acDelTovar1: TMenuItem;
    acDelTara: TAction;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    quNaklPAskSpravka: TStringField;
    Label12: TLabel;
    deAskSpravka: TDBEdit;
    N4: TMenuItem;
    quNaklPAddressNo: TSmallintField;
    quAddressPost: TQuery;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    quNaklPAddress: TStringField;
    lcAddress: TDBLookupComboBox;
    lbAddress: TLabel;
    quPrihodSeriesNumber: TStringField;
    quPrihodInventoryNumber: TStringField;
    quPrihodTipNDS: TSmallintField;
    quPrihodTaraTipNDS: TSmallintField;
    procedure ScrollBoxExit(Sender: TObject);
    procedure bbOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbPrintClick(Sender: TObject);
    procedure bbcancelClick(Sender: TObject);
    procedure DBGrid2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklPCalcFields(DataSet: TDataSet);
    procedure quNaklPNewRecord(DataSet: TDataSet);
    procedure quNaklPBeforePost(DataSet: TDataSet);
    procedure deNamePostEnter(Sender: TObject);
    procedure quPrihodBeforePost(DataSet: TDataSet);
    procedure quPrihodAfterPost(DataSet: TDataSet);
    procedure quPrihodNewRecord(DataSet: TDataSet);
    procedure quPrihodBeforeDelete(DataSet: TDataSet);
    procedure quPrihodTaraBeforePost(DataSet: TDataSet);
    procedure quPrihodTaraBeforeDelete(DataSet: TDataSet);
    procedure quPrihodTaraNewRecord(DataSet: TDataSet);
    procedure quPrihodTaraAfterPost(DataSet: TDataSet);
    procedure quNaklPBeforeDelete(DataSet: TDataSet);
    procedure paTopEnter(Sender: TObject);
    procedure cbOtdelNoEnter(Sender: TObject);
    procedure cbOtdelNoExit(Sender: TObject);
    procedure RxDBComboBox1Exit(Sender: TObject);
    procedure deNamePostClick(Sender: TObject);
    procedure acAddTovarExecute(Sender: TObject);
    procedure acAddTaraExecute(Sender: TObject);
    procedure acDelTovarExecute(Sender: TObject);
    procedure acDelTaraExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure N4Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure quPrihodAfterEdit(DataSet: TDataSet);
    procedure quPrihodTaraAfterEdit(DataSet: TDataSet);
    procedure quNaklPAfterEdit(DataSet: TDataSet);
  private
    { private declarations }
    Prihod_OldValue, PrihodTara_OldValue : currency;
    DateNakl_OldValue: TDateTime;
    procedure ChangePost;
  public
    { public declarations }
  end;

var
  fmPrihodTov: TfmPrihodTov;
  procedure PrihodTovar(OnlyTara:boolean);
implementation

uses data, InputPlatR, TovarPrih, TaraForPrih0, qrNaklP0, post,
  ContractAppendixForPrihod0, CopyNaklPToNaklR0, WriteHistoryDoc0;

{$R *.DFM}

procedure PrihodTovar(OnlyTara:boolean);
begin
 fmPrihodTov:=TfmPrihodTov.Create(Application);
 try
 fmPrihodTov.PageControl1.ActivePage:=fmPrihodTov.tsTovar;
 if OnlyTara then
  begin
   fmPrihodTov.PageControl1.ActivePage:=fmPrihodTov.tsTara;
   fmPrihodTov.tsTovar.Visible:=False;
   fmPrihodTov.tsTovar.TabVisible:=False;
  end;

 fmPrihodTov.lbExpeditor.Visible:=OnlyTara;
 fmPrihodTov.lcbExpeditor.Enabled:=OnlyTara;
 fmPrihodTov.lcbExpeditor.Visible:=OnlyTara;
 if not OnlyTara then
  begin
    fmPrihodTov.deAskSpravka.left := 8;
    fmPrihodTov.Label12.Left := 8;

    fmPrihodTov.lcAddress.Left:=256;
    fmPrihodTov.lbAddress.Left:=fmPrihodTov.lcAddress.Left;
  end;
 fmPrihodTov.ActiveControl:=fmPrihodTov.deNamePost;
 fmPrihodTov.lcBuh.Enabled:=True;
 fmPrihodTov.quSklads.Open;
 fmPrihodTov.quNaklP.Open;
 fmPrihodTov.quNaklP.Insert;
 fmPrihodTov.quNaklPServiceNo.AsInteger:=3;//опт
 fmPrihodTov.ShowModal;
 finally
 fmPrihodTov.quPrihod.Close;
 fmPrihodTov.quPrihodTara.Close;
 fmPrihodTov.quNaklP.Close;
 fmPrihodTov.quSklads.Close;
 fmPrihodTov.Free;
 end;
end;

procedure TfmPrihodTov.ChangePost;
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,False);
 if RetPost.PostNo>0 then
  begin
   quNaklP.Edit;
   quNaklPPostNo.AsInteger:=RetPost.PostNo;
   quNaklPName.AsString:=RetPost.NamePost;
   quNaklPContractNo.AsInteger:=0;
   quContracts.Close;
   quContracts.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quContracts.Open;
   cbContract.Items.Clear;
   cbContract.Values.Clear;
   while not quContracts.Eof do
    begin
     cbContract.Items.Add(quContractsFullNameContract.AsString);
     cbContract.Values.Add(quContractsContractNo.AsString);
     quContracts.Next;
    end;

   quAddressPost.Close;
   quAddressPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quAddressPost.Open;
   quNaklPAddressNo.AsInteger:=quAddressPostAddressNo.AsInteger;

  end;
end;

procedure TfmPrihodTov.ScrollBoxExit(Sender: TObject);
var
 Nom, i :integer;
begin
 if quNaklPPostNo.AsInteger=0 then
  begin
   fmPrihodTov.ActiveControl:=deNamePost;
   SysUtils.Beep;
   exit;
  end;
 if quNaklPNom.AsInteger=0 then
  begin
   dmDataModule.spGetNomNaklP.Close;
   dmDataModule.spGetNomNaklP.Open;
   Nom:=dmDataModule.spGetNomNaklPNom.AsInteger+1;
   dmDataModule.spGetNomNaklP.Close;
   if not (quNaklP.State in [dsEdit,dsInsert]) then
    quNaklP.Edit;
   quNaklPNom.AsInteger:=Nom;
  end;
  i:=GetInfoDay(quNaklPDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');

   fmPrihodTov.ActiveControl:=EditDate;
   exit;
  end;
 if quNaklP.State in [dsEdit,dsInsert] then
  quNaklP.Post;

 if not quPrihod.Active then
  begin
   quPrihod.ParamByName('NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
   quPrihod.Open;
  end;

 if not quPrihodTara.Active then
  begin
   quPrihodTara.ParamByName('NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
   quPrihodTara.Open;
  end;
 //lcBuh.Enabled:=False;
end;

procedure TfmPrihodTov.bbOKClick(Sender: TObject);
begin
 if DBGrid1.DataSource.DataSet.State in [dsInsert,dsEdit] then
  DBGrid1.DataSource.DataSet.Post;
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Post;
end;

procedure TfmPrihodTov.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if DBGrid1.DataSource.DataSet.State in [dsInsert,dsEdit] then
  DBGrid1.DataSource.DataSet.Cancel;
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Cancel;
end;

procedure TfmPrihodTov.DBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (DBGrid1.DataSource.DataSet.State in [dsInsert]) then
  acAddTovar.Execute;
end;

procedure TfmPrihodTov.bbPrintClick(Sender: TObject);
begin
 PrintNaklPNew(quNaklPNaklNo.AsInteger);
end;

procedure TfmPrihodTov.bbCancelClick(Sender: TObject);
var
 s:string;
 NaklNo:integer;

begin
 if Application.MessageBox('Удалить накладную ?','Расход',MB_YESNO or MB_DEFBUTTON2)=IDYES then
  begin
   if quNaklP.State =dsInsert then
    begin
     quNaklP.Cancel;
    end
   else
    begin
     quPrihod.First;
     while not quPrihod.Eof do quPrihod.Delete;
     while not quPrihodTara.Eof do quPrihodTara.Delete;
     NaklNo:=quNaklPNaklNo.AsInteger;
     S:='Удалена накладная №'+quNaklPNom.AsString+' от'+
         quNaklPDateNakl.AsString+' '+quNaklPName.AsString;

     try
     quNaklP.Delete;

     WriteHistoryDoc(1,NaklNo,S,4);
     except;
     end;
    end;
   fmPrihodTov.Close;
  end;

end;

procedure TfmPrihodTov.DBGrid2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (DBGrid2.DataSource.DataSet.State in [dsInsert]) then
  acAddTara.Execute;
end;

procedure TfmPrihodTov.quNaklPCalcFields(DataSet: TDataSet);
begin
 quNaklPSummaAll.AsFloat:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
end;

procedure TfmPrihodTov.quNaklPNewRecord(DataSet: TDataSet);
begin
 quNaklPDateNakl.AsDateTime:=Date();
 quNaklPSumma.AsFloat:=0;
 quNaklPSummaDolg.AsCurrency:=0;
 quNaklPSummaTara.AsFloat:=0;
 quNaklPBuh.AsInteger:=2;
 quNaklPVidNaklNo.AsInteger:=1;
 quNaklPTipTara.AsInteger:=1;
 quNaklPUserNo.AsInteger:=data.UserNo;
 quNaklPOtdelNoTara.AsInteger:=1;
 quNaklPSkladNo.AsInteger:=1;
end;

procedure TfmPrihodTov.quNaklPBeforePost(DataSet: TDataSet);
begin
 if quNaklP.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(NaklNo) NaklNo from NaklP');
   quWork.Open;
   quNaklPNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateNaklP.Apply(ukInsert);
  end
 else
  begin
   UpdateNaklP.Apply(ukModify);
  if DateNakl_OldValue <> quNaklPDateNakl.NewValue then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, 6)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DateNakl_OldValue)+
                                                      ' на '+quNaklPDateNakl.AsString;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

  end;
end;

procedure TfmPrihodTov.deNamePostEnter(Sender: TObject);
begin
 if quNaklPPostNo.AsInteger=0 then
  ChangePost;
end;

procedure TfmPrihodTov.quPrihodBeforePost(DataSet: TDataSet);
begin
 if quPrihod.State=dsInsert then
  begin
   quPrihodNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PrihNo) PrihNo from Prihod where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
   quWork.Open;
   quPrihodPrihNo.AsInteger:=quWork.FieldByName('PrihNo').AsInteger+1;
   quWork.Close;
   dmDataModule.spGetPartyNo.Close;
   dmDataModule.spGetPartyNo.ParamByName('@TipDoc').AsSmallInt:=1;
   dmDataModule.spGetPartyNo.ParamByName('@DocNo').AsInteger:=quNaklPNaklNo.AsInteger;
   dmDataModule.spGetPartyNo.ParamByName('@TovarNo').AsSmallInt:=quPrihodTovarNo.AsInteger;
   dmDataModule.spGetPartyNo.Open;
   quPrihodPartyNo.AsString:=dmDataModule.spGetPartyNoPartyNo.AsString;
   dmDataModule.spGetPartyNo.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select TaraToTovar.TaraNo from TaraToTovar,Tara where Tara.TipNo=2 and TaraToTovar.TovarNo=:TovarNo and TaraToTovar.TaraNo=Tara.TaraNo ORDER BY Tara.NameTara ');
   quWork.ParamByName('TovarNo').AsInteger:=quPrihodTovarNo.AsInteger;
   quWork.Open;
   quPrihodTaraNo.AsInteger:=quWork.FieldByName('TaraNo').AsInteger;
   quWork.Close;
   UpdatePrihod.Apply(ukInsert);

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                           ' (код '+quPrihodTovarNo.AsString+')'+ '   Кол-во '+quPrihodKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;

  end
 else
  begin
   UpdatePrihod.Apply(ukModify);

   if (Prihod_OldValue <> quPrihodKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                             ' (код '+quPrihodTovarNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(Prihod_OldValue)+ ' на '+quPrihodKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmPrihodTov.quPrihodAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklP.ParamByName('@NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklP.Open;
 quNaklP.Edit;
 quNaklPSumma.AsCurrency:=dmDataModule.spGetSummaNaklPSummaIn.AsCurrency;
 quNaklPSummaDolg.AsCurrency:=dmDataModule.spGetSummaNaklPSummaDolg.AsCurrency;
 quNaklP.Post;
 dmDataModule.spGetSummaNaklP.Close;
end;

procedure TfmPrihodTov.quPrihodNewRecord(DataSet: TDataSet);
begin
 quPrihodKol.AsCurrency:=0;
 quPrihodKolBreak.AsCurrency:=0;
end;

procedure TfmPrihodTov.quPrihodBeforeDelete(DataSet: TDataSet);
begin
 UpdatePrihod.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                         ' (код '+quPrihodTovarNo.AsString+')'+'   Кол-во '+quPrihodKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmPrihodTov.quPrihodTaraBeforePost(DataSet: TDataSet);
begin
 if quPrihodTara.State in [dsInsert] then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PrihNo) PrihNo '+
                  'from PrihodTara           '+
                  'where NaklNo=:NaklNo      ');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
   quWork.Open;
   quPrihodTaraPrihNo.AsInteger:=quWork.FieldByName('PrihNo').AsInteger+1;
   quWork.Close;

   UpdatePrihodTara.Apply(ukInsert);

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                           ' (код '+quPrihodTaraTaraNo.AsString+')'+'   Кол-во '+quPrihodTaraKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;

  end
 else
  begin
   UpdatePrihodTara.Apply(ukModify);

   if (PrihodTara_OldValue <> quPrihodTaraKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                             ' (код '+quPrihodTaraTaraNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(PrihodTara_OldValue)+ ' на '+quPrihodTaraKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmPrihodTov.quPrihodTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdatePrihodTara.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                         ' (код '+quPrihodTaraTaraNo.AsString+')'+ '   Кол-во '+quPrihodTaraKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;
end;

procedure TfmPrihodTov.quPrihodTaraNewRecord(DataSet: TDataSet);
begin
 quPrihodTaraNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
end;

procedure TfmPrihodTov.quPrihodTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklP.ParamByName('@NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklP.Open;
 quNaklP.Edit;
 quNaklPSummaTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaTara.AsCurrency;
 quNaklPSummaDolgTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolgTara.AsCurrency;
 quNaklPSummaDolg.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolg.AsCurrency;
 quNaklP.Post;
 dmDataModule.spGetSummaNaklP.Close;
end;

procedure TfmPrihodTov.quNaklPBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklP.Apply(ukDelete);
end;

procedure TfmPrihodTov.paTopEnter(Sender: TObject);
begin
 lcSkladName.ReadOnly:=not quPrihod.IsEmpty;
end;

procedure TfmPrihodTov.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quPrihodTara.IsEmpty;
end;

procedure TfmPrihodTov.cbOtdelNoExit(Sender: TObject);
begin
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Post;
end;

procedure TfmPrihodTov.RxDBComboBox1Exit(Sender: TObject);
begin
 if quNaklPTipTara.AsInteger = 2 then
  begin
   Application.MessageBox('Этот тип тары нельзя использовать','Внимание',MB_OK+MB_ICONWARNING);
   RxDBComboBox1.SetFocus;
   exit;
  end;
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Post;
end;

procedure TfmPrihodTov.deNamePostClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmPrihodTov.acAddTovarExecute(Sender: TObject);
var
 ListTovar:TList;
 i,AppendixNo:integer;
 Prih:TPrihRet;
begin
   AppendixNo:=0;
   if (quNaklPContractNo.AsInteger>0) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('select AppendixNo '+
                    'from ContractAppendix '+
                    'where DateAppendix<=:DateNakl and '+
                    '      ContractNo=:ContractNo '+
                    'order by DateAppendix ');
     quWork.ParamByName('DateNakl').AsDate:=quNaklPDateNakl.AsDateTime;
     quWork.ParamByName('ContractNo').AsInteger:=quNaklPContractNo.AsInteger;
     quWork.Open;
     quWork.Last;
     AppendixNo:=quWork.FieldByName('AppendixNo').AsInteger;
     quWork.Close;
    end;
   if AppendixNo>0 then
    begin
     ListTovar:=ContractAppendixForPrihod(quNaklPContractNo.AsInteger,AppendixNo);
     for i:=0 to ListTovar.Count-1 do
      begin
       quPrihod.Insert;
       quPrihodTovarNo.AsInteger:=PRetAppendixTovar(ListTovar[i])^.TovarNo;
       quPrihodNameTovar.AsString:=PRetAppendixTovar(ListTovar[i])^.NameTovar;
       quPrihodTipNDS.AsInteger:= PRetAppendixTovar(ListTovar[i])^.TipNDS;
       quPrihodKol.AsFloat:=PRetAppendixTovar(ListTovar[i])^.Kol;
       quPrihodPrice.AsFloat:=PRetAppendixTovar(ListTovar[i])^.PriceIn;
       quPrihodPriceOut.AsFloat:=PRetAppendixTovar(ListTovar[i])^.PriceOut0;
       quPrihodPriceOut3.AsFloat:=PRetAppendixTovar(ListTovar[i])^.PriceOut3;
       {quPrihodExpDate.AsString:=Prih.ExpDate;}
       quPrihodSurPriceIn.AsCurrency:=PRetAppendixTovar(ListTovar[i])^.SurPriceIn;
       quPrihod.Post;
       FreeMem(PRetAppendixTovar(ListTovar[i]));
      end;
     ListTovar.Free;
    end
   else
    begin
   Prih:=EditTovarPrih(quNaklPSkladNo.AsInteger,cbPriceWithoutNDS.Checked);
   if (Prih.TovarNo>0) then
    begin
     quPrihod.Insert;
     quPrihodTovarNo.AsInteger:=Prih.TovarNo;
     quPrihodNameTovar.AsString:=Prih.NameTovar;
     quPrihodKol.AsFloat:=Prih.Kol;
     quPrihodPrice.AsFloat:=Prih.PriceIn;
     quPrihodPriceOut.AsFloat:=Prih.Price;
     quPrihodPriceOut3.AsFloat:=Prih.Price3;
     quPrihodExpDate.AsString:=Prih.ExpDate;
     quPrihodSurPriceIn.AsCurrency:=Prih.SurPriceIn;
     quPrihodTipNDS.AsInteger:=Prih.TipNDS;
     quPrihod.Post;
    end;
   if quPrihod.State=dsInsert then
    quPrihod.Cancel;
   end
end;

procedure TfmPrihodTov.acAddTaraExecute(Sender: TObject);
var
 PrihTara:TPrihTara;
begin
   if quNaklP.State in [dsInsert,dsEdit] then
    quNaklP.Post;
   PrihTara:=PrihodTara(quNaklPTipTara.AsInteger);
   if (PrihTara.TaraNo>0) then
    begin
     quPrihodTara.Append;
     quPrihodTaraTaraNo.AsInteger:=PrihTara.TaraNo;
     quPrihodTaraTipNDS.AsInteger:=PrihTara.TipNDS;
     quPrihodTaraNameTara.AsString:=PrihTara.NameTara;
     quPrihodTaraKol.AsFloat:=PrihTara.Kol;
     quPrihodTaraKolDolg.AsFloat:=PrihTara.Kol;
     quPrihodTaraPrice.AsFloat:=PrihTara.PriceIn;
     quPrihodTara.Post;
    end;
end;

procedure TfmPrihodTov.acDelTovarExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quPrihod.Delete;
end;

procedure TfmPrihodTov.acDelTaraExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quPrihodTara.Delete;
end;

procedure TfmPrihodTov.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acDelTara.Enabled:=(quPrihodTara.Active) and (not quPrihodTara.IsEmpty);
 acDelTovar.Enabled:=(quPrihod.Active) and (not quPrihod.IsEmpty);
end;

procedure TfmPrihodTov.N4Click(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены, копировать?','Копирование из расходной накалдной', MB_YESNO ) = IDYES then
 begin
   quPrihod.Close;
   CopyNaklPFromNaklR(quNaklPNaklNo.AsInteger);
   quPrihod.ParamByName('NaklNo').AsInteger :=quNaklPNaklNo.AsInteger;
   quPrihod.Open;
 end;
end;

procedure TfmPrihodTov.PopupMenu1Popup(Sender: TObject);
begin
 if Data.CodeAccess <> 1 then N4.Enabled := False;
end;

procedure TfmPrihodTov.quPrihodAfterEdit(DataSet: TDataSet);
begin
  Prihod_OldValue :=  quPrihodKol.AsCurrency;
end;

procedure TfmPrihodTov.quPrihodTaraAfterEdit(DataSet: TDataSet);
begin
  PrihodTara_OldValue :=  quPrihodKol.AsCurrency;
end;

procedure TfmPrihodTov.quNaklPAfterEdit(DataSet: TDataSet);
begin
 DateNakl_OldValue := quNaklPDateNakl.AsDateTime;
end;

end.

