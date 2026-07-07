unit EdiHost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, DBGridEh, StdCtrls, Buttons, ExtCtrls,
  DBTables;

type
  TfmEdiHost = class(TForm)
    Panel1: TPanel;
    bbCancel: TBitBtn;
    DBGridEh1: TDBGridEh;
    dsEdiHost: TDataSource;
    quEdiHost: TQuery;
    quWork: TQuery;
    UpdateHost: TUpdateSQL;
    quEdiHostHostNo: TSmallintField;
    quEdiHostHostName: TStringField;
    quEdiHostServer: TStringField;
    quEdiHostUserName: TStringField;
    quEdiHostPassword: TStringField;
    quEdiHostPort: TIntegerField;
    quEdiHostInputDir: TStringField;
    quEdiHostOutputDir: TStringField;
    quEdiHostInUse: TBooleanField;
    quEdiHostDefaultH: TBooleanField;
    quEdiHostCInputDir: TStringField;
    quEdiHostCOutputDir: TStringField;
    procedure quEdiHostBeforePost(DataSet: TDataSet);
    procedure quEdiHostNewRecord(DataSet: TDataSet);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEdiHost: TfmEdiHost;
  procedure EdiHost;

implementation
uses data, EditEdiHost0;
{$R *.dfm}

procedure EdiHost;
begin
 fmEdiHost:=TfmEdiHost.Create(Application);
 try
 fmEdiHost.quEdiHost.Open;
 fmEdiHost.ShowModal;
 finally
 fmEdiHost.quEdiHost.Close;
 fmEdiHost.Free;
 end;

end;

procedure TfmEdiHost.quEdiHostBeforePost(DataSet: TDataSet);
begin
 if quEdiHost.State in [dsInsert] then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(HostNo) HostNo from EdiHost');
   quWork.Open;
   quEdiHostHostNo.AsInteger:=quWork.FieldByName('HostNo').AsInteger+1;
   quWork.Close;
   UpdateHost.Apply(ukInsert);
  end
 else
  UpdateHost.Apply(ukModify);

end;

procedure TfmEdiHost.quEdiHostNewRecord(DataSet: TDataSet);
begin
 quEdiHostInUse.AsBoolean:= false;
 quEdiHostDefaultH.AsBoolean:=false;
end;

procedure TfmEdiHost.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
               quEdiHost.Append;
               EditEdiHost;
            end;
  VK_RETURN: EditEdiHost;
 end;

end;

procedure TfmEdiHost.DBGridEh1DblClick(Sender: TObject);
begin
 EditEdiHost;
end;

end.
