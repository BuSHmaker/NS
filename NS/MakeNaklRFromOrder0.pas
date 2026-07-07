unit MakeNaklRFromOrder0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables;

type
  TfmMakeNaklRFromOrder = class(TForm)
    quOrderM: TQuery;
    quOrderD: TQuery;
    quOrderMPostNo: TSmallintField;
    quOrderMAddressNo: TSmallintField;
    quOrderMServiceNo: TSmallintField;
    quOrderMBuh: TSmallintField;
    quOrderMSotrudNo: TSmallintField;
    quOrderMDateNakl: TDateTimeField;
    quRashod: TQuery;
    quOrderDRasNo: TSmallintField;
    quOrderDTovarNo: TSmallintField;
    quOrderDColnPrice: TBCDField;
    spGetOstatokForRashod: TStoredProc;
    spGetOstatokForRashodSkladNo: TSmallintField;
    spGetOstatokForRashodKol: TBCDField;
    quTovar: TQuery;
    spSetDiscountColnPrice: TStoredProc;
    quWork: TQuery;
    quOrderDKolToNakl: TBCDField;
    quOrderDKolToNaklB: TBCDField;
    quOrderMDiscountCardNo: TStringField;
    quOrderMTipTaraW: TSmallintField;
    quOrderDSurPrice: TBCDField;
    quOrderDTovarTip: TSmallintField;
    quOrderMSummaBonus: TBCDField;
    quOrderMFromKPK: TBooleanField;
    spGetOstatokForRashodPartyNo: TStringField;
    spGetOstatokForRashodPriceIn: TBCDField;
    spSelectNaklTaraFromOrder: TStoredProc;
    spSelectNaklTaraFromOrderTaraNo: TSmallintField;
    spSelectNaklTaraFromOrderKolPerPak: TBCDField;
    spSelectNaklTaraFromOrderNameTara: TStringField;
    spSelectNaklTaraFromOrderCountKol: TBCDField;
    spSelectNaklTaraFromOrderKolPak: TBCDField;
    spMakeNaklTaraFromOrder: TStoredProc;
    SmallintField1: TSmallintField;
    BCDField1: TBCDField;
    StringField1: TStringField;
    BCDField2: TBCDField;
    BCDField3:  TBCDField;
    quExistsPakTaraInNaklR: TQuery;
    quExistsPakTaraInNaklRC: TIntegerField;
    quExistsPakTaraInOtherNaklR: TQuery;
    quExistsPakTaraInOtherNaklRC: TIntegerField;
    quOrderMDateOpl1: TDateTimeField;
    quOrderMDateOpl2: TDateTimeField;
    spGetOstatokForRashodSurPriceIn: TBCDField;
    quExistsOrder: TQuery;
    quExistsOrderExistsW: TIntegerField;
    quExistsOrderExistsB: TIntegerField;
    quOrderDPriceOut: TBCDField;
    quOrderMTipNo: TSmallintField;
  private
    { Private declarations }

  public
     procedure MakeNaklRTara(NewNakl1No,NewNakl2No, TipDoc: integer);
     procedure MakeNaklRTaraWithCheck(NewNakl1No,NewNakl2No,TipDoc: integer;AutoAddTara:boolean);
     function ExistsNaklTara(NaklNo:integer):Boolean;
     function ExistsPakTaraInNakl(NewNakl1No,NewNakl2No: integer):boolean;
    { Public declarations }
  end;

var
  fmMakeNaklRFromOrder: TfmMakeNaklRFromOrder;
  function MakeNaklRFromOrder(NaklNo:integer; AutoAddTara:boolean) : Boolean;
  procedure MakeNaklTaraFromNaklR(NaklNo:integer);
  function  CheckExistsPakTaraInNakl(NaklNo:integer):Boolean;
  function  CheckExistsNaklTara(NaklNo:integer):Boolean;

implementation

uses RashodTov, data;

{$R *.DFM}
function MakeNaklRFromOrder(NaklNo:integer; AutoAddTara:boolean) : Boolean;
var
 RasNo:integer;
 OrderIsEmpty, CreateNaklR1, CreateNaklR2 :boolean;
 Kol:Currency;
 NewNakl1No,NewNakl2No: integer;
begin
 fmMakeNaklRFromOrder:=TfmMakeNaklRFromOrder.Create(Application);
 fmRashodTov:=TfmRashodTov.Create(Application);
 CreateNaklR1 := False;
 CreateNaklR2 := False;
 try
 with fmMakeNaklRFromOrder do
  begin
   quExistsOrder.Close;
   quExistsOrder.ParamByName('NaklNo').AsInteger := NaklNo;
   quExistsOrder.Open;
   if (quExistsOrderExistsW.AsInteger = 1) or (quExistsOrderExistsB.AsInteger = 1) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('update OrderM SET Closed=1 WHERE NaklNo=:NaklNo');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ExecSQL;
    end;
   if (quExistsOrderExistsW.AsInteger = 1) then
    begin
           fmRashodTov.quNaklR.Open;
           fmRashodTov.quNaklR.Append;
           CreateNaklR1 := True;
           quOrderM.Close;
           quOrderM.ParamByName('NaklNo').AsInteger:=NaklNo;
           quOrderM.Open;

           quOrderD.Close;
           quOrderD.ParamByName('NaklNo').AsInteger:=NaklNo;
           quOrderD.Open;
           fmRashodTov.quNaklRBuh.AsInteger:=quOrderMBuh.AsInteger;
           fmRashodTov.quNaklRPostNo.AsInteger:=quOrderMPostNo.AsInteger;
           fmRashodTov.quNaklRPostNoFirst.AsInteger:=quOrderMPostNo.AsInteger;
           fmRashodTov.quNaklRFromKPK.AsBoolean := quOrderMFromKPK.AsBoolean;
           fmRashodTov.quNaklRAddressNo.AsInteger:=quOrderMAddressNo.AsInteger;
           fmRashodTov.quNaklRDateNakl.AsDateTime:=quOrderMDateNakl.AsDateTime;
        // if not quOrderMDateOpl1.IsNull then
        // fmRashodTov.quNaklRDateOpl.AsDateTime:=quOrderMDateOpl1.AsDateTime;
           fmRashodTov.quNaklRServiceNo.AsInteger:=quOrderMServiceNo.AsInteger;
           if quOrderMServiceNo.AsInteger = 5 then fmRashodTov.quNaklRVidNaklNo.AsInteger:=4;
           fmRashodTov.quNaklRDiscountCardNo.AsString:=quOrderMDiscountCardNo.AsString;
        // fmRashodTov.quMaxNom.ParamByName('Buh').AsInteger:=quOrderMBuh.AsInteger;
        // fmRashodTov.quMaxNom.Open;
           fmRashodTov.quNaklRNom.AsInteger:=GetNomNaklR(quOrderMBuh.AsInteger);
        // fmRashodTov.quMaxNom.Close;
           fmRashodTov.quNaklRSotrudNo.AsInteger:=quOrderMSotrudNo.AsInteger;
           fmRashodTov.quNaklRBuh.AsInteger:=quOrderMBuh.AsInteger;
           fmRashodTov.quNaklROrderNo.AsInteger:=NaklNo;
           fmRashodTov.quNaklRDefaultTipTara.AsInteger:=quOrderMTipTaraW.AsInteger;
           fmRashodTov.quNaklRAsk.AsBoolean:=True;
           fmRashodTov.quNaklR.Post;
           NewNakl1No := fmRashodTov.quNaklRNaklNo.AsInteger;
           RasNo:=1; OrderIsEmpty:=True;
           quOrderD.First;
           while not quOrderD.Eof do
            begin
             quTovar.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
             quTovar.Open;
             Kol:=quOrderDKolToNakl.AsCurrency;
             if quOrderMServiceNo.AsInteger<>2 then //проверка на резерв магазина
              begin
               quWork.Close;
               quWork.SQL.Clear;
               quWork.SQL.Add('select SUM(Kol) Kol '+
                              'from Ostatok,Sklads '+
                              'where Ostatok.TovarNo=:TovarNo and '+
                              '      Ostatok.SkladNo=Sklads.SkladNo and '+
                              '      Sklads.Priority>0 ');
               quWork.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
               quWork.Open;
               if (quWork.FieldByName('Kol').AsCurrency-Kol)<quTovar.FieldByName('KolHoldShop').AsCurrency then
                begin
                 Kol:=quWork.FieldByName('Kol').AsCurrency-quTovar.FieldByName('KolHoldShop').AsCurrency;
                 if Kol < 0 then Kol:=0;
                end;
               quWork.Close;
              end;
             spGetOstatokForRashod.Close;
             spGetOstatokForRashod.ParamByName('@TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
             spGetOstatokForRashod.ParamByName('@Kol').AsCurrency:=Kol;
             spGetOstatokForRashod.ParamByName('@Buh').AsInteger:=quOrderMBuh.AsInteger;
             spGetOstatokForRashod.Open;
             while not spGetOstatokForRashod.Eof do
              begin
               quRashod.ParamByName('NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
               quRashod.ParamByName('RasNo').AsInteger:=RasNo;
               quRashod.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
               quRashod.ParamByName('ColnPrice').AsInteger:=quOrderDColnPrice.AsInteger;
               quRashod.ParamByName('Kol').AsCurrency:=spGetOstatokForRashodKol.AsCurrency;
               quRashod.ParamByName('SkladNo').AsInteger:=spGetOstatokForRashodSkladNo.AsInteger;
               quRashod.ParamByName('BasePrice').AsCurrency:=quTovar.FieldByName('Price1').AsCurrency;
               quRashod.ParamByName('PriceIn').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
               quRashod.ParamByName('TovarTip').AsSmallInt:=quOrderDTovarTip.AsInteger;
               quRashod.ParamByName('TipNDS').AsInteger:=quTovar.FieldByName('TipNDS').AsInteger;

               quRashod.ParamByName('PartyNo').AsString:=spGetOstatokForRashodPartyNo.AsString;
               if quOrderDColnPrice.AsInteger=-1 then //вх. цена
                begin
                 quRashod.ParamByName('PriceOut').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
                 quRashod.ParamByName('PriceOutFirst').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
                 quRashod.ParamByName('SurPrice').AsCurrency:=spGetOstatokForRashodSurPriceIn.AsCurrency;
                end
               else
                begin
                 quRashod.ParamByName('PriceOut').AsCurrency:=     quTovar.FieldByName('Price'+quOrderDColnPrice.AsString).AsCurrency;
                 quRashod.ParamByName('PriceOutFirst').AsCurrency:=quTovar.FieldByName('Price'+quOrderDColnPrice.AsString).AsCurrency;
                 quRashod.ParamByName('SurPrice').AsCurrency:=     quTovar.FieldByName('SurPrice'+quOrderDColnPrice.AsString).AsCurrency;
                end;

               if quOrderMTipNo.AsInteger = 8 then // заказ для интернет магазина
                begin
                 quRashod.ParamByName('TovarTip').AsSmallInt:= 1;
                 quRashod.ParamByName('PriceOut').AsCurrency:= quOrderDPriceOut.AsCurrency;
                 quRashod.ParamByName('PriceOutFirst').AsCurrency:=quOrderDPriceOut.AsCurrency;
                 quRashod.ParamByName('SurPrice').AsCurrency:=0;
                end;

               if spGetOstatokForRashodKol.AsCurrency>0 then
                begin
                 quRashod.ExecSQL;
                 OrderIsEmpty:=False;
                end;
               Inc(RasNo);
               spGetOstatokForRashod.Next;
              end;
             spGetOstatokForRashod.Close;
             quTovar.Close;
             quOrderD.Next;
            end;
           if quOrderMServiceNo.AsInteger=2 then //магазин
            begin
             spSetDiscountColnPrice.ParamByName('@NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
             spSetDiscountColnPrice.ExecProc;
            end;
           if quOrderMSummaBonus.AsCurrency>0 then
            begin
             fmRashodTov.spCountSurprice.ParamByName('@NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
             fmRashodTov.spCountSurprice.ExecProc;
            end;
           //Установка отсрочки после того как заполнен Rashod
             with fmRashodTov do
              begin
               quNaklR.Edit;
                if not quOrderMDateOpl1.IsNull then
                    begin
                      quNaklRDateOpl.AsDateTime:=quOrderMDateOpl1.AsDateTime;
                       if ((quOrderMDateOpl1.AsDateTime < quNaklRDateNakl.AsDateTime) or
                       (quOrderMDateOpl1.AsDateTime > (quNaklRDateNakl.AsDateTime+DelayDay)))
                       then quNaklRDateOpl.AsDateTime:= quNaklRDateNakl.AsDateTime+DelayDay;
                    end
                    else quNaklRDateOpl.AsDateTime:= quNaklRDateNakl.AsDateTime+DelayDay;
               quNaklR.Post;
              end;
           if OrderIsEmpty then
             begin
               fmRashodTov.quNaklR.Delete;
               NewNakl1No := 0;
               CreateNaklR1 := False;
             end;
    end;
   ///////////////////////////

   if (quExistsOrderExistsB.AsInteger = 1) then
    begin
       if not fmRashodTov.quNaklR.Active then fmRashodTov.quNaklR.Open;
       fmRashodTov.quNaklR.Append;
       CreateNaklR2 := True;
       if not quOrderM.Active then
          begin
           quOrderM.Close;
           quOrderM.ParamByName('NaklNo').AsInteger:=NaklNo;
           quOrderM.Open;
          end;
       if not quOrderD.Active then
          begin
           quOrderD.Close;
           quOrderD.ParamByName('NaklNo').AsInteger:=NaklNo;
           quOrderD.Open;
          end;

       quOrderD.First;

       fmRashodTov.quNaklRBuh.AsInteger:=3;//quOrderMBuh.AsInteger;
       fmRashodTov.quNaklRPostNo.AsInteger:=quOrderMPostNo.AsInteger;
       fmRashodTov.quNaklRPostNoFirst.AsInteger:=quOrderMPostNo.AsInteger;
       fmRashodTov.quNaklRFromKPK.AsBoolean := quOrderMFromKPK.AsBoolean;
       fmRashodTov.quNaklRAddressNo.AsInteger:=quOrderMAddressNo.AsInteger;
       fmRashodTov.quNaklRDateNakl.AsDateTime:=quOrderMDateNakl.AsDateTime;
      //   if not quOrderMDateOpl2.IsNull then
      //     fmRashodTov.quNaklRDateOpl.AsDateTime:=quOrderMDateOpl2.AsDateTime;
       fmRashodTov.quNaklRServiceNo.AsInteger:=quOrderMServiceNo.AsInteger;
       if quOrderMServiceNo.AsInteger = 5 then fmRashodTov.quNaklRVidNaklNo.AsInteger:=4;
       fmRashodTov.quNaklRDiscountCardNo.AsString:=quOrderMDiscountCardNo.AsString;
      //   fmRashodTov.quMaxNom.ParamByName('Buh').AsInteger:=3; //quOrderMBuh.AsInteger;
      //   fmRashodTov.quMaxNom.Open;
       fmRashodTov.quNaklRNom.AsInteger:= data.GetNomNaklR(3);
      ;
      //  fmRashodTov.quMaxNom.Close;
       fmRashodTov.quNaklROrderNo.AsInteger:=NaklNo;
       fmRashodTov.quNaklRSotrudNo.AsInteger:=quOrderMSotrudNo.AsInteger;
       fmRashodTov.quNaklRDefaultTipTara.AsInteger:=3;
       fmRashodTov.quNaklRAsk.AsBoolean:=True;
       fmRashodTov.quNaklR.Post;
       RasNo:=1; OrderIsEmpty:=True;
       NewNakl2No := fmRashodTov.quNaklRNaklNo.AsInteger;

       while not quOrderD.Eof do
        begin
         quTovar.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
         quTovar.Open;
         Kol:=quOrderDKolToNaklB.AsCurrency;

         if quOrderMServiceNo.AsInteger<>2 then //проверка на резерв магазина
          begin
           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('select SUM(Kol) Kol '+
                          'from Ostatok,Sklads '+
                          'where Ostatok.TovarNo=:TovarNo and '+
                          '      Ostatok.SkladNo=Sklads.SkladNo and '+
                          '      Sklads.Priority > 0 ');
           quWork.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
           quWork.Open;
           if (quWork.FieldByName('Kol').AsCurrency-Kol)<quTovar.FieldByName('KolHoldShop').AsCurrency then
            begin
             Kol:=quWork.FieldByName('Kol').AsCurrency-quTovar.FieldByName('KolHoldShop').AsCurrency;
             if Kol<0 then Kol:=0;
            end;
           quWork.Close;
          end;

         spGetOstatokForRashod.ParamByName('@TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
         spGetOstatokForRashod.ParamByName('@Kol').AsCurrency:=Kol;
         spGetOstatokForRashod.ParamByName('@Buh').AsInteger:=3;
         spGetOstatokForRashod.Open;
         while not spGetOstatokForRashod.Eof do
          begin
           quRashod.ParamByName('NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
           quRashod.ParamByName('RasNo').AsInteger:=RasNo;
           quRashod.ParamByName('TovarNo').AsInteger:=quOrderDTovarNo.AsInteger;
           quRashod.ParamByName('ColnPrice').AsInteger:=quOrderDColnPrice.AsInteger;
           quRashod.ParamByName('Kol').AsCurrency:=spGetOstatokForRashodKol.AsCurrency;
           quRashod.ParamByName('SkladNo').AsInteger:=spGetOstatokForRashodSkladNo.AsInteger;
           quRashod.ParamByName('BasePrice').AsCurrency:=quTovar.FieldByName('Price1').AsCurrency;
           quRashod.ParamByName('PriceIn').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
           quRashod.ParamByName('TovarTip').AsSmallInt:=quOrderDTovarTip.AsInteger;
           quRashod.ParamByName('PartyNo').AsString:=spGetOstatokForRashodPartyNo.AsString;
           quRashod.ParamByName('TipNDS').AsInteger:=quTovar.FieldByName('TipNDS').AsInteger;

           if quOrderDColnPrice.AsInteger=-1 then //вх. цена
            begin
             quRashod.ParamByName('PriceOut').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
             quRashod.ParamByName('PriceOutFirst').AsCurrency:=spGetOstatokForRashodPriceIn.AsCurrency;
             quRashod.ParamByName('SurPrice').AsCurrency:=spGetOstatokForRashodSurPriceIn.AsCurrency;
            end
           else
            begin
             quRashod.ParamByName('PriceOut').AsCurrency:=quTovar.FieldByName('Price'+quOrderDColnPrice.AsString).AsCurrency;
             if (quOrderDTovarTip.AsInteger=2) then //дешевая водка
              quRashod.ParamByName('PriceOut').AsCurrency:=quTovar.FieldByName('SurPrice'+quOrderDColnPrice.AsString).AsCurrency;

             quRashod.ParamByName('PriceOutFirst').AsCurrency:=quTovar.FieldByName('Price'+quOrderDColnPrice.AsString).AsCurrency;
             quRashod.ParamByName('SurPrice').AsCurrency:=quTovar.FieldByName('SurPrice'+quOrderDColnPrice.AsString).AsCurrency;
            end;

           if quOrderMTipNo.AsInteger = 8 then // заказ для интернет магазина
            begin
             quRashod.ParamByName('TovarTip').AsSmallInt:= 1;
             quRashod.ParamByName('PriceOut').AsCurrency:= quOrderDPriceOut.AsCurrency;
             quRashod.ParamByName('PriceOutFirst').AsCurrency:=quOrderDPriceOut.AsCurrency;
             quRashod.ParamByName('SurPrice').AsCurrency:=0;
            end;

           if spGetOstatokForRashodKol.AsCurrency>0 then
            begin
             quRashod.ExecSQL;
             OrderIsEmpty:=False;
            end;
           Inc(RasNo);
           spGetOstatokForRashod.Next;
          end;
         spGetOstatokForRashod.Close;
         quTovar.Close;
         quOrderD.Next;
        end;
       if quOrderMServiceNo.AsInteger=2 then //магазин
        begin
         spSetDiscountColnPrice.ParamByName('@NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
         spSetDiscountColnPrice.ExecProc;
        end;
       //Установка отсрочки после того как заполнен Rashod
         with fmRashodTov  do
          begin
           quNaklR.Edit;
           if not quOrderMDateOpl2.IsNull then
             begin
              quNaklRDateOpl.AsDateTime:=quOrderMDateOpl2.AsDateTime;
              if ((quOrderMDateOpl2.AsDateTime < quNaklRDateNakl.AsDateTime) or
                 (quOrderMDateOpl2.AsDateTime > (quNaklRDateNakl.AsDateTime+DelayDay)))
                  then quNaklRDateOpl.AsDateTime:= quNaklRDateNakl.AsDateTime+DelayDay;
             end
             else  quNaklRDateOpl.AsDateTime:= quNaklRDateNakl.AsDateTime+DelayDay;
           quNaklR.Post;
          end;
       if OrderIsEmpty then
        begin
          fmRashodTov.quNaklR.Delete;
          NewNakl2No := 0;
          CreateNaklR2 := False;
       end;
    end;
   if (quExistsOrderExistsW.AsInteger = 1) or (quExistsOrderExistsB.AsInteger = 1) then
     if AutoTara then MakeNaklRTaraWithCheck(NewNakl1No, NewNakl2No, 1, AutoAddTara);
  end;
 finally
 fmMakeNaklRFromOrder.quExistsOrder.Close;
 fmMakeNaklRFromOrder.quOrderD.Close;
 fmMakeNaklRFromOrder.quOrderM.Close;
 Result := CreateNaklR1 OR CreateNaklR2;
 fmRashodTov.Free;
 fmMakeNaklRFromOrder.Free;
 end;

end;

{ TfmMakeNaklRFromOrder }


function TfmMakeNaklRFromOrder.ExistsNaklTara(NaklNo: integer): Boolean;
begin
  quExistsPakTaraInNaklR.Close;
  quExistsPakTaraInNaklR.ParamByName('NaklNo').AsInteger := NaklNo;
  quExistsPakTaraInNaklR.Open;
  if quExistsPakTaraInNaklRC.AsInteger > 0 then Result := True
     else
     begin
      quExistsPakTaraInOtherNaklR.Close;
      quExistsPakTaraInOtherNaklR.ParamByName('NaklNo').AsInteger := NaklNo;
      quExistsPakTaraInOtherNaklR.Open;
      if quExistsPakTaraInOtherNaklRC.AsInteger = 0 then Result := False else Result := True;
      quExistsPakTaraInOtherNaklR.Close;
     end;
  quExistsPakTaraInNaklR.Close;
end;

function TfmMakeNaklRFromOrder.ExistsPakTaraInNakl(NewNakl1No,
  NewNakl2No: integer): boolean;
begin
  spSelectNaklTaraFromOrder.Close;
    spSelectNaklTaraFromOrder.Prepare;
    spSelectNaklTaraFromOrder.ParamByName('@Nakl1No').AsInteger := NewNakl1No;
    spSelectNaklTaraFromOrder.ParamByName('@Nakl2No').AsInteger := NewNakl2No;
  spSelectNaklTaraFromOrder.Open;
  if spSelectNaklTaraFromOrder.RecordCount = 0 then Result := False else Result := True;
  spSelectNaklTaraFromOrder.Close;
end;

procedure TfmMakeNaklRFromOrder.MakeNaklRTara(NewNakl1No,
  NewNakl2No, TipDoc: integer);
begin
  spMakeNaklTaraFromOrder.Close;
    spMakeNaklTaraFromOrder.ParamByName('@Nakl1No').AsInteger := NewNakl1No;
    spMakeNaklTaraFromOrder.ParamByName('@Nakl2No').AsInteger := NewNakl2No;
    spMakeNaklTaraFromOrder.ParamByName('@TipDoc').AsInteger := TipDoc;
    spMakeNaklTaraFromOrder.ParamByName('@UserNo').AsInteger := Data.UserNo;
  spMakeNaklTaraFromOrder.ExecProc;
end;

procedure TfmMakeNaklRFromOrder.MakeNaklRTaraWithCheck(NewNakl1No,NewNakl2No,TipDoc : integer;AutoAddTara:boolean); // TipDoc: 1 - ордер, 2 - расходная накладная
begin
  if NewNakl1No = 0 Then NewNakl1No := NewNakl2No;
  if NewNakl2No = 0 Then NewNakl2No := NewNakl1No;
  if (NewNakl1No <> 0) and (NewNakl2No <> 0) then
   if ExistsPakTaraInNakl(NewNakl1No,NewNakl2No) then begin
    if AutoAddTara then begin
      if not ExistsNaklTara(NewNakl1No) then  MakeNaklRTara(NewNakl1No,NewNakl2No,TipDoc);
      exit;
    end;

    if Application.MessageBox('Добавить тару в поставку?','Автосоздание',MB_YESNO or MB_DEFBUTTON1) = IDYES then
     begin
      if ExistsNaklTara(NewNakl1No) then Application.MessageBox('Уже есть накладная с тарой !','Автосоздание',MB_OK)
                                    else MakeNaklRTara(NewNakl1No,NewNakl2No,TipDoc);
     end;
   end;
end;

procedure MakeNaklTaraFromNaklR(NaklNo:integer);
begin
  fmMakeNaklRFromOrder:=TfmMakeNaklRFromOrder.Create(Application);
  try
    fmMakeNaklRFromOrder.MakeNaklRTaraWithCheck(NaklNo,NaklNo,2,false);
  finally
    fmMakeNaklRFromOrder.Free;
  end;
end;

function  CheckExistsPakTaraInNakl(NaklNo:integer):Boolean;
begin
  fmMakeNaklRFromOrder:=TfmMakeNaklRFromOrder.Create(Application);
  try
    Result := fmMakeNaklRFromOrder.ExistsPakTaraInNakl(NaklNo,NaklNo);
  finally
    fmMakeNaklRFromOrder.Free;
  end;
end;

function  CheckExistsNaklTara(NaklNo:integer):Boolean;
begin
  fmMakeNaklRFromOrder:=TfmMakeNaklRFromOrder.Create(Application);
  try
    Result := fmMakeNaklRFromOrder.ExistsNaklTara(NaklNo);
  finally
    fmMakeNaklRFromOrder.Free;
  end;
end;


end.
