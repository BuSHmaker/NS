unit EditVidTov0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, Mask, db;

type
  TfmEditVidTov = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deVidNo: TDBEdit;
    deVidName: TDBEdit;
    cbPrintToPrice: TDBCheckBox;
    cbSpirt: TDBCheckBox;
    cbPrintAkziz: TDBCheckBox;
    cbPodval: TDBCheckBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    deCodeUKT: TDBEdit;
    DBCheckBox1: TDBCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditVidTov: TfmEditVidTov;
  procedure EditVidTov;
implementation

uses data;

{$R *.DFM}

procedure EditVidTov;
begin
 fmEditVidTov:=TfmEditVidTov.Create(Application);
 try
 if fmEditVidTov.ShowModal=mrOk then
  begin
   if dmDataModule.quVidTov.State in [dsInsert,dsEdit] then
    dmDataModule.quVidTov.Post;
  end
 else
  begin
   if dmDataModule.quVidTov.State in [dsInsert,dsEdit] then
    dmDataModule.quVidTov.Cancel;
  end
 finally
 fmEditVidTov.Free;
 end;
end;
end.
