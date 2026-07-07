unit NaklsToHodka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  ComCtrls, Menus;

type
  TfmNakls = class(TForm)
    spSelectNaklToHodka: TStoredProc;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    dsSelectNaklToHodka: TDataSource;
    spSelectNaklToHodkaNaklNo: TIntegerField;
    spSelectNaklToHodkaNom: TIntegerField;
    spSelectNaklToHodkaSumma: TBCDField;
    spSelectNaklToHodkaName: TStringField;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    Panel2: TPanel;
    deDateBegin: TDateTimePicker;
    deDateEnd: TDateTimePicker;
    spSelectNaklToHodkaAddress: TStringField;
    spSelectNaklToHodkaKolPak: TBCDField;
    spSelectNaklToHodkaRegionName: TStringField;
    spSelectNaklToHodkaWeight: TBCDField;
    spSelectNaklToHodkaDateNakl: TDateTimeField;
    spSelectNaklToHodkaTip: TSmallintField;
    spSelectNaklToHodkaMark: TSmallintField;
    spSelectNaklToHodkaPostNo: TSmallintField;
    spSelectNaklToHodkaAddressNo: TSmallintField;
    spSelectNaklToHodkaCategorName: TStringField;
    spSelectNaklToHodkaWorkTime: TStringField;
    spSelectNaklToHodkaSpravDostavka: TStringField;
    spSelectNaklToHodkaTimeDelivery: TDateTimeField;
    UpdateSQLSelectNaklToHodka: TUpdateSQL;
    quUpdateAddressPost: TQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    DOS1: TMenuItem;
    N2: TMenuItem;
    spSelectNaklToHodkaPrintCondition: TSmallintField;
    spSelectNaklToHodkaPointNo: TSmallintField;
    spSelectNaklToHodkaShortName: TStringField;
    spSelectNaklToHodkaSotrudName: TStringField;
    DOS2: TMenuItem;
    zDOS1: TMenuItem;
    spSelectNaklToHodkaVolume: TBCDField;
    spSelectNaklToHodkaPlanDlvTime: TDateTimeField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure spSelectNaklToHodkaBeforePost(DataSet: TDataSet);
    procedure N1Click(Sender: TObject);
    procedure DOS1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure deDateBeginExit(Sender: TObject);
    procedure DOS2Click(Sender: TObject);
    procedure zDOS1Click(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
   procedure LoadCars(notDos:Byte);
  end;

type
  PRetNaklsToHodka=^TRetNaklsToHodka;
  TRetNaklsToHodka=record
   NaklNo    :integer;
   Nom       :integer;
   PointNo   :integer;
   NamePost  :string;
   AddresFact:string;
   KolPak    :Currency;
   RegionName:string;
   Tip: Integer;
   PlanDlvTime:TDateTime;
end;

var
  fmNakls: TfmNakls;
  procedure NaklsToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);
  procedure NaklsRouteToHodka(DateBegin,DateEnd:TDate;RouteId:integer;var ListNakl:TList);

implementation

uses Data0, qrCheckSklad0, qrLoadCar0, zrCheckSklad0, otchets8;

{$R *.DFM}

procedure NaklsToHodka(DateBegin,DateEnd:TDate;var ListNakl:TList);
var
 i:integer;
 P:PRetNaklsToHodka;
begin
 Screen.Cursor:=crHourGlass;
 fmNakls:=TfmNakls.Create(Application);
 try
 fmNakls.RxDBGrid1.Col:=2;
 fmNakls.deDateBegin.Date:=DateBegin;
 fmNakls.deDateEnd.Date:=DateEnd;
 fmNakls.deDateBeginExit(nil);
 Screen.Cursor:=crDefault;
 if fmNakls.ShowModal=mrOk then
  begin
   if fmNakls.RxDBGrid1.SelectedRows.Count=0 then
    fmNakls.RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
   for i:=0 to fmNakls.RxDBGrid1.SelectedRows.Count-1 do
    begin
     fmNakls.spSelectNaklToHodka.Bookmark:=fmNakls.RxDBGrid1.SelectedRows[i];
     New(P);
     P^.NaklNo:=fmNakls.spSelectNaklToHodkaNaklNo.AsInteger;
     P^.Nom:=fmNakls.spSelectNaklToHodkaNom.AsInteger;
     P^.PointNo:=fmNakls.spSelectNaklToHodkaPointNo.AsInteger;
     P^.NamePost:=fmNakls.spSelectNaklToHodkaName.AsString;
     P^.AddresFact:=fmNakls.spSelectNaklToHodkaAddress.AsString;
     P^.KolPak:=fmNakls.spSelectNaklToHodkaKolPak.AsCurrency;
     P^.RegionName:=fmNakls.spSelectNaklToHodkaRegionName.AsString;
     P^.Tip:= fmNakls.spSelectNaklToHodkaTip.AsInteger;
     P^.PlanDlvTime:=0;
     ListNakl.Add(P);
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmNakls.spSelectNaklToHodka.Close;
 fmNakls.Free;
 end;
end;

procedure NaklsRouteToHodka(DateBegin,DateEnd:TDate;RouteId:integer;var ListNakl:TList);
var
 i:integer;
 P:PRetNaklsToHodka;
begin
 Screen.Cursor:=crHourGlass;
 fmNakls:=TfmNakls.Create(Application);
 with   fmNakls do begin
  try
   spSelectNaklToHodka.Close;
   spSelectNaklToHodka.ParamByName('@DateBegin').AsDate:=DateBegin;
   spSelectNaklToHodka.ParamByName('@DateEnd').AsDate:=DateEnd;
   spSelectNaklToHodka.ParamByName('@RouteID').AsInteger:=RouteId;
   spSelectNaklToHodka.ParamByName('@Mode').AsInteger:=2;
   spSelectNaklToHodka.Open;

   Screen.Cursor:=crDefault;
   spSelectNaklToHodka.First;
   for i:=0 to spSelectNaklToHodka.RecordCount-1 do
    begin
     New(P);
     P^.NaklNo  := spSelectNaklToHodkaNaklNo.AsInteger;
     P^.PointNo := spSelectNaklToHodkaPointNo.AsInteger;
     P^.PlanDlvTime := spSelectNaklToHodkaPlanDlvTime.AsDateTime;
     ListNakl.Add(P);
     spSelectNaklToHodka.Next;
    end;
  finally
   Screen.Cursor:=crDefault;
   spSelectNaklToHodka.Close;
   Free;
  end;
 end;
end;


procedure TfmNakls.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected; 
           end;
 end;
end;

procedure TfmNakls.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if RxDBGrid1.Col < 9 then
 if Key in Data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not spSelectNaklToHodka.Locate('Name',SearchString,[loCaseInsensitive, loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

procedure TfmNakls.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
   if (fmNakls.spSelectNaklToHodkaPrintCondition.AsInteger=1) then
    AFont.Color:=clDkGray;
  //если заказ то синим
  if fmNakls.spSelectNaklToHodkaTip.AsInteger = 2 then
  begin
    AFont.Color:= clBlue;
    if Highlight then
      AFont.Color:= clWindow;
  end;
  if fmNakls.spSelectNaklToHodkaMark.AsInteger = 1 then
  begin
    AFont.Color:= clGreen;
    if Highlight then
      AFont.Color:= clWindow;
   if (fmNakls.spSelectNaklToHodkaPrintCondition.AsInteger=1) then
      AFont.Color:=clTeal;
  end;
end;

procedure TfmNakls.spSelectNaklToHodkaBeforePost(DataSet: TDataSet);
begin
 quUpdateAddressPost.Close;
   quUpdateAddressPost.ParamByName('AddressNo').AsInteger := spSelectNaklToHodkaAddressNo.AsInteger;
   quUpdateAddressPost.ParamByName('PostNo').AsInteger := spSelectNaklToHodkaPostNo.AsInteger;
   quUpdateAddressPost.ParamByName('TimeDelivery').AsDateTime := spSelectNaklToHodkaTimeDelivery.AsDateTime;
 quUpdateAddressPost.ExecSQL;
end;

procedure TfmNakls.N1Click(Sender: TObject);
begin
  PrintCheckSkladFRF(spSelectNaklToHodkaNaklNo.asinteger, spSelectNaklToHodkaPointNo.AsInteger, True);
end;

procedure TfmNakls.DOS1Click(Sender: TObject);
begin
 PrintCheckDos(spSelectNaklToHodkaNaklNo.asinteger, spSelectNaklToHodkaPointNo.AsInteger);
// PrintCheckSkladFRF(spSelectNaklToHodkaNaklNo.asinteger, spSelectNaklToHodkaPointNo.AsInteger, False);
end;

procedure TfmNakls.N2Click(Sender: TObject);
begin
 LoadCars(0);
end;

procedure TfmNakls.LoadCars(NotDos:Byte);
var PointNo: integer;
    Nakls : string;
    i:integer;
begin
 Nakls := '';
 if RxDBGrid1.SelectedRows.Count > 0 then
  begin
  spSelectNaklToHodka.Bookmark:=RxDBGrid1.SelectedRows[0];
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   spSelectNaklToHodka.Bookmark:=RxDBGrid1.SelectedRows[i];
   if Nakls <> '' then Nakls := Nakls + ';';
   Nakls := Nakls + '('+spSelectNaklToHodkaPointNo.AsString+','+spSelectNaklToHodkaNaklNo.AsString+')';
  end
  end
  else
   begin
    Nakls := '('+spSelectNaklToHodkaPointNo.AsString+','+spSelectNaklToHodkaNaklNo.AsString+')';
   end;
 if Nakls <> '' then
      PrintRequirementSkladFRF(Nakls, notDos);
end;

procedure TfmNakls.deDateBeginExit(Sender: TObject);
begin
 spSelectNaklToHodka.Close;
 spSelectNaklToHodka.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
 spSelectNaklToHodka.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
 spSelectNaklToHodka.ParamByName('@Mode').AsInteger:=1;
 spSelectNaklToHodka.Open;
end;

procedure TfmNakls.DOS2Click(Sender: TObject);
begin
  LoadCars(1);
end;

procedure TfmNakls.zDOS1Click(Sender: TObject);
begin
  LoadCars(2);
end;

end.
