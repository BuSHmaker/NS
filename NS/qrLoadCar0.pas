unit qrLoadCar0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, DBGrids, Db, DBTables,
  RxQuery, dialogs;

type
  TqrLoadCar = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quRashod: TRxQuery;
    quRashodNameTovar: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRBand3: TQRBand;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    QRChildBand1: TQRChildBand;
    QRMemo1: TQRMemo;
    QRLabel2: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    quRashodVidName: TStringField;
    QRShape2: TQRShape;
    quRashodCompanyName: TStringField;
    quRashodKol: TBCDField;
    quRashodPodval: TSmallintField;
    quRashodTovarNo: TSmallintField;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    quRashodSkladNo: TSmallintField;
    QRShape3: TQRShape;
    quRashodSkladName: TStringField;
    QRDBText5: TQRDBText;
    QRMemo2: TQRMemo;
    QRLabel10: TQRLabel;
    quRashodKolPerPak: TBCDField;
    quRashodWeight: TBCDField;
    QRLabel11: TQRLabel;
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel14Print(sender: TObject; var Value: String);
    procedure qrLoadCarBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure QRLabel11Print(sender: TObject; var Value: String);
  private
   KolPak,Weight:double;
  public

  end;

var
  qrLoadCar: TqrLoadCar;
  procedure LoadCar(ListNakl:TStringList);
implementation

uses qrLoatCarTara0, qrLoadCar1;

{$R *.DFM}
procedure LoadCar(ListNakl:TStringList);
var
 i:integer;
 NaklNoStr,NaklNomStr:string;
begin
 if ListNakl.Count=0 then Exit;

 qrLoadCar:=TqrLoadCar.Create(Application);
 qrLoadCarTara:=TqrLoadCarTara.Create(Application);
 qrLoadCarSumma:=TqrLoadCarSumma.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 NaklNoStr:='(';
 for i:=0 to ListNakl.Count-1 do
  NaklNoStr:=NaklNoStr+ListNakl[i]+',';
 Delete(NaklNoStr,Length(NaklNoStr),1);//”дал€ю последнюю зап€тую
 NaklNoStr:=NaklNoStr+')';
 qrLoadCar.quRashod.MacroByName('_Nakl').AsString:=NaklNoStr;
 qrLoadCar.quRashod.Open;

 qrLoadCarTara.quRashodTara.SQL.Clear;
 qrLoadCarTara.quRashodTara.SQL.Add(' select Sum(Kol) Kol,NameTara '+
                                ' from RashodTara,Tara '+
                                ' where (Tara.TaraNo=RashodTara.TaraNo) and '+
                                '(NaklNo In  '+
                                '(SELECT NaklNo FROM ((SELECT NaklNo FROM NaklR WHERE NaklNo in '+NaklNoStr+') UNION ALL '+
                                '(SELECT DocDNo NaklNo FROM DocToDoc WHERE ((DocMNo in '+NaklNoStr+') and (TipDocMNo=2) and (TipDocDNo=2)) GROUP BY DocDNo))  as FFF GROUP BY NaklNo)) '+
                                ' group by NameTara '+
                                ' order by NameTara ');
 qrLoadCarTara.quRashodTara.Open;

 qrLoadCarSumma.quNaklR.MacroByName('_NaklNo').AsString:=NaklNoStr;
 qrLoadCarSumma.quNaklR.Prepare;
 qrLoadCarSumma.quNaklR.Open;
 while not qrLoadCarSumma.quNaklR.Eof do
  begin
   NaklNomStr:=NaklNomStr+' '+qrLoadCarSumma.quNaklRNom.AsString;
   qrLoadCarSumma.quNaklR.Next;
  end;
 qrLoadCar.QRMemo1.Lines.Clear;
 qrLoadCar.QRMemo1.Lines.Add(NaklNomStr);
 qrLoadCar.QRMemo2.Lines.Clear;
 qrLoadCar.QRMemo2.Lines.Add(NaklNomStr);
 Screen.Cursor:=crDefault;
 qrLoadCar.QRCompositeReport1.Preview;
 finally
 qrLoadCarTara.quRashodTara.Close;
 qrLoadCar.quRashod.Close;
 qrLoadCarSumma.quNaklR.Close;
 Screen.Cursor:=crDefault;
 qrLoadCarTara.Free;
 qrLoadCarSumma.Free;
 qrLoadCar.Free;
 end;
end;
procedure TqrLoadCar.QRLabel7Print(sender: TObject; var Value: String);
begin
 if quRashodKolPerPak.AsCurrency>=1 then
  begin
   KolPak:=KolPak+quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency;
   Value:=IntToStr(Trunc(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat));
   if Frac(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)>0 then
    Value:=Value+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
  end;
 Weight:=Weight+quRashodKol.AsCurrency*quRashodWeight.asFloat;
end;

procedure TqrLoadCar.QRLabel14Print(sender: TObject; var Value: String);
begin
 Value:=format('%.0f',[qrLoadCar.KolPak]);
end;

procedure TqrLoadCar.qrLoadCarBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 KolPak:=0;
 Weight:=0;
end;

procedure TqrLoadCar.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrLoadCarSumma);
 QRCompositeReport1.Reports.Add(qrLoadCar);
 QRCompositeReport1.Reports.Add(qrLoadCarSumma);
 QRCompositeReport1.Reports.Add(qrLoadCarTara);
end;

procedure TqrLoadCar.QRLabel11Print(sender: TObject; var Value: String);
begin
 Value:=format('%.0f',[qrLoadCar.Weight])+' кг';

end;

end.
