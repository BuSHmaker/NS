unit ZajavaNaPerevezennja0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, frxClass, frxDBSet, DBTables;

type
  TfmZajavaNaPerevezennja = class(TForm)
    spPrintRequest: TStoredProc;
    frxDBDataset1: TfrxDBDataset;
    spPrintRequestPointNo: TSmallintField;
    spPrintRequestPointName: TStringField;
    spPrintRequestAddressOut: TStringField;
    spPrintRequestNamePost: TStringField;
    spPrintRequestAddressPost: TStringField;
    spPrintRequestNomNakl: TStringField;
    spPrintRequestWeight: TBCDField;
    spPrintRequestSummaOut: TBCDField;
    spPrintRequestDistance: TBCDField;
    spPrintRequestExpeditorName: TStringField;
    spPrintRequestNameVidTovar: TStringField;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmZajavaNaPerevezennja: TfmZajavaNaPerevezennja;
  procedure ZajavaNaPerevezennja(HodkaS:string);
implementation

{$R *.dfm}
procedure ZajavaNaPerevezennja(HodkaS:string);
begin
 Screen.Cursor:=crHourGlass;
 fmZajavaNaPerevezennja:=TfmZajavaNaPerevezennja.Create(Application);
 try
 with fmZajavaNaPerevezennja do
  begin
   spPrintRequest.ParamByName('@HodkaS').AsString:=HodkaS;
   spPrintRequest.Open;
   Screen.Cursor:=crDefault;
   frxReport1.LoadFromFile('PrintRequest0.fr3',True);
   frxReport1.ShowReport();
   spPrintRequest.Close;
  end
 finally
 Screen.Cursor:=crDefault;
 fmZajavaNaPerevezennja.Free;
 end;
end;

end.
