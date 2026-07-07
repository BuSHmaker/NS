unit NevipolnZakUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ActnList, Db, DBTables, Grids, DBGridEh, RxMemDS,
  frxDBSet, frxClass, StdCtrls;

type
  TfrmNevipolnZak = class(TForm)
    spOAR2: TStoredProc;
    ActionList1: TActionList;
    AcPrint: TAction;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton7: TToolButton;
    ToolButton2: TToolButton;
    DatBeg: TDateTimePicker;
    DatEnd: TDateTimePicker;
    AcExeck: TAction;
    acExit: TAction;
    dsOARDetail: TDataSource;
    mdOARDetail: TRxMemoryData;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBGridEh1: TDBGridEh;
    DBGridEh2: TDBGridEh;
    mdOAR: TRxMemoryData;
    dsOAR: TDataSource;
    mdOARTovarNo: TIntegerField;
    mdOARTovarName: TStringField;
    mdOARPriceOut: TCurrencyField;
    mdOARKolOrd: TCurrencyField;
    mdOARKolNakl: TCurrencyField;
    mdOARKolRazn: TCurrencyField;
    mdOARDetailPostNo: TIntegerField;
    mdOARDetailPostName: TStringField;
    mdOARDetailTovarNo: TIntegerField;
    mdOARDetailTovarName: TStringField;
    mdOARDetailPriceOut: TCurrencyField;
    mdOARDetailKolOrd: TCurrencyField;
    mdOARDetailKolNakl: TCurrencyField;
    mdOARDetailKolRazn: TCurrencyField;
    mdOARSum: TCurrencyField;
    mdOARDetailSum: TCurrencyField;
    mdOARDetailCompanyName: TStringField;
    mdOARCompanyName: TStringField;
    frxDBOARDetail: TfrxDBDataset;
    mdOARID: TAutoIncField;
    mdOARDetailID: TAutoIncField;
    strFind: TLabel;
    frxDBOAR: TfrxDBDataset;
    mdOARKolLoad: TFloatField;
    mdOARKolAkt: TFloatField;
    mdOARDetailKolLoad: TFloatField;
    mdOARDetailKolAkt: TFloatField;
    mdOARSumAkt: TCurrencyField;
    mdOARDetailSumAkt: TCurrencyField;
    spOAR2PostNo: TSmallintField;
    spOAR2TovarNo: TSmallintField;
    spOAR2KolOrd: TBCDField;
    spOAR2KolLoad: TBCDField;
    spOAR2KolAkt: TBCDField;
    spOAR2KolNakl: TBCDField;
    spOAR2PriceOut: TBCDField;
    spOAR2NameTovar: TStringField;
    spOAR2CompanyName: TStringField;
    spOAR2Name: TStringField;
    spOAR2AddressNo: TSmallintField;
    spOAR2SotrudNo: TSmallintField;
    spOAR2Address: TStringField;
    spOAR2SotrudName: TStringField;
    mdOARDetailAddress: TStringField;
    mdOARDetailSotrudName: TStringField;
    mdOARDetailAddressNo: TIntegerField;
    mdOARDetailSotrudNo: TIntegerField;
    frxReport1: TfrxReport;
    procedure AcExeckExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure AcPrintExecute(Sender: TObject);
    procedure mdOARDetailCalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure mdOARCalcFields(DataSet: TDataSet);
    procedure mdOARDetailFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure mdOARFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNevipolnZak: TfrmNevipolnZak;
  PrintFilter : string;
  Procedure NevipolnZak;

implementation

uses data, NevipolnZakazDetailUnit;

{$R *.DFM}

Procedure NevipolnZak;
Begin
//
Try
 frmNevipolnZak:=TfrmNevipolnZak.Create(Application);
 frmNevipolnZak.ShowModal;
finally
 frmNevipolnZak.Free;
end;
end;

procedure TfrmNevipolnZak.AcExeckExecute(Sender: TObject);
begin
try
 mdOAR.DisableControls;
 mdOARDetail.DisableControls;
 spOAR2.Close;
 spOAR2.ParamByName('@DateBegin').AsDate:=DatBeg.Date;
 spOAR2.ParamByName('@DateEnd').AsDate:=DatEnd.Date;
 spOAR2.Open;
 mdOAR.Close;
 mdOARDetail.Close;
 mdOAR.Open;
 mdOARDetail.Open;
 while not(spOAR2.Eof) do
 Begin
  mdOARDetail.Append;
  mdOARDetailPostNo.AsInteger:=spOAR2.fieldByName('PostNo').AsInteger;
  mdOARDetailTovarNo.AsInteger:=spOAR2.fieldByName('TovarNo').AsInteger;
  mdOARDetailKolLoad.AsCurrency:=spOAR2.fieldByName('KolLoad').AsCurrency;
  mdOARDetailKolAkt.AsCurrency:=spOAR2.fieldByName('KolAkt').AsCurrency;
  mdOARDetailKolNakl.AsCurrency:=spOAR2.fieldByName('KolNakl').AsCurrency;
  mdOARDetailKolOrd.AsCurrency:=spOAR2.fieldByName('KolOrd').AsCurrency;
  mdOARDetailPriceOut.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency;
  mdOARDetailSum.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency*(spOAR2.fieldByName('KolOrd').AsCurrency-spOAR2.fieldByName('KolNakl').AsCurrency);
  mdOARDetailSumAkt.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency*spOAR2.fieldByName('KolAkt').AsCurrency;
  mdOARDetailTovarName.AsString:=spOAR2.fieldByName('NameTovar').AsString;
  mdOARDetailCompanyName.AsString:=spOAR2.fieldByName('CompanyName').AsString;
  mdOARDetailPostName.AsString:=spOAR2.fieldByName('Name').AsString;
  mdOARDetailAddressNo.AsInteger:=spOAR2.fieldByName('AddressNo').AsInteger;
  mdOARDetailAddress.AsString:=spOAR2.fieldByName('Address').AsString;
  mdOARDetailSotrudNo.AsInteger:=spOAR2.fieldByName('SotrudNo').AsInteger;
  mdOARDetailSotrudName.AsString:=spOAR2.fieldByName('SotrudName').AsString;
  mdOARDetail.Post;
  if mdOAR.Locate('TovarNo',spOAR2.fieldByName('TovarNo').AsInteger,[]) then
  Begin
   mdOAR.Edit;
   mdOARKolLoad.AsCurrency:=mdOARKolLoad.AsCurrency+spOAR2.fieldByName('KolLoad').AsCurrency;
   mdOARKolAkt.AsCurrency:=mdOARKolAkt.AsCurrency+spOAR2.fieldByName('KolAkt').AsCurrency;
   mdOARKolNakl.AsCurrency:=mdOARKolNakl.AsCurrency+spOAR2.fieldByName('KolNakl').AsCurrency;
   mdOARKolOrd.AsCurrency:=mdOARKolOrd.AsCurrency+spOAR2.fieldByName('KolOrd').AsCurrency;
   mdOARSum.AsCurrency:=mdOARSum.AsCurrency+(spOAR2.fieldByName('PriceOut').AsCurrency*(spOAR2.fieldByName('KolOrd').AsCurrency-spOAR2.fieldByName('KolNakl').AsCurrency));
   mdOARSumAkt.AsCurrency:=mdOARSumAkt.AsCurrency+spOAR2.fieldByName('PriceOut').AsCurrency*spOAR2.fieldByName('KolAkt').AsCurrency;
   mdOAR.Post;
  end
  else
  begin
   mdOAR.Append;
   mdOARTovarNo.AsInteger:=spOAR2.fieldByName('TovarNo').AsInteger;
   mdOARKolLoad.AsCurrency:=spOAR2.fieldByName('KolLoad').AsCurrency;
   mdOARKolAkt.AsCurrency:=spOAR2.fieldByName('KolAkt').AsCurrency;
   mdOARKolNakl.AsCurrency:=spOAR2.fieldByName('KolNakl').AsCurrency;
   mdOARKolOrd.AsCurrency:=spOAR2.fieldByName('KolOrd').AsCurrency;
   mdOARPriceOut.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency;
   mdOARSumAkt.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency*spOAR2.fieldByName('KolAkt').AsCurrency;
   mdOARSum.AsCurrency:=spOAR2.fieldByName('PriceOut').AsCurrency*(spOAR2.fieldByName('KolOrd').AsCurrency-spOAR2.fieldByName('KolNakl').AsCurrency);
   mdOARTovarName.AsString:=spOAR2.fieldByName('NameTovar').AsString;
   mdOARCompanyName.AsString:=spOAR2.fieldByName('CompanyName').AsString;
   mdOAR.Post;
  end;
  spOAR2.Next;
 end;
 mdOAR.SortOnFields('CompanyName');
 mdOARDetail.SortOnFields('PostName');

finally
 mdOAR.EnableControls;
 mdOARDetail.EnableControls;
end;
end;

procedure TfrmNevipolnZak.acExitExecute(Sender: TObject);
begin
frmNevipolnZak.Close;
end;

procedure TfrmNevipolnZak.AcPrintExecute(Sender: TObject);
var i:integer;
begin
//Print
 Case PageControl1.ActivePageIndex of
      0:Begin
         try
          mdOAR.DisableControls;
          if DBGridEh1.SelectedRows.Count<>0 then
          Begin
           PrintFilter:=',';
           With DBGridEh1.DataSource.DataSet do
           for i:=0 to DBGridEh1.SelectedRows.Count-1 do
           begin
            GotoBookmark(pointer(DBGridEh1.SelectedRows.Items[i]));
            PrintFilter:=PrintFilter+DBGridEh1.DataSource.DataSet.fieldByName('ID').asstring+','
           end;
           mdOAR.OnFilterRecord:=frmNevipolnZak.mdOARFilterRecord;
           mdOAR.Filtered:=true;
          end;
          frxReport1.LoadFromFile(PathFR3+'NevipZak.fr3');
          frxReport1.ShowReport;
         finally
          mdOAR.Filtered:=false;
          mdOAR.OnFilterRecord:=nil;
          mdOAR.EnableControls;
         end;
        end;
      1:Begin
         try
          mdOARDetail.DisableControls;
          if DBGridEh2.SelectedRows.Count<>0 then
          Begin
           PrintFilter:=',';
           With DBGridEh2.DataSource.DataSet do
           for i:=0 to DBGridEh2.SelectedRows.Count-1 do
           begin
            GotoBookmark(pointer(DBGridEh2.SelectedRows.Items[i]));
            PrintFilter:=PrintFilter+DBGridEh2.DataSource.DataSet.fieldByName('ID').AsString+','
           end;
           mdOARDetail.OnFilterRecord:=frmNevipolnZak.mdOARFilterRecord;
           mdOARDetail.Filtered:=true;
          end;
          frxReport1.LoadFromFile(PathFR3+'NevipZakDetail.fr3');
          frxReport1.ShowReport;
         finally
          mdOARDetail.Filtered:=false;
          mdOARDetail.OnFilterRecord:=frmNevipolnZak.mdOARDetailFilterRecord;
          mdOARDetail.EnableControls;
         end;
        end;
 end;
End;

procedure TfrmNevipolnZak.mdOARDetailCalcFields(DataSet: TDataSet);
begin
 mdOARDetailKolRazn.AsCurrency:=mdOARDetailKolOrd.AsCurrency-mdOARDetailKolNakl.AsCurrency;
end;

procedure TfrmNevipolnZak.FormShow(Sender: TObject);
Var y,m,d: Word;
begin
 DatEnd.Date:=Now;
 DecodeDate(Now,y,m,d);
 DatBeg.Date:=StrToDate('01.'+inttostr(m)+'.'+inttostr(y));
 frmNevipolnZak.WindowState:=wsMaximized;
end;

procedure TfrmNevipolnZak.mdOARCalcFields(DataSet: TDataSet);
begin
 mdOARKolRazn.AsCurrency:=mdOARKolOrd.AsCurrency-mdOARKolNakl.AsCurrency;
end;

procedure TfrmNevipolnZak.mdOARDetailFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept:=mdOARDetailTovarNo.AsInteger=mdOARTovarNo.AsInteger;
end;

procedure TfrmNevipolnZak.DBGridEh1DblClick(Sender: TObject);
begin
try
 mdOARDetail.Filtered:=true;
 frmDetail:=TfrmDetail.Create(Application);
 frmDetail.ShowModal;
finally
 mdOARDetail.Filtered:=false;
 frmDetail.Free;
end;
end;

procedure TfrmNevipolnZak.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
((sender as TDBGridEh).DataSource.DataSet as TRxMemoryData).SortOnFields(Column.FieldName,true,false);
end;

procedure TfrmNevipolnZak.mdOARFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=pos(','+DataSet.fieldByName('ID').AsString+',',PrintFilter)<>0;
end;

procedure TfrmNevipolnZak.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if key=#8 then
 Begin
  key:=#0;
  strFind.Caption:=Copy(strFind.Caption,1,Length(strFind.Caption)-1);
 end;
 strFind.caption:=strFind.Caption+key;
 if not (((sender as TDBGridEh).DataSource.DataSet as TRxMemoryData).Locate((Sender as TDBGridEh).Columns.Items[(sender as TDBGridEh).Col-1].FieldName,strFind.Caption,[loCaseInsensitive,loPartialKey]))
 then strFind.Caption:=Copy(strFind.Caption,1,Length(strFind.Caption)-1);

end;

end.
