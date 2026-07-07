unit EditNaklI0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Grids, DBGrids, RXDBCtrl, ComCtrls, ExtCtrls, ToolWin, DBCtrls,
  StdCtrls, Mask, Db, DBTables, RxQuery, Buttons, Menus;

type
  TfmEditNaklI = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolBar2: TToolBar;
    Panel1: TPanel;
    ToolButton1: TToolButton;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    RxDBGrid2: TRxDBGrid;
    ActionList1: TActionList;
    acExit: TAction;
    deNom: TDBEdit;
    deDateNakl: TDBEdit;
    dePointNameOut: TDBEdit;
    dePointNameIn: TDBEdit;
    deSummaIn: TDBEdit;
    lcBuh: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    quInternalMoves: TRxQuery;
    dsInternalMoves: TDataSource;
    UpdateInternalMoves: TUpdateSQL;
    quInternalMovesPointNo: TSmallintField;
    quInternalMovesNaklNo: TIntegerField;
    quInternalMovesItemNo: TSmallintField;
    quInternalMovesTovarNo: TSmallintField;
    quInternalMovesPriceIn: TBCDField;
    quInternalMovesPriceInWithOutNDS: TFloatField;
    quInternalMovesPartyNo: TStringField;
    quInternalMovesPartyNoIn: TStringField;
    quInternalMovesNameTovar: TStringField;
    bbPointOut: TBitBtn;
    bbPointIn: TBitBtn;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    acChangePointIn: TAction;
    acChangePointOut: TAction;
    acAddTovar: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure acExitExecute(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure acChangePointInExecute(Sender: TObject);
    procedure acChangePointOutExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acAddTovarExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNaklI: TfmEditNaklI;
  procedure EditNaklI;
implementation

uses data, NaklI0, SelectPoint0, OborotTovarBuh0, Ostatok;

{$R *.DFM}
procedure EditNaklI;
begin
 fmEditNaklI:=TfmEditNaklI.Create(Application);
 try
 with fmEditNaklI do
  begin
   quInternalMoves.ParamByName('PointNo').AsInteger:=fmNaklI.quNaklIPointNo.AsInteger;
   quInternalMoves.ParamByName('NaklNo').AsInteger:=fmNaklI.quNaklINaklNo.AsInteger;
   quInternalMoves.Open;
   if fmEditNaklI.ShowModal=mrOk then
    begin
     if fmNaklI.quNaklI.State in [dsInsert,dsEdit] then
      fmNaklI.quNaklI.Post;
     if quInternalMoves.State in [dsInsert,dsEdit] then
      quInternalMoves.Post;
    end
  end;
 finally
 fmEditNaklI.quInternalMoves.Close;
 fmEditNaklI.Free;
 end;
end;
procedure TfmEditNaklI.acExitExecute(Sender: TObject);
begin
 fmEditNaklI.Close;
end;

procedure TfmEditNaklI.Panel1Exit(Sender: TObject);
begin
 if (fmNaklI.quNaklIPointNoIn.AsInteger=0) then
  begin
   ShowMessage('Укажите получателя !');
   dePointNameIn.SetFocus;
   exit;
  end;

 if (fmNaklI.quNaklIPointNoOut.AsInteger=0) then
  begin
   ShowMessage('Укажите отправителя !');
   dePointNameOut.SetFocus;
   exit;
  end;


 if fmNaklI.quNaklI.State in [dsEdit,dsInsert] then
  fmNaklI.quNaklI.Post;
end;

procedure TfmEditNaklI.acChangePointInExecute(Sender: TObject);
var
 RetPoint:TRetPoint;
begin
 RetPoint:=SelectPoint;
 if RetPoint.PointNo<>0 then
  begin
   fmNaklI.quNaklI.Edit;
   fmNaklI.quNaklIPointNoIn.AsInteger:=RetPoint.PointNo;
  end;
end;

procedure TfmEditNaklI.acChangePointOutExecute(Sender: TObject);
var
 RetPoint:TRetPoint;
begin
 RetPoint:=SelectPoint;
 if RetPoint.PointNo<>0 then
  begin
   fmNaklI.quNaklI.Edit;
   fmNaklI.quNaklIPointNoOut.AsInteger:=RetPoint.PointNo;
  end;
end;

procedure TfmEditNaklI.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acChangePointIn.Enabled:=(fmNaklI.quNaklITip.AsInteger=2);
 acChangePointOut.Enabled:=(fmNaklI.quNaklITip.AsInteger=1);
end;

procedure TfmEditNaklI.acAddTovarExecute(Sender: TObject);
var
 ListTovar:TList;
 j:integer;
begin
 if fmNaklI.quNaklITip.AsInteger=2 then
  begin
   ListTovar:=TList.Create;
   try
   if fmNaklI.quNaklIBuhNo.AsInteger=4 then
    OstatokBuhForRashod(fmNaklI.quNaklIDateNakl.AsDateTime,ListTovar);
   {else
    GetOstatok(quNaklRColnPrice.Asinteger,
               quNaklRServiceNo.AsInteger,
               quNaklRSkladNo.AsInteger,
               quNaklRBuh.AsInteger,
               quNaklRPostNo.AsInteger,
               fmRashodTov.Slavik,
               ListTovar);}
   if fmNaklI.quNaklI.State=dsEdit then fmNaklI.quNaklI.Post;
   {for j:=0 to ListTovar.Count-1 do
    begin
     Ost:=POstRet(ListTovar[j])^;
     if (Ost.TovarNo<>0) and (Ost.Kol > 0) then
      begin
       if (Ost.TaraExists) and (quNaklRSummaTara.AsCurrency=0) and (quNaklRAddTaraAuto.AsBoolean) then
        begin
         if quNaklRBuh.AsInteger=3 then
          begin
           quNaklR.Edit;
           quNaklRDefaultTipTara.AsInteger:=3;
           quNaklR.Post;
          end
         else
          begin
           repeat
           //i:=SelectItem('Укажите тип тары!',['Продажа тары (c НДС)','Возвратная на месте','Возвратная']);
           i:=SelectItem('Укажите тип тары!',['Продажа тары (c НДС)','Возвратная']);
           until i<>-1;
           quNaklR.Edit;
           case i of
            1:begin
               //quNaklRAddTaraAuto.AsBoolean:=False;
               quNaklRDefaultTipTara.AsInteger:=1;
              end;
            0:quNaklRDefaultTipTara.AsInteger:=3;
           end;
           quNaklR.Post;
          end;
        end;
       if (quNaklRBuh.AsInteger=2) and
          (((Ost.IsSpirt) and (not LicenseExist)) or
           ((Ost.IsTobaco) and (not TobacoLicenseExist))) then
        begin
         ShowMessage('Нет лицензии!');
        end
       else
        begin
         if (quNaklRBuh.AsInteger=2) and
          (((Ost.IsSpirt) and (not LicenseIsOk)) or
           ((Ost.IsTobaco) and (not TobacoLicenseIsOk))) then
          begin
           ShowMessage('Просрочена лицензия!');
           LicenseIsOk:=True;
           TobacoLicenseIsOk:=True;
          end;
         quRashod.Append;
         quRashodTovarNo.AsInteger:=Ost.TovarNo;
         quRashodNameTovar.AsString:=Ost.NameTovar;
         quRashodKol.AsFloat:=Ost.Kol;
         quRashodPriceOut.AsFloat:=Ost.Price;
         quRashodPriceIn.AsFloat:=Ost.AvgPriceIn;
         quRashodBasePrice.AsFloat:=Ost.BasePrice;
         quRashodPriceOutFirst.AsFloat:=Ost.Price;
         quRashodSurPrice.AsFloat:=Ost.SurPrice;
         quRashodSkladNo.AsInteger:=Ost.SkladNo;
         quRashodColnPrice.AsInteger:=Ost.ColnPrice;
         quRashodTovarTip.AsInteger:=Ost.TovarTip;
         quRashodPartyNo.AsString:=Ost.PartyNo;
         quRashod.Post;
        end;
      end;
     if quRashod.State=dsInsert then quRashod.Cancel;
   end}
   finally
   for j:=0 to ListTovar.Count-1 do
    FreeMem(POstRet(ListTovar[j]));
   ListTovar.Free;
   end;
  end;
end;

end.
