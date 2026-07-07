unit UMatrixEdit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, Grids, DBGridEh, StdCtrls, DB, DBTables,
  RxQuery, RxMemDS, Menus;

type
  TfmEditMatrix = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ToolButton2: TToolButton;
    QSmatrix_agent: TRxQuery;
    QSmatrix_agentMatrixNo: TAutoIncField;
    QSmatrix_agentDatematrix: TDateTimeField;
    QSmatrix_agentSotrudName: TStringField;
    ToolButton1: TToolButton;
    mdData: TRxMemoryData;
    mdDataPost: TStringField;
    mdDataAddress: TStringField;
    mdDataAddressNo: TIntegerField;
    mdDataPostNo: TIntegerField;
    mdDataMatrixNo: TIntegerField;
    mdDataSotrudNo: TIntegerField;
    mdDataSotrudName: TStringField;
    mdDataField1: TIntegerField;
    mdDataField2: TIntegerField;
    mdDataField3: TIntegerField;
    mdDataField4: TIntegerField;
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
    QNameNavuk: TRxQuery;
    QPost_Adres: TRxQuery;
    QLoadMatrix: TRxQuery;
    DataSource1: TDataSource;
    QLoadMatrixMn_id: TAutoIncField;
    QLoadMatrixMatrixNo: TIntegerField;
    QLoadMatrixNavukNo: TIntegerField;
    QLoadMatrixMark: TIntegerField;
    QLoadMatrixPostNo: TIntegerField;
    QLoadMatrixAddressNo: TIntegerField;
    ToolButton3: TToolButton;
    QSaveMatrix: TRxQuery;
    QNavuk_On_In: TRxQuery;
    QUpdateMatrixNavuk: TRxQuery;
    QSaveMNavuk: TRxQuery;
    QAccses: TRxQuery;
    ToolButton4: TToolButton;
    QDateMatrix: TRxQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure ToolButton2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton4Click(Sender: TObject);
    procedure N1Click(Sender: TObject);

  private
     Accses: Boolean;
    { Private declarations }
  public
     Filter_MatrixNo: Integer;
     PoDate: Boolean;
    { Public declarations }
  end;

var
  fmEditMatrix: TfmEditMatrix;

implementation

uses data, UFilterMatrix, UAgentsInMatrix;

{$R *.dfm}

procedure TfmEditMatrix.ToolButton2Click(Sender: TObject);
begin
 //fmEditMatrix.Close;
  If mdData.IsEmpty=false   Then
   begin
    fmAgentsInMatrix:=TfmAgentsInMatrix.Create(Application);
    fmAgentsInMatrix.ShowModal;
   end
      else
          begin
           fmEditMatrix.Close;
          end;
end;

procedure TfmEditMatrix.FormCreate(Sender: TObject);

begin

             QSmatrix_agent.Active:=false;
             QSmatrix_agent.ParamByName('DateBegin').Value:='01.01.1990';
             QSmatrix_agent.ParamByName('DateEnd').Value:=FormatDateTime('MM.dd.yyyy',Date);
             QSmatrix_agent.Active:=true;

{Accses}
 QAccses.Active:=false;
 QAccses.ParamByName('UserNo').AsInteger:=data.UserNo;
 QAccses.Active:=true;
 If QAccses.FieldValues['CodeAccess'] <> 1 Then
    begin
    Accses:=false;
   end
      else
          begin
           Accses:=true;
          end; 


end;
procedure TfmEditMatrix.ToolButton1Click(Sender: TObject);
var
   PostNo, DateM, DateMM: String;

begin
 If  (Accses=false) then
  begin
  QDateMatrix.Active:=false;
  QDateMatrix.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;  //Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
  QDateMatrix.Active:=true;
  DateM:=DateToStr(Date-7);
  DateMM:=DateToStr(Date);
  If (QDateMatrix.FieldValues['DateMatrix'] >= DateM  ) and (QDateMatrix.FieldValues['DateMatrix'] <= DateMM)  Then
     begin
      DBGridEh1.ReadOnly:=false;
      Accses:=true;
     end
        else
            begin
             DBGridEh1.ReadOnly:=true;
             Accses:=false;
            end;
  end;
  mdData.DisableControls;

  DBGridEh1.Columns.Clear;
  QNameNavuk.Active:=false;
  QNameNavuk.Active:=true;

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
 While Not QNameNavuk.Eof do
      begin
        DBGridEh1.Columns.Add.FieldName:=IntToStr(QNameNavuk.FieldValues['NavukNo']);
        DBGridEh1.FieldColumns[IntToStr(QNameNavuk.FieldValues['NavukNo'])].Title.Caption:='';
        DBGridEh1.FieldColumns[IntToStr(QNameNavuk.FieldValues['NavukNo'])].Title.Caption:=QNameNavuk.FieldValues['NameNavuk'];
        DBGridEh1.FieldColumns[IntToStr(QNameNavuk.FieldValues['NavukNo'])].Title.Orientation:=tohVertical;
        DBGridEh1.TitleHeight:=450;
        DBGridEh1.FieldColumns[IntToStr(QNameNavuk.FieldValues['NavukNo'])].Width:=19;
        QNameNavuk.Next;

      end;
 mdData.Close;
 mdData.Open;



 QLoadMatrix.Active:=false;
 QLoadMatrix.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;//Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
 QLoadMatrix.Active:=true;

 While Not QLoadMatrix.Eof do
      begin
       PostNo:=PostNo+','+IntToStr(QLoadMatrix.FieldValues['PostNo']);
       QLoadMatrix.Next;
      end;
 Delete(PostNo,1,1);

 QPost_Adres.Active:=false;
 QPost_Adres.MacroByName('PostNo').AsString:=PostNo;
 QPost_Adres.Active:=true;



                       //-----------------------------------------
                               QLoadMatrix.First;
                               While Not QPost_Adres.Eof do
                                     begin

                                     While Not QLoadMatrix.Eof do
                                      begin
                                      If QPost_Adres.FieldValues['PostNo']=QLoadMatrix.FieldValues['PostNo']  Then
                                       begin
                                       If QPost_Adres.FieldValues['AddressNo'] = QLoadMatrix.FieldValues['AddressNo'] Then
                                       begin
                                     mdData.Append;
                                     mdData.Fields.FieldByName('Post').AsString:=QPost_Adres.FieldValues['Name'];
                                     mdData.Fields.FieldByName('Address').AsString:=QPost_Adres.FieldValues['Address'];
                                     mdData.Fields.FieldByName('PostNo').AsString:=QPost_Adres.FieldValues['PostNo'];
                                     mdData.Fields.FieldByName('AddressNo').AsString:=QPost_Adres.FieldValues['AddressNo'];
                                     mdData.Post;

                                    QNameNavuk.First;
                                    While not  QNameNavuk.Eof  do
                                         begin
                                          mdData.Edit;
                                          mdData.Fields.FieldByName(IntToStr(QNameNavuk.FieldValues['NavukNo'])).AsInteger:=0;
                                          mdData.Post;

                                         QNameNavuk.Next;
                                       end;

                                          QLoadMatrix.Next;
                                           Break;
                                                 end;
                                                 //QLoadMatrix.Next;
                                                  //QPost_Adres.Next;
                                           end;

                                      QLoadMatrix.Next;
                                      
                                    end;

                                  QPost_Adres.Next;
                                  QLoadMatrix.First;
                                 end;
                        //------------------------------------------


 QLoadMatrix.First;
            While not QLoadMatrix.Eof do
                 begin
                       mdData.First;
                    While Not mdData.Eof do
                        begin
                         If (mdData.FieldValues['PostNo']  = QLoadMatrix.FieldValues['PostNo'])  and (mdData.FieldValues['AddressNo'] = QLoadMatrix.FieldValues['AddressNo'] ) Then
                            begin
                             mdData.Edit;
                             mdData.Fields.FieldByName(IntToStr(QLoadMatrix.FieldValues['NavukNo'])).AsInteger:=QLoadMatrix.FieldValues['Mark'];
                             mdData.Post;
                            end;
                         mdData.Next;
                        end;
                  QLoadMatrix.Next;
                 end;
 mdData.First;
 mdData.EnableControls;
 ToolButton1.Enabled:=false;
end;

procedure TfmEditMatrix.ToolButton3Click(Sender: TObject);
begin
{Save data}
 QSaveMatrix.Active:=false; //Save to Matrix
 QSaveMatrix.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;//Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
 QSaveMatrix.ParamByName('UserNo').AsInteger:=Data.UserNo;
 QSaveMatrix.Active:=true;

 mdData.First;
 QNameNavuk.First;
 While Not mdData.Eof do //save to Matrixnavuk
     begin
      While Not QNameNavuk.Eof do
           begin
            QNavuk_On_In.Active:=false;
            QNavuk_On_In.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;//Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
            QNavuk_On_In.ParamByName('NavukNo').AsInteger:=QNameNavuk.FieldValues['NavukNo'];
            QNavuk_On_In.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
            QNavuk_On_In.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
            QNavuk_On_In.Active:=true;

            If (QNavuk_On_In.FieldValues['NavukNo']=QNameNavuk.FieldValues['NavukNo']) and (mdData.FieldValues['PostNo']=QNavuk_On_In.FieldValues['PostNo']) then
               begin
                 QUpdateMatrixNavuk.Active:=false;
                 QUpdateMatrixNavuk.ParamByName('Mark').AsInteger:=mdData.FieldValues[IntToStr(QNameNavuk.FieldValues['NavukNo'])];
                 QUpdateMatrixNavuk.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;//Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
                 QUpdateMatrixNavuk.ParamByName('NavukNo').AsInteger:=QNameNavuk.FieldValues['NavukNo'];
                 QUpdateMatrixNavuk.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                 QUpdateMatrixNavuk.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                 QUpdateMatrixNavuk.Active:=true;
               end
                  else
                      begin
                        QSaveMNavuk.Active:=false;
                        QSaveMNavuk.ParamByName('MatrixNo').AsInteger:=Filter_MatrixNo;//Integer(CBDateMatrix.Items.Objects[CBDateMatrix.ItemIndex]);
                        QSaveMNavuk.ParamByName('NavukNo').AsInteger:=QNameNavuk.FieldValues['NavukNo'];
                        QSaveMNavuk.ParamByName('Mark').AsInteger:=mdData.FieldValues[IntToStr(QNameNavuk.FieldValues['NavukNo'])];
                        QSaveMNavuk.ParamByName('PostNo').AsInteger:=mdData.FieldValues['PostNo'];
                        QSaveMNavuk.ParamByName('AddressNo').AsInteger:=mdData.FieldValues['AddressNo'];
                        QSaveMNavuk.Active:=true;
                      end;

            QNameNavuk.Next;
           end;
      mdData.Next;
      QNameNavuk.First;
     end;
   ToolButton3.Enabled:=false;
end;

procedure TfmEditMatrix.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_DOWN) then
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

procedure TfmEditMatrix.DBGridEh1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
B: byte;

begin
If Accses = True Then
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
     end;
     ToolButton3.Enabled:=true;

  end;
end;
end;
   end;
 end;
end;

procedure TfmEditMatrix.ToolButton4Click(Sender: TObject);
begin
  fmFilterMatrix:=TfmFilterMatrix.Create(Application);
  fmFilterMatrix.ShowModal;
end;

procedure TfmEditMatrix.N1Click(Sender: TObject);
begin
 If mdData.IsEmpty=false   Then
   begin
    fmAgentsInMatrix:=TfmAgentsInMatrix.Create(Application);
    fmAgentsInMatrix.ShowModal;
   end;
end;

end.


