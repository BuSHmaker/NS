unit TestSurPrice0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, Grids, DBGrids, RXDBCtrl, ExtCtrls, DBTables,
  RxQuery, data, SelNakl0;

type
  TfmTestSurPrice = class(TForm)
    quNaklR: TRxQuery;
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSummaBonus: TBCDField;
    quNaklRSummaSurPrice: TBCDField;
    quNaklRNamePost: TStringField;
    quNaklRNamePostFirst: TStringField;
    dsNaklR: TDataSource;
    quNaklRDelta: TBCDField;
    bbExit: TBitBtn;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTestSurPrice: TfmTestSurPrice;
  procedure TestSurPrice(RetSelNakl:TRetSelNakl);
implementation

uses NaklR0;

{$R *.DFM}

procedure TestSurPrice(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmTestSurPrice:=TfmTestSurPrice.Create(Application);
 try
 with fmTestSurPrice do
  begin
   RxDBGrid1.Columns[6].Visible:=False;
   if RetSelNakl.PostNo>0 then
    TmpSql:='(NaklR.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
   if (RetSelNakl.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
    end;
   if Length(TmpSql)>0 then
    quNaklR.MacroByName('_where').AsString:=TmpSQL;
   quNaklR.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     quNaklR.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quNaklR.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   quNaklR.Open;
   fmTestSurPrice.ShowModal;
  end;
 finally
 fmTestSurPrice.quNaklR.Close;
 fmTestSurPrice.Free;
 end;
end;
procedure TfmTestSurPrice.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklRNaklNo.AsInteger;
 quNaklR.Close;
 case ACol of
  0:quNaklR.MacroByName('_order').AsString:='NaklR.NaklNo';
  1:quNaklR.MacroByName('_order').AsString:='NaklR.DateNakl,NamePost';
  2:quNaklR.MacroByName('_order').AsString:='NamePost,NaklR.DateNakl';
  3:quNaklR.MacroByName('_order').AsString:='NaklR.SummaBonus,NaklR.DateNakl,NamePost';
  4:quNaklR.MacroByName('_order').AsString:='NaklR.SummaSurPrice,NaklR.DateNakl,NamePost';
  5:quNaklR.MacroByName('_order').AsString:='Delta,NaklR.DateNakl,NamePost';
  7:quNaklR.MacroByName('_order').AsString:='NamePostFirst,NaklR.DateNakl';
 end;
 quNaklR.Open;
 quNaklR.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmTestSurPrice.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklREx(quNaklRNaklNo.AsInteger);
end;

procedure TfmTestSurPrice.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_F12:begin
          if (ssShift in Shift) and (ssCtrl in Shift) then
           begin
            RxDBGrid1.Columns[6].Visible:=not RxDBGrid1.Columns[6].Visible;
            Key:=0;
           end
         end;
 end;
end;

end.
