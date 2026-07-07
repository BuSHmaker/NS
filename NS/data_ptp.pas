unit data_ptp;

interface

uses
  SysUtils, Classes, DB, DBTables, RxQuery;

type
  TDataProject_ptp = class(TDataModule)
    quTPMatrix: TRxQuery;
    dsTPMatrix: TDataSource;
    upTPMatrix: TUpdateSQL;
    quWork: TQuery;
    quTPMatrixDetail: TRxQuery;
    dsTPMatrixDetail: TDataSource;
    upTPMatrixDetail: TUpdateSQL;
    quTPMatrixDetailTPMatrixNo: TSmallintField;
    quTPMatrixDetailNumber: TSmallintField;
    upTPReCulcKoefDetail: TUpdateSQL;
    quTPReCulcKoefTPReCulcKoefNo: TSmallintField;
    quTPReCulcKoefDetailTPReCulcKoefNo: TSmallintField;
    quTPReCulcKoefDetailNumber: TSmallintField;
    quTPReCulcKoefDetailReCulcKoef: TBCDField;
    quTPReCulcKoefMonthNo: TSmallintField;
    quTPReCulcKoefYearNo: TSmallintField;
    quTPReCulcKoefTPMonthName: TStringField;
    quTPMatrixTPMatrixNo: TSmallintField;
    quTPMatrixMonthNo: TSmallintField;
    quTPMatrixYearNo: TSmallintField;    quTPMatrixDetailPlanCount: TBCDField;
    quTPReCulcKoef: TRxQuery;
    dsTPReCulcKoef: TDataSource;
    upTPReCulcKoef: TUpdateSQL;
    quTPReCulcKoefDetail: TRxQuery;
    dsTPReCulcKoefDetail: TDataSource;

    quTPMatrixPlanCategoryNo: TSmallintField;
    quTPMatrixTPMonthName: TStringField;
    quMonth: TQuery;
    quMonthTPMonthNo: TSmallintField;
    quMonthTPMonthName: TStringField;
    quTPMatrixPlanCategoryLC: TStringField;
    quTPMatrixMonthLC: TStringField;
    quTPReCulcKoefMonthLC: TStringField;
    quTPMatrixDetailNameTovar: TStringField;
    quTPMatrixDetailCompanyName: TStringField;
    quTPReCulcKoefDetailNameTovar: TStringField;
    quTPReCulcKoefDetailCompanyName: TStringField;
    quTPMatrixDetailTovarNo: TSmallintField;
    quTPReCulcKoefDetailTovarNo: TSmallintField;
    spFillTovarToTPReCulcKoef: TStoredProc;
    spFillCompanyToTPReCulcKoef: TStoredProc;
    quTPPlan: TRxQuery;
    dsTPPlan: TDataSource;
    upTPPlan: TUpdateSQL;
    quTPPlanTPPlanNo: TSmallintField;
    quTPPlanMonthNo: TSmallintField;
    quTPPlanYearNo: TSmallintField;
    quTPPlanPrevBeginData: TDateTimeField;
    quTPPlanPrevEndData: TDateTimeField;
    quTPPlanTPMonthName: TStringField;
    quTPPlanMonthLC: TStringField;
    upTPPlanDetail: TUpdateSQL;
    spFillMonthPlanGroup: TStoredProc;
    spFillMonthPlanGroupTovarNo: TSmallintField;
    spFillMonthPlanGroupNameTovar: TStringField;
    spFillMonthPlanGroupCompanyName: TStringField;
    spFillMonthPlanGroupReCulcKoef: TBCDField;
    spFillMonthPlanGroupKol: TBCDField;
    spFillMonthPlanGroupSumma: TBCDField;
    spFillMonthPlanGroupPlanCount: TBCDField;
    spFillMonthPlanGroupPlanSumma: TBCDField;
    dsFillMonthPlanGroup: TDataSource;
    spFillMonthPlanTovar: TStoredProc;
    dsFillMonthPlanTovar: TDataSource;
    spFillMonthPlanTovarTradePointNo: TSmallintField;
    spFillMonthPlanTovarAddress: TStringField;
    spFillMonthPlanTovarMainOrganization: TStringField;
    spFillMonthPlanTovarPlanCategoryName: TStringField;
    spFillMonthPlanTovarPlanMatrix: TBCDField;
    spFillMonthPlanTovarKol: TBCDField;
    spFillMonthPlanTovarSumma: TBCDField;
    spFillMonthPlanTovarAVGPrice: TBCDField;
    spFillMonthPlanTovarPlanCount: TBCDField;
    spFillMonthPlanTovarPlanSumma: TBCDField;
    spFillMonthPlanTovarTovarNo: TSmallintField;
    spFillMonthPlanTovarNameTovar: TStringField;
    spFillMonthPlanTovarTPPlanNo: TSmallintField;
    spFillMonthPlanGroupTPPlanNo: TSmallintField;
    quTPPlanVidRashNakl: TStringField;
    quTPPlanVidRashNaklList: TStringField;
    spFillMonthPlanGroupTradePointCount: TIntegerField;
    procedure quTPMatrixBeforeDelete(DataSet: TDataSet);
    procedure quTPMatrixBeforePost(DataSet: TDataSet);
    procedure quTPMatrixDetailBeforeDelete(DataSet: TDataSet);
    procedure quTPMatrixDetailBeforePost(DataSet: TDataSet);
    procedure quTPReCulcKoefBeforeDelete(DataSet: TDataSet);
    procedure quTPReCulcKoefBeforePost(DataSet: TDataSet);
    procedure quTPReCulcKoefDetailBeforeDelete(DataSet: TDataSet);
    procedure quTPReCulcKoefDetailBeforePost(DataSet: TDataSet);
    procedure quTPPlanBeforeDelete(DataSet: TDataSet);
    procedure quTPPlanBeforePost(DataSet: TDataSet);
    procedure spFillMonthPlanTovarBeforeDelete(DataSet: TDataSet);
    procedure spFillMonthPlanTovarBeforePost(DataSet: TDataSet);
    procedure spFillMonthPlanTovarAVGPriceChange(Sender: TField);
    procedure spFillMonthPlanTovarPlanCountChange(Sender: TField);
    procedure quTPPlanNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    function GetListGroupGroupDistribution:string;
    function GetListTradeRegion:string;
    { Public declarations }
  end;

var
  DataProject_ptp: TDataProject_ptp;

implementation
uses DateUtils; 
{$R *.dfm}

procedure TDataProject_ptp.quTPMatrixBeforeDelete(DataSet: TDataSet);
begin
  upTPMatrix.Apply(ukDelete);
end;

procedure TDataProject_ptp.quTPMatrixBeforePost(DataSet: TDataSet);
begin
 if quTPMatrix.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TPMatrixNo) TPMatrixNo from TPMatrix');
   quWork.Open;
   quTPMatrixTPMatrixNo.AsInteger:=quWork.FieldByName('TPMatrixNo').AsInteger+1;
   quWork.Close;
   upTPMatrix.Apply(ukInsert);
  end
 else upTPMatrix.Apply(ukModify);
end;

procedure TDataProject_ptp.quTPMatrixDetailBeforeDelete(DataSet: TDataSet);
begin
  upTPMatrixDetail.Apply(ukDelete);
end;

procedure TDataProject_ptp.quTPMatrixDetailBeforePost(DataSet: TDataSet);
begin
 if quTPMatrixDetail.State=dsInsert then
  begin
   quTPMatrixDetailTPMatrixNo.AsInteger:=quTPMatrixTPMatrixNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(Number) Number from TPMatrixDetail where TPMatrixNo = '+quTPMatrixDetailTPMatrixNo.AsString);
   quWork.Open;
   quTPMatrixDetailNumber.AsInteger:=quWork.FieldByName('Number').AsInteger+1;
   quWork.Close;
   upTPMatrixDetail.Apply(ukInsert);
  end
 else upTPMatrixDetail.Apply(ukModify);
end;

procedure TDataProject_ptp.quTPReCulcKoefBeforeDelete(DataSet: TDataSet);
begin
  upTPReCulcKoef.Apply(ukDelete);
end;

procedure TDataProject_ptp.quTPReCulcKoefBeforePost(DataSet: TDataSet);
begin
 if quTPReCulcKoef.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TPReCulcKoefNo) TPReCulcKoefNo from TPReCulcKoef');
   quWork.Open;
   quTPReCulcKoefTPReCulcKoefNo.AsInteger:=quWork.FieldByName('TPReCulcKoefNo').AsInteger+1;
   quWork.Close;
   upTPReCulcKoef.Apply(ukInsert);
  end
 else upTPReCulcKoef.Apply(ukModify);
end;

procedure TDataProject_ptp.quTPReCulcKoefDetailBeforeDelete(
  DataSet: TDataSet);
begin
  upTPReCulcKoefDetail.Apply(ukDelete);
end;

procedure TDataProject_ptp.quTPReCulcKoefDetailBeforePost(
  DataSet: TDataSet);
begin
 if quTPReCulcKoefDetail.State=dsInsert then
  begin
   quTPReCulcKoefDetailTPReCulcKoefNo.AsInteger:=quTPReCulcKoefTPReCulcKoefNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(Number) Number from TPReCulcKoefDetail where TPReCulcKoefNo = '+quTPReCulcKoefDetailTPReCulcKoefNo.AsString);
   quWork.Open;
   quTPReCulcKoefDetailNumber.AsInteger:=quWork.FieldByName('Number').AsInteger+1;
   quWork.Close;
   upTPReCulcKoefDetail.Apply(ukInsert);
  end
 else upTPReCulcKoefDetail.Apply(ukModify);
end;

procedure TDataProject_ptp.quTPPlanBeforeDelete(DataSet: TDataSet);
begin
  upTPPlan.Apply(ukDelete);
end;

procedure TDataProject_ptp.quTPPlanBeforePost(DataSet: TDataSet);
begin
 if quTPPlan.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TPPlanNo) TPPlanNo from TPPlan');
   quWork.Open;
   quTPPlanTPPlanNo.AsInteger:=quWork.FieldByName('TPPlanNo').AsInteger+1;
   quWork.Close;
   upTPPlan.Apply(ukInsert);
  end
 else upTPPlan.Apply(ukModify);
end;

procedure TDataProject_ptp.spFillMonthPlanTovarBeforeDelete(
  DataSet: TDataSet);
begin
    upTPPlanDetail.Apply(ukDelete);
end;

procedure TDataProject_ptp.spFillMonthPlanTovarBeforePost(
  DataSet: TDataSet);
begin
 upTPPlanDetail.Apply(ukModify);
 {if quTPPlan.State=dsInsert then
  begin

   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TPPlanNo) TPPlanNo from TPPlan');
   quWork.Open;
   quTPPlanTPPlanNo.AsInteger:=quWork.FieldByName('TPPlanNo').AsInteger+1;
   quWork.Close;
   upTPPlan.Apply(ukInsert);

  end
 else }
end;

function TDataProject_ptp.GetListGroupGroupDistribution: string;
begin
   Result := '';
   quWork.SQL.Clear;
   quWork.SQL.Add('select distinct GroupDistributionNo from tradepoint');
   quWork.Open;
   quWork.First;
   while not quWork.Eof do begin Result := Result + quWork.FieldByName('GroupDistributionNo').AsString+','; quWork.Next; end;
   quWork.Close;
   if Result <> '' then Result := Copy(Result, 1 , Length(Result)-1) else Result :='0';
end;

function TDataProject_ptp.GetListTradeRegion: string;
begin
   Result := '';
   quWork.SQL.Clear;
   quWork.SQL.Add('select distinct TradeRegionNo from tradepoint');
   quWork.Open;
   quWork.First;
   while not quWork.Eof do
    begin
     Result := Result + quWork.FieldByName('TradeRegionNo').AsString+',';
     quWork.Next;
    end;
   quWork.Close;
   if Result <> '' then Result := Copy(Result, 1 , Length(Result)-1) else Result :='0';
end;

procedure TDataProject_ptp.spFillMonthPlanTovarAVGPriceChange(Sender: TField);
begin
   spFillMonthPlanTovarPlanSumma.AsFloat := spFillMonthPlanTovarAVGPrice.AsFloat*spFillMonthPlanTovarPlanCount.AsFloat;
end;

procedure TDataProject_ptp.spFillMonthPlanTovarPlanCountChange(Sender: TField);
begin
  spFillMonthPlanTovarPlanSumma.AsFloat := spFillMonthPlanTovarAVGPrice.AsFloat*spFillMonthPlanTovarPlanCount.AsFloat;
end;

procedure TDataProject_ptp.quTPPlanNewRecord(DataSet: TDataSet);
begin
  DataProject_ptp.quTPPlanVidRashNakl.AsString := '(1)';
  DataProject_ptp.quTPPlanYearNo.AsInteger := YearOF(now);
  DataProject_ptp.quTPPlanMonthNo.AsInteger:= MonthOF(now);
  DataProject_ptp.quTPPlanPrevBeginData.AsDateTime:= RecodeDay(IncMonth(Date, -1), 1);
  DataProject_ptp.quTPPlanPrevEndData.asDateTime:= RecodeDay(IncMonth(Date, -1), DaysInMonth(IncMonth(Date, -1)));
end;

end.
