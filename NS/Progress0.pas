unit Progress0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons;

type
  TfmProgress = class(TForm)
    ProgressBar1: TProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure bbCancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Canceled:boolean;
  end;

var
  fmProgress: TfmProgress;

implementation

{$R *.DFM}

procedure TfmProgress.FormCreate(Sender: TObject);
begin
 Canceled:=False;
end;

procedure TfmProgress.bbCancelClick(Sender: TObject);
begin
 Canceled:=True;
end;

end.
