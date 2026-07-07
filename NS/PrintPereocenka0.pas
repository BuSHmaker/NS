unit PrintPereocenka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables, RxQuery;

type
  TfmPrintPereocenka = class(TForm)
    quPereocenka: TQuery;
    dsPereocenka: TDataSource;
    frxDBPereocenka: TfrxDBDataset;
    quColnPrice: TQuery;
    quColnPriceColnPriceName: TStringField;
    frxDBColnPrice: TfrxDBDataset;
    quPereocenkaDatePereocen: TDateTimeField;
    quPereocenkaUserName: TStringField;
    quPereocenkaNameTovar: TStringField;
    quPereocenkaSur: TStringField;
    quPereocenkaPriceOld: TBCDField;
    quPereocenkaPrice1Old: TBCDField;
    quPereocenkaPrice2Old: TBCDField;
    quPereocenkaPrice3Old: TBCDField;
    quPereocenkaPrice4Old: TBCDField;
    quPereocenkaPrice5Old: TBCDField;
    quPereocenkaPrice6Old: TBCDField;
    quPereocenkaPrice7Old: TBCDField;
    quPereocenkaPrice8Old: TBCDField;
    quPereocenkaPrice9Old: TBCDField;
    quPereocenkaPrice10Old: TBCDField;
    quPereocenkaPrice11Old: TBCDField;
    quPereocenkaPrice12Old: TBCDField;
    quPereocenkaPrice13Old: TBCDField;
    quPereocenkaPriceNew: TBCDField;
    quPereocenkaPrice1New: TBCDField;
    quPereocenkaPrice2New: TBCDField;
    quPereocenkaPrice3New: TBCDField;
    quPereocenkaPrice4New: TBCDField;
    quPereocenkaPrice5New: TBCDField;
    quPereocenkaPrice6New: TBCDField;
    quPereocenkaPrice7New: TBCDField;
    quPereocenkaPrice8New: TBCDField;
    quPereocenkaPrice9New: TBCDField;
    quPereocenkaPrice10New: TBCDField;
    quPereocenkaPrice11New: TBCDField;
    quPereocenkaPrice12New: TBCDField;
    quPereocenkaPrice13New: TBCDField;
    quPereocenkaPrice14Old: TBCDField;
    quPereocenkaPrice14New: TBCDField;
    spPrintPereocenka: TStoredProc;
    spPrintPereocenkaDatePereocen: TDateTimeField;
    spPrintPereocenkaUserName: TStringField;
    spPrintPereocenkaNameTovar: TStringField;
    spPrintPereocenkaColnPriceName: TStringField;
    spPrintPereocenkaColnOrder: TSmallintField;
    spPrintPereocenkaPriceOld: TBCDField;
    spPrintPereocenkaPriceNew: TBCDField;
    spPrintPereocenkaSurPriceOld: TBCDField;
    spPrintPereocenkaSurPriceNew: TBCDField;
    frxDBPereocenkaNew: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
   DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmPrintPereocenka: TfmPrintPereocenka;
  procedure PrintPereocenka;
  procedure PrintPereocenkaNew;

implementation

uses GetDate0, IniFiles, data, Tovar0;

{$R *.DFM}
procedure PrintPereocenka;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmPrintPereocenka:=TfmPrintPereocenka.Create(Application);
 try
 with fmPrintPereocenka do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   quPereocenka.ParamByName('DateBegin').AsDate:=DateBegin;
   quPereocenka.ParamByName('DateEnd').AsDate:=DateEnd+1;
   quPereocenka.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Pereocenka0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmPrintPereocenka.quPereocenka.Close;
 fmPrintPereocenka.Free;
 end;
end;

procedure PrintPereocenkaNew;
var
 Period:TPeriodDate;
 ListTovar: TList;
 TovarItem:TTovar;
 i:integer;
 Tovars: string;

begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;
 if Application.MessageBox('Показать переоценку по всем товарам?','Запрос по товарам',MB_YESNO)=IDYES then
  begin
   Tovars:= ' 0=0'
  end
 else
  begin
   ListTovar:=TovarMultiSelect;
   Tovars:='';
   for i:=0 to ListTovar.Count-1 do
    begin
     TovarItem := ListTovar[i];
     Tovars:=Tovars + IntToStr(TovarItem.TovarNo)+',';
    end;
   if Tovars <>'' then
    Tovars:=' Tovar.TovarNo in ('+Copy(Tovars,1,Length(Tovars)-1)+')'
   else
    Tovars:= ' 0=1';
  end;
// ShowMessage(Tovars);
 if length(Tovars) > 8000 then
  begin
   Application.MessageBox('Слишком много позиций товара. Постройте отчет для всего товара.', 'Ошибка', MB_OK+MB_ICONERROR);
   exit;
  end;

 fmPrintPereocenka:=TfmPrintPereocenka.Create(Application);
 try
 with fmPrintPereocenka do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   spPrintPereocenka.ParamByName('@DateBegin').AsDate:=DateBegin;
   spPrintPereocenka.ParamByName('@DateEnd').AsDate:=DateEnd+1;
   spPrintPereocenka.ParamByName('@Tovars').AsMemo:=Tovars;
   spPrintPereocenka.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Pereocenka1.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmPrintPereocenka.spPrintPereocenka.Close;
 fmPrintPereocenka.Free;
 end;
end;


procedure TfmPrintPereocenka.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if Copy(ParName,1,5)='Price' then
  begin
   quColnPrice.ParamByName('ColnPriceNo').AsString:=Copy(ParName,6,2);
   quColnPrice.Open;
   ParValue:=quColnPriceColnPriceName.AsString;
   quColnPrice.Close;
  end;


 if ParName='RepTitle' then
  begin
   ParValue:='Переоценка';
   if DateBegin=DateEnd then
    ParValue:=ParValue+' за '+DateToStr(DateBegin)
   else
    ParValue:=ParValue+' за период с '+DateToStr(DateBegin)+
                       ' по '+DateToStr(DateEnd);
  end;
end;

end.
