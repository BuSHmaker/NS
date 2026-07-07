unit EditDriver0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db;

type
  TfmEditDriver = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDriverNo: TDBEdit;
    deDriverName: TDBEdit;
    dePhone: TDBEdit;
    deAddress: TDBEdit;
    deDescription: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditDriver: TfmEditDriver;
  procedure EditDriver;
implementation

uses Data0;

{$R *.DFM}
procedure EditDriver;
begin
 fmEditDriver:=TfmEditDriver.Create(Application);
 try
 if fmEditDriver.ShowModal=mrOk then
  begin
   if dmDataModule.quDrivers.State in [dsInsert,dsEdit] then
    dmDataModule.quDrivers.Post;
  end
 else
  begin
   if dmDataModule.quDrivers.State in [dsInsert,dsEdit] then
    dmDataModule.quDrivers.Cancel;
  end
 finally
 fmEditDriver.Free;
 end;
end;

end.
