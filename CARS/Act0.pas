unit Act0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, DBTables, ExtCtrls, DBCtrls, Mask;

type
  TfmAct = class(TForm)
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    rgTipAct: TDBRadioGroup;
    quTipAct: TQuery;
    dsHodkaA: TDataSource;
    quTipActTipActNo: TIntegerField;
    quTipActTipAct: TStringField;
    quHodkaA: TQuery;
    quHodkaAHodkaNo: TIntegerField;
    quHodkaADetailNo: TSmallintField;
    quHodkaATipAct: TSmallintField;
    quHodkaADateInsert: TDateTimeField;
    quHodkaASpravka: TStringField;
    upHodkaA: TUpdateSQL;
    DBText1: TDBText;
    Label1: TLabel;
    bbDelete: TBitBtn;
    deSpravka: TDBEdit;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure quHodkaABeforePost(DataSet: TDataSet);
    procedure quHodkaABeforeDelete(DataSet: TDataSet);
    procedure bbDeleteClick(Sender: TObject);
    procedure quHodkaANewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    ReadOnlyAct : boolean;
  public
    lResult :  Boolean;
    procedure ReadAct;
    { Public declarations }
  end;

var
  fmAct: TfmAct;
function Act(lReadOnly:Boolean):Boolean;
implementation

uses Hodka0, Data0;
{$R *.dfm}
function Act(lReadOnly:Boolean):Boolean;
begin
 fmAct := TfmAct.Create(Application);
 try
   with fmAct do
   begin
     lResult := False;
     ReadOnlyAct := lReadOnly;
     ReadAct;
     if ShowModal = mrOk then
       begin
         if quHodkaA.State in [dsInsert, dsEdit] then
          begin
           quHodkaA.Post;
           if fmHodki.quHodkaM.State <> dsEdit then  fmHodki.quHodkaM.Edit;
           fmHodki.quHodkaM.Post;
           lResult := True;
          end;
       end
       else
         if quHodkaA.State in [dsInsert, dsEdit] then quHodkaA.Cancel;
   end;
 finally
   Result := fmAct.lResult;
   fmAct.quHodkaA.Close;
   fmAct.quTipAct.Close;
   fmAct.Free;
 end;

end;

{ TfmAct }



procedure TfmAct.FormCreate(Sender: TObject);
begin
  Caption := 'Накладная № '+fmHodki.quHodkaDNom.AsString+
                     ' от '+ fmHodki.quHodkaDDateNakl.AsString+
                     '('+ fmHodki.quHodkaDName.AsString+')';
end;

procedure TfmAct.ReadAct;
begin
  quTipAct.Open;
  while not quTipAct.Eof do
    begin
     rgTipAct.Items.Add(quTipActTipAct.AsString);
     rgTipAct.Values.Add(quTipActTipActNo.AsString);
     quTipAct.Next;
    end;
  quHodkaA.Close;
    quHodkaA.ParamByName('HodkaNo').AsInteger := fmHodki.quHodkaDHodkaNo.AsInteger;
    quHodkaA.ParamByName('DetailNo').AsInteger := fmHodki.quHodkaDDetailNo.AsInteger;
  quHodkaA.Open;
  if quHodkaA.RecordCount = 0 then quHodkaA.Append
                              else quHodkaA.Edit;
  rgTipAct.ReadOnly := ReadOnlyAct;
  deSpravka.ReadOnly := ReadOnlyAct;
  bbOk.Enabled := not ReadOnlyAct;
  bbDelete.Enabled := not ReadOnlyAct;
end;

procedure TfmAct.quHodkaABeforePost(DataSet: TDataSet);
begin
  if quHodkaA.State=dsInsert then
  begin
     upHodkaA.Apply(ukInsert);
  end
 else
   begin
     quHodkaADateInsert.AsDateTime := GetDateTime;
     upHodkaA.Apply(ukModify);
   end;
end;

procedure TfmAct.quHodkaABeforeDelete(DataSet: TDataSet);
begin
  upHodkaA.Apply(ukDelete);
end;

procedure TfmAct.bbDeleteClick(Sender: TObject);
begin
if Application.MessageBox('Вы хотите удалить акт? ','Удаление акта',MB_YESNO)=ID_YES then
   begin
    quHodkaA.Delete;
    if fmHodki.quHodkaM.State <> dsEdit then  fmHodki.quHodkaM.Edit;
    fmHodki.quHodkaM.Post;
    lResult := True;
   end;
end;

procedure TfmAct.quHodkaANewRecord(DataSet: TDataSet);
begin
  quHodkaAHodkaNo.AsInteger  := fmHodki.quHodkaDHodkaNo.AsInteger;
  quHodkaADetailNo.AsInteger := fmHodki.quHodkaDDetailNo.AsInteger;
  quHodkaADateInsert.AsDateTime := GetDateTime;
  quHodkaATipAct.AsInteger := 1;
end;

end.

