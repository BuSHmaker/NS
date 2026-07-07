unit EditExpeditor0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, DB;

type
  TfmEditExpeditor = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deExpeditorNo: TDBEdit;
    deExpeditorName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dePhone: TDBEdit;
    Label3: TLabel;
    deDescription: TDBEdit;
    Label4: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditExpeditor: TfmEditExpeditor;
  procedure EditExpeditor;
implementation

uses Expeditors0;

{$R *.DFM}

procedure EditExpeditor;
begin
 fmEditExpeditor:=TfmEditExpeditor.Create(Application);
 try
 if fmEditExpeditor.ShowModal=mrOk then
  begin
   if fmExpeditors.quExpeditors.State in [dsInsert,dsEdit] then
    fmExpeditors.quExpeditors.Post;
  end
 else
  begin
   if fmExpeditors.quExpeditors.State in [dsInsert,dsEdit] then
    fmExpeditors.quExpeditors.Cancel;
  end
 finally
 fmEditExpeditor.Free;
 end;
end;
end.
