unit PrintNaklP0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, frxClass, frxDBSet;

type
  TfmPrintNaklP = class(TForm)
    quNaklP: TQuery;
    quPrihod: TQuery;
    quNaklPNom: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSumma: TBCDField;
    quNaklPTipTara: TSmallintField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPSummaTara: TBCDField;
    quNaklPNameLong: TStringField;
    quNaklPDateContract: TDateTimeField;
    quNaklPNameContract: TStringField;
    quNaklPNomContract: TStringField;
    quNaklPContractNo: TSmallintField;
    quPrihodNameTovar: TStringField;
    quPrihodVidName: TStringField;
    quPrihodEdIzm: TStringField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodTip: TSmallintField;
    quPrihodPrihNo: TSmallintField;
    quPrihodSpirt: TSmallintField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    frxDBdsNaklP: TfrxDBDataset;
    frxDBdsPrihod: TfrxDBDataset;
    quWork: TQuery;
    quPrihodPriceWONDS: TFloatField;
    quPrihodSumWONDS: TFloatField;
    quPrihodNDS: TFloatField;
    quPrihodKolIn: TBCDField;
    quPrihod3: TQuery;
    frxDBDataset1: TfrxDBDataset;
    quPrihod3NameTovar: TStringField;
    quPrihod3VidName: TStringField;
    quPrihod3EdIzm: TStringField;
    quPrihod3Kol: TBCDField;
    quPrihod3KolIn: TBCDField;
    quPrihod3Price: TBCDField;
    quPrihod3Tip: TSmallintField;
    quPrihod3PrihNo: TSmallintField;
    quPrihod3Spirt: TSmallintField;
    quPrihod3InventoryNumber: TStringField;
    quPrihod3SeriesNumber: TStringField;
    frxReport1: TfrxReport;
    quPrihodTipNDSValue: TBCDField;
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure quPrihodCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    Dogovor : string;
    Count : double;
    SummaNDS, SummaWithOutNDS, SummaNakl, SummaTara:double;
    SpirtExists : Boolean;
    { Public declarations }
  end;

var
  fmPrintNaklP: TfmPrintNaklP;
  procedure PrintNaklP(NaklNo: integer);
  procedure PrintNaklPEquipment(NaklNo: integer);
implementation

uses GetSpravka3, data, Utils, Math;

{$R *.dfm}

procedure PrintNaklP(NaklNo: integer);
begin
 fmPrintNaklP := TfmPrintNaklP.Create(Application);
 fmGetSpravka3:= TfmGetSpravka3.Create(Application);

 try
   with fmPrintNaklP do
    begin
      quNaklP.ParamByName('NaklNo').AsInteger := NaklNo;
      quNaklP.Open;
      quPrihod.ParamByName('NaklNo').AsInteger := NaklNo;
      quPrihod.Open;
      Count := 0;
      SummaNakl:= quNaklPSumma.AsCurrency + quNaklPSummaTara.AsCurrency;
      SummaTara:= quNaklPSummaTara.AsCurrency;
      SummaWithOutNDS :=  0;
      SummaNDS := 0;
      SpirtExists := False;
      while not quPrihod.eof do
        begin
         if quPrihodTip.AsInteger<>2 then //SummaWithOutNDS := SummaWithOutNDS + quPrihodSumWONDS.AsFloat;
            SummaNDS := SummaNDS + quPrihodNDS.AsFloat;
         Count := Count + quPrihodKol.AsFloat;
         if quPrihodSpirt.AsInteger = 1 then SpirtExists := True;
         quPrihod.Next;
        end;
      SummaNDS := RoundTo(SummaNDS+0.00000001,-2);
      if (quNaklPTipTara.AsInteger=1) then
         SummaWithOutNDS := SummaNakl - SummaTara - SummaNDS
      else
         SummaWithOutNDS := SummaNakl - SummaNDS ;

      quPrihod.First;
      fmGetSpravka3.cbxDogovor.Items.Clear;
      if quNaklPVidNaklNo.AsInteger=2 then //возврат тары
      fmGetSpravka3.cbxDogovor.Items.Add('Возвратная тара ');
      if quNaklPContractNo.AsInteger<>0 then
       begin
        fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                  [quNaklPNameContract.AsString,
                                  quNaklPNomContract.AsString,
                                  quNaklPDateContract.AsString]));
       end
      else
      begin
       quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
       quPostContracts.Open;
       while not quPostContracts.Eof do
         begin
          fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                   [quPostContractsNameContract.AsString,
                                    quPostContractsNomContract.AsString,
                                    quPostContractsDateContract.AsString]));
          quPostContracts.Next;
         end;
          quPostContracts.Close;
      end;
      if fmGetSpravka3.cbxDogovor.Items.Count>0 then
         fmGetSpravka3.cbxDogovor.ItemIndex:=0;
      if fmGetSpravka3.ShowModal=mrOk
         then Dogovor := fmGetSpravka3.cbxDogovor.Text
         else Dogovor := '';

       frxReport1.LoadFromFile(PathFR3+'NaklP0.fr3');
       frxReport1.ShowReport;

    end;
  finally
   fmGetSpravka3.Free;
   fmPrintNaklP.Free;
  end;
end;
procedure TfmPrintNaklP.frxReport1GetValue(const VarName: String;
  var Value: Variant);
var  d:CURRENCY;
begin
 if VarName = 'Dogovor' then Value := Dogovor;
 if VarName = 'Firm' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quWork.Open;
   Value := quWork.FieldByName('NameLong').AsString;
   quWork.Close;
  end;
 if VarName = 'SummaNDS' then
  if (SummaNDS > 0) then
    Value:= SummaNDS{SummaNakl-SummaWithOutNDS-SummaTara;}
  else Value:= '';

 if VarName = 'SummaNakl' then
   Value:=SummaNakl;

 if VarName = 'SummaNaklWONDS' then
  if (SummaWithOutNDS > 0) then
   Value:=SummaWithOutNDS
  else Value:= '';




 if VarName = 'SumTara' then
   begin
      if (quNaklPTipTara.AsInteger=1) and (SummaTara>0) then
         Value := 'Тара ' + format('%.2f',[SummaTara])
         else Value := '';
   end;

 if VarName = 'SummaTara' then
   begin
      if (quNaklPTipTara.AsInteger=1) and (SummaTara > 0) then
         Value := format('%.2f',[SummaTara])
         else Value := '';
   end;

 if VarName = 'Akciz' then
   begin
     if SpirtExists then Value := 'Акцизний збір сплачено виробником'
                    else Value := '';
   end;
 if VarName = 'SumString' then
    Value := IntToStringUkr(Trunc(SummaNakl))+' грн. '+
             format('%.2d коп.',[Round(Frac(SummaNakl)*100)]);
 if VarName = 'CountString' then
  begin
   Value:='('+IntToStringUkr(Trunc(Count));
   d := Frac(Count);
   if d > 0 then Value:= Value+'+'+format('%.2f',[d])+')'
            else Value:= Value+')';
  end;
 if VarName = 'Count' then Value := Count;
end;

procedure TfmPrintNaklP.quPrihodCalcFields(DataSet: TDataSet);
begin
 if quPrihodTip.AsInteger <> 2 then
   begin
    quPrihodPriceWONDS.AsFloat := quPrihodPrice.AsFloat/(100+ quPrihodTipNDSValue.AsCurrency)*100  ;
    quPrihodSumWONDS.AsFloat   := quPrihodPrice.AsFloat/(100+ quPrihodTipNDSValue.AsCurrency)*100 * quPrihodKol.AsFloat;
    quPrihodNDS.AsFloat := (quPrihodPrice.AsFloat * quPrihodKol.AsFloat) * quPrihodTipNDSValue.AsCurrency / (100+quPrihodTipNDSValue.AsCurrency);
   end
   else
   begin
    quPrihodPriceWONDS.AsFloat := quPrihodPrice.AsFloat;
    quPrihodSumWONDS.AsFloat := quPrihodPrice.AsFloat * quPrihodKol.AsFloat;
    quPrihodNDS.AsFloat := 0;
   end
end;


procedure PrintNaklPEquipment(NaklNo: integer);
begin
 fmPrintNaklP := TfmPrintNaklP.Create(Application);
 fmGetSpravka3:= TfmGetSpravka3.Create(Application);

 try
   with fmPrintNaklP do
    begin
      quNaklP.ParamByName('NaklNo').AsInteger := NaklNo;
      quNaklP.Open;
      quPrihod3.ParamByName('NaklNo').AsInteger := NaklNo;
      quPrihod3.Open;
      Count := 0;
      SummaNakl:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
      SummaTara:=quNaklPSummaTara.AsFloat;
      SummaWithOutNDS :=  0;
      SummaNDS := 0;
      SpirtExists := False;
      while not quPrihod3.eof do
        begin
         Count := Count + quPrihod3Kol.AsFloat;
         if quPrihod3Spirt.AsInteger = 1 then SpirtExists := True;
         quPrihod3.Next;
        end;

      quPrihod3.First;
      fmGetSpravka3.cbxDogovor.Items.Clear;
      if quNaklPVidNaklNo.AsInteger=2 then //возврат тары
      fmGetSpravka3.cbxDogovor.Items.Add('Возвратная тара ');
      if quNaklPContractNo.AsInteger<>0 then
       begin
        fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                  [quNaklPNameContract.AsString,
                                  quNaklPNomContract.AsString,
                                  quNaklPDateContract.AsString]));
       end
      else
      begin
       quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
       quPostContracts.Open;
       while not quPostContracts.Eof do
         begin
          fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                   [quPostContractsNameContract.AsString,
                                    quPostContractsNomContract.AsString,
                                    quPostContractsDateContract.AsString]));
          quPostContracts.Next;
         end;
          quPostContracts.Close;
      end;
      if fmGetSpravka3.cbxDogovor.Items.Count>0 then
         fmGetSpravka3.cbxDogovor.ItemIndex:=0;
      if fmGetSpravka3.ShowModal=mrOk
         then Dogovor := fmGetSpravka3.cbxDogovor.Text
         else Dogovor := '';

       frxReport1.LoadFromFile(PathFR3+'NaklPEquipment0.fr3');
       frxReport1.ShowReport;

    end;
  finally
   fmGetSpravka3.Free;
   fmPrintNaklP.Free;
  end;
end;

end.
