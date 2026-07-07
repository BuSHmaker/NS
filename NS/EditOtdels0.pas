unit EditOtdels0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Mask, DBCtrls, Buttons, Db;

type
  TfmEditOtdels = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deOtdelNo: TDBEdit;
    deOtdelName: TDBEdit;
    Label1: TLabel;
    Label3: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOtdels: TfmEditOtdels;
  procedure EditOtdel;
implementation

uses SelectOtdel0;

{$R *.DFM}
procedure EditOtdel;
begin
 fmEditOtdels:=TfmEditOtdels.Create(Application);
 try
 if fmEditOtdels.ShowModal=mrOk then
  begin
   if fmOtdels.quSklads.State in [dsInsert,dsEdit] then
    fmOtdels.quSklads.Post;
  end
 else
  begin
   if fmOtdels.quSklads.State in [dsInsert,dsEdit] then
    fmOtdels.quSklads.Cancel;
  end;
 finally
 fmEditOtdels.Free;
 end;
end;

end.
