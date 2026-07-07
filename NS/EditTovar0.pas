unit EditTovar0;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls, Dialogs,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, RxDBComb, ComCtrls,
  DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ToolEdit, CurrEdit;

type
  TfmEditTovar = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    EditNameTovar: TDBEdit;
    EditEdIzm: TDBEdit;
    EditKolPerPak: TDBEdit;
    lcVidTov: TDBLookupComboBox;
    deLiters: TDBEdit;
    lcMonVidName: TDBLookupComboBox;
    deNameCash: TDBEdit;
    lcCompanyName: TDBLookupComboBox;
    cbTip: TRxDBComboBox;
    lcMonVidNameTobaco: TDBLookupComboBox;
    deKolPerPakCigaret: TDBEdit;
    deWeight: TDBEdit;
    RxDBGrid1: TRxDBGrid;
    quTaraToTovar: TRxQuery;
    dsTaraToTovar: TDataSource;
    quTaraToTovarTovarNo: TSmallintField;
    quTaraToTovarTaraNo: TSmallintField;
    UpdateTaraToTovar: TUpdateSQL;
    lcNameTipNDS: TDBLookupComboBox;
    Label11: TLabel;
    deTimeLife: TDBEdit;
    Label12: TLabel;
    deBarCode: TDBEdit;
    Label13: TLabel;
    Label14: TLabel;
    deTovarNo: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    Label15: TLabel;
    Label16: TLabel;
    deSertificat: TDBEdit;
    deDateSertificat: TDBDateEdit;
    Label17: TLabel;
    Label18: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    RxDBCalcEdit2: TRxDBCalcEdit;
    Label19: TLabel;
    DBCheckBox2: TDBCheckBox;
    quTaraToTovarNameTara: TStringField;
    quTaraToTovarPrice: TBCDField;
    Label20: TLabel;
    ComboBox1: TComboBox;
    QUpdate: TRxQuery;
    Label21: TLabel;
    deVolume: TDBEdit;
    Label22: TLabel;
    EditFullName: TDBEdit;
    Label23: TLabel;
    deCodeUKT: TDBEdit;
    Panel2: TPanel;
    DBCheckBox3: TDBCheckBox;
    tsArticle: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    quTovarArticle: TRxQuery;
    dsTovarArticle: TDataSource;
    UpdateTovarArticle: TUpdateSQL;
    quTovarArticleTovarNo: TSmallintField;
    quTovarArticlePostNo: TSmallintField;
    quTovarArticleArticle: TStringField;
    quTovarArticleName: TStringField;
    tsPlaceDisl: TTabSheet;
    RxDBGrid3: TRxDBGrid;
    quTovarPlaceDisl: TRxQuery;
    quTovarPlaceDislPlaceNo: TSmallintField;
    quTovarPlaceDislPlaceName: TStringField;
    dsPlaceDisl: TDataSource;
    UpdateTovarPlaceDisl: TUpdateSQL;
    quTovarPlaceDislTovarNo: TSmallintField;
    Label24: TLabel;
    lcUnitName: TDBLookupComboBox;
    tsBarCode: TTabSheet;
    RxDBGrid4: TRxDBGrid;
    quBarCodeAdd: TRxQuery;
    dsBarCodeAdd: TDataSource;
    UpdateBarCodeAdd: TUpdateSQL;
    quBarCodeAddTovarNo: TSmallintField;
    quBarCodeAddBarCode: TStringField;
    quWork: TQuery;
    Label25: TLabel;
    EditKolPerPakLogistic: TDBEdit;
    RxDBCalcEdit3: TRxDBCalcEdit;
    Label26: TLabel;
    RxDBCalcEdit4: TRxDBCalcEdit;
    Label27: TLabel;
    DBCheckBox4: TDBCheckBox;
    procedure lcMonVidNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcCompanyNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcMonVidNameTobacoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quTaraToTovarBeforePost(DataSet: TDataSet);
    procedure quTaraToTovarBeforeDelete(DataSet: TDataSet);
    procedure bbOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quTovarArticleBeforePost(DataSet: TDataSet);
    procedure quTovarArticleBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quTovarPlaceDislBeforeDelete(DataSet: TDataSet);
    procedure quTovarPlaceDislBeforePost(DataSet: TDataSet);
    procedure lcUnitNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quBarCodeAddBeforeDelete(DataSet: TDataSet);
    procedure quBarCodeAddBeforePost(DataSet: TDataSet);
    procedure quBarCodeAddNewRecord(DataSet: TDataSet);
    procedure RxDBGrid4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quBarCodeAddAfterPost(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  fmEditTovar: TfmEditTovar;
  procedure EditTovar;
implementation

uses data, EditCompany0, Tara0, Post, PlaceDislocation0;

{$R *.DFM}
procedure EditTovar;
var
 i: integer;
begin
 fmEditTovar:=TfmEditTovar.Create(Application);
  dmDataModule.QTovarGroup.Close;
 dmDataModule.QTovarGroup.Open;
 try
 // ---блокировка редактирования
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
  begin
   for i:=0 to fmEditTovar.ComponentCount-1 do
    begin
     if fmEditTovar.Components[i] is TDbEdit then
      TDBEdit(fmEditTovar.Components[i]).Enabled:=False; //ReadOnly:=True
     if fmEditTovar.Components[i] is TDBCheckBox then
      TDBCheckBox(fmEditTovar.Components[i]).Enabled:=False;    //ReadOnly:=True
     if fmEditTovar.Components[i] is TDBLookupComboBox then
      TDBLookupComboBox(fmEditTovar.Components[i]).Enabled:=False;  //ReadOnly:=True
     if fmEditTovar.Components[i] is TRxDBComboBox then
      TRxDBComboBox(fmEditTovar.Components[i]).Enabled:=False;
     if fmEditTovar.Components[i] is TComboBox then
      TDBLookupComboBox(fmEditTovar.Components[i]).Enabled:=False;
     if fmEditTovar.Components[i] is TRxDBCalcEdit then
      TRxDBCalcEdit(fmEditTovar.Components[i]).Enabled:=False;   //ReadOnly:=True
     if fmEditTovar.Components[i] is TDbDateEdit then
      TDBDateEdit(fmEditTovar.Components[i]).Enabled:=False;      //ReadOnly:=True
    end;
    fmEditTovar.RxDBGrid1.Enabled := false;
  end;

 // ---------

 fmEditTovar.ComboBox1.Items.Clear;
 While not dmDataModule.QTovarGroup.Eof do
     begin
      fmEditTovar.ComboBox1.Items.AddObject(dmDataModule.QTovarGroup.FieldValues['TovarGroupname'],TObject(dmDataModule.QTovarGroup.FieldByName('TovarGroupNo').AsInteger));
      dmDataModule.QTovarGroup.Next;
     end;
 fmEditTovar.quTaraToTovar.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 fmEditTovar.quTaraToTovar.Open;
 fmEditTovar.quTovarArticle.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 fmEditTovar.quTovarArticle.Open;
 fmEditTovar.quTovarPlaceDisl.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 fmEditTovar.quTovarPlaceDisl.Open;
 fmEditTovar.quBarCodeAdd.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 fmEditTovar.quBarCodeAdd.Open;

 fmEditTovar.RxDBGrid1.Col:=2;
 if dmDataModule.quTovarIsTobaco.AsBoolean then
  begin
   fmEditTovar.lcMonVidName.Visible:=False;
   fmEditTovar.lcMonVidNameTobaco.Visible:=True;
   fmEditTovar.lcMonVidNameTobaco.Top:=fmEditTovar.lcMonVidName.Top;
   fmEditTovar.deLiters.Visible:=False;
   fmEditTovar.deKolPerPakCigaret.Top:=fmEditTovar.deLiters.Top;
   fmEditTovar.deKolPerPakCigaret.Visible:=True;
   fmEditTovar.Label6.Caption:='Штук в блоке';
  end;

 If  dmDataModule.quTovar.FieldByName('TovarGroupNo').IsNull = false Then
    begin
      {If dmDataModule.quTovar.FieldValues['TovarGroupNo'] <=4 Then
       begin
       fmEditTovar.ComboBox1.ItemIndex:=(dmDataModule.quTovar.FieldValues['TovarGroupNo']-1);
      end
         else
             begin
               fmEditTovar.ComboBox1.ItemIndex:=(dmDataModule.quTovar.FieldValues['TovarGroupNo']-2);
             end;}
    For i:=0 to  fmEditTovar.ComboBox1.Items.Count-1 do
       begin
        If Integer(fmEditTovar.ComboBox1.Items.Objects[i])=dmDataModule.quTovar.FieldValues['TovarGroupNo'] Then
           begin
             fmEditTovar.ComboBox1.ItemIndex:=i;
           end;
       end;


   end
      else
          begin
           fmEditTovar.ComboBox1.ItemIndex:=0;
          end;
 if fmEditTovar.ShowModal=mrOk then
  begin
   if dmDataModule.quTovar.State in [dsInsert] then
    if (dmDataModule.quTovar.FieldByName('Volume').IsNull)  then
       dmDataModule.quTovar.FieldByName('Volume').AsFloat := 0;

   if dmDataModule.quTovar.State in [dsInsert,dsEdit] then
    begin
    dmDataModule.quTovar.Post;
     fmEditTovar.QUpdate.Close;
     fmEditTovar.QUpdate.ParamByName('TGN').AsInteger:=Integer(fmEditTovar.ComboBox1.Items.Objects[fmEditTovar.ComboBox1.ItemIndex]);
     fmEditTovar.QUpdate.ParamByName('TN').AsInteger:=dmDataModule.quTovar.FieldValues['TovarNo'];
     fmEditTovar.QUpdate.Open;

     dmDataModule.quTovar.Close;
     dmDataModule.quTovar.Open;
    end;
   if fmEditTovar.quTaraToTovar.State in [dsInsert,dsEdit] then
    fmEditTovar.quTaraToTovar.Post;
  end
 else
  begin
   if dmDataModule.quTovar.State in [dsInsert,dsEdit] then
    dmDataModule.quTovar.Cancel;
  end
 finally
 dmDataModule.quGetUsers.Close;
 fmEditTovar.quTaraToTovar.Close;
 fmEditTovar.quTovarArticle.Close;
 fmEditTovar.quTovarPlaceDisl.Close;
 fmEditTovar.quBarCodeAdd.Close;
 fmEditTovar.Free;
 end;

end;

procedure TfmEditTovar.lcMonVidNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_DELETE then
  begin
   if not (dmDataModule.quTovar.State in [dsInsert,dsEdit]) then
    dmDataModule.quTovar.Edit;
   dmDataModule.quTovarMonVidNo.AsInteger:=0;
  end;
end;

procedure TfmEditTovar.lcCompanyNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 CompNo:integer;
begin
 case Key of
  VK_DELETE:begin
             if not (dmDataModule.quTovar.State in [dsInsert,dsEdit]) then
              dmDataModule.quTovar.Edit;
             dmDataModule.quTovarCompanyNo.AsInteger:=0;
            end;
  VK_INSERT:begin
             dmDataModule.quCompany.Insert;
             CompNo:=EditCompany;
             if not (dmDataModule.quTovar.State in [dsInsert,dsEdit]) then
              dmDataModule.quTovar.Edit;
             dmDataModule.quTovarCompanyNo.AsInteger:=CompNo;
            end;
 end;
end;

procedure TfmEditTovar.lcMonVidNameTobacoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (dmDataModule.quTovar.State in [dsInsert,dsEdit]) then
    dmDataModule.quTovar.Edit;
   dmDataModule.quTovarMonVidNoTobaco.AsInteger:=0;
  end;
end;

procedure TfmEditTovar.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 RetTara:TRetTara;
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             RetTara:=Tara(True);
             if RetTara.TaraNo>0 then
              begin
               quTaraToTovar.Append;
               quTaraToTovarTovarNo.AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
               quTaraToTovarTaraNo.AsInteger:=RetTara.TaraNo;
               quTaraToTovarNameTara.AsString:=RetTara.NameTara;
               quTaraToTovarPrice.AsCurrency:=RetTara.Price;
               quTaraToTovar.Post;
              end;
            end;
  VK_DELETE:begin
             if not(quTaraToTovar.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                quTaraToTovar.Delete;
              end;

            end;
 end;
end;

procedure TfmEditTovar.quTaraToTovarBeforePost(DataSet: TDataSet);
begin
 if quTaraToTovar.State=dsInsert then
  UpdateTaraToTovar.Apply(ukInsert)
 else
  UpdateTaraToTovar.Apply(ukModify);
end;

procedure TfmEditTovar.quTaraToTovarBeforeDelete(DataSet: TDataSet);
begin
 UpdateTaraToTovar.Apply(ukDelete);
end;

procedure TfmEditTovar.bbOkClick(Sender: TObject);
var
 acClose:boolean;
begin

 acClose:=True;

 if (dmDataModule.quTovar.State in [dsInsert,dsEdit]) and
    (dmDataModule.quTovarBarCode.AsString<>'') then
  begin
   if dmDataModule.quTovar.State = dsInsert then
    begin
     dmDataModule.quTovar.FieldByName('TovarGroupNo').AsInteger:=1;
     dmDataModule.quWork.SQL.Clear;
     dmDataModule.quWork.SQL.Add('select TovarNo,NameTovar '+
                                 'from Tovar '+
                                 'where BarCode=:BarCode');
     dmDataModule.quWork.ParamByName('BarCode').AsString:=dmDataModule.quTovarBarCode.AsString;

    end;
   if dmDataModule.quTovar.State = dsEdit then
    begin

     dmDataModule.quWork.SQL.Clear;
     dmDataModule.quWork.SQL.Add('select TovarNo,NameTovar '+
                                 'from Tovar '+
                                 'where BarCode=:BarCode and '+
                                 '      TovarNo<>:TovarNo ');
     dmDataModule.quWork.ParamByName('BarCode').AsString:=dmDataModule.quTovarBarCode.AsString;
     dmDataModule.quWork.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
    end;
   dmDataModule.quWork.Open;
   if (not dmDataModule.quWork.IsEmpty) and
      (Application.MessageBox(PChar('Аналогичный штрих-код у '+dmDataModule.quWork.FieldByName('NameTovar').AsString+' Код '+dmDataModule.quWork.FieldByName('TovarNo').AsString+' Продолжить?'),'Внимание!',MB_YESNO or MB_DEFBUTTON2)<>ID_YES) then
    begin
     acClose:=False;
    end;
   dmDataModule.quWork.Close;
  end;
  //dmDataModule.quTovar.Close;
  //dmDataModule.quTovar.Open;
 {if dmDataModule.quTovarKlassNo.AsString='' then begin
   Application.MessageBox(PChar('Не заполнен классификатор единиц измерения'),'Внимание!',MB_OK);
   acClose:=False;
 end;}


 if acClose then
  begin
   fmEditTovar.Close;
   fmEditTovar.ModalResult:=mrOk;
  end;
end;

procedure TfmEditTovar.FormShow(Sender: TObject);
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (dmDataModule.quGetUsersEnableEditCode.AsBoolean) then
    begin
      deTovarNo.ReadOnly := False;
      deTovarNo.Color := clWindow;
    end;
end;

procedure TfmEditTovar.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 RetPost:TRetPost;
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             RetPost:=EditPost(True,True);
             if RetPost.PostNo >0 then
              begin
               quTovarArticle.Append;
               quTovarArticleTovarNo.AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
               quTovarArticlePostNo.AsInteger:= RetPost.PostNo;
               quTovarArticleName.AsString:=RetPost.NamePost;
               quTovarArticleArticle.AsString:='';
               quTovarArticle.Post;
              end;
            end;
  VK_DELETE:begin
             if not(quTovarArticle.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                quTovarArticle.Delete;
              end;

            end;
 end;

end;

procedure TfmEditTovar.quTovarArticleBeforePost(DataSet: TDataSet);
begin
 if quTovarArticle.State=dsInsert then
  UpdateTovarArticle.Apply(ukInsert)
 else
  UpdateTovarArticle.Apply(ukModify);

end;

procedure TfmEditTovar.quTovarArticleBeforeDelete(DataSet: TDataSet);
begin
 UpdateTovarArticle.Apply(ukDelete);
end;

procedure TfmEditTovar.RxDBGrid3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var RetPlace: TRetPlace;
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             RetPlace:=PlaceDislocation;
             if RetPlace.PlaceNo >0 then
              begin
               quTovarPlaceDisl.Append;
               quTovarPlaceDislTovarNo.AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
               quTovarPlaceDislPlaceNo.AsInteger:= RetPlace.PlaceNo;
               quTovarPlaceDislPlaceName.AsString:=RetPlace.PlaceName;
               quTovarPlaceDisl.Post;
              end;
            end;
  VK_DELETE:begin
             if not(quTovarPlaceDisl.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                quTovarPlaceDisl.Delete;
              end;

            end;
 end;

end;

procedure TfmEditTovar.quTovarPlaceDislBeforeDelete(DataSet: TDataSet);
begin
 UpdateTovarPlaceDisl.Apply(ukDelete);
end;

procedure TfmEditTovar.quTovarPlaceDislBeforePost(DataSet: TDataSet);
begin
 if quTovarPlaceDisl.State=dsInsert then
  UpdateTovarPlaceDisl.Apply(ukInsert)
 else
  UpdateTovarPlaceDisl.Apply(ukModify);
end;

procedure TfmEditTovar.lcUnitNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (dmDataModule.quTovar.State in [dsInsert,dsEdit]) then
    dmDataModule.quTovar.Edit;
    dmDataModule.quTovarUnitNo.Clear;
  end;

end;

procedure TfmEditTovar.quBarCodeAddBeforeDelete(DataSet: TDataSet);
begin
 UpdateBarCodeAdd.Apply(ukDelete);

end;

procedure TfmEditTovar.quBarCodeAddBeforePost(DataSet: TDataSet);
begin
 if (Trim(quBarCodeAddBarCode.AsString) = '')
  then begin
    ShowMessage('Штрих-код не должен быть пустым'  );
    exit;
  end;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT Tovar.TovarNo, Tovar.NameTovar FROM Tovar left outer join BarCodeAdd on Tovar.TovarNo = BarCodeAdd.TovarNo '+
                'WHERE Tovar.BarCode=:BarCode or BarCodeAdd.BarCode=:BarCode');
 quWork.ParamByName('BarCode').AsString:= quBarCodeAddBarCode.AsString ;
 quWork.Open;
 if (quWork.RecordCount >0)
  then begin
    ShowMessage('Штрих-код "'+quBarCodeAddBarCode.AsString+'" уже существует у товара '+quWork.FieldByName('NameTovar').AsString  );
    exit;
  end;

 if quBarCodeAdd.State=dsInsert then
  UpdateBarCodeAdd.Apply(ukInsert)
 else
  begin
  UpdateBarCodeAdd.Apply(ukModify);
  end;

end;

procedure TfmEditTovar.quBarCodeAddNewRecord(DataSet: TDataSet);
begin
 quBarCodeAddTovarNo.AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
end;

procedure TfmEditTovar.RxDBGrid4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if not(quBarCodeAdd.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                quBarCodeAdd.Delete;
              end;

            end;
 end;

end;

procedure TfmEditTovar.quBarCodeAddAfterPost(DataSet: TDataSet);
begin
  quBarCodeAdd.Close;
  quBarCodeAdd.Open;

end;

procedure TfmEditTovar.FormActivate(Sender: TObject);
begin
 PageControl1.ActivePage:=tsTovar;
end;

end.
