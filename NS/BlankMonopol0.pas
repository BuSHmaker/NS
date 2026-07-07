unit BlankMonopol0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, frxClass, frxDBSet, ComObj;

type
  TfmBlankMonopol = class(TForm)
    quPrihod: TRxQuery;
    quPrihodMonVidNo: TSmallintField;
    quPrihodSumma: TBCDField;
    quPrihodLiters: TBCDField;
    quPrihodOKPO: TStringField;
    quPrihodAddress: TStringField;
    quPrihodName: TStringField;
    quPrihodNameLong: TStringField;
    quPrihodLicenseVidNo: TSmallintField;
    quPrihodLicenseNo: TStringField;
    quRashod1: TRxQuery;
    quRashod1MonVidNo: TSmallintField;
    quRashod1Summa: TBCDField;
    quRashod1Liters: TBCDField;
    quRashod1OKPO: TStringField;
    quRashod1Address: TStringField;
    quRashod1Name: TStringField;
    quRashod1NameLong: TStringField;
    quRashod1LicenseVidNo: TSmallintField;
    quRashod1LicenseNo: TStringField;
    dsPrihod: TDataSource;
    dsRashod: TDataSource;
    frxDBPrihod: TfrxDBDataset;
    frxDBRashod: TfrxDBDataset;
//    frxReport1: TfrxReport;
    frxReport3: TfrxReport;
    quPereuchet: TQuery;
    quPereuchetLiters: TBCDField;
    quPereuchetMonVidNo: TSmallintField;
    quRashod: TStoredProc;
    quRashodMonVidNo: TSmallintField;
    quRashodSumma: TBCDField;
    quRashodLiters: TBCDField;
    quRashodOKPO: TStringField;
    quRashodAddress: TStringField;
    quRashodName: TStringField;
    quRashodNameLong: TStringField;
    quRashodLicenseVidNo: TSmallintField;
    quRashodLicenseNo: TStringField;
    quOstMonVidNo: TQuery;
    quOstMonVidNoMonVidNo: TSmallintField;
    quOstMonVidNoSumma: TBCDField;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
   OstBegin,OstEnd,PrihodSumma,PrihodLiters,RashodSumma,RashodLiters:array [1..9] of Currency;
  public
    { Public declarations }
  end;

var
  fmBlankMonopol: TfmBlankMonopol;
  procedure BlankMonopolSpirt;
implementation

uses GetQuarter0, GetDate0, SelectVidNakl0, SelTip, data;

{$R *.DFM}
procedure BlankMonopolSpirt;
var
 Period:TPeriodDate;
 //VidNakl,Buh:string;
 V:variant;
 i,j:integer;
begin
 Period:=GetQuarter;
 if Period[1]=0 then exit;

 {VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Buh:=SelectTip(False);
 if Buh='' then exit;}

 Screen.Cursor:=crHourGlass;
 fmBlankMonopol:=TfmBlankMonopol.Create(Application);
 try
 with fmBlankMonopol do
  begin
   //quPrihod.MacroByName('VidNakl').AsString:=VidNakl;
   //quPrihod.MacroByName('Buh').AsString:=Buh;
   quPrihod.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihod.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihod.Open;

   //quRashod.MacroByName('VidNakl').AsString:=VidNakl;
   //quRashod.MacroByName('Buh').AsString:=Buh;
   quRashod.ParamByName('@DateBegin').AsDate:=Period[1];
   quRashod.ParamByName('@DateEnd').AsDate:=Period[2];
   quRashod.Open;

   {quPereuchet.ParamByName('DateEnd').AsDate:=EncodeDate(2004,09,30);
   quPereuchet.Open;
   while not quPereuchet.Eof do
    begin
     if quPereuchetMonVidNo.AsInteger in [1..9] then
      begin
       OstEnd[quPereuchetMonVidNo.AsInteger]:=quPereuchetLiters.AsCurrency;
       OstBegin[quPereuchetMonVidNo.AsInteger]:=quPereuchetLiters.AsCurrency;
      end;
     quPereuchet.Next;
    end;
   quPereuchet.Close;}

   quOstMonVidNo.ParamByName('DateBegin').AsDate:=Period[1];
   quOstMonVidNo.Open;
   while not quOstMonVidNo.Eof do
    begin
     if quOstMonVidNoMonVidNo.AsInteger in [1..9] then
      begin
       OstBegin[quOstMonVidNoMonVidNo.AsInteger]:=quOstMonVidNoSumma.AsCurrency;
       OstEnd[quOstMonVidNoMonVidNo.AsInteger]:=quOstMonVidNoSumma.AsCurrency;
      end;
     quOstMonVidNo.Next;
    end;
   quOstMonVidNo.Close;

   while not quRashod.Eof do
    begin
     if quRashodMonVidNo.AsInteger in [1..9] then
      begin
       OstEnd[quRashodMonVidNo.AsInteger]:=OstEnd[quRashodMonVidNo.AsInteger]-quRashodLiters.AsCurrency;
       RashodSumma[quRashodMonVidNo.AsInteger]:=RashodSumma[quRashodMonVidNo.AsInteger]+quRashodSumma.AsCurrency;
       RashodLiters[quRashodMonVidNo.AsInteger]:=RashodLiters[quRashodMonVidNo.AsInteger]+quRashodLiters.AsCurrency;
      end;
     quRashod.Next;
    end;

   while not quPrihod.Eof do
    begin
     if quPrihodMonVidNo.AsInteger in [1..9] then
      begin
       OstEnd[quPrihodMonVidNo.AsInteger]:=OstEnd[quPrihodMonVidNo.AsInteger]+quPrihodLiters.AsCurrency;
       PrihodSumma[quPrihodMonVidNo.AsInteger]:=PrihodSumma[quPrihodMonVidNo.AsInteger]+quPrihodSumma.AsCurrency;
       PrihodLiters[quPrihodMonVidNo.AsInteger]:=PrihodLiters[quPrihodMonVidNo.AsInteger]+quPrihodLiters.AsCurrency;
      end;
     quPrihod.Next;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'BlankMonopolSpirtPrih.fr3');
   frxReport2.LoadFromFile(PathFR3+'BlankMonopolSpirtRash.fr3');
   frxReport3.LoadFromFile(PathFR3+'BlankMonopolSpirtHeader.fr3');
   //frxReport1.Reports.Add(frxReport3);
   //frxReport1.Reports.Add(frxReport1);
   //frxReport1.Reports.Add(frxReport2);
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport(true);
   frxReport1.ShowReport(false);
   frxReport2.ShowReport(false);
   if Application.MessageBox('Excel?','Монополия',MB_YESNO)=IDYES then
    begin
     Screen.Cursor:=crHourGlass;
     V:=CreateOleObject('Excel.Application');
     V.Visible:=False;
     V.Workbooks.Add;
     i:=1;
     quPrihod.First;
     while not quPrihod.Eof do
      begin
       V.Cells[i,1].Value:=quPrihodNameLong.AsString;
       V.Cells[i,2].Value:=quPrihodAddress.AsString;
       V.Cells[i,3].Value:=quPrihodOKPO.AsString;
       V.Cells[i,4].Value:=quPrihodLicenseVidNo.AsInteger;
       V.Cells[i,5].Value:=quPrihodLicenseNo.AsString;
       V.Cells[i,7].Value:=quPrihodMonVidNo.AsString;
       V.Cells[i,8].Value:=quPrihodLiters.AsFloat;
       V.Cells[i,9].Value:=quPrihodSumma.AsFloat;

       Inc(I);
       quPrihod.Next;
      end;
     for j:=1 to 9 do
      begin
       V.Cells[i+j,1]:='Усього закуплено за видом продукції';
       V.Cells[i+j,6]:='9999'+IntToStr(j);
       V.Cells[i+j,7]:=IntToStr(j);
       V.Cells[i+j,9]:=PrihodSumma[j];
       V.Cells[i+j,8]:=PrihodLiters[j];
       V.Cells[i+j,10]:=OstBegin[j];
      end;
     //V.Workbooks.Add;
     V.Sheets[2].Select;

     i:=1;
     quRashod.First;
     while not quRashod.Eof do
      begin
       V.Cells[i,1].Value:=quRashodNameLong.AsString;
       V.Cells[i,2].Value:=quRashodAddress.AsString;
       V.Cells[i,3].Value:=quRashodOKPO.AsString;
       V.Cells[i,4].Value:=quRashodLicenseVidNo.AsString;
       V.Cells[i,5].Value:=quRashodLicenseNo.AsString;
       V.Cells[i,7].Value:=quRashodMonVidNo.AsString;
       V.Cells[i,8].Value:=quRashodLiters.AsFloat;
       V.Cells[i,9].Value:=quRashodSumma.AsFloat;

       Inc(I);
       quRashod.Next;
      end;
     for j:=1 to 9 do
      begin
       V.Cells[i+j,1]:='Усього реалізовано за видом продукції';
       V.Cells[i+j,6]:='9999'+IntToStr(j);
       V.Cells[i+j,7]:=IntToStr(j);
       V.Cells[i+j,9]:=RashodSumma[j];
       V.Cells[i+j,8]:=RashodLiters[j];
       V.Cells[i+j,10]:=OstEnd[j];
      end;

     V.Visible:=True;
     Screen.Cursor:=crDefault;
    end;

  end;
 finally
 Screen.Cursor:=crDefault;
 fmBlankMonopol.quPrihod.Close;
 fmBlankMonopol.quRashod.Close;
 fmBlankMonopol.quPereuchet.Close;
 fmBlankMonopol.Free;
 end;

end;
procedure TfmBlankMonopol.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='OstEnd1' then
  begin
   ParValue:=OstEnd[1];
  end;
 if ParName='OstEnd2' then
  begin
   ParValue:=OstEnd[2];
  end;
 if ParName='OstEnd3' then
  begin
   ParValue:=OstEnd[3];
  end;
 if ParName='OstEnd4' then
  begin
   ParValue:=OstEnd[4];
  end;
 if ParName='OstEnd5' then
  begin
   ParValue:=OstEnd[5];
  end;
 if ParName='OstEnd6' then
  begin
   ParValue:=OstEnd[6];
  end;
 if ParName='OstEnd7' then
  begin
   ParValue:=OstEnd[7];
  end;
 if ParName='OstEnd8' then
  begin
   ParValue:=OstEnd[8];
  end;
 if ParName='OstEnd9' then
  begin
   ParValue:=OstEnd[9];
  end;


end;

procedure TfmBlankMonopol.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='OstBegin1' then
  begin
   ParValue:=OstBegin[1];
  end;
 if ParName='OstBegin2' then
  begin
   ParValue:=OstBegin[2];
  end;
 if ParName='OstBegin3' then
  begin
   ParValue:=OstBegin[3];
  end;
 if ParName='OstBegin4' then
  begin
   ParValue:=OstBegin[4];
  end;
 if ParName='OstBegin5' then
  begin
   ParValue:=OstBegin[5];
  end;
 if ParName='OstBegin6' then
  begin
   ParValue:=OstBegin[6];
  end;
 if ParName='OstBegin7' then
  begin
   ParValue:=OstBegin[7];
  end;
 if ParName='OstBegin8' then
  begin
   ParValue:=OstBegin[8];
  end;
 if ParName='OstBegin9' then
  begin
   ParValue:=OstBegin[9];
  end;
end;

end.
