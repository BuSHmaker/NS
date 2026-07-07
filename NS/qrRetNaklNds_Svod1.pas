unit qrRetNaklNds_Svod1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrRetNaklNds_Svod_1 = class(TQuickRep)
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRBand3: TQRBand;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel33: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRShape17: TQRShape;
    QRLabel49: TQRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodDateNakl: TDateTimeField;
    quRashodKol: TBCDField;
    quRashodPrice: TBCDField;
    QRLabel22: TQRLabel;
    quWork: TQuery;
    quRashodReason: TStringField;
    QRDBText2: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel23: TQRLabel;
    QRShape18: TQRShape;
    procedure QRLabel66Print(sender: TObject; var Value: String);
    procedure QRLabel67Print(sender: TObject; var Value: String);
    procedure QRLabel68Print(sender: TObject; var Value: String);
    procedure QRLabel69Print(sender: TObject; var Value: String);
    procedure QRLabel33Print(sender: TObject; var Value: String);
    procedure QRLabel49Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrRetNaklNds_Svod_1: TqrRetNaklNds_Svod_1;

implementation

uses data;



{$R *.DFM}

procedure TqrRetNaklNds_Svod_1.QRLabel66Print(sender: TObject; var Value: String);
begin
 Value:=quRashodEdIzm.AsString;
end;

procedure TqrRetNaklNds_Svod_1.QRLabel67Print(sender: TObject; var Value: String);
begin
 Value:=format('%.6n',[quRashodPrice.AsFloat/1.2]);
end;

procedure TqrRetNaklNds_Svod_1.QRLabel68Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[-quRashodKol.AsFloat*(quRashodPrice.AsFloat/6)]);
end;

procedure TqrRetNaklNds_Svod_1.QRLabel69Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[-quRashodKol.AsFloat*(quRashodPrice.AsFloat/6)]);
end;

procedure TqrRetNaklNds_Svod_1.QRLabel33Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.6n',[-quRashodKol.AsFloat*(quRashodPrice.AsFloat/1.2)]);
end;

procedure TqrRetNaklNds_Svod_1.QRLabel49Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[-quRashodKol.AsFloat]);
end;

procedure TqrRetNaklNds_Svod_1.QRLabel22Print(sender: TObject;
  var Value: String);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.Open;
 //Лена -молторг
 Value:={quRashodDateNakl.AsString+}'                   /'+quWork.FieldByName('FIO').AsString+'/';
 quWork.Close;
end;

end.
