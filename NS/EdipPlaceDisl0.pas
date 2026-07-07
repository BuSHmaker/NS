unit EdipPlaceDisl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls;

type
  TfmEditPlaceDisl = class(TForm)
    Panel1: TPanel;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    dePlaceNo: TDBEdit;
    dePlaceName: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlaceDisl: TfmEditPlaceDisl;
  EditPlaceDisl;

implementation
uses data;

{$R *.dfm}
procedure EditPlaceDisl;
begin
 fmEditPlaceDisl:=TfmEditPlaceDisl.Create(Application);
 try
 if fmEditPlaceDisl.ShowModal=mrOk then
  begin
   if dmDataModule.quPlaceDisl.State in [dsInsert,dsEdit] then
    dmDataModule.quPlaceDisl.Post;
  end
 else
  begin
   if dmDataModule.quPlaceDisl.State in [dsInsert,dsEdit] then
    dmDataModule.quPlaceDisl.Cancel;
  end;
 finally
 fmEditPlaceDisl.Free;
 end;
end;

end.
