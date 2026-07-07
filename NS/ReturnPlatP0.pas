unit ReturnPlatP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Grids, DBGrids, RXDBCtrl, ToolEdit, StdCtrls, Mask, ComCtrls,
  ExtCtrls, Post, Db, DBTables, RxQuery, DBGridEh, DBCtrls, IniFiles,CurrEdit,
  ComObj, Variants;

type
  TfmReturnPlatP = class(TForm)
    Panel1: TPanel;
    PageControl1: TPageControl;
    Button1: TButton;
    Button2: TButton;
    tsPost: TTabSheet;
    cbNamePost: TComboEdit;
    Label2: TLabel;
    Button3: TButton;
    tsPlatP: TTabSheet;
    ActionList1: TActionList;
    acNext: TAction;
    acPrior: TAction;
    acSelectPost: TAction;
    DBGridEh1: TDBGridEh;
    quPlatP: TRxQuery;
    dsPlatP: TDataSource;
    quPlatPPlatNo: TIntegerField;
    quPlatPNom: TIntegerField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPSumma: TBCDField;
    quPlatPSpravka: TStringField;
    tsBuh: TTabSheet;
    quTipNakl: TQuery;
    RadioGroup1: TRadioGroup;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    tsNewPlat: TTabSheet;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    deDatePlat: TDateEdit;
    ceNom: TRxCalcEdit;
    ceSumma: TCurrencyEdit;
    edSpravka: TEdit;
    btReady: TButton;
    quPlatPPostNo: TSmallintField;
    quPlatPSummaDolg: TBCDField;
    quPlatPBuh: TSmallintField;
    quPlatPSotrudNo: TSmallintField;
    quPlatPTipPlat: TSmallintField;
    quPlatPUserNo: TSmallintField;
    quPlatPServiceNo: TSmallintField;
    quPlatPDateInsert: TDateTimeField;
    quWork: TQuery;
    quPlatToNakl: TQuery;
    quPlatToNaklTip: TSmallintField;
    quPlatToNaklPlatNo: TIntegerField;
    quPlatToNaklNaklNo: TIntegerField;
    quPlatToNaklSumma: TBCDField;
    quPlatToNaklDateInsert: TDateTimeField;
    quSaleCash: TQuery;
    spGetArticle: TStoredProc;
    quSaleCashTovarNo: TSmallintField;
    quSaleCashKol: TBCDField;
    quSaleCashNameTovar: TStringField;
    quSaleCashPrice: TBCDField;
    quSaleCashNaklNo: TIntegerField;
    quSaleCashTip: TSmallintField;
    quSaleCashRasNo: TSmallintField;
    spGetArticleArticleNo: TSmallintField;
    spGetArticleNameTovar: TStringField;
    quSaleCashTipNDS: TIntegerField;
    quPlatPFinCentreNo: TSmallintField;
    spGetTovarFiscalGroupNo: TStoredProc;
    spGetTovarFiscalGroupNoIsExcise: TIntegerField;
    spGetTovarFiscalGroupNoTax1: TIntegerField;
    spGetTovarFiscalGroupNoTax2: TIntegerField;
    quSaleCashTax1Id: TIntegerField;
    quSaleCashTax2Id: TIntegerField;
    procedure acNextExecute(Sender: TObject);
    procedure acPriorExecute(Sender: TObject);
    procedure acSelectPostExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure Button3Click(Sender: TObject);
    procedure tsPlatPShow(Sender: TObject);
    procedure tsNewPlatShow(Sender: TObject);
    procedure btReadyClick(Sender: TObject);
    procedure tsNewPlatExit(Sender: TObject);
    procedure tsPostShow(Sender: TObject);
    procedure tsBuhShow(Sender: TObject);
    procedure quPlatPNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    RetPost:TRetPost;
    procedure SavePlat;
    procedure PrintCheck;
  public
    { Public declarations }
  end;

var
  fmReturnPlatP: TfmReturnPlatP;
  procedure ReturnPlatP;
implementation

uses data, IUtils;


{$R *.DFM}
procedure ReturnPlatP;
begin
 fmReturnPlatP:=TfmReturnPlatP.Create(Application);
 try
 fmReturnPlatP.tsBuh.TabVisible:=False;
 fmReturnPlatP.tsPlatP.TabVisible:=False;
 fmReturnPlatP.tsPost.TabVisible:=False;
 fmReturnPlatP.tsNewPlat.TabVisible:=False;

 with fmReturnPlatP do
  begin
   quTipNakl.Open;
   quTipNakl.First;
   RadioGroup1.Items.Clear;
//   PageControl1.Showing := False;
   while not quTipNakl.Eof do
    begin
     RadioGroup1.Items.Add(quTipNaklTipName.AsString);
     quTipNakl.Next;
    end;
   RadioGroup1.ItemIndex:=1; 
   quTipNakl.Close;
   PageControl1.ActivePage:=tsPost;
   fmReturnPlatP.ShowModal;
  end
 finally
 fmReturnPlatP.Free;
 end;
end;

procedure TfmReturnPlatP.acNextExecute(Sender: TObject);
begin
 if PageControl1.ActivePage=tsPost then
  PageControl1.ActivePage:=tsBuh
 else
  if PageControl1.ActivePage=tsBuh then
   PageControl1.ActivePage:=tsPlatP
  else
   if PageControl1.ActivePage=tsPlatP then
    PageControl1.ActivePage:=tsNewPlat;
end;

procedure TfmReturnPlatP.acPriorExecute(Sender: TObject);
begin
 if PageControl1.ActivePage=tsBuh then
  PageControl1.ActivePage:=tsPost
 else
  if PageControl1.ActivePage=tsPlatP then
   PageControl1.ActivePage:=tsBuh
  else
   if PageControl1.ActivePage=tsNewPlat then
    PageControl1.ActivePage:=tsPlatP;
end;

procedure TfmReturnPlatP.acSelectPostExecute(Sender: TObject);
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo>0 then
  begin
   cbNamePost.Text:=RetPost.NamePost;
  end;
end;

procedure TfmReturnPlatP.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acPrior.Enabled := PageControl1.ActivePage<>tsPost;
 acNext.Enabled  := PageControl1.ActivePage<>tsNewPlat;
 //((PageControl1.ActivePage=tsPost) and (RetPost.PostNo>0)) or  (PageControl1.ActivePage<>tsPost) ;
end;

procedure TfmReturnPlatP.Button3Click(Sender: TObject);
begin
 fmReturnPlatP.Close;
end;

procedure TfmReturnPlatP.tsPlatPShow(Sender: TObject);
begin
 btReady.Visible := False;
 quPlatP.Close;
 quPlatP.ParamByName('Buh').AsInteger:=RadioGroup1.ItemIndex+1;
 quPlatP.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
 quPlatP.Open;
end;

procedure TfmReturnPlatP.tsNewPlatShow(Sender: TObject);
begin
 if quPlatP.RecordCount > 0 then
   begin
     deDatePlat.Enabled := True;
     ceNom.Enabled := True;
     ceSumma.Enabled := True;
     edSpravka.Enabled := True;
     btReady.Visible := True;
     deDatePlat.Date := GetDateFromSQL;
     ceNom.Value := AutoIncrement(dmDataModule.quWork, 'Nom', 'PlatP_');
     ceSumma.Value := -ABS(fmReturnPlatP.quPlatPSumma.AsFloat);;
     edSpravka.Text := 'Возврат ('+quPlatPSpravka.AsString+')';
   end
   else tsNewPlatExit(Sender);

end;

procedure TfmReturnPlatP.btReadyClick(Sender: TObject);
begin
  SavePlat;
  fmReturnPlatP.Close;
end;

procedure TfmReturnPlatP.tsNewPlatExit(Sender: TObject);
begin
 deDatePlat.Enabled := False;
 ceNom.Enabled := False;
 ceSumma.Enabled := False;
 edSpravka.Enabled := False;
end;

procedure TfmReturnPlatP.SavePlat;
var
 PlatNo : integer;
 CurrentTime:TDate;
begin
 if (quPlatPBuh.AsInteger=1) or (quPlatPBuh.AsInteger=4) then
  if not (Application.MessageBox(PChar('Печатать чек ?'),'Оплата',MB_YESNO)=IDYES) then
     Exit;
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('INSERT INTO PlatP_(PlatNo, Nom, PostNo, DatePlat, Summa, ');
  quWork.SQL.Add('SummaDolg, Buh, Spravka, SotrudNo, TipPlat, UserNo, ServiceNo, FinCentreNo)');
  quWork.SQL.Add('VALUES(:PlatNo, :Nom, :PostNo, :DatePlat, :Summa, ');
  quWork.SQL.Add('       0, :Buh, :Spravka, :SotrudNo, 1, :UserNo, 1,:FinCentreNo)');
  quWork.Prepare;
  PlatNo := AutoIncrement(dmDataModule.quWork, 'PlatNo', 'PlatP_');
  quWork.ParamByName('PlatNo').AsInteger := PlatNo;
  quWork.ParamByName('Nom').AsInteger := AutoIncrement(dmDataModule.quWork, 'Nom', 'PlatP_');
  quWork.ParamByName('PostNo').AsInteger := fmReturnPlatP.quPlatPPostNo.AsInteger;
  quWork.ParamByName('DatePlat').AsDate := deDatePlat.Date;
  quWork.ParamByName('Summa').AsFloat := -ABS(quPlatPSumma.AsFloat);
  quWork.ParamByName('Buh').AsInteger := quPlatPBuh.AsInteger;
  quWork.ParamByName('Spravka').AsString := edSpravka.Text;
  quWork.ParamByName('SotrudNo').AsInteger := quPlatPSotrudNo.AsInteger;
  quWork.ParamByName('UserNo').AsInteger := data.UserNo;
  quWork.ParamByName('FinCentreNo').AsInteger := dmDataModule.FinCentreNo;
  quWork.ExecSQL;
  quWork.Close;
  quWork.SQL.Clear;

  quPlatToNakl.Close;
  quPlatToNakl.ParamByName('PlatNo').AsInteger :=quPlatPPlatNo.AsInteger;
  quPlatToNakl.Open;
  quPlatToNakl.First;

  while not quPlatToNakl.Eof do
    begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO PlatToNakl(Tip, PlatNo, NaklNo, Summa)');
     quWork.SQL.Add('VALUES(:Tip, :PlatNo, :NaklNo, :Summa)');
     quWork.Prepare;
     quWork.ParamByName('Tip').AsInteger := quPlatToNaklTip.AsInteger;
     quWork.ParamByName('PlatNo').AsInteger := PlatNo;
     quWork.ParamByName('NaklNo').AsInteger := quPlatToNaklNaklNo.AsInteger;
     quWork.ParamByName('Summa').AsFloat := -quPlatToNaklSumma.AsFloat;
     quWork.ExecSQL;
     quWork.Close;
     quWork.SQL.Clear;
     if (quPlatPBuh.AsInteger = 1) or (quPlatPBuh.AsInteger=4) then
       begin
         quSaleCash.Close;
         quSaleCash.ParamByName('PlatNo').AsInteger :=quPlatToNaklPlatNo.AsInteger;
         quSaleCash.ParamByName('NaklNo').AsInteger := quPlatToNaklNaklNo.AsInteger;
         quSaleCash.Open;
         //Печать чека
         PrintCheck;
         CurrentTime:=data.GetDateTimeFromSQL;
         quSaleCash.First;
         while not quSaleCash.Eof do
          begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO SaleCash( TovarNo, PostNo, PostNoFirst, DateSale, Kol, Price, NaklNo, Tip, PlatNo, RasNo)');
             quWork.SQL.Add('VALUES( :TovarNo, :PostNo, :PostNoFirst, :DateSale, :Kol, :Price, :NaklNo, :Tip, :PlatNo, :RasNo)');
             quWork.Prepare;
             quWork.ParamByName('TovarNo').AsInteger := quSaleCashTovarNo.AsInteger;
             quWork.ParamByName('PostNo').AsInteger := quPlatPPostNo.AsInteger;
             quWork.ParamByName('PostNoFirst').AsInteger := quPlatPPostNo.AsInteger;
             quWork.ParamByName('DateSale').AsDateTime :=CurrentTime;
             quWork.ParamByName('Kol').AsFloat := -quSaleCashKol.AsFloat;
             quWork.ParamByName('Price').AsFloat := quSaleCashPrice.AsFloat;
             quWork.ParamByName('NaklNo').AsInteger := quSaleCashNaklNo.AsInteger;
             quWork.ParamByName('Tip').AsInteger := quSaleCashTip.AsInteger;
             quWork.ParamByName('PlatNo').AsInteger := PlatNo;
             quWork.ParamByName('RasNo').AsInteger := quSaleCashRasNo.AsInteger;
             quWork.ExecSQL;
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('UPDATE Rashod SET KolOpl = KolOpl - :Kol ');
             quWork.SQL.Add('WHERE RasNo = :RasNo and NaklNo = :NaklNo');
             quWork.Prepare;
             quWork.ParamByName('Kol').AsFloat := quSaleCashKol.AsFloat;
             quWork.ParamByName('NaklNo').AsInteger := quSaleCashNaklNo.AsInteger;
             quWork.ParamByName('RasNo').AsInteger := quSaleCashRasNo.AsInteger;
             quWork.ExecSQL;
             quWork.Close;
             quWork.SQL.Clear;
             quSaleCash.Next;
          end;
         quSaleCash.Close;
       end;
     quPlatToNakl.Next;
    end;
  quPlatToNakl.Close;
end;

procedure TfmReturnPlatP.PrintCheck;
var
 Port:integer;
 Ini:TIniFile;
 KolOpl,Summa:Currency;
 NalogNDS1,NalogNDS2,IsExcise:SmallInt;
 CashName:string;
 ArticleNo:SmallInt;
 NameTovar:string;
begin
 Screen.Cursor:=crHourGlass;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Port:=Ini.ReadInteger('CashRegister','Port',2);
 CashName:=Ini.ReadString('CashRegister','CashName','MARIA');
 Ini.Free;

 if CashName='MARIA' then
  begin
 //  if VarIsEmpty(dmDataModule.FP) then
 //   dmDataModule.FP:=CreateOleObject('M301Manager.Application');

   // ---- 2023-07-28 --------
   //dmDataModule.FP.Init(Port,'1','1111111111',0,Application.Title);

   If data.InitFiscalReg_Maria() <> 1  then
    begin
     ShowMessage('Ошибка подключения к фискальному регистратору');
     exit;
    end;
   // ---- 2023-07-28 end --------

   try
   quSaleCash.First;
   if dmDataModule.FP.OpenReturnCheck('1')<>1 then ;
//     raise ECashError.Create('Ошибка открытия чека!');
   quSaleCash.First;
   while not quSaleCash.Eof do
    begin
     // определяем налоговые группы
     NalogNDS1:=quSaleCashTax1Id.AsInteger;
     NalogNDS2:=quSaleCashTax2Id.AsInteger;
     If NalogNDS2 = 0 Then
       IsExcise :=0
     else
       IsExcise :=1;

     {if quSaleCashTipNDS.AsInteger=1 then
      NalogNDS:=1
     else
      NalogNDS:=0;}

     // определяем налоговые группы (конец)

     KolOpl:=quSaleCashKol.AsCurrency;

     if ABS(KolOpl-Trunc(KolOpl))>=0.001 then
      begin
       spGetArticle.Close;
       spGetArticle.ParamByName('@KassaNo').AsInteger:=1;
       spGetArticle.ParamByName('@Tip').AsInteger:=quSaleCashTip.AsInteger;
       spGetArticle.ParamByName('@TovarNo').AsInteger:=quSaleCashTovarNo.AsInteger;
       spGetArticle.ParamByName('@Divided').AsInteger:=0;
       spGetArticle.ParamByName('@NameTovar').AsString:=quSaleCashNameTovar.AsString;
       spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
       spGetArticle.Open;
       ArticleNo:=spGetArticleArticleNo.AsInteger;
       NameTovar:=spGetArticleNameTovar.AsString;
       spGetArticle.Close;

       if Integer(Trunc(KolOpl))>0 then
        begin
         if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
         dmDataModule.FP.FiscalLine(NameTovar,
                                    Integer(Trunc(KolOpl)),//Кол-во *1000
                                    quSaleCashPrice.AsCurrency*100,//Цена*100
                                    0,//Делимость
                                    NalogNDS1,// Налог 1
                                    NalogNDS2,// Налог 2
                                    ArticleNo);
        end;
       spGetArticle.Close;
       spGetArticle.ParamByName('@KassaNo').AsInteger:=1;
       spGetArticle.ParamByName('@Tip').AsInteger:=quSaleCashTip.AsInteger;
       spGetArticle.ParamByName('@TovarNo').AsInteger:=quSaleCashTovarNo.AsInteger;
       spGetArticle.ParamByName('@Divided').AsInteger:=1;
       spGetArticle.ParamByName('@NameTovar').AsString:=quSaleCashNameTovar.AsString;
       spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
       spGetArticle.Open;
       ArticleNo:=spGetArticleArticleNo.AsInteger;
       NameTovar:=spGetArticleNameTovar.AsString;
       spGetArticle.Close;

       if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
       dmDataModule.FP.FiscalLine(NameTovar,
                                  Frac(KolOpl)*1000,//Кол-во *1000
                                  quSaleCashPrice.AsCurrency*100,//Цена*100
                                  1,//Делимость
                                  NalogNDS1,// Налог 1
                                  NalogNDS2,// Налог 2
                                  ArticleNo);

      end
     else
      begin
       spGetArticle.Close;
       spGetArticle.ParamByName('@KassaNo').AsInteger:=1;
       spGetArticle.ParamByName('@Tip').AsInteger:=quSaleCashTip.AsInteger;
       spGetArticle.ParamByName('@TovarNo').AsInteger:=quSaleCashTovarNo.AsInteger;
       spGetArticle.ParamByName('@Divided').AsInteger:=0;
       spGetArticle.ParamByName('@NameTovar').AsString:=quSaleCashNameTovar.AsString;
       spGetArticle.ParamByName('@IsExcise').AsInteger:=IsExcise;
       spGetArticle.Open;
       ArticleNo:=spGetArticleArticleNo.AsInteger;
       NameTovar:=spGetArticleNameTovar.AsString;
       spGetArticle.Close;

       if IsExcise = 1  then dmDataModule.FP.SetDoubledTaxCalcMode(NalogNDS2,NalogNDS1);   // + акцизный налог
       dmDataModule.FP.FiscalLine(NameTovar,
                                  KolOpl,//Кол-во
                                  quSaleCashPrice.AsCurrency*100,//Цена*100
                                  0,//Делимость
                                  NalogNDS1,// Налог 1
                                  NalogNDS2,// Налог 2
                                  ArticleNo);
      end;

     quSaleCash.Next;
    end;
    Summa:=dmDataModule.FP.CloseCheck;
    dmDataModule.FP.PutToDisplay('СУМА',format('%.2f',[Summa/100]));
    dmDataModule.FP.OpenCashBox;
    finally
    dmDataModule.FP.Done;
    Screen.Cursor:=crDefault;
    end; //try
  end;
end;


procedure TfmReturnPlatP.tsPostShow(Sender: TObject);
begin
 btReady.Visible := False;
end;

procedure TfmReturnPlatP.tsBuhShow(Sender: TObject);
begin
 btReady.Visible := False;
end;

procedure TfmReturnPlatP.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

end.
