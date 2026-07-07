unit otchets6;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, StdCtrls, frxClass, frxDBSet, GetDate0, MultiSelectItems0;

type
  TfmOtchet6 = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    quTovarWithOutBarCode: TRxQuery;
    quTovarWithOutSertificat: TRxQuery;
    dsTovarWithOutBarCode: TDataSource;
    dsTovarWithOutSertificat: TDataSource;
    frdsdsTovarWithOutBarCode: TfrxDBDataset;
    frdsTovarWithOutSertificat: TfrxDBDataset;
    quTovarWithOutBarCodeCompanyName: TStringField;
    quTovarWithOutBarCodeVidName: TStringField;
    quTovarWithOutBarCodeNameTovar: TStringField;
    quTovarWithOutBarCodeEdIzm: TStringField;
    quTovarWithOutBarCodeBarCode: TStringField;
    quTovarWithOutBarCodesertificat: TStringField;
    quTovarWithOutBarCodeLiters: TBCDField;
    quTovarWithOutBarCodeWeight: TBCDField;
    quTovarWithOutBarCodeTovarNo: TSmallintField;
    quTovarWithOutSertificatCompanyName: TStringField;
    quTovarWithOutSertificatVidName: TStringField;
    quTovarWithOutSertificatNameTovar: TStringField;
    quTovarWithOutSertificatEdIzm: TStringField;
    quTovarWithOutSertificatBarCode: TStringField;
    quTovarWithOutSertificatsertificat: TStringField;
    quTovarWithOutSertificatLiters: TBCDField;
    quTovarWithOutSertificatWeight: TBCDField;
    quTovarWithOutSertificatTovarNo: TSmallintField;
    quTovarWithOutBarCodeKolOst: TBCDField;
    quTovarWithOutSertificatKolOst: TBCDField;
    GroupBox3: TGroupBox;
    spNaklRMoreOneSotrud: TStoredProc;
    dsNaklRMoreOneSotrud: TDataSource;
    frdsNaklRMoreOneSotrud: TfrxDBDataset;
    spNaklRMoreOneSotrudNaklNo: TIntegerField;
    spNaklRMoreOneSotrudName: TStringField;
    spNaklRMoreOneSotrudAddress: TStringField;
    spNaklRMoreOneSotrudSotrudName: TStringField;
    spNaklRMoreOneSotrudSumma: TBCDField;
    spNaklRMoreOneSotrudSummaDolg: TBCDField;
    spNaklRMoreOneSotrudNom: TIntegerField;
    spNaklRMoreOneSotrudDateNakl: TDateTimeField;
    spNaklRMoreOneSotrudDateOpl: TDateTimeField;
    spNaklRMoreOneSotrudSummaBreak: TBCDField;
    spNaklRMoreOneSotrudSummaAdd: TBCDField;
    spNaklRMoreOneSotrudSummaSub: TBCDField;
    spNaklRMoreOneSotrudTipName: TStringField;
    spNaklRMoreOneSotrudSummaTara: TBCDField;
    GroupBox4: TGroupBox;
    dsNaklRMoreOneSotrudSelectSotrud: TDataSource;
    spNaklRMoreOneSotrudSelectSotrud: TStoredProc;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    IntegerField2: TIntegerField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    StringField4: TStringField;
    BCDField6: TBCDField;
    frdsNaklRMoreOneSotrudSelectSotrud: TfrxDBDataset;
    spNaklRMoreOneSotrudSelectSotrudSotrudFirst: TStringField;
    spNaklRMoreOneSotrudSelectSotrudSrok: TFloatField;
    spNaklRMoreOneSotrudSrok: TFloatField;
    GroupBox5: TGroupBox;
    spHistoryInfo: TStoredProc;
    dsHistoryInfo: TDataSource;
    frdbdsHistoryInfo: TfrxDBDataset;
    GroupBox6: TGroupBox;
    quSpisNaklR: TRxQuery;
    frDBdsSpisNaklR: TfrxDBDataset;
    dsSpisNaklR: TDataSource;
    quSpisNaklRNameTovar: TStringField;
    quSpisNaklRSumKol: TBCDField;
    quSpisNaklRSumKolSpis: TBCDField;
    quSpisNaklRSumAll: TBCDField;
    quSpisNaklRSumSpis: TBCDField;
    quSpisNaklRPriceIn: TBCDField;
    quSpisNaklRSumKolAfterSpis: TBCDField;
    quSpisNaklRSumAfterSpis: TBCDField;
    frxReportSpisNaklR: TfrxReport;
    frxReportNaklRMoreOneSotrud: TfrxReport;
    frxReportTovarWithOutBarCode: TfrxReport;
    frxReportTovarWithOutSertificat: TfrxReport;
    frxReportHistoryInfo: TfrxReport;
    frxReportNaklRMoreOneSotrudSelectSotrud: TfrxReport;
    spHistoryInfoNom: TStringField;
    spHistoryInfoDateDoc: TDateTimeField;
    spHistoryInfoSpravka: TStringField;
    spHistoryInfoDateTimeInsert: TDateTimeField;
    spHistoryInfoUserName: TStringField;
    spHistoryInfoTipDocName: TStringField;
    spHistoryInfoTableName: TStringField;
    procedure frxReportTovarWithOutBarCodeGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportTovarWithOutSertificatGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportNaklRMoreOneSotrudGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportHistoryInfoGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportSpisNaklRGetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchet6: TfmOtchet6;
  Period : TPeriodDate;

procedure TovarWithOutBarCode;
procedure TovarWithOutSertificat;
procedure NaklRMoreOneSotrud;
procedure NaklRMoreOneSotrudSelectSotrud;
procedure HistoryInfo;
procedure InitMenuHistoryInfo;
procedure SpisNaklR;
implementation

uses data, SelectSotrud0, SelectVidNakl0, SelTip;

{$R *.DFM}
procedure InitMenuHistoryInfo;
begin
 ListItems := Tlist.Create;
 ListItems.Add(TMultiSelectItem.Create('Печать накладной'));
 ListItems.Add(TMultiSelectItem.Create('Печать чека'));
 ListItems.Add(TMultiSelectItem.Create('Печать налоговой накладной'));
 ListItems.Add(TMultiSelectItem.Create('Печать тарной накладной'));
 ListItems.Add(TMultiSelectItem.Create('Расходные накладные'));
 ListItems.Add(TMultiSelectItem.Create('Изменена дата оплаты в расходной накладной'));
 ListItems.Add(TMultiSelectItem.Create('Приходные накладные'));
 ListItems.Add(TMultiSelectItem.Create('Акты списания/излишков'));
 ListItems.Add(TMultiSelectItem.Create('Возвраты от покупателей'));

 ListItems.Add(TMultiSelectItem.Create('Удален платеж'));
 ListItems.Add(TMultiSelectItem.Create('Заблокирована'));
 ListItems.Add(TMultiSelectItem.Create('Разблокирована'));
end;

procedure HistoryInfo;
var i:integer;
    MultiSelectItem:TMultiSelectItem;
    S: string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 InitMenuHistoryInfo;
 S:= ' and Spravka <> ''Печать накладной'' and Spravka <> ''Печать чека'' and Spravka <> ''Печать налоговой накладной'' '+
     ' and Spravka <> ''Заблокирована''    and Spravka <> ''Разблокирована'' '+
     ' and Spravka <> ''Изменена дата оплаты в расходной накладной'' '  ;

 if not MultiSelectItems('Укажите тип модификации документов')
   then Exit;
 Screen.Cursor:=crHourGlass;
 fmOtchet6:=TfmOtchet6.Create(Application);
 try
 with fmOtchet6 do
  begin
   with spHistoryInfo do
     begin
       Close;
       ParamByName('@DateBegin').AsDate :=Period[1];
       ParamByName('@DateEnd').AsDate :=Period[2];
       Prepare;
       Open;
     end;
    spHistoryInfo.Filtered := False;
    for i:= 0 to ListItems.Count-1 do
     begin
       MultiSelectItem := ListItems[i];
       if  MultiSelectItem.Selected then
         begin
           case i of
            0,1,2,3:
                     if spHistoryInfo.Filter <> '' then
                      spHistoryInfo.Filter := spHistoryInfo.Filter + ' or (Spravka = '''+ MultiSelectItem.Name +''')'
                      else spHistoryInfo.Filter := ' (Spravka = '''+ MultiSelectItem.Name +''') ';
                  4:
                     if spHistoryInfo.Filter <> '' then
                      spHistoryInfo.Filter := spHistoryInfo.Filter + ' or (TableName = ''NaklR'''+S+')'
                     else spHistoryInfo.Filter := ' (TableName = ''NaklR'''+S+' )' ;

           end;

//           if spHistoryInfo.Filter <> '' then
//           spHistoryInfo.Filter := spHistoryInfo.Filter + ' and  (not (Spravka = '''+ MultiSelectItem.Name +'*''))'
//           else spHistoryInfo.Filter := ' (not (Spravka = '''+ MultiSelectItem.Name +'*''))';
         end;

     end;
     if spHistoryInfo.Filter <> '' then spHistoryInfo.Filtered := True;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReportHistoryInfo.LoadFromFile(PathFR3+'HistoryInfo.fr3');
     Screen.Cursor:=crDefault;
     frxReportHistoryInfo.ShowReport;
  end;
 finally
 ListItems.Free;
 fmOtchet6.spHistoryInfo.Close;
 fmOtchet6.Free;
 Screen.Cursor:=crDefault;
end;
end;

procedure NaklRMoreOneSotrudSelectSotrud;
var Sotruds : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchet6:=TfmOtchet6.Create(Application);
 try
 with fmOtchet6 do
  begin
   with spNaklRMoreOneSotrudSelectSotrud do
     begin
       ParamByName('@DateBegin').AsDate :=Period[1];
       ParamByName('@DateEnd').AsDate :=Period[2];
       ParamByName('@Sotruds').AsString :=Sotruds;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReportNaklRMoreOneSotrudSelectSotrud.LoadFromFile(PathFR3+'NaklRMoreOneSotrud1.fr3');
     Screen.Cursor:=crDefault;
     frxReportNaklRMoreOneSotrudSelectSotrud.ShowReport;
  end;
 finally
 fmOtchet6.spNaklRMoreOneSotrudSelectSotrud.Close;
 fmOtchet6.Free;
 Screen.Cursor:=crDefault;
end;
end;
procedure SpisNaklR;
 var
    VidNakl, Buh : string;
begin
  Period:=ZapDate(4);
  if Period[1]=0 then exit;

  Buh:=SelectTip(True);
  if Buh='' then exit;

  VidNakl:=SelectVidNakl;
  if VidNakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchet6:=TfmOtchet6.Create(Application);
 try
 with fmOtchet6 do
  begin
   with quSpisNaklR do
     begin
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       MacroByName('_Buh').AsString := Buh;
       MacroByName('_VidNakl').AsString := VidNakl;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReportSpisNaklR.LoadFromFile(PathFR3+'SpisNaklR0.fr3');
     Screen.Cursor:=crDefault;
     frxReportSpisNaklR.ShowReport;
  end;
 finally
 fmOtchet6.quSpisNaklR.Close;
 fmOtchet6.Free;
 Screen.Cursor:=crDefault;
end;
end;

procedure NaklRMoreOneSotrud;
//var Sotruds : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

// Sotruds:=SelectSotrud;
// if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchet6:=TfmOtchet6.Create(Application);
 try
 with fmOtchet6 do
  begin
   with spNaklRMoreOneSotrud do
     begin
       ParamByName('@DateBegin').AsDate :=Period[1];
       ParamByName('@DateEnd').AsDate :=Period[2];
//       ParamByName('@Sotruds').AsString :=Sotruds;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReportNaklRMoreOneSotrud.LoadFromFile(PathFR3+'NaklRMoreOneSotrud0.fr3');
     Screen.Cursor:=crDefault;
     frxReportNaklRMoreOneSotrud.ShowReport;
  end;
 finally
 fmOtchet6.spNaklRMoreOneSotrud.Close;
 fmOtchet6.Free;
 Screen.Cursor:=crDefault;
end;
end;
procedure TovarWithOutBarCode;
begin
  fmOtchet6 := TfmOtchet6.Create(Application);
  try
   with fmOtchet6 do
     begin
      quTovarWithOutBarCode.Open;
      ChDir(ExtractFilePath(ParamStr(0)));
      frxReportTovarWithOutBarCode.LoadFromFile(PathFR3+'TovarWOBarCode.fr3');
      frxReportTovarWithOutBarCode.ShowReport;
      quTovarWithOutBarCode.Close;
     end;
  finally
   fmOtchet6.Free;
  end;

end;
procedure TovarWithOutSertificat;
begin
  fmOtchet6 := TfmOtchet6.Create(Application);
  try
   with fmOtchet6 do
     begin
      quTovarWithOutSertificat.Open;
      ChDir(ExtractFilePath(ParamStr(0)));
      frxReportTovarWithOutSertificat.LoadFromFile(PathFR3+'TovarWOSertificat.fr3');
      frxReportTovarWithOutSertificat.ShowReport;
      quTovarWithOutSertificat.Close;
     end;
  finally
   fmOtchet6.Free;
  end;

end;


procedure TfmOtchet6.frxReportTovarWithOutBarCodeGetValue(
  const ParName: String; var ParValue: Variant);
begin
  IF ParName = 'COUNTTOVAR' THEN
     ParValue := quTovarWithOutBarCode.RecordCount;
end;

procedure TfmOtchet6.frxReportTovarWithOutSertificatGetValue(
  const ParName: String; var ParValue: Variant);
begin
  IF ParName = 'COUNTTOVAR' THEN
     ParValue := quTovarWithOutSertificat.RecordCount;
end;

procedure TfmOtchet6.frxReportNaklRMoreOneSotrudGetValue(
  const ParName: String; var ParValue: Variant);
begin
   if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Расходные накрадные по партнерам и точкам, обслуживаемым более чем одним менеджером за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Расходные накрадные по партнерам и точкам, обслуживаемым более чем одним менеджером за '+ DateToStr(Period[1]);
end;

procedure TfmOtchet6.frxReportHistoryInfoGetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName='Document' then
     ParValue:= spHistoryInfoTipDocName.AsString+ ' № '+
     spHistoryInfoNom.AsString + ' от '+ spHistoryInfoDateDoc.AsString;

   if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Журнал изменений документов за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Журнал изменений документов за '+ DateToStr(Period[1]);
    if ParName='CountRecord' then
       ParValue:= spHistoryInfo.RecordCount;
end;

procedure TfmOtchet6.frxReportSpisNaklRGetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Ведомость автоматического списания товара за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Ведомость автоматического списания товара за '+ DateToStr(Period[1]);
end;

end.
