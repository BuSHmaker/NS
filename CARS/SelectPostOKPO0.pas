unit SelectPostOKPO0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, RXDBCtrl, DBTables, StdCtrls, Buttons,
  ExtCtrls;

type
  TfmSelectPostOKPO = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    spSelectPostOKPO: TStoredProc;
    dsSelectPostOKPO: TDataSource;
    RxDBGrid1: TRxDBGrid;
    spSelectPostOKPOOKPO: TStringField;
    spSelectPostOKPOName: TStringField;
    spSelectPostOKPONameLong: TStringField;
    spSelectPostOKPOPhone: TStringField;
    spSelectPostOKPOAddressFact: TStringField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
   SearchString:string;
    { Public declarations }
  end;

var
  fmSelectPostOKPO: TfmSelectPostOKPO;
function SelectPostOKPO : string;
implementation

uses IUtils;

{$R *.dfm}
function SelectPostOKPO : string;
begin

 fmSelectPostOKPO := TfmSelectPostOKPO.Create(Application);
 try
   fmSelectPostOKPO.spSelectPostOKPO.Open;
   if fmSelectPostOKPO.ShowModal = mrOK then
      Result := fmSelectPostOKPO.spSelectPostOKPOOKPO.AsString
      else Result := '';

 finally // wrap up
   fmSelectPostOKPO.spSelectPostOKPO.Close;
   fmSelectPostOKPO.Free;
 end;    // try/finally

end;

procedure TfmSelectPostOKPO.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1, Key,  SearchString, True);
end;

procedure TfmSelectPostOKPO.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

end.
