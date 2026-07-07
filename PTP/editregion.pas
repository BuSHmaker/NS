unit EditRegion;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup;

type
  TfmEditRegion = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    DBText1: TDBText;
    Label3: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditRegion: TfmEditRegion;
   procedure EnterEditRegion;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditRegion;
begin
 fmEditRegion:= TfmEditRegion.Create(Application);
 try
  DataProject.quState.Open;
  PostWithMessage(DataProject.quRegion,fmEditRegion.ShowModal=mrOk);
 finally
  DataProject.quState.Close;
  fmEditRegion.Free;
 end;
end;
end.
