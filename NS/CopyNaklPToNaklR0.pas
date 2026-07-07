unit CopyNaklPToNaklR0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery;

type
  TfmCopyNaklPToNaklR = class(TForm)
    quNaklP: TQuery;
    quPrihod: TQuery;
    quNaklPNaklNo: TIntegerField;
    quNaklPNom: TIntegerField;
    quNaklPPostNo: TSmallintField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSkladNo: TSmallintField;
    quNaklPBuh: TSmallintField;
    quNaklPServiceNo: TSmallintField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPTipTara: TSmallintField;
    quNaklPOtdelNoTara: TSmallintField;
    quWork: TQuery;
    quPrihodTara: TQuery;
    quSelectRashod: TRxQuery;
    quInsertPrihod: TQuery;
    quSelectRashodNaklNo: TIntegerField;
    quSelectRashodRasNo: TSmallintField;
    quSelectRashodTovarNo: TSmallintField;
    quSelectRashodKol: TBCDField;
    quSelectRashodKolBreak: TBCDField;
    quSelectRashodKolOpl: TBCDField;
    quSelectRashodPriceOut: TBCDField;
    quSelectRashodPriceIn: TBCDField;
    quSelectRashodBasePrice: TBCDField;
    quSelectRashodPriceOutFirst: TBCDField;
    quSelectRashodSurPrice: TBCDField;
    quSelectRashodSkladNo: TSmallintField;
    quSelectRashodTovarTip: TSmallintField;
    quSelectRashodKolAdd: TBCDField;
    quSelectRashodKolSub: TBCDField;
    quSelectRashodColnPrice: TSmallintField;
    quSelectRashodExpireDate: TDateTimeField;
    quSelectRashodPartyNo: TStringField;
    quSelectRashodTipNDS: TSmallintField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCopyNaklPToNaklR: TfmCopyNaklPToNaklR;
  procedure CopyNaklPToNaklR(NaklP_NaklNo:integer);
  procedure CopyNaklPFromNaklR(NaklP_NaklNo : integer);
implementation

uses RashodTov, ForCopyFromNaklRToNaklP0, data;

{$R *.DFM}
procedure CopyNaklPToNaklR(NaklP_NaklNo:integer);
begin
 fmCopyNaklPToNaklR:=TfmCopyNaklPToNaklR.Create(Application);
 fmRashodTov:=TfmRashodTov.Create(Application);
 try
 with fmCopyNaklPToNaklR do
  begin
   quNaklP.ParamByName('NaklNo').AsInteger:=NaklP_NaklNo;
   quNaklP.Open;
   fmRashodTov.quNaklR.Open;
   fmRashodTov.quNaklR.Append;
   fmRashodTov.quNaklRDateNakl.AsDateTime:=quNaklPDateNakl.AsDateTime;
   fmRashodTov.quNaklRBuh.AsInteger:=quNaklPBuh.AsInteger;
   fmRashodTov.quNaklRPostNo.AsInteger:=quNaklPPostNo.AsInteger;
   fmRashodTov.quNaklRPostNoFirst.AsInteger:=quNaklPPostNo.AsInteger;
   fmRashodTov.quNaklRSkladNo.AsInteger:=quNaklPSkladNo.AsInteger;
   fmRashodTov.quNaklRDefaultTipTara.AsInteger:=quNaklPTipTara.AsInteger;
   fmRashodTov.quNaklRServiceNo.AsInteger:=quNaklPServiceNo.AsInteger;
   fmRashodTov.quNaklRAddTaraAuto.AsBoolean:=False;
   quWork.SQL.Clear;
   quWork.SQL.Add('select MIN(AddressNo) AddressNo from AddressPost where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=quNaklPPostNo.AsInteger;
   quWork.Open;
   fmRashodTov.quNaklRAddressNo.AsInteger:=quWork.FieldByName('AddressNo').AsInteger;
   quWork.Close;
   fmRashodTov.quNaklR.Post;

   quPrihod.ParamByName('NaklP_NaklNo').AsInteger:=NaklP_NaklNo;
   quPrihod.ParamByName('NaklR_NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
   quPrihod.ParamByName('SkladNo').AsInteger:=quNaklPSkladNo.AsInteger;
   quPrihod.ExecSQL;

   quPrihodTara.ParamByName('NaklP_NaklNo').AsInteger:=NaklP_NaklNo;
   quPrihodTara.ParamByName('NaklR_NaklNo').AsInteger:=fmRashodTov.quNaklRNaklNo.AsInteger;
   quPrihodTara.ExecSQL;


  end;
 finally
 fmCopyNaklPToNaklR.quNaklP.Close;
 fmCopyNaklPToNaklR.Free;
 fmRashodTov.Free;
 end;
end;

procedure CopyNaklPFromNaklR(NaklP_NaklNo : integer);
var NameDataBase:string;
    NaklNo : integer;
begin
 ForCopyFromNaklRToNaklP(NameDataBase,NaklNo);
 if NaklNo = -1 then Exit;
 fmCopyNaklPToNaklR :=TfmCopyNaklPToNaklR.Create(Application);
 try
 with fmCopyNaklPToNaklR do
  begin
    quSelectRashod.close;
    quSelectRashod.MacroByName('NameDataBase').AsString :=NameDataBase;
    quSelectRashod.Prepare;
    quSelectRashod.ParamByName('NaklNo').AsInteger :=NaklNo;
    quSelectRashod.Open;
    While not quSelectRashod.Eof do
      begin
        quInsertPrihod.Close;
        quInsertPrihod.ParamByName('NaklNo').AsInteger := NaklP_NaklNo;
        quInsertPrihod.ParamByName('PrihNo').AsInteger := quSelectRashodRasNo.AsInteger;
        quInsertPrihod.ParamByName('TovarNo').AsInteger := quSelectRashodTovarNo.AsInteger;
        quInsertPrihod.ParamByName('Kol').AsFloat := quSelectRashodKol.AsFloat;
        quInsertPrihod.ParamByName('KolBreak').AsFloat := quSelectRashodKolBreak.AsFloat;
        quInsertPrihod.ParamByName('Price').AsFloat := quSelectRashodPriceOut.AsFloat;
        quInsertPrihod.ParamByName('NDS').AsFloat := quSelectRashodPriceOut.AsFloat/6;
        quInsertPrihod.ParamByName('PriceOut').AsFloat := quSelectRashodPriceOut.AsFloat;
        quInsertPrihod.ParamByName('PriceOut3').AsFloat := quSelectRashodPriceOut.AsFloat;
        quInsertPrihod.ParamByName('TipNDS').AsInteger := quSelectRashodTipNDS.AsInteger;

       // quInsertPrihod.ParamByName('ExpDate').AsInteger := Nil;
        quInsertPrihod.ParamByName('SurPriceIn').AsFloat := quSelectRashodSurPrice.AsFloat;
        dmDataModule.spGetPartyNo.Close;
        dmDataModule.spGetPartyNo.ParamByName('@TipDoc').AsSmallInt:=1;
        dmDataModule.spGetPartyNo.ParamByName('@DocNo').AsInteger:=NaklP_NaklNo;
        dmDataModule.spGetPartyNo.ParamByName('@TovarNo').AsSmallInt:=quSelectRashodTovarNo.AsInteger;
        dmDataModule.spGetPartyNo.Open;
        quInsertPrihod.ParamByName('PartyNo').AsString:=dmDataModule.spGetPartyNoPartyNo.AsString;
        dmDataModule.spGetPartyNo.Close;
       // quInsertPrihod.ParamByName('TaraNo').AsInteger := NaklNo;
        quInsertPrihod.ExecSQL;

       quSelectRashod.Next;
    end;
  end;
 finally
 fmCopyNaklPToNaklR.quSelectRashod.close;
 fmCopyNaklPToNaklR.quInsertPrihod.Close;
 fmCopyNaklPToNaklR.Free;
 end;
end;
end.
