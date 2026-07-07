unit SelectDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type TRSelectDemand = record
                       DateBegin:TDateTime;
                       DateEnd  :TDateTime;
                       OKPO     :string;
                       Points   :string;
                      end;
  TfmSelectDemand = class(TForm)
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cbPeriod: TCheckBox;
    cbPoints: TCheckBox;
    cbPost: TCheckBox;
    procedure cbPostClick(Sender: TObject);
    procedure cbPointsClick(Sender: TObject);
    procedure cbPeriodClick(Sender: TObject);
  private
    { Private declarations }
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     OKPO     :string;
     Points   :string;
  public
    { Public declarations }
  end;

var
  fmSelectDemand: TfmSelectDemand;
function SelectDemand:TRSelectDemand;

implementation

uses SelectPost1, SelectPoints0, GetDate0;

{$R *.dfm}
function SelectDemand:TRSelectDemand;
begin
  fmSelectDemand:=TfmSelectDemand.Create(Application);
  fmSelectDemand.DateBegin :=0;
  fmSelectDemand.DateEnd   :=0;
  fmSelectDemand.OKPO      :='-1';
  fmSelectDemand.Points    :='';
 try
 if fmSelectDemand.ShowModal=mrOk then
  begin
   Result.DateBegin := fmSelectDemand.DateBegin;
   Result.DateEnd   := fmSelectDemand.DateEnd;
   Result.OKPO      := fmSelectDemand.OKPO;
   Result.Points    := fmSelectDemand.Points;
  end else Result.Points :='-1';
 finally
   fmSelectDemand.Free;
 end;
end;


procedure TfmSelectDemand.cbPostClick(Sender: TObject);
var RecPost : TRecPost;
begin
 if cbPost.Checked then
  begin
   RecPost := SelectPostWithOKPO('(1)');
   OKPO:=RecPost.OKPO;
  end
 else OKPO:='-1';

 if OKPO='-1' then cbPost.Checked:=False;
end;

procedure TfmSelectDemand.cbPointsClick(Sender: TObject);
begin
 if cbPoints.Checked then
  begin
   Points:=SelectPoints;
  end
 else Points:='';

 if Points='' then cbPoints.Checked:=False;

end;

procedure TfmSelectDemand.cbPeriodClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 if cbPeriod.Checked then
  begin
   Period:=ZapDate(4);
   fmSelectDemand.DateBegin:=Period[1];
   fmSelectDemand.DateEnd:=Period[2];
   if Period[1]=0 then
    begin
     fmSelectDemand.DateBegin:=0;
     fmSelectDemand.DateEnd:=0;
     cbPeriod.Checked:=False;
    end;
  end
 else
  begin
   fmSelectDemand.DateBegin:=0;
   fmSelectDemand.DateEnd:=0;
  end;
end;

end.
