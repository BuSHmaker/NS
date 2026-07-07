unit GetKoreshokNo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Db, DBTables, Buttons, RXSpin, RXCtrls,sotrud;

type
TRBlankKoreshok = record
                   KoreshokNo : integer;
                   Sotrud : TRecAllSotrud;
                  end;

  TfmGetKoreshokNo = class(TForm)
    RxLabel1: TRxLabel;
    RxSpinEdit1: TRxSpinEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quSelKoreshok: TQuery;
    DBText1: TDBText;
    DBText2: TDBText;
    dsSelKoreshok: TDataSource;
    StaticTextDate: TStaticText;
    quSelKoreshokSotrudName: TStringField;
    quSelKoreshokDateKoreshok: TDateTimeField;
    quSelKoreshokNameNote: TStringField;
    quSelKoreshokKoreshokNo: TIntegerField;
    quSelKoreshokSotrudTip: TSmallintField;
    quSelKoreshokSotrudNo: TSmallintField;
    quSelKoreshokTipName: TStringField;
    procedure RxSpinEdit1Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetKoreshokNo: TfmGetKoreshokNo;
function GetKoreshok : TRBlankKoreshok;
implementation


{$R *.DFM}
function GetKoreshok : TRBlankKoreshok;
begin
  Result.KoreshokNo := -1;
  fmGetKoreshokNo:= TfmGetKoreshokNo.Create(Application);
  try
    if fmGetKoreshokNo.ShowModal = mrOk then
      begin
        with fmGetKoreshokNo do
           begin
              quSelKoreshok.Close;
              quSelKoreshok.ParamByName('KoreshokNo').AsInteger :=
              RxSpinEdit1.AsInteger;
              quSelKoreshok.Open;
              if not quSelKoreshok.IsEmpty then
                begin
                  Result.KoreshokNo := quSelKoreshokKoreshokNo.AsInteger;
                  Result.Sotrud.No := quSelKoreshokSotrudNo.AsInteger;
                  Result.Sotrud.Tip := quSelKoreshokSotrudTip.AsInteger;
                  Result.Sotrud.Name := quSelKoreshokSotrudName.AsString;
                  Result.Sotrud.TipName := quSelKoreshokTipName.AsString;
                end;
           end;
      end;
  finally
    fmGetKoreshokNo.Free;
  end;
end;
procedure TfmGetKoreshokNo.RxSpinEdit1Exit(Sender: TObject);
begin
 quSelKoreshok.Close;
 quSelKoreshok.ParamByName('KoreshokNo').AsInteger :=
     RxSpinEdit1.AsInteger;
 quSelKoreshok.Open;
 StaticTextDate.Visible := (not quSelKoreshok.IsEmpty);
end;

end.
