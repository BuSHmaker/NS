unit SelNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, data;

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
     PostNo   :integer;
  public
    { Public declarations }
  end;

var
  fmSelectNakl: TfmSelectNakl;
  function SelectNakl:TRetSelNakl;

implementation

uses GetDate0, post;

{$R *.DFM}
function SelectNakl:TRetSelNakl;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 Result.PostNo:=-1;
 Result.Tara:=False;
 fmSelectNakl:=TfmSelectNakl.Create(Application);
 try
 fmSelectNakl.PostNo:=0;
 if fmSelectNakl.ShowModal=mrOk then
  begin
   Result.DateBegin:=fmSelectNakl.DateBegin;
   Result.DateEnd:=fmSelectNakl.DateEnd;
   Result.PostNo:=fmSelectNakl.PostNo;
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
   RetPost:=EditPost(True,True);
   PostNo:=RetPost.PostNo;
  end
 else
  PostNo:=0;
 if PostNo=0 then cbPost.Checked:=False;
end;

procedure TfmSelectNakl.cbDateClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 if cbDate.Checked then
  begin
   Period:=ZapDate(2);
   fmSelectNakl.DateBegin:=Period[1];
   fmSelectNakl.DateEnd:=Period[2];
   if Period[1]=0 then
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
