unit Ostatok;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons, Mask, CurrEdit,
  Db, DBTables, RxQuery, ToolEdit;

type
  TfmOstatok = class(TForm)
    paBottom: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    meKol: TCurrencyEdit;
    mePrice: TCurrencyEdit;
    quOstatok: TRxQuery;
    dsOstatok: TDataSource;
    quOstatokNameTovar: TStringField;
    quOstatokTovarNo: TSmallintField;
    quOstatokCompanyName: TStringField;
    quOstatokKol: TBCDField;
    quOstatokPrice0: TBCDField;
    quOstatokPrice1: TBCDField;
    quOstatokPrice2: TBCDField;
    quOstatokPrice3: TBCDField;
    quOstatokKolHold: TBCDField;
    quOstatokSurPrice0: TBCDField;
    quOstatokTip: TSmallintField;
    quOstatokPrice4: TBCDField;
    quOstatokPrice5: TBCDField;
    quOstatokSurPrice1: TBCDField;
    quOstatokSurPrice2: TBCDField;
    quOstatokSurPrice3: TBCDField;
    quOstatokSurPrice4: TBCDField;
    quOstatokSurPrice5: TBCDField;
    quOstatokSurPrice6: TBCDField;
    quOstatokPrice6: TBCDField;
    quTaraToTovar: TQuery;
    quTaraToTovarTaraExists: TBooleanField;
    spGetOstatokForRashod: TStoredProc;
    spGetOstatokForRashodSkladNo: TSmallintField;
    spGetOstatokForRashodKol: TBCDField;
    spGetPriceOutForPost: TStoredProc;
    spGetPriceOutForPostColnPrice: TSmallintField;
    quOstatokCompanyNo: TSmallintField;
    quOstatokIsTobaco: TBooleanField;
    quOstatokSpirt: TBooleanField;
    quOstatokPrice7: TBCDField;
    quOstatokPrice8: TBCDField;
    quOstatokSurPrice7: TBCDField;
    quOstatokSurPrice8: TBCDField;
    quOstatokKolHoldShop: TBCDField;
    quOstatokKolPerPak: TBCDField;
    spGetOstatokForRashodPartyNo: TStringField;
    quOstatokPartyNo: TStringField;
    spGetOstatokForRashodPriceIn: TBCDField;
    quOstatokAvgPriceIn: TBCDField;
    quOstatokLastPriceIn: TBCDField;
    quOstatokPrice9: TBCDField;
    quOstatokPrice10: TBCDField;
    quOstatokPrice11: TBCDField;
    quOstatokPrice12: TBCDField;
    quOstatokPrice13: TBCDField;
    quOstatokSurPrice9: TBCDField;
    quOstatokSurPrice10: TBCDField;
    quOstatokSurPrice11: TBCDField;
    quOstatokSurPrice12: TBCDField;
    quOstatokSurPrice13: TBCDField;
    quOstatokSeriesNumber: TStringField;
    quOstatokInventoryNumber: TStringField;
    spGetOstatokForRashodSurPriceIn: TBCDField;
    spGetOstatokForRashodSeriesNumber: TStringField;
    spGetOstatokForRashodInventoryNumber: TStringField;
    quOstatokNameTara: TStringField;
    quOstatokPrice14: TBCDField;
    quOstatokSurPrice14: TBCDField;
    quOstatokTipNDS: TSmallintField;
    quOstatokPrice15: TBCDField;
    quOstatokSurPrice15: TBCDField;
    quOstatokPrice16: TBCDField;
    quOstatokSurPrice16: TBCDField;
    quOstatokExpDate: TDateTimeField;
    quGetPriceForShop: TQuery;
    quGetPriceForShopColnPrice: TStringField;
    quGetPriceForShopColnPriceName: TStringField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure meKolEnter(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
      Field: TField; var Enabled: Boolean);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure FormCreate(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
  private
    { Private declarations }
    SearchString:string;
    vColnPrice,Buh,PostNo,ServiceNo, TipDoc:integer;
    PrevTovarNo:integer;
    SurPrice:double;
    Slavik:boolean;
  public
    { Public declarations }
  end;
type
  POstRet = ^TOstRet;
  TOstRet = record
   TovarNo   :Integer;
   PartyNo   :string;
   Kol       :Double;
   Price     :Double;
   AvgPriceIn:Double;
   BasePrice :double;
   SurPrice  :double; //реальная цена дешевой водки
   NameTovar :string;
   TaraExists:boolean;
   SkladNo   :SmallInt;
   ColnPrice :SmallInt;
   IsTobaco  :boolean;
   IsSpirt   :boolean;
   TovarTip  :SmallInt;
   SeriesNumber:string;
   InventoryNumber:string;
   TipNDS    :SmallInt;
//   TipNDSValue : Currency;
end;
var        
  fmOstatok : TfmOstatok;
  procedure GetOstatok(ColnPrice,ServiceNo,SkladNo,Buh,PostNo:integer;Slavik:boolean;TipDoc:integer;var ListTovar:TList);
implementation

uses data;

{$R *.DFM}
procedure GetOstatok(ColnPrice,ServiceNo,SkladNo,Buh,PostNo:integer;Slavik:boolean;TipDoc:integer;var ListTovar:TList);
var
 P:POstRet;
 ColnPriceText,ColnPriceName:string;
 i:integer;
begin
 //fmOstatok:=TfmOstatok.Create(Application);
 try
 fmOstatok.Buh:=Buh;
 fmOstatok.vColnPrice:=ColnPrice;
 fmOstatok.PostNo:=PostNo;
 fmOstatok.ServiceNo:=ServiceNo;
 fmOstatok.Slavik:=Slavik;
 fmOstatok.TipDoc:=TipDoc;
 if ServiceNo=4 then
  fmOstatok.quOstatok.MacroByName('Evans').AsString:='UPPER(SUBSTRING(CompanyName,1,5))=''ЭВАНС'' '
 else
  if ServiceNo=1 then
   fmOstatok.quOstatok.MacroByName('Evans').AsString:='Company.ToPrice=1'
  else
   fmOstatok.quOstatok.MacroByName('Evans').AsString:='0=0';

  {if fmOstatok.Buh in [1,2] then
  fmOstatok.quOstatok.MacroByName('Buh').AsString:='(1,2)'
 else
  if fmOstatok.Buh=3 then}
   fmOstatok.quOstatok.MacroByName('Buh').AsString:='(1,2,3)';

 fmOstatok.quOstatok.Prepare;
 fmOstatok.quOstatok.ParamByName('SkladNo').AsInteger:=SkladNo;
 fmOstatok.quOstatok.ParamByName('TipDoc').AsInteger:=TipDoc;
 fmOstatok.quOstatok.Open;
 fmOstatok.quOstatok.Locate('TovarNo',fmOstatok.PrevTovarNo,[]);
 {if (ServiceNo<>3) or (Slavik) then
  fmOstatok.mePrice.ReadOnly:=True
 else
  fmOstatok.mePrice.ReadOnly:=False;}

 fmOstatok.mePrice.ReadOnly:=True;
 fmOstatok.RxDBGrid1.Columns[3].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[4].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[5].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[6].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[7].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[10].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[11].Visible:=False;
 fmOstatok.RxDBGrid1.Columns[12].Visible:=False;
 if SkladNo=-1 then
  begin
   fmOstatok.RxDBGrid1.Columns[13].Visible:=False;//SeriesNumber
   fmOstatok.RxDBGrid1.Columns[14].Visible:=False;//InventoryNumber
   fmOstatok.RxDBGrid1.Columns[15].Visible:=False;//NameTara
   fmOstatok.RxDBGrid1.Columns[16].Visible:=False;//PartyNo
   fmOstatok.RxDBGrid1.Columns[17].Visible:=False;//Expdate
  end
 else
  begin
   fmOstatok.RxDBGrid1.Columns[13].Visible:=True;//SeriesNumber
   fmOstatok.RxDBGrid1.Columns[14].Visible:=True;//InventoryNumber
   fmOstatok.RxDBGrid1.Columns[15].Visible:=True;//NameTara
   fmOstatok.RxDBGrid1.Columns[16].Visible:=True;//PartyNo
   fmOstatok.RxDBGrid1.Columns[17].Visible:=True;//Expdate
  end;
 case ServiceNo of
  1:begin
     fmOstatok.RxDBGrid1.Columns[3].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[4].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[5].Visible:=True;
     fmOstatok.RxDBGrid1.Columns[7].Visible:=True;
    end;
  2:begin
     fmOstatok.quGetPriceForShop.Close;
     fmOstatok.quGetPriceForShop.Open;
     ColnPriceText:= fmOstatok.quGetPriceForShopColnPrice.AsString;
     ColnPriceName:= fmOstatok.quGetPriceForShopColnPriceName.AsString;
     for i:=0 to fmOstatok.RxDBGrid1.Columns.Count-1 do
      if (fmOstatok.RxDBGrid1.Columns[i].FieldName = ColnPriceText)  then
       begin
        fmOstatok.RxDBGrid1.Columns[i].Visible:=true;
        fmOstatok.RxDBGrid1.Columns[i].Title.Caption:= ColnPriceName;
       end
      else
       if Copy(fmOstatok.RxDBGrid1.Columns[i].FieldName,1,5)='Price' then
         fmOstatok.RxDBGrid1.Columns[i].Visible:=false;

   //  fmOstatok.RxDBGrid1.Columns[3].Visible:=True;
     fmOstatok.RxDBGrid1.Columns[7].Visible:=True;
   //  fmOstatok.RxDBGrid1.Columns[10].Visible:=False;
    end;
3,5,6:begin
     fmOstatok.RxDBGrid1.Columns[3].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[4].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[5].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[6].Visible:=True;
     fmOstatok.RxDBGrid1.Columns[7].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[11].Visible:=True;
 //    fmOstatok.RxDBGrid1.Columns[12].Visible:=True;
    end;
 end;

 if fmOstatok.ShowModal = mrOk then
  begin
   with fmOstatok do
    begin
     if SkladNo = -1 then
      begin
       fmOstatok.spGetOstatokForRashod.ParamByName('@TovarNo').AsSmallInt:=fmOstatok.quOstatokTovarNo.AsInteger;
       fmOstatok.spGetOstatokForRashod.ParamByName('@Kol').AsCurrency:=fmOstatok.meKol.Value;
       fmOstatok.spGetOstatokForRashod.ParamByName('@Buh').AsCurrency:=fmOstatok.Buh;
       fmOstatok.spGetOstatokForRashod.Open;
       quTaraToTovar.ParamByName('TovarNo').AsInteger:=fmOstatok.quOstatokTovarNo.AsInteger;
       quTaraToTovar.Open;
       while not spGetOstatokForRashod.Eof do
        begin
         New(P);
         P^.TovarNo:=fmOstatok.quOstatokTovarNo.AsInteger;
         P^.TipNDS:=fmOstatok.quOstatokTipNDS.AsInteger;
 //        P^.TipNDSValue:=fmOstatok.quOstatokTipNDSValue.AsCurrency;
         P^.PartyNo:=spGetOstatokForRashodPartyNo.AsString;
         P^.Kol:=spGetOstatokForRashodKol.AsCurrency;
         if ColnPrice=-1 then
          P^.Price:=spGetOstatokForRashodPriceIn.AsCurrency
         else
          P^.Price:=fmOstatok.mePrice.Value;
         P^.AvgPriceIn:=fmOstatok.spGetOstatokForRashodPriceIn.AsFloat;
         P^.BasePrice:=fmOstatok.quOstatokPrice1.AsFloat;
         P^.SurPrice:=fmOstatok.SurPrice;
         P^.NameTovar:=fmOstatok.quOstatokNameTovar.AsString;
         P^.TaraExists:=fmOstatok.quTaraToTovarTaraExists.AsBoolean;
         P^.SkladNo:=spGetOstatokForRashodSkladNo.AsInteger;
         P^.ColnPrice:=fmOstatok.vColnPrice;
         P^.IsSpirt:=fmOstatok.quOstatokSpirt.AsBoolean;
         P^.IsTobaco:=fmOstatok.quOstatokIsTobaco.AsBoolean;
         P^.TovarTip:=fmOstatok.quOstatokTip.AsInteger;
         P^.InventoryNumber:=fmOstatok.spGetOstatokForRashodInventoryNumber.AsString;
         P^.SeriesNumber:=fmOstatok.spGetOstatokForRashodSeriesNumber.AsString;
         ListTovar.Add(P);
         spGetOstatokForRashod.Next;
       end;
      end
    else
     begin
      New(P);
      P^.TovarNo:=fmOstatok.quOstatokTovarNo.AsInteger;
      P^.TipNDS:=fmOstatok.quOstatokTipNDS.AsInteger;
 //     P^.TipNDSValue:=fmOstatok.quOstatokTipNDSValue.AsCurrency;
      P^.PartyNo:=fmOstatok.quOstatokPartyNo.AsString;
      P^.Kol:=meKol.Value;
      P^.Price:=fmOstatok.mePrice.Value;
      P^.AvgPriceIn:=fmOstatok.quOstatokAvgPriceIn.AsFloat;
      P^.BasePrice:=fmOstatok.quOstatokPrice1.AsFloat;
      P^.SurPrice:=fmOstatok.SurPrice;
      P^.NameTovar:=fmOstatok.quOstatokNameTovar.AsString;
      P^.TaraExists:=fmOstatok.quTaraToTovarTaraExists.AsBoolean;
      P^.SkladNo:=SkladNo;
      P^.IsSpirt:=fmOstatok.quOstatokSpirt.AsBoolean;
      P^.IsTobaco:=fmOstatok.quOstatokIsTobaco.AsBoolean;
      P^.ColnPrice:=fmOstatok.vColnPrice;
      P^.TovarTip:=fmOstatok.quOstatokTip.AsInteger;
      P^.InventoryNumber:=fmOstatok.quOstatokInventoryNumber.AsString;
      P^.SeriesNumber:=fmOstatok.quOstatokSeriesNumber.AsString;
      ListTovar.Add(P);
     end;
   spGetOstatokForRashod.Close;
   fmOstatok.quTaraToTovar.Close;
   end
  end;
 finally
 fmOstatok.PrevTovarNo:=fmOstatok.quOstatokTovarNo.AsInteger;
 fmOstatok.quOstatok.Close;
 //fmOstatok.Free;
 end;
end;

procedure TfmOstatok.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             fmOstatok.ActiveControl:=meKol;
             fmOstatok.SearchString:='';
             Key:=0;
            end;
  VK_DOWN,VK_UP:fmOstatok.SearchString:='';
 end;
end;

procedure TfmOstatok.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if ModalResult = mrOk then
  begin
   if  (fmOstatok.TipDoc <> 3) then // не для актов излишков
    if (meKol.Value > fmOstatok.quOstatokKol.AsCurrency) and (Application.MessageBox(PChar('Остаток меньше !'+#10+ 'Идем на красное ?'),
       'Расход',MB_YESNO)<>IDYES) then Action:=caNone;

   if mePrice.Value=0 then ShowMessage('Отпуск по нулевой цене!');

   if (meKol.Value > fmOstatok.quOstatokKol.AsCurrency-fmOstatok.quOstatokKolHold.AsCurrency) and
      (meKol.Value <= fmOstatok.quOstatokKol.AsCurrency) then
    if (Application.MessageBox(PChar(format('Зарезервировано %.0f - Остаток %0.f. Снимать с резерва ?',
      [fmOstatok.quOstatokKolHold.AsCurrency,fmOstatok.quOstatokKol.AsCurrency])),
      'Расход',MB_YESNO)=IDYES) then
     begin
     end
    else
      Action:=caNone;

   if (ServiceNo<>2) and (meKol.Value>fmOstatok.quOstatokKol.AsCurrency-quOstatokKolHoldShop.AsCurrency) then
    begin
     {if (Application.MessageBox(PChar(format('Резерв магазина %.0f - Остаток %0.f. Снимать с резерва ?',
       [fmOstatok.quOstatokKolHoldShop.AsCurrency,fmOstatok.quOstatokKol.AsCurrency])),
       'Расход',MB_YESNO)=IDYES) then
      else
       Action:=caNone;}
     ShowMessage(format('Резерв магазина %.0f - Остаток %0.f.',[fmOstatok.quOstatokKolHoldShop.AsCurrency,fmOstatok.quOstatokKol.AsCurrency]));
     Action:=caNone;
    end
  end;
end;

procedure TfmOstatok.FormShow(Sender: TObject);
begin
 fmOstatok.SearchString:='';
 fmOstatok.ActiveControl:=RxDbGrid1;
 meKol.Value:=0.00;
 mePrice.Value:=0.00;
end;

procedure TfmOstatok.meKolEnter(Sender: TObject);
begin
   if not(ServiceNo in [2,3]) or (Slavik)  then // (для опта , магазина, схема с галочками не работает)
    begin
     spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=fmOstatok.PostNo;
     spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=quOstatokCompanyNo.AsInteger;
     spGetPriceOutForPost.Open;
     if spGetPriceOutForPostColnPrice.AsInteger<>-1 then
      fmOstatok.vColnPrice:=spGetPriceOutForPostColnPrice.AsInteger;
     spGetPriceOutForPost.Close;
    end;
   case  fmOstatok.vColnPrice of
   -1:begin //по входным
       mePrice.Value:=fmOstatok.quOstatokLastPriceIn.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice0.AsFloat;
      end;
   -2:begin //по входным +2%
       mePrice.Value:=round((fmOstatok.quOstatokLastPriceIn.AsFloat*1.02)*100)/100;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice0.AsFloat;
      end;
    else
      begin
       mePrice.Value:=fmOstatok.quOstatok.FieldByName('Price'+IntToStr(vColnPrice)).AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatok.FieldByName('SurPrice'+IntToStr(vColnPrice)).AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatok.FieldByName('SurPrice'+IntToStr(vColnPrice)).AsFloat;
      end;{
    0:begin
       mePrice.Value:=fmOstatok.quOstatokPrice0.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice0.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice0.AsFloat;
      end;
    1:begin
       mePrice.Value:=fmOstatok.quOstatokPrice1.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice1.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice1.AsFloat;
      end;
    2:begin
       mePrice.Value:=fmOstatok.quOstatokPrice2.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice2.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice2.AsFloat;
      end;
    3:begin
       mePrice.Value:=fmOstatok.quOstatokPrice3.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice3.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice3.AsFloat;
      end;
    4:begin
       mePrice.Value:=fmOstatok.quOstatokPrice4.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice4.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice4.AsFloat;
      end;
    5:begin
       mePrice.Value:=fmOstatok.quOstatokPrice5.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice5.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice5.AsFloat;
      end;
    6:begin
       mePrice.Value:=fmOstatok.quOstatokPrice6.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice6.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice6.AsFloat;
      end;
    7:begin
       mePrice.Value:=fmOstatok.quOstatokPrice7.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice7.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice7.AsFloat;
      end;
    8:begin
       mePrice.Value:=fmOstatok.quOstatokPrice8.AsFloat;
       if (Buh=3) and (quOstatokTip.AsInteger=2) then //дешевая водка
        mePrice.Value:=fmOstatok.quOstatokSurPrice8.AsFloat;
       fmOstatok.SurPrice:=fmOstatok.quOstatokSurPrice8.AsFloat;
      end; }
   end;
end;

procedure TfmOstatok.bbOkClick(Sender: TObject);
begin
 fmOstatok.ModalResult:=mrOk;
 fmOstatok.Close;
 fmOstatok.ModalResult:=mrOk;
end;

procedure TfmOstatok.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quOstatok.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,AnsiUpperCase(SearchString),[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmOstatok.RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
  Field: TField; var Enabled: Boolean);
begin
 if ACol in [0,1,8] then
  Enabled:=True
 else
  Enabled:=False;
end;

procedure TfmOstatok.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=quOstatokTovarNo.AsInteger;
 quOstatok.Close;
 case ACol of
  0:quOstatok.MacroByName('_order').AsString:='Ostatok.TovarNo';
  1:quOstatok.MacroByName('_order').AsString:='Tovar.NameTovar';
  8:quOstatok.MacroByName('_order').AsString:='CompanyName,Tovar.NameTovar';
 end;
 quOstatok.Prepare;
 quOstatok.Open;
 quOstatok.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatok.FormCreate(Sender: TObject);
var
 i:integer;
begin
 RxDBGrid1.Col:=2;
 dmDataModule.quColnPrice.Open;
 for i:=0 to RxDBGrid1.Columns.Count-1 do
  begin
   if (AnsiUpperCase(Copy(RxDBGrid1.Columns[i].FieldName,1,5))='PRICE') and
      (RxDBGrid1.Columns[i].FieldName[6] in ['0'..'9'] )  then
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',RxDBGrid1.Columns[i].FieldName[6],[]) then
    RxDBGrid1.Columns[i].Title.Caption:=dmDataModule.quColnPriceColnPriceNameShort.AsString;
  end;
end;

procedure TfmOstatok.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) then
  begin
   if quOstatokTip.AsInteger=2 then
    AFont.Color:=clBlue;
   if quOstatokTip.AsInteger=3 then
    AFont.Color:=clRed;
   if quOstatokKol.AsCurrency<0 then
    begin
     AFont.Color:=clRed;
     AFont.Style:=AFont.Style+[fsBold];
    end;
  end;
end;

end.
