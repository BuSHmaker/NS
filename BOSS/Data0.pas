unit Data0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, RxQuery, IniFiles, ImgList, frxClass, frxExportXLS,
  cxStyles, ADODB, frxExportBaseDialog;

type
  TTovar = record
            No   : integer;
            Name : string;
            TimeLife:Currency;
           end;
  TPost = record
            No   : integer;
            Name : string;
            EMail: string;
           end;

  TInfoDemand = record
   GlobalDemandNo:integer;
   NaklPNo:integer;  
  end;
  TPointItem = class
             PointNo    : integer;
             PointName  : string;
             BaseName   : string;
             ServerName : string;
             Email      : string;
             Address    : string;
             DataBase : TDataBase;
             function   TestDataBase: Boolean;
             procedure  SetParamDataBese;
             function   OpenDataBase: Boolean;
             procedure   CloseDataBase;
             function   GetPostNo(OKPO:string) : integer;
             function   AutoIncrement( FieldInc, TableName : string; FieldMain : string='';FieldMainNo : integer=0 ):integer;
             function   GetTovarNo(BarCode:string) : integer;
             function   GetColnPriceNo(PostNo, TovarNo:integer) : integer;
             function   GetContractNo(PostNo:integer) : integer;
             function   GetSotrudNo(PostNo, AddressNo :integer) : integer;
             constructor Create(quPoint:TRxQuery;dbDataBase : TDataBase);
           end;
  TPoints = class
             PList : TList;
             DataBase : TDataBase;
             CurrentItem : TPointItem;
             procedure SetCurrentItem(PointNo : integer);
             function TestDataBase(PointNo : integer): Boolean;
             function   OpenDataBase(PointNo : integer): Boolean;
             constructor Create(quPoint:TRxQuery;dbDataBase : TDataBase);
             destructor Destroy; override;
            end;
  TdmDataModule = class(TDataModule)
    dbDataBase: TDatabase;
    quPost: TRxQuery;
    dsPost: TDataSource;
    quPostNamePost: TStringField;
    quPostNameLong: TStringField;
    quWork: TQuery;
    quGetPost: TQuery;
    spHideKassaBig: TStoredProc;
    spGetNomNakRBoss: TStoredProc;
    spGetNomNakRBossNom: TIntegerField;
    quTovar: TRxQuery;
    quTovarTovarNo: TSmallintField;
    quTovarNameTovar: TStringField;
    quTovarEdIzm: TStringField;
    quTovarVidName: TStringField;
    dsTovar: TDataSource;
    quMenu: TQuery;
    quMenuUserNo: TSmallintField;
    quMenuItemName: TStringField;
    quMenuEnabled: TBooleanField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quVidNaklR: TQuery;
    quVidNaklRVidNaklNo: TSmallintField;
    quVidNaklRVidNaklName: TStringField;
    quPostOKPO: TStringField;
    ImageList1: TImageList;
    frxXLSExport1: TfrxXLSExport;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    quPlace: TQuery;
    quPlacePlaceNo: TSmallintField;
    quPlacePlaceName: TStringField;
    quPlacePlaceGroupNo: TSmallintField;
    quPlaceOrderNo: TSmallintField;
    quOrganization: TQuery;
    quOrganizationOrganizationNo: TSmallintField;
    quOrganizationOrganizationName: TStringField;
    quOrganizationOrderNo: TSmallintField;
    quPoints: TRxQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    quVidNaklP: TQuery;
    SmallintField1: TSmallintField;
    StringField1: TStringField;
    quTipBuh: TQuery;
    quTipBuhBuhNo: TSmallintField;
    quTipBuhBuhName: TStringField;
    quVidNaklPDop: TQuery;
    StringField2: TStringField;
    quVidNaklPDopVidNaklPNo: TSmallintField;
    quPointsDataBaseName: TStringField;
    quGetTovar: TRxQuery;
    quGetTovarTovarNo: TSmallintField;
    quGetTovarNameTovar: TStringField;
    quPointsKASSADataBaseName: TStringField;
    quPointsServerName: TStringField;
    quPointsEMail: TStringField;
    quPointsAddress: TStringField;
    dbFilials: TDatabase;
    Database1: TDatabase;
    quGetPostNo: TRxQuery;
    quGetPostNoPostNo: TSmallintField;
    quGetPostNoName: TStringField;
    quFWork: TQuery;
    ADOConnection: TADOConnection;
    spSelectPost: TStoredProc;
    spSelectPostPointName: TStringField;
    spSelectPostPointNo: TSmallintField;
    spSelectPostOKPO: TStringField;
    spSelectPostName: TStringField;
    spSelectPostNameLong: TStringField;
    cxStyle4: TcxStyle;
    quUsers: TRxQuery;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassw: TStringField;
    dsPoints: TDataSource;
    upPoints: TUpdateSQL;
    quPointsForDemand: TBooleanField;
    quGetColnPrice: TRxQuery;
    quGetColnPriceColnPrice: TSmallintField;
    quGetContractNo: TRxQuery;
    quGetSotrudNo: TRxQuery;
    quGetSotrudNoSotrudNo: TSmallintField;
    quGetContractNoContractNo: TSmallintField;
    quGetContractNoDateContract: TDateTimeField;
    quGetTovarTimeLife: TBCDField;
    quGetPostNoEMail: TStringField;
    procedure quPostBeforeClose(DataSet: TDataSet);
    procedure quPostAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure quTovarAfterOpen(DataSet: TDataSet);
    procedure quTovarBeforeClose(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
    procedure dbDataBaseBeforeConnect(Sender: TObject);
    procedure ADOConnectionBeforeConnect(Sender: TObject);
    procedure quPointsBeforePost(DataSet: TDataSet);
    procedure quPointsBeforeDelete(DataSet: TDataSet);
    procedure quPointsNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    PrevOKPO:string;
  public
    { Public declarations }
    PrevTovarNo:SmallInt;
    FirmNo:SmallInt;
    FirmOKPO:string;
    function  GetNamePoints(Points :string): string;
  end;

const
 SearchSet=['A'..'Z','a'..'z','À'..'ß','à'..'ÿ','0'..'9'];

var
  dmDataModule: TdmDataModule;
  UserNo, CodeAccess:SmallInt;
  Server,DBName,UserName,PrivateDir:string;
  Points : TPoints;
function GetFirmName : string;
function GetDateTimeFromSQL:TDateTime;
function GetDateFromSQL:TDate;
function GetPointName(PointNo:integer):string;
function GetPointBase(PointNo:integer):string;
function GetTovar(BaseName, BarCode: string): TTovar;
function GetPost(BaseName, OKPO: string): TPost;
//function Coder(Value:string):string;

function GetGP():PChar; stdcall; external 'NSDLL';
function GetGL():Pchar; stdcall; external 'NSDLL';


implementation

uses GetDateFromPere0;

{$R *.DFM}
function GetFirmName : string;
begin
 with dmDataModule do
   begin
     quPost.Close;
     quPost.ParamByName('OKPO').AsString := FirmOKPO;
     quPost.Open;
     Result := quPostNamePost.AsString;
   end;
end;
function GetDateFromSQL:TDate;
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GetDate() CurrentDate');
 dmDataModule.quWork.Open;
 Result:=Trunc(dmDataModule.quWork.FieldByName('CurrentDate').AsDateTime);
 dmDataModule.quWork.Close;
end;

function  GetDateTimeFromSQL:TDateTime;
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GetDate() CurrentDate');
 dmDataModule.quWork.Open;
 Result:=dmDataModule.quWork.FieldByName('CurrentDate').AsDateTime;
 dmDataModule.quWork.Close;
end;

procedure TdmDataModule.quPostBeforeClose(DataSet: TDataSet);
begin
 PrevOKPO:=quPostOKPO.AsString;
end;

procedure TdmDataModule.quPostAfterOpen(DataSet: TDataSet);
begin
 quPost.Locate('OKPO',PrevOKPO,[]);
end;


procedure TdmDataModule.DataModuleCreate(Sender: TObject);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 FirmNo:=Ini.ReadInteger('Options','FirmNo',1);
 FirmOKPO:=Ini.ReadString('Options','FirmOKPO','');
 dbDataBase.Open;
 dbDataBase.KeepConnection:=True;
 Ini.Free;
 Points := TPoints.Create(quPoints, dbFilials);
end;

procedure TdmDataModule.quTovarAfterOpen(DataSet: TDataSet);
begin
 quTovar.Locate('TovarNo',PrevTovarNo,[]);
end;

procedure TdmDataModule.quTovarBeforeClose(DataSet: TDataSet);
begin
 PrevTovarNo:=quTovarTovarNo.Asinteger;
end;
function GetPointName(PointNo:integer):string;
begin
 with dmDataModule do
 begin
   quPoints.Close;
   quPoints.MacroByName('_where').AsString := 'PointNo = '+IntToStr(PointNo);
   quPoints.Open;
   Result := quPointsPointName.AsString;
   quPoints.Close;
   quPoints.MacroByName('_where').AsString := '0=0';
 end;
end;
function GetPointBase(PointNo:integer):string;
begin
 with dmDataModule do
 begin
   quPoints.Close;
   quPoints.MacroByName('_where').AsString := 'PointNo = '+IntToStr(PointNo);
   quPoints.Open;
   Result := quPointsDataBaseName.AsString;
   quPoints.Close;
   quPoints.MacroByName('_where').AsString := '0=0';
 end;
end;
function GetTovar(BaseName, BarCode: string): TTovar;
begin
 with dmDataModule do
 begin
   Result.No := -1;
   quGetTovar.Close;
   quGetTovar.MacroByName('Base').AsString := BaseName;
   quGetTovar.ParamByName('BarCode').AsString := BarCode;
   quGetTovar.Open;
   if quGetTovar.RecordCount > 0 then
     begin
      Result.No := quGetTovarTovarNo.AsInteger;
      Result.Name := quGetTovarNameTovar.AsString;
      Result.TimeLife:=quGetTovarTimeLife.AsCurrency;
     end;
   quGetTovar.Close;
 end;
end;

{function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
  Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;
}

{ TPoint }

constructor TPointItem.Create(quPoint:TRxQuery;dbDataBase : TDataBase);
begin
 PointNo := quPoint.FieldByName('PointNo').AsInteger;
 PointName := quPoint.FieldByName('PointName').AsString;
 BaseName := quPoint.FieldByName('DataBaseName').AsString;
 ServerName := quPoint.FieldByName('ServerName').AsString;
 Email :=      quPoint.FieldByName('EMail').AsString;
 Address :=    quPoint.FieldByName('Address').AsString;
 DataBase := dbDataBase;
end;

{ TPoints }

constructor TPoints.Create(quPoint: TRxQuery;dbDataBase : TDataBase);
begin
  quPoint.Close;
  quPoint.MacroByName('_where').AsString := '0=0';
  quPoint.Open;
  DataBase := dbDataBase;
  PList := TList.Create;
  while not quPoint.Eof do
    begin
      PList.Add(TPointItem.Create(quPoint,DataBase));
      quPoint.Next;
    end;
  quPoint.Close;
end;

destructor TPoints.Destroy;
begin
  PList.Free;
  inherited;
end;

procedure TdmDataModule.DataModuleDestroy(Sender: TObject);
begin
Points.Destroy;
end;

function TPoints.OpenDataBase(PointNo: integer): Boolean;
begin
 SetCurrentItem(PointNo);
 Result := CurrentItem.OpenDataBase;
end;

procedure TPoints.SetCurrentItem(PointNo: integer);
var i : integer;
begin
 i:= 0;
 while i < PList.Count do
  begin
   CurrentItem := PList[i];
   if CurrentItem.PointNo = PointNo then Break;
   i:=i+1;
  end;
end;

function TPoints.TestDataBase(PointNo: integer): Boolean;
begin
 SetCurrentItem(PointNo);
 Result := CurrentItem.TestDataBase;
end;

function TPointItem.GetPostNo(OKPO: string): integer;
var Post : TPost;
begin
 Post := GetPost(BaseName, OKPO);
 Result := Post.No;
end;

function TPointItem.AutoIncrement(FieldInc, TableName : string;FieldMain : string='';FieldMainNo : integer=0 ):integer;
var WhereStr : string;
begin
   if FieldMain <> '' then WhereStr := ' where '+ FieldMain+'=:'+FieldMain
                      else WhereStr := '';
   with dmDataModule do
     begin
      quFWork.Close;
      quFWork.DatabaseName := DataBase.DatabaseName;
      quFWork.SQL.Clear;
      quFWork.SQL.Add('Select max('+FieldInc+') From '+BaseName+ '.dbo.'+ TableName + WhereStr);
      if FieldMain <> '' then quFWork.ParamByName(FieldMain).AsInteger:=FieldMainNo;
      quFWork.Open;
      Result := quFWork.Fields[0].AsInteger + 1;
      quFWork.Close;
      quFWork.SQL.Clear;
    end;
end;


function TPointItem.GetTovarNo(BarCode: string): integer;
var Tovar : TTovar;
begin
 Tovar := GetTovar(BaseName, BarCode);
 Result := Tovar.No;
end;

function TPointItem.OpenDataBase: Boolean;
begin
 try
  SetParamDataBese;
  Result := True;
  Database.Open;
 except
  Result := False;
 end;
end;

procedure TPointItem.SetParamDataBese;
begin
 with Database do
  begin
    Close;
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    if Params.IndexOfName('USER NAME') <> -1 then Params.Delete(Params.IndexOfName('USER NAME'));
    if Params.IndexOfName('PASSWORD') <> -1 then Params.Delete(Params.IndexOfName('PASSWORD'));
    Params.Values['Server Name'] := ServerName;
    Params.Values['DATABASE NAME']:=BaseName;
    Params.Values['USER NAME']:= GetGL ;
    Params.Values['PASSWORD'] := GetGP;
  end;
end;

function TPointItem.TestDataBase: Boolean;
begin
 try
  SetParamDataBese;
  Result := True;
  Database.Open;
  Database.Close;
 except
  Result := False;
 end;
end;

procedure TdmDataModule.dbDataBaseBeforeConnect(Sender: TObject);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 with dbDataBase do
    begin
     dbDataBase.Close;
      if Params.IndexOfName('Server Name') <> -1 then
       Params.Delete(Params.IndexOfName('Server Name'));
      if Params.IndexOfName('DATABASE NAME') <> -1 then
       Params.Delete(Params.IndexOfName('DATABASE NAME'));
      Params.Values['Server Name'] := Ini.ReadString('Options','Server','');
      Params.Values['DATABASE NAME']:=Ini.ReadString('Options','DataBase','');
      Params.Values['USER NAME']:= GetGL ;
      Params.Values['PASSWORD'] := GetGP;

    end;  
 Ini.Free;
end;
function GetPost(BaseName, OKPO: string): TPost;
begin
 with dmDataModule do
 begin
   Result.No := -1;
   quGetPostNo.Close;
   quGetPostNo.MacroByName('Base').AsString := BaseName;
   quGetPostNo.ParamByName('OKPO').AsString := OKPO;
   quGetPostNo.Open;
   if quGetPostNo.RecordCount > 0 then
     begin
      Result.No := quGetPostNoPostNo.AsInteger;
      Result.Name  := quGetPostNoName.AsString;
      Result.EMail := quGetPostNoEMail.AsString;
     end;
   quGetPostNo.Close;
 end;

end;


procedure TPointItem.CloseDataBase;
begin
 Database.Close;
end;

procedure TdmDataModule.ADOConnectionBeforeConnect(Sender: TObject);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 ADOConnection.DefaultDatabase := Ini.ReadString('Options','DataBase','NS');
 ADOConnection.ConnectionString :='Provider=SQLOLEDB.1;Password='+GetGP+';Persist Security Info=True;User ID='+GetGL+';'+
 'Initial Catalog='+Ini.ReadString('Options','DataBase','NS')+';Data Source='+Ini.ReadString('Options','Server','XEON');
 Ini.Free;
end;

procedure TdmDataModule.quPointsBeforePost(DataSet: TDataSet);
begin
 if quPoints.State = dsInsert then
  begin
    upPoints.Apply(ukInsert);
  end
   else upPoints.Apply(ukModify);
end;

procedure TdmDataModule.quPointsBeforeDelete(DataSet: TDataSet);
begin
 upPoints.Apply(ukDelete);
end;

procedure TdmDataModule.quPointsNewRecord(DataSet: TDataSet);
begin
  quPointsForDemand.AsBoolean := False;
end;

function TPointItem.GetColnPriceNo(PostNo, TovarNo: integer): integer;
begin
  with dmDataModule do
 begin
   Result := -1;
   quGetColnPrice.Close;
   quGetColnPrice.MacroByName('Base').AsString := BaseName;
   quGetColnPrice.ParamByName('PostNo').AsInteger := PostNo;
   quGetColnPrice.ParamByName('TovarNo').AsInteger := TovarNo;
   quGetColnPrice.Open;
   if quGetColnPrice.RecordCount > 0 then Result := quGetColnPriceColnPrice.AsInteger;
   quGetColnPrice.Close;
 end;

end;

function TPointItem.GetContractNo(PostNo: integer): integer;
begin
  with dmDataModule do
 begin
   Result := -1;
   quGetContractNo.Close;
   quGetContractNo.MacroByName('Base').AsString := BaseName;
   quGetContractNo.ParamByName('PostNo').AsInteger := PostNo;
   quGetContractNo.Open;
   if quGetContractNo.RecordCount > 0 then Result := quGetContractNoContractNo.AsInteger;
   quGetContractNo.Close;
 end;

end;

function TPointItem.GetSotrudNo(PostNo, AddressNo: integer): integer;
begin
  with dmDataModule do
 begin
   Result := -1;
   quGetSotrudNo.Close;
   quGetSotrudNo.MacroByName('Base').AsString       := BaseName;
   quGetSotrudNo.ParamByName('PostNo').AsInteger    := PostNo;
   quGetSotrudNo.ParamByName('AddressNo').AsInteger := AddressNo;
   quGetSotrudNo.Open;
   if quGetSotrudNo.RecordCount > 0 then Result := quGetSotrudNoSotrudNo.AsInteger;
   quGetSotrudNo.Close;
 end;

end;
function TdmDataModule.GetNamePoints(Points :string): string;
begin
  with dmDataModule do
 begin
   Result := '';
   quWork.SQL.Clear;
   quWork.SQL.Add('select PointName from Points where PointNo in '+Points);
   quWork.Open;
   while not quWork.Eof do
    begin
     Result:=Result+quWork.FieldByName('PointName').AsString+',';
     quWork.Next;
    end;
   Result[Length(Result)]:=' ';
 end;
end;
end.
