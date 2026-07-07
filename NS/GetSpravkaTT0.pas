unit GetSpravkaTT0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmGetSpravkaTT = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    edCar: TEdit;
    edDriver: TEdit;
    edSpedition: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edFirstNom: TEdit;
    lbFirstNom: TLabel;
    lbDopNoms: TLabel;
    lbDateInsert: TLabel;
    Label4: TLabel;
    EdPricep: TEdit;
    Label5: TLabel;
    edExpeditor: TEdit;
    edDopNoms: TEdit;
    procedure edFirstNomChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravkaTT: TfmGetSpravkaTT;

implementation

{$R *.DFM}

procedure TfmGetSpravkaTT.edFirstNomChange(Sender: TObject);
begin
 bbOk.Enabled:=(edFirstNom.Text<>'');  
end;

end.
