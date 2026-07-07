unit ReportsMerchNew0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, RxMemDS;

type
  TfmReportsMerchNew = class(TForm)
    spPlatPByPostCompany: TStoredProc;
    spPlatPByPostCompanyName: TStringField;
    spPlatPByPostCompanyCompanyName: TStringField;
    spPlatPByPostCompanyCompanyNo: TSmallintField;
    spPlatPByPostCompanySummaOplat: TBCDField;
    spPlatPByPostCompanySummaOplatV: TBCDField;
    frxDBDataset1: TfrxDBDataset;
    spPlatPByPostCompanyDetail: TStoredProc;
    frxDBDataset2: TfrxDBDataset;
    spPlatPByPostCompanyDetailDatePlat: TDateTimeField;
    spPlatPByPostCompanyDetailDateNakl: TDateTimeField;
    spPlatPByPostCompanyDetailNom: TIntegerField;
    spPlatPByPostCompanyDetailCompanyName: TStringField;
    spPlatPByPostCompanyDetailSummaOplat: TBCDField;
    spPlatPByPostCompanyDetailSummaPlatP: TBCDField;
    spPlatPByPostCompanyDetailSummaToNakl: TBCDField;
    spPlatPByPostCompanyDetailPlatNo: TIntegerField;
    mdPlatPByPostCompany: TRxMemoryData;
    mdPlatPByPostCompanyName: TStringField;
    mdPlatPByPostCompanyCompanyName: TStringField;
    mdPlatPByPostCompanyCompanyNo: TSmallintField;
    mdPlatPByPostCompanySummaOplat: TBCDField;
    mdPlatPByPostCompanySummaOplatV: TBCDField;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure mdPlatPByPostCompanyFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
  private
    { Private declarations }
    RepTitle:string;
    pCompanies:string;
  public
    { Public declarations }
  end;

var
  fmReportsMerchNew: TfmReportsMerchNew;
  procedure PlatPByPostCompany;
  procedure PlatPByPostCompanyDetail;
  procedure PlatPByCompanyPost;
implementation

uses GetDate0, data, SelectCompany0, SelTip, RxStrUtils, post;

{$R *.dfm}
procedure PlatPByPostCompany;
var
 Period:TPeriodDate;
 Companies,Buhs:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companies := SelectCompany;
 if Companies = '' then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);

 Screen.Cursor:=crHourGlass;
 fmReportsMerchNew:=TfmReportsMerchNew.Create(Application);
 try
 with fmReportsMerchNew do
  begin
   RepTitle:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   if Pos('select',Companies)>0 then
    pCompanies:=''
   else
    pCompanies:=Companies;

   spPlatPByPostCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spPlatPByPostCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spPlatPByPostCompany.ParamByName('@Buhs').AsString:=Buhs;
   spPlatPByPostCompany.Open;
   mdPlatPByPostCompany.Open;
   mdPlatPByPostCompany.LoadFromDataSet(spPlatPByPostCompany,0,lmAppend);
   spPlatPByPostCompany.Close;
   mdPlatPByPostCompany.Filtered:=True;
   frxReport1.LoadFromFile(PathFR3+'PlatPByPostCompany0.fr3',True);
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport();
  end;
 finally
 Screen.Cursor:=crDefault;
 fmReportsMerchNew.spPlatPByPostCompany.Close;
 fmReportsMerchNew.Free;
 end;
end;
procedure TfmReportsMerchNew.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  Value:=RepTitle;
end;

procedure PlatPByCompanyPost;
var
 Period:TPeriodDate;
 Companies,Buhs:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companies := SelectCompany;
 if Companies = '' then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);

 Screen.Cursor:=crHourGlass;
 fmReportsMerchNew:=TfmReportsMerchNew.Create(Application);
 try
 with fmReportsMerchNew do
  begin
   RepTitle:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   if Pos('select',Companies)>0 then
    pCompanies:=''
   else
    pCompanies:=Companies;

   spPlatPByPostCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spPlatPByPostCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spPlatPByPostCompany.ParamByName('@Buhs').AsString:=Buhs;
   spPlatPByPostCompany.Open;
   mdPlatPByPostCompany.Open;
   mdPlatPByPostCompany.LoadFromDataSet(spPlatPByPostCompany,0,lmAppend);
   mdPlatPByPostCompany.SortOnFields('CompanyName;Name');
   spPlatPByPostCompany.Close;
   mdPlatPByPostCompany.Filtered:=True;
   frxReport1.LoadFromFile(PathFR3+'PlatPByPostCompany1.fr3',True);
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport();
  end;
 finally
 Screen.Cursor:=crDefault;
 fmReportsMerchNew.spPlatPByPostCompany.Close;
 fmReportsMerchNew.Free;
 end;
end;


procedure PlatPByPostCompanyDetail;
var
 Period:TPeriodDate;
 Buhs:string;
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,False);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);
 if Buhs='' then exit;

 Screen.Cursor:=crHourGlass;
 fmReportsMerchNew:=TfmReportsMerchNew.Create(Application);
 try
 with fmReportsMerchNew do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);

   spPlatPByPostCompanyDetail.ParamByName('@PostNo').AsInteger:=RetPost.PostNo;
   spPlatPByPostCompanyDetail.ParamByName('@DateBegin').AsDate:=Period[1];
   spPlatPByPostCompanyDetail.ParamByName('@DateEnd').AsDate:=Period[2];
   spPlatPByPostCompanyDetail.ParamByName('@Buhs').AsString:=Buhs;
   spPlatPByPostCompanyDetail.ParamByName('@Tip').AsInteger:=1;
   spPlatPByPostCompanyDetail.Open;
   frxReport1.LoadFromFile(PathFR3+'PlatPByPostCompanyDetail0.fr3',True);
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport();
  end;
 finally
 Screen.Cursor:=crDefault;
 fmReportsMerchNew.spPlatPByPostCompanyDetail.Close;
 fmReportsMerchNew.Free;
 end;
end;

procedure TfmReportsMerchNew.mdPlatPByPostCompanyFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 Accept:=IsWordPresent(mdPlatPByPostCompanyCompanyNo.AsString,pCompanies,['(',',',')']) or
         (pCompanies='');
end;

end.
