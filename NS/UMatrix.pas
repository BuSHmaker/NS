unit UMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ToolWin, ComCtrls, DB, DBTables, RxQuery,
  RxMemDS, StdCtrls, Mask, ToolEdit, Menus, frxClass, frxDBSet, frxCross;

 type PPost_Adr_No = ^TPost_Adr_No ;
      TPost_Adr_No=record
      PostNo: Integer;
      AdressNo: Integer;
 end;

type
  TfmMatrix = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    QMatrix: TRxQuery;
    DBGridEh1: TDBGridEh;
    QSMatrixData: TRxQuery;
    mdData: TRxMemoryData;
    mdDataField1: TIntegerField;
    mdDataField2: TIntegerField;
    mdDataField3: TIntegerField;
    mdDataField4: TIntegerField;
    DataSource1: TDataSource;
    mdDataPost: TStringField;
    mdDataAddress: TStringField;
    mdDataField5: TIntegerField;
    mdDataField6: TIntegerField;
    mdDataField7: TIntegerField;
    mdDataField8: TIntegerField;
    mdDataField9: TIntegerField;
    mdDataField10: TIntegerField;
    mdDataField11: TIntegerField;
    mdDataField12: TIntegerField;
    mdDataField13: TIntegerField;
    mdDataField14: TIntegerField;
    mdDataField15: TIntegerField;
    mdDataField16: TSmallintField;
    mdDataField17: TIntegerField;
    mdDataField18: TIntegerField;
    mdDataField19: TIntegerField;
    mdDataField20: TIntegerField;
    mdDataField21: TIntegerField;
    mdDataField22: TIntegerField;
    mdDataField23: TIntegerField;
    mdDataField24: TIntegerField;
    mdDataField25: TIntegerField;
    mdDataField26: TIntegerField;
    mdDataField27: TIntegerField;
    mdDataField28: TIntegerField;
    mdDataField29: TIntegerField;
    mdDataField30: TIntegerField;
    mdDataMatrixNo: TIntegerField;
    ComboEdit1: TComboEdit;
    DateTimePicker1: TDateTimePicker;
    ToolButton2: TToolButton;
    QSEditMatrix: TRxQuery;
    ToolButton4: TToolButton;
    mdDataAddressNo: TIntegerField;
    mdDataPostNo: TIntegerField;
    QSaveMatrixNavuk: TRxQuery;
    QSaveProverka: TRxQuery;
    QSaveMatrix: TRxQuery;
    QMatrixNo: TRxQuery;
    QUpdateMatrix: TRxQuery;
    QUpdateMatrixNavuk: TRxQuery;
    QProverkaNavukIN: TRxQuery;
    mdDataSotrudNo: TIntegerField;
    mdDataSotrudName: TStringField;
    QSMatrixFIO: TRxQuery;
    ToolButton5: TToolButton;
    QAccsess: TRxQuery;
    procedure ToolButton1Click(Sender: TObject);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure DateTimePicker1CloseUp(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    MatrixNo: Integer;
    Accses_Insert: Boolean;
  public
    { Public declarations }
    SotrudNoM: String;
    KlientList: TList;
    ListNo: TStringList;
    Klient_Adres: PPost_Adr_No;
  end;

var
  fmMatrix: TfmMatrix;

implementation

uses data, Sotrud, UPostOnMatrix, PrintUniversalUnit, Password;

{$R *.dfm}

procedure TfmMatrix.ToolButton1Click(Sender: TObject);
var
   i,ix: integer;
   Adres, Adres2: String;
begin

  i:=0;

  mdData.DisableControls;
  Adres:='';
  Adres2:='';
  QSEditMatrix.Active:=false;
  QSEditMatrix.ParamByName('DateM').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
  QSEditMatrix.ParamByName('SotrudNo').AsInteger:=StrToInt(SotrudNoM);
  QSEditMatrix.MacroByName('PostNo').AsString:=fmPosttoMatrix.No;
  QSEditMatrix.Active:=true;


  DBGridEh1.Columns.Clear;
  QMatrix.Active:=false;
  QMatrix.Active:=true;

  DBGridEh1.Columns.Add.FieldName:='Post';
  DBGridEh1.FieldColumns['Post'].Title.Caption:='Торговая точка|Поставщик';
  DBGridEh1.FieldColumns['Post'].Title.Orientation:=tohHorizontal;
  DBGridEh1.FieldColumns['Post'].ReadOnly:=true;
  DBGridEh1.FieldColumns['Post'].Width:=150;
  DBGridEh1.Columns.Add.FieldName:='Address';
  DBGridEh1.FieldColumns['Address'].Title.Caption:='Торговая точка|Адрес';
  DBGridEh1.FieldColumns['Address'].Title.Orientation:=tohHorizontal;
  DBGridEh1.FieldColumns['Address'].ReadOnly:=true;
  DBGridEh1.FieldColumns['Address'].Width:=150;
 While Not QMatrix.Eof do
      begin
        DBGridEh1.Columns.Add.FieldName:=IntToStr(QMatrix.FieldValues['NavukNo']);
        DBGridEh1.FieldColumns[IntToStr(QMatrix.FieldValues['NavukNo'])].Title.Caption:='';
        DBGridEh1.FieldColumns[IntToStr(QMatrix.FieldValues['NavukNo'])].Title.Caption:=QMatrix.FieldValues['NameNavuk'];
        DBGridEh1.FieldColumns[IntToStr(QMatrix.FieldValues['NavukNo'])].Title.Orientation:=tohVertical;
        DBGridEh1.TitleHeight:=450;
        DBGridEh1.FieldColumns[IntToStr(QMatrix.FieldValues['NavukNo'])].Width:=19;
        QMatrix.Next;

      end;

  IF  QSEditMatrix.IsEmpty=true Then
     begin
       mdData.Close;
       mdData.Open;

       QSMatrixData.Active:=false;
       fmPosttoMatrix.QDataPost.First;
       QSMatrixData.MacroByName('PostNo').AsString:= fmPosttoMatrix.No;
       //QSMatrixData.MacroByName('AdresNo').AsString:=fmPosttoMatrix.QDataPost.FieldValues['AddressNo'];
       QSMatrixData.Active:=true;
       //ix:=StrToInt(PPost_Adr_No(KlientList.Items[i])^.PostNo);

     While Not QSMatrixData.Eof do
          begin
            For i:=0 to ListNo.Count-1 do
               begin
            If (PPost_Adr_No(KlientList.Items[StrToInt(ListNo.Strings[i])]).PostNo = QSMatrixData.FieldValues['PostNo']) and (PPost_Adr_No(KlientList.Items[StrToInt(ListNo.Strings[i])]).AdressNo = QSMatrixData.FieldValues['AddressNo']) Then
               begin
            mdData.Append;
            mdData.Fields.FieldByName('Post').AsString:=QSMatrixData.FieldValues['Name'];
            mdData.Fields.FieldByName('Address').AsString:=QSMatrixData.FieldValues['Address'];
            mdData.Fields.FieldByName('PostNo').AsString:=QSMatrixData.FieldValues['PostNo'];
            mdData.Fields.FieldByName('AddressNo').AsString:=QSMatrixData.FieldValues['AddressNo'];
            mdData.Post;


            QMatrix.First;
            While not  QMatrix.Eof  do
                 begin
                   mdData.Edit;
                   mdData.Fields.FieldByName(IntToStr(QMatrix.FieldValues['NavukNo'])).AsInteger:=0;
                   mdData.Post;

                  QMatrix.Next;
                end;
                  end;
                   end;
           QSMatrixData.Next;
           //inc(i);
        end;

   end
      else
          begin    
                    mdData.Close;
                    mdData.Open;

                    QSMatrixData.Active:=false;
                    QSMatrixData.MacroByName('PostNo').AsString:=fmPosttoMatrix.No;
                    //QSMatrixData.MacroByName('AdresNo').AsString:=fmPosttoMatrix.QDataPost.FieldValues['AddressNo'];
                    QSMatrixData.Active:=true;



                        //-----------------------------------------

                               While Not QSMatrixData.Eof do
                                     begin
                                     //---------
                                      For i:=0 to ListNo.Count-1 do
                                          begin
                                             If (PPost_Adr_No(KlientList.Items[StrToInt(ListNo.Strings[i])]).PostNo = QSMatrixData.FieldValues['PostNo']) and (PPost_Adr_No(KlientList.Items[StrToInt(ListNo.Strings[i])]).AdressNo = QSMatrixData.FieldValues['AddressNo']) Then
                                                begin
                                     If (QSMatrixData.FieldValues['Address'] <>Adres2) Then
                                      begin
                                     mdData.Append;
                                     mdData.Fields.FieldByName('Post').AsString:=QSMatrixData.FieldValues['Name'];
                                     mdData.Fields.FieldByName('Address').AsString:=QSMatrixData.FieldValues['Address'];
                                     mdData.Fields.FieldByName('PostNo').AsString:=QSMatrixData.FieldValues['PostNo'];
                                     mdData.Fields.FieldByName('AddressNo').AsString:=QSMatrixData.FieldValues['AddressNo'];
                                     mdData.Post;

                                    QMatrix.First;
                                    While not  QMatrix.Eof  do
                                         begin
                                          mdData.Edit;
                                          mdData.Fields.FieldByName(IntToStr(QMatrix.FieldValues['NavukNo'])).AsInteger:=0;
                                          mdData.Post;

                                         QMatrix.Next;
                                       end;
                                          end;
                                             end;
                                                end;
                                           Adres2:=QSMatrixData.FieldValues['Address'];

                                  QSMatrixData.Next;
                                   //inc(i);
                                 end;
                        //------------------------------------------


                                  
            While not QSEditMatrix.Eof do
                 begin
                       mdData.First;
                    While Not mdData.Eof do
                        begin
                         If (mdData.FieldValues['Post']  = QSEditMatrix.FieldValues['Name'])  and (mdData.FieldValues['Address'] = QSEditMatrix.FieldValues['Address'] ) Then
                            begin
                             mdData.Edit;
                             mdData.Fields.FieldByName(IntToStr(QSEditMatrix.FieldValues['NavukNo'])).AsInteger:=QSEditMatrix.FieldValues['Mark'];
                             mdData.Post;
                            end;
                         mdData.Next;
                        end;
                  QSEditMatrix.Next;
                 end;
          end;

      mdData.EnableControls;
      ToolButton1.Enabled:=false;
end;

procedure TfmMatrix.ComboEdit1ButtonClick(Sender: TObject);
 var
  Sotrudinfo: TRetSotrud;
begin
  Sotrudinfo:=EditSotrud(true);
  SotrudNoM:=IntToStr(Sotrudinfo.SotrudNo);
  ComboEdit1.Text:=Sotrudinfo.SotrudName;
  If ComboEdit1.Text <> '' Then
    begin
      ToolButton2.Enabled:=true;
    end;
end;

procedure TfmMatrix.ToolButton2Click(Sender: TObject);
begin
 fmPosttoMatrix:=TfmPosttoMatrix.Create(Application);
 fmPosttoMatrix.ShowModal;
end;

procedure TfmMatrix.ToolButton4Click(Sender: TObject);
var
  PostNo, count,i: Integer;
  Save: Boolean;
begin
 {Save Matrix}
  Save:=false;
 PostNo:=0;
 QSaveProverka.Active:=false;
 QSaveProverka.ParamByName('DateM').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
 QSaveProverka.ParamByName('SotrudNo').AsInteger:=StrToInt(SotrudNoM);
 QSaveProverka.Active:=true;
// MatrixNo:=QSaveProverka.FieldValues['Matrixno'];


 If QSaveProverka.IsEmpty = true then
    begin
     QSaveMatrix.Active:=false;
     QSaveMatrix.ParamByName('DateM').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
     QSaveMatrix.ParamByName('SotrudNo').AsInteger:=StrToInt(SotrudNoM);
     QSaveMatrix.ParamByName('UserNo').AsInteger:=data.UserNo;
     QSaveMatrix.Active:=true;

     QMatrixNo.Active:=false;
     QMatrixNo.Active:=true;

     QMatrix.Active:=false;
     QMatrix.Active:=true;

     mdData.First;
     While Not mdData.Eof do
          begin
           for i:=1 to QMatrix.RecordCount do
              begin
               If (mdData.FieldValues[IntToStr(i)] <> 0)   Then
                  begin
                   If (mdData.FieldByName(IntToStr(i)).IsNull= false) Then
                    begin
                   Save:=true;
                   Break;
                    end;
                  end
                     else
                         begin
                          Save:=false;
                         end;
              end;
           If Save=true Then
            begin
            QMatrix.First;
            While Not QMatrix.Eof do
                begin
                 QSaveMatrixNavuk.Active:=false;
                 QSaveMatrixNavuk.ParamByName('MatrixNo').AsInteger:=QMatrixNo.FieldValues['MatrixNo'];
                 QSaveMatrixNavuk.ParamByName('NavukNo').AsInteger:=QMatrix.FieldValues['NavukNo'];
                 QSaveMatrixNavuk.ParamByName('Mark').AsInteger:=mdData.FieldValues[IntToStr(QMatrix.FieldValues['NavukNo'])];
                 QSaveMatrixNavuk.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                 QSaveMatrixNavuk.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                 QSaveMatrixNavuk.Active:=true;
                 QMatrix.Next;
                end;
            end;    
              mdData.Next;
          end;
    end
       else
           begin
           {Esli est dannue}


     {QMatrix.Active:=false;
     QMatrix.Active:=true;

     mdData.First;
     While Not mdData.Eof do
          begin
           for i:=1 to QMatrix.RecordCount do
              begin
               If (mdData.FieldValues[IntToStr(i)] <> 0)   Then
                  begin
                   If (mdData.FieldByName(IntToStr(i)).IsNull= false) Then
                    begin
                   Save2:=true;
                   Break;
                    end;
                  end
                     else
                         begin
                          Save2:=false;
                         end;
              end;  }

            QUpdateMatrix.Active:=false;
            QUpdateMatrix.ParamByName('MatrixNo').AsInteger:=QSaveProverka.FieldValues['Matrixno'];
            QUpdateMatrix.ParamByName('DateM').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
            QUpdateMatrix.ParamByName('UserNo').AsInteger:=data.UserNo;
            QUpdateMatrix.Active:=true;
            mdData.First;
            QMatrix.First;

            count:=mdData.RecordCount;
            While Not mdData.Eof do
                begin
                 While Not QMatrix.Eof do
                      begin
               If (mdData.FieldValues[IntToStr(QMatrix.FieldValues['NavukNo'])] <> 0)   Then
                  begin
                   If (mdData.FieldByName(IntToStr(QMatrix.FieldValues['NavukNo'])).IsNull= false) Then
                    begin
                      QProverkaNavukIN.Active:=false;
                      QProverkaNavukIN.ParamByName('MatrixNo').AsInteger:=QSaveProverka.FieldValues['Matrixno'];
                      QProverkaNavukIN.ParamByName('NavukNo').AsInteger:=QMatrix.FieldValues['NavukNo'];
                      QProverkaNavukIN.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                      QProverkaNavukIN.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                      QProverkaNavukIN.Active:=true;


                       If (QProverkaNavukIN.FieldValues['NavukNo']=QMatrix.FieldValues['NavukNo']) and (mdData.FieldValues['PostNo']=QProverkaNavukIN.FieldValues['PostNo']) then
                          begin
                           QUpdateMatrixNavuk.Active:=false;
                           QUpdateMatrixNavuk.ParamByName('Mark').AsInteger:=mdData.FieldValues[IntToStr(QMatrix.FieldValues['NavukNo'])];
                           QUpdateMatrixNavuk.ParamByName('MatrixNo').AsInteger:=QSaveProverka.FieldValues['Matrixno'];
                           QUpdateMatrixNavuk.ParamByName('NavukNo').AsInteger:=QMatrix.FieldValues['NavukNo'];
                           QUpdateMatrixNavuk.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                           QUpdateMatrixNavuk.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                           QUpdateMatrixNavuk.Active:=true;
                         end
                           else
                             begin
                               QSaveMatrixNavuk.Active:=false;
                               QSaveMatrixNavuk.ParamByName('MatrixNo').AsInteger:=QSaveProverka.FieldValues['Matrixno'];
                               QSaveMatrixNavuk.ParamByName('NavukNo').AsInteger:=QMatrix.FieldValues['NavukNo'];
                               QSaveMatrixNavuk.ParamByName('Mark').AsInteger:=mdData.FieldValues[IntToStr(QMatrix.FieldValues['NavukNo'])];
                               QSaveMatrixNavuk.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                               QSaveMatrixNavuk.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                               QSaveMatrixNavuk.Active:=true;
                             end;
                              end;
                              end;
                      QMatrix.Next;
                      end;


                 mdData.Next;
                 QMatrix.First;
               end;

           end;

  ToolButton4.Enabled:=false;
end;

procedure TfmMatrix.FormCreate(Sender: TObject);
begin
  KlientList:=TList.Create;
  KlientList.Clear;
  ListNo:=TStringList.Create;
  ListNo.Clear;
 DateTimePicker1.Date:=Date;


end;

procedure TfmMatrix.ToolButton5Click(Sender: TObject);
begin
  fmMatrix.Close;
end;

procedure TfmMatrix.DateTimePicker1CloseUp(Sender: TObject);
var
Date1, Date2 : String;
begin
 {QAccsess.Active:=false;
 QAccsess.ParamByName('UserNo').AsInteger:=data.UserNo;
 QAccsess.Active:=true;
 Date1:=DateToStr(DateTimePicker1.Date);
 Date2:=DateToStr(Date-7);
 If QAccsess.FieldValues['CodeAccess'] <> 1 Then
    begin
      If   Date1 > Date2 Then
          begin
           //DateTimePicker1.Date:=Date;
           DateTimePicker1.MinDate:=Date-7;
           DateTimePicker1.MaxDate:=Date;
         end;
    end;  }
end;

procedure TfmMatrix.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if (Key = VK_DOWN)   then
   begin
     mdData.DisableControls;
     mdData.Next;
     if mdData.EOF then
       Key := 0
     else
       mdData.Prior;
    mdData.EnableControls;
   end;
end;

procedure TfmMatrix.DBGridEh1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
B: byte;

begin
If (Key <> VK_Tab) and (Key <> VK_Left) and (Key <> VK_UP) and (Key <> VK_Right) and (Key <> VK_Down) Then
 begin
for B := 0 to DBGridEh1.ControlCount - 1 do
if DBGridEh1.Controls[B] is TInPlaceEdit then
begin
with DBGridEh1.Controls[B] as TInPlaceEdit do
begin
If   Text <> '' Then
  begin
  If  (StrToInt(Text) > 4 ) or (StrToInt(Text) < 1) Then
     begin
      DBGridEh1.Fields[DBGridEh1.SelectedIndex].AsInteger:=0;
      DBGridEh1.SelectedField.Index:=DBGridEh1.SelectedIndex;
      ToolButton4.Enabled:=true;
     end;
     ToolButton4.Enabled:=true;
  end;
end;
end;
   end;


end;

end.
