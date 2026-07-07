unit DolgNamMoney0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons;

type
  TfmDolgNamMoney = class(TForm)
    quPlatR: TQuery;
    dsPlatR: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quPlatRName: TStringField;
    quPlatRSummaDolg: TBCDField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quPlatRPostNo: TSmallintField;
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
  TRetDolgNamMoney=record
   PostNo:SmallInt;
   NamePost:string;
end;

var
  fmDolgNamMoney: TfmDolgNamMoney;
  function DolgNamMoney:TRetDolgNamMoney;
implementation

uses data;

{$R *.DFM}

function DolgNamMoney:TRetDolgNamMoney;
begin
 Result.PostNo:=0;
 Screen.Cursor:=crHourGlass;
 fmDolgNamMoney:=TfmDolgNamMoney.Create(Application);
 try
 with fmDolgNamMoney do
  begin
   quPlatR.Open;
   Screen.Cursor:=crDefault;
   if fmDolgNamMoney.ShowModal=mrOk then
    begin
     Result.PostNo:=quPlatRPostNo.AsInteger;
     Result.NamePost:=quPlatRName.AsString;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmDolgNamMoney.quPlatR.Close;
 fmDolgNamMoney.Free;
 end;
end;

procedure TfmDolgNamMoney.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmDolgNamMoney.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not quPlatR.Locate('Name',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

end.
