unit OrdersPrih0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  ExtCtrls, SelPlat0, Menus;

type
  TfmOrdersPrih = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quPlatP: TRxQuery;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dsPlat: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quPlatPPlatNo: TIntegerField;
    quPlatPNom: TIntegerField;
    quPlatPPostNo: TSmallintField;
    quPlatPName: TStringField;
    quPlatPSpravka: TStringField;
    quPlatPBuh: TSmallintField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatPBuhName: TStringField;
    quPlatPSumma: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    quWork: TQuery;
    PopupMenu1: TPopupMenu;
    Correct: TMenuItem;
    spCorrectChek: TStoredProc;
    quPlatPTipName: TStringField;
    quPlatPArticleID: TIntegerField;
    quPlatPTipNo: TSmallintField;
    quPlatPFinCentreName: TStringField;
    quPlatPFinCentreNo: TSmallintField;
    quPlatPUserNo: TSmallintField;
    N1: TMenuItem;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quPlatPBeforeDelete(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CorrectClick(Sender: TObject);
    procedure quPlatPDatePlatChange(Sender: TField);
    procedure N1Click(Sender: TObject);
    procedure quPlatPAfterEdit(DataSet: TDataSet);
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
  fmOrdersPrih: TfmOrdersPrih;
  procedure OrdersPrih(RetSelPlat:TRetSelPlat);
implementation

uses EditOrdersPrih0, data, EditHistoryDoc0, WriteHistoryDoc0;


{$R *.DFM}
procedure OrdersPrih(RetSelPlat:TRetSelPlat);
var
 TmpSQL : string;
begin
 Screen.Cursor := crHourGlass;
 fmOrdersPrih := TfmOrdersPrih.Create(Application);
 try

 if Data.CodeAccess > 2 then TmpSQL:='PlatP.Buh <> 3'
                        else TmpSQL:='';
 if RetSelPlat.PostNo>0 then
  if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and (PlatP.PostNo='+IntToStr(RetSelPlat.PostNo)+')'
     else
     TmpSql:='(PlatP.PostNo='+IntToStr(RetSelPlat.PostNo)+')';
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
  else TmpSQL:=TmpSQL+' PlatP.FinCentreNo='+IntToStr(dmDataModule.FinCentreNo);
 end;

 //
 if Length(TmpSql)>0 then
  fmOrdersPrih.quPlatP.MacroByName('_where').AsString:=TmpSQL;
 fmOrdersPrih.quPlatP.Prepare;
 if (RetSelPlat.DateBegin>0) then
  fmOrdersPrih.quPlatP.ParamByName('DateBegin').AsDate:=RetSelPlat.DateBegin;
 if (RetSelPlat.DateEnd>0) then
  fmOrdersPrih.quPlatP.ParamByName('DateEnd').AsDate:=RetSelPlat.DateEnd;

 fmOrdersPrih.quTipNakl.Open;
 fmOrdersPrih.quPlatP.Open;
 Screen.Cursor:=crDefault;
 fmOrdersPrih.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmOrdersPrih.quPlatP.Close;
 fmOrdersPrih.quTipNakl.Close;
 fmOrdersPrih.Free;
 end;
end;
procedure TfmOrdersPrih.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 PlatNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PlatNo:=quPlatPPlatNo.AsInteger;
 quPlatP.Close;
 case ACol of
  0:quPlatP.MacroByName('_order').AsString:='PlatNo';
  1:quPlatP.MacroByName('_order').AsString:='Nom,DatePlat';
  2:quPlatP.MacroByName('_order').AsString:='DatePlat,Name';
  3:quPlatP.MacroByName('_order').AsString:='Buh,DatePlat,Name';
  4:quPlatP.MacroByName('_order').AsString:='Name,DatePlat';
  5:quPlatP.MacroByName('_order').AsString:='Summa';
  6:quPlatP.MacroByName('_order').AsString:='PlatP.TipNo,DatePlat';
  7:quPlatP.MacroByName('_order').AsString:='FinCentreName,DatePlat';
 end;
 quPlatP.Prepare;
 quPlatP.Open;
 quPlatP.Locate('PlatNo',PlatNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOrdersPrih.quPlatPBeforePost(DataSet: TDataSet);
begin
 if quPlatP.State in [dsInsert] then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatP_ ');
   quWork.Open;
   quPlatPPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  begin
   if DatePlat_OldValue <> quPlatPDatePlat.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                       ' VALUES(3, :DocNo, :Spravka,:UserNo, 6)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatPPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DatePlat_OldValue)+
                                                  ' на '+quPlatPDatePlat.AsString;
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ExecSQL;
       end;

   if PostNo_OldValue <> quPlatPPostNo.NewValue then
       begin
        quWork.Close;
        quWork.SQL.Clear;
        quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                       ' VALUES(3, :DocNo, :Spravka,:UserNo, 9)');
        quWork.Prepare;
        quWork.ParamByName('DocNo').AsInteger := quPlatPPlatNo.AsInteger;
        quWork.ParamByName('Spravka').AsString := 'Изменен партнер с <'+ PostName_OldValue+'> (код '+IntToStr(PostNo_OldValue)+') '+
                                                  ' на <'+quPlatPName.AsString+'> (код '+quPlatPPostNo.AsString+')';
        quWork.ParamByName('UserNo').AsInteger := data.UserNo;
        quWork.ExecSQL;
       end;

   UpdateSQL1.Apply(ukModify);
  end
end;

procedure TfmOrdersPrih.RxDBGrid1DblClick(Sender: TObject);
begin
 EditOrdersPrih;
end;

procedure TfmOrdersPrih.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:EditOrdersPrih;
  VK_INSERT:begin
             Key:=0;
             quPlatP.Insert;
             EditOrdersPrih;
            end;
  VK_DELETE:begin
             if (ssCtrl in Shift) then Key:=0;
              if (GetInfoDay(quPlatPDatePlat.AsDateTime)=0)  then
               begin
                if (dmDataModule.FinCentreNo=quPlatPFinCentreNo.AsInteger) then
                 begin
                  if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
                   begin
                    Key:=0;
                    quPlatP.Delete;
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

procedure TfmOrdersPrih.quPlatPBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
 WriteHistoryDoc(3,quPlatPPlatNo.AsInteger,'Удален приходный ордер |'+quPlatPBuhName.AsString+
                 ' | на сумму '+quPlatPSumma.AsString+' грн | <'+quPlatPName.AsString+ '> от '+ quPlatPDatePlat.AsString,4);
end;

procedure TfmOrdersPrih.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=GetDateFromSQL;
 quPlatPBuh.AsInteger:=1;
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatPUserNo.AsInteger:=Data.UserNo;
end;

procedure TfmOrdersPrih.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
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

procedure TfmOrdersPrih.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfmOrdersPrih.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmOrdersPrih.CorrectClick(Sender: TObject);
begin
 if (Application.MessageBox('Функцию запускать только после успешного пробития повторного чека с полной оплатой. Продолжим ?','Внимание',MB_YESNO)=IDYES) then
   begin
      spCorrectChek.ParamByName('@PlatNo').AsInteger := quPlatPPlatNo.AsInteger;
      spCorrectChek.Prepare;
      spCorrectChek.ExecProc;
   end;
end;

procedure TfmOrdersPrih.quPlatPDatePlatChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(quPlatPDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   quPlatP.RevertRecord;
  end;
end;

procedure TfmOrdersPrih.N1Click(Sender: TObject);
begin
 EditHistoryDoc(5,quPlatPPlatNo.AsInteger);
end;

procedure TfmOrdersPrih.quPlatPAfterEdit(DataSet: TDataSet);
begin
 DatePlat_OldValue:= quPlatPDatePlat.AsDateTime;
 PostName_OldValue:= quPlatPName.AsString;
 PostNo_OldValue  := quPlatPPostNo.AsInteger;
end;

end.
