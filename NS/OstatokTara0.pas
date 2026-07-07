unit OstatokTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls,
  Buttons, frxClass, frxDBSet;

type
  TfmOstatokTara = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RxDBGrid1: TRxDBGrid;
    quOstatokTara: TRxQuery;
    dsOstatokTara: TDataSource;
    quOstatokTaraTaraNo: TSmallintField;
    quOstatokTaraPrice: TBCDField;
    quOstatokTaraKol: TBCDField;
    quOstatokTaraNameTara: TStringField;
    bbExit: TBitBtn;
    cbOtdelNo: TComboBox;
    Label1: TLabel;
    bbPrint: TBitBtn;
    frxDBOstatokTara: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure cbOtdelNoChange(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure bbPrintClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOstatokTara: TfmOstatokTara;
  procedure OstatokTara;
implementation

uses data;

{$R *.DFM}
procedure OstatokTara;
begin
 fmOstatokTara:=TfmOstatokTara.Create(Application);
 try
 with fmOstatokTara do
  begin
   dmDataModule.quSkladsTara.Open;

   dmDataModule.quSkladsTara.First;
   cbOtdelNo.Items.Clear;
   while not dmDataModule.quSkladsTara.Eof do
    begin
     cbOtdelNo.Items.AddObject(dmDataModule.quSkladsTaraNameOtdel.AsString,TObject(dmDataModule.quSkladsTaraOtdelNo.AsInteger));
     dmDataModule.quSkladsTara.Next;
    end;
   fmOstatokTara.cbOtdelNo.ItemIndex:=0;
   fmOstatokTara.cbOtdelNoChange(nil);
   fmOstatokTara.ShowModal;
  end;
 finally
 fmOstatokTara.quOstatokTara.Close;
 fmOstatokTara.Free;
 end
end;

procedure TfmOstatokTara.cbOtdelNoChange(Sender: TObject);
begin
 quOstatokTara.Close;
 quOstatokTara.ParamByName('OtdelNo').AsInteger:=Integer(cbOtdelNo.Items.Objects[cbOtdelNo.ItemIndex]);
 quOstatokTara.Open;
end;

procedure TfmOstatokTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='SkladName' then
  begin
   ParValue:=cbOtdelNo.Text;
  end;
end;

procedure TfmOstatokTara.bbPrintClick(Sender: TObject);
begin
 quOstatokTara.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'OstatokTara0.fr3');
 frxReport1.ShowReport;
 finally
 quOstatokTara.EnableControls;
 end;
end;

end.
