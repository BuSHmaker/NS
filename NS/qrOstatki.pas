{ QuickReport list template }

unit qrOstatki;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, DB, DBTables, ExtCtrls, QRExport, frxClass, frxDBSet,
  RxMemDS;

type
  TfmOstatki = class(TQuickRep)
    TitleBand1: TQRBand;
    quPrice: TQuery;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText3: TQRDBText;
    QRDBText2: TQRDBText;
    quPriceNameTovar: TStringField;
    quPriceVidName: TStringField;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText6: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel8: TQRLabel;
    QRTextFilter1: TQRTextFilter;
    QRCSVFilter1: TQRCSVFilter;
    quPriceCompanyName: TStringField;
    quPriceKol: TBCDField;
    quPricePrice1: TBCDField;
    quPricePrice2: TBCDField;
    quPriceLastPriceIn: TBCDField;
    quPriceTovarNo: TSmallintField;
    QRDBText8: TQRDBText;
    QRLabel9: TQRLabel;
    quPricePrice0: TBCDField;
    quPriceKolPerPak: TBCDField;
    QRLabel10: TQRLabel;
    frxDBDataset1: TfrxDBDataset;
    mdYpakovki: TRxMemoryData;
    mdYpakovkiNameTovar: TStringField;
    mdYpakovkiVidName: TStringField;
    mdYpakovkiCompanyName: TStringField;
    mdYpakovkiKol: TBCDField;
    mdYpakovkiPrice1: TBCDField;
    mdYpakovkiPrice2: TBCDField;
    mdYpakovkiLastPriceIn: TBCDField;
    mdYpakovkiTovarNo: TSmallintField;
    mdYpakovkiPrice0: TBCDField;
    mdYpakovkiKolPerPak: TBCDField;
    mdYpakovkiYpakovki_Kol: TStringField;
    frxDBDataset2: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    InPak, VhodCen, Ypakovka, Shtyki: Boolean;
    Vid: string;
    { Public declarations }
  end;

var
  fmOstatki: TfmOstatki;
  procedure PrintOstatki(SkladNo:integer);
implementation

uses InputPlanCompany2, data;

{$R *.DFM}

procedure PrintOstatki(SkladNo:integer);

begin
 fmOstatki:=TfmOstatki.Create(Application);
 //fmOstatki.InPak := false;
 //fmOstatki.VhodCen:=false;
 try
  with fmOstatki do
  begin
 if not (Application.MessageBox('Печатать входные цены ?','Печать остатков',MB_YESNO)=IDYES) then
  begin
   QRLabel5.Enabled:=False;
   QRDBText5.Enabled:=False;
   QRExpr2.Enabled:=False;
   VhodCen:=false;
  end
  else
     begin
      VhodCen:=true;
     end;
  end;
 with fmOstatki do
 if (Application.MessageBox('Печатать остатки в упаковках ?','Печать остатков',MB_YESNO)=IDYES) then
   begin
    InPak:=True;
    Ypakovka:=true;
   // Shtyki:=false;
    QRLabel10.Caption := '(в упаковках)';
    Vid:='(в упаковках)'
   end
  else
   begin
    fmOstatki.InPak:=False;
    QRLabel10.Caption := '(в штуках)';
    Vid:='(в штуках)';
    Shtyki:=true;
    //Ypakovka:=false;
   end;
  fmOstatki.quPrice.Close;
  fmOstatki.quPrice.SQL.Clear;
 if (Application.MessageBox('Учитывать партии прихода товара?','Печать остатков',MB_YESNO)=IDYES) then
  fmOstatki.quPrice.SQL.Add(
  'select Sum(Ostatok.Kol) Kol,Tovar.Price0,Tovar.Price1,Tovar.Price2,'+
  '     Convert(decimal(18,4),(Infoparty.PriceIn))LastPriceIn,Tovar.NameTovar,Tovar.KolPerPak,VidTov.VidName, '+
  '     Company.CompanyName,Ostatok.TovarNo '+
  ' from Ostatok,InfoParty, Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)' +
  '                 left outer join Company on (Company.CompanyNo=Tovar.CompanyNo) '+
  ' where (Ostatok.TovarNo=Tovar.TovarNo) and '+
  '      (Ostatok.SkladNo=:SkladNo)      and (Kol>0)    and     (InfoParty.TovarNo=Ostatok.TovarNo) and  '+
  '      (InfoParty.PartyNo=Ostatok.PartyNo)'+
  ' group by Tovar.Price0,Tovar.Price1,Tovar.Price2,  '+
  '    Infoparty.PriceIn,Tovar.NameTovar,Tovar.KolPerPak,VidTov.VidName,  ' +
  '   Company.CompanyName,Ostatok.TovarNo '  +
  ' order by VidName,CompanyName,NameTovar ')
  else
    fmOstatki.quPrice.SQL.Add(
  'select Sum(Ostatok.Kol) Kol,Tovar.Price0,Tovar.Price1,Tovar.Price2,'+
  '     Tovar.LastPriceIn,Tovar.NameTovar,Tovar.KolPerPak,VidTov.VidName, '+
  '     Company.CompanyName,Ostatok.TovarNo '+
  ' from Ostatok,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)' +
  '                 left outer join Company on (Company.CompanyNo=Tovar.CompanyNo) '+
  ' where (Ostatok.TovarNo=Tovar.TovarNo) and '+
  '      (Ostatok.SkladNo=:SkladNo)      and (Kol>0) '+
  ' group by Tovar.Price0,Tovar.Price1,Tovar.Price2, '+
  '     Tovar.LastPriceIn,Tovar.NameTovar,Tovar.KolPerPak,VidTov.VidName, '+
  '     Company.CompanyName,Ostatok.TovarNo '+
  ' order by VidName,CompanyName,NameTovar ');
 Screen.Cursor:=crHourGlass;
 fmOstatki.quPrice.Prepare;
 fmOstatki.quPrice.ParamByName('SkladNo').AsInteger:=SkladNo;
 fmOstatki.quPrice.Open;

 // С упаковками
  with fmOstatki do
    begin
    mdYpakovki.Close;
    mdYpakovki.Open;
    quPrice.First;

      While not  quPrice.Eof do
       begin
         mdYpakovki.Insert;
         mdYpakovkiNameTovar.AsString:=quPriceNameTovar.AsString;
         mdYpakovkiVidName.AsString:=quPriceVidName.AsString;
         mdYpakovkiCompanyName.AsString:=quPriceCompanyName.AsString;
         mdYpakovkiKol.AsFloat:=quPriceKol.AsFloat;
         mdYpakovkiPrice1.AsFloat:=quPricePrice1.AsFloat;
         mdYpakovkiPrice2.AsFloat:=quPricePrice2.AsFloat;
         mdYpakovkiLastPriceIn.AsFloat:=quPriceLastPriceIn.AsFloat;
         mdYpakovkiTovarNo.AsInteger:=quPriceTovarNo.AsInteger;
         mdYpakovkiPrice0.AsFloat:=quPricePrice0.AsFloat;
         mdYpakovkiKolPerPak.AsFloat:=quPriceKolPerPak.AsFloat;
         If quPriceKolPerPak.AsCurrency>0 then
           begin
            mdYpakovkiYpakovki_Kol.AsString:=IntToStr(Trunc(quPriceKol.AsFloat/quPriceKolPerPak.AsFloat));
             If Frac(quPriceKol.AsFloat/quPriceKolPerPak.AsFloat)>0 then
             begin
                 mdYpakovkiYpakovki_Kol.AsString:=mdYpakovkiYpakovki_Kol.AsString+'+('+FloatToStr(quPriceKol.AsCurrency-Trunc(quPriceKol.AsCurrency/quPriceKolPerPak.AsCurrency)*quPriceKolPerPak.AsCurrency)+')'
             end;
           end
               else
                   begin
                     mdYpakovkiYpakovki_Kol.AsString:= '('+FloatToStr(quPriceKol.AsFloat)+')' ;
                     end;

         mdYpakovki.Post;
         quPrice.Next;
       end;
  end;

 Screen.Cursor:=crDefault;
 fmOstatki.mdYpakovki.SortOnFields('VidName',true,false);
 //fmOstatki.Preview;
 If (fmOstatki.VhodCen = false ) and (fmOstatki.Shtyki = true)Then
   begin
    fmOstatki.frxReport1.LoadFromFile(PathFR3+'OstatkiTovara_1.fr3',true);
    fmOstatki.frxReport1.ShowReport(true);
    //fmOstatki.Ypakovka:=false;
   end;

 If (fmOstatki.VhodCen = true ) and (fmOstatki.Shtyki = true)Then
   begin
    fmOstatki.frxReport1.LoadFromFile(PathFR3+'OstatkiTovara_1_4.fr3',true);
    fmOstatki.frxReport1.ShowReport(true);
    //fmOstatki.Ypakovka:=false;
   end;


 If  (fmOstatki.VhodCen= true) and (fmOstatki.Ypakovka= true) Then
    begin
         fmOstatki.frxReport1.LoadFromFile(PathFR3+'OstatkiTovara_1_2.fr3',true);
         fmOstatki.frxReport1.ShowReport(true);
        // fmOstatki.Shtyki:=false;
    end;

 If (fmOstatki.VhodCen = false ) and (fmOstatki.Ypakovka= true)Then
   begin
    fmOstatki.frxReport1.LoadFromFile(PathFR3+'OstatkiTovara_1_3.fr3',true);
    fmOstatki.frxReport1.ShowReport(true);
    //fmOstatki.Ypakovka:=false;
   end;


 finally
 fmOstatki.quPrice.Close;
 fmOstatki.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmOstatki.QRDBText4Print(sender: TObject; var Value: String);
begin
 Value:='';
 if InPak then
  begin
   if quPriceKolPerPak.AsCurrency>0 then
    begin
     Value:=IntToStr(Trunc(quPriceKol.AsFloat/quPriceKolPerPak.AsFloat));
//     qrCheckSklad.KolPak:=qrCheckSklad.KolPak+quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
     if Frac(quPriceKol.AsFloat/quPriceKolPerPak.AsFloat)>0 then
      Value:=Value+'+('+FloatToStr(quPriceKol.AsCurrency-Trunc(quPriceKol.AsCurrency/quPriceKolPerPak.AsCurrency)*quPriceKolPerPak.AsCurrency)+')';
    end
    else Value:= '('+FloatToStr(quPriceKol.AsFloat)+')';
  end
  else Value:= FloatToStr(quPriceKol.AsFloat);
end;

procedure TfmOstatki.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 If varName = 'Vid'  then
   begin
     Value:=Vid;
   end;
end;

end.
