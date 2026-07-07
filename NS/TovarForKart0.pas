unit TovarForKart0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls, db;

type
  TfmTovarForKart = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    bbKart: TBitBtn;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbKartClick(Sender: TObject);
  private
    { Private declarations }
   SearchString:string;
  public
    { Public declarations }
  end;

var
  fmTovarForKart: TfmTovarForKart;
  procedure TovarForKart;
implementation

uses KartTovarPere0, data;

{$R *.DFM}
procedure TovarForKart;
begin
 fmTovarForKart:=TfmTovarForKart.Create(Application);
 try
 dmDataModule.quMonopolVidNo.Open;
 dmDataModule.quCompany.Open;
 dmDataModule.quVidTov.Open;
 dmDataModule.quTovar.Open;
 fmTovarForKart.RxDBGrid1.Col:=3;
 fmTovarForKart.ShowModal;
 finally
 dmDataModule.quTovar.Close;
 dmDataModule.quMonopolVidNo.Close;
 dmDataModule.quCompany.Close;
 dmDataModule.quVidTov.Close;
 fmTovarForKart.Free;
 end;
end;
procedure TfmTovarForKart.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: begin
              bbKart.Click;
             end;
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

procedure TfmTovarForKart.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if (Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9']) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not dmDataModule.quTovar.Locate('NameTovar',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmTovarForKart.bbKartClick(Sender: TObject);
begin
 KartTovarPere(0,dmDataModule.quTovarTovarNo.AsInteger,0);
end;

end.
