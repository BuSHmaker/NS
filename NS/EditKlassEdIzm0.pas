unit EditKlassEdIzm0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, db, Mask, DBCtrls;

type
  TfmEditKlassEdIzm = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    deKlassNo: TDBEdit;
    deKlassName: TDBEdit;
    deSymbolUkr: TDBEdit;
    Label3: TLabel;
    deSymbolWord: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditKlassEdIzm: TfmEditKlassEdIzm;
  procedure EditKlassEdIzm;

implementation
uses data;

{$R *.dfm}

procedure EditKlassEdIzm;
begin
 fmEditKlassEdIzm:=TfmEditKlassEdIzm.Create(Application);
 try
 if fmEditKlassEdIzm.ShowModal=mrOk then
  begin
   if dmDataModule.quKlassEdIzm.State in [dsInsert,dsEdit] then
    dmDataModule.quKlassEdIzm.Post;
  end
 else
  begin
   if dmDataModule.quKlassEdIzm.State in [dsInsert,dsEdit] then
    dmDataModule.quKlassEdIzm.Cancel;
  end;
 finally
 fmEditKlassEdIzm.Free;
 end;
end;

end.
