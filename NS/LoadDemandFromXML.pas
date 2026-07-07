unit LoadDemandFromXML;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, StdCtrls, ComCtrls, ToolWin, DB, ADODB, DBTables,
  ZipMstr;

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
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function ExistDemand: Boolean;
    function InsertDemandM : integer;
  public
    { Public declarations }
  end;

var
  fmLoadDemandFromXML: TfmLoadDemandFromXML;
procedure LoadDemandFromXML;
implementation

uses data, IUtils;

{$R *.dfm}
procedure LoadDemandFromXML;
begin
  fmLoadDemandFromXML:= TfmLoadDemandFromXML.Create(Application);
  try
    fmLoadDemandFromXML.ShowModal;
  finally
    fmLoadDemandFromXML.Free;
  end;

end;
procedure TfmLoadDemandFromXML.FormShow(Sender: TObject);
var NewNaklNo : integer;
begin
 CurrentFolder := ExtractFilePath(ParamStr(0));
 OpenDialog.initialDir := CurrentFolder;
 if OpenDialog.Execute then
  if Application.MessageBox(PChar('Загрузить закупку из файла:  '+OpenDialog.FileName+' ?'),'ВНИМАНИЕ!',MB_YESNO) = 6 then
   begin
   if LoadedFiles(ExtractFileName(OpenDialog.FileName)) then
     begin
      Memo1.Lines.Add('Запись и распаковка файла... '+OpenDialog.FileName);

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
      ADOConnection.Open;
      ADOQuery.Close;
      ADOQuery.LoadFromFile(ExtractFileName(OpenDialog.FileName)+'.xml');
      ADOQuery.Open;
      if not ExistDemand then
        begin
        try
          NewNaklNo := InsertDemandM;
          if NewNaklNo <> -1 then
             begin
              ErrorTovar := TestDemandD(NewNaklNo);
              if ErrorTovar = '' then
                begin
                 SaveDemandD(NewNaklNo);
                 Memo1.Lines.Add(Points.CurrentItem.PointName+'...OK');
                end
                else Memo1.Lines.Add(Points.CurrentItem.PointName+'...На филиале товар отсутсвует.'+ErrorTovar);
             end else Memo1.Lines.Add(Points.CurrentItem.PointName+'...Поставщик отсутсвует. Закупка не записана')
        except on E: Exception do
           Memo1.Lines.Add(Points.CurrentItem.PointName+'...Сбой записи:'+E.Message +'. Закупка не записана');
        end;
          end else Memo1.Lines.Add(Points.CurrentItem.PointName+'...Закупка записывалась ранее. Закупка не записана');
      ADOQuery.Close;
      ADOConnection.close;
    end;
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
var NewNaklNo, PostNo : integer;
begin
  quInsertDemandM.Close;
  NewNaklNo := AutoIncrement(dmDataModule.quWork, 'NaklNo', 'DemandM');
  PostNo    :=  GetPostNo(ADOQuery.FieldByName('OKPO').AsString);
  quInsertDemandM.ParamByName('NaklNo').AsInteger := NewNaklNo;
  quInsertDemandM.ParamByName('GlobalDemandNo').AsInteger := ADOQuery.FieldByName('GlobalDemandNo').AsInteger;
  quInsertDemandM.ParamByName('Nom').AsInteger    := ADOQuery.FieldByName('Nom').AsInteger;
  quInsertDemandM.ParamByName('PostNo').AsInteger := PostNo;
  quInsertDemandM.ParamByName('DateNakl').AsDate :=  Get;
  quInsertDemandM.ParamByName('SkladNo').AsInteger := 1;
  quInsertDemandM.ParamByName('ContractNo').AsInteger := fmDemand.spSelectListDemandContractNo.AsInteger;
  quInsertDemandM.ParamByName('DateTimeBegin').AsDateTime := fmEditDemand.quDemandRDateTimeBegin.AsDateTime;
  quInsertDemandM.ParamByName('DateTimeEnd').AsDateTime := fmEditDemand.quDemandRDateTimeEnd.AsDateTime;
  if PostNo <> -1 then
     begin
      quInsertDemandM.ExecSQL;
      Result := NewNaklNo;
     end else Result := -1;
end;



end;

end.
