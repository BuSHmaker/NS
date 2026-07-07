unit HistoryKoreshok0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, Buttons;

type
  TfmHistoryKoreshok = class(TForm)
    BitBtn1: TBitBtn;
    Label1: TLabel;
    DBText1: TDBText;
    Label2: TLabel;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmHistoryKoreshok: TfmHistoryKoreshok;
procedure   HistoryKoreshok;

implementation

uses Koreshok0, DB;

{$R *.dfm}
procedure   HistoryKoreshok;
begin
  fmHistoryKoreshok:= TfmHistoryKoreshok.Create(Application);
 try
   fmHistoryKoreshok.Caption := fmHistoryKoreshok.Caption +' № '+fmKoreshok.quKoreshokKoreshokNo.AsString+' от '+ fmKoreshok.quKoreshokDateKoreshok.AsString;
   fmHistoryKoreshok.ShowModal;
 finally
   fmHistoryKoreshok.Free;
 end;


end;

end.
