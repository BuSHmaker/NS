unit EditSertificat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ToolEdit;

type
  TRSertificat = record
                  Name : string;
                  dDate : TDate;
                 end;
  TfmEditSertificat = class(TForm)
    edSertificat: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    deSertificat: TDateEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditSertificat: TfmEditSertificat;
procedure EditSertificat(var RSertificat:TRSertificat);

implementation

{$R *.DFM}
procedure EditSertificat(var RSertificat:TRSertificat);
begin
    fmEditSertificat:= TfmEditSertificat.Create(Application);
  try
     fmEditSertificat.edSertificat.Text := RSertificat.Name;
     fmEditSertificat.deSertificat.Date := RSertificat.dDate;
    if fmEditSertificat.ShowModal = mrOk then
      begin
         RSertificat.Name := fmEditSertificat.edSertificat.Text;
         RSertificat.dDate := fmEditSertificat.deSertificat.Date;
      end
      else RSertificat.Name := '';
  finally
    fmEditSertificat.Free;
  end;
end;
end.
