unit SelPlat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectPlat = class(TForm)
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
     OKPO     :string;
  public
    { Public declarations }
  end;
type TRetSelPlat=record
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     OKPO     :string;
end;
var
  fmSelectPlat: TfmSelectPlat;
  function SelectPlat:TRetSelPlat;

implementation

uses SelectPeriod0, SelectPost0;

{$R *.DFM}
function SelectPlat:TRetSelPlat;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 Result.OKPO:='-';
 fmSelectPlat:=TfmSelectPlat.Create(Application);
 try
 if fmSelectPlat.ShowModal=mrOk then
  begin
   Result.DateBegin:=fmSelectPlat.DateBegin;
   Result.DateEnd:=fmSelectPlat.DateEnd;
   Result.OKPO:=fmSelectPlat.OKPO;
  end;
 finally
 fmSelectPlat.Free;
 end;
end;

procedure TfmSelectPlat.cbPostClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if cbPost.Checked then
  begin
   RetPost:=SelectPost;
   OKPO:=RetPost.OKPO;
  end
 else
  OKPO:='';
 if OKPO='' then cbPost.Checked:=False;
end;

procedure TfmSelectPlat.cbDateClick(Sender: TObject);
var
 Period:TRetPeriod;
begin
 if cbDate.Checked then
  begin
   Period:=SelectPeriod(0,0);
   fmSelectPlat.DateBegin:=Period.DateBegin;
   fmSelectPlat.DateEnd:=Period.DateEnd;
   if Period.DateBegin=0 then
    begin
     fmSelectPlat.DateBegin:=0;
     fmSelectPlat.DateEnd:=0;
     cbDate.Checked:=False;
    end;
  end
 else
  begin
   fmSelectPlat.DateBegin:=0;
   fmSelectPlat.DateEnd:=0;
  end;
end;

end.
