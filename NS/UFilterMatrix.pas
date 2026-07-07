unit UFilterMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Buttons, DB, DBTables, RxQuery, ExtCtrls;

type
  TfmFilterMatrix = class(TForm)
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox1: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
     DateBegin, DateEnd: String;
     SotrudNo: Integer;
    { Public declarations }
  end;

var
  fmFilterMatrix: TfmFilterMatrix;

implementation

uses UMatrixEdit, data, UAgentsInMatrix, Sotrud;

{$R *.dfm}

procedure TfmFilterMatrix.RadioButton1Click(Sender: TObject);
begin

    GroupBox1.Visible:=true;
    RadioGroup1.Visible:=false;
    fmFilterMatrix.Height:=fmFilterMatrix.Height+50;

end;

procedure TfmFilterMatrix.RadioButton2Click(Sender: TObject);
var
  Sotrudinfo: TRetSotrud;
begin
  Sotrudinfo:=EditSotrud(true);
  SotrudNo:=Sotrudinfo.SotrudNo;
  fmAgentsInMatrix:=TfmAgentsInMatrix.Create(Application);
  fmAgentsInMatrix.ShowModal;
 // RadioButton2.Checked:=false;
  fmFilterMatrix.Close;

end;

procedure TfmFilterMatrix.BitBtn2Click(Sender: TObject);
begin
   GroupBox1.Visible:=false;
   RadioGroup1.Visible:=true;
   //RadioButton1.Checked:=false;
   fmFilterMatrix.Height:=fmFilterMatrix.Height-50;
end;

procedure TfmFilterMatrix.BitBtn1Click(Sender: TObject);
begin
 DateBegin:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
 DateEnd:=FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
 fmAgentsInMatrix:=TfmAgentsInMatrix.Create(Application);
 fmAgentsInMatrix.ShowModal;
 fmFilterMatrix.Close;

end;

procedure TfmFilterMatrix.FormCreate(Sender: TObject);
begin
 DateTimePicker1.Date:=Date;
 DateTimePicker2.Date:=Date;
end;

end.
