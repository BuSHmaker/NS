unit EditOtchetPodarok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables,
  RxQuery;

type
  TfmEditOtchetPodarok = class(TForm)
    quNaklR: TRxQuery;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRName: TStringField;
    dsNaklR: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbExit: TBitBtn;
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOtchetPodarok: TfmEditOtchetPodarok;
  procedure EditOtchetPodarok(DateBegin,DateEnd:TDate;PostNo:integer);
implementation

uses NaklR0;

{$R *.DFM}

procedure EditOtchetPodarok(DateBegin,DateEnd:TDate;PostNo:integer);
begin
 fmEditOtchetPodarok:=TfmEditOtchetPodarok.Create(Application);
 try
 with fmEditOtchetPodarok do
  begin
   quNaklR.ParamByName('DateBegin').AsDate:=DateBegin;
   quNaklR.ParamByName('DateEnd').AsDate:=DateEnd;
   quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklR.Open;
   fmEditOtchetPodarok.ShowModal;
  end;
 finally
 fmEditOtchetPodarok.quNaklR.Close;
 fmEditOtchetPodarok.Free;
 end;
end;

procedure TfmEditOtchetPodarok.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklREx(quNaklRNaklNo.AsInteger);
end;

end.
