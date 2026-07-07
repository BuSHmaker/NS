unit InPlatTov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, DBTables, Grids,
  DBGrids, RXDBCtrl, IniFiles, ComObj, RxQuery, Variants;

type
  ECashError = class (Exception);

  TfmInPlatTov = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label4: TLabel;
    EditDate: TDBEdit;
    Label5: TLabel;
    EditSumma: TDBEdit;
    Label6: TLabel;
    EditSpravka: TDBEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolg: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    dsDolg: TDataSource;
    quDolgNaklNo: TIntegerField;
    quDolgNom: TIntegerField;
    deNom: TDBEdit;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    UpdateSQL1: TUpdateSQL;
    quRashod: TQuery;
    lcPost: TDBLookupComboBox;
    lcTipNakl: TDBLookupComboBox;
    quDolgSotrudNo: TSmallintField;
    quRashodNameCash: TStringField;
    quRashodTovarNo: TIntegerField;
    quRashodNaklNo: TIntegerField;
    quPlatToNakl: TQuery;
    quWork: TQuery;
    quInsertSaleCash: TQuery;
    quPlatP: TQuery;
    dsPlatP: TDataSource;
    UpdatePlatP: TUpdateSQL;
    quPlatPPlatNo: TIntegerField;
    quPlatPPostNo: TSmallintField;
    quPlatPNom: TIntegerField;
    quPlatPSumma: TBCDField;
    quPlatPSummaDolg: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPBuh: TSmallintField;
    quPlatPTipPlat: TSmallintField;
    quPlatPUserNo: TSmallintField;
    quPlatPServiceNo: TSmallintField;
    quPlatPSpravka: TStringField;
    quPlatPSotrudNo: TSmallintField;
    quPost: TQuery;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPlatPNamePost: TStringField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatPBuhName: TStringField;
    quDolgSumma: TBCDField;
    quDolgSummaDolg: TBCDField;
    quDolgSummaBreak: TBCDField;
    quDolgDateNakl: TDateTimeField;
    quDolgTransport: TBCDField;
    quNaklR: TQuery;
    quDolgSumOplat: TBCDField;
    quNaklRNaklNo: TIntegerField;
    quNaklRPostNo: TSmallintField;
    quNaklRSummaDolg: TBCDField;
    quNaklRRealDateOpl: TDateTimeField;
    UpdateNaklR: TUpdateSQL;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodKolOpl: TBCDField;
    UpdateRashod: TUpdateSQL;
    quRashodRasNo: TSmallintField;
    quDolgSummaBonus: TBCDField;
    quDolgSummaSurPrice: TBCDField;
    quDolgBuh: TSmallintField;
    quRashodNameTovar: TStringField;
    sbOplatAll: TSpeedButton;
    quDolgSotrudName: TStringField;
    quRashodTara: TQuery;
    quRashodTaraKol: TBCDField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKolOpl: TBCDField;
    UpdateRashodTara: TUpdateSQL;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraRasNo: TSmallintField;
    quRashodTipNDS: TSmallintField;
    spGetArticle: TStoredProc;
    spGetArticleArticleNo: TSmallintField;
    spGetArticleNameTovar: TStringField;
    quKoreshok: TQuery;
    quKoreshokNakl: TQuery;
    quPlatPFinCentreNo: TSmallintField;
    quRashodCodeUKT: TStringField;
    spGetTovarFiscalGroupNo: TStoredProc;
    spGetTovarFiscalGroupNoIsExcise: TIntegerField;
    spGetTovarFiscalGroupNoTax1: TIntegerField;
    spGetTovarFiscalGroupNoTax2: TIntegerField;
    procedure bbOkClick(Sender: TObject);
    procedure quDolgAfterPost(DataSet: TDataSet);
    procedure quDolgSumOplatChange(Sender: TField);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure quDolgAfterInsert(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure lcTipNaklExit(Sender: TObject);
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure quNaklRBeforePost(DataSet: TDataSet);
    procedure quRashodBeforePost(DataSet: TDataSet);
    procedure sbOplatAllClick(Sender: TObject);
    procedure quRashodTaraBeforePost(DataSet: TDataSet);
  private
    { private declarations }
    Buh:SmallInt;
    PostNo:integer;
  public
    { public declarations }
  end;

var
  fmInPlatTov: TfmInPlatTov;
  procedure  PrihodManyTov(Buh:SmallInt;ServiceNo:integer);
implementation

uses data, EditDebet, qrPOrder ;

{$R *.DFM}

{номер артикула
 имя артикула (до 14 символов)
 цена (от 0.00  до 999999.99) - точка и две цифры после нее обязательны
 количество (от 0.001 до 99999.999) - точка и три цифры после нее обязательны
 номер отдела (от 1 до 9)
 номер группы товара (от 1 до 99)
 номер налоговой группы (от 1 до 8)
 резервное поле (должно быть равно 0)
 резервное поле (должно быть равно 0)}

procedure  PrihodManyTov(Buh:SmallInt;ServiceNo:integer);
var
 PostNo:integer;
 SummaDolg:double;
begin
 PostNo:=EditDebetors(Buh,ServiceNo);
 if PostNo=0 then exit;

 fmInPlatTov:=TfmInPlatTov.Create(Application);
 try
 fmInPlatTov.PostNo:=PostNo;
 fmInPlatTov.Buh:=Buh;
 with fmInPlatTov do
  begin
   quDolg.ParamByName('PostNo').AsInteger:=PostNo;
   quDolg.ParamByName('ServiceNo').AsInteger:=ServiceNo;
   case Buh of
    1:quDolg.MacroByName('Buh').AsString:='NaklR.Buh=1';
    2:quDolg.MacroByName('Buh').AsString:='NaklR.Buh in (2,4)';
   end;
   //quDolg.ParamByName('Buh').AsInteger:=Buh;
   quDolg.Open;
   SummaDolg:=0;
   while not(quDolg.EOF) do
    begin
     SummaDolg:=SummaDolg+quDolgSummaDolg.AsFloat;
     quDolg.Next;
    end;
   quDolg.First;

   quTipNakl.Open;
   quPost.Open;
   quPlatP.Open;
   quPlatP.Insert;
   quPlatPSotrudNo.AsInteger:=quDolgSotrudNo.AsInteger;
   quPlatPServiceNo.AsInteger:=ServiceNo;
   quPlatPPostNo.AsInteger:=PostNo;
   quPlatPBuh.AsInteger:=Buh;
   quPlatPTipPlat.AsInteger:=1;// Товар
   fmInPlatTov.Caption:=format('%s :сумма долга %2f',[quPlatPNamePost.AsString,SummaDolg]);
   fmInPlatTov.ActiveControl:=fmInPlatTov.RxDBGrid1;
   RxDBGrid1.Col:=5;
  end;
 fmInPlatTov.ShowModal;
 finally
 fmInPlatTov.quDolg.Close;
 fmInPlatTov.quPost.Close;
 fmInPlatTov.quTipNakl.Close;
 fmInPlatTov.quPlatP.Close;
 fmInPlatTov.Free;
 end;
end;


procedure TfmInPlatTov.bbOkClick(Sender: TObject);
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
 SellArtCashProc :TSellArtCashProc;
 CloseReceiptProc:TCloseReceiptProc;
 Res:Integer;
 CurrentTime:TDateTime;
 Port:integer;
// PortStr:string;
 Ini:TIniFile;
 SummaOplat,KolOpl,PriceOpl,Summa,KolToFP,PriceToFP:Currency;
 Divided,NalogNDS1,NalogNDS2,IsExcise:SmallInt;
 CashName:string;
 OldSeparator:Char;
 LastPotr:integer;
 ArticleNo:SmallInt;
 NameTovar:string;
// NameTovarAdd:string;
 i,KassaNo:integer;
 CurrentNaklNo : integer;

begin
 i:=GetInfoDay(quPlatPDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;
 dmDataModule.dbDatabase.StartTransaction;
 try
 if quPlatP.State=dsInsert then quPlatP.Post;
 quDolg.First;
 while not(quDolg.EOF) do
  begin
   if quDolgSumOplat.AsFloat>0.01 then
    begin
     quNaklR.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quNaklR.Open;
     quNaklR.Edit;
     quNaklRSummaDolg.AsCurrency:=quNaklRSummaDolg.AsCurrency-quDolgSumOplat.AsCurrency;
     if (abs(quDolgSumOplat.AsFloat-quDolgSummaDolg.AsFloat)<0.01) then
      quNaklRPostNo.AsInteger:=quPlatPPostNo.AsInteger;
     if abs(quNaklRSummaDolg.AsFloat)<=0.01 then
      quNaklRRealDateOpl.AsDateTime:=quPlatPDatePlat.AsDateTime;
     quNaklR.Post;
     quNaklR.Close;

     quPlatToNakl.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
     quPlatToNakl.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quPlatToNakl.ParamByName('Summa').AsFloat:=quDolgSumOplat.AsFloat;
     quPlatToNakl.ExecSQL;

     // Авто запись корешков, если тип оплаты не БАНК
     if quPlatPBuh.AsInteger <> 2 then
        begin
         quKoreshokNakl.ParamByName('NaklNo').AsInteger := quDolgNaklNo.AsInteger;
         quKoreshokNakl.ParamByName('Summa').AsFloat := quDolgSumOplat.AsFloat;
         quKoreshokNakl.ExecSQL;

         quKoreshok.ParamByName('NaklNo').AsInteger := quDolgNaklNo.AsInteger;
         quKoreshok.ExecSQL;
        end;
    end;
   quDolg.Next;
  end;
 except
 dmDataModule.dbDatabase.Rollback;
 raise
 end;
 dmDataModule.dbDatabase.Commit;

 if quPlatPBuh.AsInteger in [1,4] then
  if (Application.MessageBox(PChar('Печатать чек ?'),'Оплата',MB_YESNO)=IDYES) then
   begin
    Screen.Cursor:=crHourGlass;
    Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
    Port:=Ini.ReadInteger('CashRegister','Port',2);
    CashName:=Ini.ReadString('CashRegister','CashName','MARIA');
    LastPotr:=Ini.ReadInteger('Options','LastPotr',0);
    KassaNo:=Ini.ReadInteger('CashRegister','KassaNo',1);
    Ini.Free;
    if CashName='MARIA' then
     begin

      If data.InitFiscalReg_Maria() <> 1  then
       begin
        ShowMessage('Ошибка подключения к фискальному регистратору');
        exit;
       end;

      try
      quDolg.First;
      CurrentTime:=Now();
      while not(quDolg.EOF) do
       begin
        if quDolgSumOplat.AsFloat>0.01 then
         begin
          dmDataModule.FP.OpenCheck('1');

          if quPlatPPostNo.AsInteger<>LastPotr then
           begin
            quWork.SQL.Clear;
            quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
            quWork.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
            quWork.Open;
            dmDataModule.FP.FreeTextLine(1,1,0,'Покупатель'+quWork.FieldByName('NameLong').AsString);
            quWork.Close;
           end;

          if quRashod.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashod]);
          quRashod.Close;
          quRashod.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
          quRashod.Open;
          quRashod.First;
          SummaOplat:=quDolgSumOplat.AsFloat;
          CurrentNaklNo:= quDolgNaklNo.AsInteger;

          while not (quRashod.EOF) do
           begin
           // -- печать в чеке кода УКТЗЕД ---
           // NameTovarAdd:= quRashodCodeUKT.AsString;
           // if NameTovarAdd <> '' then
           //   dmDataModule.FP.LongName('Код УКТЗЕД '+NameTovarAdd);
           // --------------------------------

            // определяем налоговые группы
            spGetTovarFiscalGroupNo.Close;
            spGetTovarFiscalGroupNo.ParamByName('@TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
            spGetTovarFiscalGroupNo.ParamByName('@NaklNo').AsInteger:=CurrentNaklNo;
            spGetTovarFiscalGroupNo.ParamByName('@IsTara').AsInteger:=0;
            spGetTovarFiscalGroupNo.Open;
            NalogNDS1:=spGetTovarFiscalGroupNoTax1.AsInteger;
            NalogNDS2:=spGetTovarFiscalGroupNoTax2.AsInteger;
            IsExcise :=spGetTovarFiscalGroupNoIsExcise.AsInteger;
            spGetTovarFiscalGroupNo.Close;

           // if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог

           { if quRashodTipNDS.AsInteger=1 then
             NalogNDS:=1
            else
             NalogNDS:=0; }

             // определяем налоговые группы (конец)

            PriceOpl:=StrToFloat(format('%.2f',[quRashodPriceOut.AsFloat]));
            if SummaOplat<=((quRashodKol.AsFloat-quRashodKolOpl.AsFloat)*PriceOpl) then
             KolOpl:=SummaOplat/PriceOpl
            else
             KolOpl:=(quRashodKol.AsFloat-quRashodKolOpl.AsFloat);
            KolOpl:=Round(KolOpl*1000)/1000;
            SummaOplat:=SummaOplat-KolOpl*PriceOpl;

            if KolOpl>=0.001 then
             begin
              if ABS(KolOpl-Trunc(KolOpl))>=0.001 then
               begin
                Divided:=1;
                KolToFP:=KolOpl*1000;
                PriceToFP:=quRashodPriceOut.AsFloat*100;
               end
              else
               begin
                Divided:=0;
                KolToFP:=KolOpl;
                PriceToFP:=quRashodPriceOut.AsFloat*100;
               end;
              //ShowMessage(format('%s %s Кол=%.6f Цена=%.3f Div=%d',[DateTimeToStr(Now()),quRashodNameTovar.AsString,KolToFP,quRashodPriceOut.AsFloat,Divided]));
              if (Divided=1) and
                 (KolOpl>99.99) then
               begin
                spGetArticle.Close;
                spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                spGetArticle.ParamByName('@Tip').AsInteger:=1;
                spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
                spGetArticle.ParamByName('@Divided').AsInteger:=0;
                spGetArticle.ParamByName('@NameTovar').AsString:=quRashodNameTovar.AsString;
                spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                spGetArticle.Open;
                ArticleNo:=spGetArticleArticleNo.AsInteger;
                NameTovar:=spGetArticleNameTovar.AsString;
                spGetArticle.Close;

                if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
                dmDataModule.FP.FiscalLine(NameTovar,
                             Integer(Trunc(KolOpl)),//Кол-во *1000
                             PriceToFP,//Цена*100
                             0,//Делимость
                             NalogNDS1,// Налог 1
                             NalogNDS2,// Налог 2
                             ArticleNo);

                spGetArticle.Close;
                spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                spGetArticle.ParamByName('@Tip').AsInteger:=1;
                spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
                spGetArticle.ParamByName('@Divided').AsInteger:=1;
                spGetArticle.ParamByName('@NameTovar').AsString:=quRashodNameTovar.AsString;
                spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                spGetArticle.Open;
                ArticleNo:=spGetArticleArticleNo.AsInteger;
                NameTovar:=spGetArticleNameTovar.AsString;
                spGetArticle.Close;

                if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
                Res:=dmDataModule.FP.FiscalLine(NameTovar,
                             Frac(KolOpl)*1000,//Кол-во *1000
                             PriceToFP,//Цена*100
                             1,//Делимость
                             NalogNDS1,// Налог 1
                             NalogNDS2,// Налог 2
                             ArticleNo);
               end
              else
               begin
                spGetArticle.Close;
                spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                spGetArticle.ParamByName('@Tip').AsInteger:=1;
                spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
                spGetArticle.ParamByName('@Divided').AsInteger:=Divided;
                spGetArticle.ParamByName('@NameTovar').AsString:=quRashodNameTovar.AsString;
                spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                spGetArticle.Open;
                ArticleNo:=spGetArticleArticleNo.AsInteger;
                NameTovar:=spGetArticleNameTovar.AsString;
                spGetArticle.Close;

                if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
                Res:=dmDataModule.FP.FiscalLine(NameTovar,
                             KolToFP,//Кол-во *1000
                             PriceToFP,//Цена*100
                             Divided,//Делимость
                             NalogNDS1,// Налог 1
                             NalogNDS2,// Налог 2
                             ArticleNo);
               end;
              try
              quInsertSaleCash.ParamByName('TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
              quInsertSaleCash.ParamByName('DateSale').AsDateTime:=CurrentTime;
              quInsertSaleCash.ParamByName('Kol').AsFloat:=KolOpl;
              quInsertSaleCash.ParamByName('Price').AsFloat:=quRashodPriceOut.AsFloat;
              quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=PostNo;
              quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
              quInsertSaleCash.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
              quInsertSaleCash.ParamByName('Tip').AsInteger:=1;
              quInsertSaleCash.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
              quInsertSaleCash.ParamByName('RasNo').AsInteger:=quRashodRasNo.AsInteger;
              quInsertSaleCash.ParamByName('Tax1Id').AsInteger:=NalogNDS1;
              quInsertSaleCash.ParamByName('Tax2Id').AsInteger:=NalogNDS2;

              if Res>=0 then
               begin
                quInsertSaleCash.ExecSQL;
                quRashod.Edit;
                quRashodKolOpl.AsFloat:=quRashodKolOpl.AsFloat+KolOpl;
                quRashod.Post;
               end;
              except
              ShowMessage('Ошибка');
              end;
             end;
            if SummaOplat<0.01 then  break;
            quRashod.Next;
           end;
           if quRashod.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashod]);
          //тара
          if (SummaOplat>=0.01) then //продажа тары
           begin
            if quRashodTara.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashodTara]);
            quRashodTara.Close;
            quRashodTara.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
            quRashodTara.Open;
            while not quRashodTara.Eof do
             begin
              // определяем налоговые группы
              spGetTovarFiscalGroupNo.Close;
              spGetTovarFiscalGroupNo.ParamByName('@TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
              spGetTovarFiscalGroupNo.ParamByName('@NaklNo').AsInteger:=CurrentNaklNo;
              spGetTovarFiscalGroupNo.ParamByName('@IsTara').AsInteger:=1;
              spGetTovarFiscalGroupNo.Open;
              NalogNDS1:=spGetTovarFiscalGroupNoTax1.AsInteger;
              IsExcise :=spGetTovarFiscalGroupNoIsExcise.AsInteger;
              spGetTovarFiscalGroupNo.Close;
             // определяем налоговые группы (конец)


              if SummaOplat<=((quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat)*quRashodTaraPrice.AsCurrency) then
               KolOpl:=SummaOplat/quRashodTaraPrice.AsCurrency
              else
               KolOpl:=(quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat);
              KolOpl:=Round(KolOpl*1000)/1000;
              SummaOplat:=SummaOplat-KolOpl*quRashodTaraKolOpl.AsFloat;
              if KolOpl>=0.001 then
               begin
                if ABS(KolOpl-Trunc(KolOpl))>=0.001 then
                 begin
                  Divided:=1;
                  KolToFP:=KolOpl*1000;
                  PriceToFP:=quRashodTaraPrice.AsFloat*100;
                 end
                else
                 begin
                  Divided:=0;
                  KolToFP:=KolOpl;
                  PriceToFP:=quRashodTaraPrice.AsFloat*100;
                 end;
                //ShowMessage(format('%s %s Кол=%.6f Цена=%.3f Div=%d',[DateTimeToStr(Now()),quRashodNameTovar.AsString,KolToFP,quRashodPriceOut.AsFloat,Divided]));
                if (Divided=1) and
                   (KolOpl>99.99) then
                 begin
                  spGetArticle.Close;
                  spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                  spGetArticle.ParamByName('@Tip').AsInteger:=2;
                  spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                  spGetArticle.ParamByName('@Divided').AsInteger:=0;
                  spGetArticle.ParamByName('@NameTovar').AsString:=quRashodTaraNameTara.AsString;
                  spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                  spGetArticle.Open;
                  ArticleNo:=spGetArticleArticleNo.AsInteger;
                  NameTovar:=spGetArticleNameTovar.AsString;
                  spGetArticle.Close;

                  dmDataModule.FP.FiscalLine(NameTovar,
                               Integer(Trunc(KolOpl)),//Кол-во *1000
                               PriceToFP,//Цена*100
                               0,//Делимость
                               NalogNDS1,// Налог
                               0, // Налог
                               ArticleNo);
                  spGetArticle.Close;
                  spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                  spGetArticle.ParamByName('@Tip').AsInteger:=2;
                  spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                  spGetArticle.ParamByName('@Divided').AsInteger:=1;
                  spGetArticle.ParamByName('@NameTovar').AsString:=quRashodTaraNameTara.AsString;
                  spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                  spGetArticle.Open;
                  ArticleNo:=spGetArticleArticleNo.AsInteger;
                  NameTovar:=spGetArticleNameTovar.AsString;
                  spGetArticle.Close;

                  Res:=dmDataModule.FP.FiscalLine(NameTovar,
                               Frac(KolOpl)*1000,//Кол-во *1000
                               PriceToFP,//Цена*100
                               1,//Делимость
                               NalogNDS1,// Налог
                               0, // Налог
                               ArticleNo);
                 end
                else
                 begin
                  spGetArticle.Close;
                  spGetArticle.ParamByName('@KassaNo').AsInteger:=KassaNo;
                  spGetArticle.ParamByName('@Tip').AsInteger:=2;
                  spGetArticle.ParamByName('@TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                  spGetArticle.ParamByName('@Divided').AsInteger:=Divided;
                  spGetArticle.ParamByName('@NameTovar').AsString:=quRashodTaraNameTara.AsString;
                  spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
                  spGetArticle.Open;
                  ArticleNo:=spGetArticleArticleNo.AsInteger;
                  NameTovar:=spGetArticleNameTovar.AsString;
                  spGetArticle.Close;
                  Res:=dmDataModule.FP.FiscalLine(NameTovar,
                               KolToFP,//Кол-во *1000
                               PriceToFP,//Цена*100
                               Divided,//Делимость
                               NalogNDS1,// Налог
                               0, // Налог
                               ArticleNo);
                 end;
                SummaOplat:=SummaOplat-KolOpl*quRashodTaraPrice.AsCurrency;

                quInsertSaleCash.ParamByName('TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                quInsertSaleCash.ParamByName('DateSale').AsDateTime:=CurrentTime;
                quInsertSaleCash.ParamByName('Kol').AsFloat:=KolOpl;
                quInsertSaleCash.ParamByName('Price').AsFloat:=quRashodTaraPrice.AsFloat;
                quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=PostNo;
                quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
                quInsertSaleCash.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
                quInsertSaleCash.ParamByName('Tip').AsInteger:=2;
                quInsertSaleCash.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
                quInsertSaleCash.ParamByName('RasNo').AsInteger:=quRashodTaraRasNo.AsInteger;
                quInsertSaleCash.ParamByName('Tax1Id').AsInteger:=NalogNDS1;
                quInsertSaleCash.ParamByName('Tax2Id').AsInteger:=0;

                if Res>=0 then
                 begin
                  quInsertSaleCash.ExecSQL;
                  quRashodTara.Edit;
                  quRashodTaraKolOpl.AsFloat:=quRashodTaraKolOpl.AsFloat+KolOpl;
                  quRashodTara.Post;
                 end;
               end;
              if SummaOplat<0.01 then  break;
              quRashodTara.Next;
             end;
             if quRashodTara.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashodTara]);
           end;
          dmDataModule.FP.FreeTextLine(0,1,0,'Накл. '+IntToStr(quDolgNom.AsInteger)+' от '+DateToStr(quDolgDateNakl.AsDateTime));
          {StrPrntCashProc(1,PChar('Накл. '+IntToStr(quDolgNom.AsInteger)),
                           PChar('от '+DateToStr(quDolgDateNakl.AsDateTime)),'','','');
                       }
          Summa:=dmDataModule.FP.CloseCheck;
          dmDataModule.FP.PutToDisplay('СУМА',format('%.2f',[Summa/100]));
          dmDataModule.FP.OpenCashBox;
         end;
        quRashod.Close;
        quRashodTara.Close;
        quDolg.Next;
       end;
      finally
      dmDataModule.FP.Done;
      Screen.Cursor:=crDefault;
      end; //try
     end
    else //SAMSUNG
     begin
      CurrentTime:=Now();
      nLib:=LoadLibrary('fisc.dll');
      if nLib=NULL then
       begin
        ShowMessage('Не могу загрузить fisc.dll');
        exit;
       end;
      SetComPortProc:=TSetComPortProc(GetProcAddress(nLib,'SetComPort'));
      CloseComPortProc:=TCloseComPortProc(GetProcAddress(nLib,'CloseComPort'));
      ResetCashesProc:=TResetCashesProc(GetProcAddress(nLib,'ResetCashes'));
      IsCashProc:=TIsCashProc(GetProcAddress(nLib,'IsCash'));
      StrPrntCashProc:=TStrPrntCashProc(GetProcAddress(nLib,'StrPrntCash'));
      SellArtCashProc:=TSellArtCashProc(GetProcAddress(nLib,'SellArtCash'));
      CloseReceiptProc:=TCloseReceiptProc(GetProcAddress(nLib,'CloseReceipt'));

      Res:=SetComPortProc(Port,4800);

      if(Res < 0) then
       raise ECashError.Create('Ошибка открытия порта '+IntToStr(Res));
      ResetCashesProc;
      Res:=IsCashProc(1);
      if(Res < 0) then
       raise ECashError.Create('Ошибка подключения кассы '+IntToStr(Res));
      try

      quDolg.First;
      while not(quDolg.EOF) do
       begin
        if quDolgSumOplat.AsFloat>0 then
         begin
          quWork.SQL.Clear;
          quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo and NameLong not like ''%Конечный%'' ');
          quWork.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
          quWork.Open;

          if not quWork.IsEmpty then
           StrPrntCashProc(1,PChar(COPY(quWork.FieldByName('NameLong').AsString,1,14)),
                             PChar(COPY(quWork.FieldByName('NameLong').AsString,15,14)),
                             '',
                             '',
                             '');
          quWork.Close;

          SummaOplat:=quDolgSumOplat.AsCurrency;
          if quRashod.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashod]);
          quRashod.Close;
          quRashod.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
          quRashod.Open;
          if quRashodTara.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashodTara]);
          quRashodTara.Close;
          quRashodTara.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
          quRashodTara.Open;
          while not quRashod.Eof do
           begin
            if SummaOplat<=((quRashodKol.AsFloat-quRashodKolOpl.AsFloat)*quRashodPriceOut.AsCurrency) then
             KolOpl:=SummaOplat/quRashodPriceOut.AsCurrency
            else
             KolOpl:=(quRashodKol.AsFloat-quRashodKolOpl.AsFloat);
            KolOpl:=Round(KolOpl*1000)/1000;
            if KolOpl>=0.001 then
             begin
              OldSeparator:=SysUtils.DecimalSeparator;
              SysUtils.DecimalSeparator:='.';
              Res:=SellArtCashProc(1,PChar(format('0;%.14s;%.2f;%.3f;1;1;1;0;0;',
                             [quRashodNameCash.AsString,quRashodPriceOut.AsFloat,KolOpl])));
              SysUtils.DecimalSeparator:=OldSeparator;
              if Res>=0 then
               begin
                SummaOplat:=SummaOplat-KolOpl*quRashodPriceOut.AsCurrency;
                quRashod.Edit;
                quRashodKolOpl.AsCurrency:=quRashodKolOpl.AsCurrency+KolOpl;
                quRashod.Post;
                quInsertSaleCash.ParamByName('TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
                quInsertSaleCash.ParamByName('DateSale').AsDateTime:=CurrentTime;
                quInsertSaleCash.ParamByName('Kol').AsFloat:=KolOpl;
                quInsertSaleCash.ParamByName('Price').AsFloat:=quRashodPriceOut.AsFloat;
                quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=PostNo;
                quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
                quInsertSaleCash.ParamByName('NaklNo').AsInteger:=quRashodNaklNo.AsInteger;
                quInsertSaleCash.ParamByName('Tip').AsInteger:=1;
                quInsertSaleCash.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
                quInsertSaleCash.ParamByName('RasNo').AsInteger:=quRashodRasNo.AsInteger;
                quInsertSaleCash.ExecSQL;
                quRashod.Next;
               end
              else
               begin
                if (Application.MessageBox('Кассовый аппарат не отвечает! Продолжить попытки?','Кассовый',MB_YESNO)<>IDYES) then
                 begin
                  break;
                 end;
               end;
             end
            else
             quRashod.Next; //KolOpl>0
            if SummaOplat<=0 then break;
           end;
           if quRashod.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashod]);
          {--Сюда надо вставить --}
          if (SummaOplat>0) and (not quRashodTara.IsEmpty) then
           begin
            while not quRashodTara.Eof do
             begin
              if SummaOplat<=((quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat)*quRashodTaraPrice.AsCurrency) then
               KolOpl:=SummaOplat/quRashodTaraPrice.AsCurrency
              else
               KolOpl:=(quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat);
              KolOpl:=Round(KolOpl*1000)/1000;
              SummaOplat:=SummaOplat-KolOpl*quRashodTaraKolOpl.AsFloat;
              if KolOpl>=0.001 then
               begin
                OldSeparator:=SysUtils.DecimalSeparator;
                SysUtils.DecimalSeparator:='.';
                Res:=SellArtCashProc(1,PChar(format('0;%.14s;%.2f;%.3f;1;1;1;0;0;',
                             [quRashodTaraNameTara.AsString,quRashodTaraPrice.AsFloat,KolOpl])));
                SysUtils.DecimalSeparator:=OldSeparator;
                if Res>=0 then
                 begin
                  SummaOplat:=SummaOplat-quRashodTaraKol.AsCurrency*quRashodTaraPrice.AsCurrency;
                  quRashodTara.Edit;
                  quRashodTaraKolOpl.AsCurrency:=quRashodTaraKolOpl.AsCurrency+KolOpl;
                  quRashodTara.Post;
                  quInsertSaleCash.ParamByName('TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                  quInsertSaleCash.ParamByName('DateSale').AsDateTime:=CurrentTime;
                  quInsertSaleCash.ParamByName('Kol').AsFloat:=KolOpl;
                  quInsertSaleCash.ParamByName('Price').AsFloat:=quRashodTaraPrice.AsFloat;
                  quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=PostNo;
                  quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
                  quInsertSaleCash.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
                  quInsertSaleCash.ParamByName('Tip').AsInteger:=2;
                  quInsertSaleCash.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
                  quInsertSaleCash.ParamByName('RasNo').AsInteger:=quRashodRasNo.AsInteger;
                  quInsertSaleCash.ExecSQL;
                 end;
               end;
              quRashodTara.Next;
             end;
             if quRashodTara.Active then dmDataModule.dbDatabase.ApplyUpdates([quRashodTara]);
           end;
          StrPrntCashProc(1,PChar('Накладная '+IntToStr(quDolgNom.AsInteger)),
                                 PChar('от '+DateToStr(quDolgDateNakl.AsDateTime)),'','','');
          CloseReceiptProc(1);
         end;//quDolgSumOplat.AsFloat>
          //
        quDolg.Next;
       end;
      finally

      CloseComPortProc(Port);
      FreeLibrary(nLib);
      Screen.Cursor:=crDefault;
      end;
     end;
   end;//печ чек
 fmInPlatTov.ModalResult:=mrOk;
 fmInPlatTov.Close;
end;

procedure TfmInPlatTov.quDolgAfterPost(DataSet: TDataSet);
var
 Rec:TBookmarkStr;
 Summa:double;
begin
 Rec:=quDolg.Bookmark;
 quDolg.DisableControls;
 quDolg.First;
 Summa:=0;
 while not quDolg.EOF do
  begin
   Summa:=Summa+quDolgSumOplat.AsFloat;
   quDolg.Next;
  end;
 quPlatPSumma.AsFloat:=Summa;
 quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
end;

procedure TfmInPlatTov.quDolgSumOplatChange(Sender: TField);
begin
 if quDolgSumOplat.AsCurrency>quDolgSummaDolg.AsCurrency then
  begin
   SysUtils.Beep;
   //quDolgSumOplat.AsFloat:=0;
  end;
end;

procedure TfmInPlatTov.RxDBGrid1Exit(Sender: TObject);
var
 Rec:TBookmarkStr;
 Spravka:string;
 ListNo,ListDate:TStringList;
 i:integer;
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;

 ListNo:=TStringList.Create;;
 ListDate:=TStringList.Create;
 Rec:=quDolg.Bookmark;
 quDolg.DisableControls;
 quDolg.First;
 while not quDolg.EOF do
  begin
   if quDolgSumOplat.AsFloat>0 then
    begin
     ListNo.Add(quDolgNom.AsString);
     ListDate.Add(quDolgDateNakl.AsString);
    end;
   quDolg.Next;
  end;
 quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
 if ListNo.Count>1 then
  Spravka:='Накладные №№ '
  else
  Spravka:='Накладная № ';
 for i:=0 to ListNo.Count-1 do
  Spravka:=Spravka+ListNo.Strings[i]+',';
 Spravka:=Spravka+' от ';
 for i:=0 to ListDate.Count-1 do
  Spravka:=Spravka+ListDate.Strings[i]+',';
 quPlatPSpravka.AsString:=Spravka;
end;

procedure TfmInPlatTov.quDolgAfterInsert(DataSet: TDataSet);
begin
 quDolg.Cancel;
end;

procedure TfmInPlatTov.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (quDolgSumOplat.AsCurrency>quDolgSummaDolg.AsCurrency) or
    ((quDolgSummaBonus.AsFloat>0) and (quDolgSummaSurPrice.AsFloat=0) and (quDolgBuh.AsInteger=1))
  then
  AFont.Color:=clRed;
end;

procedure TfmInPlatTov.lcTipNaklExit(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 quMaxNom.Close;
 quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
 quMaxNom.Open;
 quPlatPNom.AsInteger:=quMaxNomNom.AsInteger+1;
 quMaxNom.Close;
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatTov.quPlatPBeforePost(DataSet: TDataSet);
begin
 if quPlatP.State=dsInsert then
  begin
   dmDataModule.spGetPlatNoPlatP.Open;
   quPlatPPlatNo.AsInteger:=dmDataModule.spGetPlatNoPlatPPlatNo.AsInteger;
   dmDataModule.spGetPlatNoPlatP.Close;
   UpdatePlatP.Apply(ukInsert)
  end
 else
  UpdatePlatP.Apply(ukModify);
end;

procedure TfmInPlatTov.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Date();
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatPUserNo.AsInteger:= Data.UserNo;
end;

procedure TfmInPlatTov.quNaklRBeforePost(DataSet: TDataSet);
begin
 UpdateNaklR.Apply(ukModify);
end;

procedure TfmInPlatTov.quRashodBeforePost(DataSet: TDataSet);
begin
// if quRashod.State=dsEdit then
//  UpdateRashod.Apply(ukModify);
end;

procedure TfmInPlatTov.sbOplatAllClick(Sender: TObject);
var
 AP:TDataSetNotifyEvent;
begin
 quDolg.DisableControls;
 AP:=quDolgAfterPost;
 quDolg.AfterPost:=nil;
 try
 quDolg.First;
 while not quDolg.Eof do
  begin
   quDolg.Edit;
   quDolgSumOplat.AsCurrency:=quDolgSummaDolg.AsCurrency;
   quDolg.Post;
   quDolg.Next;
  end;
 finally
 quDolg.AfterPost:=AP;
 quDolg.EnableControls;
 end;
 quDolg.Edit;
 quDolg.Post;
end;

procedure TfmInPlatTov.quRashodTaraBeforePost(DataSet: TDataSet);
begin
// UpdateRashodTara.Apply(ukModify);
end;

end.
