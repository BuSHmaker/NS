unit EditItogDiscountCard0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables, StdCtrls, Buttons;

type
  TfmEditItogDiscountCard = class(TForm)
    spEditItogDiscountCard: TStoredProc;
    dsEditItogDiscountCard: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    spEditItogDiscountCardNaklNo: TIntegerField;
    spEditItogDiscountCardNom: TIntegerField;
    spEditItogDiscountCardDateNakl: TDateTimeField;
    spEditItogDiscountCardSumma: TBCDField;
    spEditItogDiscountCardName: TStringField;
    bbExit: TBitBtn;
    spEditItogDiscountCardPointNo: TSmallintField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditItogDiscountCard: TfmEditItogDiscountCard;
  procedure EditItogDiscountCard(DiscountCardNo:string;DateBegin,DateEnd:TDate);
implementation

uses NaklR0;

{$R *.DFM}
procedure EditItogDiscountCard(DiscountCardNo:string;DateBegin,DateEnd:TDate);
begin
 fmEditItogDiscountCard:=TfmEditItogDiscountCard.Create(Application);
 try
 with fmEditItogDiscountCard do
  begin
   spEditItogDiscountCard.ParamByName('@DiscountCardNo').AsString:=DiscountCardNo;
   spEditItogDiscountCard.ParamByName('@DateBegin').AsDate:=DateBegin;
   spEditItogDiscountCard.ParamByName('@DateEnd').AsDate:=DateEnd;
   spEditItogDiscountCard.Open;
   fmEditItogDiscountCard.ShowModal;
  end
 finally
 fmEditItogDiscountCard.spEditItogDiscountCard.Close;
 fmEditItogDiscountCard.Free;
 end;
end;

procedure TfmEditItogDiscountCard.RxDBGrid1DblClick(Sender: TObject);
begin
 if spEditItogDiscountCardPointNo.AsInteger=1 then
  EditNaklREx(spEditItogDiscountCardNaklNo.AsInteger);
end;

procedure TfmEditItogDiscountCard.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             RxDBGrid1DblClick(nil);
            end;
 end;
end;

end.
