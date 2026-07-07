unit OrdersPrih0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons, SelPlat0;

type
  TfmOrdersPrih = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOrdersPrih: TfmOrdersPrih;
  procedure OrdersPrih(RetSelPlat:TRetSelPlat);
implementation

uses Data0 ;

{$R *.DFM}

procedure OrdersPrih(RetSelPlat:TRetSelPlat);
var
 TmpSQL:string;
begin
 Screen.Cursor:=crHourGlass;
 fmOrdersPrih:=TfmOrdersPrih.Create(Application);
 try
 with fmOrdersPrih do
  begin
   if RetSelPlat.OKPO<>'' then
    TmpSql:='(PlatPBoss.OKPO='+RetSelPlat.OKPO+')';

   if RetSelPlat.DateBegin>0 then
    begin
     if Length(TmpSQL)>0 then TmpSQL:=TmpSQL+' and ';
      TmpSQL:=TmpSQL+'(DatePlat>=:DateBegin) and (DatePlat<=:DateEnd) ';
    end;

  end;
 finally
 fmOrdersPrih.Free;
 end;
end;

end.
