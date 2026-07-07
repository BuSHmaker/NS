unit PrognozOplatPeriodPrint0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, DB, RxMemDS, frxDBSet;

type
  TfmPrognozOplatPeriodPrint = class(TForm)
    mdPrognozOplat: TRxMemoryData;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrognozOplatPeriodPrint: TfmPrognozOplatPeriodPrint;
  procedure PrintPlanOplat;
  procedure PrintPlanOplatDetail;

implementation

uses PrognozOplatPeriod0, DBGridEh, Data0;

{$R *.dfm}
procedure PrintPlanOplat;
var
 i:integer;
begin
 fmPrognozOplatPeriodPrint:=TfmPrognozOplatPeriodPrint.Create(Application);
 try
 with fmPrognozOplatPeriodPrint do
  begin
   mdPrognozOplat.FieldDefs.Clear;
   mdPrognozOplat.FieldDefs.Add('DatePlat',ftDate);
   mdPrognozOplat.FieldDefs.Add('SummaPlat',ftBCD,2);
   mdPrognozOplat.Open;
   for i:=0 to fmPrognozOplatPeriod.RxDBGrid2.Columns.Count-1 do
    begin
     if Pos('.',fmPrognozOplatPeriod.RxDBGrid2.Columns[i].FieldName)>0 then
      begin
       if fmPrognozOplatPeriod.RxDBGrid2.Columns[i].Field.AsCurrency<>0 then
        begin
         mdPrognozOplat.Append;
         mdPrognozOplat.FieldByName('DatePlat').AsString:=fmPrognozOplatPeriod.RxDBGrid2.Columns[i].FieldName;
         mdPrognozOplat.FieldByName('SummaPlat').AsCurrency:=fmPrognozOplatPeriod.RxDBGrid2.Columns[i].Field.AsCurrency;
         mdPrognozOplat.Post;
        end;
      end;
    end;

   frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PlanOplat0.fr3',True);
   frxReport1.ShowReport();
  end;
 finally
 fmPrognozOplatPeriodPrint.mdPrognozOplat.Close;
 fmPrognozOplatPeriodPrint.Free;
 end;
end;

procedure TfmPrognozOplatPeriodPrint.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName='PostName' then
  Value:=fmPrognozOplatPeriod.mdPrognozGroup.FieldByName('NamePost').AsString;

 if VarName='DayOfWeek' then
  begin
   Value:=DayOfWeek(mdPrognozOplat.FieldByName('DatePlat').AsDateTime);
  end;

 if VarName='DayDelay' then
  Value:=fmPrognozOplatPeriod.mdPrognozGroup.FieldByName('DayDelay').AsString;

 if VarName='TovarKredit' then
  Value:=fmPrognozOplatPeriod.mdPrognozGroup.FieldByName('TovarKredit').AsString;

 if VarName='FirmName' then
  Value:=GetFirmName;
end;

procedure PrintPlanOplatDetail;
var
 i:integer;
begin
 fmPrognozOplatPeriodPrint:=TfmPrognozOplatPeriodPrint.Create(Application);
 try
 with fmPrognozOplatPeriodPrint do
  begin
   mdPrognozOplat.FieldDefs.Clear;
   mdPrognozOplat.FieldDefs.Add('PointName',ftString,50);
   mdPrognozOplat.FieldDefs.Add('DatePlat',ftDate);
   mdPrognozOplat.FieldDefs.Add('SummaPlat',ftBCD,2);
   mdPrognozOplat.Open;
   fmPrognozOplatPeriod.PageControl1.Tag:=1; //см OnFilter mdPrognoz
   fmPrognozOplatPeriod.mdPrognoz.First;
   while not fmPrognozOplatPeriod.mdPrognoz.Eof do
    begin
     for i:=0 to fmPrognozOplatPeriod.RxDBGrid1.Columns.Count-1 do
      begin
       if Pos('.',fmPrognozOplatPeriod.RxDBGrid1.Columns[i].FieldName)>0 then
        begin
         if fmPrognozOplatPeriod.RxDBGrid1.Columns[i].Field.AsCurrency<>0 then
          begin
           mdPrognozOplat.Append;
           mdPrognozOplat.FieldByName('DatePlat').AsString:=fmPrognozOplatPeriod.RxDBGrid1.Columns[i].FieldName;
           mdPrognozOplat.FieldByName('SummaPlat').AsCurrency:=fmPrognozOplatPeriod.RxDBGrid1.Columns[i].Field.AsCurrency;
           mdPrognozOplat.FieldByName('PointName').AsString:=fmPrognozOplatPeriod.RxDBGrid1.DataSource.DataSet.FieldByName('PointName').AsString;
           mdPrognozOplat.Post;
          end;
        end;
      end;
     fmPrognozOplatPeriod.mdPrognoz.Next;
    end;
   mdPrognozOplat.SortOnFields('DatePlat;PointName');
   frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PlanOplat1.fr3',True);
   frxReport1.ShowReport();
  end;
 finally
 fmPrognozOplatPeriodPrint.mdPrognozOplat.Close;
 fmPrognozOplatPeriodPrint.Free;
 end;
end;

end.
