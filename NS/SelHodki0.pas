unit SelHodki0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, Grids, DBGridEh, ExtCtrls;

type
  TfmSelHodki0 = class(TForm)
    quHodki: TQuery;
    Panel1: TPanel;
    Panel2: TPanel;
    DBGridEh1: TDBGridEh;
    quHodkiNom: TIntegerField;
    quHodkiCarName: TStringField;
    dsHodki: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quHodkiHodkaNo: TIntegerField;
    quHodkiDateHodka: TDateTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelHodki0: TfmSelHodki0;

function SelectHodki(DateBegin, DateEnd : TDateTime; Expeditor:integer; ExpeditorName : string):integer;
implementation

{$R *.DFM}

function SelectHodki(DateBegin, DateEnd : TDateTime; Expeditor:integer; ExpeditorName : string):integer;
begin
 Result := -1;

  fmSelHodki0:= TfmSelHodki0.Create(Application);
  try
   with fmSelHodki0 do
    begin
     fmSelHodki0.Caption := 'Ходки по экспедитору '+ ExpeditorName;
     quHodki.ParamByName('ExpeditorNo').AsInteger := Expeditor;
     quHodki.ParamByName('DateBegin').AsDate := DateBegin;
     quHodki.ParamByName('DateEnd').AsDate := DateEnd;
     quHodki.Open;
     if not quHodki.IsEmpty then
     if fmSelHodki0.ShowModal = mrOk then Result := quHodkiHodkaNo.AsInteger;
    end;
  finally
   fmSelHodki0.quHodki.Close;
   fmSelHodki0.Free;
  end;


end;


end.
