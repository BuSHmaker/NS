unit PrintNaklRasTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxClass, frxDBSet;

type
  TfmPrintNaklRasTara = class(TForm)
    quRasTara: TQuery;
    dsRasTara: TDataSource;
    quRasTaraNameTara: TStringField;
    frxDBRasTara: TfrxDBDataset;
    quNaklRasTara: TQuery;
    quNaklRasTaraNom: TStringField;
    quNaklRasTaraPostNo: TSmallintField;
    quNaklRasTaraNameLong: TStringField;
    quNaklRasTaraDateNakl: TDateTimeField;
    quNaklRasTaraSumma: TBCDField;
    quRasTaraKol: TBCDField;
    quRasTaraPrice: TBCDField;
    quRasTaraKolBreak: TBCDField;
    quNaklRasTaraAddress: TStringField;
    quWork: TQuery;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quNaklRTara: TQuery;
    quRashodTara: TQuery;
    frxDBRashodTara: TfrxDBDataset;
    dsRashodTara: TDataSource;
    quNaklRTaraNameLong: TStringField;
    quNaklRTaraDateNakl: TDateTimeField;
    quNaklRTaraNom: TIntegerField;
    quNaklRTaraPostNo: TSmallintField;
    quNaklRTaraAddress: TStringField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraKolBreak: TBCDField;
    quRashodTaraPrice: TBCDField;
    quNaklRTaraSummaTara: TBCDField;
    quTaraPak_OLD: TQuery;
    quTaraPak_OLDTaraNo: TSmallintField;
    quTaraPak_OLDNameTara: TStringField;
    quTaraPak_OLDPrice: TBCDField;
    quTaraPak_OLDTipNo: TSmallintField;
    frDBTaraPak: TfrxDBDataset;
    dsTaraPak: TDataSource;
    quNaklRTaraBuh: TSmallintField;
    quTaraPak: TStoredProc;
    quTaraPakTaraNo: TSmallintField;
    quTaraPakPrice: TBCDField;
    quTaraPakNameTara: TStringField;
    quTaraPakTipNo: TSmallintField;
    frxDBNaklRTara: TfrxDBDataset;
    frxDBNaklRasTara: TfrxDBDataset;
    quTaraPakDolg: TBCDField;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    Spravka1,Spravka2:string;
    Kol:double;
    buh: integer;

  public
    { Public declarations }
  end;

var
  fmPrintNaklRasTara: TfmPrintNaklRasTara;
  procedure PrintNaklRasTara(NaklNo:integer);
  procedure PrintNaklRTaraFR(NaklNo:integer);
  procedure PrintNaklTaraReturn(NaklNo:integer);
implementation

uses data, Utils, GetSpravka2, PrintNaklRNal0;

{$R *.DFM}
procedure PrintNaklTaraReturn(NaklNo:integer);
begin
 fmPrintNaklRasTara:=TfmPrintNaklRasTara.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
{ fmGetSpravka2.cbxDogovor.Text:='Возвратная тара';
 if fmGetSpravka2.ShowModal=mrOk then
  begin
   fmPrintNaklRasTara.Spravka1:=fmGetSpravka2.cbxDogovor.Text;
   fmPrintNaklRasTara.Spravka2:=fmGetSpravka2.edTransport.Text;
  end;}
 with fmPrintNaklRasTara do
  begin
{   quWork.SQL.Clear;
   quWork.SQL.Add(' SELECT SUM(RashodTara.Kol) Kol '+
                  ' FROM RashodTara '+
                  ' WHERE (NaklNo=:NaklNo) ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;
   Kol:=quWork.FieldByName('Kol').AsCurrency;
   quWork.Close;

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;  }

   quNaklRTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklRTara.ParamByName('ReceiverName').AsString:=dmDataModule.NaklRKassaReceiverName;
   quNaklRTara.Open;
   Buh:= quNaklRTara.FieldByName('Buh').AsInteger;

   quTaraPak.ParamByName('@NaklNo').AsInteger:=NaklNo;
   quTaraPak.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   if not quTaraPak.IsEmpty then
     begin
      frxReport2.LoadFromFile(PathFR3+'RashNaklTara3.fr3');
      frxReport2.ShowReport;
     end;
  end;
 finally
 fmPrintNaklRasTara.quRashodTara.Close;
 fmPrintNaklRasTara.quPostContracts.Close;
 fmPrintNaklRasTara.quTaraPak.Close;
 fmPrintNaklRasTara.quNaklRTara.Close;
 fmGetSpravka2.Free;
 fmPrintNaklRasTara.Free;
 end;
end;

procedure PrintNaklRTaraFR(NaklNo:integer);
begin
 fmPrintNaklRasTara:=TfmPrintNaklRasTara.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
 fmGetSpravka2.cbxDogovor.Text:='Возвратная тара';
 if fmGetSpravka2.ShowModal=mrOk then
  begin
   fmPrintNaklRasTara.Spravka1:=fmGetSpravka2.cbxDogovor.Text;
   fmPrintNaklRasTara.Spravka2:=fmGetSpravka2.edTransport.Text;
  end;
 with fmPrintNaklRasTara do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add(' SELECT SUM(RashodTara.Kol) Kol '+
                  ' FROM RashodTara '+
                  ' WHERE (NaklNo=:NaklNo) ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;
   Kol:=quWork.FieldByName('Kol').AsCurrency;
   quWork.Close;

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;
   quNaklRTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklRTara.Open;
   quTaraPak.ParamByName('@NaklNo').AsInteger:=NaklNo;
   quTaraPak.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'RashNaklTara2.fr3');
   frxReport2.ShowReport;
  end;
 finally
 fmPrintNaklRasTara.quRashodTara.Close;
 fmPrintNaklRasTara.quTaraPak.Close;
 fmPrintNaklRasTara.quPostContracts.Close;
 fmPrintNaklRasTara.quNaklRTara.Close;
 fmGetSpravka2.Free;
 fmPrintNaklRasTara.Free;
 end;
end;

procedure PrintNaklRasTara(NaklNo:integer);
begin
 fmPrintNaklRasTara:=TfmPrintNaklRasTara.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
 fmGetSpravka2.cbxDogovor.Text:='Возвратная тара';

{ with fmPrintNaklRasTara do
  begin
     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka2.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
          fmGetSpravka2.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
   if fmGetSpravka2.cbxDogovor.Items.Count > 0 then fmGetSpravka2.cbxDogovor.Text := fmGetSpravka2.cbxDogovor.Items[0];
 end;}

 if fmGetSpravka2.ShowModal=mrOk then
  begin
   fmPrintNaklRasTara.Spravka1:=fmGetSpravka2.cbxDogovor.Text;
   fmPrintNaklRasTara.Spravka2:=fmGetSpravka2.edTransport.Text;
  end;
 with fmPrintNaklRasTara do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SUM(RasTara.Kol) Kol '+
                  'from RasTara '+
                  'where (NaklNo=:NaklNo)');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;
   Kol:=quWork.FieldByName('Kol').AsCurrency;
   quWork.Close;

   quRasTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRasTara.Open;
   quNaklRasTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklRasTara.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'RashNaklTara0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmPrintNaklRasTara.quRasTara.Close;
 fmPrintNaklRasTara.quPostContracts.Close;
 fmPrintNaklRasTara.quNaklRasTara.Close;
 fmGetSpravka2.Free;
 fmPrintNaklRasTara.Free;
 end;
end;

procedure TfmPrintNaklRasTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   if (buh = 3) and (dmDataModule.PrintingMode <> 0) then
    dmDataModule.quWork.ParamByName('PostNo').AsInteger:=dmDataModule.NaklRKassaSenderNo
   else
    dmDataModule.quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quWork.Open;
   ParValue:=dmDataModule.quWork.FieldByName('NameLong').AsString;
   dmDataModule.quWork.Close;
  end;

 if ParName='NaklNomDate' then
  begin
   ParValue:='Расходная накладная № '+quNaklRasTaraNom.AsString+' от '+
              quNaklRasTaraDateNakl.AsString;
  end;

 if ParName='Spravka1' then
  begin
   ParValue:='Основание: '+fmPrintNaklRasTara.Spravka1;
  end;

 if ParName='Spravka2' then
  begin
   ParValue:='Транспорт: '+fmPrintNaklRasTara.Spravka2;
  end;

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(quNaklRasTaraSumma.AsFloat))+format('грн. %.2d коп',[Round(Frac(quNaklRasTaraSumma.AsFloat)*100)]);


 if ParName='KolString' then
  begin
   ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);
  end;

end;

end.
