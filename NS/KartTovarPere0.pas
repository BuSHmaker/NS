unit KartTovarPere0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, RXDBCtrl, RxQuery, DBTables, StdCtrls, Buttons,
  ExtCtrls;

type
  TfmKartTovarPere = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cbDateLastPere: TComboBox;
    Panel2: TPanel;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    dsGetKartTovarPere: TDataSource;
    quWork: TQuery;
    RxDBGrid1: TRxDBGrid;
    spGetKartTovarPere: TStoredProc;
    spGetKartTovarPereTip: TSmallintField;
    spGetKartTovarPereName: TStringField;
    spGetKartTovarPereKolPrih: TBCDField;
    spGetKartTovarPereKolRas: TBCDField;
    spGetKartTovarPereDateKart: TDateTimeField;
    spGetKartTovarPerePrice: TBCDField;
    spGetKartTovarPereOstatok: TBCDField;
    Label11: TLabel;
    cbSklad: TComboBox;
    spGetKartTovarPereNaklNo: TIntegerField;
    spGetKartTovarPereTipDoc: TSmallintField;
    spGetKartTovarPereNom: TStringField;
    procedure cbDateLastPereChange(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure cbSkladChange(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
    SkladNo,TovarNo:integer;
    DatePrevPere,DateLastPere,DateCurPere:TDate;
    OstatokIn,OstatokOut,KolPrih,KolRash:double;
  public
    { Public declarations }
  end;

var
  fmKartTovarPere: TfmKartTovarPere;
  procedure KartTovarPere(SkladNoIn,TovarNo:integer;DatePere:TDate);

implementation

uses data, Tovar0, qrKart5, NaklP0, NaklR0;

{$R *.DFM}
procedure KartTovarPere(SkladNoIn,TovarNo:integer;DatePere:TDate);
var
 i:word;
 RetTovar:TRetTovar;
begin
 if TovarNo=0 then
  begin
   RetTovar:=Tovar(True);
   TovarNo:=RetTovar.TovarNo;
  end;
 if TovarNo=0 then exit;

 fmKartTovarPere:=TfmKartTovarPere.Create(Application);
 try
 fmKartTovarPere.TovarNo:=TovarNo;
 fmKartTovarPere.DatePrevPere:=DatePere;
 fmKartTovarPere.DateCurPere:=DatePere;

 with fmKartTovarPere do
  begin
   cbSklad.Items.Clear;
   quWork.SQL.Clear;
   quWork.SQL.Add('select SkladNo,SkladName '+
                  'from Sklads              '+
                  'order by SkladNo         ');
   quWork.Open;
   while not quWork.Eof do
    begin
     cbSklad.Items.AddObject(quWork.FieldByName('SkladName').AsString,TObject(quWork.FieldByName('SkladNo').AsInteger));
     quWork.Next;
    end;
   quWork.Close;
   for i:=0 to cbSklad.Items.Count-1 do
    begin
     if SkladNoIn=Integer(cbSklad.Items.Objects[i]) then
      cbSklad.ItemIndex:=i;
    end;
   if cbSklad.ItemIndex=-1 then
    begin
     cbSklad.ItemIndex:=0;
    end;
   cbSkladChange(nil);
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameTovar from Tovar where TovarNo=:TovarNo');
   quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
   quWork.Open;
   Label10.Caption:=quWork.FieldByName('NameTovar').AsString;
   quWork.Close;
  end;
 fmKartTovarPere.ShowModal;
 finally
 fmKartTovarPere.spGetKartTovarPere.Close;
 fmKartTovarPere.Free;
 end;
end;

procedure TfmKartTovarPere.cbDateLastPereChange(Sender: TObject);
begin
 try
 DatePrevPere:=StrToDate(cbDateLastPere.Items[cbDateLastPere.ItemIndex]);
 except
 DatePrevPere:=EncodeDate(1990,01,01);
 end;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Min(DatePere) DatePere     '+
               'from  Pereuchet                    '+
               'where (DatePere>:DatePrevPere) and '+
               '      (SkladNo=:SkladNo)           ');
 quWork.ParamByName('DatePrevPere').AsDate:=DatePrevPere;
 quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
 quWork.Open;
 DateLastPere:=quWork.FieldByName('DatePere').AsDateTime;
 quWork.Close;

 if DateLastPere=0 then
  DateLastPere:=Date();
 OstatokIn:=0;
 quWork.SQL.Clear;
 quWork.SQL.Add('select KolOst '+
                'from Pereuchet '+
                'where (DatePere=:DatePrevPere) and '+
                '      (TovarNo= :TovarNo)      and '+
               '       (SkladNo=:SkladNo)           ');
 quWork.ParamByName('DatePrevPere').AsDate:=DatePrevPere;
 quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
 quWork.Open;
 OstatokIn:=quWork.FieldByName('KolOst').AsFloat;
 quWork.Close;
 Label2.Caption:=format('%.2f',[OstatokIn]);

 if DateLastPere=Date() then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Kol                    '+
                  'from Ostatok                  '+
                  'where (TovarNo= :TovarNo) and '+
                  '      (SkladNo=:SkladNo)      ');
   quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
   quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
   quWork.Open;
   OstatokOut:=quWork.FieldByName('Kol').AsFloat;
   quWork.Close;
  end
 else
  begin
   quWork.ParamByName('DatePrevPere').AsDate:=DateLastPere;
   quWork.Open;
   OstatokOut:=quWork.FieldByName('KolOst').AsFloat;
   quWork.Close;
  end;

 spGetKartTovarPere.Close;
 spGetKartTovarPere.ParamByName('@SkladNo').AsInteger:=SkladNo;
 spGetKartTovarPere.ParamByName('@TovarNo').AsInteger:=TovarNo;
 spGetKartTovarPere.ParamByName('@DateBegin').AsDate:=DatePrevPere;
 spGetKartTovarPere.ParamByName('@DateEnd').AsDate:=DateLastPere;
 spGetKartTovarPere.Open;
 spGetKartTovarPere.DisableControls;
 KolPrih:=0; KolRash:=0;
 while not spGetKartTovarPere.Eof do
  begin
   if spGetKartTovarPereTip.AsInteger=1 then
    KolPrih:=KolPrih+spGetKartTovarPereKolPrih.AsFloat
   else
    KolRash:=KolRash+spGetKartTovarPereKolRas.AsFloat;
   spGetKartTovarPere.Next;
  end;
 spGetKartTovarPere.First;
 spGetKartTovarPere.EnableControls;

 Label2.Caption:=format('%.2f',[OstatokIn]);
 Label4.Caption:=format('%.2f',[OstatokOut]);
 Label8.Caption:=format('%.2f',[KolPrih]);
 Label9.Caption:=format('%.2f',[KolRash]);
 Label5.Caption:=DateToStr(DateLastPere);
 if (OstatokIn+KolPrih-KolRash)<>OstatokOut then
  Label4.Font.Color:=clRed
 else
  Label4.Font.Color:=clBlack;
end;

procedure TfmKartTovarPere.bbPrintClick(Sender: TObject);
begin
 qrKart_5:=TqrKart_5.Create(Application);
 try
 qrKart_5.QRLabel2.Caption:=fmKartTovarPere.Label10.Caption;
 qrKart_5.Preview;
 finally
 qrKart_5.Free;
 end;
end;



procedure TfmKartTovarPere.cbSkladChange(Sender: TObject);
var
 i:word;
begin
 SkladNo:=Integer(cbSklad.Items.Objects[cbSklad.ItemIndex]);
 cbDateLastPere.Items.Clear;
 quWork.SQL.Clear;
 quWork.SQL.Add('select DatePere   '+
                'from Pereuchet    '+
                'where SkladNo=:SkladNo '+
                'group by DatePere '+
                'order by DatePere ');
 quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
 quWork.Open;
 while not quWork.Eof do
  begin
   cbDateLastPere.Items.Add(DateToStr(quWork.FieldByName('DatePere').AsDateTime));
   quWork.Next;
  end;
 quWork.Close;
 if cbDateLastPere.Items.Count>0 then
  begin
   for i:=0 to cbDateLastPere.Items.Count-1 do
    if DateCurPere=StrToDate(cbDateLastPere.Items[i]) then
     begin
      cbDateLastPere.ItemIndex:=i;
     end;
  end
 else
  begin
   cbDateLastPere.Items.Add(DateToStr(EncodeDate(1990,01,01)));
  end;
 if cbDateLastPere.ItemIndex=-1 then
  cbDateLastPere.ItemIndex:=cbDateLastPere.Items.Count-1;
 cbDateLastPereChange(Nil);
end;

procedure TfmKartTovarPere.RxDBGrid1DblClick(Sender: TObject);
begin
 case spGetKartTovarPereTipDoc.AsInteger of
  1:EditNaklPEx(spGetKartTovarPereNaklNo.Asinteger);
  3:EditNaklREx(spGetKartTovarPereNaklNo.Asinteger);
 end; 
end;

end.
