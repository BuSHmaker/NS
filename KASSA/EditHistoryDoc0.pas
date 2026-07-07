unit EditHistoryDoc0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  Mask, DBCtrls, RxQuery;

type
  TfmEditHistoryDoc = class(TForm)
    quHistoryDoc1: TQuery;
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    quHistoryDoc1HistoryNo: TAutoIncField;
    quHistoryDoc1TipDoc: TSmallintField;
    quHistoryDoc1DocNo: TIntegerField;
    quHistoryDoc1Spravka: TStringField;
    dsHistoryDoc: TDataSource;
    quHistoryDoc1DateTimeInsert: TDateTimeField;
    Panel1: TPanel;
    quDoc: TQuery;
    bbExit: TBitBtn;
    quDocDateInsert: TDateTimeField;
    quDocUserName: TStringField;
    deDateInsert: TDBEdit;
    deUserName: TDBEdit;
    dsDoc: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    quHistoryDoc1UserName: TStringField;
    quHistoryDoc: TRxQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditHistoryDoc: TfmEditHistoryDoc;
  procedure EditHistoryDoc(TipDoc,DocNo:integer);
implementation

{$R *.DFM}
procedure EditHistoryDoc(TipDoc,DocNo:integer);
var TipDocString : string;
begin
 fmEditHistoryDoc:=TfmEditHistoryDoc.Create(Application);
 try
 with fmEditHistoryDoc do
  begin
   quDoc.SQL.Clear;
   case TipDoc of
    7:begin
       quDoc.SQL.Add('select PlatPKassa.DateInsert,UsersKassa.UserName '+
                     'from PlatPKassa left outer join UsersKassa on    '+
                     '    (PlatPKassa.UserNo = UsersKassa.UserNo)      '+
                     'Where PlatPKassa.PlatNo = :NaklNo           ');
       TipDocString := '(14)'
      end;
    8:begin
       quDoc.SQL.Add('select PlatRKassa.DateInsert,UsersKassa.UserName '+
                     'from PlatRKassa left outer join UsersKassa on    '+
                     '    (PlatRKassa.UserNo = UsersKassa.UserNo)      '+
                     'Where PlatRKassa.PlatNo = :NaklNo           ');
       TipDocString := '(15)'
      end;

   end;
   quDoc.ParamByName('NaklNo').AsInteger:=DocNo;
   quDoc.Open;

   quHistoryDoc.MacroByName('_TipDoc').AsString:=TipDocString;
   quHistoryDoc.ParamByName('DocNo').AsInteger:=DocNo;
   quHistoryDoc.Open;
   fmEditHistoryDoc.ShowModal;
  end;
 finally
 fmEditHistoryDoc.quHistoryDoc.Close;
 fmEditHistoryDoc.quDoc.Close;
 fmEditHistoryDoc.Free;
 end;
end;

end.
