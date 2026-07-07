unit NaklNDS2011;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Db, DBTables, frxClass, frxDBSet, frxVariables, RxQuery, DateUtil,
  StdCtrls, SelNakl0, Data;

const
 Date1 = '16.12.2011';
 Date2 = '01.03.2014';
 Date3 = '01.12.2014';

type
  TfmNaklNDS2011 = class(TForm)
    quWork: TQuery;
    quNaklR: TQuery;
    quRashod: TQuery;
    quRashodTara: TQuery;
    quSelfPost: TQuery;
    quPostContracts: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodTaras: TBCDField;
    quSelfPostNameLong: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quRashodDateNakl: TDateTimeField;
    quPostContractsFullNameContract: TStringField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRCodeNDS: TStringField;
    quNaklRNoSvidNDS: TStringField;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    quReestrNalog: TQuery;
    quRashodSvod: TQuery;
    quReestrNalogDateReestr: TDateTimeField;
    quReestrNalogNalogNom: TStringField;
    quReestrNalogNameLong: TStringField;
    quReestrNalogPhone: TStringField;
    quReestrNalogAddress: TStringField;
    quReestrNalogNoSvidNDS: TStringField;
    quReestrNalogCodeNDS: TStringField;
    quPostContractsSvod: TQuery;
    quPostContractsSvodNameContract: TStringField;
    quPostContractsSvodNomContract: TStringField;
    quPostContractsSvodDateContract: TDateTimeField;
    quPostContractsSvodFullNameContract: TStringField;
    GroupBox3: TGroupBox;
    quRashodRet: TQuery;
    quRashodRetDateNakl: TDateTimeField;
    quRashodRetKol: TBCDField;
    quRashodRetPrice: TBCDField;
    quRashodRetPriceWithOutNDS: TFloatField;
    quRashodRetNameTovar: TStringField;
    quRashodRetEdIzm: TStringField;
    quRashodRetReason: TStringField;
    quNaklList: TQuery;
    quReestrNalogTipDocNo: TSmallintField;
    quRashodTipNDS: TSmallintField;
    quRashodRetTipNDS: TSmallintField;
    GroupBox4: TGroupBox;
    quNaklP: TQuery;
    quNaklPDateNakl: TDateTimeField;
    quNaklPNom: TIntegerField;
    quNaklPNameLong: TStringField;
    quNaklPCodeNDS: TStringField;
    quNaklPNoSvidNDS: TStringField;
    quNaklPAddress: TStringField;
    quNaklPPhone: TStringField;
    quPrihod: TQuery;
    quPrihodDateNakl: TDateTimeField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodPriceWithOutNDS: TFloatField;
    quPrihodNameTovar: TStringField;
    quPrihodEdIzm: TStringField;
    quPrihodReason: TStringField;
    quPrihodTip: TSmallintField;
    quPrihodPrihNo: TSmallintField;
    quPrihodTipNDS: TSmallintField;
    quPostContracts2: TQuery;
    quPostContracts2NameContract: TStringField;
    quPostContracts2NomContract: TStringField;
    quPostContracts2DateContract: TDateTimeField;
    quPostContracts2FullNameContract: TStringField;
    GroupBox5: TGroupBox;
    quPost: TQuery;
    quPost2: TQuery;
    quSchet: TQuery;
    quMSchet: TQuery;
    quPostPostNo: TSmallintField;
    quPostNameLong: TStringField;
    quPostNoSvidNDS: TStringField;
    quPostCodeNDS: TStringField;
    quPostAddress: TStringField;
    quPostPhone: TStringField;
    quPostRS: TStringField;
    quPostMFO: TStringField;
    quPostNameBank: TStringField;
    quPostAddressBank: TStringField;
    quPostOKPO: TStringField;
    quPost2PostNo: TSmallintField;
    quPost2NameLong: TStringField;
    quPost2NoSvidNDS: TStringField;
    quPost2CodeNDS: TStringField;
    quPost2Address: TStringField;
    quPost2Phone: TStringField;
    quPost2RS: TStringField;
    quPost2MFO: TStringField;
    quPost2NameBank: TStringField;
    quPost2AddressBank: TStringField;
    quPost2OKPO: TStringField;
    quMSchetNaklNo: TIntegerField;
    quMSchetNom: TStringField;
    quMSchetPostNo: TSmallintField;
    quMSchetDateNakl: TDateTimeField;
    quSchetTip: TSmallintField;
    quSchetKol: TBCDField;
    quSchetPriceOut: TBCDField;
    quSchetPriceWithOutNDS: TFloatField;
    quSchetNameTovar: TStringField;
    quSchetEdIzm: TStringField;
    quMSchetSummaAll: TBCDField;
    quRashodSvodTara: TQuery;
    quRashodSvodTaras: TBCDField;
    quRashodRetCodeUKT: TStringField;
    quPrihodCodeUKT: TStringField;
    quNaklListDocNo: TIntegerField;
    GroupBox6: TGroupBox;
    quPrintReestr: TRxQuery;
    quPrintReestrDateReestr: TDateTimeField;
    quPrintReestrNalogNom: TStringField;
    quPrintReestrName: TStringField;
    quPrintReestrSumma: TBCDField;
    quPrintReestrSummaNDS: TBCDField;
    quPrintReestrTip: TStringField;
    quRashodSvodDateNakl: TDateTimeField;
    quRashodSvodNameTovar: TStringField;
    quRashodSvodCodeUKT: TStringField;
    quRashodSvodEdIzm: TStringField;
    quRashodSvodKol: TBCDField;
    quRashodSvodPriceOut: TBCDField;
    quRashodSvodPriceWithOutNDS: TFloatField;
    quRashodSvodTipNDS: TIntegerField;
    quRashodCodeUKT: TStringField;
    quRashodSvodSumWithOutNDS: TBCDField;
    UpdateSQL1: TUpdateSQL;
  private
    { Private declarations }
    SumNDS,SumNDS_20,SumNDS_7, SumNakl, SumRet,SumRetNDS_20,SumRetNDS,SumRetNDS_7, SumWithOutNDS_0, SumWithOutNDS_20,SumWithOutNDS_7,SumWithOutNDS_No, SummaNDS:double;
    SumWithOutNDS_0_kor, SumWithOutNDS_20_kor,SumWithOutNDS_7_kor,SumWithOutNDS_No_kor: currency;
    SumRetWithOutNDS_0, SumRetWithOutNDS_No,SumRetWithOutNDS_7 : double;
    formattedDateTime, FIO, NalogNom, DateNalog, DateNalog2 : string;
    b_20,b_7,b_0,b_No:TBookmark;
  public
    { Public declarations }
  end;

var
  fmNaklNDS2011: TfmNaklNDS2011;
  procedure PrintNaklNds2011(NaklNo:integer);
  procedure PrintNaklNds2011Svod(ReestrNo:integer);
  procedure PrintNaklRetNds2011Svod(ReestrNo:integer);
  procedure PrintNaklRetNds2011Prihod(NaklNo:integer);
  procedure PrintSchetFromOrder(NaklNo: integer);
  function PadLeft(aStr: string; aSize: Integer; aCh: char ): string;
  procedure GetDatesForNalog(var DT1,DT2,DT3: TDateTime);
  function GetDateForPrintNalog():TDateTime ;
  procedure PrintReestrNalogNakl(RetSelNakl:TRetSelNakl);
  function CreateNalogNakl(NaklNo: Integer;DateNakl:TDate):Integer;

implementation

uses GetSpravka, IniFiles, Days0, qrNaklNdsNew, Math, dataPrint, GetSpravka2, Utils,
     GetDate0,GlobalNomForDoc0;
{$R *.dfm}

// *******************************************************************************************************
// Печать налоговой накладной
// *******************************************************************************************************
procedure PrintNaklNds2011(NaklNo:integer);
var
 DT1,DT2,DT3:TDateTime;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);

 GetDatesForNalog(DT1,DT2,DT3);

 try
 with fmNaklNds2011 do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
   if data.InsertHistoryDoc then
     begin
       quWork.SQL.Clear;
       quWork.SQL.Add('insert into HistoryDoc '+
                      ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                      'values '+
                      ' (2,:NaklNo,''Печать налоговой накладной'',:UserNo,14)');
       quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
    end;

   quNaklR.ParamByName('NaklNo').Asinteger:=NaklNo;
   quNaklR.Open;
   quRashod.ParamByName('NaklNo').Asinteger:=NaklNo;
   if (quNaklRDateNakl.AsDateTime >= DT1) then
    quRashod.ParamByName('Tip').Asinteger:=2012
   else
    quRashod.ParamByName('Tip').Asinteger:=2011;
   quRashod.Open;
   quRashodTara.ParamByName('NaklNo').Asinteger:=NaklNo;
   quRashodTara.Open;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   SumNakl:=0;
   SumNDS:=0;
   SumWithOutNDS_0 := 0;
   SumWithOutNDS_No := 0;

   quRashod.First;
    while not quRashod.Eof do
    begin
     SumNakl:=SumNakl+(quRashodKol.AsFloat*quRashodPriceOut.AsFloat);
     case quRashodTipNDS.AsInteger of
      2: SumWithOutNDS_0  := SumWithOutNDS_0 + quRashodPriceOut.AsFloat*quRashodKol.AsFloat;  // тип НДС равен 0%
      3: SumWithOutNDS_No := SumWithOutNDS_No+ quRashodPriceOut.AsFloat*quRashodKol.AsFloat;  // тип НДС равен БезНДС;
     else  // тип НДС не равен 0% и не равен БезНДС
         SumNDS:= SumNDS+(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat)*quRashodKol.AsFloat;
     end;
     quRashod.Next;
    end;

   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   FIO:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   quPostContracts.Close;
   quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPostContracts.Open;
   quPostContracts.First;
   fmGetSpravka.cbxDogovor.Items.Clear;
   while not quPostContracts.Eof do
    begin
{     fmGetSpravka.cbxDogovor.Items.Add(Format('%s № %s от %s',
                             [quPostContractsNameContract.AsString,
                              quPostContractsNomContract.AsString,
                              quPostContractsDateContract.AsString]));}
     fmGetSpravka.cbxDogovor.Items.Add(quPostContractsFullNameContract.AsString);

     quPostContracts.Next;
    end;
//   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];
   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.ItemIndex := 0;
   fmGetSpravka.ShowModal;

   Screen.Cursor:=crDefault;

   with dmPrint do
    begin
     if (quNaklRDateNakl.AsDateTime >= DT1) then
      frxReport1.LoadFromFile(PathFR3+'NaklRNds2012.fr3',true)
     else
      frxReport1.LoadFromFile(PathFR3+'NaklRNds2011.fr3',true);

     frxDBData1.DataSet := quRashod;

     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['SumNakl']:= RoundTo(SumNakl +0.00000001,-2)+quRashodTaras.AsFloat;
//     frxReport1.Script.Variables['SumNaklWithOutTara']:= RoundTo(SumNakl +0.00000001,-2);
     frxReport1.Script.Variables['SumRetTara']:= quRashodTaras.AsFloat;
     frxReport1.Script.Variables['SumNDS']:= RoundTo(SumNDS,-2);
     frxReport1.Script.Variables['SumWithOutNDS']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2);

     frxReport1.Script.Variables['SumWithOutNDS_0'] := RoundTo(SumWithOutNDS_0,-2);
     frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumWithOutNDS_20']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumNakl_20']:= RoundTo(SumNakl+0.00000001,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);

     DateTimeToString(formattedDateTime, 'ddmmyyyy', quNaklRDateNakl.AsDateTime);
     frxReport1.Script.Variables['NomNakl']:= PadLeft(quNaklRNom.AsString,7,' ');
     frxReport1.Script.Variables['DateNakl']:=formattedDateTime;
     frxReport1.Script.Variables['FIO']:=FIO;

     frxReport1.Script.Variables['SelfName']:=quSelfPostNameLong.AsString;
     frxReport1.Script.Variables['SelfAddress']:=quSelfPostAddress.AsString;
     frxReport1.Script.Variables['SelfCodeNDS']:=PadLeft(quSelfPostCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['SelfNoSvidNDS']:=PadLeft(quSelfPostNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['SelfPhone']:=PadLeft(quSelfPostPhone.AsString,10,' ');

     frxReport1.Script.Variables['CustomerName']:=quNaklRNameLong.AsString;
     frxReport1.Script.Variables['CustomerAddress']:=quNaklRAddress.AsString;
     frxReport1.Script.Variables['CustomerCodeNDS']:=PadLeft(quNaklRCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['CustomerNoSvidNDS']:=PadLeft(quNaklRNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['CustomerPhone']:=PadLeft(quNaklRPhone.AsString,10,' ');

     frxReport1.Script.Variables['VidDogovor']:= fmGetSpravka.cbVid.Text;
     frxReport1.Script.Variables['FormOplat']:= fmGetSpravka.cbForma.Text;

     frxReport1.Script.Variables['NomContract']:= PadLeft('',10,' ');
     frxReport1.Script.Variables['DateContract']:= PadLeft('',8,' ');

     if ((Trim(quNaklRCodeNDS.AsString) <> '0') and (Trim(quNaklRCodeNDS.AsString) <> '')) then
      begin
       frxReport1.Script.Variables['Znak1']:= 'X';
       frxReport1.Script.Variables['Znak2']:= '';
       frxReport1.Script.Variables['Znak2_1']:= '';
       frxReport1.Script.Variables['Znak2_2']:= '';
      end
     else
      begin
       frxReport1.Script.Variables['Znak1']:= '';
       frxReport1.Script.Variables['Znak2']:= 'X';
       frxReport1.Script.Variables['Znak2_1']:= '0';
       frxReport1.Script.Variables['Znak2_2']:= '2';
      end;

     if (quNaklRdateNakl.AsDateTime >= StrToDate('01.01.2012')) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('select * from Rashod,Tovar,VidTov where Rashod.TovarNo = Tovar.TovarNo'+
                      ' and  Tovar.VidNo = VidTov.VidNo'+
                      ' and  (VidTov.PrintAkziz = 1 or VidTov.IsImport=1) '+
                      ' and  Rashod.NaklNo = :NaklNo');

       quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
       quWork.Open;
       if (quWork.IsEmpty) then
         frxReport1.Script.Variables['erpn']:= ''
       else
        if ((Trim(quNaklRCodeNDS.AsString) <> '0') and (Trim(quNaklRCodeNDS.AsString) <> '')) then
          frxReport1.Script.Variables['erpn']:= 'X'
        else
          frxReport1.Script.Variables['erpn']:= ''  ;

       quWork.close;
      end
     else
      frxReport1.Script.Variables['erpn']:= ''  ;


     quPostContracts.First;
     while not quPostContracts.Eof do
     begin
       if quPostContracts.FieldByName('FullNameContract').AsString = fmGetSpravka.cbxDogovor.Text then
        begin
         frxReport1.Script.Variables['NomContract']:= PadLeft(quPostContractsNomContract.AsString,10,' ');
         DateTimeToString(formattedDateTime, 'ddmmyyyy', quPostContractsDateContract.AsDateTime);
         frxReport1.Script.Variables['DateContract']:= formattedDateTime;
  //       frxReport1.Script.Variables['NameContract']:= quPostContractsNameContract.AsString;
         quPostContracts.Last;
        end;
       quPostContracts.Next;
     end;

     frxReport1.ShowReport;
    end;
  end;

 finally
 fmNaklNDS2011.quNaklR.Close;
 fmNaklNDS2011.quSelfPost.Close;
 fmNaklNDS2011.quRashod.Close;
 fmNaklNDS2011.quRashodTara.Close;
 fmNaklNDS2011.quPostContracts.Close;
 fmNaklNDS2011.Free;
 fmGetSpravka.Free;
 end;
end;

// *******************************************************************************************************
// Печать сводной налоговой накладной
// *******************************************************************************************************
procedure PrintNaklNds2011Svod(ReestrNo:integer);
var
 DT1,DT2,DT3:TDateTime;

begin
 Screen.Cursor:=crHourGlass;
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);

 GetDatesForNalog(DT1,DT2,DT3);

 try
 with fmNaklNds2011 do
  begin
   quReestrNalog.ParamByName('ReestrNo').Asinteger:=ReestrNo;
   quReestrNalog.Open;
   quRashodSvod.ParamByName('ReestrNo').Asinteger:=ReestrNo;
   if (quReestrNalogDateReestr.AsDateTime >= DT1) then
    quRashodSvod.ParamByName('Tip').Asinteger:=2012
   else
    quRashodSvod.ParamByName('Tip').Asinteger:=2011;

   quRashodSvod.Open;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quRashodSvodTara.ParamByName('ReestrNo').Asinteger:=ReestrNo;
   quRashodSvodTara.Open;
   SumNakl:=0;
   SumNDS:=0; SumNDS_20:=0;SumNDS_7:=0;
   SumWithOutNDS_0 := 0;
   SumWithOutNDS_No:= 0;
   SumWithOutNDS_7 := 0;
   SumWithOutNDS_20:= 0;
   SumWithOutNDS_0_kor := 0;
   SumWithOutNDS_No_kor:= 0;
   SumWithOutNDS_7_kor := 0;
   SumWithOutNDS_20_kor:= 0;
   b_20:=nil;
   b_0 :=nil;
   b_7 :=nil;
   b_No:=nil;

   quRashodSvod.First;
    while not quRashodSvod.Eof do
    begin
     SumNakl:=SumNakl+(quRashodSvodKol.AsFloat*quRashodSvodPriceOut.AsFloat);
     case quRashodSvodTipNDS.AsInteger of
      1: begin SumWithOutNDS_20 := SumWithOutNDS_20 + quRashodSvodPriceWithOutNDS.AsFloat*quRashodSvodKol.AsFloat;  // тип НДС равен 20%
               SumWithOutNDS_20_kor:=SumWithOutNDS_20_kor+quRashodSvodSumWithOutNDS.AsCurrency;
               if (b_20 = nil) then b_20:=quRashodSvod.GetBookmark;
               SumNDS_20:= SumNDS_20+(quRashodSvodPriceOut.AsFloat-quRashodSvodPriceWithOutNDS.AsFloat)*quRashodSvodKol.AsFloat;
         end;
      2: begin SumWithOutNDS_0  := SumWithOutNDS_0  + quRashodSvodPriceWithOutNDS.AsFloat*quRashodSvodKol.AsFloat;  // тип НДС равен 0%
               SumWithOutNDS_0_kor:=SumWithOutNDS_0_kor+quRashodSvodSumWithOutNDS.AsCurrency;
               if (b_0 = nil) then b_0:=quRashodSvod.GetBookmark;
         end;
      3: begin SumWithOutNDS_No := SumWithOutNDS_No + quRashodSvodPriceWithOutNDS.AsFloat*quRashodSvodKol.AsFloat;  // тип НДС равен БезНДС;
               SumWithOutNDS_No_kor:=SumWithOutNDS_No_kor+quRashodSvodSumWithOutNDS.AsCurrency;
               if (b_No = nil) then b_No:=quRashodSvod.GetBookmark;
         end;
      4: begin SumWithOutNDS_7  := SumWithOutNDS_7  + quRashodSvodPriceWithOutNDS.AsFloat*quRashodSvodKol.AsFloat;  // тип НДС равен 7%;
               SumWithOutNDS_7_kor:=SumWithOutNDS_7_kor+quRashodSvodSumWithOutNDS.AsCurrency;
               if (b_7 = nil) then b_7:=quRashodSvod.GetBookmark;
         end;
     end;
     SumNDS:= SumNDS+(quRashodSvodPriceOut.AsFloat-quRashodSvodPriceWithOutNDS.AsFloat)*quRashodSvodKol.AsFloat;
     quRashodSvod.Next;
    end;

   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   FIO:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   quPostContractsSvod.Close;
   quPostContractsSvod.ParamByName('ReestrNo').AsInteger:=ReestrNo;
   quPostContractsSvod.Open;
   quPostContractsSvod.First;
   fmGetSpravka.cbxDogovor.Items.Clear;
   while not quPostContractsSvod.Eof do
    begin
     fmGetSpravka.cbxDogovor.Items.Add(quPostContractsSvodFullNameContract.AsString);
     quPostContractsSvod.Next;
    end;

   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.ItemIndex := 0;
   fmGetSpravka.ShowModal;


   with dmPrint do
    begin
     frxDBData1.DataSet := quRashodSvod;
//     frxReport1.LoadFromFile(PathFR3+'NaklRNds2011.fr3',true);
{     if (quReestrNalogDateReestr.AsDateTime >= DT1) then
      if (quReestrNalogDateReestr.AsDateTime >= DT2) then
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014.fr3',true)
      else
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2012.fr3',true)
     else
      frxReport1.LoadFromFile(PathFR3+'NaklRNds2011.fr3',true);
}
     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['SumNakl']:= RoundTo(SumNakl +0.00000001,-2)+quRashodSvodTaras.AsFloat;
 //    frxReport1.Script.Variables['SumNaklWithOutTara']:= RoundTo(SumNakl +0.00000001,-2);
     frxReport1.Script.Variables['SumRetTara']:=quRashodSvodTaras.AsFloat;
     frxReport1.Script.Variables['SumNDS']   := RoundTo(SumNDS,-2);
     frxReport1.Script.Variables['SumNDS_20']:= RoundTo(SumNDS_20,-2);
     frxReport1.Script.Variables['SumNDS_7'] := RoundTo(SumNDS,-2)-RoundTo(SumNDS_20,-2);

     frxReport1.Script.Variables['SumWithOutNDS']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2);
 //-------------- добавлено 09.04.2014    -------------------------------------------
     if SumWithOutNDS_20 <> 0 then begin
      frxReport1.Script.Variables['SumWithOutNDS_0'] := RoundTo(SumWithOutNDS_0,-2);
      frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumWithOutNDS_No,-2);
      frxReport1.Script.Variables['SumWithOutNDS_7'] := RoundTo(SumWithOutNDS_7,-2);
      frxReport1.Script.Variables['SumWithOutNDS_20']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2)- RoundTo(SumWithOutNDS_7,-2)-RoundTo(SumNDS,-2);
      frxReport1.Script.Variables['SumNakl_20']      := RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2)- RoundTo(SumWithOutNDS_7,-2)-(RoundTo(SumNDS,-2)-RoundTo(SumNDS_20,-2));
      frxReport1.Script.Variables['SumNakl_7']       := RoundTo(SumWithOutNDS_7,-2)+RoundTo(SumNDS,-2)-RoundTo(SumNDS_20,-2);
     end
     else if SumWithOutNDS_7 <> 0 then begin
           frxReport1.Script.Variables['SumWithOutNDS_0'] := RoundTo(SumWithOutNDS_0,-2);
           frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumWithOutNDS_No,-2);
           frxReport1.Script.Variables['SumWithOutNDS_7'] := RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);
           frxReport1.Script.Variables['SumNakl_7']       := RoundTo(SumNakl+0.00000001,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);
           frxReport1.Script.Variables['SumWithOutNDS_20']:=0;
           frxReport1.Script.Variables['SumNakl_20']      :=0;
          end
          else if SumWithOutNDS_0 <> 0 then begin
                frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumWithOutNDS_No,-2);
                frxReport1.Script.Variables['SumWithOutNDS_0'] := RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2) -RoundTo(SumWithOutNDS_No,-2);
                frxReport1.Script.Variables['SumWithOutNDS_20']:=0;
                frxReport1.Script.Variables['SumWithOutNDS_7'] :=0;
                frxReport1.Script.Variables['SumNakl_20']      :=0;
                frxReport1.Script.Variables['SumNakl_7']       := 0;
               end
               else begin
                     frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2) ;
                     frxReport1.Script.Variables['SumWithOutNDS_20']:=0;
                     frxReport1.Script.Variables['SumWithOutNDS_7'] :=0;
                     frxReport1.Script.Variables['SumWithOutNDS_0'] :=0;
                     frxReport1.Script.Variables['SumNakl_20']      :=0;
                     frxReport1.Script.Variables['SumNakl_7']       :=0;
                    end;

      if (frxReport1.Script.Variables['SumWithOutNDS_20'] <> SumWithOutNDS_20_kor) then begin
       quRashodSvod.GotoBookmark(b_20);
       quRashodSvod.Edit;
       quRashodSvodSumWithOutNDS.AsCurrency:= quRashodSvodSumWithOutNDS.AsCurrency+ frxReport1.Script.Variables['SumWithOutNDS_20'] - SumWithOutNDS_20_kor;
       quRashodSvod.Post;
      end;

      if (frxReport1.Script.Variables['SumWithOutNDS_7'] <> SumWithOutNDS_7_kor) then begin
       quRashodSvod.GotoBookmark(b_7);
       quRashodSvod.Edit;
       quRashodSvodSumWithOutNDS.AsCurrency:= quRashodSvodSumWithOutNDS.AsCurrency+ frxReport1.Script.Variables['SumWithOutNDS_7'] - SumWithOutNDS_7_kor;
       quRashodSvod.Post;
      end;

      if (frxReport1.Script.Variables['SumWithOutNDS_0'] <> SumWithOutNDS_0_kor) then begin
       quRashodSvod.GotoBookmark(b_0);
       quRashodSvod.Edit;
       quRashodSvodSumWithOutNDS.AsCurrency:= quRashodSvodSumWithOutNDS.AsCurrency+ frxReport1.Script.Variables['SumWithOutNDS_0'] - SumWithOutNDS_0_kor;
       quRashodSvod.Post;
      end;

      if (frxReport1.Script.Variables['SumWithOutNDS_No'] <> SumWithOutNDS_No_kor) then begin
       quRashodSvod.GotoBookmark(b_No);
       quRashodSvod.Edit;
       quRashodSvodSumWithOutNDS.AsCurrency:= quRashodSvodSumWithOutNDS.AsCurrency+ frxReport1.Script.Variables['SumWithOutNDS_No'] - SumWithOutNDS_No_kor;
       quRashodSvod.Post;
      end;

 //-------------- добавлено 09.04.2014  конец  -------------------------------------------

 {    frxReport1.Script.Variables['SumWithOutNDS_0'] := RoundTo(SumWithOutNDS_0,-2);
     frxReport1.Script.Variables['SumWithOutNDS_No']:= RoundTo(SumWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumWithOutNDS_20']:= RoundTo(SumNakl+0.00000001,-2) -RoundTo(SumNDS,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumNakl_20']:= RoundTo(SumNakl+0.00000001,-2) - RoundTo(SumWithOutNDS_0,-2) -RoundTo(SumWithOutNDS_No,-2);
 }
     DateTimeToString(formattedDateTime, 'ddmmyyyy', quReestrNalogDateReestr.AsDateTime);
     frxReport1.Script.Variables['DateNakl']:=formattedDateTime;
     frxReport1.Script.Variables['NomNakl']:= PadLeft(quReestrNalogNalogNom.AsString,7,' ');
     frxReport1.Script.Variables['FIO']:=FIO;

     frxReport1.Script.Variables['SelfName']:=quSelfPostNameLong.AsString;
     frxReport1.Script.Variables['SelfAddress']:=quSelfPostAddress.AsString;
     frxReport1.Script.Variables['SelfCodeNDS']:=PadLeft(quSelfPostCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['SelfNoSvidNDS']:=PadLeft(quSelfPostNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['SelfPhone']:=PadLeft(quSelfPostPhone.AsString,10,' ');

     frxReport1.Script.Variables['CustomerName']:=quReestrNalogNameLong.AsString;
     frxReport1.Script.Variables['CustomerAddress']:=quReestrNalogAddress.AsString;
     frxReport1.Script.Variables['CustomerCodeNDS']:=PadLeft(quReestrNalogCodeNDS.AsString,12,' ');
     if (quReestrNalogDateReestr.AsDateTime >= DT2) and ((Trim(quReestrNalogCodeNDS.AsString) = '0') or (Trim(quReestrNalogCodeNDS.AsString) = '')) then
       frxReport1.Script.Variables['CustomerCodeNDS']:='400000000000';
     frxReport1.Script.Variables['CustomerNoSvidNDS']:=PadLeft(quReestrNalogNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['CustomerPhone']:=PadLeft(quReestrNalogPhone.AsString,10,' ');

     frxReport1.Script.Variables['VidDogovor']:= fmGetSpravka.cbVid.Text;
     frxReport1.Script.Variables['FormOplat']:= fmGetSpravka.cbForma.Text;

     frxReport1.Script.Variables['NomContract']:= PadLeft('',10,' ');
     frxReport1.Script.Variables['DateContract']:= PadLeft('',8,' ');

     if ((Trim(quReestrNalogCodeNDS.AsString) <> '0') and (Trim(quReestrNalogCodeNDS.AsString) <> '') and (Pos('00000000000',quReestrNalogCodeNDS.AsString)=0 ) ) then
      begin
       frxReport1.Script.Variables['Znak1']:= 'X';
       frxReport1.Script.Variables['Znak2']:= '';
       frxReport1.Script.Variables['Znak2_1']:= '';
       frxReport1.Script.Variables['Znak2_2']:= '';
      end
     else
      begin
       frxReport1.Script.Variables['Znak1']:= '';
       frxReport1.Script.Variables['Znak2']:= 'X';
       frxReport1.Script.Variables['Znak2_1']:= '0';
       frxReport1.Script.Variables['Znak2_2']:= '2';
      end;

     frxReport1.Script.Variables['erpn']:= ''  ;
     if (quReestrNalogDateReestr.AsDateTime >= StrToDate('01.01.2012')) then      //1
       if ((Trim(quReestrNalogCodeNDS.AsString) <> '0') and (Trim(quReestrNalogCodeNDS.AsString) <> '')and (Pos('00000000000',quReestrNalogCodeNDS.AsString)=0 ) ) then
        if  (SumNDS >= 10000) then
           frxReport1.Script.Variables['erpn']:= 'X'
        else
         begin
           quWork.SQL.Clear;
           quWork.SQL.Add('select * from Rashod, ReestrNalogNaklM, ReestrNalogNaklD, Tovar, VidTov '+
                          'where ReestrNalogNaklD.DocNo=Rashod.NaklNo '+
                          '  and ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo '+
                          '  and Tovar.TovarNo=Rashod.TovarNo '+
                          '  and Tovar.VidNo = VidTov.VidNo '+
                          '  and (VidTov.PrintAkziz = 1 or VidTov.IsImport=1) '+
                          '  and ReestrNalogNaklM.ReestrNo=:ReestrNo '+
                          '  and ReestrNalogNaklM.TipDocNo=2');

           quWork.ParamByName('ReestrNo').AsInteger:=ReestrNo;
           quWork.Open;
           if (not quWork.IsEmpty) then
            frxReport1.Script.Variables['erpn']:= 'X'
         end;


     quPostContractsSvod.First;
     while not quPostContractsSvod.Eof do
     begin
       if quPostContractsSvod.FieldByName('FullNameContract').AsString = fmGetSpravka.cbxDogovor.Text then
        begin
         frxReport1.Script.Variables['NomContract']:= PadLeft(quPostContractsSvodNomContract.AsString,10,' ');
         DateTimeToString(formattedDateTime, 'ddmmyyyy', quPostContractsSvodDateContract.AsDateTime);
         frxReport1.Script.Variables['DateContract']:= formattedDateTime;
         quPostContractsSvod.Last;
        end;
       quPostContractsSvod.Next;
     end;

     Screen.Cursor:=crHourGlass;
{     if (quReestrNalogDateReestr.AsDateTime >= DT1) then
      if (quReestrNalogDateReestr.AsDateTime >= DT2) then begin
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014.fr3',true);
       frxReport1.PrepareReport(true);
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014.fr3',true) ;
       frxReport1.PrepareReport(false);
       frxReport1.ShowPreparedReport;
      end
      else begin
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2012.fr3',true);
       frxReport1.ShowReport;
       end
     else begin
      frxReport1.LoadFromFile(PathFR3+'NaklRNds2011.fr3',true);
      frxReport1.ShowReport;
     end;
      }
     if (quReestrNalogDateReestr.AsDateTime < DT1) then begin
      frxReport1.LoadFromFile(PathFR3+'NaklRNds2011.fr3',true);
      frxReport1.ShowReport;
     end;

     if (quReestrNalogDateReestr.AsDateTime >= DT1) and (quReestrNalogDateReestr.AsDateTime < DT2) then begin
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2012.fr3',true);
       frxReport1.ShowReport;
     end;

    if (quReestrNalogDateReestr.AsDateTime >= DT2) and (quReestrNalogDateReestr.AsDateTime < DT3) then begin
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014.fr3',true);
       frxReport1.PrepareReport(true);
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014.fr3',true) ;
       frxReport1.PrepareReport(false);
       frxReport1.ShowPreparedReport;
    end;

    if (quReestrNalogDateReestr.AsDateTime >= DT3)  then begin
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014_12.fr3',true);
       frxReport1.PrepareReport(true);
       frxReport1.LoadFromFile(PathFR3+'NaklRNds2014_12.fr3',true) ;
       frxReport1.PrepareReport(false);
       frxReport1.ShowPreparedReport;
    end;

     Screen.Cursor:=crDefault;

    end;
  end;

 finally
 Screen.Cursor:=crDefault;
 fmNaklNDS2011.quRashodSvod.FreeBookmark(fmNaklNDS2011.b_20);
 fmNaklNDS2011.quRashodSvod.FreeBookmark(fmNaklNDS2011.b_0);
 fmNaklNDS2011.quRashodSvod.FreeBookmark(fmNaklNDS2011.b_7);
 fmNaklNDS2011.quRashodSvod.FreeBookmark(fmNaklNDS2011.b_No);

 fmNaklNDS2011.quReestrNalog.Close;
 fmNaklNDS2011.quSelfPost.Close;
 fmNaklNDS2011.quRashodSvod.Close;
 fmNaklNDS2011.quRashodSvodTara.Close;
// fmNaklNDS2011.quRashodTara.Close;
 fmNaklNDS2011.quPostContractsSvod.Close;
 fmNaklNDS2011.Free;
 fmGetSpravka.Free;
 end;
end;

// *******************************************************************************************************
// Печать сводной корректировки к налоговой накладной
// *******************************************************************************************************
procedure PrintNaklRetNds2011Svod(ReestrNo:integer);
var
  DT1,DT2,DT3:TDateTime;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);

 GetDatesForNalog(DT1,DT2,DT3);

 try
 with fmNaklNds2011 do
  begin
   quReestrNalog.ParamByName('ReestrNo').Asinteger:=ReestrNo;
   quReestrNalog.Open;
   quRashodRet.ParamByName('ReestrNo').Asinteger:=ReestrNo;
   if (quReestrNalogDateReestr.AsDateTime >= DT1) then
    quRashodRet.ParamByName('Tip').Asinteger:=2012
   else
    quRashodRet.ParamByName('Tip').Asinteger:=2011;

   quRashodRet.Open;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;

   SumRet:=0;
   SumRetNDS_20:=0; SumRetNDS_20:=0;
   SumRetWithOutNDS_0 :=0;
   SumRetWithOutNDS_No:=0;
   SumRetWithOutNDS_7:=0;

   quRashodRet.First;
    while not quRashodRet.Eof do
    begin
     SumRet:=SumRet+(quRashodRetKol.AsFloat*quRashodRetPrice.AsFloat);
     case quRashodRetTipNDS.AsInteger of
      1: begin
          SumRetNDS_20:= SumRetNDS_20+(quRashodRetPrice.AsFloat-quRashodRetPriceWithOutNDS.AsFloat)*quRashodRetKol.AsFloat; // тип НДС равен 20%
         end;
      2:  SumRetWithOutNDS_0 :=SumRetWithOutNDS_0 + quRashodRetPriceWithOutNDS.AsFloat*quRashodRetKol.AsFloat; // тип НДС равен 0%
      3:  SumRetWithOutNDS_No:=SumRetWithOutNDS_No+ quRashodRetPriceWithOutNDS.AsFloat*quRashodRetKol.AsFloat; // тип НДС равен БезНДС
      4: begin
          SumRetWithOutNDS_7 :=SumRetWithOutNDS_7 + quRashodRetPriceWithOutNDS.AsFloat*quRashodRetKol.AsFloat;
          SumRetNDS_7:= SumRetNDS_7+(quRashodRetPrice.AsFloat-quRashodRetPriceWithOutNDS.AsFloat)*quRashodRetKol.AsFloat; // тип НДС равен 7%
         end;
     end;
     quRashodRet.Next;
    end;

   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   FIO:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   // определяем номер и дату налоговой
   NalogNom:= '';
   DateNalog:= '';

//   if (quReestrNalogTipDocNo.AsInteger = 2) then  //TipDocNo = 2 - расходные накладные
    begin
     quNaklList.ParamByName('ReestrNo').AsInteger:=ReestrNo;
     quNaklList.ParamByName('TipDocNo').AsInteger:=quReestrNalogTipDocNo.AsInteger;

     quNaklList.Open;
     if (qunaklList.RecordCount) > 0 then
     begin
       quNaklList.First;
       quWork.SQL.Clear;
       quWork.Params.Clear;
       quWork.SQL.Add('SELECT NalogNom, DateReestr FROM ReestrNalogNaklD, ReestrNalogNaklM '+
                      'WHERE DocNo =:DocNo '+
                      'and  ReestrNalogNaklM.ReestrNo = ReestrNalogNaklD.ReestrNo '+
                      'and  TipReestr = 1 ');
       quWork.ParamByName('DocNo').AsInteger:=quNaklList.FieldByName('DocNo').AsInteger;
       quWork.Open;
       if (quWork.RecordCount) > 0 then
        begin
         quWork.First;
         NalogNom:=quWork.FieldByName('NalogNom').AsString;
         DateTimeToString(DateNalog, 'ddmmyyyy', quWork.FieldByName('DateReestr').AsDateTime);
         DateTimeToString(DateNalog2, 'dd.mm.yyyy', quWork.FieldByName('DateReestr').AsDateTime);
        end ;
       quWork.Close;
     end;
    end;
   //
   quPostContractsSvod.Close;
   quPostContractsSvod.ParamByName('ReestrNo').AsInteger:=ReestrNo;
   quPostContractsSvod.Open;
   quPostContractsSvod.First;
   fmGetSpravka.cbxDogovor.Items.Clear;
   while not quPostContractsSvod.Eof do
    begin
     fmGetSpravka.cbxDogovor.Items.Add(quPostContractsSvodFullNameContract.AsString);
     quPostContractsSvod.Next;
    end;

   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.ItemIndex := 0;
   fmGetSpravka.ShowModal;

   Screen.Cursor:=crDefault;

   with dmPrint do
    begin
     frxDBData1.DataSet := quRashodRet;
//     frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2011.fr3',true);
{     if (quReestrNalogDateReestr.AsDateTime >= DT1) then
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2012.fr3',True)
     else
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2011.fr3',True);
 }
{     if (quReestrNalogDateReestr.AsDateTime >= DT1) then
      if (quReestrNalogDateReestr.AsDateTime >= DT2) then
       frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2014.fr3',true)
      else
       frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2012.fr3',true)
     else
      frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2011.fr3',true);}

     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['SumRet']:= RoundTo(SumRet+0.00000001,-2);
     frxReport1.Script.Variables['SumRetNDS_20']:= RoundTo(SumRetNDS_20,-2);
     frxReport1.Script.Variables['SumRetNDS_7'] := RoundTo(SumRetNDS_7,-2);
//     frxReport1.Script.Variables['SumRetWithOutNDS']:= RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS,-2);

     frxReport1.Script.Variables['SumRetWithOutNDS_0'] := RoundTo(SumRetWithOutNDS_0,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_No']:= RoundTo(SumRetWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_7'] := RoundTo(SumRetWithOutNDS_7,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_20']:= RoundTo(RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS_20,-2)-RoundTo(SumRetNDS_7,-2) - RoundTo(SumRetWithOutNDS_0,-2) -RoundTo(SumRetWithOutNDS_No,-2)-RoundTo(SumRetWithOutNDS_7,-2),-2);

     if (NalogNom <> '') then
      begin
       frxReport1.Script.Variables['DateNakl']:= DateNalog;
       frxReport1.Script.Variables['DateNakl2']:= DateNalog2;
       frxReport1.Script.Variables['NomNakl']:= PadLeft(NalogNom,7,' ');
      end
     else
      begin
       frxReport1.Script.Variables['DateNakl']:= PadLeft('',8,' ');
       frxReport1.Script.Variables['DateNakl2']:= PadLeft('',17,' ');
       frxReport1.Script.Variables['NomNakl']:= PadLeft('',17,' ');
      end;

     frxReport1.Script.Variables['FIO']:=FIO;

     frxReport1.Script.Variables['NomKorr']:= PadLeft(quReestrNalogNalogNom.AsString,8,' ');
     DateTimeToString(formattedDateTime, 'dd.mm.yyyy', quReestrNalogDateReestr.AsDateTime);
     frxReport1.Script.Variables['DateKorr']:=formattedDateTime;


     frxReport1.Script.Variables['SelfName']:=quSelfPostNameLong.AsString;
     frxReport1.Script.Variables['SelfAddress']:=quSelfPostAddress.AsString;
     frxReport1.Script.Variables['SelfCodeNDS']:=PadLeft(quSelfPostCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['SelfNoSvidNDS']:=PadLeft(quSelfPostNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['SelfPhone']:=PadLeft(quSelfPostPhone.AsString,10,' ');

     frxReport1.Script.Variables['CustomerName']:=quReestrNalogNameLong.AsString;
     frxReport1.Script.Variables['CustomerAddress']:=quReestrNalogAddress.AsString;
     frxReport1.Script.Variables['CustomerCodeNDS']:=PadLeft(quReestrNalogCodeNDS.AsString,12,' ');
     if (quReestrNalogDateReestr.AsDateTime >= DT2) and ((Trim(quReestrNalogCodeNDS.AsString) = '0') or (Trim(quReestrNalogCodeNDS.AsString) = '')) then
       frxReport1.Script.Variables['CustomerCodeNDS']:='400000000000';
     frxReport1.Script.Variables['CustomerNoSvidNDS']:=PadLeft(quReestrNalogNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['CustomerPhone']:=PadLeft(quReestrNalogPhone.AsString,10,' ');

     frxReport1.Script.Variables['VidDogovor']:= fmGetSpravka.cbVid.Text;
     frxReport1.Script.Variables['FormOplat']:= fmGetSpravka.cbForma.Text;

     frxReport1.Script.Variables['NomContract']:= PadLeft('',10,' ');
     frxReport1.Script.Variables['DateContract']:= PadLeft('',8,' ');

     if ((Trim(quReestrNalogCodeNDS.AsString) <> '0') and (Trim(quReestrNalogCodeNDS.AsString) <> '') and (Pos('00000000000',quReestrNalogCodeNDS.AsString)=0 ) ) then
      begin
       frxReport1.Script.Variables['Znak1']:= 'X';
       frxReport1.Script.Variables['Znak2']:= '';
       frxReport1.Script.Variables['Znak2_1']:= '';
       frxReport1.Script.Variables['Znak2_2']:= '';
      end
     else
      begin
       frxReport1.Script.Variables['Znak1']:= '';
       frxReport1.Script.Variables['Znak2']:= 'X';
       frxReport1.Script.Variables['Znak2_1']:= '0';
       frxReport1.Script.Variables['Znak2_2']:= '2';
      end;

     if (quReestrNalogDateReestr.AsDateTime >= StrToDate('01.01.2012')) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('select Tovar.TovarNo '+
                      'from NaklP,Prihod,ReestrNalogNaklM,ReestrNalogNaklD, Tovar, VidTov '+
                      'where ReestrNalogNaklM.ReestrNo=:ReestrNo and '+
                      '      ReestrNalogNaklD.DocNo=NaklP.NaklNo and '+
                      '      ReestrNalogNaklD.DocNo=Prihod.NaklNo and '+
                      '      ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo and '+
                      '      Tovar.TovarNo=Prihod.TovarNo and '+
                      '      ReestrNalogNaklM.TipDocNo=1 and '+
                      '      Tovar.VidNo = VidTov.VidNo and '+
                      '      (VidTov.PrintAkziz = 1 or VidTov.IsImport=1)'+
                      'union all '+
                      'select Tovar.TovarNo '+
                      'from Rashod,ReestrNalogNaklM,ReestrNalogNaklD,NaklR, Tovar, VidTov '+
                      'where ReestrNalogNaklM.ReestrNo=:ReestrNo and '+
                      '      ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo and '+
                      '      ReestrNalogNaklM.TipDocNo=2 and '+
                      '      ReestrNalogNaklD.DocNo=NaklR.NaklNo and '+
                      '      ReestrNalogNaklD.DocNo=Rashod.NaklNo and '+
                      '      Tovar.TovarNo=Rashod.TovarNo and '+
                      '      ISNULL(KolBreak,0)+ISNULL(KolSub,0)+ISNULL(KolAdd,0) <>0 and '+
                      '      Tovar.VidNo = VidTov.VidNo and '+
                      '      (VidTov.PrintAkziz = 1 or VidTov.IsImport=1)'+
                      'union all '+
                      'select Tovar.TovarNo '+
                      'from RashodRet,ReestrNalogNaklM,ReestrNalogNaklD,NaklRRet, Tovar, VidTov  '+
                      'where ReestrNalogNaklM.ReestrNo=:ReestrNo and '+
                      '      ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo and '+
                      '      ReestrNalogNaklM.TipDocNo=11 and '+
                      '      ReestrNalogNaklD.DocNo=NaklRRet.NaklNo and '+
                      '      ReestrNalogNaklD.DocNo=RashodRet.NaklNo and '+
                      '      Tovar.TovarNo=RashodRet.TovarNo and '+
                      '      Tovar.VidNo = VidTov.VidNo and '+
                      '      (VidTov.PrintAkziz = 1 or VidTov.IsImport=1)');

       quWork.ParamByName('ReestrNo').AsInteger:=ReestrNo;
       quWork.Open;
       if (quWork.IsEmpty) then
         frxReport1.Script.Variables['erpn']:= ''
       else
        if ((Trim(quReestrNalogCodeNDS.AsString) <> '0') and (Trim(quReestrNalogCodeNDS.AsString) <> '')and (Pos('00000000000',quReestrNalogCodeNDS.AsString)=0 ) ) then
          frxReport1.Script.Variables['erpn']:= 'X'
        else
          frxReport1.Script.Variables['erpn']:= ''  ;

       quWork.close;
      end
     else
       frxReport1.Script.Variables['erpn']:= ''  ;


     quPostContractsSvod.First;
     while not quPostContractsSvod.Eof do
     begin
       if quPostContractsSvod.FieldByName('FullNameContract').AsString = fmGetSpravka.cbxDogovor.Text then
        begin
         frxReport1.Script.Variables['NomContract']:= PadLeft(quPostContractsSvodNomContract.AsString,10,' ');
         DateTimeToString(formattedDateTime, 'ddmmyyyy', quPostContractsSvodDateContract.AsDateTime);
         frxReport1.Script.Variables['DateContract']:= formattedDateTime;
         quPostContractsSvod.Last;
        end;
       quPostContractsSvod.Next;
     end;

     Screen.Cursor:=crHourGlass;
//////////////////////////////////////////////////////////////////////////////
     if (quReestrNalogDateReestr.AsDateTime < DT1) then begin
      frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2011.fr3',true);
      frxReport1.ShowReport;
     end;

     if (quReestrNalogDateReestr.AsDateTime >= DT1) and (quReestrNalogDateReestr.AsDateTime < DT2) then begin
       frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2012.fr3',true);
       frxReport1.ShowReport;
     end;

     if (quReestrNalogDateReestr.AsDateTime >= DT2) and (quReestrNalogDateReestr.AsDateTime < DT3) then begin
        frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2014.fr3',true);
        frxReport1.PrepareReport(true);
        frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2014.fr3',true) ;
        frxReport1.PrepareReport(false);
        frxReport1.ShowPreparedReport;
     end;

     if (quReestrNalogDateReestr.AsDateTime >= DT3)  then begin
        frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2014_12.fr3',true);
        frxReport1.PrepareReport(true);
        frxReport1.LoadFromFile(PathFR3+'NaklRRetNds2014_12.fr3',true) ;
        frxReport1.PrepareReport(false);
        frxReport1.ShowPreparedReport;
     end;

//////////////////////////////////////////////////////////////////////////////
     Screen.Cursor:=crDefault;

    end;
  end;

 finally
 Screen.Cursor:=crDefault;
 fmNaklNDS2011.quNaklList.Close;
 fmNaklNDS2011.quReestrNalog.Close;
 fmNaklNDS2011.quSelfPost.Close;
 fmNaklNDS2011.quRashodRet.Close;
// fmNaklNDS2011.quRashodTara.Close;
 fmNaklNDS2011.quPostContractsSvod.Close;
 fmNaklNDS2011.Free;
 fmGetSpravka.Free;
 end;
end;

// ******************************************************************************
// Печать корректировок к приходной возвратной накладной
// ******************************************************************************
procedure PrintNaklRetNds2011Prihod(NaklNo:integer);
var
 DT1,DT2,DT3:TDateTime;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);

 GetDatesForNalog(DT1,DT2,DT3);

 try
 with fmNaklNds2011 do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   FIO:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   quNaklP.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklP.Open;

   quPrihod.ParamByName('NaklNo').AsInteger:=NaklNo;
   if (quNaklPDateNakl.AsDateTime >= DT1) then
    quPrihod.ParamByName('Tip').Asinteger:=2012
   else
    quPrihod.ParamByName('Tip').Asinteger:=2011;

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;

   quSelfPost.Open;
   quPrihod.Open;

   SumRet:=0;
   SumRetNDS:=0;
   SumRetWithOutNDS_0 :=0;
   SumRetWithOutNDS_No:=0;

   quPrihod.First;
    while not quPrihod.Eof do
    begin
     SumRet:=SumRet+(quPrihodKol.AsFloat*quPrihodPrice.AsFloat);
     case quPrihodTipNDS.AsInteger of
      2: SumRetWithOutNDS_0 :=SumRetWithOutNDS_0 + quPrihodPrice.AsFloat*quPrihodKol.AsFloat; // тип НДС равен 0%
      3: SumRetWithOutNDS_No:=SumRetWithOutNDS_No+ quPrihodPrice.AsFloat*quPrihodKol.AsFloat; // тип НДС равен БезНДС
     else
      SumRetNDS:= SumRetNDS+(quPrihodPrice.AsFloat-quPrihodPriceWithOutNDS.AsFloat)*quPrihodKol.AsFloat;
     end;
     quPrihod.Next;
    end;

   quPostContracts2.Close;
   quPostContracts2.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPostContracts2.Open;
   quPostContracts2.First;
   fmGetSpravka.cbxDogovor.Items.Clear;
   while not quPostContracts2.Eof do
    begin
     fmGetSpravka.cbxDogovor.Items.Add(quPostContracts2FullNameContract.AsString);
     quPostContracts2.Next;
   end;
   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.ItemIndex := 0;
   fmGetSpravka.ShowModal;

   with dmPrint do
    begin
     frxDBData1.DataSet := quPrihod;
//     frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2011.fr3',True);
     if (quNaklPDateNakl.AsDateTime >= DT1) then
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2012.fr3',True)
     else
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2011.fr3',True);

     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['SumRet']:= RoundTo(SumRet+0.00000001,-2);
     frxReport1.Script.Variables['SumRetNDS']:= RoundTo(SumRetNDS,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS']:= RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS,-2);

     frxReport1.Script.Variables['SumRetWithOutNDS_0'] := RoundTo(SumRetWithOutNDS_0,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_No']:= RoundTo(SumRetWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_20']:= RoundTo(RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS,-2) - RoundTo(SumRetWithOutNDS_0,-2) -RoundTo(SumRetWithOutNDS_No,-2),-2);

     frxReport1.Script.Variables['NomNakl']:= PadLeft('',7,' ');
     frxReport1.Script.Variables['DateNakl']:=PadLeft('',8,' ');
     frxReport1.Script.Variables['DateNakl2']:=PadLeft('',8,' ');
     frxReport1.Script.Variables['FIO']:=FIO;

     frxReport1.Script.Variables['NomKorr']:= PadLeft(quNaklPNom.AsString,8,' ');
     DateTimeToString(formattedDateTime, 'dd.mm.yyyy', quNaklPDateNakl.AsDateTime);
     frxReport1.Script.Variables['DateKorr']:=formattedDateTime;

     frxReport1.Script.Variables['SelfName']:=quSelfPostNameLong.AsString;
     frxReport1.Script.Variables['SelfAddress']:=quSelfPostAddress.AsString;
     frxReport1.Script.Variables['SelfCodeNDS']:= PadLeft(quSelfPostCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['SelfNoSvidNDS']:=PadLeft(quSelfPostNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['SelfPhone']:=PadLeft(quSelfPostPhone.AsString,10,' ');

     frxReport1.Script.Variables['CustomerName']:=quNaklPNameLong.AsString;
     frxReport1.Script.Variables['CustomerAddress']:=quNaklPAddress.AsString;
     frxReport1.Script.Variables['CustomerCodeNDS']:=PadLeft(quNaklPCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['CustomerNoSvidNDS']:=PadLeft(quNaklPNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['CustomerPhone']:=PadLeft(quNaklPPhone.AsString,10,' ');

     frxReport1.Script.Variables['VidDogovor']:= fmGetSpravka.cbVid.Text;
     frxReport1.Script.Variables['FormOplat']:= fmGetSpravka.cbForma.Text;

     frxReport1.Script.Variables['NomContract']:= PadLeft('',10,' ');
     frxReport1.Script.Variables['DateContract']:= PadLeft('',8,' ');

     if ((Trim(quNaklPCodeNDS.AsString) <> '0') and (Trim(quNaklPCodeNDS.AsString) <> '')) then
      begin
       frxReport1.Script.Variables['Znak1']:= 'X';
       frxReport1.Script.Variables['Znak2']:= '';
       frxReport1.Script.Variables['Znak2_1']:= '';
       frxReport1.Script.Variables['Znak2_2']:= '';
      end
     else
      begin
       frxReport1.Script.Variables['Znak1']:= '';
       frxReport1.Script.Variables['Znak2']:= 'X';
       frxReport1.Script.Variables['Znak2_1']:= '0';
       frxReport1.Script.Variables['Znak2_2']:= '2';
      end;

     if (quNaklPDateNakl.AsDateTime >= StrToDate('01.01.2012')) then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('select * from Prihod,Tovar,VidTov where Prihod.TovarNo = Tovar.TovarNo'+
                      ' and  Tovar.VidNo = VidTov.VidNo'+
                      ' and  (VidTov.PrintAkziz = 1 or VidTov.IsImport=1) '+
                      ' and  Prihod.NaklNo = :NaklNo');

       quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
       quWork.Open;
       if (quWork.IsEmpty) then
         frxReport1.Script.Variables['erpn']:= ''
       else
        if ((Trim(quNaklPCodeNDS.AsString) <> '0') and (Trim(quNaklPCodeNDS.AsString) <> '')) then
          frxReport1.Script.Variables['erpn']:= 'X'
        else
          frxReport1.Script.Variables['erpn']:= ''  ;
       quWork.close;
      end
     else
      frxReport1.Script.Variables['erpn']:= ''  ;


     quPostContracts2.First;
     while not quPostContracts2.Eof do
     begin
       if quPostContracts2.FieldByName('FullNameContract').AsString = fmGetSpravka.cbxDogovor.Text then
        begin
         frxReport1.Script.Variables['NomContract']:= PadLeft(quPostContracts2NomContract.AsString,10,' ');
         DateTimeToString(formattedDateTime, 'ddmmyyyy', quPostContracts2DateContract.AsDateTime);
         frxReport1.Script.Variables['DateContract']:= formattedDateTime;
         quPostContracts2.Last;
        end;
       quPostContracts2.Next;
     end;


     frxReport1.ShowReport();
    end;
  end;

 finally
  fmNaklNds2011.quPostContracts2.Close;
  fmNaklNds2011.quNaklP.Close;
  fmNaklNds2011.quSelfPost.Close;
  fmNaklNds2011.quPrihod.Close;
  fmGetSpravka.Free;
  fmNaklNds2011.Free;


  end;
end;

//******************************************
// Печать счет-фактуры из заказа покупателя
//******************************************

procedure PrintSchetFromOrder(NaklNo: integer);
Begin
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
  fmGetSpravka2.Label2.Caption:='';
  fmGetSpravka2.cbxDogovor.Text:='Рахунок дійсний протягом 2-банківських днів';
  fmGetSpravka2.ShowModal;
  with fmNaklNds2011 do
  begin
   quMSchet.close;
   quMSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
   quMSchet.Open;
   quSchet.Close;
   quSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
   quSchet.Open;
   quSchet.First;
   SummaNDS := 0;
   while not quSchet.Eof do
    begin
     SummaNDS := SummaNDS + quSchetKol.AsFloat*(quSchetPriceOut.AsFloat-quSchetPriceWithOutNDS.AsFloat);
     quSchet.Next;
    end;
   quPost.Close;
   quPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quPost.Open;
   quPost2.Close;
   quPost2.ParamByName('PostNo').AsInteger:=quMSchetPostNo.AsInteger;
   quPost2.Open;
   with dmPrint do
    begin
     frxDBData1.DataSet := quSchet;
     frxDBData2.DataSet := quMSchet;
     frxDBData3.DataSet := quPost;
     frxDBData4.DataSet := quPost2;

     frxReport1.LoadFromFile(PathFR3+'schot0.fr3',true);
     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['Summa']:= quMSchetSummaAll.AsCurrency;
     frxReport1.Script.Variables['SummaNDS']:= RoundTo(SummaNDS,-2);
     frxReport1.Script.Variables['SummaWithOutNDS']:= quMSchetSummaAll.AsCurrency - RoundTo(SummaNDS,-2);
     frxReport1.Script.Variables['dogovor']:= fmGetSpravka2.cbxDogovor.Text;
     frxReport1.Script.Variables['sumstr']:=  IntToStringUkr(Trunc(Round(quMSchetSummaAll.AsCurrency*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(quMSchetSummaAll.AsCurrency*100)/100)*100)]);

     frxReport1.ShowReport;
    end;  // with2
  end;    // with1

 finally
  fmNaklNds2011.quPost2.Close;
  fmNaklNds2011.quPost.Close;
  fmNaklNds2011.quSchet.Close;
  fmNaklNds2011.quMSchet.Close;
  fmNaklNds2011.Free;
  fmGetSpravka2.Free;
 end;

end;

function PadLeft(aStr: string; aSize: Integer; aCh: char ): string;
begin
 while Length(aStr) < aSize do
   aStr := aCh + aStr;

 Result := aStr;
end;

procedure GetDatesForNalog(var DT1,DT2,DT3:TdateTime) ;
var
// Ini:TIniFile;
 OldFormat : string;
 OldSeparator: char;
begin
{ OldFormat:=ShortDateFormat;
 OldSeparator:=DateSeparator;
 ShortDateFormat:='dd.mm.yyyy';
 DateSeparator:='.';
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 DT:=INI.ReadDateTime('PRINTSETUP','Date1Nalog',StrToDate('01.01.2000'));
 DateSeparator:=OldSeparator;
 ShortDateFormat:=OldFormat;}

 OldFormat:=ShortDateFormat;
 OldSeparator:=DateSeparator;
 ShortDateFormat:='dd.mm.yyyy';
 DateSeparator:='.';
 DT1:=StrToDate(Date1);
 DT2:=StrToDate(Date2);
 DT3:=StrToDate(Date3);

 DateSeparator:=OldSeparator;
 ShortDateFormat:=OldFormat;

end;

function GetDateForPrintNalog():TDateTime ;
var
 Ini:TIniFile;
 OldFormat : string;
 OldSeparator: char;
begin
 OldFormat:=ShortDateFormat;
 OldSeparator:=DateSeparator;
 ShortDateFormat:='dd.mm.yyyy';
 DateSeparator:='.';
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 Result:=INI.ReadDateTime('PRINTSETUP','Date2Nalog',StrToDate('29.02.2012'));
 DateSeparator:=OldSeparator;
 ShortDateFormat:=OldFormat;
end;


procedure PrintReestrNalogNakl(RetSelNakl:TRetSelNakl);
var
  RepTitle,TmpSql:string;
begin

 Screen.Cursor:=crHourGlass;
 fmNaklNds2011:=TfmNaklNds2011.Create(Application);
 try
 with fmNaklNds2011 do
  begin
   RepTitle:='Реестр налоговых накладных ';
   if RetSelNakl.DateBegin>0 then
    RepTitle:=RepTitle+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd);

   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='Post.PostNo='+IntToStr(RetSelNakl.PostNo);

   if RetSelNakl.DateBegin>0 then
    begin
     if TmpSql<>'' then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateReestr>=:DateBegin) and (DateReestr<=:DateEnd) ';
    end;

   if TmpSql<>'' then
    begin
     quPrintReestr.MacroByName('_where').AsString:=TmpSql;
     quPrintReestr.Prepare;
    end;

   if RetSelNakl.DateBegin>0 then
    begin
     quPrintReestr.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quPrintReestr.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;

//   quPrintReestr.ParamByName('DateBegin').AsDate:=Period[1];
//   quPrintReestr.ParamByName('DateEnd').AsDate:=Period[2];

   quPrintReestr.Open;

   with dmPrint do
    begin
     frxDBData1.DataSet := quPrintReestr;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'ReestrNakl2.fr3');
     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['RepTitle']:= RepTitle;
     Screen.Cursor:=crDefault;
     frxReport1.ShowReport;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmNaklNds2011.quPrintReestr.Close;
 fmNaklNds2011.Free;
 end;
end;

function CreateNalogNakl(NaklNo: Integer;DateNakl: TDate):Integer;
var  Year,Month,Day:word;
      NalogNom:integer;
begin
 DecodeDate(DateNakl,Year,Month,Day);
 NalogNom:= GetGlobalNomForDoc(1,Year,Month);
   if (NalogNom = -1) then
    begin
     Result:= -1;
//     ShowMessage('Невозможно получить номер накладной');
     exit;
    end;
{
 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(ReestrNo) ReestrNo from ReestrNalogNaklM');
 quWork.Open;
 ReestrNo:=quWork.FieldByName('ReestrNo').AsInteger+1;
 quWork.Close;
 }
 Result:=1;
end;

end.
