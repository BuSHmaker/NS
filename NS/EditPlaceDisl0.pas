unit EditPlaceDisl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db;

type
  TfmEditPlaceDisl = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dePlaceNo: TDBEdit;
    dePlaceName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlaceDisl: TfmEditPlaceDisl;
  procedure EditPlaceDisl;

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
