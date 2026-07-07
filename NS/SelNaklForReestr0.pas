unit SelNaklForReestr0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons;

type
  TfmSelNaklForReestr = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quNaklR: TRxQuery;
    Panel1: TPanel;
    dsNaklR: TDataSource;
    quNaklRNaklNo: TIntegerField;
    quNaklRNalogNom: TStringField;
    quNaklRNom: TStringField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSumma: TBCDField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelNaklForReestr: TfmSelNaklForReestr;
  procedure SelNaklForReestr(DateBegin,DateEnd:TDate;PostNo,TipDoc,TipReestr:integer;var ListNakl:TStringList);
implementation

{$R *.DFM}

procedure SelNaklForReestr(DateBegin,DateEnd:TDate;PostNo,TipDoc,TipReestr:integer;var ListNakl:TStringList);
var
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 fmSelNaklForReestr:=TfmSelNaklForReestr.Create(Application);
 try
 with fmSelNaklForReestr do
  begin
   quNaklR.ParamByName('DateBegin').AsDate:=DateBegin;
   quNaklR.ParamByName('DateEnd').AsDate:=DateEnd;
   quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklR.ParamByName('TipDoc').AsInteger:=TipDoc;
   quNaklR.ParamByName('TipReestr').AsInteger:=TipReestr;
   quNaklR.Open;
   Screen.Cursor:=crDefault;
   if ShowModal=mrOk then
    begin
     if RxDBGrid1.SelectedRows.Count=0 then
      RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklR.Bookmark:=RxDBGrid1.SelectedRows.Items[i];
       ListNakl.Add(quNaklRNaklNo.AsString);
      end;
    end;
  end
 finally
 Screen.Cursor:=crDefault;
 fmSelNaklForReestr.quNaklR.Close;
 fmSelNaklForReestr.Free;
 end;
end;

procedure TfmSelNaklForReestr.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_SPACE:RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
 end;
end;

end.
