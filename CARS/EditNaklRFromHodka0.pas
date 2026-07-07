unit EditNaklRFromHodka0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ActnList,
  ComCtrls, ToolWin, StdCtrls;

type
  TfmEditNaklRFromHodka = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton7: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acEdit: TAction;
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    spDataEditNaklRFromHodka: TStoredProc;
    spDataEditNaklRFromHodkaPointName: TStringField;
    spDataEditNaklRFromHodkaPostName: TStringField;
    spDataEditNaklRFromHodkaAddress: TStringField;
    spDataEditNaklRFromHodkaNameTovar: TStringField;
    spDataEditNaklRFromHodkaKolNakl: TBCDField;
    spDataEditNaklRFromHodkaKolFact: TBCDField;
    dsDataEditNaklRFromHodka: TDataSource;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    spDataEditNaklRFromHodkaPointNo: TSmallintField;
    spDataEditNaklRFromHodkaPostNo: TSmallintField;
    spDataEditNaklRFromHodkaTovarNo: TSmallintField;
    spDataEditNaklRFromHodkaAddressNo: TSmallintField;
    spEditNaklRFromHodka: TStoredProc;
    quWork: TQuery;
    Memo1: TMemo;
    spEditNaklRFromHodkaMessage: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
  private
    { Private declarations }
    HodkaNo: integer;
  public
    { Public declarations }
  end;

var
  fmEditNaklRFromHodka: TfmEditNaklRFromHodka;
  procedure EditNaklRFromHodka(HodkaNo1 : integer);

implementation

uses Data0, Hodka0;

{$R *.dfm}
procedure EditNaklRFromHodka(HodkaNo1 : integer);
begin
 fmEditNaklRFromHodka := TfmEditNaklRFromHodka.Create(Application);
 try
  with fmEditNaklRFromHodka do
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT ISNULL(EnableEditNaklRFromHodka,0) Enable FROM Users WHERE UserNo = :UserNo');
   quWork.ParamByName('UserNo').AsInteger:= data0.UserNo;
   quWork.Open;
   acEdit.Enabled := quWork.FieldByName('Enable').AsBoolean;
   quWork.Close;

   HodkaNo:=HodkaNo1;
   spDataEditNaklRFromHodka.ParamByName('@HodkaNo').AsInteger := HodkaNo;
   spDataEditNaklRFromHodka.Open;
   ShowModal;
  end;
 finally
  fmEditNaklRFromHodka.spDataEditNaklRFromHodka.Close;
  fmEditNaklRFromHodka.quWork.Close;
  fmEditNaklRFromHodka.Free;
 end;

end;





procedure TfmEditNaklRFromHodka.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEditNaklRFromHodka.acEditExecute(Sender: TObject);
begin
 try
  spDataEditNaklRFromHodka.First;
  While not spDataEditNaklRFromHodka.Eof do
    begin
     spEditNaklRFromHodka.Close;
     spEditNaklRFromHodka.ParamByName('@HodkaNo').AsInteger:= HodkaNo;
     spEditNaklRFromHodka.ParamByName('@PointNo').AsInteger:= spDataEditNaklRFromHodkaPointNo.AsInteger;
     spEditNaklRFromHodka.ParamByName('@PostNo').AsInteger:= spDataEditNaklRFromHodkaPostNo.AsInteger;
     spEditNaklRFromHodka.ParamByName('@AddressNo').AsInteger:= spDataEditNaklRFromHodkaAddressNo.AsInteger;
     spEditNaklRFromHodka.ParamByName('@TovarNo').AsInteger:= spDataEditNaklRFromHodkaTovarNo.AsInteger;
     spEditNaklRFromHodka.ParamByName('@KolFact').AsCurrency:= spDataEditNaklRFromHodkaKolFact.AsCurrency;
     spEditNaklRFromHodka.ParamByName('@UserNo').AsInteger:= Data0.UserNo;
     spEditNaklRFromHodka.Open;
     spEditNaklRFromHodka.First;
     While not spEditNaklRFromHodka.Eof do
      begin
        memo1.Lines.Add(spEditNaklRFromHodkaMessage.AsString);
        spEditNaklRFromHodka.Next;
      end;

     spDataEditNaklRFromHodka.Next;
    end;
 finally
  spEditNaklRFromHodka.Close;
//  spDataEditNaklRFromHodka.Close;
  fmHodki.quHodkaM.Close;
  fmHodki.quHodkaM.Open;
  fmHodki.quHodkaM.Locate('HodkaNo',HodkaNo,[]);
 end;
end;

end.
