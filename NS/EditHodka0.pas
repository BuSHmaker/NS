unit EditHodka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Mask, DBCtrls, Buttons, DB,
  DBTables, RxQuery;

type
  TfmEditHodka = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deCarName: TDBEdit;
    deDateBegin: TDBEdit;
    deNom: TDBEdit;
    deDateHodka: TDBEdit;
    deDateEnd: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deSpravka: TDBEdit;
    Label6: TLabel;
    lcExpeditorName: TDBLookupComboBox;
    Label7: TLabel;
    quHodkaM: TRxQuery;
    quHodkaMCarName: TStringField;
    quHodkaMCarNo: TSmallintField;
    quHodkaMDateEnd: TDateTimeField;
    quHodkaMDateHodka: TDateTimeField;
    quHodkaMSpravka: TStringField;
    quHodkaMHodkaNo: TIntegerField;
    quHodkaMNom: TIntegerField;
    quHodkaMExpeditorNo: TSmallintField;
    quHodkaMExpeditorName: TStringField;
    quHodkaMDateBegin: TDateTimeField;
    dsHodkaM: TDataSource;
    quExpeditors: TQuery;
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    quWork: TQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditHodka: TfmEditHodka;
  procedure EditHodka(NaklNo:integer);
  function CheckNaklRInHodka(NaklNo:integer):Boolean;
implementation


{$R *.DFM}

procedure EditHodka(NaklNo:integer);
begin
 fmEditHodka:=TfmEditHodka.Create(Application);
 try
 fmEditHodka.quWork.SQL.Clear;
 fmEditHodka.quWork.SQL.Add('select HodkaNo from HodkaD where NaklNo=:NaklNo');
 fmEditHodka.quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
 fmEditHodka.quWork.Open;
 fmEditHodka.quHodkaM.ParamByName('HodkaNo').AsInteger:=fmEditHodka.quWork.FieldByName('HodkaNo').AsInteger;
 fmEditHodka.quWork.Close;
 fmEditHodka.quHodkaM.Open;
 fmEditHodka.ShowModal;
 finally
 fmEditHodka.quHodkaM.Close;
 fmEditHodka.quExpeditors.Close;
 fmEditHodka.Free;
 end;
end;

function CheckNaklRInHodka(NaklNo:integer):Boolean;
begin
 fmEditHodka:=TfmEditHodka.Create(Application);
 Result:=false;
 try
 fmEditHodka.quWork.SQL.Clear;
 fmEditHodka.quWork.SQL.Add('select HodkaNo from HodkaD where NaklNo=:NaklNo');
 fmEditHodka.quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
 fmEditHodka.quWork.Open;
 if fmEditHodka.quWork.RecordCount <> 0 then Result:=true;
 fmEditHodka.quWork.Close;
 finally
 fmEditHodka.quWork.Close;
 fmEditHodka.Free;
 end;

end;

end.
