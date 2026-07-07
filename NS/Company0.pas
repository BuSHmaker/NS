unit Company0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, DB, DBTables, RxQuery,
  ActnList, ComCtrls, ToolWin;

type
  TfmCompany = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quWork: TQuery;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acUP: TAction;
    acDown: TAction;
    acExit: TAction;
    acOk: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acUPExecute(Sender: TObject);
    procedure acDownExecute(Sender: TObject);
    procedure acOkExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;
type
  TRetCompany=record
   CompanyNo:integer;
   CompanyName:string
end;

var
  fmCompany: TfmCompany;
  function Company(Select:boolean):TRetCompany;
implementation

uses EditCompany0, data;

{$R *.DFM}
function Company(Select:boolean):TRetCompany;
begin
 Result.CompanyNo:=0;
 fmCompany:=TfmCompany.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 fmCompany.RxDBGrid1.Col:=2;
 dmDataModule.quDelayGroup.Open;
 dmDataModule.quCompany.Open;
 if fmCompany.ShowModal=mrOk then
  begin
   Result.CompanyNo:=dmDataModule.quCompanyCompanyNo.AsInteger;
   Result.CompanyName:=dmDataModule.quCompanyCompanyName.AsString;
  end;
 finally
 dmDataModule.quCompany.Close;
 dmDataModule.quDelayGroup.Close;
 fmCompany.Free;
 end;
end;

procedure TfmCompany.RxDBGrid1DblClick(Sender: TObject);
begin
 EditCompany;
end;

procedure TfmCompany.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_RETURN:begin
             Key:=0;
             SearchString:='';
             RxDBGrid1DblClick(Sender);
            end;
  VK_DELETE:begin
             Key:=0;
             if (Data.CodeAccess <> 1) then Exit;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              dmDataModule.quCompany.Delete;
            end;
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quCompany.Append;
             EditCompany;
            end;
 end;
end;

procedure TfmCompany.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 CompanyNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 CompanyNo:=dmDataModule.quCompanyCompanyNo.AsInteger;
 dmDataModule.quCompany.Close;
 case ACol of
  0:dmDataModule.quCompany.MacroByName('_order').AsString:='CompanyNo';
  1:dmDataModule.quCompany.MacroByName('_order').AsString:='CompanyName';
  2:dmDataModule.quCompany.MacroByName('_order').AsString:='OrderColn';
  3:dmDataModule.quCompany.MacroByName('_order').AsString:='CompanyGroupName';
 end;
 dmDataModule.quCompany.Prepare;
 dmDataModule.quCompany.Open;
 dmDataModule.quCompany.Locate('CompanyNo',CompanyNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmCompany.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in Data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmCompany.acUPExecute(Sender: TObject);
var
 i,j,CurOrder,CurrCompanyNo:integer;
begin
 CurOrder:=dmDataModule.quCompanyOrderColn.AsInteger;
 CurrCompanyNo:=dmDataModule.quCompanyCompanyNo.AsInteger;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(OrderColn) OrderColn '+
                'from Company                    '+
                'where OrderColn<:OrderColn      ');
 quWork.ParamByName('OrderColn').AsInteger:=dmDataModule.quCompanyOrderColn.AsInteger;
 quWork.Open;
 i:=quWork.FieldByName('OrderColn').AsInteger;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('select CompanyNo from Company where OrderColn=:OrderColn');
 quWork.ParamByName('OrderColn').AsInteger:=i;
 quWork.Open;
 j:=quWork.FieldByName('CompanyNo').AsInteger;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('update Company set OrderColn=:OrderColn where CompanyNo=:CompanyNo');
 quWork.ParamByName('CompanyNo').AsSmallInt:=dmDataModule.quCompanyCompanyNo.AsInteger;
 quWork.ParamByName('OrderColn').AsSmallInt:=i;
 quWork.ExecSQL;

 quWork.ParamByName('CompanyNo').AsSmallInt:=j;
 quWork.ParamByName('OrderColn').AsSmallInt:=CurOrder;
 quWork.ExecSQL;
 dmDataModule.quCompany.Close;
 dmDataModule.quCompany.MacroByName('_order').AsString:='OrderColn';
 dmDataModule.quCompany.Open;
 dmDataModule.quCompany.Locate('CompanyNo',CurrCompanyNo,[]);
end;

procedure TfmCompany.acDownExecute(Sender: TObject);
var
 i,j,CurOrder,CurrCompanyNo:integer;
begin
 CurOrder:=dmDataModule.quCompanyOrderColn.AsInteger;
 CurrCompanyNo:=dmDataModule.quCompanyCompanyNo.AsInteger;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Min(OrderColn) OrderColn '+
                'from Company                    '+
                'where OrderColn>:OrderColn      ');
 quWork.ParamByName('OrderColn').AsInteger:=dmDataModule.quCompanyOrderColn.AsInteger;
 quWork.Open;
 i:=quWork.FieldByName('OrderColn').AsInteger;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('select CompanyNo from Company where OrderColn=:OrderColn');
 quWork.ParamByName('OrderColn').AsInteger:=i;
 quWork.Open;
 j:=quWork.FieldByName('CompanyNo').AsInteger;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('update Company set OrderColn=:OrderColn where CompanyNo=:CompanyNo');
 quWork.ParamByName('CompanyNo').AsSmallInt:=dmDataModule.quCompanyCompanyNo.AsInteger;
 quWork.ParamByName('OrderColn').AsSmallInt:=i;
 quWork.ExecSQL;

 quWork.ParamByName('CompanyNo').AsSmallInt:=j;
 quWork.ParamByName('OrderColn').AsSmallInt:=CurOrder;
 quWork.ExecSQL;
 dmDataModule.quCompany.Close;
 dmDataModule.quCompany.MacroByName('_order').AsString:='OrderColn';
 dmDataModule.quCompany.Open;
 dmDataModule.quCompany.Locate('CompanyNo',CurrCompanyNo,[]);
end;

procedure TfmCompany.acOkExecute(Sender: TObject);
begin
 fmCompany.Close;
 fmCompany.ModalResult:=mrOk;
end;

procedure TfmCompany.acExitExecute(Sender: TObject);
begin
 fmCompany.Close;
 fmCompany.ModalResult:=mrCancel;
end;

end.
