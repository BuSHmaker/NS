unit SetPrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, Menus, Grids, DBGrids, RXDBCtrl, ComCtrls, ToolWin,
  DBGridEh, StdCtrls, Buttons, ExtCtrls, DBTables, DB, RxQuery, data, IUtils;

type
  TfmSetPrice = class(TForm)
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ActionList1: TActionList;
    acPrint: TAction;
    acExit: TAction;
    acAdd: TAction;
    acDel: TAction;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    quSetPrice: TRxQuery;
    DBGridEh1: TDBGridEh;
    dsSetPrice: TDataSource;
    quSetPriceDocNo: TIntegerField;
    quSetPriceContractNo: TSmallintField;
    quSetPriceAppendixNo: TSmallintField;
    quSetPriceDateDoc: TDateTimeField;
    quSetPriceUserNo: TSmallintField;
    quSetPriceDateInsert: TDateTimeField;
    quSetPriceUserSetPriceNo: TSmallintField;
    quSetPriceDateSetPrice: TDateTimeField;
    quSetPriceSpravka: TStringField;
    quSetPriceIsReady: TBooleanField;
    quSetPriceName: TStringField;
    quSetPricePostNo: TSmallintField;
    quSetPriceDateAppendix: TDateTimeField;
    quSetPriceUserName: TStringField;
    UpSetPrice: TUpdateSQL;
    quWork: TQuery;
    quSetPriceUserName1: TStringField;
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acAddExecute(Sender: TObject);
    procedure quSetPriceBeforePost(DataSet: TDataSet);
    procedure quSetPriceNewRecord(DataSet: TDataSet);
    procedure quSetPriceBeforeDelete(DataSet: TDataSet);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    RetSelN:TRetSelNakl;
    SearchString, SQLString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSetPrice: TfmSetPrice;
  procedure SetPriceList(RetSelNakl:TRetSelNakl);

implementation
uses DateUtils, EditSetPrice0;

{$R *.dfm}
procedure SetPriceList(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmSetPrice:=TfmSetPrice.Create(Application);
 fmSetPrice.RetSelN := RetSelNakl;

 try
 if (RetSelNakl.DateBegin=0) and
    (RetSelNakl.PostNo=0) then
  begin
   RetSelNakl.DateBegin:=EncodeDate(2002,01,01);
   RetSelNakl.DateEnd:=Date()+60;
  end;

 TmpSql:='0=0 ';
 if RetSelNakl.PostNo>0 then
  TmpSql:=TmpSql+' and (Post.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (DateDoc>=:DateBegin) and (DateDoc<=:DateEnd) ';
  end;

 //
 if Length(TmpSql)>0 then
  fmSetPrice.quSetPrice.MacroByName('_where').AsString:=TmpSQL;
 fmSetPrice.quSetPrice.MacroByName('_OrderBy').AsString:= ' DocNo';
 fmSetPrice.quSetPrice.Prepare;
 if (RetSelNakl.DateBegin>0) then
  begin
   fmSetPrice.quSetPrice.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
   fmSetPrice.quSetPrice.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
  end;
 fmSetPrice.quSetPrice.Open;
 fmSetPrice.quSetPrice.Last;
 Screen.Cursor:=crDefault;
 fmSetPrice.SQLString :=fmSetPrice.quSetPrice.MacroByName('_where').AsString;
// fmStoreCheckList.ReCountList;
 fmSetPrice.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmSetPrice.quSetPrice.Close;
 fmSetPrice.Free;
 end;
end;

procedure TfmSetPrice.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quSetPrice, DBGridEh1, ACol, 'DocNo', quSetPriceDocNo.AsInteger);
end;

procedure TfmSetPrice.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditSetPrice;
            end;
 end;

end;

procedure TfmSetPrice.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmSetPrice.acAddExecute(Sender: TObject);
begin
 quSetPrice.Append;
 EditSetPrice;
 SetSortingInDBGridEh(quSetPrice, DBGridEh1, -1, 'DocNo', quSetPriceDocNo.AsInteger);

end;

procedure TfmSetPrice.quSetPriceBeforePost(DataSet: TDataSet);
begin
 if quSetPrice.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DocNo) DocNo from SetPriceM ');
   quWork.Open;
   quSetPriceDocNo.AsInteger:=quWork.FieldByName('DocNo').AsInteger+1;
   quWork.Close;
   UpSetPrice.Apply(ukInsert);
  end
 else
  begin
   UpSetPrice.Apply(ukModify);
  end;

end;

procedure TfmSetPrice.quSetPriceNewRecord(DataSet: TDataSet);
begin
 quSetPriceDateDoc.AsDateTime:=Date();
 quSetPriceDateInsert.AsDateTime:=Now();
 quSetPriceUserNo.AsInteger:=data.UserNo;
 quSetPriceIsReady.asBoolean := false;

end;

procedure TfmSetPrice.quSetPriceBeforeDelete(DataSet: TDataSet);
begin
  UpSetPrice.Apply(ukDelete);
end;

procedure TfmSetPrice.DBGridEh1DblClick(Sender: TObject);
begin
 EditSetPrice;
end;

procedure TfmSetPrice.acDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from SetPriceColnPrice where DocNo=:DocNo');
   quWork.ParamByName('DocNo').AsInteger:=quSetPriceDocNo.AsInteger;
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('delete from SetPriceD where DocNo=:DocNo');
   quWork.ParamByName('DocNo').AsInteger:=quSetPriceDocNo.AsInteger;
   quWork.ExecSQL;

   quSetPrice.Delete;
  end;

end;

procedure TfmSetPrice.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acDel.Enabled:= ((data.UserNo = quSetPriceUserNo.AsInteger) or (data.CodeAccess = 1))
end;

end.
