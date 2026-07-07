unit OtherDocs0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, data, SelNakl0;

type
  TfmOtherDoc = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quOtherDoc: TRxQuery;
    dsOtherDoc: TDataSource;
    quOtherDocDocNo: TIntegerField;
    quOtherDocDateDoc: TDateTimeField;
    quOtherDocTip: TSmallintField;
    quOtherDocTipOtherDoc: TSmallintField;
    quOtherDocSumma: TBCDField;
    quOtherDocSpravka: TStringField;
    quTipsOtherDoc: TQuery;
    quTipsOtherDocTipOtherDoc: TSmallintField;
    quTipsOtherDocNameTipOtherDoc: TStringField;
    quOtherDocNameTipOtherDoc: TStringField;
    quTip: TQuery;
    quOtherDocTipName: TStringField;
    bbExit: TBitBtn;
    quOtherDocName: TStringField;
    UpdateOtherDoc: TUpdateSQL;
    quWork: TQuery;
    quOtherDocPostNo: TSmallintField;
    quOtherDocBuh: TSmallintField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quOtherDocNameBuh: TStringField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quOtherDocBeforePost(DataSet: TDataSet);
    procedure quOtherDocNewRecord(DataSet: TDataSet);
    procedure quOtherDocBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmOtherDoc: TfmOtherDoc;
  procedure OtherDoc(RetSelNakl:TRetSelNakl);
implementation

uses EditOtherDoc0;

{$R *.DFM}

procedure OtherDoc(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmOtherDoc:=TfmOtherDoc.Create(Application);
 try
 with fmOtherDoc do
  begin
   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='(OtherDoc.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
   if (RetSelNakl.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateDoc>=:DateBegin) and (DateDoc<=:DateEnd) ';
    end;

   //
   if Length(TmpSql)>0 then
    quOtherDoc.MacroByName('_where').AsString:=TmpSQL;
   quOtherDoc.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     quOtherDoc.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quOtherDoc.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   quOtherDoc.Open;
   Screen.Cursor:=crDefault;
   fmOtherDoc.ShowModal;
  end
 finally
 fmOtherDoc.Free;
 end;
end;

procedure TfmOtherDoc.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 DocNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 DocNo:=quOtherDocDocNo.AsInteger;
 quOtherDoc.Close;
 case ACol of
  0:quOtherDoc.MacroByName('_order').AsString:='OtherDoc.DocNo';
  1:quOtherDoc.MacroByName('_order').AsString:='OtherDoc.DateDoc,Post.Name';
  2:quOtherDoc.MacroByName('_order').AsString:='OtherDoc.Tip,OtherDoc.DateDoc,Post.Name';
  3:quOtherDoc.MacroByName('_order').AsString:='Post.Name,OtherDoc.DateDoc';
  4:quOtherDoc.MacroByName('_order').AsString:='OtherDoc.TipOtherDoc,OtherDoc.DateDoc,Post.Name';
  5:quOtherDoc.MacroByName('_order').AsString:='OtherDoc.Summa,OtherDoc.DateDoc,Post.Name';
 end;
 quOtherDoc.Open;
 quOtherDoc.Locate('DocNo',DocNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOtherDoc.RxDBGrid1DblClick(Sender: TObject);
begin
 EditOtherDoc;
end;

procedure TfmOtherDoc.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key  of
  VK_RETURN:begin
             SearchString:='';
             Key:=0;
             EditOtherDoc;
            end;
  VK_INSERT:begin
             Key:=0;
             quOtherDoc.Append;
             EditOtherDoc;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              begin
               quOtherDoc.Delete;
              end;
            end;
 end;
end;

procedure TfmOtherDoc.quOtherDocBeforePost(DataSet: TDataSet);
begin
 if quOtherDoc.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DocNo) DocNo from OtherDoc');
   quWork.Open;
   quOtherDocDocNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateOtherDoc.Apply(ukInsert);
  end
 else
  UpdateOtherDoc.Apply(ukModify);
end;

procedure TfmOtherDoc.quOtherDocNewRecord(DataSet: TDataSet);
begin
 quOtherDocDateDoc.AsDateTime:=Date();
 quOtherDocTip.AsInteger:=1;
 quOtherDocSumma.AsFloat:=0;
 quOtherDocTipOtherDoc.AsInteger:=1;
 quOtherDocBuh.AsInteger:=2;
end;

procedure TfmOtherDoc.quOtherDocBeforeDelete(DataSet: TDataSet);
begin
 UpdateOtherDoc.Apply(ukDelete);
end;

end.

