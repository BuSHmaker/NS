unit SelAct0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectAct = class(TForm)
    Bevel1: TBevel;
    GroupBox1: TGroupBox;
    cbDate: TCheckBox;
    cbTovarSklad: TCheckBox;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    cbTaraSklad: TCheckBox;
    procedure cbTovarSkladClick(Sender: TObject);
    procedure cbDateClick(Sender: TObject);
    procedure cbTaraSkladClick(Sender: TObject);
  private
    { Private declarations }
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     OtdelNo   :integer;
     TaraOtdelNo   :integer;
  public
    { Public declarations }
  end;
type TRetSelAct=record
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     OtdelNo   :integer;
     TaraOtdelNo   :integer;
     ActNo : integer;
end;
var
  fmSelectAct: TfmSelectAct;
  function SelectAct:TRetSelAct;

implementation

uses GetDate0, SelectSklad0, SelectSkladTara0 ;

{$R *.DFM}
function SelectAct:TRetSelAct;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 Result.OtdelNo:=-1;
 Result.ActNo := 0;
 Result.TaraOtdelNo:=0;
 fmSelectAct:=TfmSelectAct.Create(Application);
 try
 if fmSelectAct.ShowModal=mrOk then
  begin
   Result.DateBegin:=fmSelectAct.DateBegin;
   Result.DateEnd:=fmSelectAct.DateEnd;
   Result.OtdelNo:=fmSelectAct.OtdelNo;
   Result.TaraOtdelNo:=fmSelectAct.TaraOtdelNo;
  end;
 finally
 fmSelectAct.Free;
 end;
end;

procedure TfmSelectAct.cbTovarSkladClick(Sender: TObject);
var
 RetSklad:TRetSklad;
begin
 if cbTovarSklad.Checked then
  begin
   RetSklad:=SelectSklad;
   OtdelNo:=RetSklad.SkladNo;
  end
 else
  OtdelNo:=0;
 if OtdelNo=0 then cbTovarSklad.Checked:=False;
end;

procedure TfmSelectAct.cbDateClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 if cbDate.Checked then
  begin
   Period:=ZapDate(2);
   fmSelectAct.DateBegin:=Period[1];
   fmSelectAct.DateEnd:=Period[2];
   if Period[1]=0 then
    begin
     fmSelectAct.DateBegin:=0;
     fmSelectAct.DateEnd:=0;
     cbDate.Checked:=False;
    end;
  end
 else
  begin
   fmSelectAct.DateBegin:=0;
   fmSelectAct.DateEnd:=0;
  end;
end;

procedure TfmSelectAct.cbTaraSkladClick(Sender: TObject);
var
 RetSkladTara: TRetSkladTara;
begin
 if cbTaraSklad.Checked then
  begin
   RetSkladTara:=SelectSkladTara;
   TaraOtdelNo:=RetSkladTara.OtdelNo;
  end
 else
  TaraOtdelNo:=0;
 if TaraOtdelNo=0 then cbTaraSklad.Checked:=False;
end;

end.
