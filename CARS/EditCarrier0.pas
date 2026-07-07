unit EditCarrier0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, DB;

type
  TfmEditCarrier = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deCarrierNo: TDBEdit;
    deCarrierName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deOKPO: TDBEdit;
    Label3: TLabel;
    deAddress: TDBEdit;
    Label4: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditCarrier: TfmEditCarrier;
  procedure EditCarrier;
implementation

uses Carriers0;

{$R *.DFM}

procedure EditCarrier;
begin
 fmEditCarrier:=TfmEditCarrier.Create(Application);
 try
 if fmEditCarrier.ShowModal=mrOk then
  begin
   if fmCarriers.quCarriers.State in [dsInsert,dsEdit] then
    fmCarriers.quCarriers.Post;
  end
 else
  begin
   if fmCarriers.quCarriers.State in [dsInsert,dsEdit] then
    fmCarriers.quCarriers.Cancel;
  end
 finally
 fmEditCarrier.Free;
 end;
end;
end.
