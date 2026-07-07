unit Wait;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls;

type
  TfmWait = class(TForm)
    Panel: TPanel;
    Bevel1: TBevel;
    PanelProgress: TPanel;
    ProgressBar: TProgressBar;
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  fmWait: TfmWait;

procedure StartWait(Max: Integer);
function StepWait: Integer;
procedure StopWait;

implementation

{$R *.DFM}

// Вывод сообщения
procedure StartWait(Max: Integer);
begin
  if (fmWait = nil) then
    begin
      fmWait := TfmWait.Create(nil) ;
      if Max = 0 then
        fmWait.PanelProgress.Visible:= False;
      fmWait.ProgressBar.Max:= Max;
      fmWait.Show ;
      fmWait.Update ;
    end ;
end ;

// Гашение сообщения
procedure StopWait ;
begin
  try
    fmWait.Free ;
  finally
    fmWait:= nil;
  end ;
end ;

function StepWait: Integer;
begin
  try
    fmWait.ProgressBar.StepIt;
    fmWait.Update ;
    Result:= fmWait.ProgressBar.Position;
  except
    Result:= -1;
  end;
end;

initialization
  fmWait := nil ;

end.
