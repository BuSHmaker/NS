unit EditPost0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls,data, Db;

type
  TfmEditPost1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Label3: TLabel;
    dePostNo: TDBEdit;
    dePostName: TDBEdit;
    deOKPO: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPost1: TfmEditPost1;
  procedure EditPost;
implementation

uses Post0;

{$R *.DFM}
procedure EditPost;
begin
 fmEditPost1:=TfmEditPost1.Create(Application);
 try
 if fmEditPost1.ShowModal=mrOk then
  begin
   if fmPost1.quPostKassa.State in [dsEdit,dsInsert] then
    fmPost1.quPostKassa.Post;
  end
 else
  begin
   if fmPost1.quPostKassa.State in [dsEdit,dsInsert] then
    fmPost1.quPostKassa.Cancel;
  end;
 finally
 fmEditPost1.Free;
 end;
end;

end.
