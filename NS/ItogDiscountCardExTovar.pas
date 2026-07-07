unit ItogDiscountCardExTovar;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ToolWin, ComCtrls,ItogDiscountCardExGroup,
  ActnList;


type
  TfmItogDiscountCardExTovar = class(TForm)
    ToolBar1: TToolBar;
    RxDBGrid1: TRxDBGrid;
    spItogDiscountCardExTovar: TStoredProc;
    dsItogDiscountCardExTovar: TDataSource;
    ToolButton2: TToolButton;
    spItogDiscountCardExTovarNameTovar: TStringField;
    spItogDiscountCardExTovarTovarNo: TSmallintField;
    spItogDiscountCardExTovarC: TBCDField;
    spItogDiscountCardExTovarS: TBCDField;
    ActionList1: TActionList;
    acExit: TAction;
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
  SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmItogDiscountCardExTovar: TfmItogDiscountCardExTovar;

  procedure pItogDiscountCardExTovar(RParamForDiscountCard:TRParamForDiscountCard);

implementation
uses data, ItogDiscountCardEx0;

{$R *.DFM}

procedure pItogDiscountCardExTovar(RParamForDiscountCard:TRParamForDiscountCard);
begin
 fmItogDiscountCardExTovar:=TfmItogDiscountCardExTovar.Create(Application);
 try
 with fmItogDiscountCardExTovar do
  begin
   with spItogDiscountCardExTovar do
      begin
       Close;
       ParamByName('@DateBegin').AsDate:=fmItogDiscountCardEx.DateBegin;
       ParamByName('@DateEnd').AsDate:=fmItogDiscountCardEx.DateEnd;
       ParamByName('@DiscountCardNo').AsString:=RParamForDiscountCard.BarCodeNo;
       ParamByName('@DiscountGroupNo').AsInteger:=fmItogDiscountCardExGroup.spItogDiscountCardExGroupDiscountGroupNo.asInteger;
       Open;
      end;
   Caption := RParamForDiscountCard.Name + ' № '+ RParamForDiscountCard.CardNo+' группа: ' + fmItogDiscountCardExGroup.spItogDiscountCardExGroupDiscountGroupName.AsString;
   ShowModal;
  end;
 finally
    fmItogDiscountCardExTovar.Free;
 end;

end;

procedure TfmItogDiscountCardExTovar.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmItogDiscountCardExTovar.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var Found:boolean;
begin
 if (Key in Data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[0].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if RxDBGrid1.Columns[1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  fmItogDiscountCardExTovar.SearchString:='';
end;

procedure TfmItogDiscountCardExTovar.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

end.
