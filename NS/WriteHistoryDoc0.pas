unit WriteHistoryDoc0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables;

type
  TfmHistoryDoc = class(TForm)
    quWriteHistoryDoc: TQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmHistoryDoc: TfmHistoryDoc;
  procedure WriteHistoryDoc(TipDoc:SmallInt;DocNo:integer;Spravka:string;TipChange:integer);
implementation

uses data;

{$R *.DFM}
procedure WriteHistoryDoc(TipDoc:SmallInt;DocNo:integer;Spravka:string;TipChange:integer);
begin
 fmHistoryDoc:=TfmHistoryDoc.Create(Application);
 try
 with fmHistoryDoc do
  begin
//  if data.InsertHistoryDoc then
    begin
     quWriteHistoryDoc.ParamByName('TipDoc').AsInteger:=TipDoc;
     quWriteHistoryDoc.ParamByName('DocNo').AsInteger:=DocNo;
     quWriteHistoryDoc.ParamByName('Spravka').AsString:=Spravka;
     quWriteHistoryDoc.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWriteHistoryDoc.ParamByName('TipChange').AsInteger:=TipChange;
     quWriteHistoryDoc.ExecSQL;
   end;
  end;
 finally
 fmHistoryDoc.Free;
 end;
end;

end.
