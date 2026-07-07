unit LoadDemandFromXML0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, StdCtrls, ComCtrls, ToolWin, DB, ADODB, DBTables, FileUtil,
  ZipMstr ;

type
  TfmLoadDemandFromXML = class(TForm)
    CoolBar1: TCoolBar;
    CoolBar2: TCoolBar;
    ToolBar1: TToolBar;
    ProgressBar1: TProgressBar;
    Memo1: TMemo;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    ADOQuery: TADOQuery;
    OpenDialog: TOpenDialog;
    ZipMaster1: TZipMaster;
    quExistsDemand: TQuery;
    quExistsDemandExistDemand: TIntegerField;
    quInsertDemandD: TQuery;
    quInsertDemandM: TQuery;
    quContract: TQuery;
    quContractContractNo: TSmallintField;
    quContractDateContract: TDateTimeField;
    quInsertOrderM: TQuery;
    quInsertOrderD: TQuery;
    procedure FormShow(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
  private
    { Private declarations }
    procedure InsertDemandD(NaklNo : integer);
    procedure SaveDemandD(NaklNo: integer);
    procedure SaveOrderD(NaklNo: integer);
    function TestDemandD(NaklNo: integer): string;
    function ExistDemand: Boolean;
    function GetContractNo(PostNo : integer) : integer;
    function InsertDemandM : integer;
    function  InsertOrderM: integer;
    procedure InsertOrderD(NaklNo: integer);
  public
    { Public declarations }
    Tip : Byte;
    PostNo : integer;
  end;

var
  fmLoadDemandFromXML: TfmLoadDemandFromXML;
function LoadDemandFromXML : integer;
function LoadOrderFromXML : integer;
implementation

uses data, IUtils;

{$R *.dfm}
function LoadDemandFromXML : integer;
begin
  fmLoadDemandFromXML:= TfmLoadDemandFromXML.Create(Application);
  try
    fmLoadDemandFromXML.Tip := 1;
    fmLoadDemandFromXML.ShowModal;
  finally
    Result := fmLoadDemandFromXML.PostNo;
    fmLoadDemandFromXML.Free;
  end;

end;
function LoadOrderFromXML : integer;
begin
  fmLoadDemandFromXML:= TfmLoadDemandFromXML.Create(Application);
  try
    fmLoadDemandFromXML.Tip := 2;
    fmLoadDemandFromXML.ShowModal;
  finally
    Result := fmLoadDemandFromXML.PostNo;
    fmLoadDemandFromXML.Free;
  end;

end;
procedure TfmLoadDemandFromXML.FormShow(Sender: TObject);
var NewNaklNo,nLen : integer;
    CurrentFolder, FileTmp, FileToArhive,ErrorTovar, FileNameXML : string;
    ExistDocument : Boolean;
begin
 CurrentFolder := ExtractFilePath(ParamStr(0));
 OpenDialog.initialDir := CurrentFolder;
 if OpenDialog.Execute then
  if Application.MessageBox(PChar('Загрузить документ из файла:  '+OpenDialog.FileName+' ?'),'ВНИМАНИЕ!',MB_YESNO) = 6 then
   begin
      Memo1.Lines.Add('Запись и распаковка файла... '+OpenDialog.FileName);
      if not DirectoryExists(CurrentFolder + 'IN\') then MkDir(CurrentFolder + 'IN\');
      if not DirectoryExists(CurrentFolder + 'ARHIV\') then MkDir(CurrentFolder + 'ARHIV\');
      ClearDir(CurrentFolder + 'IN\', False);
      FileTmp := CurrentFolder + 'IN\arhiv.zip';
      FileToArhive := CurrentFolder + 'ARHIV\' + ExtractFileName(OpenDialog.FileName);
      Windows.CopyFile(PChar(OpenDialog.FileName), PChar(FileTmp), False);
      Windows.CopyFile(PChar(OpenDialog.FileName), PChar(FileToArhive), False);
      ZipMaster1.ZipFilename := FileTmp;
      ZipMaster1.FSpecArgs.Clear;
      ZipMaster1.DLLDirectory := CurrentFolder;
      ChDir(CurrentFolder + 'IN\');
      ZipMaster1.Extract;
      ChDir(CurrentFolder + 'IN\');
      Windows.DeleteFile('arhiv.zip');
      dmDataModule.ADOConnection.Open;
      ADOQuery.Close;
      nLen := Length(ExtractFileName(OpenDialog.FileName));
      FileNameXML := CurrentFolder + 'IN\'+Copy(ExtractFileName(OpenDialog.FileName),1,nLen-4)+'.xml';
      ADOQuery.LoadFromFile(FileNameXML);
      ADOQuery.Open;
      if Tip = 1 then ExistDocument := ExistDemand
                 else ExistDocument := False;
      if not ExistDocument then
        begin
        try
          if Tip = 1 then NewNaklNo := InsertDemandM
                     else NewNaklNo := InsertOrderM;
          if NewNaklNo <> -1 then
             begin
              ErrorTovar := TestDemandD(NewNaklNo);
              if ErrorTovar = '' then
                begin
                 if Tip = 1 then SaveDemandD(NewNaklNo)
                            else SaveOrderD(NewNaklNo);
                 Memo1.Lines.Add('...OK');
                end
                else Memo1.Lines.Add('...На филиале товар отсутсвует.'+ErrorTovar);
             end else Memo1.Lines.Add('...Поставщик или договор отсутсвует. Документ не записан')
        except on E: Exception do
           Memo1.Lines.Add('...Сбой записи:'+E.Message +'. Документ не записан');
        end;
          end else Memo1.Lines.Add('...Документ записывался ранее. Документ не записан');
      ADOQuery.Close;
      dmDataModule.ADOConnection.close;
      Windows.DeleteFile(PChar(FileNameXML));
  end;
end;
function TfmLoadDemandFromXML.ExistDemand: Boolean;
begin
  quExistsDemand.Close;
  quExistsDemand.ParamByName('GlobalDemandNo').AsInteger := ADOQuery.FieldByName('GlobalDemandNo').AsInteger;
  quExistsDemand.Open;
  Result := (quExistsDemandExistDemand.AsInteger = 1);
end;

function TfmLoadDemandFromXML.InsertDemandM : integer;
var NewNaklNo, ContractNo : integer;
begin
  quInsertDemandM.Close;
  NewNaklNo := AutoIncrement(dmDataModule.quWork, 'NaklNo', 'DemandM');
  PostNo    :=  GetPostNo(ADOQuery.FieldByName('OKPO').AsString);
  ContractNo := GetContractNo(PostNo);
  quInsertDemandM.ParamByName('NaklNo').AsInteger := NewNaklNo;
  quInsertDemandM.ParamByName('GlobalDemandNo').AsInteger := ADOQuery.FieldByName('GlobalDemandNo').AsInteger;
  quInsertDemandM.ParamByName('Nom').AsInteger    := ADOQuery.FieldByName('Nom').AsInteger;
  quInsertDemandM.ParamByName('AddressNo').AsInteger    := ADOQuery.FieldByName('AddressNo').AsInteger;
  quInsertDemandM.ParamByName('PostNo').AsInteger := PostNo;
  quInsertDemandM.ParamByName('DateNakl').AsDate :=  GetDateFromSQL;
  quInsertDemandM.ParamByName('SkladNo').AsInteger := 1;
  quInsertDemandM.ParamByName('DelayDay').AsInteger := ADOQuery.FieldByName('DelayDay').AsInteger;
  quInsertDemandM.ParamByName('ContractNo').AsInteger := ContractNo;
  quInsertDemandM.ParamByName('ServiceNo').AsInteger := ADOQuery.FieldByName('ServiceNo').AsInteger;
  quInsertDemandM.ParamByName('DateTimeBegin').AsDateTime := ADOQuery.FieldByName('DateTimeBegin').AsDateTime;
  quInsertDemandM.ParamByName('DateTimeEnd').AsDateTime := ADOQuery.FieldByName('DateTimeEnd').AsDateTime;
  if (PostNo <> -1) AND (ContractNo <> -1) then
     begin
      quInsertDemandM.ExecSQL;
      Result := NewNaklNo;
     end else Result := -1;
end;
procedure TfmLoadDemandFromXML.InsertDemandD(NaklNo : integer);
var NewPrihNo, TovarNo : integer;
begin
  quInsertDemandD.Close;
  NewPrihNo :=   AutoIncrement(dmDataModule.quWork, 'PrihNo', 'DemandD', 'NaklNo', NaklNo);
  TovarNo    := GetTovarNo(ADOQuery.FieldByName('BarCode').AsString);
  quInsertDemandD.ParamByName('NaklNo').AsInteger := NaklNo;
  quInsertDemandD.ParamByName('PrihNo').AsInteger    := NewPrihNo;
  quInsertDemandD.ParamByName('TovarNo').AsInteger := TovarNo;
  quInsertDemandD.ParamByName('Kol').AsCurrency :=  ADOQuery.FieldByName('Kol').AsCurrency;
  quInsertDemandD.ParamByName('Price').AsCurrency :=  ADOQuery.FieldByName('Price').AsCurrency;
  if TovarNo <> -1 then
      quInsertDemandD.ExecSQL;
end;

procedure TfmLoadDemandFromXML.SaveDemandD(NaklNo: integer);
begin
ADOQuery.First;
while not ADOQuery.Eof do
  begin
   InsertDemandD(NaklNo);
   ADOQuery.Next;
  end;
end;
procedure TfmLoadDemandFromXML.SaveOrderD(NaklNo: integer);
begin
ADOQuery.First;
while not ADOQuery.Eof do
  begin
   InsertOrderD(NaklNo);
   ADOQuery.Next;
  end;
end;

function TfmLoadDemandFromXML.TestDemandD(NaklNo: integer): string;
 var TovarNo : integer;
begin
 ADOQuery.First;
 Result := '';
 ProgressBar1.Max := ADOQuery.RecordCount;
 ProgressBar1.Position := 0;
 while not ADOQuery.Eof do
    begin
      TovarNo := GetTovarNo(ADOQuery.FieldByName('BarCode').AsString);
      if TovarNo = -1 then  Result := Result +  ' штрих-код: '+ADOQuery.FieldByName('BarCode').AsString+CHR(13)+CHR(10);
      ProgressBar1.Position := ProgressBar1.Position +1;
      ADOQuery.Next;
    end;
end;

procedure TfmLoadDemandFromXML.acExitExecute(Sender: TObject);
begin
Close;
end;

function TfmLoadDemandFromXML.GetContractNo(PostNo: integer): integer;
begin
  quContract.Close;
  quContract.ParamByName('PostNo').AsInteger := PostNo;
  quContract.Open;
  if quContract.RecordCount > 0 then Result := quContractContractNo.AsInteger
                                else Result := -1;
  quContract.Close;
end;
function TfmLoadDemandFromXML.InsertOrderM: integer;
var NewNaklNo : integer;
begin
  quInsertOrderM.Close;
  NewNaklNo := AutoIncrement(dmDataModule.quWork, 'NaklNo', 'OrderM');
  PostNo    :=  GetPostNo(ADOQuery.FieldByName('OKPO').AsString);
  quInsertOrderM.ParamByName('NaklNo').AsInteger := NewNaklNo;
  quInsertOrderM.ParamByName('Nom').AsString     := ADOQuery.FieldByName('Nom').AsString;
  quInsertOrderM.ParamByName('PostNo').AsInteger := PostNo;
  quInsertOrderM.ParamByName('DateNakl').AsDate :=  ADOQuery.FieldByName('DateNakl').AsDateTime;
  quInsertOrderM.ParamByName('AddressNo').AsInteger := ADOQuery.FieldByName('AddressNo').AsInteger;
  quInsertOrderM.ParamByName('ServiceNo').AsInteger := ADOQuery.FieldByName('ServiceNo').AsInteger;
  quInsertOrderM.ParamByName('DateOpl1').AsDate := GetDateFromSQL + ADOQuery.FieldByName('DelayDay').AsInteger;
  if (PostNo <> -1) then
     begin
      quInsertOrderM.ExecSQL;
      Result := NewNaklNo;
     end else Result := -1;
end;

procedure TfmLoadDemandFromXML.InsertOrderD(NaklNo: integer);
var NewRasNo, TovarNo : integer;
begin
  quInsertOrderD.Close;
  NewRasNo := AutoIncrement(dmDataModule.quWork, 'RasNo', 'OrderD', 'NaklNo', NaklNo);
  TovarNo  := GetTovarNo(ADOQuery.FieldByName('BarCode').AsString);
  quInsertOrderD.ParamByName('NaklNo').AsInteger    := NaklNo;
  quInsertOrderD.ParamByName('RasNo').AsInteger     := NewRasNo;
  quInsertOrderD.ParamByName('TovarNo').AsInteger   := TovarNo;
  quInsertOrderD.ParamByName('ColnPrice').AsInteger := ADOQuery.FieldByName('ColnPrice').AsInteger;
  quInsertOrderD.ParamByName('Kol').AsFloat         := ADOQuery.FieldByName('Kol').AsFloat;
  quInsertOrderD.ParamByName('KolToNakl').AsFloat   :=  ADOQuery.FieldByName('Kol').AsFloat;
  quInsertOrderD.ParamByName('PriceOut').AsFloat    :=  ADOQuery.FieldByName('Price').AsFloat;
  if TovarNo <> -1 then quInsertOrderD.ExecSQL;
end;


end.
