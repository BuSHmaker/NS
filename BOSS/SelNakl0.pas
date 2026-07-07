unit SelNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectNakl = class(TForm)
    Bevel1: TBevel;
    GroupBox1: TGroupBox;
    cbDate: TCheckBox;
    cbPost: TCheckBox;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    procedure cbPostClick(Sender: TObject);
    procedure cbDateClick(Sender: TObject);
  private
    { Private declarations }
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     pOKPO    :string;
  public
    { Public declarations }
  end;
type TRetSelNakl=record
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     OKPO     :string;
end;
var
  fmSelectNakl: TfmSelectNakl;
  function SelectNakl:TRetSelNakl;

implementation

uses SelectPost0, SelectPeriod0;


{$R *.DFM}
function SelectNakl:TRetSelNakl;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 Result.OKPO:='';
 fmSelectNakl:=TfmSelectNakl.Create(Application);
 try
 fmSelectNakl.pOKPO:='';
 if fmSelectNakl.ShowModal=mrOk then
  begin
   Result.DateBegin:=fmSelectNakl.DateBegin;
   Result.DateEnd:=fmSelectNakl.DateEnd;
   Result.OKPO:=fmSelectNakl.pOKPO;
  end;
 finally
 fmSelectNakl.Free;
 end;
end;

procedure TfmSelectNakl.cbPostClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if cbPost.Checked then
  begin
   RetPost:=SelectPost;
   pOKPO:=RetPost.OKPO;
  end
 else
  pOKPO:='';
 if pOKPO='' then cbPost.Checked:=False;
end;

procedure TfmSelectNakl.cbDateClick(Sender: TObject);
var
 Period:TRetPeriod;
begin
 if cbDate.Checked then
  begin
   Period:=SelectPeriod(-1,-1);
   fmSelectNakl.DateBegin:=Period.DateBegin;
   fmSelectNakl.DateEnd:=Period.DateEnd;
   if Period.DateBegin=0 then
    begin
     fmSelectNakl.DateBegin:=0;
     fmSelectNakl.DateEnd:=0;
     cbDate.Checked:=False;
    end;
  end
 else
  begin
   fmSelectNakl.DateBegin:=0;
   fmSelectNakl.DateEnd:=0;
  end;
end;

end.
