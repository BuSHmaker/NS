unit EditDemand0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, ToolWin, DBTables, Db, RxQuery, Mask,
  DBCtrls, RxDBComb, Buttons, Grids, DBGridEh, DBCtrlsEh, Menus, ActnList,
  frxDBSet, frxClass;
type
  TfmEditDemand = class(TForm)
    CoolBar1: TCoolBar;
    Panel1: TPanel;
    quDemandD: TRxQuery;
    UpdateDemandD: TUpdateSQL;
    dePostName: TDBEdit;
    quContracts: TQuery;
    quContractsContractNo: TSmallintField;
    quContractsNomContract: TStringField;
    quContractsNameContract: TStringField;
    quContractsFullNameContract: TStringField;
    cbContract: TRxDBComboBox;
    Label11: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridEh1: TDBGridEh;
    dsDemandD: TDataSource;
    quDemandDNaklNo: TIntegerField;
    quDemandDPrihNo: TSmallintField;
    quDemandDTovarNo: TSmallintField;
    quDemandDKol: TBCDField;
    quDemandDKolBreak: TBCDField;
    quDemandDPrice: TBCDField;
    quDemandDKolIn: TBCDField;
    quDemandDNameTovar: TStringField;
    Label1: TLabel;
    Label2: TLabel;
    deNom: TDBEdit;
    lcSkladName: TDBLookupComboBox;
    Label10: TLabel;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    dbDateBegin: TDBDateTimeEditEh;
    dbTimeBegin: TDBDateTimeEditEh;
    dbDateEnd: TDBDateTimeEditEh;
    dbTimeEnd: TDBDateTimeEditEh;
    gbDateTimeFact: TGroupBox;
    DBDateTimeEditEh1: TDBDateTimeEditEh;
    DBDateTimeEditEh2: TDBDateTimeEditEh;
    Button1: TButton;
    quDemandDSummaIn: TBCDField;
    quDemandDSumma: TBCDField;
    quDemandDSummaBreak: TBCDField;
    ActionList1: TActionList;
    acDelete: TAction;
    acInsertEdit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    frxDBDemandD: TfrxDBDataset;
    acPrint: TAction;
    N3: TMenuItem;
    frxDBDemandBreak: TfrxDBDataset;
    quDemandBreak: TQuery;
    quDemandBreakNaklNo: TIntegerField;
    quDemandBreakPrihNo: TSmallintField;
    quDemandBreakTovarNo: TSmallintField;
    quDemandBreakKol: TBCDField;
    quDemandBreakKolBreak: TBCDField;
    quDemandBreakPrice: TBCDField;
    quDemandBreakNDS: TFloatField;
    quDemandBreakPriceOut: TBCDField;
    quDemandBreakPriceOut3: TBCDField;
    quDemandBreakExpDate: TDateTimeField;
    quDemandBreakSurPriceIn: TBCDField;
    quDemandBreakKolIn: TBCDField;
    quDemandBreakNameTovar: TStringField;
    quDemandBreakSummaIn: TBCDField;
    quDemandBreakSumma: TBCDField;
    quDemandBreakSummaBreak: TBCDField;
    quDemandBreakEdIzm: TStringField;
    quDemandBreakKolAdd: TBCDField;
    quDemandBreakKolSub: TBCDField;
    acPrintActBreak: TAction;
    dsDemandBreak: TDataSource;
    acToNaklP: TAction;
    acToNaklP1: TMenuItem;
    bbToNaklP: TBitBtn;
    BitBtn3: TBitBtn;
    spCopyToNaklP: TStoredProc;
    spCopyToNaklPNaklNo: TIntegerField;
    cbLocked: TDBCheckBox;
    quDemandDNomNakl: TSmallintField;
    quDemandDKolInPak: TBCDField;
    quDemandDKolWeight: TBCDField;
    acToExcel: TAction;
    SaveDialogForExcel: TSaveDialog;
    BitBtn4: TBitBtn;
    Excel1: TMenuItem;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    DBText5: TDBText;
    Label4: TLabel;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    GroupBox3: TGroupBox;
    DBText1: TDBText;
    DBText2: TDBText;
    frxDBDemandM: TfrxDBDataset;
    acFromXML: TAction;
    XML1: TMenuItem;
    frxReport2: TfrxReport;
    quWork: TQuery;
    quDemandDPlaceDisl: TStringField;
    quDemandDBarCode: TStringField;
    frxReport1: TfrxReport;
    BitBtn5: TBitBtn;
    acFillFact: TAction;
    quDemandDExpireDate: TDateTimeField;
    quWork2: TQuery;
    quDemandDArticle: TStringField;
    procedure dePostNameDblClick(Sender: TObject);
    procedure dePostNameEnter(Sender: TObject);
    procedure dePostNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Panel1Exit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure dbDateBeginExit(Sender: TObject);
    procedure quDemandDBeforePost(DataSet: TDataSet);
    procedure dbDateBeginDblClick(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure quDemandDBeforeDelete(DataSet: TDataSet);
    procedure quDemandDAfterPost(DataSet: TDataSet);
    procedure acDeleteExecute(Sender: TObject);
    procedure acInsertEditExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acPrintActBreakExecute(Sender: TObject);
    procedure DBDateTimeEditEh1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acToNaklPExecute(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure quDemandDNewRecord(DataSet: TDataSet);
    procedure acToExcelExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acFromXMLExecute(Sender: TObject);
    procedure acFillFactExecute(Sender: TObject);
  private
    { Private declarations }
  public
    tip : integer;
    { Public declarations }
  end;

var
  fmEditDemand: TfmEditDemand;
procedure EditDemand(NaklNo,rtip:integer);
procedure PrintDemand(NaklNo:integer);

implementation

uses Demand0, data, PostForRashod0, EditPlanTimeDemand, IUtils, Ostatok4,
  NaklP0, SelNakl0, NaklRinXML0,StrUtils;

{$R *.DFM}
procedure PrintDemand(NaklNo:integer);
begin
   fmEditDemand:= TfmEditDemand.Create(Application);
   try
    with fmEditDemand do
     begin
      quDemandD.ParamByName('NaklNo').AsInteger := NaklNo;
      quDemandD.Open;
      ChDir(ExtractFilePath(ParamStr(0)));
      frxReport1.LoadFromFile(PathFR3+'Demand0.fr3');
      frxReport1.ShowReport;
     end;
   finally
     fmEditDemand.quDemandD.Close;
     fmEditDemand.Free;
   end;
end;

procedure EditDemand(NaklNo,rTip:integer);
var i:integer;
begin
   fmEditDemand:= TfmEditDemand.Create(Application);
   try
    with fmEditDemand do
     begin
      quDemandD.ParamByName('NaklNo').AsInteger := NaklNo;
      quDemandD.Open;
      Tip := rTip;
  //  DBGridEh1.Columns[2].Width := 64;
      case Tip of
         1: begin
            //  lbSumma.Visible := False;
            //  lbSummaBreak.Visible := False;
            //  EditSumma.Visible := False;
            //  EditSummaBreak.Visible := False;
              gbDateTimeFact.Visible := False;
              acToNaklP.Visible := False;
              acFillFact.Visible:= False;
              fmEditDemand.Width :=  480;

              for i:=0 to DBGridEh1.Columns.Count - 1 do
               begin
                if (DBGridEh1.Columns[i].FieldName = 'Kol') or
                   (DBGridEh1.Columns[i].FieldName = 'Summa') or
                   (DBGridEh1.Columns[i].FieldName = 'KolBreak')   or
                   (DBGridEh1.Columns[i].FieldName = 'SummaBreak') or
                   (DBGridEh1.Columns[i].FieldName = 'NomNakl')    or
                   (DBGridEh1.Columns[i].FieldName = 'ExpireDate')
                then  DBGridEh1.Columns[i].Visible := False;
               end;
              {DBGridEh1.Columns[7].Visible := False;
              DBGridEh1.Columns[8].Visible := False;
              DBGridEh1.Columns[9].Visible := False;
              DBGridEh1.Columns[10].Visible := False;
              DBGridEh1.Columns[11].Visible := False;
              DBGridEh1.Columns[12].Visible := False;   }
              SetReadOnly(fmDemand.quDemandMLocked.AsBoolean);
            end;
         2: begin
              for i:=0 to DBGridEh1.Columns.Count - 1 do
               begin
                if (DBGridEh1.Columns[i].FieldName = 'KolIn')   or
                   (DBGridEh1.Columns[i].FieldName = 'SummaIn') or
                   (DBGridEh1.Columns[i].FieldName = 'Price')
                then  DBGridEh1.Columns[i].ReadOnly := True;
               end;

             { DBGridEh1.Columns[2].ReadOnly := True;
              DBGridEh1.Columns[3].ReadOnly := True;
              DBGridEh1.Columns[4].ReadOnly := True;
              DBGridEh1.Columns[5].ReadOnly := True;
              DBGridEh1.Columns[6].ReadOnly := True;  }
              fmEditDemand.Width := 760;
            end;
      end;
 //     DBGridEh1.Columns[2].Width := 64;
      if ShowModal = mrOK then
         begin
           if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
              fmDemand.quDemandM.Post;
           if quDemandD.State in [dsInsert,dsEdit] then
              quDemandD.Post;
         end
        else
         begin
           if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
              fmDemand.quDemandM.Cancel;
           if quDemandD.State in [dsInsert,dsEdit] then
              quDemandD.cancel;
         end;
     end;
   finally
     fmEditDemand.quDemandD.Close;
     fmEditDemand.Free;
   end;
end;
procedure TfmEditDemand.dePostNameDblClick(Sender: TObject);
var
 RetPostForRashod:TRetPostForRashod;
begin
 if not fmDemand.quDemandMLocked.AsBoolean then
   begin
     RetPostForRashod:=PostForRashod(0);
     with fmDemand do
     if (RetPostForRashod.PostNo>0) then
      begin
       if not (quDemandM.State in [dsEdit,dsInsert]) then
       quDemandM.Edit;
       quDemandMPostNo.AsInteger:=RetPostForRashod.PostNo;
       quDemandMName.AsString:=RetPostForRashod.NamePost;
       quDemandMContractNo.AsInteger:=0;
       quContracts.Close;
       quContracts.ParamByName('PostNo').AsInteger:=RetPostForRashod.PostNo;
       quContracts.Open;
       cbContract.Items.Clear;
       cbContract.Values.Clear;
       if not quContracts.Eof then quDemandMContractNo.AsInteger := quContractsContractNo.AsInteger;
       while not quContracts.Eof do
        begin
         cbContract.Items.Add(quContractsFullNameContract.AsString);
         cbContract.Values.Add(quContractsContractNo.AsString);
         quContracts.Next;
        end;
      end;
   end;
end;

procedure TfmEditDemand.dePostNameEnter(Sender: TObject);
begin
if fmDemand.quDemandMPostNo.AsInteger = 0 then
  dePostNameDblClick(Sender);
end;

procedure TfmEditDemand.dePostNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  dePostNameDblClick(Sender);
end;

procedure TfmEditDemand.Panel1Exit(Sender: TObject);
begin
 if fmDemand.quDemandMPostNo.AsInteger=0 then
  begin
   if ModalResult <> mrCancel then dePostName.SetFocus;
  end else
 if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
  fmDemand.quDemandM.Post;
 if tip =1 then SetReadOnly(fmDemand.quDemandMLocked.AsBoolean);
end;

procedure TfmEditDemand.Button1Click(Sender: TObject);
begin
 if not (fmDemand.quDemandM.state in [dsInsert,dsEdit]) then fmDemand.quDemandM.Edit;
  fmDemand.quDemandMDateTimeFact.AsDateTime := GetDateTimeFromSQL;
  fmDemand.quDemandMDateNakl.AsDateTime :=  StrToDate(DateToStr(fmDemand.quDemandMDateTimeFact.AsDateTime));
end;

procedure TfmEditDemand.dbDateBeginExit(Sender: TObject);
begin
 if fmDemand.quDemandMDateTimeEnd.AsDateTime = 0 then
   begin
      fmDemand.quDemandMDateTimeEnd.AsDateTime :=
        fmDemand.quDemandMDateTimeBegin.AsDateTime;
        
      //EditDateTimeDemends;
   end;
end;

procedure TfmEditDemand.quDemandDBeforePost(DataSet: TDataSet);
begin
 if quDemandD.State in [dsInsert,dsEdit] then
   begin
     quDemandDSumma.AsFloat := quDemandDKol.AsFloat*quDemandDPrice.AsFloat;
     quDemandDSummaIn.AsFloat := quDemandDKolIn.AsFloat*quDemandDPrice.AsFloat;
     quDemandDSummaBreak.AsFloat := quDemandDKolBreak.AsFloat*quDemandDPrice.AsFloat;
   end;
 if quDemandD.State = dsInsert then
  begin
   quDemandDPrihNo.asInteger := AutoIncrement(dmDataModule.quWork, 'PrihNo', 'DemandD','NaklNo', fmDemand.quDemandMNaklNo.AsInteger);
   quDemandDNaklNo.AsInteger := fmDemand.quDemandMNaklNo.AsInteger;
   UpdateDemandD.Apply(ukInsert);
  end
 else
  UpdateDemandD.Apply(ukModify);
end;

procedure TfmEditDemand.dbDateBeginDblClick(Sender: TObject);
begin
if not fmDemand.quDemandMPostNo.IsNull then
   EditDateTimeDemends;
end;

procedure TfmEditDemand.DBGridEh1DblClick(Sender: TObject);
begin
 TovarInDemand(fmDemand.quDemandMNaklNo.AsInteger ,Tip);
end;

procedure TfmEditDemand.quDemandDBeforeDelete(DataSet: TDataSet);
begin
   UpdateDemandD.Apply(ukDelete);
end;

procedure TfmEditDemand.quDemandDAfterPost(DataSet: TDataSet);
begin
 with fmDemand do
 begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select Summa,SummaIn,SummaBreak '+
                         'from DemandM                       '+
                         'where NaklNo=:NaklNo              ');
 quWork.ParamByName('NaklNo').AsInteger:=quDemandMNaklNo.AsInteger;
 quWork.Open;
 quDemandM.Edit;
 quDemandMSumma.AsFloat:=quWork.FieldByName('Summa').AsFloat;
 quDemandMSummaIn.AsFloat:=quWork.FieldByName('SummaIn').AsFloat;
 quDemandMSummaBreak.AsCurrency:=quWork.FieldByName('SummaBreak').AsCurrency;
 quWork.Close;
 quDemandM.Post;
// quDemandM.Edit;
 end;
end;

procedure TfmEditDemand.acDeleteExecute(Sender: TObject);
begin
 if Tip = 1 then // только при наборке заказа
 if not fmDemand.quDemandMLocked.AsBoolean then
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES then
      quDemandD.Delete;
end;

procedure TfmEditDemand.acInsertEditExecute(Sender: TObject);
begin
  TovarInDemand(fmDemand.quDemandMNaklNo.AsInteger ,Tip);
end;

procedure TfmEditDemand.acPrintExecute(Sender: TObject);
begin
 ChDir(ExtractFilePath(ParamStr(0)));
 if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
    fmDemand.quDemandM.Post;
 if quDemandD.State in [dsInsert,dsEdit] then
    quDemandD.Post;
 quDemandD.Close;
 quDemandD.ParamByName('NaklNo').AsInteger := fmDemand.quDemandMNaklNo.AsInteger;
 quDemandD.Open;
 frxReport1.LoadFromFile(PathFR3+'Demand0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditDemand.acPrintActBreakExecute(Sender: TObject);
begin
 ChDir(ExtractFilePath(ParamStr(0)));
 if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
    fmDemand.quDemandM.Post;
 if quDemandD.State in [dsInsert,dsEdit] then
    quDemandD.Post;
 quDemandBreak.ParamByName('NaklNo').AsInteger := fmDemand.quDemandMNaklNo.AsInteger;
 quDemandBreak.open;
 frxReport2.LoadFromFile(PathFR3+'ActBreakPrihod.fr3');
 frxReport2.ShowReport;
 quDemandBreak.close;
end;

procedure TfmEditDemand.DBDateTimeEditEh1Change(Sender: TObject);
begin
 with fmDemand do
   begin
    if (quDemandM.state in [dsInsert,dsEdit]) then
     quDemandMDateNakl.AsDateTime :=  StrToDate(DateToStr(quDemandMDateTimeFact.AsDateTime));
   end;
end;

procedure TfmEditDemand.FormCreate(Sender: TObject);
begin
// if fmDemand.quDemandM.State = dsEdit then
// begin
   quContracts.Close;
   quContracts.ParamByName('PostNo').AsInteger:=fmDemand.quDemandMPostNo.AsInteger;
   quContracts.Open;
   cbContract.Items.Clear;
   cbContract.Values.Clear;
   while not quContracts.Eof do
    begin
     cbContract.Items.Add(quContractsFullNameContract.AsString);
     cbContract.Values.Add(quContractsContractNo.AsString);
     quContracts.Next;
    end;
// end;
end;

procedure TfmEditDemand.acToNaklPExecute(Sender: TObject);
var RetSelNakl:TRetSelNakl;
  i,NaklNo,NaklPNo: integer;
  Text,PathFoto,FileNameOld,FileNameNew,BaseCatalog: string;
  SumKol: real;
begin
 if (fmDemand.quDemandM.state in [dsInsert,dsEdit]) then fmDemand.quDemandM.Post;
 i:=GetInfoDay(fmDemand.quDemandMDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');

   fmEditDemand.ActiveControl:=DBDateTimeEditEh1;
   exit;
  end;

 if not fmDemand.quDemandMDateNakl.IsNull then
  begin
     Text:='Перенос заказа в накладную увеличит текущие остатки товара. Продолжим?';
     if (DBText5.Field.AsString <> '') then
      Text:= '        Из данной закупки уже была создана приходная накладная! '+chr(10)+chr(13)+Text;
     if Application.MessageBox(PAnsiChar(Text),'Перенос заказа закупки в приходную накладную',MB_YESNO or MB_DEFBUTTON2)=ID_YES then
       begin
         if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
            fmDemand.quDemandM.Post;
         if quDemandD.State in [dsInsert,dsEdit] then
            quDemandD.Post;

         SumKol:=0;
         quDemandD.First;
         while not quDemandD.Eof do begin
          SumKol:=SumKol+quDemandDKol.asFloat;
          quDemandD.Next;
         end;
         if SumKol=0 then begin
          Application.MessageBox('Заполните количество в колонке "приход" (вручную или нажав кнопку "Заполнить факт").','Внимание!',MB_OK);
          exit;
         end ;

         spCopyToNaklP.ParamByName('@NaklNo').AsInteger := fmDemand.quDemandMNaklNo.AsInteger;
         spCopyToNaklP.ParamByName('@UserNo').AsInteger := Data.UserNo;
         spCopyToNaklP.Open;
         spCopyToNaklP.Close;
         RetSelNakl.PostNo := fmDemand.quDemandMPostNo.AsInteger;
         RetSelNakl.DateBegin := fmDemand.quDemandMDateNakl.asDateTime;
         RetSelNakl.DateEnd := fmDemand.quDemandMDateNakl.AsDateTime;
         RetSelNakl.Tara := False;

         //----перенос привязки фото с заказа на приходную накладную
         if (fmDemand.quDemandMCountFoto.AsBoolean = true) then
          begin
           BaseCatalog:= data.DataBaseName;

           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('SELECT NaklPNo FROM DemandM WHERE NaklNo=:NaklNo');
           quWork.ParamByName('NaklNo').AsInteger:=fmDemand.quDemandMNaklNo.AsInteger;
           quWork.Open;
           NaklPNo:=quWork.FieldByName('NaklPNo').AsInteger;

           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('SELECT ISNULL(ValueStr,'''') ValueStr FROM Setup WHERE SetupName=''PathDocFoto''');
           quWork.Open;
           PathFoto:=quWork.FieldByName('ValueStr').AsString;

           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('SELECT FileName,Spravka FROM DocFoto WHERE TipDocNo=7 and DocNo=:DocNo');
           quWork.ParamByName('DocNo').AsInteger:=fmDemand.quDemandMNaklNo.AsInteger;
           quWork.Open;
           quWork.First;
           while not quWork.Eof do
            begin
             FileNameOld:= quWork.FieldByName('FileName').AsString;
             FileNameNew:= AnsiReplaceStr(AnsiReplaceStr(FileNameOld, '%7%', '%1%'),'%'+fmDemand.quDemandMNaklNo.asString+'.','%'+IntToStr(NaklPNo)+'.');
             if CopyFile(PChar(PathFoto+'\'+BaseCatalog+'\7\'+FileNameOld),PChar(PathFoto+'\'+BaseCatalog+'\1\'+FileNameNew),true) then
              begin
               quWork2.Close;
               quWork2.SQL.Clear;
               quWork2.SQL.Add('INSERT INTO DocFoto (TipDocNo,DocNo,Filename,Spravka) VALUES (1,:DocNo,:FileName,:Spravka)');
               quWork2.ParamByName('DocNo').AsInteger:= NaklPNo;
               quWork2.ParamByName('FileName').AsString:=FileNameNew;
               quWork2.ParamByName('Spravka').AsString:=  quWork.FieldByName('Spravka').AsString;
               quWork2.ExecSQL;
              end
              else ShowMessage('Ошибка копирования файла! Код ошибки: '+IntToStr(GetLastError));
             quWork.Next;
            end;
           quWork.Close;
          end;
         //------------------
         
         NaklP(RetSelNakl);
         fmEditDemand.Close;

         Screen.Cursor:=crHourGlass;
         NaklNo:= fmDemand.quDemandMNaklNo.AsInteger;
         fmDemand.quDemandM.Close;
         fmDemand.quDemandM.Open;
         fmDemand.quDemandM.Locate('NaklNo',NaklNo,[]);
         Screen.Cursor:=crDefault;
       end;
  end
   else Application.MessageBox('Введите фактическую дату поступления товара','Внимание!',MB_OK);

end;

procedure TfmEditDemand.SetReadOnly(ReadOnly: boolean);
begin
 with fmEditDemand do
    begin
       deNom.ReadOnly:=ReadOnly;
       lcSkladName.ReadOnly:=ReadOnly;
       cbContract.ReadOnly:=ReadOnly;
       dbDateBegin.ReadOnly:=ReadOnly;
       dbTimeBegin.ReadOnly:=ReadOnly;
       dbDateEnd.ReadOnly:=ReadOnly;
       dbTimeEnd.ReadOnly:=ReadOnly;
       DBGridEh1.ReadOnly:=ReadOnly;
    end;
end;

procedure TfmEditDemand.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acInsertEdit.Enabled:=not fmDemand.quDemandMLocked.AsBoolean;
 acDelete.Enabled:=(not fmDemand.quDemandMLocked.AsBoolean) and (not quDemandD.IsEmpty);
end;

procedure TfmEditDemand.quDemandDNewRecord(DataSet: TDataSet);
begin
  quDemandDKolIn.AsFloat := 0;
  quDemandDNomNakl.AsInteger := 1;
end;

procedure TfmEditDemand.acToExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i, nRow : integer;
     AllSum, SumWieght, SumPak : Real;
     OurFirmName, CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
with dmDataModule do
begin
OurFirmName := GetOurFirmName;
quGetPost.Close;
quGetPost.ParamByName('PostNo').AsInteger :=fmDemand.quDemandMPostNo.AsInteger;
quGetPost.Open;
SaveDialogForExcel.FileName := 'Заказ '+quGetPost.FieldByName('Name').AsString+' от '+DateToStr(Date()) +'.xls';
end;
if SaveDialogForExcel.Execute then
begin
  if quDemandD.State in [dsInsert,dsEdit] then quDemandD.Post;
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'{Заказ');
   Header(i,8, 'Заказ для '+ dmDataModule.quGetPost.FieldByName('Name').AsString +' от '+DateToStr(Date())+' ('+OurFirmName+')');
   HeaderCol(i, 1, 1,5, '№ п/п');
   HeaderCol(i, 2, 1,60, 'Наименование');
   HeaderCol(i, 3, 4,13, 'Штрих-код');
   HeaderCol(i, 4, 4,20, 'Артикул поставщика');
   HeaderCol(i, 5, 4,10, 'Цена, грн.');
   HeaderCol(i, 6, 4,10, 'Кол-во ящ.');
   HeaderCol(i, 7, 4,10, 'Кол-во шт.');
   HeaderCol(i, 8, 4,16, 'Сумма заказа, грн.');
   AllSum :=0;
   SumWieght := 0;
   SumPak := 0;
   with quDemandD do
     begin
       DisableConstraints;
       First;
       nRow := 5;
       while not quDemandD.Eof do
          begin
             AllSum := AllSum+quDemandDSummaIn.AsFloat;
             SumWieght := SumWieght + quDemandDKolWeight.AsFloat;
             SumPak := SumPak + quDemandDKolInPak.AsFloat;
             InsertCell(i, 1, nRow,quDemandDPrihNo.AsString );
             InsertCell(i, 2, nRow,quDemandDNameTovar.AsString );
             InsertCell(i, 3, nRow,''''+quDemandDBarCode.AsString );
             InsertCell(i, 4, nRow,''''+quDemandDArticle.AsString );
             InsertCell(i, 5, nRow,ReplaceStr(quDemandDPrice.AsString,',','.'));
             InsertCell(i, 6, nRow,ReplaceStr(quDemandDKolInPak.AsString,',','.') );
             InsertCell(i, 7, nRow,ReplaceStr(quDemandDKolIn.AsString,',','.') );
             InsertCell(i, 8, nRow,ReplaceStr(quDemandDSummaIn.AsString,',','.') );
             nRow := nRow+1;
             quDemandD.Next;
          end;
      BoldRow(i, nRow);
      InsertCell(i, 6, nRow,'Сумма заказа:');
      InsertCell(i, 7, nRow,ReplaceStr(Format('%8.2f',[AllSum]),',','.'));
      nRow := nRow+1;
      BoldRow(i, nRow);
      InsertCell(i, 6, nRow,'Кол-во яш.:');
      InsertCell(i, 7, nRow,ReplaceStr(Format('%8.2f',[SumPak]),',','.'));
      nRow := nRow+1;
      BoldRow(i, nRow);
      InsertCell(i, 6, nRow,'Вес:');
      InsertCell(i, 7, nRow,ReplaceStr(Format('%8.2f',[SumWieght]),',','.'));
      nRow := nRow+2;
      BoldRow(i, nRow);
      InsertCell(i, 1, nRow,'Товар, который не указан в заказе, приниматься не будет.');
      EnableControls;
     end;
   Show;
   Save;
   Excel.Destroy;
 end;
end;
dmDataModule.quGetPost.Close;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmEditDemand.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'NameOurFirm' then
   begin
     ParValue := GetOurFirmName;
   end
end;

procedure TfmEditDemand.acFromXMLExecute(Sender: TObject);
begin
  XMLToDemandD(quDemandD, fmDemand.quDemandMNaklNo.AsInteger);
  quDemandD.close;
  quDemandD.ParamByName('NaklNo').AsInteger := fmDemand.quDemandMNaklNo.AsInteger; 
  quDemandD.Open;
end;

procedure TfmEditDemand.acFillFactExecute(Sender: TObject);
begin
 try

 if (Application.MessageBox('Заполнить количество "приход" по "заказу"? ','Внимание!',MB_YESNO or MB_DEFBUTTON2+ MB_ICONWARNING)=ID_YES) then
  begin
   quDemandD.DisableControls ;
   quDemandD.First;
   while not quDemandD.Eof do
    begin
     quDemandD.Edit;
     quDemandDKol.AsFloat:= quDemandDKolIn.AsFloat;
     quDemandD.Post;
     quDemandD.Next;
    end;
   quDemandD.Close;
   quDemandD.open;
  end
  finally
  quDemandD.EnableControls;
  end;
end;

end.
