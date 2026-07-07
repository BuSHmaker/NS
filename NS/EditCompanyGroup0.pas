unit EditCompanyGroup0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db;

type
  TfmEditCompanyGroup = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    deCompanyGroupNo: TDBEdit;
    deCompanyGroupName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditCompanyGroup: TfmEditCompanyGroup;
  procedure EditCompanyGroup;
implementation

uses data;

{$R *.DFM}
procedure EditCompanyGroup;
begin
 fmEditCompanyGroup:=TfmEditCompanyGroup.Create(Application);
 try
 if fmEditCompanyGroup.ShowModal=mrOk then
  begin
   if dmDataModule.quCompanyGroup.State in [dsInsert,dsEdit] then
    dmDataModule.quCompanyGroup.Post;
  end
 else
  begin
   if dmDataModule.quCompanyGroup.State in [dsInsert,dsEdit] then
    dmDataModule.quCompanyGroup.Cancel;
  end;
 finally
 fmEditCompanyGroup.Free;
 end;
end;

end.
