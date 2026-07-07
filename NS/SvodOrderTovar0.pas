unit SvodOrderTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  DBGridEh, DBSumLst;

type
  TfmSvodOrderTovar = class(TForm)
    quOrderD: TQuery;
    dsOrderD: TDataSource;
    RxDBGrid1: TDBGridEh;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    quWork: TQuery;
    quOrderDNaklNo: TIntegerField;
    quOrderDNom: TStringField;
    quOrderDKolToNakl: TBCDField;
    quOrderDKol: TBCDField;
    quOrderDName: TStringField;
    UpdateOrderD: TUpdateSQL;
    quOrderDRasNo: TSmallintField;
    Panel2: TPanel;
    Label1: TLabel;
    quOrderDCategorName: TStringField;
    quOrderDKolB: TBCDField;
    quOrderDKolToNaklB: TBCDField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSvodOrderTovar: TfmSvodOrderTovar;
  procedure SvodOrderTovar(TovarNo:SmallInt;DateNakl:TDate);
implementation

uses NaklR0, data;

{$R *.DFM}
procedure SvodOrderTovar(TovarNo:SmallInt;DateNakl:TDate);
begin
 fmSvodOrderTovar:=TfmSvodOrderTovar.Create(Application);
 try
 with fmSvodOrderTovar do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameTovar from Tovar where TovarNo=:TovarNo');
   quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
   quWork.Open;
   fmSvodOrderTovar.Caption:=quWork.FieldByName('NameTovar').AsString;
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select SUM(Kol) Kol from Ostatok,Sklads where TovarNo=:TovarNo and Ostatok.SkladNo=Sklads.SkladNo and Sklads.Priority>0');
   quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
   quWork.Open;
   Label1.Caption:=format('Остаток : %.3n',[quWork.FieldByName('Kol').AsFloat]);
   quWork.Close;

   quOrderD.ParamByName('DateNakl').AsDate:=DateNakl;
   quOrderD.ParamByName('TovarNo').AsSmallInt:=TovarNo;
   quOrderD.Open;
   RxDBGrid1.Col:=5;
   if fmSvodOrderTovar.ShowModal=mrOk then
    dmDataModule.dbDatabase.ApplyUpdates([quOrderD]);
  end;
 finally
 fmSvodOrderTovar.quOrderD.Close;
 fmSvodOrderTovar.Free;
 end;
end;

procedure TfmSvodOrderTovar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_ESCAPE then
  begin
   fmSvodOrderTovar.Close;
   fmSvodOrderTovar.ModalResult:=mrCancel;
  end;
end;

end.
