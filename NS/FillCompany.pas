unit FillCompany;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, RxMemDS, Grids, DBGridEh, StdCtrls, Buttons, ExtCtrls;

type
  TfmFillCompanyTPReCulcKeof = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridEh1: TDBGridEh;
    mdCompany: TRxMemoryData;
    dsCompany: TDataSource;
    mdCompanyCompanyNo: TIntegerField;
    mdCompanyCompanyName: TStringField;
    mdCompanyKoef: TFloatField;
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
        SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmFillCompanyTPReCulcKeof: TfmFillCompanyTPReCulcKeof;
  procedure FillCompanyTPReCulcKeof(TPReCulcKeofNo : integer);

implementation
uses  data_ptp,iutils;
{$R *.dfm}
procedure FillCompanyTPReCulcKeof(TPReCulcKeofNo : integer);
var SQLStr : string;
begin
 fmFillCompanyTPReCulcKeof:= TfmFillCompanyTPReCulcKeof.Create(Application);
   with DataProject_ptp,fmFillCompanyTPReCulcKeof do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('SELECT c.CompanyNo, c.CompanyName,  Koef as Koef FROM [Company] c join (select t.CompanyNo, max(rckd.ReCulcKoef) Koef from TPReCulcKoefDetail rckd join Tovar t on rckd.TovarNo = t.TovarNo where TPReCulcKoefNo = '+IntToStr(TPReCulcKeofNo)+' Group by t.CompanyNo) as n on n.CompanyNo = c.CompanyNo Order by  c.CompanyName');
     quWork.Open;
     mdCompany.Open;
     mdCompany.LoadFromDataSet(quWork,quWork.RecordCount,lmAppend);
     mdCompany.SortOnFields('CompanyName');
 try
   if fmFillCompanyTPReCulcKeof.ShowModal = mrOk then
   begin
     //quWork.Close;
     //quWork.SQL.Clear;
     //quWork.SQL.Add('delete from TPReCulcKoefDetail where  TPReCulcKoefNo = '+IntToStr(TPReCulcKeofNo));
     //quWork.ExecSQL;
     mdCompany.First;
     while not mdCompany.Eof do
       begin
        quWork.Close;
        quWork.SQL.Clear;
        SQLStr := 'update rckd set ReCulcKoef = '+StringReplace(mdCompanyKoef.AsString, ',','.',[rfReplaceAll])+' from TPReCulcKoefDetail rckd join Tovar t on t.TovarNo = rckd.TovarNo and t.CompanyNo = '+mdCompanyCompanyNo.AsString+' where rckd.TPReCulcKoefNo='+IntToStr(TPReCulcKeofNo);
        quWork.SQL.Add(SQLStr);
        quWork.ExecSQL;
{
        spFillCompanyToTPReCulcKoef.ParamByName('@TPReCulcKoefNo').AsInteger:=TPReCulcKeofNo;
        spFillCompanyToTPReCulcKoef.ParamByName('@CompanyNo').AsInteger:=mdCompanyCompanyNo.AsInteger;
        spFillCompanyToTPReCulcKoef.ParamByName('@Koef').AsFloat:=mdCompanyKoef.AsFloat;
        spFillCompanyToTPReCulcKoef.ExecProc;
}
        mdCompany.Next;
       end;
   end;

 finally
   fmFillCompanyTPReCulcKeof.Free;
 end;
 end;
 end;
   procedure TfmFillCompanyTPReCulcKeof.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
if DBGridEh1.Col = 1 then
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmFillCompanyTPReCulcKeof.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

end.
