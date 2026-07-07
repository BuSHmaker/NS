unit DolgMany;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls;

type
  TfmDolgMany = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolgMany: TQuery;
    dsDolgMany: TDataSource;
    quDolgManyDatePlat: TDateTimeField;
    quDolgManyNom: TIntegerField;
    quDolgManyTipName: TStringField;
    quDolgManyName: TStringField;
    quDolgManySpravka: TStringField;
    quDolgManySumma: TBCDField;
    quDolgManySummaDolg: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDolgMany: TfmDolgMany;
  procedure ShowDolgMany(tip:integer);
implementation

uses data;

{$R *.DFM}
procedure ShowDolgMany(tip:integer);
begin
 fmDolgMany:=TfmDolgMany.Create(Application);
 try
 fmDolgMany.quDolgMany.SQL.Clear;
 if Tip=1 then
  fmDolgMany.quDolgMany.SQL.Add('select PlatP.DatePlat,PlatP.Summa,PlatP.SummaDolg,PlatP.Spravka, '+
                                '       PlatP.Nom,TipNakl.TipName,Post.Name      '+
                                'from PlatP join Post on (PlatP.PostNo=Post.PostNo) '+
                                '           join TipNakl on (PlatP.Buh=TipNakl.TipNo) '+
                                'where (SummaDolg>0)                            ')
 else
  fmDolgMany.quDolgMany.SQL.Add('select PlatR.DatePlat,PlatR.Summa,PlatR.SummaDolg,PlatR.Spravka, '+
                                '       PlatR.Nom,TipNakl.TipName,Post.Name      '+
                                'from PlatR join Post on (PlatR.PostNo=Post.PostNo) '+
                                '           join TipNakl on (PlatR.Buh=TipNakl.TipNo) '+
                                'where (SummaDolg>0)                            ');
 fmDolgMany.quDolgMany.Open;
 fmDolgMany.ShowModal;
 finally
 fmDolgMany.quDolgMany.Close;
 fmDolgMany.Free;
 end;
end;

end.
