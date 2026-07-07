unit SelectOrderDateForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ToolEdit, ExtCtrls;

type
  TfmSelectOrderDate = class(TForm)
    Panel2: TPanel;
    dtedFor: TDateEdit;
    dtedDate1: TDateEdit;
    Label1: TLabel;
    dtedDate2: TDateEdit;
    rbtnPeriod: TRadioButton;
    rbtnFor: TRadioButton;
    btnShow: TButton;
    btnCancel: TButton;
    procedure rbtnForClick(Sender: TObject);
    procedure rbtnPeriodClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnShowClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectOrderDate: TfmSelectOrderDate;

  function ShowSelectOrderDateForm(ALeft, ATop: Integer; var Date1, Date2: TDateTime): Boolean;

implementation

{$R *.DFM}

function ShowSelectOrderDateForm(ALeft, ATop: Integer; var Date1, Date2: TDateTime): Boolean;
begin
  Result:= False;
  with TfmSelectOrderDate.Create(Application) do
    try
      Left:= ALeft;
      Top:=  ATop;
      if ShowModal = mrOK then
      begin
        if rbtnFor.Checked then
        begin
          Date1:= dtedFor.Date;
          Date2:= dtedFor.Date;
        end;
        if rbtnPeriod.Checked then
        begin
          Date1:= dtedDate1.Date;
          Date2:= dtedDate2.Date;
        end;
        Result:= True;
      end;
    finally
      Free;
    end;
end;

procedure TfmSelectOrderDate.rbtnForClick(Sender: TObject);
begin
  dtedDate1.Color:= clBtnFace;
  dtedDate2.Color:= clBtnFace;
  dtedDate1.Enabled:= False;
  dtedDate2.Enabled:= False;
  dtedFor.Color:= clWindow;
  dtedFor.Enabled:= True;
  dtedFor.SetFocus;
end;

procedure TfmSelectOrderDate.rbtnPeriodClick(Sender: TObject);
begin
  dtedFor.Color:= clBtnFace;
  dtedFor.Enabled:= False;
  dtedDate1.Color:= clWindow;
  dtedDate2.Color:= clWindow;
  dtedDate1.Enabled:= True;
  dtedDate2.Enabled:= True;
  dtedDate1.SetFocus;
end;

procedure TfmSelectOrderDate.FormShow(Sender: TObject);
begin
  dtedFor.Date:= Date();
  dtedFor.SetFocus;
end;

procedure TfmSelectOrderDate.btnShowClick(Sender: TObject);
begin
  if rbtnFor.Checked then
  begin
    if (dtedFor.Date = 0)then
      MessageDlg('Введено не верное значение даты. Повторите ввод', mtError, [mbOK], 0)
    else
      ModalResult:= mrOK;
  end;
  if rbtnPeriod.Checked then
  begin
    if (dtedDate1.Date = 0) OR (dtedDate2.Date = 0) then
      MessageDlg('Введено не верное значение даты. Повторите ввод', mtError, [mbOK], 0)
    else
      ModalResult:= mrOK;
  end;
end;

end.
