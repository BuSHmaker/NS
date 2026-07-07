unit SelNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

const
    _DeltaHieght = 30;
type TRetSelHodka=record
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     CarNo   :integer;
     DriverNo :integer;
     ExpeditorNo :integer;
     OKPO : string;
     Act : Boolean;
     RouteNo : integer;
end;

type
  TfmSelectNakl = class(TForm)
    Bevel1: TBevel;
    GroupBox1: TGroupBox;
    cbDate: TCheckBox;
    cbCars: TCheckBox;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    cbExpeditor: TCheckBox;
    cbDriver: TCheckBox;
    cbPost: TCheckBox;
    cbAct: TCheckBox;
    cbRoute: TCheckBox;
    procedure cbCarsClick(Sender: TObject);
    procedure cbDateClick(Sender: TObject);
    procedure cbExpeditorClick(Sender: TObject);
    procedure cbDriverClick(Sender: TObject);
    procedure cbPostClick(Sender: TObject);
    procedure cbActClick(Sender: TObject);
    procedure cbRouteClick(Sender: TObject);
  private
    RetSelHodka : TRetSelHodka;
    { Private declarations }
{     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     CarsNo   :integer;
     DriverNo :integer;
     ExpeditorNo :integer;
     OKPO : string;}
  public
    { Public declarations }
  end;
{type TRetSelNakl=record
     DateBegin:TDateTime;
     DateEnd  :TDateTime;
     CarsNo   :integer;
     DriverNo :integer;
     ExpeditorNo :integer;
     OKPO : string;
end;               }
var
  fmSelectNakl: TfmSelectNakl;
  function SelectForReport : TRetSelHodka;
  function SelectNakl:TRetSelHodka;
  function SelectForReportRoute : TRetSelHodka;

implementation

uses GetDate0, Cars0, Expeditors0, Drivers0 , SelectPostOKPO0, uBasicRoutes;

{$R *.DFM}
function SelectForReport : TRetSelHodka;
begin
 fmSelectNakl:=TfmSelectNakl.Create(Application);
 with fmSelectNakl do
   begin
     RetSelHodka.DateBegin:=0;
     RetSelHodka.DateEnd:=0;
     RetSelHodka.CarNo:=0;
     RetSelHodka.DriverNo:=0;
     RetSelHodka.ExpeditorNo:=0;
     RetSelHodka.OKPO:='';
     RetSelHodka.Act:=False;
     RetSelHodka.RouteNo:=0;
     cbPost.Visible := False;
     cbAct.Visible  := False;
     cbRoute.Visible:= False;
     GroupBox1.Height:= GroupBox1.Height- 3*_DeltaHieght+10;
     Bevel1.Height:= Bevel1.Height- 3*_DeltaHieght+10;
     fmSelectNakl.Height := fmSelectNakl.Height - 3*_DeltaHieght+10;
     bbOK.Top := bbOK.Top - 3*_DeltaHieght+10;
     bbCancel.Top := bbCancel.Top - 3*_DeltaHieght+10;
    end;
 try
 if fmSelectNakl.ShowModal = mrOk then
  begin
   Result := fmSelectNakl.RetSelHodka;
  end
  else  Result.CarNo:=-1;
 finally
 fmSelectNakl.Free;
 end;
end;

function SelectForReportRoute : TRetSelHodka;
begin
 fmSelectNakl:=TfmSelectNakl.Create(Application);
 with fmSelectNakl do
   begin
     RetSelHodka.DateBegin:=0;
     RetSelHodka.DateEnd:=0;
     RetSelHodka.CarNo:=0;
     RetSelHodka.DriverNo:=0;
     RetSelHodka.ExpeditorNo:=0;
     RetSelHodka.OKPO:='';
     RetSelHodka.Act:=False;
     RetSelHodka.RouteNo:=0;
     cbPost.Visible := False;
     cbAct.Visible  := False;
     cbDriver.Visible:= False;
     cbCars.Visible := False;
     cbExpeditor.Visible := False;

     
     cbRoute.Top:= cbRoute.Top - 4*_DeltaHieght;
     GroupBox1.Height:= GroupBox1.Height- 4*_DeltaHieght;
     Bevel1.Height:= Bevel1.Height- 4*_DeltaHieght;
     fmSelectNakl.Height := fmSelectNakl.Height - 4*_DeltaHieght;
     bbOK.Top := bbOK.Top - 4*_DeltaHieght;
     bbCancel.Top := bbCancel.Top - 4*_DeltaHieght;
    end;
 try
 if fmSelectNakl.ShowModal = mrOk then
  begin
   Result := fmSelectNakl.RetSelHodka;
  end
  else  Result.RouteNo:=-1;
 finally
 fmSelectNakl.Free;
 end;
end;


function SelectNakl:TRetSelHodka;
begin
 fmSelectNakl:=TfmSelectNakl.Create(Application);
 with fmSelectNakl do
   begin
     RetSelHodka.DateBegin:=0;
     RetSelHodka.DateEnd:=0;
     RetSelHodka.CarNo:=0;
     RetSelHodka.DriverNo:=0;
     RetSelHodka.ExpeditorNo:=0;
     RetSelHodka.OKPO:='';
     RetSelHodka.Act:=False;

     cbRoute.Visible:= False;
     GroupBox1.Height:= GroupBox1.Height- _DeltaHieght;
     Bevel1.Height:= Bevel1.Height- _DeltaHieght;
     fmSelectNakl.Height := fmSelectNakl.Height - _DeltaHieght;
     bbOK.Top := bbOK.Top - _DeltaHieght;
     bbCancel.Top := bbCancel.Top - _DeltaHieght;
   end;
 try
 if fmSelectNakl.ShowModal = mrOk then
  begin
   Result := fmSelectNakl.RetSelHodka;
  end
  else  Result.CarNo:=-1;
 finally
 fmSelectNakl.Free;
 end;
end;

procedure TfmSelectNakl.cbCarsClick(Sender: TObject);
var
 RetCars:TRetCars;
begin
 if cbCars.Checked then
  begin
   RetCars:=Cars(True,0);
   RetSelHodka.CarNo:=RetCars.CarNo;
  end
 else
  RetSelHodka.CarNo:=0;
 if RetSelHodka.CarNo=0 then cbCars.Checked:=False;
end;

procedure TfmSelectNakl.cbDateClick(Sender: TObject);
var
 Period:TPeriodDate;
begin
 if cbDate.Checked then
  begin
   Period:=ZapDate(2);
   fmSelectNakl.RetSelHodka.DateBegin:=Period[1];
   fmSelectNakl.RetSelHodka.DateEnd:=Period[2];
   if Period[1]=0 then
    begin
     fmSelectNakl.RetSelHodka.DateBegin:=0;
     fmSelectNakl.RetSelHodka.DateEnd:=0;
     cbDate.Checked:=False;
    end;
  end
 else
  begin
   fmSelectNakl.RetSelHodka.DateBegin:=0;
   fmSelectNakl.RetSelHodka.DateEnd:=0;
  end;
end;

procedure TfmSelectNakl.cbExpeditorClick(Sender: TObject);
var
 RetExpeditor:TRetExpeditor;
begin
 if cbExpeditor.Checked then
  begin
   RetExpeditor:=Expeditors(True);
   RetSelHodka.ExpeditorNo:=RetExpeditor.ExpeditorNo;
  end
 else
   begin
    RetSelHodka.ExpeditorNo:=0;
    cbExpeditor.Checked:=False;
   end;
end;

procedure TfmSelectNakl.cbDriverClick(Sender: TObject);
var
 RetDriver:TRetDriver;
begin
 if cbDriver.Checked then
  begin
   RetDriver:=Drivers(True);
   RetSelHodka.DriverNo:=RetDriver.DriverNo;
  end
 else
   begin
    RetSelHodka.DriverNo:=0;
    cbDriver.Checked:=False;
   end;
end;

procedure TfmSelectNakl.cbPostClick(Sender: TObject);
begin
 if cbPost.Checked then
  begin
   RetSelHodka.OKPO := SelectPostOKPO;
   if RetSelHodka.OKPO = '' then cbPost.Checked :=False;
  end
 else
   begin
    RetSelHodka.OKPO := '';
    cbPost.Checked := False;
   end;
end;

procedure TfmSelectNakl.cbActClick(Sender: TObject);
begin
 RetSelHodka.Act := cbAct.Checked;
end;

procedure TfmSelectNakl.cbRouteClick(Sender: TObject);
var
 RetRoute:TRoute;
begin
 if cbRoute.Checked then
  begin
   RetRoute:=BasicRoutes(True);
   RetSelHodka.RouteNo:=RetRoute.RouteId;
  end
 else
   begin
    RetSelHodka.RouteNo:=0;
    cbRoute.Checked:=False;
   end;

end;

end.
