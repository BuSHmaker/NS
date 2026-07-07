unit SelectTradePoint0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, DB, DBTables, RxQuery, Grids,
  DBGridEh;

type
  TTradePoint = class
            TradePointNo : integer;
            TradePointName : string;
            Address : string;
            constructor Create(No:integer;Name:string;Address:string);
           end;

  TfmSelectTradePoint = class(TForm)
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dsTradePoint: TDataSource;
    DBGridEh1: TDBGridEh;
    quTradePoint: TRxQuery;
    quTradePointTradePointNo: TSmallintField;
    quTradePointTradePointName: TStringField;
    quTradePointAddress: TStringField;
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
   SearchString : String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTradePoint: TfmSelectTradePoint;
  function  BasicRouteAddTP(RouteID:integer):TList;
  function  SupplyPlanAddTP(RouteID:integer;PlanNo:integer;DayNo:integer):TList;

implementation

uses Data0, iUtils;
{$R *.dfm}

function  BasicRouteAddTP(RouteID:integer):TList;
var i:integer;
begin
 fmSelectTradePoint:=TfmSelectTradePoint.Create(Application);
 fmSelectTradePoint.DBGridEh1.Columns[1].Title.SortMarker := smUpEh;
 fmSelectTradePoint.DBGridEh1.Col:=2;
 try
 with  fmSelectTradePoint do
  begin
   Result := TList.Create;
   quTradePoint.MacroByName('_where').AsString:= ' TradePointNo not in (select TradePointNo from BasicRoutesTP where RouteId=:RouteId) ';
   quTradePoint.MacroByName('_OrderBy').AsString:= ' TradePointName' ;
   quTradePoint.Prepare;
   quTradePoint.ParamByName('RouteID').AsInteger:= RouteID;
   quTradePoint.Open;
   if ShowModal=mrOK then
    begin
      for i:=0 to DBGridEh1.SelectedRows.Count-1 do
        begin
          quTradePoint.Bookmark:=DBGridEh1.SelectedRows[i];
          Result.Add(TTradePoint.Create(quTradePointTradePointNo.AsInteger,quTradePointTradePointName.AsString,quTradePointAddress.AsString));
        end;
    end;
  end;

 finally
 fmSelectTradePoint.quTradePoint.Close;
 fmSelectTradePoint.Free;
 end;
end;

function  SupplyPlanAddTP(RouteID:integer;PlanNo:integer;DayNo:integer):TList;
var i:integer;
begin
 fmSelectTradePoint:=TfmSelectTradePoint.Create(Application);
 fmSelectTradePoint.DBGridEh1.Columns[1].Title.SortMarker := smUpEh;
 fmSelectTradePoint.DBGridEh1.Col:=2;
 try
 with  fmSelectTradePoint do
  begin
   Result := TList.Create;
   quTradePoint.MacroByName('_where').AsString:= ' TradePointNo not in (select TradePointNo from SupplyPlanDetail where RouteId=:RouteId and SupplyPlanNo=:PlanNo and PlanDayNo=:DayNo) and TradePointNo in (select TradePointNo from BasicRoutesTP where RouteId=:RouteId)' ;
   quTradePoint.MacroByName('_OrderBy').AsString:= ' TradePointName' ;
   quTradePoint.Prepare;
   quTradePoint.ParamByName('RouteID').AsInteger:= RouteID;
   quTradePoint.ParamByName('PlanNo').AsInteger:= PlanNo;
   quTradePoint.ParamByName('DayNo').AsInteger:= DayNo;
   quTradePoint.Open;
   if ShowModal=mrOK then
    begin
      for i:=0 to DBGridEh1.SelectedRows.Count-1 do
        begin
          quTradePoint.Bookmark:=DBGridEh1.SelectedRows[i];
          Result.Add(TTradePoint.Create(quTradePointTradePointNo.AsInteger,quTradePointTradePointName.AsString,quTradePointAddress.AsString));
        end;
    end;
  end;

 finally
 fmSelectTradePoint.quTradePoint.Close;
 fmSelectTradePoint.Free;
 end;
end;


constructor TTradePoint.Create(No: integer; Name: string; Address: string);
begin
  TradePointNo := No;
  TradePointName := Name;
  Address := Address;
end;

procedure TfmSelectTradePoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmSelectTradePoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmSelectTradePoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quTradePoint, DBGridEh1, ACol, 'TradePointNo', quTradePointTradePointNo.AsInteger);
end;

end.
