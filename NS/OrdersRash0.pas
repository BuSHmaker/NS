unit OrdersRash0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  ExtCtrls, SelPlat0, Menus;

type
  TfmOrdersRash = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quPlatR: TRxQuery;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dsPlat: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quPlatRPlatNo: TIntegerField;
    quPlatRNom: TIntegerField;
    quPlatRPostNo: TSmallintField;
    quPlatRName: TStringField;
    quPlatRSpravka: TStringField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatRBuh: TSmallintField;
    quPlatRNameBuh: TStringField;
    quPlatRSumma: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRTipNo: TSmallintField;
    quPlatRTipName: TStringField;
    quPlatRArticleId: TIntegerField;
    quPlatRFinCentreNo: TSmallintField;
    quPlatRFinCentreName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quPlatRUserNo: TSmallintField;
    quWork: TQuery;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quPlatRBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quPlatRBeforeDelete(DataSet: TDataSet);
    procedure quPlatRNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure quPlatRDatePlatChange(Sender: TField);
    procedure N1Click(Sender: TObject);
    procedure quPlatRAfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
    DatePlat_OldValue : TDateTime;
    PostName_OldValue : String;
    PostNo_OldValue   : Integer;
  public
    { Public declarations }
  end;

var
  fmOrdersRash: TfmOrdersRash;
  procedure OrdersRash(RetSelPlat:TRetSelPlat);
implementation

uses EditOrdersRash0, data, EditHistoryDoc0,WriteHistoryDoc0;



{$R *.DFM}
procedure OrdersRash(RetSelPlat:TRetSelPlat);
var
 TmpSQL:string;
begin
 Screen.Cursor:=crHourGlass;
 fmOrdersRash:=TfmOrdersRash.Create(Application);
 try

 TmpSQL:='';
 if RetSelPlat.PostNo>0 then
  TmpSql:='(PlatR.PostNo='+IntToStr(RetSelPlat.PostNo)+')';
 if (RetSelPlat.DateBegin>0) then
  if (RetSelPlat.DateEnd=0) then
   begin
    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and (DatePlat=:DateBegin) '
    else
     TmpSql:='(DatePlat=:DateBegin) ';
   end
  else
   begin
    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and (DatePlat>=:DateBegin) and (DatePlat<=:DateEnd) '
    else
     TmpSql:='(DatePlat>=:DateBegin) and (DatePlat<=:DateEnd) ';
   end;

 if TmpSQL<>'' then
  TmpSQL:=TmpSQL+' and ';

 case dmDataModule.FinCentreNo of
  0:TmpSQL:=TmpSQL+'0=0';
  else TmpSQL:=TmpSQL+' PlatR.FinCentreNo='+IntToStr(dmDataModule.FinCentreNo);
 end;
 //
 if Length(TmpSql)>0 then
  fmOrdersRash.quPlatR.MacroByName('_where').AsString:=TmpSQL;
 fmOrdersRash.quPlatR.Prepare;
 if RetSelPlat.DateBegin>0 then
  fmOrdersRash.quPlatR.ParamByName('DateBegin').AsDate:=RetSelPlat.DateBegin;
 if RetSelPlat.DateEnd>0 then
  fmOrdersRash.quPlatR.ParamByName('DateEnd').AsDate:=RetSelPlat.DateEnd;

 fmOrdersRash.quTipNakl.Open;
 fmOrdersRash.quPlatR.Open;
 Screen.Cursor:=crDefault;
 fmOrdersRash.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmOrdersRash.quPlatR.Close;
 fmOrdersRash.quTipNakl.Close;
 fmOrdersRash.Free;
 end;
end;

procedure TfmOrdersRash.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 PlatNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PlatNo:=quPlatRPlatNo.AsInteger;
 quPlatR.Close;
 case ACol of
  0:quPlatR.MacroByName('_order').AsString:='PlatNo';
  1:quPlatR.MacroByName('_order').AsString:='Nom';
  2:quPlatR.MacroByName('_order').AsString:='DatePlat,Name';
  3:quPlatR.MacroByName('_order').AsString:='Buh,DatePlat,Name';
  4:quPlatR.MacroByName('_order').AsString:='Name,DatePlat';
  5:quPlatR.MacroByName('_order').AsString:='Summa';
  6:quPlatR.MacroByName('_order').AsString:='PlatR.TipNo,DatePlat,Name';
 end;
 quPlatR.Prepare;
 quPlatR.Open;
 quPlatR.Locate('PlatNo',PlatNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOrdersRash.quPlatRBeforePost(DataSet: TDataSet);
begin
 if quPlatR.State in [dsInsert] then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatR ');
   dmDataModule.quWork.Open;
   quPlatRPlatNo.AsInteger:=dmDataModule.quWork.FieldByName('PlatNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  begin
   if DatePlat_OldValue <> quPlatRDatePlat.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                       ' VALUES(4, :DocNo, :Spravka,:UserNo, 6)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatRPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DatePlat_OldValue)+
                                                  ' на '+quPlatRDatePlat.AsString;
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ExecSQL;
       end;

   if PostNo_OldValue <> quPlatRPostNo.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                       ' VALUES(4, :DocNo, :Spravka,:UserNo, 9)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatRPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменен партнер с <'+ PostName_OldValue+'> (код '+IntToStr(PostNo_OldValue)+') '+
                                                  ' на <'+quPlatRName.AsString+'> (код '+quPlatRPostNo.AsString+')';
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ExecSQL;
       end;

   UpdateSQL1.Apply(ukModify);
  end;
end;

procedure TfmOrdersRash.RxDBGrid1DblClick(Sender: TObject);
begin
 EditOrdersRash;
end;

procedure TfmOrdersRash.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:EditOrdersRash;
  VK_INSERT:begin
             Key:=0;
             quPlatR.Insert;
             EditOrdersRash;
            end;
  VK_DELETE:begin
              if (ssCtrl in Shift) then Key:=0;
              if (GetInfoDay(quPlatRDatePlat.AsDateTime)=0)  then
               begin
                if (dmDataModule.FinCentreNo=quPlatRFinCentreNo.AsInteger) then
                 begin
                  if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
                   begin
                    Key:=0;
                    quPlatR.Delete;
                   end;
                 end
                else
                 Application.MessageBox('У вас нет прав удалять платежи!','Удаление',MB_OK);
               end
               else
                Application.MessageBox('День закрыт. Удалить нельзя!','Удаление',MB_OK);
            end;
 end;
end;

procedure TfmOrdersRash.quPlatRBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
 WriteHistoryDoc(4,quPlatRPlatNo.AsInteger,'Удален расходный ордер |'+quPlatRNameBuh.AsString+
                 ' | на сумму '+quPlatRSumma.AsString+' грн | <'+quPlatRName.AsString+ '> от '+ quPlatRDatePlat.AsString,4);

end;

procedure TfmOrdersRash.quPlatRNewRecord(DataSet: TDataSet);
begin
 quPlatRDatePlat.AsDateTime:=Date();
 quPlatRSumma.AsFloat:=0;
 quPlatRBuh.AsInteger:=1;
 quPlatRFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatRUserNo.AsInteger:=Data.UserNo;
end;

procedure TfmOrdersRash.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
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
  end;
end;

procedure TfmOrdersRash.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmOrdersRash.FormKeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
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

procedure TfmOrdersRash.quPlatRDatePlatChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(quPlatRDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   quPlatR.RevertRecord;
  end;
end;

procedure TfmOrdersRash.N1Click(Sender: TObject);
begin
 EditHistoryDoc(6,quPlatRPlatNo.AsInteger);
end;

procedure TfmOrdersRash.quPlatRAfterEdit(DataSet: TDataSet);
begin
 DatePlat_OldValue:= quPlatRDatePlat.AsDateTime;
 PostName_OldValue:= quPlatRName.AsString;
 PostNo_OldValue  := quPlatRPostNo.AsInteger;
end;

end.
