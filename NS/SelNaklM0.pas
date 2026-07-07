unit SelNaklM0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectNaklM = class(TForm)
    Bevel1: TBevel;
    GroupBox1: TGroupBox;
    cbDate: TCheckBox;
    cbPostOut: TCheckBox;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    cbPostIn: TCheckBox;
    procedure cbPostOutClick(Sender: TObject);
    procedure cbDateClick(Sender: TObject);
    procedure cbPostInClick(Sender: TObject);
  private
    { Private declarations }
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     PostNoIn :integer;
     PostNoOut:integer;
     pTara    :boolean;
  public
    { Public declarations }
  end;
type TRetSelNaklM=record
     DateBegin  :TDateTime;
     DateEnd    :TDateTime;
     PostNoIn   :integer;
     PostNoOut  :integer;
end;
var
  fmSelectNaklM: TfmSelectNaklM;
  function SelectNaklM(Tara:boolean):TRetSelNaklM;

implementation

uses GetDate0, post, data, SelectOtdel0, SelectSkladTara0;

{$R *.DFM}
function SelectNaklM(Tara:boolean):TRetSelNaklM;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 Result.PostNoIn:=-1;
 Result.PostNoOut:=-1;
 fmSelectNaklM:=TfmSelectNaklM.Create(Application);
 try
 fmSelectNaklM.PostNoIn:=0;
 fmSelectNaklM.PostNoOut:=0;
 fmSelectNaklM.pTara:=Tara;
 if fmSelectNaklM.ShowModal=mrOk then
  begin
   Result.DateBegin:=fmSelectNaklM.DateBegin;
   Result.DateEnd:=fmSelectNaklM.DateEnd;
   Result.PostNoIn:=fmSelectNaklM.PostNoIn;
   Result.PostNoOut:=fmSelectNaklM.PostNoOut;
  end;
 finally
 fmSelectNaklM.Free;
 end;
end;

procedure TfmSelectNaklM.cbPostOutClick(Sender: TObject);
var
 RetSkladTara:TRetSkladTara;
begin
 if cbPostOut.Checked then
  begin
   if pTara then
    begin
     RetSkladTara:=SelectSkladTara;
     PostNoOut:=RetSkladTara.OtdelNo;
    end
   else
    begin
     PostNoOut:=SelectOtdel(True);
    end;
  end
 else
  PostNoOut:=0;

 if PostNoOut=0 then cbPostOut.Checked:=False;
end;

procedure TfmSelectNaklM.cbDateClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 if cbDate.Checked then
  begin
   Period:=ZapDate(2);
   fmSelectNaklM.DateBegin:=Period[1];
   fmSelectNaklM.DateEnd:=Period[2];
   if Period[1]=0 then
    begin
     fmSelectNaklM.DateBegin:=0;
     fmSelectNaklM.DateEnd:=0;
     cbDate.Checked:=False;
    end;
  end
 else
  begin
   fmSelectNaklM.DateBegin:=0;
   fmSelectNaklM.DateEnd:=0;
  end;
end;

procedure TfmSelectNaklM.cbPostInClick(Sender: TObject);
var
 RetSkladTara:TRetSkladTara;
begin
 if cbPostIn.Checked then
  begin
   if pTara then
    begin
     RetSkladTara:=SelectSkladTara;
     PostNoIn:=RetSkladTara.OtdelNo;
    end
   else
    PostNoIn:=SelectOtdel(True);
  end
 else
  PostNoIn:=0;
 if PostNoIn=0 then cbPostIn.Checked:=False;
end;

end.
