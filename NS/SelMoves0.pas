unit SelMoves0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, data, SelNakl0;

type
  TfmSelMoves = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    cbPost: TCheckBox;
    cbDate: TCheckBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    procedure cbPostClick(Sender: TObject);
    procedure cbDateClick(Sender: TObject);
  private
    { Private declarations }
    PostNo:integer;
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;


var
  fmSelMoves: TfmSelMoves;
  function SelMoves:TRetSelNakl;
implementation

uses Post0, GetDate0;

{$R *.DFM}
function SelMoves:TRetSelNakl;
begin
 Result.PostNo:=-1;
 fmSelMoves:=TfmSelMoves.Create(Application);
 try
 if fmSelMoves.ShowModal =mrOk then
  begin
   Result.PostNo:=fmSelMoves.PostNo;
   Result.DateBegin:=fmSelMoves.DateBegin;
   Result.DateEnd:=fmSelMoves.DateEnd;
  end;
 finally
 fmSelMoves.Free;
 end;
end;

procedure TfmSelMoves.cbPostClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if cbPost.Checked then
  RetPost:=Post(True);
 PostNo:=RetPost.PostNo;
 if PostNo=0 then
  cbPost.Checked:=False;
end;

procedure TfmSelMoves.cbDateClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 DateBegin:=Period[1];
 DateEnd:=Period[2];
 if DateBegin=0 then  cbDate.Checked:=False;
end;

end.
