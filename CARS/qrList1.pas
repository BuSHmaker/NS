unit qrList1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrList_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    procedure QRLabel1Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrList_1: TqrList_1;

implementation

uses List;

{$R *.DFM}

procedure TqrList_1.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:='';
 fmList.quHodkaD.First;
 while not fmList.quHodkaD.Eof do
  begin
   Value:=Value+fmList.quHodkaDNom.AsString+', ';
   fmList.quHodkaD.Next;
  end;
 Value[Length(Value)-1]:='.';
end;

end.
