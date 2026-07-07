unit qrList0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrList = class(TQuickRep)
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLDriver: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel_19: TQRLabel;
    QRLabel_20: TQRLabel;
    QRLabel_21: TQRLabel;
    QRLabel_22: TQRLabel;
    QRLabel_23: TQRLabel;
    QRLabel_18: TQRLabel;
    QRLabel_WorkMode: TQRLabel;
    QRLabel16: TQRLabel;
    procedure qrListBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel8Print(sender: TObject; var Value: String);
    procedure QRDBText3Print(sender: TObject; var Value: String);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QRLabel9Print(sender: TObject; var Value: String);
    procedure QRLabel10Print(sender: TObject; var Value: String);
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLDriverPrint(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel14Print(sender: TObject; var Value: String);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel_19Print(sender: TObject; var Value: String);
    procedure QRLabel_23Print(sender: TObject; var Value: String);
    procedure QRLabel_22Print(sender: TObject; var Value: String);
    procedure QRLabel_21Print(sender: TObject; var Value: String);
    procedure QRLabel_20Print(sender: TObject; var Value: String);
    procedure QRLabel_18Print(sender: TObject; var Value: String);
    procedure QRLabel_WorkModePrint(sender: TObject; var Value: String);
    procedure QRLabel16Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrList: TqrList;

implementation

uses List, Utils;


{$R *.DFM}
function IsValidTime(Value:string):boolean;
begin
 try
  StrToDateTime(Value);
  Result:=True;
 except
  Result:=False;
 end;
end;

procedure TqrList.qrListBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
 Year, Month, Day: Word;
 Hour, Min, Sec, MSec: Word;
begin
 DecodeDate(fmList.quHodkaMDateHodka.AsDateTime,Year,Month,Day);
 QRLabel1.Caption:=format('%2d',[Day]);
 QRLabel2.Caption:=MonthToString(Month,True);
 QRLabel3.Caption:=format('%d',[Year]);
 if not IsValidTime(fmList.EditTimeBegin.Text) then
  begin
   QRLabel4.Caption:='';
   QRLabel5.Caption:='';
  end
 else
  begin
   DecodeTime(StrToDateTime(fmList.EditTimeBegin.Text),Hour,Min,Sec,MSec);
   QRLabel4.Caption:=format('%.2d',[Hour]);
   QRLabel5.Caption:=format('%.2d',[Min]);
  end;
 if not IsValidTime(fmList.EditTimeEnd.Text) then
  begin
   QRLabel6.Caption:='';
   QRLabel7.Caption:='';
  end
 else
  begin
   DecodeTime(StrToDateTime(fmList.EditTimeEnd.Text),Hour,Min,Sec,MSec);
   QRLabel6.Caption:=format('%.2d',[Hour]);
   QRLabel7.Caption:=format('%.2d',[Min]);
  end;

  
end;

procedure TqrList.QRLabel8Print(sender: TObject; var Value: String);
var
 Hour, Min, Sec, MSec: Word;
begin
 {DecodeTime((dmDataModule.taListsTimeField16_1.AsDateTime-dmDataModule.taListsTimeField15_1.AsDateTime),Hour,Min,Sec,MSec);
 Value:=format('%.2d:%.2d',[Hour,Min]);}
 Value:='';
end;

procedure TqrList.QRDBText3Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditKmBegin.Text;
end;

procedure TqrList.QRDBText4Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditKmEnd.Text;
end;

procedure TqrList.QRLabel9Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditPetrolMark.Text;
end;

procedure TqrList.QRLabel10Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditPetrolGiven.Text;
end;

procedure TqrList.QRLabel11Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditPetrolBegin.Text;
end;

procedure TqrList.QRLabel12Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditPetrolEnd.Text;
end;

procedure TqrList.QRLDriverPrint(sender: TObject; var Value: String);
begin
 Value:=fmList.EditDriver.Text;
end;

procedure TqrList.QRLabel13Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_14.Text;
end;

procedure TqrList.QRLabel14Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_15.Text;
end;

procedure TqrList.QRLabel15Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_16.Text;
end;

procedure TqrList.QRLabel_19Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_19.Text;
end;

procedure TqrList.QRLabel_23Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_23.Text;
end;

procedure TqrList.QRLabel_22Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_22.Text;
end;

procedure TqrList.QRLabel_21Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_21.Text;
end;

procedure TqrList.QRLabel_20Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_20.Text;
end;

procedure TqrList.QRLabel_18Print(sender: TObject; var Value: String);
begin
 Value:=fmList.Edit_18.Text;
end;

procedure TqrList.QRLabel_WorkModePrint(sender: TObject;
  var Value: String);
begin
 Value:=fmList.EditWorkMode.Text;
end;

procedure TqrList.QRLabel16Print(sender: TObject; var Value: String);
begin
 Value:=fmList.EditCar.Text;
end;

end.
