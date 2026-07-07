unit PrintKoreshok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ZReport, ZRCtrls, Db, DBTables, RxQuery;

type
  TfmPrintKoreshoks = class(TForm)
    ZReport1: TZReport;
    zrvNom0: TZRField;
    zrvDateNakl0: TZRField;
    zrvSummaDolg: TZRField;
    zrvSumZayavka: TZRAggregator;
    zrvNameLong0: TZRField;
    zrvMyNameLong: TZRExpression;
    ZReport1Header: TZRBand;
    ZRFrameLine6: TZRFrameLine;
    ZRFrameLine7: TZRFrameLine;
    ZRLabel71: TZRLabel;
    ZRLabel72: TZRLabel;
    ZRLabel73: TZRLabel;
    ZRLabel74: TZRLabel;
    ZRLabel75: TZRLabel;
    ZRLabel76: TZRLabel;
    ZRLabel77: TZRLabel;
    ZRLabel78: TZRLabel;
    ZRLabel79: TZRLabel;
    ZRLabel80: TZRLabel;
    ZReport1Detail: TZRBand;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel56: TZRLabel;
    ZRLabel60: TZRLabel;
    ZRLabel61: TZRLabel;
    ZRLabel62: TZRLabel;
    ZRLabel63: TZRLabel;
    ZRLabel64: TZRLabel;
    ZRLabel65: TZRLabel;
    ZReport1Footer: TZRBand;
    ZRFrameLine8: TZRFrameLine;
    ZRFrameLine5: TZRFrameLine;
    ZRLabel69: TZRLabel;
    ZRLabel70: TZRLabel;
    quKoreshoks: TRxQuery;
    zrvZayavka: TZRField;
    zrvSumma: TZRField;
    quKoreshoksZayavka: TBCDField;
    quKoreshoksSumma: TBCDField;
    quKoreshoksNom: TIntegerField;
    quKoreshoksDateNakl: TDateTimeField;
    quKoreshoksSummaDolg: TBCDField;
    quKoreshoksNameLong: TStringField;
    ZRLabel3: TZRLabel;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZRLabel6: TZRLabel;
    quKoreshoksSotrudName: TStringField;
    zrvSotrudName: TZRField;
    ZReport2: TZReport;
    ZRBand1: TZRBand;
    ZRFrameLine1: TZRFrameLine;
    ZRFrameLine2: TZRFrameLine;
    ZRLabel7: TZRLabel;
    ZRLabel16: TZRLabel;
    ZRBand2: TZRBand;
    ZRLabel17: TZRLabel;
    ZRLabel19: TZRLabel;
    ZRLabel21: TZRLabel;
    ZRLabel23: TZRLabel;
    ZRLabel25: TZRLabel;
    ZRLabel27: TZRLabel;
    ZRLabel30: TZRLabel;
    ZRLabel31: TZRLabel;
    ZRBand3: TZRBand;
    ZRFrameLine3: TZRFrameLine;
    ZRFrameLine4: TZRFrameLine;
    ZRLabel33: TZRLabel;
    ZRLabel34: TZRLabel;
    ZRLabel35: TZRLabel;
    ZRLabel39: TZRLabel;
    ZRLabel40: TZRLabel;
    quSotrud: TRxQuery;
    quSotrudSotrudName: TStringField;
    zrvSotrudName0: TZRField;
    ZRLabel8: TZRLabel;
    ZRLabel9: TZRLabel;
    ZRLabel10: TZRLabel;
    ZRLabel12: TZRLabel;
    ZRLabel13: TZRLabel;
    ZRLabel15: TZRLabel;
    ZRLabel11: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLabel18: TZRLabel;
    quSotrudKoreshokNo: TIntegerField;
    quSotrudDateKoreshok: TDateTimeField;
    ZRLabel20: TZRLabel;
    zrvDateKoreshok: TZRField;
    zrvKoreshokNo: TZRField;
    ZRLabel22: TZRLabel;
    ZRLabel24: TZRLabel;
    ZRLabel26: TZRLabel;
    ZRLabel28: TZRLabel;
    quKoreshoksKoreshokNo: TIntegerField;
    quKoreshoksDateKoreshok: TDateTimeField;
    zrvKoreshokNo0: TZRField;
    zrvDateKoreshok0: TZRField;
    ZRLabel29: TZRLabel;
    quKoreshoksBuhLetter: TStringField;
    zrvBuhLetter: TZRField;
    ZRLabel32: TZRLabel;
    ZRLabel41: TZRLabel;
    ZRLabel42: TZRLabel;
    ZRLabel43: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRLabel45: TZRLabel;
    ZRLabel46: TZRLabel;
    ZRLabel47: TZRLabel;
    ZRLabel48: TZRLabel;
    ZRLabel49: TZRLabel;
    ZRLabel36: TZRLabel;
    ZRLabel37: TZRLabel;
    ZRLabel38: TZRLabel;
    ZRLabel50: TZRLabel;
    ZRLabel81: TZRLabel;
    ZRLabel82: TZRLabel;
    ZRLabel83: TZRLabel;
    ZRLabel84: TZRLabel;
    ZRLabel85: TZRLabel;
    ZRLabel86: TZRLabel;
    ZRLabel87: TZRLabel;
    ZRLabel88: TZRLabel;
    ZRLabel89: TZRLabel;
    ZRLabel90: TZRLabel;
    ZRLabel91: TZRLabel;
    ZRLabel92: TZRLabel;
    ZRLabel57: TZRLabel;
    ZRLabel58: TZRLabel;
    ZRLabel59: TZRLabel;
    ZRLabel66: TZRLabel;
    ZRLabel67: TZRLabel;
    ZRLabel68: TZRLabel;
    ZRLabel93: TZRLabel;
    ZRLabel94: TZRLabel;
    quKoreshoksAddress: TStringField;
    ZRLabel95: TZRLabel;
    ZRLabel96: TZRLabel;
    zrvAddress: TZRField;
    ZRLabel97: TZRLabel;
    ZRLabel98: TZRLabel;
    ZRTotalLabel1: TZRTotalLabel;
    ZRTotalLabel2: TZRTotalLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrintKoreshoks: TfmPrintKoreshoks;

procedure PrintBlankKoreshok(KoreshokNo:integer;Preview:boolean);

procedure PrintKoreshok(KoreshokNo:integer;Preview:boolean);
implementation

uses Data;

{$R *.DFM}
procedure PrintBlankKoreshok(KoreshokNo:integer;Preview:boolean);
begin
 fmPrintKoreshoks:=TfmPrintKoreshoks.Create(Application);
 try
 with fmPrintKoreshoks do
  begin
   quSotrud.ParamByName('KoreshokNo').AsInteger:=KoreshokNo;
   quSotrud.Open;
   if not quSotrud.IsEmpty then
    begin
     if Preview then
      ZReport2.Preview
     else
      ZReport2.Print;
    end;
  end;
 finally
 fmPrintKoreshoks.quSotrud.Close;
 fmPrintKoreshoks.Free;
 end;
end;

procedure PrintKoreshok(KoreshokNo:integer;Preview:boolean);
begin
 fmPrintKoreshoks:=TfmPrintKoreshoks.Create(Application);
 try
 with fmPrintKoreshoks do
  begin
   quKoreshoks.ParamByName('KoreshokNo').AsInteger:=KoreshokNo;
   quKoreshoks.Open;
   if not quKoreshoks.IsEmpty then
    begin
   {  dmDataModuleNS.quWork.close;
     dmDataModuleNS.quWork.SQL.Clear;
     dmDataModuleNS.quWork.SQL.Add(
     ' Update Koreshok set CountPrint = ISNULL(CountPrint,0) + 1 '+
     ' From Koreshok Where KoreshokNo = '+IntToStr(KoreshokNo)
     );
     dmDataModuleNS.quWork.ExecSQL;}
     if Preview then
      ZReport1.Preview
     else
      ZReport1.Print;
    end;
  end;
 finally
 fmPrintKoreshoks.quKoreshoks.Close;
 fmPrintKoreshoks.Free;
 end;
end;



end.
