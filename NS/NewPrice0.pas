unit NewPrice0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables, RxQuery, IniFiles, ComObj,
  StdCtrls;

type
  TfmNewPrice = class(TForm)
    quOstatok: TRxQuery;
    dsOstatok: TDataSource;
    frxDBOstatok: TfrxDBDataset;
    quOstatokNameTovar: TStringField;
    quOstatokVidName: TStringField;
    quOstatokCompanyName: TStringField;
    quOstatokTovarNo: TSmallintField;
    quOstatokFieldGroup: TStringField;
    quOstatokFieldGroup2: TStringField;
    quOstatokOrderColn: TSmallintField;
    quOstatokPrice1: TBCDField;
    quOstatokPrice2: TBCDField;
    quOstatokPrice3: TBCDField;
    quTovar: TQuery;
    quTovarNameTovar: TStringField;
    quTovarTip: TSmallintField;
    quTovarPrice: TBCDField;
    dsTovar: TDataSource;
    frxDBTovar: TfrxDBDataset;
    quOstatokPrice4: TBCDField;
    quTovarCompanyName: TStringField;
    quOstatok2: TRxQuery;
    quOstatok2NameTovar: TStringField;
    quOstatok2VidName: TStringField;
    quOstatok2CompanyName: TStringField;
    quOstatok2Kol: TBCDField;
    quTovarSurPrice4: TBCDField;
    quTovarSurPrice2: TBCDField;
    quTovarSurPrice1: TBCDField;
    quOstatokIsBrand: TSmallintField;
    quOstatok2TovarNo: TSmallintField;
    quTovarSurPrice5: TBCDField;
    quTovarSurPrice3: TBCDField;
    quOstatokPrice0: TBCDField;
    quOstatokPrice5: TBCDField;
    quOstatokPrice6: TBCDField;
    quOstatokPrice7: TBCDField;
    quOstatokPrice8: TBCDField;
    quOstatok2Price0: TBCDField;
    quOstatok2Price1: TBCDField;
    quOstatok2Price2: TBCDField;
    quOstatok2Price3: TBCDField;
    quOstatok2Price4: TBCDField;
    quOstatok2Price6: TBCDField;
    quOstatok2LastPriceIn: TBCDField;
    quOstatok2Price5: TBCDField;
    quOstatok2Price7: TBCDField;
    quOstatok2Price8: TBCDField;
    quOstatokTimeLife: TBCDField;
    quOstatok2TimeLife: TBCDField;
    quOstatokCompanyNo: TSmallintField;
    quOstatokKolPerPak: TBCDField;
    quOstatok2KolPerPak: TBCDField;
    quOstatok2BarCode: TStringField;
    quOstatokOrderColn_1: TSmallintField;
    quOstatokBarCode: TStringField;
    quOstatokKol: TBCDField;
    quOstatokPrice9: TBCDField;
    quOstatokPrice10: TBCDField;
    quOstatokPrice11: TBCDField;
    quOstatokPrice12: TBCDField;
    quOstatokPrice13: TBCDField;
    quOstatok2Price9: TBCDField;
    quOstatok2Price10: TBCDField;
    quOstatok2Price11: TBCDField;
    quOstatok2Price12: TBCDField;
    quOstatok2Price13: TBCDField;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    quOstatokPrice14: TBCDField;
    quOstatok2Price14: TBCDField;
    quOstatokPrice15: TBCDField;
    quOstatok2Price15: TBCDField;
    quOstatokPrice16: TBCDField;
    quOstatok2Price16: TBCDField;
    quOstatokOldPoz: TBooleanField;
    quOstatok2CodeUKT: TStringField;
    quOstatok2NameTovarFull: TStringField;
    quOstatok2Volume: TFloatField;
    quOstatok2Sertificat: TStringField;
    quOstatok2DateSertificat: TDateTimeField;
    quOstatok2Weight: TBCDField;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    WithOst:boolean;
    NameFieldPrice1,NameFieldPrice2,NameFieldPrice3,NameFieldPrice4:string;
    NameColnPrice1,NameColnPrice2,NameColnPrice3,NameColnPrice4:string;
  public
    { Public declarations }
  end;

var
  fmNewPrice: TfmNewPrice;
  procedure NewPrice;
  procedure PodarokVodka(Tip:integer);
  procedure PriceXLS;
implementation

uses CheckPrice0, Progress0, data, CheckLst;

{$R *.DFM}
procedure NewPrice;
var
 i,j:integer;
begin
 fmNewPrice:=TfmNewPrice.Create(Application);
 fmCheckPrice:=TfmCheckPrice.Create(Application);
 try
 if fmCheckPrice.ShowModal=mrOk then
  begin

   fmNewPrice.WithOst:=fmCheckPrice.cbWithOst.Checked;
   case fmCheckPrice.RadioGroup1.ItemIndex of
   0:begin
      fmNewPrice.quOstatok.MacroByName('FieldGroup').AsString:='VidName';
      fmNewPrice.quOstatok.MacroByName('FieldGroup2').AsString:='CompanyName';
      fmNewPrice.quOstatok.MacroByName('_order').AsString:='VidName,CompanyName,NameTovar'
     end;
   1:begin
      fmNewPrice.quOstatok.MacroByName('FieldGroup').AsString:='CompanyName';
      fmNewPrice.quOstatok.MacroByName('FieldGroup2').AsString:='VidName';
      fmNewPrice.quOstatok.MacroByName('_order').AsString:='Company.OrderColn,CompanyName,VidName,NameTovar'
     end;
   2:begin
      fmNewPrice.quOstatok.MacroByName('FieldGroup').AsString:='VidName';
      fmNewPrice.quOstatok.MacroByName('FieldGroup2').AsString:='CompanyName';
      fmNewPrice.quOstatok.MacroByName('_order').AsString:='VidTov.OrderColn,VidName,CompanyName,NameTovar'
     end;
   end;
   with fmNewPrice do
    begin
     NameFieldPrice1:='';
     NameFieldPrice2:='';
     NameFieldPrice3:='';
     NameFieldPrice4:='';
     NameColnPrice1:='';
     NameColnPrice2:='';
     NameColnPrice3:='';
     NameColnPrice4:='';

     if not fmCheckPrice.cbPriceForPost.Checked then
      begin
       j:=1;
       for i:=0 to fmCheckPrice.CheckListBox1.Items.Count-1 do
        begin
         if fmCheckPrice.CheckListBox1.Checked[i] then
          begin
            case j of
             1:begin
                NameFieldPrice1:='Price'+IntToStr(Integer(fmCheckPrice.CheckListBox1.Items.Objects[i]));
                NameColnPrice1:=fmCheckPrice.CheckListBox1.Items[i];
               end;
             2:begin
                NameFieldPrice2:='Price'+IntToStr(Integer(fmCheckPrice.CheckListBox1.Items.Objects[i]));
                NameColnPrice2:=fmCheckPrice.CheckListBox1.Items[i];
               end;
             3:begin
                NameFieldPrice3:='Price'+IntToStr(Integer(fmCheckPrice.CheckListBox1.Items.Objects[i]));
                NameColnPrice3:=fmCheckPrice.CheckListBox1.Items[i];
               end;
             4:begin
                NameFieldPrice4:='Price'+IntToStr(Integer(fmCheckPrice.CheckListBox1.Items.Objects[i]));
                NameColnPrice4:=fmCheckPrice.CheckListBox1.Items[i];
               end;
            end;
           Inc(j);
          end;
        end;
      end;
     if fmCheckPrice.WhereStrVid<>'' then
      quOstatok.MacroByName('_whereVid').AsString:='VidTov.VidNo in '+fmCheckPrice.WhereStrVid;

     if fmCheckPrice.WhereStrCompany<>'' then
      quOstatok.MacroByName('_whereCompany').AsString:='Company.CompanyNo in '+fmCheckPrice.WhereStrCompany;

     if fmCheckPrice.cbForManager.Checked then
      quOstatok.MacroByName('_whereCompany').AsString:='Company.ToPrice=1';

     if fmCheckPrice.NotBuy.Checked = false Then
       fmNewPrice.quOstatok.MacroByName('_NotBuy').AsString:=' Tovar.NotBuy=0'
     else
       fmNewPrice.quOstatok.MacroByName('_NotBuy').AsString:=' Tovar.NotBuy in (1,0)';

     if fmCheckPrice.cbOldPoz.Checked = false Then
       fmNewPrice.quOstatok.MacroByName('_WithOldTovar').AsString:=' Tovar.OldPoz=0'
     else
       fmNewPrice.quOstatok.MacroByName('_WithOldTovar').AsString:=' Tovar.OldPoz in (1,0)';

     quOstatok.Prepare;
     quOstatok.Open;
     quOstatok.Filtered:=fmCheckPrice.cbOnlyWithOst.Checked;
     ChDir(ExtractFilePath(ParamStr(0)));
     case fmCheckPrice.cbHeader.ItemIndex of
      0:frxReport1.LoadFromFile(PathFR3+'PriceNullHeader.fr3');
      1:frxReport1.LoadFromFile(PathFR3+'Price1.fr3');
      2:frxReport1.LoadFromFile(PathFR3+'PriceKvint.fr3');
      3:frxReport1.LoadFromFile(PathFR3+'PriceAgro.fr3');
     end;
     if not WithOst then frxReport1.PrepareReport(true);
     frxReport1.LoadFromFile(PathFR3+'Price0.fr3');
     frxReport1.PrepareReport(false);
     frxReport1.ShowPreparedReport;
    end;
  end;
 finally
 fmNewPrice.quOstatok.Close;
 fmCheckPrice.Free;
 fmNewPrice.Free;
 end;
end;
procedure TfmNewPrice.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 FileTitle:TStringList;
begin
 if ParName='KolOst' then
  begin
   ParValue:='';
   if quOstatokKol.AsFloat>=1000 then
    ParValue:=''
   else
    if quOstatokKol.AsFloat>=100 then
     ParValue:=IntToStr(Trunc(quOstatokKol.AsFloat/100))+'**'
    else
     if quOstatokKol.AsFloat>=10 then
      ParValue:=IntToStr(Trunc(quOstatokKol.AsFloat/10))+'*'
     else
      ParValue:=format('%.0f',[quOstatokKol.AsFloat]);

    if not WithOst then
     begin
      if quOstatokKol.AsFloat<=50 then
       ParValue:='^'
      else
       ParValue:='';
     end;
  end;

 if ParName='Price1' then
  begin
   ParValue:='';
   if fmCheckPrice.cbPriceForPost.Checked then
    begin
     dmDataModule.spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=fmCheckPrice.PostNo;
     dmDataModule.spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=quOstatokCompanyNo.AsInteger;
     dmDataModule.spGetPriceOutForPost.Open;
     ParValue:=format('%.2f',[quOstatok.FieldByName('Price'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat]);
     dmDataModule.spGetPriceOutForPost.Close;
    end
   else
    begin
     if NameFieldPrice1<>'' then
      ParValue:=format('%.2f',[quOstatok.FieldByName(NameFieldPrice1).AsFloat]);
    end
  end;

 if ParName='Price2' then
  begin
   ParValue:='';
   if NameFieldPrice2<>'' then
    ParValue:=format('%.2f',[quOstatok.FieldByName(NameFieldPrice2).AsFloat]);
  end;

 if ParName='Price3' then
  begin
   ParValue:='';
   if NameFieldPrice3<>'' then
    ParValue:=format('%.2f',[quOstatok.FieldByName(NameFieldPrice3).AsFloat]);
  end;

 if ParName='Price4' then
  begin
   ParValue:='';
   if NameFieldPrice4<>'' then
    ParValue:=format('%.2f',[quOstatok.FieldByName(NameFieldPrice4).AsFloat]);
  end;

 if ParName='NameColnPrice1' then
  ParValue:=NameColnPrice1;

 if ParName='NameColnPrice2' then
  ParValue:=NameColnPrice2;

 if ParName='NameColnPrice3' then
  ParValue:=NameColnPrice3;

 if ParName='NameColnPrice4' then
  ParValue:=NameColnPrice4;

 if ParName='Title' then
  begin
   FileTitle:=TStringList.Create;
   try
   FileTitle.LoadFromFile(ExtractFilePath(ParamStr(0))+'title.txt');
   ParValue:=FileTitle.Text;
   except
   ParValue:='';
   end;
   FileTitle.Free;
  end;

 if ParName='RepTitle' then
  begin
   ParValue:='Прайс лист на '+DateToStr(Date());
  end;




end;

procedure TfmNewPrice.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
var
 FileTitle:TStringList;
begin
 if ParName='Title' then
  begin
   FileTitle:=TStringList.Create;
   try
   FileTitle.LoadFromFile(ExtractFilePath(ParamStr(0))+'title.txt');
   ParValue:=FileTitle.Text;
   except
   ParValue:='';
   end;
   FileTitle.Free;
  end;

 if ParName='RepTitle' then
  begin
   ParValue:='Прайс лист на '+DateToStr(Date());
  end;

end;

procedure PodarokVodka(Tip:integer);
begin
 fmNewPrice:=TfmNewPrice.Create(Application);
 try
 fmNewPrice.quTovar.ParamByName('Tip').AsInteger:=Tip;
 fmNewPrice.quTovar.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 fmNewPrice.frxReport3.LoadFromFile(PathFR3+'Podarok&Vodka.fr3');
 fmNewPrice.frxReport3.ShowReport;
 finally
 fmNewPrice.quTovar.Close;
 fmNewPrice.Free;
 end
end;

procedure PriceXLS;
function GetColnPriceName(ColnNo:integer):string;
begin
 if dmDataModule.quColnPrice.Locate('ColnPriceNo',ColnNo,[]) then
  Result:=dmDataModule.quColnPriceColnPriceName.AsString
 else
  Result:='';
end;

var
 V:variant;
 i,m:integer;
 PrevCompany:string;
begin
 fmNewPrice:=TfmNewPrice.Create(Application);
 fmCheckPrice:=TfmCheckPrice.Create(Application);
 fmProgress:=TfmProgress.Create(Application);
 try
 {fmCheckPrice.cbPrice0.Checked:=True;
 fmCheckPrice.cbPrice0.Enabled:=False;
 fmCheckPrice.cbPrice1.Checked:=True;
 fmCheckPrice.cbPrice1.Enabled:=False;
 fmCheckPrice.cbPrice2.Checked:=True;
 fmCheckPrice.cbPrice2.Enabled:=False;
 fmCheckPrice.cbPrice3.Checked:=True;
 fmCheckPrice.cbPrice3.Enabled:=False;
 fmCheckPrice.cbPrice4.Checked:=True;
 fmCheckPrice.cbPrice4.Enabled:=False;
 fmCheckPrice.cbPrice5.Checked:=True;
 fmCheckPrice.cbPrice5.Enabled:=False;
 fmCheckPrice.cbPrice6.Checked:=True;
 fmCheckPrice.cbPrice6.Enabled:=False;
 fmCheckPrice.cbPrice7.Checked:=True;
 fmCheckPrice.cbPrice7.Enabled:=False;
 fmCheckPrice.cbPrice8.Checked:=True;
 fmCheckPrice.cbPrice8.Enabled:=False;}
 for i:=0 to fmCheckPrice.CheckListBox1.Items.Count-1 do
  begin
   if Integer(fmCheckPrice.CheckListBox1.Items.Objects[i]) in [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] then
    fmCheckPrice.CheckListBox1.Checked[i]:=True;
  end;
 fmCheckPrice.CheckListBox1.Enabled:=False;
 fmCheckPrice.cbPriceForPost.Enabled:=False;

 fmCheckPrice.cbForManager.Enabled:=False;
 fmCheckPrice.cbBarCode.Enabled:=False;
 fmCheckPrice.cbWithOst.Enabled:=False;
 fmCheckPrice.cbHeader.Enabled:=False;


 fmCheckPrice.RadioGroup1.ItemIndex:=1;
 fmCheckPrice.RadioGroup1.Enabled:=False;
 if fmCheckPrice.ShowModal=mrOK then
  begin
   if fmCheckPrice.NotBuy.Checked = false Then
     fmNewPrice.quOstatok2.MacroByName('_NotBuy').AsString:=' Tovar.NotBuy=0'
   else
     fmNewPrice.quOstatok2.MacroByName('_NotBuy').AsString:=' Tovar.NotBuy in (1,0)';

   if fmCheckPrice.cbOldPoz.Checked = false Then
     fmNewPrice.quOstatok2.MacroByName('_WithOldTovar').AsString:=' Tovar.OldPoz=0'
   else
     fmNewPrice.quOstatok2.MacroByName('_WithOldTovar').AsString:=' Tovar.OldPoz in (1,0)';




   Screen.Cursor:=crHourGlass;
   V:=CreateOleObject('Excel.Application');
   V.Visible:=False;
   V.Workbooks.Add;
   V.ActiveSheet.Columns[1].ColumnWidth := 31.29;
   V.ActiveSheet.Columns[2].ColumnWidth := 15.57;
   V.ActiveSheet.Columns[4].ColumnWidth := 16.29;
   V.ActiveSheet.Columns[5].ColumnWidth := 20.14;
   V.ActiveSheet.Columns[10].ColumnWidth := 11.43;
   V.ActiveSheet.Columns[11].ColumnWidth := 24.14;
   V.ActiveSheet.Columns[14].ColumnWidth := 18.86;
   V.ActiveSheet.Columns[15].ColumnWidth := 11.14;

   V.Range[V.Cells[1,16],V.Cells[1,19]].ColumnWidth:=0;


   with fmNewPrice do
    begin
     if fmCheckPrice.WhereStrCompany<>'' then
      quOstatok2.MacroByName('_whereCompany').AsString:='Company.CompanyNo in '+fmCheckPrice.WhereStrCompany;
     if fmCheckPrice.WhereStrVid<>'' then
      quOstatok2.MacroByName('_whereVid').AsString:='VidTov.VidNo in '+fmCheckPrice.WhereStrVid;
     quOstatok2.Prepare;
     quOstatok2.Open;
     quOstatok2.Filtered:=fmCheckPrice.cbOnlyWithOst.Checked;
     //
     V.Cells[1,1].Value:='Наименование';
     V.Cells[1,2].Value:='Штрих-код';
     V.Cells[1,3].Value:='Код';
     V.Cells[1,4].Value:='Вид';
     V.Cells[1,5].Value:='Производитель';
     V.Cells[1,6].Value:='В уп-ке';
     V.Cells[1,7].Value:='Вх.цена';
     V.Cells[1,8].Value:='Срок хран-я';
     V.Cells[1,9].Value:='Кол-во';
     V.Cells[1,10].Value:='Код УКТЗЭД';
     V.Cells[1,11].Value:='Полное наименование';
     V.Cells[1,12].Value:='Объем';
     V.Cells[1,13].Value:='Вес';
     V.Cells[1,14].Value:='Сертификат';
     V.Cells[1,15].Value:='Дата сертификата';


     V.Cells[1,20].Value:=GetColnPriceName(0);
     V.Cells[1,21].Value:=GetColnPriceName(1);
     V.Cells[1,22].Value:=GetColnPriceName(2);
     V.Cells[1,23].Value:=GetColnPriceName(3);
     V.Cells[1,24].Value:=GetColnPriceName(4);
     V.Cells[1,25].Value:=GetColnPriceName(5);
     V.Cells[1,26].Value:=GetColnPriceName(6);
     V.Cells[1,27].Value:=GetColnPriceName(7);
     V.Cells[1,28].Value:=GetColnPriceName(8);
     V.Cells[1,29].Value:=GetColnPriceName(9);
     V.Cells[1,30].Value:=GetColnPriceName(10);
     V.Cells[1,31].Value:=GetColnPriceName(11);
     V.Cells[1,32].Value:=GetColnPriceName(12);
     V.Cells[1,33].Value:=GetColnPriceName(13);
     V.Cells[1,34].Value:=GetColnPriceName(14);
     V.Cells[1,35].Value:=GetColnPriceName(15);
     V.Cells[1,36].Value:=GetColnPriceName(16);

     V.Range[V.Cells[1,1],V.Cells[1,17]].RowHeight:=36;
//     V.Range[V.Cells[1,18],V.Cells[1,18]].RowHeight:=70;
//     V.Range[V.Cells[1,19],V.Cells[1,26]].RowHeight:=36;

     V.Range[V.Cells[1,1],V.Cells[1,36]].HorizontalAlignment:=$FFFFEFF4;//xlCenter;
     V.Range[V.Cells[1,1],V.Cells[1,36]].VerticalAlignment:=$FFFFEFF4;//xlCenter;
     V.Range[V.Cells[1,1],V.Cells[1,36]].Font.Bold:=True;
     V.Range[V.Cells[1,1],V.Cells[1,36]].Borders.LineStyle :=$FFFFEFE9;

     i:=2;
     PrevCompany:='@@@';
     fmProgress.Show;
     fmProgress.Refresh;
     m:=1;
     fmProgress.ProgressBar1.Max:=quOstatok2.RecordCount;
     while not quOstatok2.Eof do
      begin
       fmProgress.ProgressBar1.Position:=m;
        begin
         V.Cells[i,1].Value:=quOstatok2NameTovar.AsString;
         V.Cells[i,2].Value:= ''''+quOstatok2BarCode.AsString;
         V.Cells[i,3].Value:=quOstatok2TovarNo.AsInteger;
         V.Cells[i,4].Value:=quOstatok2VidName.AsString;
         V.Cells[i,5].Value:=quOstatok2CompanyName.AsString;
         V.Cells[i,6].Value:=quOstatok2KolPerPak.AsFloat;
         V.Cells[i,7].Value:=quOstatok2LastPriceIn.AsFloat;
         V.Cells[i,8].Value:=quOstatok2TimeLife.AsInteger;
         V.Cells[i,9].Value:=quOstatok2Kol.AsFloat;
         V.Cells[i,10].Value:=quOstatok2CodeUKT.AsString;

         V.Cells[i,11].Value:=quOstatok2NameTovarFull.AsString;
         V.Cells[i,12].Value:=quOstatok2Volume.AsFloat;
         V.Cells[i,13].Value:=quOstatok2Weight.AsFloat;
         V.Cells[i,14].Value:=quOstatok2Sertificat.AsString;
         V.Cells[i,15].Value:=quOstatok2DateSertificat.AsString;

         V.Cells[i,20].Value:=quOstatok2Price0.AsFloat;
         V.Cells[i,21].Value:=quOstatok2Price1.AsFloat;
         V.Cells[i,22].Value:=quOstatok2Price2.AsFloat;
         V.Cells[i,23].Value:=quOstatok2Price3.AsFloat;
         V.Cells[i,24].Value:=quOstatok2Price4.AsFloat;
         V.Cells[i,25].Value:=quOstatok2Price5.AsFloat;
         V.Cells[i,26].Value:=quOstatok2Price6.AsFloat;
         V.Cells[i,27].Value:=quOstatok2Price7.AsFloat;
         V.Cells[i,28].Value:=quOstatok2Price8.AsFloat;
         V.Cells[i,29].Value:=quOstatok2Price9.AsFloat;
         V.Cells[i,30].Value:=quOstatok2Price10.AsFloat;
         V.Cells[i,31].Value:=quOstatok2Price11.AsFloat;
         V.Cells[i,32].Value:=quOstatok2Price12.AsFloat;
         V.Cells[i,33].Value:=quOstatok2Price13.AsFloat;
         V.Cells[i,34].Value:=quOstatok2Price14.AsFloat;
         V.Cells[i,35].Value:=quOstatok2Price15.AsFloat;
         V.Cells[i,36].Value:=quOstatok2Price16.AsFloat;

         //V.Cells[i,2].NumberFormat:= '#,##0.00';
         quOstatok2.Next;
        end;
       V.Range[V.Cells[i,1],V.Cells[i,36]].Borders.LineStyle :=$00000001;// $FFFFEFE9;
       Inc(i); Inc(m);
       Application.ProcessMessages;
       if fmProgress.Canceled then  break;
       //if i>100 then break;
      end;
    fmProgress.Close;
    V.Visible:=True;
   end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmProgress.Close;
 fmNewPrice.quOstatok2.Close;
 fmProgress.Free;
 fmCheckPrice.Free;
 fmNewPrice.Free;
 end;
end;

procedure TfmNewPrice.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Price1' then
  begin
   ParValue:='';
   dmDataModule.quColnPrice.Open;
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',1,[]) then
    ParValue:=dmDataModule.quColnPriceColnPriceName.AsString;
  end;

 if ParName='Price3' then
  begin
   ParValue:='';
   dmDataModule.quColnPrice.Open;
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',3,[]) then
    ParValue:=dmDataModule.quColnPriceColnPriceName.AsString;
  end;

 if ParName='Price4' then
  begin
   ParValue:='';
   dmDataModule.quColnPrice.Open;
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',4,[]) then
    ParValue:=dmDataModule.quColnPriceColnPriceName.AsString;
  end;

 if ParName='Price5' then
  begin
   ParValue:='';
   dmDataModule.quColnPrice.Open;
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',5,[]) then
    ParValue:=dmDataModule.quColnPriceColnPriceName.AsString;
  end;


end;

end.
