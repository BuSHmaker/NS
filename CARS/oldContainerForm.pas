unit ContainerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls;

type
  TfmContainer = class(TForm)
    pnContainer: TPanel;
    lbCntCaption: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContainer: TfmContainer;

implementation

{$R *.DFM}

end.
