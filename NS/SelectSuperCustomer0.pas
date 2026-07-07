unit SelectSuperCustomer0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, Spin, CurrEdit, Mask, ToolEdit, 
  frxDBSet, frxClass;

type
  TfmSelectSuperCustomer = class(TForm)
    deDateBeginPrev: TDateEdit;
    deDateEndPrev: TDateEdit;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    ceSummaBreak: TCurrencyEdit;
    spePercent: TSpinEdit;
    bbCancel: TBitBtn;
    spSelectSuperCustomer: TStoredProc;
    spSelectSuperCustomerPostNo: TSmallintField;
    spSelectSuperCustomerName: TStringField;
    spSelectSuperCustomerSummaPrev: TBCDField;
    spSelectSuperCustomerSummaNow: TBCDField;
    spSelectSuperCustomerSummaDolg: TBCDField;
    spSelectSuperCustomerSummaKOplat: TBCDField;
    bbPrint: TBitBtn;
    frxDBSelectSuperCustomer: TfrxDBDataset;
    dsSelectSuperCustomer: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cbCompany: TCheckBox;
    frxReport1: TfrxReport;
    procedure bbPrintClick(Sender: TObject);
    procedure cbCompanyClick(Sender: TObject);
  private
    Companys : string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectSuperCustomer: TfmSelectSuperCustomer;
  procedure SelectSuperCustomer;
implementation

uses SelectCompany0, data;

{$R *.DFM}

procedure SelectSuperCustomer;
var
 Year,Month,Day:word;
begin
 fmSelectSuperCustomer:=TfmSelectSuperCustomer.Create(Application);
 try
 with fmSelectSuperCustomer do
  begin
   Companys := '';
   DecodeDate(Date(),Year,Month,Day);
   deDateBegin.Date:=EncodeDate(Year,Month,1);
   if Month=12 then
    deDateEnd.Date:=EncodeDate(Year+1,1,1)-1
   else
    deDateEnd.Date:=EncodeDate(Year,Month+1,1)-1;
   if Month=1 then
    begin
     Year:=Year-1;
     Month:=12;
    end
   else
    Month:=Month-1;

   deDateBeginPrev.Date:=EncodeDate(Year,Month,1);
   if Month=12 then
    deDateEndPrev.Date:=EncodeDate(Year+1,1,1)-1
   else
    deDateEndPrev.Date:=EncodeDate(Year,Month+1,1)-1;

   fmSelectSuperCustomer.ShowModal;
  end
 finally
 fmSelectSuperCustomer.spSelectSuperCustomer.Close;
 end;
end;

procedure TfmSelectSuperCustomer.bbPrintClick(Sender: TObject);
begin
 if not cbCompany.Checked then Companys := '';
 spSelectSuperCustomer.ParamByName('@Companys').AsString:=Companys;
 spSelectSuperCustomer.ParamByName('@DateBeginPrev').AsDate:=deDateBeginPrev.Date;
 spSelectSuperCustomer.ParamByName('@DateEndPrev').AsDate:=deDateEndPrev.Date;
 spSelectSuperCustomer.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
 spSelectSuperCustomer.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
 spSelectSuperCustomer.ParamByName('@SummaBreak').AsCurrency:=ceSummaBreak.Value;
 spSelectSuperCustomer.ParamByName('@Percent').AsCurrency:=spePercent.Value;
 Screen.Cursor:=crHourGlass;
 try
 spSelectSuperCustomer.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'SuperCustomer0.fr3');
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;
 Screen.Cursor:=crDefault;
 finally
 spSelectSuperCustomer.Close;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmSelectSuperCustomer.cbCompanyClick(Sender: TObject);
begin
 if cbCompany.Checked then Companys := SelectCompany
                       else Companys := '';
//  if Companys = '' then cbCompany.Checked := False;
end;

end.
