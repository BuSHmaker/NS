unit CloseReturn1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, Grids, DBGridEh, Db, DBTables, Menus,
  ActnList, RxQuery, data, SelNakl0, Variants;

type
  TfmCloseReturn1 = class(TForm)
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    dsNaklPtoNaklR: TDataSource;
    DBGridEh1: TDBGridEh;
    acDel: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    quNaklPtoNaklR: TRxQuery;
    quNaklPtoNaklRNomR: TIntegerField;
    quNaklPtoNaklRDateNaklR: TDateTimeField;
    quNaklPtoNaklRSummaR: TBCDField;
    quNaklPtoNaklRSummaDolgR: TBCDField;
    quNaklPtoNaklRDateClose: TDateTimeField;
    quNaklPtoNaklRSumma: TBCDField;
    quNaklPtoNaklRUserName: TStringField;
    quNaklPtoNaklRDateNaklP: TDateTimeField;
    quNaklPtoNaklRSummaP: TBCDField;
    quNaklPtoNaklRSummaDolgP: TBCDField;
    quNaklPtoNaklRNaklRNaklNo: TIntegerField;
    quNaklPtoNaklRNaklPNaklNo: TIntegerField;
    quDelNaklPToNaklR: TQuery;
    quNaklPtoNaklRName: TStringField;
    StatusBar1: TStatusBar;
    PopupMenu2: TPopupMenu;
    N1: TMenuItem;
    quNaklPtoNaklRAddressNaklP: TStringField;
    quNaklPtoNaklRAddressNaklR: TStringField;
    quNaklPtoNaklRNomP: TStringField;
    quNaklPtoNaklRTypeRet: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
     SearchString:string;
    { Public declarations }
  end;

var
  fmCloseReturn1: TfmCloseReturn1;
  procedure NaklPToNaklR(RetSelNakl:TRetSelNakl);
implementation

uses post, GetDate0, IUtils;

{$R *.DFM}
procedure NaklPToNaklR(RetSelNakl:TRetSelNakl);
var
 TmpSQL:string;
begin
 if RetSelNakl.PostNo>0 then
  TmpSql:=TmpSql+' (NaklR.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (DateClose>=:DateBegin) and (DateClose<=:DateEnd) ';
  end;
 fmCloseReturn1:=TfmCloseReturn1.Create(Application);
 try
 with fmCloseReturn1 do
  begin
   if TmpSQL<>'' then
    begin
     quNaklPtoNaklR.MacroByName('_where').AsString:=TmpSQL;
     quNaklPtoNaklR.Prepare;
     if RetSelNakl.DateBegin>0 then
      begin
       quNaklPtoNaklR.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
       quNaklPtoNaklR.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
      end;
    end;
   quNaklPtoNaklR.Open;
   fmCloseReturn1.ShowModal;
  end;
 finally
 fmCloseReturn1.quNaklPtoNaklR.Close;
 fmCloseReturn1.Free;
 end;
end;

procedure TfmCloseReturn1.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmCloseReturn1.acDelExecute(Sender: TObject);
begin
 if (GetInfoDay(quNaklPtoNaklRDateNaklR.AsDateTime)=0) and (GetInfoDay(quNaklPtoNaklRDateNaklP.AsDateTime)=0) or (Data.CodeAccess=1) then
 begin
 if (Application.MessageBox('Вы уверены, что хотите удалить взаимозачет? ', 'Удаление взаимозачета',MB_YESNO)=IDYES) then
   begin
     quDelNaklPToNaklR.ParamByName('Type').AsString:=quNaklPtoNaklRTypeRet.AsString;
     quDelNaklPToNaklR.ParamByName('NaklP_NaklNo').AsInteger:=quNaklPtoNaklRNaklPNaklNo.asInteger;
     quDelNaklPToNaklR.ParamByName('NaklR_NaklNo').AsInteger:=quNaklPtoNaklRNaklRNaklNo.asInteger;
     quDelNaklPToNaklR.ExecSQL;

     quNaklPtoNaklR.Close;
     quNaklPtoNaklR.Open;
   end;
 end
 else Application.MessageBox('День закрыт', 'Внимание!',MB_OK);

end;

procedure TfmCloseReturn1.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
SetSortingInDBGridEh(quNaklPtoNaklR, DBGridEh1, ACol, 'NaklRNaklNo;NaklPNaklNo',
 VarArrayOf([quNaklPtoNaklRNaklRNaklNo.asInteger,quNaklPtoNaklRNaklPNaklNo.asInteger]));
end;

procedure TfmCloseReturn1.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmCloseReturn1.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

end.
