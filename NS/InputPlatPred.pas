unit InputPlatPred;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, DB, DBTables, IniFiles, ComObj, Variants;

type
  TfmInPlatPred = class(TForm)
    paBottom: TPanel;
    bbCancel: TBitBtn;
    deDate: TDBEdit;
    deSumma: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    deNom: TDBEdit;
    Label3: TLabel;
    DBMemo1: TDBMemo;
    Label5: TLabel;
    Bevel1: TBevel;
    lcBuh: TDBLookupComboBox;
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
    quPlatPSpravka: TStringField;
    quPlatPBuhName: TStringField;
    dsPlatP: TDataSource;
    UpdatePlatP: TUpdateSQL;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quWork: TQuery;
    quInsertSaleCash: TQuery;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    quPlatPFinCentreNo: TSmallintField;
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure lcBuhExit(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInPlatPred: TfmInPlatPred;
  procedure PrihodPredopl;
implementation

uses data, Post;

{$R *.DFM}
procedure PrihodPredopl;
var
 RetPost:TRetPost;
 Summa:Currency;
 Ini:TIniFile;
 Res:Integer;
 s:string;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then Exit;

 fmInPlatPred:=TfmInPlatPred.Create(Application);
 try
 fmInPlatPred.quTipNakl.Open;
 fmInPlatPred.quPlatP.Open;
 fmInPlatPred.quPlatP.Insert;
 fmInPlatPred.quPlatPPostNo.AsInteger:=RetPost.PostNo;

 if (fmInPlatPred.ShowModal=mrOk) and
    (fmInPlatPred.quPlatPSumma.AsCurrency>0) then
  begin
   with fmInPlatPred do
    begin
     fmInPlatPred.quPlatPSummaDolg.AsCurrency:=fmInPlatPred.quPlatPSumma.AsCurrency;
     fmInPlatPred.quPlatP.Post;
     if (fmInPlatPred.quPlatPBuh.AsInteger=1) and
        (Application.MessageBox(PChar('Печатать чек ?'),'Оплата',MB_YESNO)=IDYES) then
      begin
        Screen.Cursor:=crHourGlass;
        InputQuery(Application.Title,'Назначение платежа.',s);
     {  // ---- 2023-07-28 --------
        if VarIsEmpty(dmDataModule.FP) then
         dmDataModule.FP:=CreateOleObject('M301Manager.Application');
        Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');

        if not VarIsEmpty(dmDataModule.FP) then
         dmDataModule.FP.Init(Ini.ReadInteger('CashRegister','Port',2),'1','1111111111',0,Application.Title);
        Ini.Free;
     }
        If data.InitFiscalReg_Maria() <> 1  then
         begin
          ShowMessage('Ошибка подключения к фискальному регистратору');
          exit;
         end;
        // ---- 2023-07-28 end --------
        
        dmDataModule.FP.OpenCheck('1');
        quWork.SQL.Clear;
        quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
        quWork.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
        quWork.Open;
        dmDataModule.FP.FreeTextLine(1,1,0,'Покупатель'+quWork.FieldByName('NameLong').AsString);
        quWork.Close;
        Res:=dmDataModule.FP.FiscalLine(s,
                             1,//Кол-во
                             fmInPlatPred.quPlatPSumma.AsCurrency*100,//Цена*100
                             0,//Делимость
                             1,// Налог
                             0,// Налог
                             9999);
        if Res<>-1 then
         begin
          quInsertSaleCash.ParamByName('TovarNo').AsInteger:=-1;
          quInsertSaleCash.ParamByName('DateSale').AsDateTime:=Now();
          quInsertSaleCash.ParamByName('Kol').AsFloat:=1;
          quInsertSaleCash.ParamByName('Price').AsFloat:=quPlatPSumma.AsCurrency;
          quInsertSaleCash.ParamByName('PostNoFirst').AsInteger:=quPlatPPostNo.AsInteger;
          quInsertSaleCash.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
          quInsertSaleCash.ParamByName('NaklNo').AsInteger:=0;
          quInsertSaleCash.ExecSQL;
         end;
        Summa:=dmDataModule.FP.CloseCheck;
        dmDataModule.FP.PutToDisplay('СУМА',format('%.2f',[Summa/100]));
        dmDataModule.FP.OpenCashBox;
        dmDataModule.FP.Done;

        Screen.Cursor:=crHourGlass;
      end;
    end;
   end
 else
  fmInPlatPred.quPlatP.Cancel;
 finally
 fmInPlatPred.quPlatP.Close;
 fmInPlatPred.quTipNakl.Close;
 fmInPlatPred.Free;
 end;
end;

procedure TfmInPlatPred.quPlatPBeforePost(DataSet: TDataSet);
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

procedure TfmInPlatPred.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Date();
 quPlatPSumma.AsCurrency:=0;
 quPlatPUserNo.AsInteger:=UserNo;
 quPlatPBuh.AsInteger:=2;
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

procedure TfmInPlatPred.lcBuhExit(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 quMaxNom.Close;
 quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
 quMaxNom.Open;
 quPlatPNom.AsInteger:=quMaxNomNom.AsInteger+1;
 quMaxNom.Close;
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatPred.bbOkClick(Sender: TObject);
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
 fmInPlatPred.Close;
 fmInPlatPred.ModalResult:=mrOk;
end;

end.
