unit NaklsTaraToHodka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl;

type
  TfmNaklsTaraToHodka = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    spSelectNaklTaraToHodka: TStoredProc;
    dsSelectNaklTaraToHodka: TDataSource;
    spSelectNaklTaraToHodkaNaklNo: TIntegerField;
    spSelectNaklTaraToHodkaSumma: TBCDField;
    spSelectNaklTaraToHodkaName: TStringField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    spSelectNaklTaraToHodkaAddressFact: TStringField;
    spSelectNaklTaraToHodkaDateNakl: TDateTimeField;
    spSelectNaklTaraToHodkaTipDoc: TSmallintField;
    spSelectNaklTaraToHodkaPointNo: TSmallintField;
    spSelectNaklTaraToHodkaShortName: TStringField;
    spSelectNaklTaraToHodkaNom: TIntegerField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  PRetNaklsTaraToHodka=^TRetNaklsTaraToHodka;
  TRetNaklsTaraToHodka=record
   NaklNo    :integer;
   PointNo   :SmallInt;
   TipDoc    :SmallInt;
   Nom       :integer;
   NamePost  :string;
   AddresFact:string;
end;

var
  fmNaklsTaraToHodka: TfmNaklsTaraToHodka;
  procedure NaklsTaraToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);

implementation

{$R *.DFM}

procedure NaklsTaraToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);
var
 i:integer;
 P:PRetNaklsTaraToHodka;
begin
 fmNaklsTaraToHodka:=TfmNaklsTaraToHodka.Create(Application);
 try
 fmNaklsTaraToHodka.spSelectNaklTaraToHodka.ParamByName('@DateBegin').AsDate:=DateBegin;
 fmNaklsTaraToHodka.spSelectNaklTaraToHodka.ParamByName('@DateEnd').AsDate:=DateEnd;
 fmNaklsTaraToHodka.spSelectNaklTaraToHodka.Open;
 fmNaklsTaraToHodka.RxDBGrid1.Col:=3;
 if fmNaklsTaraToHodka.ShowModal=mrOk then
  begin
   if fmNaklsTaraToHodka.RxDBGrid1.SelectedRows.Count=0 then
    fmNaklsTaraToHodka.RxDBGrid1.SelectedRows.CurrentRowSelected:=True;

   for i:=0 to fmNaklsTaraToHodka.RxDBGrid1.SelectedRows.Count-1 do
    begin
     fmNaklsTaraToHodka.spSelectNaklTaraToHodka.Bookmark:=fmNaklsTaraToHodka.RxDBGrid1.SelectedRows[i];
     New(P);
     P^.TipDoc:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaTipDoc.AsInteger;
     P^.NaklNo:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaNaklNo.AsInteger;
     P^.PointNo:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaPointNo.AsInteger;
     P^.Nom:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaNom.AsInteger;
     P^.NamePost:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaName.AsString;
     P^.AddresFact:=fmNaklsTaraToHodka.spSelectNaklTaraToHodkaAddressFact.AsString;
     ListNakl.Add(P);
    end;
  end;
 finally
 fmNaklsTaraToHodka.spSelectNaklTaraToHodka.Close;
 fmNaklsTaraToHodka.Free;
 end;
end;

procedure TfmNaklsTaraToHodka.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_SPACE:RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
 end;
end;

end.
