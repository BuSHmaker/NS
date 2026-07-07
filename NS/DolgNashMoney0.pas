unit DolgNashMoney0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons;

type
  TfmDolgNashMoney = class(TForm)
    quPlatP: TQuery;
    dsPlatP: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quPlatPName: TStringField;
    quPlatPSummaDolg: TBCDField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quPlatPPostNo: TSmallintField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;
type
  TRetDolgNashMoney=record
   PostNo:SmallInt;
   NamePost:string;
end;

var
  fmDolgNashMoney: TfmDolgNashMoney;
  function DolgNashMoney:TRetDolgNashMoney;
implementation

uses data;

{$R *.DFM}

function DolgNashMoney:TRetDolgNashMoney;
begin
 Result.PostNo:=0;
 Screen.Cursor:=crHourGlass;
 fmDolgNashMoney:=TfmDolgNashMoney.Create(Application);
 try
 with fmDolgNashMoney do
  begin
   quPlatP.Open;
   Screen.Cursor:=crDefault;
   if fmDolgNashMoney.ShowModal=mrOk then
    begin
     Result.PostNo:=quPlatPPostNo.AsInteger;
     Result.NamePost:=quPlatPName.AsString;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmDolgNashMoney.quPlatP.Close;
 fmDolgNashMoney.Free;
 end;
end;

procedure TfmDolgNashMoney.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmDolgNashMoney.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not quPlatP.Locate('Name',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

end.
