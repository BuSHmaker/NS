unit StoreChek0;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGridEh, ActnList, ExtCtrls, ComCtrls, ImgList,
  ToolWin, StdCtrls, Buttons, Menus, DBGrids, RXDBCtrl, frxClass, frxDBSet ;
const
//  PathForPictures = '\\XEON\ISL\Коллекция картинок\';
  CountColumnsInGroup = 4;
  FirstColumn = 7;
type

  TRetColnName=record
   CompanyNo   :SmallInt;
   CompanyName :string;
   TipNo       :SmallInt;
   TipName     :string;
end;
  TfmStroreCheck = class(TForm)
    spStoreCheck: TStoredProc;
    dsStoreCheck: TDataSource;
    ActionList: TActionList;
    aExit: TAction;
    PopupMenu: TPopupMenu;
    N1: TMenuItem;
    quCompany: TQuery;
    quCompanyCompanyName: TStringField;
    DBGridEh: TDBGridEh;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    aPrint: TAction;
    aPhoto: TAction;
    N2: TMenuItem;
    N3: TMenuItem;
    ilPhoto: TImageList;
    guPhotosFileName: TQuery;
    quAkt: TQuery;
    frxDBStoreCheck: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    frxReport1: TfrxReport;
    procedure aExitExecute(Sender: TObject);
    procedure spStoreCheckAfterOpen(DataSet: TDataSet);
    function GetColnName(FieldName:string):TRetColnName;
    procedure aPhotoExecute(Sender: TObject);
    function PathForPic: string;
    procedure aPrintExecute(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure DBGridEhKeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEhKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    Path : string;
    Coln,PostNo,AddrNo : integer;
    DateBegin, DateEnd : TDateTime;
    arGroupValue : array of Double;
    CountColGroup:integer;
    SearchString:string;
    CurrentCol : integer;
    { Public declarations }
  end;

var
  fmStroreCheck: TfmStroreCheck;
  procedure StoreCheck;
implementation

uses GetDate0, SelectCompany0, data, PictureView, Contracts0,SelectSotrud0,SelectGroupSotrud0,
  SelectItem0, IUtils;

{$R *.DFM}
procedure StoreCheck;
var
 Period:TPeriodDate;
 GroupsSotrud: string;
 TipSort : integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;

 TipSort := SelectItem('Сортировка',['По партнерам','По менеджерам']);
 if TipSort =-1 then Exit;

 fmStroreCheck:=TfmStroreCheck.Create(Application);
 try
 with fmStroreCheck do
  begin
   DateBegin := Period[1];
   DateEnd   := Period[2];
   spStoreCheck.ParamByName('@DateBegin').AsDate:=DateBegin;
   spStoreCheck.ParamByName('@DateEnd').AsDate:=DateEnd;
   spStoreCheck.ParamByName('@GroupsSotrud').AsString:=GroupsSotrud;
   case TipSort  of
        0:
         begin
          spStoreCheck.ParamByName('@Order').AsString:='Post.Name, Sotrud.SotrudName';
          CurrentCol := 1;
         end;
        1:
         begin
          spStoreCheck.ParamByName('@Order').AsString:='Sotrud.SotrudName, Post.Name';
          CurrentCol := 2;
         end;
   end;
   spStoreCheck.Open;
   fmStroreCheck.Caption := fmStroreCheck.Caption + ' с '+DateToStr(DateBegin)+ ' по '+DateToStr(DateEnd);
   fmStroreCheck.ShowModal;
  end;
 finally
 fmStroreCheck.Free;
 end;
end;

procedure TfmStroreCheck.aExitExecute(Sender: TObject);
begin
Close;
end;

function TfmStroreCheck.GetColnName(FieldName: string): TRetColnName;
var s1 : char;
    FirstIndex, LastIndex : integer;
begin
 Result.CompanyNo:=0;
 Result.CompanyName:='';
 Result.TipName:='';
 s1 := FieldName[1];
 if (s1='C') or (s1='S') or (s1='B') then
 begin
   if s1='B' then
               begin
                 FirstIndex := 2;
                 LastIndex  := 9;
               end
               else
               begin
                 FirstIndex := 3;
                 LastIndex  := 9;
               end;
   Result.CompanyNo:=StrToInt(Copy(FieldName,FirstIndex,LastIndex));
   quCompany.ParamByName('CompanyNo').AsInteger:=Result.CompanyNo;
   quCompany.Open;
   Result.CompanyName:=quCompanyCompanyName.AsString;
   quCompany.Close;
     case s1 of
      'C':begin
           Result.TipNo:=1;
           case FieldName[2] of
            'F': Result.TipName:='Факт|Поз.';
            'P': Result.TipName:='План|Поз.';
           end;
          end;
      'S':begin
           Result.TipNo:=2;
           case FieldName[2] of
            'F': Result.TipName:='Факт|Сумма';
            'P': Result.TipName:='План|Сумма';
           end;
          end;
      'B':begin
           Result.TipNo:=3;
           Result.TipName:='Фото';
          end;
     end;
  end;
end;

procedure TfmStroreCheck.spStoreCheckAfterOpen(DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
 ColnName:TRetColnName;
begin
 DBGridEh.FrozenCols:=0;
 DBGridEh.TitleImages := ilPhoto;
 //for i := 0 to DBGridEh.Columns.Count-1 do DBGridEh.Columns.Delete(i);
 for i := 0 to spStoreCheck.FieldCount-1 do
  begin
   if spStoreCheck.Fields[i].FieldName='PostNo' then Continue;
   if spStoreCheck.Fields[i].FieldName='AddressNo' then Continue;
   if spStoreCheck.Fields[i].FieldName='SotrudNo' then Continue;
   if spStoreCheck.Fields[i].FieldName='GroupNo' then Continue;
   Col:=DBGridEh.Columns.Add;
   Col.Field:=spStoreCheck.Fields[i];
   if Col.Field.FieldName='PhotoExist' then
    begin
     Col.Width:=14;
     //Col.Title.Caption:='Фото';
     Col.ImageList := ilPhoto;
     Col.Title.ImageIndex := 1;
     Col.KeyList.Add('False');
     Col.KeyList.Add('True');
     Col.Checkboxes := False;
    end
    else
   if Col.Field.FieldName='NamePost' then
    begin
     Col.Width:=300;
     Col.Title.Caption:='Партнер -> Торговая точка';
    // Col.Title.TitleButton := True;
    end
    else

   if Col.Field.FieldName='SotrudName' then
    begin
     Col.Width:=90;
     Col.Title.Caption:='Менеджер';
   //  Col.Title.TitleButton := True;
    end
     else
     begin
  //     Col.Width:=90;
       ColnName:=GetColnName(Col.Field.FieldName);
       case ColnName.TipNo of
          1: begin
               Col.Width:=35;
               TFloatField(Col.Field).DisplayFormat:='0';
             end;
          2: begin
               Col.Width:=50;
               TFloatField(Col.Field).DisplayFormat:='0.00';
             end;
       end;
       if ColnName.CompanyNo<>0 then
      begin
//       TFloatField(Col.Field).DisplayFormat:='0.00';
       spStoreCheck.Fields[i].DisplayLabel := ColnName.CompanyName;
       Col.Title.Caption:=ColnName.CompanyName+'|'+ColnName.TipName;
       if ColnName.TipNo=3 then
        begin
         //Col.Field.OnChange:=SummaChange;
         Col.ReadOnly:=False;
        end
       else
        Col.ReadOnly:=True;
      end;
     end;
  end;
  try
  DBGridEh.FrozenCols:=3;
  except
  end;
  DBGridEh.SelectedIndex := CurrentCol;
end;

procedure TfmStroreCheck.aPhotoExecute(Sender: TObject);
var AddressNo,PostNo : integer;
begin
 with  dsStoreCheck.DataSet do
  if FieldByName('PhotoExist').asBoolean then
  begin
   Screen.Cursor := crHourGlass;
   AddressNo := FieldByName('AddressNo').asInteger;
   PostNo := FieldByName('PostNo').asInteger;
   fmStroreCheck.AddrNo := AddressNo;
   fmStroreCheck.PostNo := PostNo;
   fmStroreCheck.Path := PathForPic;
   Screen.Cursor := crDefault;
   PictureView0;
  end;
end;

function TfmStroreCheck.PathForPic: string;
begin
//

end;

procedure TfmStroreCheck.aPrintExecute(Sender: TObject);
var i : integer;
begin
   CountColGroup := Round((spStoreCheck.FieldCount-FirstColumn)/CountColumnsInGroup);
   SetLength(arGroupValue,spStoreCheck.FieldCount);
   for i:= 0 to spStoreCheck.FieldCount-1 do arGroupValue[i] := 0;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'StoreCheck0.fr3');
   //('OrderAndRashod0.frf');
   frxReport1.ShowReport;
end;

procedure TfmStroreCheck.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
EOF := (Coln=spStoreCheck.FieldCount);
end;

procedure TfmStroreCheck.frxUserDataset1First(Sender: TObject);
begin
Coln:= FirstColumn;//Начальная колонка с данными
end;

procedure TfmStroreCheck.frxUserDataset1Next(Sender: TObject);
begin
 Inc(Coln,CountColumnsInGroup);
end;

procedure TfmStroreCheck.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
  var sum : Real;
      i:integer;
begin
 if ParName='CP' then
  ParValue:=spStoreCheck.Fields[Coln].AsFloat;

 if ParName='CF' then
  ParValue:=spStoreCheck.Fields[Coln+2].AsFloat;

 if ParName='SP' then
   begin
     ParValue:=Format('%8.2f',[spStoreCheck.Fields[Coln+1].AsFloat]);
     arGroupValue[Coln-FirstColumn+1] :=arGroupValue[Coln-FirstColumn+1] + spStoreCheck.Fields[Coln+1].AsFloat;
   end;
 if ParName='SF' then
    begin
     ParValue:=Format('%8.2f',[spStoreCheck.Fields[Coln+3].AsFloat]);
     arGroupValue[Coln+3-FirstColumn] :=arGroupValue[Coln+3-FirstColumn] + spStoreCheck.Fields[Coln+3].AsFloat;
    end;
if ParName='SUMP' then
     begin
      sum:=0;
      for i:= 0 to CountColGroup-1 do
      sum:=sum + arGroupValue[1+i*CountColumnsInGroup];
      ParValue:=Format('%8.2f',[sum]);
     end;
if ParName='SUMF' then
     begin
      sum:=0;
      for i:= 0 to CountColGroup-1 do
      sum:=sum + arGroupValue[3+i*CountColumnsInGroup];
      ParValue:=Format('%8.2f',[sum]);
     end;
 if ParName='SUM_SP' then
     begin
      ParValue:=Format('%8.2f',[arGroupValue[Coln-FirstColumn+1]]);
      arGroupValue[Coln-FirstColumn+1] := 0;
     end;

 if ParName='SUM_SF' then
     begin
      ParValue:=Format('%8.2f',[arGroupValue[Coln+3-FirstColumn]]);
      arGroupValue[Coln+3-FirstColumn] := 0;
     end;

 if ParName='NameColn' then
  ParValue:=spStoreCheck.Fields[Coln].DisplayLabel;
end;

procedure TfmStroreCheck.DBGridEhKeyPress(Sender: TObject; var Key: Char);
begin
 SearchInDBGridEhKeyPress(DBGridEh, Key, SearchString, True );
end;

procedure TfmStroreCheck.DBGridEhKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
   VK_DOWN,VK_UP:SearchString:='';
 end;
end;

end.
