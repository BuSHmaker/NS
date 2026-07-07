unit CompanyForStoreCheck0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, ExtCtrls;

type
  TfmCompanyForStoreCheck = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quCompany: TRxQuery;
    quCompanyCompanyName: TStringField;
    quCompanyKol: TIntegerField;
    quCompanyCompanyNo: TSmallintField;
    dsCompany: TDataSource;
    UpdateSQL1: TUpdateSQL;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
 TReturnCompany=class(TObject)
   CompanyNo  :SmallInt;
   Kol        :Integer;
   CompanyName:string;

   constructor Create(fCompanyNo:SmallInt; fCompanyName:string; fKol:Integer);
end;

var
  fmCompanyForStoreCheck: TfmCompanyForStoreCheck;
  procedure CompanyForStoreCheck(NaklNo: integer;var ListCompany: TList;var SmOK: boolean);

implementation

{$R *.dfm}
procedure CompanyForStoreCheck(NaklNo: integer;var ListCompany: TList; var SmOK: boolean);
begin
 fmCompanyForStoreCheck:=TfmCompanyForStoreCheck.Create(Application);
 try
 with fmCompanyForStoreCheck do
  begin
   RxDBGrid1.Col:=2;
   quCompany.ParamByName('NaklNo').AsInteger:=NaklNo;
   quCompany.Open;
   SmOk:=false;
   if ShowModal=mrOk then
    begin
     SmOK:=true;
     quCompany.First;
     while not quCompany.Eof do
      begin
       if (quCompanyKol.asString <> '') and (quCompanyCompanyNo.AsInteger > 0) then
        begin
         ListCompany.Add(TReturnCompany.Create(quCompanyCompanyNo.AsInteger,quCompanyCompanyName.AsString,quCompanyKol.AsInteger ));
        end;
       quCompany.Next;
      end;
    end;
  end;
 finally
 fmCompanyForStoreCheck.quCompany.Close;
 fmCompanyForStoreCheck.Free;
 end;

end;

constructor TReturnCompany.Create(fCompanyNo:SmallInt; fCompanyName:string; fKol:Integer);
begin
 CompanyNo:=fCompanyNo;
 CompanyName:=fCompanyName;
 Kol:=fKol;
end;

end.
