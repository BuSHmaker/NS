unit EditUnit0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, db;

type
  TfmEditUnit = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    deUnitNo: TDBEdit;
    deUnitName: TDBEdit;
    Label3: TLabel;
    deOrder: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditUnit: TfmEditUnit;
  procedure EditUnit;

implementation
uses data;

{$R *.dfm}
procedure EditUnit;
begin
 fmEditUnit:=TfmEditUnit.Create(Application);
 try
 if fmEditUnit.ShowModal=mrOk then
  begin
   if dmDataModule.quUnits.State in [dsInsert,dsEdit] then
    dmDataModule.quUnits.Post;
  end
 else
  begin
   if dmDataModule.quUnits.State in [dsInsert,dsEdit] then
    dmDataModule.quUnits.Cancel;
  end;
 finally
 fmEditUnit.Free;
 end;
end;

end.
