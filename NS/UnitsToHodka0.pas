unit UnitsToHodka0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons,
  ComCtrls, ExtCtrls;

type
  TfmUnitToHodka = class(TForm)
    Panel2: TPanel;
    deDateBegin: TDateTimePicker;
    deDateEnd: TDateTimePicker;
    Panel1: TPanel;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    spSelectUnitToHodka: TStoredProc;
    dsSelectUnitToHodka: TDataSource;
    UpdateSQLSelectUnitToHodka: TUpdateSQL;
    spSelectUnitToHodkaUnitNo: TIntegerField;
    spSelectUnitToHodkaDateUnit: TDateTimeField;
    spSelectUnitToHodkaSpravka: TStringField;
    spSelectUnitToHodkaLocked: TBooleanField;
    spSelectUnitToHodkaSumma: TBCDField;
    spSelectUnitToHodkaUserInsertNo: TSmallintField;
    spSelectUnitToHodkaUserLockedNo: TSmallintField;
    spSelectUnitToHodkaUserUpdateNo: TSmallintField;
    spSelectUnitToHodkaUserUnLockedNo: TSmallintField;
    spSelectUnitToHodkaDateTimeInsert: TDateTimeField;
    spSelectUnitToHodkaDateTimeLocked: TDateTimeField;
    spSelectUnitToHodkaDateTimeUpdate: TDateTimeField;
    spSelectUnitToHodkaDateTimeUnLocked: TDateTimeField;
    spSelectUnitToHodkaIsReadyToAssemble: TBooleanField;
    spSelectUnitToHodkaIsReady: TBooleanField;
    spSelectUnitToHodkaPalletPlan: TSmallintField;
    spSelectUnitToHodkaPalletFact: TSmallintField;
    spSelectUnitToHodkaHodkaNo: TIntegerField;
    spSelectUnitToHodkaDateHodka: TDateTimeField;
    spSelectUnitToHodkaCarName: TStringField;
    spSelectUnitToHodkaKolPoint: TIntegerField;
    spSelectUnitToHodkaKolKeg: TBCDField;
    spSelectUnitToHodkaWeightUnit: TBCDField;
    procedure deDateBeginExit(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
    
  public
    { Public declarations }
  end;
type
  PRetUnitsToHodka=^TRetUnitsToHodka;
  TRetUnitsToHodka=record
   UnitNo     :integer;
   DateUnit   :TDateTime;
   Spravka    :string;
   PalletPlan :integer;
   PalletFact :integer;
   KolPoint   :integer;
   WeightUnit :Currency;
end;

var
  fmUnitToHodka: TfmUnitToHodka;
  procedure UnitsToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);

implementation
uses Data0;

{$R *.dfm}
procedure UnitsToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);
var
 i:integer;
 P:PRetUnitsToHodka;
begin
 Screen.Cursor:=crHourGlass;
 fmUnitToHodka:=TfmUnitToHodka.Create(Application);
 try
 with fmUnitToHodka do
  begin
   RxDBGrid1.Col:=2;
   deDateBegin.Date:=DateBegin;
   deDateEnd.Date:=DateEnd;
   deDateBeginExit(nil);
   Screen.Cursor:=crDefault;
   if ShowModal=mrOk then
    begin
     if RxDBGrid1.SelectedRows.Count=0 then
      RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       spSelectUnitToHodka.Bookmark:=RxDBGrid1.SelectedRows[i];
       New(P);
       P^.UnitNo:=spSelectUnitToHodkaUnitNo.AsInteger;
       P^.DateUnit:=spSelectUnitToHodkaDateUnit.asDateTime;
       P^.Spravka:=spSelectUnitToHodkaSpravka.AsString;

       P^.PalletPlan:=spSelectUnitToHodkaPalletPlan.asInteger;
       P^.PalletFact:=spSelectUnitToHodkaPalletFact.asInteger;
       P^.KolPoint:=spSelectUnitToHodkaKolPoint.AsInteger;
       P^.WeightUnit:=spSelectUnitToHodkaWeightUnit.AsCurrency;
       ListNakl.Add(P);
      end;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmUnitToHodka.spSelectUnitToHodka.Close;
 fmUnitToHodka.Free;
 end;
end;

procedure TfmUnitToHodka.deDateBeginExit(Sender: TObject);
begin
 spSelectUnitToHodka.Close;
 spSelectUnitToHodka.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
 spSelectUnitToHodka.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
 spSelectUnitToHodka.ParamByName('@where').AsString := ' HodkaM.HodkaNo is null and IsReadyToAssemble = 1 ';
 spSelectUnitToHodka.ParamByName('@order').AsString := ' UnitM.UnitNo ';
 spSelectUnitToHodka.Open;
end;

procedure TfmUnitToHodka.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected; 
           end;
 end;

end;

procedure TfmUnitToHodka.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if RxDBGrid1.Col < 5 then
 if Key in Data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not spSelectUnitToHodka.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;

end;

end.
