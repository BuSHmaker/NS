unit EditFinCentre0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, Db;

type
  TfmEditFinCentre = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bb: TBitBtn;
    deFinCentreNo: TDBEdit;
    deFinCentreName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditFinCentre: TfmEditFinCentre;
  procedure EditFinCentre;
implementation

uses data;

{$R *.dfm}
procedure EditFinCentre;
begin
 fmEditFinCentre:=TfmEditFinCentre.Create(Application);
 try
 if fmEditFinCentre.ShowModal=mrOk then
  begin
   if dmDataModule.quFinCentre.State in [dsInsert,dsEdit] then
    dmDataModule.quFinCentre.Post;
  end
 else
  begin
   if dmDataModule.quFinCentre.State in [dsInsert,dsEdit] then
    dmDataModule.quFinCentre.Cancel;
  end;
 finally
 fmEditFinCentre.Free;
 end;
end;

end.
