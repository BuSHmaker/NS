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

 //procedure PrintBlankKoreshok(KoreshokNo:integer;Preview:boolean);

procedure PrintKoreshok(KoreshokNo:integer;DataBasename:string);
implementation


{$R *.DFM}
{procedure PrintBlankKoreshok(KoreshokNo:integer;Preview:boolean);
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
 }
procedure PrintKoreshok(KoreshokNo:integer; DataBasename:string);
begin
 fmPrintKoreshoks:=TfmPrintKoreshoks.Create(Application);
 try
 with fmPrintKoreshoks do
  begin
   quKoreshoks.MacroByName('DataBaseName').AsString := DataBaseName;
   quKoreshoks.ParamByName('KoreshokNo').AsInteger:=KoreshokNo;
   quKoreshoks.Open;
   if not quKoreshoks.IsEmpty then
     ZReport1.Print;
  end;
 finally
 fmPrintKoreshoks.quKoreshoks.Close;
 fmPrintKoreshoks.Free;
 end;
end;



end.
