unit FirmList0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, StdCtrls, Mask, ToolEdit, ToolWin, Grids,
  DBGridEh, DB, DBTables, RxQuery, Menus;

type
  TfmFirmList = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    CEdit: TComboEdit;
    ToolButton5: TToolButton;
    tbExec: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    ActionList1: TActionList;
    acRun: TAction;
    acPrint: TAction;
    acExit: TAction;
    DBGridEh1: TDBGridEh;
    quListFirm: TRxQuery;
    dsListFirm: TDataSource;
    quWork: TQuery;
    quListFirmTradePointNo: TSmallintField;
    quListFirmTradePointName: TStringField;
    quListFirmPostNo: TSmallintField;
    quListFirmAddressNo: TSmallintField;
    quListFirmName: TStringField;
    quListFirmAddress: TStringField;
    quListFirmNotWorkPTP: TBooleanField;
    quListFirmNotWork: TBooleanField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ActionList2: TActionList;
    acPTP: TAction;
    acAddressPost: TAction;
    acPTP_AddressPost: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    acAll: TAction;
    acExcel: TAction;
    SaveDialogForExcel: TSaveDialog;
    procedure tbExitClick(Sender: TObject);
    procedure CEditButtonClick(Sender: TObject);
    procedure acRunExecute(Sender: TObject);
    procedure acPTPExecute(Sender: TObject);
    procedure acAddressPostExecute(Sender: TObject);
    procedure acPTP_AddressPostExecute(Sender: TObject);
    procedure acAllExecute(Sender: TObject);
    procedure acExcelExecute(Sender: TObject);
  private
    { Private declarations }
     SotrudNo,EmployeeNo: integer;
     SotrudName: String;
   
  public
    { Public declarations }
     procedure LoadAgent();
  end;

var
  fmFirmList: TfmFirmList;
  procedure FirmList();

implementation

uses  Sotrud, data,IUtils;

{$R *.dfm}

procedure FirmList();
begin
 fmFirmList:=TfmFirmList.Create(Application);
 try
 fmFirmList.SotrudNo:=-1;
 fmFirmList.ShowModal;
 finally
 fmFirmList.quListFirm.Close;
 fmFirmList.Free;
 end;
end;

procedure TfmFirmList.tbExitClick(Sender: TObject);
begin
 fmFirmList.Close;
end;

procedure TfmFirmList.LoadAgent();
var
 AgentInfo: TRetSotrud;
begin
 SotrudNo:=-1;
 AgentInfo:=EditSotrud(true);
 if (Data.SotrudNoForOrder = 0) or (Data.SotrudNoForOrder =  AgentInfo.SotrudNo) then begin      // для агентов выводить ттолько собственные долги
  SotrudNo:=AgentInfo.SotrudNo;
  SotrudName:=AgentInfo.SotrudName;
  CEdit.Text:=SotrudName;
 end;
end;


procedure TfmFirmList.CEditButtonClick(Sender: TObject);
begin
 LoadAgent();
end;

procedure TfmFirmList.acRunExecute(Sender: TObject);
begin
  quListFirm.Close;
  if SotrudNo= -1 then begin
    ShowMessage('Не выбран сотрудник');
    exit;
  end;
  try
  quWork.Close;
  quWork.SQL.Add('Select EmployeeNo FROM Sotrud WHERE SotrudNo=:SotrudNo');
  quWork.ParamByName('SotrudNo').AsInteger:=SotrudNo;
  quWork.Open;
  if (quWork.FieldByName('EmployeeNo').AsInteger = 0) then begin
   ShowMessage('Не привязан сотрудник к базе торговых точек');
   exit;
  end;

  EmployeeNo:=quWork.FieldByName('EmployeeNo').AsInteger ;
  quListFirm.ParamByName('SotrudNo').AsInteger:=SotrudNo;
  quListFirm.ParamByName('EmployeeNo').AsInteger:=EmployeeNo;
  quListFirm.Open;

  finally
  quWork.Close;
  end;

end;


procedure TfmFirmList.acPTPExecute(Sender: TObject);
begin
 quListFirm.Close;
 quListFirm.MacroByName('_Where').AsString:=' PTP.TradePointNo is not null ';
 quListFirm.Open;
end;

procedure TfmFirmList.acAddressPostExecute(Sender: TObject);
begin
 quListFirm.Close;
 quListFirm.MacroByName('_Where').AsString:=' PostNo is not null ';
 quListFirm.Open;
end;

procedure TfmFirmList.acPTP_AddressPostExecute(Sender: TObject);
begin
 quListFirm.Close;
 quListFirm.MacroByName('_Where').AsString:=' (PTP.TradePointNo is not null) and (PostNo is not null) ';
 quListFirm.Open;

end;

procedure TfmFirmList.acAllExecute(Sender: TObject);
begin
 quListFirm.Close;
 quListFirm.MacroByName('_Where').AsString:=' 0=0 ';
 quListFirm.Open;
end;

procedure TfmFirmList.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i,nRow:integer;
     CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
SaveDialogForExcel.FileName := 'Список фирм по '+SotrudName;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'Список фирм');
   HeaderCol(i, 1, 1,10, 'Код в БТТ');
   HeaderCol(i, 2, 1,15, 'Не работает');
   HeaderCol(i, 3, 2,65, 'Наименование ТТ');
   HeaderCol(i, 4, 2,30, 'Партнер');
   HeaderCol(i, 5, 2,40, 'Адрес');
   HeaderCol(i, 6, 1,15, 'Не работает');
   HeaderCol(i, 7, 1,10, 'Код клиента');
   HeaderCol(i, 8, 1,10, 'Код адреса');
   with quListFirm do
     begin
       DisableControls;
       First;
       nRow := 5;
       while not EOF do
          begin
           InsertCell(i, 1, nRow,quListFirmTradePointNo.AsString );
           InsertCell(i, 2, nRow,quListFirmNotWorkPTP.AsString );
           InsertCell(i, 3, nRow,quListFirmTradePointName.AsString );
           InsertCell(i, 4, nRow,quListFirmName.AsString);
           InsertCell(i, 5, nRow,quListFirmAddress.AsString);
           InsertCell(i, 6, nRow,quListFirmNotWork.AsString);
           InsertCell(i, 7, nRow,quListFirmPostNo.AsString);
           InsertCell(i, 8, nRow,quListFirmAddressNo.AsString);
           nRow := nRow+1;
           Next;
         end;
       EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);

end;

end.
