unit EditTPReCulcKoef;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, ExtCtrls,
  ToolEdit, CurrEdit, RXDBCtrl, Grids, DBGridEh, Menus, ActnList, ComCtrls,
  ToolWin;

type
  TfmEditTPReCulcKoef = class(TForm)
    Panel1: TPanel;
    Label7: TLabel;
    RxDBLookupCombo3: TRxDBLookupCombo;
    Label1: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    aFillTovar: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    aFillCompany: TAction;
    aFillCompany1: TMenuItem;
    ToolButton8: TToolButton;
    procedure aAddExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function GetListTovarInMatrix:string;
    procedure aEditExecute(Sender: TObject);
    procedure aFillTovarExecute(Sender: TObject);
    procedure aFillCompanyExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
          SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTPReCulcKoef: TfmEditTPReCulcKoef;
   procedure EnterEditTPReCulcKoef;

implementation
 uses  data_ptp,data_tp, iutils,Tovar0,EnterNumber,FillCompany;
{$R *.dfm}
procedure EnterEditTPReCulcKoef;
begin
 fmEditTPReCulcKoef:= TfmEditTPReCulcKoef.Create(Application);
 if not (DataProject_ptp.quTPReCulcKoef.State in [dsInsert]) then
   begin
     DataProject_ptp.quTPReCulcKoefDetail.MacroByName('_Where').AsString := ' rckd.TPReCulcKoefNo = '+DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsString;
     DataProject_ptp.quTPReCulcKoefDetail.Close;
     DataProject_ptp.quTPReCulcKoefDetail.Open;
   end;

 try
   PostWithMessage(DataProject_ptp.quTPReCulcKoef,fmEditTPReCulcKoef.ShowModal=mrOk);
 finally
   DataProject_ptp.quTPReCulcKoefDetail.Close;
   fmEditTPReCulcKoef.Free;
 end;

end;
procedure TfmEditTPReCulcKoef.aAddExecute(Sender: TObject);
var ListTovar : TList;
    Tovar : TTovar;
    i : integer;
    STovarNo : string;
    koef : double;
begin
  if not PostWithMessageExepted(DataProject_ptp.quTPReCulcKoef) then
  begin
  ListTovar := TovarMultiSelect(GetListTovarInMatrix);

  if ListTovar.Count > 0 then
  begin
   koef := EnterNumberValue('Введите коеффициент пересчета',1.0);
   if koef <> -1 then
     begin
       DataProject_ptp.quTPReCulcKoefDetail.Close;
       DataProject_ptp.quTPReCulcKoefDetail.MacroByName('_Where').AsString := ' rckd.TPReCulcKoefNo = '+DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsString;
       DataProject_ptp.quTPReCulcKoefDetail.Open;
      STovarNo := '';
      for i:=0 to ListTovar.Count-1 do
        begin
          Tovar := ListTovar[i];
          DataProject_ptp.quTPReCulcKoefDetail.Append;
          DataProject_ptp.quTPReCulcKoefDetailTPReCulcKoefNo.AsInteger := DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsInteger;
          DataProject_ptp.quTPReCulcKoefDetailTovarNo.AsInteger := Tovar.TovarNo;
          DataProject_ptp.quTPReCulcKoefDetailReCulcKoef.AsFloat :=koef;
          PostWithMessage(DataProject_ptp.quTPReCulcKoefDetail);
        end;
        DataProject_ptp.quTPReCulcKoefDetail.Close;
        DataProject_ptp.quTPReCulcKoefDetail.Open;
     end;
  end;
  end;
end;

procedure TfmEditTPReCulcKoef.aExitExecute(Sender: TObject);
begin

Close;
end;

procedure TfmEditTPReCulcKoef.aDelExecute(Sender: TObject);
begin
DeleteWithMessage('товар из списка',DataProject_ptp.quTPReCulcKoefDetail);
end;

procedure TfmEditTPReCulcKoef.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if (DataProject_ptp.quTPReCulcKoef.State in [dsInsert,dsEdit]) or (DataProject_ptp.quTPReCulcKoefDetail.State in [dsInsert,dsEdit]) then
  if (Application.MessageBox('Сохранить изменения?','Выход с сохранением',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
   begin
    if DataProject_ptp.quTPReCulcKoef.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPReCulcKoef);
    if DataProject_ptp.quTPReCulcKoefDetail.State in [dsInsert,dsEdit] then PostWithMessage(DataProject_ptp.quTPReCulcKoefDetail);
   end
   else
   begin
    if DataProject_ptp.quTPReCulcKoef.State in [dsInsert,dsEdit] then DataProject_ptp.quTPReCulcKoef.Cancel;
    if DataProject_ptp.quTPReCulcKoefDetail.State in [dsInsert,dsEdit] then DataProject_ptp.quTPReCulcKoefDetail.Cancel;
   end;
end;

function TfmEditTPReCulcKoef.GetListTovarInMatrix: string;
var TovarList : string;
begin
  TovarList := '';
  with DataProject_ptp do
  begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select TovarNo from TPReCulcKoefDetail where TPReCulcKoefNo = '+quTPReCulcKoefTPReCulcKoefNo.AsString);
     quWork.Open;
     quWork.First;
     while not quWork.Eof do
       begin
         TovarList := TovarList + quWork.FieldByName('TovarNo').AsString + ',';
         quWork.Next;
       end;
     quWork.Close;
     if TovarList <> '' then TovarList := Copy(TovarList,1, Length(TovarList)-1);
  end;
  Result := TovarList;
end;

procedure TfmEditTPReCulcKoef.aEditExecute(Sender: TObject);
var RetTovar:TRetTovar;
    koef : double;
    Number : Integer;
begin
  if DBGridEh1.Focused then
  if DataProject_ptp.quTPReCulcKoefDetail.RecordCount > 0 then
  begin
   RetTovar:= Tovar(True,GetListTovarInMatrix,DataProject_ptp.quTPReCulcKoefDetailTovarNo.AsInteger );
   if RetTovar.TovarNo > 0 then
   begin
    koef := EnterNumberValue('Введите коеффициент пересчета',DataProject_ptp.quTPReCulcKoefDetailReCulcKoef.AsFloat);
    if koef <> -1 then
     begin
      if not PostWithMessageExepted(DataProject_ptp.quTPReCulcKoef) then
      begin
       if not (DataProject_ptp.quTPReCulcKoefDetail.State  in [dsInsert,dsEdit]) then  DataProject_ptp.quTPReCulcKoefDetail.Edit;
       DataProject_ptp.quTPReCulcKoefDetailTovarNo.AsInteger := RetTovar.TovarNo;
       DataProject_ptp.quTPReCulcKoefDetailReCulcKoef.AsFloat :=koef;
       PostWithMessage(DataProject_ptp.quTPReCulcKoefDetail);
       Number := DataProject_ptp.quTPReCulcKoefDetailNumber.AsInteger;
       DataProject_ptp.quTPReCulcKoefDetail.Close;
       DataProject_ptp.quTPReCulcKoefDetail.Open;
       DataProject_ptp.quTPReCulcKoefDetail.Locate('Number', Number,[]);
      end;
     end;
   end;
  end;
end;

procedure TfmEditTPReCulcKoef.aFillTovarExecute(Sender: TObject);
begin
if (Application.MessageBox('Данные месяца будут перезатерты. Вы хотите внести все товары?','Заполнение',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
with DataProject_ptp do
 begin
    if not PostWithMessageExepted(DataProject_ptp.quTPReCulcKoef) then
    begin
     spFillTovarToTPReCulcKoef.ParamByName('@TPReCulcKoefNo').AsInteger:=quTPReCulcKoefTPReCulcKoefNo.AsInteger;
     spFillTovarToTPReCulcKoef.ExecProc;
     quTPReCulcKoefDetail.Close;
     quTPReCulcKoefDetail.MacroByName('_Where').AsString := ' rckd.TPReCulcKoefNo = '+DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsString;
     quTPReCulcKoefDetail.Open;
    end;
 end;
end;

procedure TfmEditTPReCulcKoef.aFillCompanyExecute(Sender: TObject);
begin
 if (Application.MessageBox('Коэффициенты в товарах по данным месяца будут перезаполнены. Продолжить?','Заполнение',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
with DataProject_ptp do
 begin
    if not PostWithMessageExepted(DataProject_ptp.quTPReCulcKoef) then
      begin
       FillCompanyTPReCulcKeof( quTPReCulcKoefTPReCulcKoefNo.AsInteger);
       quTPReCulcKoefDetail.Close;
       quTPReCulcKoefDetail.MacroByName('_Where').AsString := ' rckd.TPReCulcKoefNo = '+DataProject_ptp.quTPReCulcKoefTPReCulcKoefNo.AsString;
       quTPReCulcKoefDetail.Open;
      end;
 end;
end;

procedure TfmEditTPReCulcKoef.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
if DBGridEh1.Col in  [2,3] then
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEditTPReCulcKoef.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmEditTPReCulcKoef.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject_ptp.quTPReCulcKoefDetail, DBGridEh1, ACol, 'Number', DataProject_ptp.quTPReCulcKoefDetailNumber.AsInteger);
end;

end.
