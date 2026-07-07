unit SelNaklForReestrPril0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, DB,
  DBTables, RxQuery;

type
  TfmSelNaklForReestrPril = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quNaklR: TRxQuery;
    dsNaklR: TDataSource;
    quNaklRNalogNom: TStringField;
    quNaklRDateReestr: TDateTimeField;
    quNaklRRetNom: TStringField;
    quNaklRDateRet: TDateTimeField;
    quNaklRRetNo: TIntegerField;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNaklNo: TIntegerField;
    quNaklRSumma: TBCDField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelNaklForReestrPril: TfmSelNaklForReestrPril;
  procedure SelNaklForReestrPril(DateBegin,DateEnd:TDate;PostNo,TipDoc:integer;var ListNakl,ListNakl2:TStringList);

implementation

{$R *.dfm}

procedure SelNaklForReestrPril(DateBegin,DateEnd:TDate;PostNo,TipDoc:integer;var ListNakl,ListNakl2:TStringList);
var
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 fmSelNaklForReestrPril:=TfmSelNaklForReestrPril.Create(Application);
 try
 with fmSelNaklForReestrPril do
  begin
   quNaklR.ParamByName('DateBegin').AsDate:=DateBegin;
   quNaklR.ParamByName('DateEnd').AsDate:=DateEnd;
   quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklR.ParamByName('TipDoc').AsInteger:=TipDoc;

   quNaklR.Open;
   Screen.Cursor:=crDefault;
   if ShowModal=mrOk then
    begin
     if RxDBGrid1.SelectedRows.Count=0 then
      RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklR.Bookmark:=RxDBGrid1.SelectedRows.Items[i];
       case TipDoc of
        2 : begin  // расходные накладные
             ListNakl.Add(quNaklRNaklNo.AsString);
             ListNakl2.Add('0');
            end;
        11: begin  // возвраты от покупателей
             ListNakl2.Add(quNaklRNaklNo.AsString);
             ListNakl.Add(quNaklRRetNo.AsString);
            end;
       end;
      end;
    end;
  end
 finally
 Screen.Cursor:=crDefault;
 fmSelNaklForReestrPril.quNaklR.Close;
 fmSelNaklForReestrPril.Free;
 end;
end;

procedure TfmSelNaklForReestrPril.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 Screen.Cursor:=crHourGlass;
 quNaklR.Close;
 case ACol of
  0:quNaklR.MacroByName('_order').AsString:='NalogNom';
  1:quNaklR.MacroByName('_order').AsString:='DateReestr, NalogNom';
  2:quNaklR.MacroByName('_order').AsString:='RetNom';
  3:quNaklR.MacroByName('_order').AsString:='DateRet,RetNom';
  4:quNaklR.MacroByName('_order').AsString:='Nom,DateReestr';
  5:quNaklR.MacroByName('_order').AsString:='DateNakl, Nom';
  6:quNaklR.MacroByName('_order').AsString:='Summa';
 end;
 quNaklR.Prepare;
 quNaklR.Open;
 Screen.Cursor:=crDefault;
end;

end.
