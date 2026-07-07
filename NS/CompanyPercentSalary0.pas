unit CompanyPercentSalary0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, DB, DBTables, RxQuery, ComCtrls, ToolWin, Grids,
  DBGrids, RXDBCtrl;

type
  TfmCompanyPercentSalary = class(TForm)
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    quCompanyPercentSalary: TRxQuery;
    dsCompanyPercentSalary: TDataSource;
    ActionList1: TActionList;
    quCompanyPercentSalaryCompanyNo: TSmallintField;
    quCompanyPercentSalaryCompanyName: TStringField;
    quCompanyPercentSalaryColnPriceNo0: TBCDField;
    quCompanyPercentSalaryColnPriceNo1: TBCDField;
    quCompanyPercentSalaryColnPriceNo2: TBCDField;
    quCompanyPercentSalaryColnPriceNo3: TBCDField;
    quCompanyPercentSalaryColnPriceNo4: TBCDField;
    quCompanyPercentSalaryColnPriceNo5: TBCDField;
    quCompanyPercentSalaryColnPriceNo6: TBCDField;
    quCompanyPercentSalaryColnPriceNo7: TBCDField;
    quCompanyPercentSalaryColnPriceNo8: TBCDField;
    acExit: TAction;
    ToolButton1: TToolButton;
    quUpdateCompanyPercentSalary: TQuery;
    UpdateSQL1: TUpdateSQL;
    quCompanyPercentSalaryColnPriceNo9: TBCDField;
    quCompanyPercentSalaryColnPriceNo10: TBCDField;
    quCompanyPercentSalaryColnPriceNo11: TBCDField;
    quCompanyPercentSalaryColnPriceNo12: TBCDField;
    quCompanyPercentSalaryColnPriceNo13: TBCDField;
    quCompanyPercentSalaryColnPriceNo14: TBCDField;
    quCompanyPercentSalaryColnPriceNo15: TBCDField;
    quCompanyPercentSalaryColnPriceNo16: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure quCompanyPercentSalaryColnPriceNo0Change(Sender: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmCompanyPercentSalary: TfmCompanyPercentSalary;
  procedure CompanyPercentSalary;
implementation

uses data;

{$R *.dfm}
procedure CompanyPercentSalary;
//var
// i,p:integer;
begin
 fmCompanyPercentSalary:=TfmCompanyPercentSalary.Create(Application);
 try
 with fmCompanyPercentSalary do
  begin
   RxDBGrid1.ReadOnly:=data.CodeAccess>2;
   quCompanyPercentSalary.Open;
   dmDataModule.quColnPrice.Open;
   dmDataModule.quColnPrice.First;
   while not dmDataModule.quColnPrice.Eof do
    begin
     if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
      begin
       with RxDBGrid1.Columns.Add do
        begin
         FieldName:='ColnPriceNo'+dmDataModule.quColnPriceColnPriceNo.AsString;
         Title.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;
         Width:=65;
        end;
      end;
     dmDataModule.quColnPrice.Next;
    end;

   {for i:=0 to RxDBGrid1.Columns.Count-1 do
    begin
     p:=Pos('ColnPriceNo',RxDBGrid1.Columns[i].FieldName);
     if p>0 then
      begin
        if dmDataModule.quColnPrice.Locate('ColnPriceNo',Copy(RxDBGrid1.Columns[i].FieldName,p+11,2),[]) then
         RxDBGrid1.Columns[i].Title.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;
      end;
    end;}
   fmCompanyPercentSalary.ShowModal;
  end;
 finally
 fmCompanyPercentSalary.quCompanyPercentSalary.Close;
 end;
end;

procedure TfmCompanyPercentSalary.acExitExecute(Sender: TObject);
begin
 fmCompanyPercentSalary.Close;
end;

procedure TfmCompanyPercentSalary.quCompanyPercentSalaryColnPriceNo0Change(
  Sender: TField);
begin
 quUpdateCompanyPercentSalary.ParamByName('CompanyNo').AsInteger:=quCompanyPercentSalaryCompanyNo.AsInteger;
 quUpdateCompanyPercentSalary.ParamByName('PercentSalary').AsCurrency:=Sender.AsCurrency;
 quUpdateCompanyPercentSalary.ParamByName('ColnPriceNo').AsString:=Copy(Sender.FieldName,12,2);
 quUpdateCompanyPercentSalary.ExecSQL;
end;

procedure TfmCompanyPercentSalary.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean; 
begin
 if (Key in data.SearchSet) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive]);
   except
   Found:=False;
   end;
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmCompanyPercentSalary.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if ssCtrl in Shift then Key:=0;
            end;
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:begin
             if quCompanyPercentSalary.State=dsEdit then
              begin
               quCompanyPercentSalary.Post;
              end;
            end;
 end;
end;

end.
