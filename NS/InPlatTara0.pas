unit InPlatTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, Grids, DBGrids,
  RXDBCtrl, IniFiles;

type
  TfmInPlatTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolg: TQuery;
    dsDolg: TDataSource;
    quDolgNaklNo: TIntegerField;
    quDolgSummaTara: TBCDField;
    quDolgDateNakl: TDateTimeField;
    quDolgNom: TIntegerField;
    quDolgSummaOplat: TBCDField;
    EditSumma: TDBEdit;
    lcTipNakl: TDBLookupComboBox;
    deNom: TDBEdit;
    EditDate: TDBEdit;
    EditSpravka: TDBEdit;
    Label6: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatP: TQuery;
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
    quPlatPBuhName: TStringField;
    dsPlatP: TDataSource;
    UpdatePlatP: TUpdateSQL;
    quWork: TQuery;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    UpdateDolg: TUpdateSQL;
    quRashodTara: TQuery;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    quInsertSaleCash: TQuery;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodTaraRasNo: TSmallintField;
    quRashodTaraKolOpl: TBCDField;
    UpdateRashodTara: TUpdateSQL;
    quPlatPFinCentreNo: TSmallintField;
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure lcTipNaklExit(Sender: TObject);
    procedure quDolgAfterPost(DataSet: TDataSet);
    procedure quDolgAfterInsert(DataSet: TDataSet);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure quRashodTaraBeforePost(DataSet: TDataSet);
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInPlatTara: TfmInPlatTara;
  procedure InPlatTara;
implementation

uses post, data;

{$R *.DFM}

procedure InPlatTara;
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

 RetPost:TretPost;
 OldSeparator:Char;
 Res,Port,Baud,OldPriority:Integer;
 Ini:TIniFile;
 CurrentTime:TDateTime;
 KolOpl,SummaOplat:Currency;
begin
 RetPost:=EditPost(True,False);
 if RetPost.PostNo=0 then exit;

 fmInPlatTara:=TfmInPlatTara.Create(Application);
 try
 with fmInPlatTara do
  begin
   fmInPlatTara.Caption:=RetPost.NamePost;
   quDolg.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quDolg.Open;
   quPlatP.Open;
   quPlatP.Append;
   quPlatPPostNo.AsInteger:=RetPost.PostNo;
   RxDBGrid1.Col:=4;
   if fmInPlatTara.ShowModal=mrOk then
    begin
     if quPlatPSumma.AsFloat>0 then
      begin
       if (Application.MessageBox(PChar('Печатать чек ?'),'Оплата',MB_YESNO)=IDYES) then
        begin
         nLib:=LoadLibrary('fisc.dll');
         if nLib<32 then
          begin
           ShowMessage('Не могу загрузить fisc.dll');
           exit;
          end;
         quPlatP.Post;
         SetComPortProc:=TSetComPortProc(GetProcAddress(nLib,'SetComPort'));
         CloseComPortProc:=TCloseComPortProc(GetProcAddress(nLib,'CloseComPort'));
         ResetCashesProc:=TResetCashesProc(GetProcAddress(nLib,'ResetCashes'));
         IsCashProc:=TIsCashProc(GetProcAddress(nLib,'IsCash'));
         StrPrntCashProc:=TStrPrntCashProc(GetProcAddress(nLib,'StrPrntCash'));
         SellArtCashProc:=TSellArtCashProc(GetProcAddress(nLib,'SellArtCash'));
         CloseReceiptProc:=TCloseReceiptProc(GetProcAddress(nLib,'CloseReceipt'));
         //
         Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
         Port:=Ini.ReadInteger('CashRegister','Port',2);
         Baud:=Ini.ReadInteger('CashRegister','Baud',4800);
         Ini.Free;
         OldPriority:=GetPriorityClass(Application.Handle);
         SetPriorityClass(Application.Handle,HIGH_PRIORITY_CLASS);
         try
         Res:=SetComPortProc(Port,Baud);
         if(Res < 0) then
          raise ECashError.Create('Ошибка открытия порта '+IntToStr(Res));
         ResetCashesProc;
         Res:=IsCashProc(1);
         if(Res < 0) then
          raise ECashError.Create('Ошибка подключения кассы '+IntToStr(Res));

         quDolg.First;
         while not quDolg.Eof do
          begin
           if quDolgSummaOplat.AsCurrency>0 then
            begin
             if quPlatPPostNo.AsInteger<>808 then
              begin
                quWork.SQL.Clear;
                quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
                quWork.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
                quWork.Open;
                StrPrntCashProc(1,PChar('Покупатель'),
                                  PChar(Copy(quWork.FieldByName('NameLong').AsString,1,14)),
                                  PChar(Copy(quWork.FieldByName('NameLong').AsString,15,14)),
                                  PChar(Copy(quWork.FieldByName('NameLong').AsString,30,14)),
                                  '');
                quWork.Close;
              end;
             quRashodTara.Close;
             quRashodTara.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
             quRashodTara.Open;
             CurrentTime:=Now;
             SummaOplat:=quDolgSummaOplat.AsFloat;
             while not quRashodTara.Eof do
              begin
               if SummaOplat<=((quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat)*quRashodTaraPrice.AsCurrency) then
                KolOpl:=SummaOplat/quRashodTaraPrice.AsCurrency
               else
                KolOpl:=(quRashodTaraKol.AsFloat-quRashodTaraKolOpl.AsFloat);
               KolOpl:=Round(KolOpl*1000)/1000;
               SummaOplat:=SummaOplat-KolOpl*quRashodTaraPrice.AsCurrency;
               if KolOpl>0 then
                begin
                 OldSeparator:=SysUtils.DecimalSeparator;
                 SysUtils.DecimalSeparator:='.';
                 {ShowMessage(format('0;%.14s;%.2f;%.3f;1;1;1;0;0;',
                              [quRashodTaraNameTara.AsString,quRashodTaraPrice.AsFloat,KolOpl]));
                  }
                 Res:=SellArtCashProc(1,PChar(format('0;%.14s;%.2f;%.3f;1;1;1;0;0;',
                              [quRashodTaraNameTara.AsString,quRashodTaraPrice.AsFloat,KolOpl])));
                 SysUtils.DecimalSeparator:=OldSeparator;
                 if Res>=0 then
                  begin
                   quInsertSaleCash.ParamByName('TovarNo').AsInteger:=quRashodTaraTaraNo.AsInteger;
                   quInsertSaleCash.ParamByName('DateSale').AsDateTime:=CurrentTime;
                   quInsertSaleCash.ParamByName('Kol').AsFloat:=KolOpl;
                   quInsertSaleCash.ParamByName('Price').AsFloat:=quRashodTaraPrice.AsFloat;
                   quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=RetPost.PostNo;
                   quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
                   quInsertSaleCash.ParamByName('NaklNo').AsInteger:=quRashodTaraNaklNo.AsInteger;
                   quInsertSaleCash.ExecSQL;
                   quRashodTara.Edit;
                   quRashodTaraKolOpl.AsFloat:=quRashodTaraKolOpl.AsFloat+KolOpl;
                   quRashodTara.Post;
                  end;
                 if SummaOplat=0 then break;
                 quRashodTara.Next;
                end;
              end;
            end;
           {Res:=} CloseReceiptProc(1);
           quDolg.Next;
          end;
         finally
         SetPriorityClass(Application.Handle,OldPriority);
         CloseComPortProc(Port);
         FreeLibrary(nLib);
         Screen.Cursor:=crDefault;
         end;
        end;
      end;//Summa>0
    end;
  end;
 finally
 fmInPlatTara.quDolg.Close;
 fmInPlatTara.quPlatP.Close;
 fmInPlatTara.Free;
 end;
end;

procedure TfmInPlatTara.quPlatPBeforePost(DataSet: TDataSet);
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

procedure TfmInPlatTara.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Date();
 quPlatPTipPlat.AsInteger:=5;
 quPlatPBuh.AsInteger:=1;
 quPlatPSumma.AsCurrency:=0;
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

procedure TfmInPlatTara.lcTipNaklExit(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 quMaxNom.Close;
 quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
 quMaxNom.Open;
 quPlatPNom.AsInteger:=quMaxNomNom.AsInteger+1;
 quMaxNom.Close;
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatTara.quDolgAfterPost(DataSet: TDataSet);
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
   Summa:=Summa+quDolgSummaOplat.AsFloat;
   quDolg.Next;
  end;
 quPlatPSumma.AsFloat:=Summa;
 quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
end;

procedure TfmInPlatTara.quDolgAfterInsert(DataSet: TDataSet);
begin
 quDolg.Cancel;
end;

procedure TfmInPlatTara.RxDBGrid1Exit(Sender: TObject);
begin
 if quDolg.State=dsEdit then quDolg.Post;
end;

procedure TfmInPlatTara.quRashodTaraBeforePost(DataSet: TDataSet);
begin
 if quRashodTara.State=dsEdit then
  UpdateRashodTara.Apply(ukModify);
end;

procedure TfmInPlatTara.bbOkClick(Sender: TObject);
var
 i:integer;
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
 fmInPlatTara.Close;
 fmInPlatTara.ModalResult:=mrOk;
end;

end.
