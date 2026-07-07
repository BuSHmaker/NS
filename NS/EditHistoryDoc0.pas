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
    1:begin
       quDoc.SQL.Add('select NaklP.DateInsert,Users.UserName '+
                     'from NaklP,Users                       '+
                     'where (NaklP.UserNo=Users.UserNo) and  '+
                     '      (NaklP.NaklNo=:NaklNo)           ');
       TipDocString := '(1)'
     end;
    2:begin
       quDoc.SQL.Add('select NaklR.DateInsert,Users.UserName '+
                     'from NaklR,Users                       '+
                     'where (NaklR.UserNo=Users.UserNo) and  '+
                     '      (NaklR.NaklNo=:NaklNo)            ');
       TipDocString := '(2)'
      end;
    3:begin
       quDoc.SQL.Add('select ActTovarM.DateInsert,Users.UserName '+
                     'from ActTovarM left outer join Users on    '+
                     '      (ActTovarM.UserNo=Users.UserNo)      '+
                     'where (ActTovarM.ActNo=:NaklNo)           ');
       TipDocString := '(12)'
     end;
    4:begin
       quDoc.SQL.Add('select NaklRRet.DateTimeInsert DateInsert,Users.UserName '+
                     'from NaklRRet, Users                          '+
                     'where NaklRRet.UserNo = Users.UserNo          '+
                     '  and NaklRRet.NaklNo = :NaklNo               ');
       TipDocString := '(11)'
     end;
    5:begin
       quDoc.SQL.Add('select PlatP_.DateInsert,Users.UserName '+
                     'from PlatP_ left outer join Users on    '+
                     '    (PlatP_.UserNo = Users.UserNo)      '+
                     'Where PlatP_.PlatNo = :NaklNo           ');
       TipDocString := '(3)'
     end;
    6:begin
       quDoc.SQL.Add('select PlatR.DateInsert,Users.UserName '+
                     'from PlatR left outer join Users on    '+
                     '    (PlatR.UserNo = Users.UserNo)      '+
                     'Where PlatR.PlatNo = :NaklNo           ');
       TipDocString := '(4)'
     end;
    7:begin
       quDoc.SQL.Add('select PlatPKassa.DateInsert,Users.UserName '+
                     'from PlatPKassa left outer join Users on    '+
                     '    (PlatPKassa.UserNo = Users.UserNo)      '+
                     'Where PlatPKassa.PlatNo = :NaklNo           ');
       TipDocString := '(14)'
      end;
    8:begin
       quDoc.SQL.Add('select PlatRKassa.DateInsert,Users.UserName '+
                     'from PlatRKassa left outer join Users on    '+
                     '    (PlatRKassa.UserNo = Users.UserNo)      '+
                     'Where PlatRKassa.PlatNo = :NaklNo           ');
       TipDocString := '(15)'
      end;
    9:begin
       quDoc.SQL.Add('select M.DateInsert,Users.UserName '+
                     'from ReestrNalogNaklM M left outer join Users on    '+
                     '    (M.UserNo = Users.UserNo)      '+
                     'Where M.ReestrNo = :NaklNo           ');
       TipDocString := '(17)'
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
