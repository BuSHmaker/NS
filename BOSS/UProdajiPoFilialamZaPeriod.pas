unit UProdajiPoFilialamZaPeriod;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, Grids, DBGridEh, StdCtrls, Mask, ToolEdit,
  CheckLst, DB, DBTables, RxQuery, Spin, RxMemDS, Gauges, frxClass,
  frxDBSet, DBGrids;

type
  TfmProdajiPoFilialam_zaperiod = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    CEPeriod: TComboEdit;
    CEFilial: TComboEdit;
    CLBPeriod: TCheckListBox;
    CLBFilials: TCheckListBox;
    QFilials: TRxQuery;
    SpinEdit1: TSpinEdit;
    mdGridProdaji: TRxMemoryData;
    QDB: TRxQuery;
    DataSource1: TDataSource;
    QStructur: TRxQuery;
    QDelStructur: TRxQuery;
    spPrdaji: TStoredProc;
    StatusBar1: TStatusBar;
    Gauge1: TGauge;
    ToolButton5: TToolButton;
    GroupBox3: TGroupBox;
    CEVidNakl: TComboEdit;
    CLBVidNakl: TCheckListBox;
    QSTochki: TRxQuery;
    Memo1: TMemo;
    spPrdajiTitle: TStringField;
    spPrdajiBrend: TStringField;
    spPrdajiPlan_P: TBCDField;
    spPrdajiFact_P: TBCDField;
    spPrdajiPlan_T: TBCDField;
    spPrdajiFact_T: TBCDField;
    spPrdajiProdaj_all: TBCDField;
    spPrdajiTochek_all: TBCDField;
    QDrop: TRxQuery;
    procedure ToolButton4Click(Sender: TObject);
    procedure CLBPeriodExit(Sender: TObject);
    procedure CEPeriodButtonClick(Sender: TObject);
    procedure CEFilialButtonClick(Sender: TObject);
    procedure CLBFilialsExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CLBPeriodKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CLBFilialsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton1Click(Sender: TObject);
    procedure CEVidNaklButtonClick(Sender: TObject);
    procedure CLBVidNaklKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CLBVidNaklExit(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
  private
    { Private declarations }
    PointN, VidNakl : String;
    Listdate: TStringList;
    ListDate_DB,List_DB: TStringList;
    procedure ClearAll();

  public
    { Public declarations }
  end;

var
  fmProdajiPoFilialam_zaperiod: TfmProdajiPoFilialam_zaperiod;
  procedure LoadForm_Prodaji();
  procedure LoadTitleGride();
implementation

uses Data0, Data1, Utils, PrintUniversalUnit;

{$R *.dfm}

procedure LoadForm_Prodaji();
begin
   fmProdajiPoFilialam_zaperiod:=TfmProdajiPoFilialam_zaperiod.Create(Application);
   fmProdajiPoFilialam_zaperiod.ShowModal;
end;
procedure LoadTitleGride();
var
  period, filial, Prefix: integer;
  N:string;
begin
    Prefix:=0;
  With fmProdajiPoFilialam_zaperiod do
      begin
      DBGridEh1.FrozenCols:=0;
      DBGridEh1.Columns.Clear;
      DBGridEh1.Columns.Add.FieldName:='Brend';
      DBGridEh1.FieldColumns['Brend'].Title.Caption:='Бренды';
      DBGridEh1.FieldColumns['Brend'].Title.Orientation:=tohHorizontal;
      DBGridEh1.FieldColumns['Brend'].ReadOnly:=true;
      DBGridEh1.FieldColumns['Brend'].Title.Alignment:=taCenter;
      DBGridEh1.FieldColumns['Brend'].Width:=250;

      DBGridEh1.FieldColumns['Brend'].Footer.FieldName:='Brend';
      DBGridEh1.FieldColumns['Brend'].Footer.Value:='Итоги по продажам:';
      DBGridEh1.FieldColumns['Brend'].Footer.Font.Style:=[fsBold];
      DBGridEh1.FieldColumns['Brend'].Footer.ValueType:=fvtStaticText;
  {Osnovnue Titlu}
      QDB.Close;
      QDB.MacroByName('PO').AsString:=PointN;
      QDB.Open;
      For filial:=0 to CLBFilials.Items.Count-1 do
         begin
           if CLBFilials.Checked[filial] = True Then
             begin
              While not QDB.Eof do
              begin
              For period:=0 to Listdate.Count-1 do
                 begin
                   //If CLBPeriod.Checked[period] = True Then
                     // begin

                       DBGridEh1.Columns.Add.FieldName:='Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       N:=QDB.FieldValues['DataBaseName'];
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Caption:=QDB.FieldValues['PointName']+'|'+
                       Listdate.Strings[period]+'|'+'Продажи|План';
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Orientation:=tohHorizontal;
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].ReadOnly:=true;
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Alignment:=taCenter;
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Width:=75;

                       //DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.Color:=clGreen;
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.Font.Style:=[fsBold];
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.DisplayFormat:='#.##';
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.FieldName:='Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       DBGridEh1.FieldColumns['Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.ValueType:=fvtSum;


                       DBGridEh1.Columns.Add.FieldName:='Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Caption:=QDB.FieldValues['PointName']+'|'+
                       Listdate.Strings[period]+'|'+'Продажи|Факт';
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Orientation:=tohHorizontal;
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].ReadOnly:=true;
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Alignment:=taCenter;
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Width:=75;

                       //DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.Color:=clGreen;
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.Font.Style:=[fsBold];
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.DisplayFormat:='#.##';
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.FieldName:='Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       DBGridEh1.FieldColumns['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Footer.ValueType:=fvtSum;

                       DBGridEh1.Columns.Add.FieldName:='Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       DBGridEh1.FieldColumns['Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Caption:=QDB.FieldValues['PointName']+'|'+
                       Listdate.Strings[period]+'|'+'Кол-во точек|План';
                       DBGridEh1.FieldColumns['Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Orientation:=tohHorizontal;
                       DBGridEh1.FieldColumns['Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].ReadOnly:=true;
                       DBGridEh1.FieldColumns['Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Alignment:=taCenter;
                       DBGridEh1.FieldColumns['Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Width:=43;

                       DBGridEh1.Columns.Add.FieldName:='Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix);
                       DBGridEh1.FieldColumns['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Caption:=QDB.FieldValues['PointName']+'|'+
                       Listdate.Strings[period]+'|'+'Кол-во точек|Факт';
                       DBGridEh1.FieldColumns['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Orientation:=tohHorizontal;
                       DBGridEh1.FieldColumns['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].ReadOnly:=true;
                       DBGridEh1.FieldColumns['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Title.Alignment:=taCenter;
                       DBGridEh1.FieldColumns['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(Prefix)].Width:=43;

                        //Break;


                       Inc(Prefix);
                      end;
                      QDB.Next; //Inc(Prefix);
                 end;
             end;
         end;

  {End osnovnuh titlov}

      DBGridEh1.Columns.Add.FieldName:='Prodaj_all';
      DBGridEh1.FieldColumns['Prodaj_all'].Title.Caption:='Итого|Продаж';
      DBGridEh1.FieldColumns['Prodaj_all'].Title.Orientation:=tohHorizontal;
      DBGridEh1.FieldColumns['Prodaj_all'].ReadOnly:=true;
      DBGridEh1.FieldColumns['Prodaj_all'].Title.Alignment:=taCenter;
      DBGridEh1.FieldColumns['Prodaj_all'].Width:=100;

      //DBGridEh1.FieldColumns['Prodaj_all'].Footer.Color:=clGreen;
      DBGridEh1.FieldColumns['Prodaj_all'].Footer.Font.Style:=[fsBold];
      DBGridEh1.FieldColumns['Prodaj_all'].Footer.DisplayFormat:='#.##';
      DBGridEh1.FieldColumns['Prodaj_all'].Footer.FieldName:='Prodaj_all';
      DBGridEh1.FieldColumns['Prodaj_all'].Footer.ValueType:=fvtSum;
      //DBGridEh1.FieldColumns['Prodaj_all'].

      DBGridEh1.Columns.Add.FieldName:='Tochek_all';
      DBGridEh1.FieldColumns['Tochek_all'].Title.Caption:='Итого|Кол-во точ.';
      DBGridEh1.FieldColumns['Tochek_all'].Title.Orientation:=tohHorizontal;
      DBGridEh1.FieldColumns['Tochek_all'].ReadOnly:=true;
      DBGridEh1.FieldColumns['Tochek_all'].Title.Alignment:=taCenter;
      DBGridEh1.FieldColumns['Tochek_all'].Width:=100;

      DBGridEh1.FrozenCols:=1;

      end;
end;
procedure TfmProdajiPoFilialam_zaperiod.ClearAll();
var
 PeriodCount,FilialCount,DocymCount : integer;
begin
 ListDate_DB.Clear;
 List_DB.Clear;
 Listdate.Clear;
 VidNakl:='';
 PointN:='';
 //Memo1.Text:='';

 For PeriodCount:=0 to CLBPeriod.Items.Count-1 do
    begin
     CLBPeriod.Checked[PeriodCount]:=False;
    end;
 For FilialCount:=0 to CLBFilials.Items.Count-1 do
    begin
     CLBFilials.Checked[FilialCount]:=False;
    end;
 For DocymCount:=0 to CLBVidNakl.Items.Count-1 do
    begin
     CLBVidNakl.Checked[DocymCount]:=False;
    end; 
end;
procedure TfmProdajiPoFilialam_zaperiod.ToolButton4Click(Sender: TObject);
begin
 fmProdajiPoFilialam_zaperiod.Close;
end;

procedure TfmProdajiPoFilialam_zaperiod.CLBPeriodExit(Sender: TObject);
var
   count, i: integer;
   NameMoutch, NomMoutch : string;
begin
 CLBPeriod.Visible:=false;
  For count:=0 to CLBPeriod.Items.Count-1 do
    begin
      If CLBPeriod.Checked[count] = true Then
        begin
        NomMoutch:=NomMoutch+','+IntToStr(count);
        NameMoutch:=NameMoutch+','+CLBPeriod.Items.Strings[count];
        ListDate_DB.Add('01.'+'0'+IntToStr(count+1)+'.'+SpinEdit1.Text);
        Listdate.Add(CLBPeriod.Items.Strings[count]+SpinEdit1.Text);
        end;
    end;
   Delete(NomMoutch,1,1);
   CEPeriod.Text:=NameMoutch;
   For i:=0 to CLBPeriod.Items.Count-1 do
      begin
       CLBPeriod.Checked[i]:=False;
     end;
end;

procedure TfmProdajiPoFilialam_zaperiod.CEPeriodButtonClick(
  Sender: TObject);
var
P: TPoint;
begin
 CLBPeriod.Width:=CEPeriod.Width;
 CLBPeriod.Height:=225;
 P.x:=0;
 P.y:=CEPeriod.Height;
 CLBPeriod.Left:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEPeriod.ClientToScreen(P)).x;
 CLBPeriod.Top:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEPeriod.ClientToScreen(P)).y;
 CLBPeriod.Ctl3D:=False;
 CLBPeriod.Show;
 CLBPeriod.SetFocus;

end;

procedure TfmProdajiPoFilialam_zaperiod.CEFilialButtonClick(
  Sender: TObject);
var
P: TPoint;
begin
 CLBFilials.Width:=CEFilial.Width;
 CLBFilials.Height:=225;
 P.x:=0;
 P.y:=CEFilial.Height;
 CLBFilials.Left:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEFilial.ClientToScreen(P)).x;
 CLBFilials.Top:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEFilial.ClientToScreen(P)).y;
 CLBFilials.Ctl3D:=False;
 CLBFilials.Show;
 CLBFilials.SetFocus;
end;

procedure TfmProdajiPoFilialam_zaperiod.CLBFilialsExit(Sender: TObject);
 var
  count: integer;
   NameFilial : string;
begin
 PointN:='';
 NameFilial:='';
 CLBFilials.Visible:=false;
 For count:=0 to CLBFilials.Items.Count-1 do
    begin
      If CLBFilials.Checked[count] = true Then
        begin
        PointN:=PointN+','+IntToStr(Integer(CLBFilials.Items.Objects[count]));
        List_DB.Add(IntToStr(Integer(CLBFilials.Items.Objects[count])));
        NameFilial:=NameFilial+','+CLBFilials.Items.Strings[count];
        end;
    end;
 Delete(PointN,1,1);
 PointN:='('+PointN+')';
 CEFilial.Text:=NameFilial;
end;

procedure TfmProdajiPoFilialam_zaperiod.FormCreate(Sender: TObject);
begin
 Listdate:=TStringList.Create;
 Listdate.Clear;
 
 ListDate_DB:=TStringList.Create;
 ListDate_DB.Clear;

 List_DB:=TStringList.Create;
 List_DB.Clear;

 CLBFilials.Items.Clear;
 QFilials.Close;
 QFilials.Open;
 While not QFilials.Eof do
      begin
       CLBFilials.Items.AddObject(QFilials.FieldValues['PointName'],TObject(QFilials.FieldByName('PointNo').AsInteger));
       QFilials.Next;
      end;
 With  Gauge1 do
     begin
      Parent := StatusBar1;
      Progress:= 0;
      Top := 2;
      Left := 0;
      Height := StatusBar1.Height - Top;
      Width := StatusBar1.Panels[0].Width - Left;
      //Visible:=true;
     end;
  CLBVidNakl.Clear;
  CLBVidNakl.Items.AddObject('Товар',TObject(1));
  CLBVidNakl.Items.AddObject('Возврат',TObject(3));
  CLBVidNakl.Items.AddObject('Внутренняя',TObject(4));
  CLBVidNakl.Items.AddObject('Подарки',TObject(5));
  CLBVidNakl.Items.AddObject('Комиссия',TObject(6));
end;

procedure TfmProdajiPoFilialam_zaperiod.CLBPeriodKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CLBPeriod.Items.Count-1 do
                CLBPeriod.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CLBPeriod.Items.Count-1 do
                CLBPeriod.Checked[i]:=True;
              end;
              end;

end;

procedure TfmProdajiPoFilialam_zaperiod.CLBFilialsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CLBFilials.Items.Count-1 do
                CLBFilials.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CLBFilials.Items.Count-1 do
                CLBFilials.Checked[i]:=True;
              end;
              end;

end;

procedure TfmProdajiPoFilialam_zaperiod.ToolButton1Click(Sender: TObject);
var
 i,m, Zcount, RecCount, FieldCount,FieldCountAdd, All_T, Count_point ,DB_Count, RecNo,T,DB,Povotor: integer;
  All_P: Double;
 FieldName, BrendName, TitleName: string;
 Insert,Update: Boolean;
 Year,Month,Day: Word;
begin

 LoadTitleGride();


  Application.ProcessMessages;
 {Load data in MD}
  mdGridProdaji.Close;
 QDB.Close;
 QDB.MacroByName('PO').AsString:=PointN;
 QDB.Open;
 FieldName:='';
 mdGridProdaji.Fields.DataSet.FieldDefs.Clear;
 T:=0;
      For i:=0 to QDB.RecordCount-1 do//DBGridEh1.Columns.Count-4 do
         begin
           //QDB.First;
           While not QDB.Eof do
               begin
                For m:=0 to ListDate_DB.Count-1 do
                   begin
          FieldName:=FieldName+','+'Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(T)+' decimal(18,3)'+
                     ','+'Plan_P'+QDB.FieldValues['DataBaseName']+IntToStr(T)+' decimal(18,3)'+
                     ','+'Plan_T'+QDB.FieldValues['DataBaseName']+IntToStr(T)+' decimal(18,3)'+
                     ','+'Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(T)+' decimal(18,3)';
                     inc(T);
                     end;

                QDB.Next;
                Break;
              end;

     end;
 FieldName:='('+'Brend varchar(150) '+FieldName+','+'Prodaj_all decimal(18,3)'+','+'Tochek_all decimal(18,3)'+')';
 QStructur.Close;
 QStructur.MacroByName('Temp').AsString:=FieldName;
 QStructur.Open;
 mdGridProdaji.CopyStructure(QStructur);
 QDelStructur.Close;
 QDelStructur.Open;

 BrendName:='';
 mdGridProdaji.Open;

      DB:=0;
      For DB_Count:=0 to List_DB.Count-1 do
       begin

 For Zcount:=0 to ListDate_DB.Count-1 do
    begin

     RecCount:=0;
     spPrdaji.Close;
     spPrdaji.ParamByName('@DatePlan').Value:=ListDate_DB.Strings[Zcount];
     spPrdaji.ParamByName('@Filials').AsString:='('+List_DB.Strings[DB_Count]+')';//PointN;
     spPrdaji.ParamByName('@VidNakl').AsString:=VidNakl; //'(1,2,3,4,5,6)' ;
     spPrdaji.Open;
   Application.ProcessMessages;
  Gauge1.MaxValue:=spPrdaji.RecordCount;
  Gauge1.Visible:=true;
  DBGridEh1.DataSource:=nil;


  While not spPrdaji.Eof do
     begin
       If mdGridProdaji.IsEmpty = true Then
        begin
            mdGridProdaji.Insert;
            mdGridProdaji.FieldByName('Brend').AsString:=spPrdaji.FieldValues['Brend'];
            mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(Zcount)).AsFloat:=spPrdaji.FieldValues['Fact_P'];
            mdGridProdaji.Post;
        end
           else
               begin
                mdGridProdaji.First;
               end;
      While not mdGridProdaji.Eof do
           begin
             If mdGridProdaji.FieldValues['Brend'] <> spPrdaji.FieldValues['Brend'] then
                begin
                 Insert:=true;
                 Update:=false;
                end;
             If mdGridProdaji.FieldValues['Brend'] = spPrdaji.FieldValues['Brend'] then
                begin
                 Insert:=false;
                 Update:=true;
                 Break;
                end;
            mdGridProdaji.Next;
           end;
      TitleName:=spPrdaji.FieldValues['Title'];
      Delete(TitleName,7,Length(TitleName));
      //TitleName:=TitleName+'1';
      If  Insert = true Then
        begin
         mdGridProdaji.Insert;
         mdGridProdaji.FieldByName('Brend').AsString:=spPrdaji.FieldValues['Brend'];

         If  TitleName =  'Fact_P' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Fact_P'];
         If  TitleName =  'Plan_P' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Plan_P'];
         If  TitleName =  'Fact_T' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Fact_T'];
         If  TitleName =  'Plan_T' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Plan_T'];
         mdGridProdaji.Post;
         inc(RecCount);
        end;
      If Update = true Then
        begin
         mdGridProdaji.Edit;
         If  TitleName =  'Fact_P' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Fact_P'];
         If  TitleName =  'Plan_P' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Plan_P'];
         If  TitleName =  'Fact_T' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Fact_T'];
         If  TitleName =  'Plan_T' Then
         mdGridProdaji.FieldByName(spPrdaji.FieldValues['Title']+IntToStr(DB)).AsFloat:=spPrdaji.FieldValues['Plan_T'];
         mdGridProdaji.Post;
         inc(RecCount);
        end;
      spPrdaji.Next;
      Application.ProcessMessages;
      Gauge1.Progress:=RecCount;
     end;
     inc(DB);
       end;
     end;
     mdGridProdaji.First;
     While not mdGridProdaji.Eof do
          begin
            For Zcount:=0 to DBGridEh1.Columns.Count-1 do
               begin
                  If  mdGridProdaji.FieldValues[DBGridEh1.Columns.Items[Zcount].FieldName] = Null Then
                    begin
                     mdGridProdaji.Edit;
                     mdGridProdaji.FieldByName(DBGridEh1.Columns.Items[Zcount].FieldName).AsFloat:=0;
                     mdGridProdaji.Post;
                    end;
               end;
            mdGridProdaji.Next;
          end;
  {Raschet Tochek}
  QDB.First;
 { Memo1.Lines.Clear;
  Povotor:=0;
  While  not QDB.Eof do
      begin
        For i:=0 to ListDate_DB.Count-1 do
          begin
           Memo1.Lines.Add('Insert into #Tmp   Select CompanyName, Name, ISNull(Address,'+chr(39)+'__'+chr(39)+' )' +
                           ' from  (Select C.CompanyName, P.Name, P.Address '+
                           'from  '+QDB.FieldValues['DataBaseName']+'.dbo.NaklR as NR, '+QDB.FieldValues['DataBaseName']+'.dbo.Rashod as R, '+QDB.FieldValues['DataBaseName']+'.dbo.Tovar as T,'+QDB.FieldValues['DataBaseName']+'.dbo.Post as P, '+QDB.FieldValues['DataBaseName']+'.dbo.Company as C'+
                           ' where  (NR.NaklNo= R.NaklNo)  and '+
                           '(R.TovarNo=T.TovarNo) and '+
                           ' (C.CompanyNo=T.CompanyNo) and '+
                           '(NR.DateNakl>= '+chr(39)+DateToStr(StrTodate(ListDate_DB.Strings[i]))+chr(39)+' ) and '+
                           '(NR.DateNakl<= '+chr(39)+DateToStr(StrTodate(ListDate_DB.Strings[i])+31)+chr(39)+' ) and '+
                           '(P.PostNo=NR.PostNo) and  '+
                           '(NR.Buh<>4) ) as S '+
                           'group by   S.CompanyName,S.Name, S.Address '+
                           ' order by S.CompanyName');
            Inc(Povotor);
          end;
       QDB.Next;
      end;
 QSTochki.Close;
 QSTochki.MacroByName('SQL').AsString:=Memo1.Text;
 //QSTochki.ParamByName('Del').AsInteger:=Povotor;
 QSTochki.Open;}
Memo1.Lines.Clear;
  Povotor:=0;
  DecodeDate(StrTodate(ListDate_DB.Strings[ListDate_DB.count-1]),Year,Month,Day);
  While  not QDB.Eof do
      begin
       { For i:=0 to ListDate_DB.Count-1 do
          begin}
          If Month=12 Then
            begin
             Month:=1;
             Year:=Year+1;
            end
               else
                   begin
                    Month:=Month+1;

                   end;
           Memo1.Lines.Add('Insert Into #Tmp select  CompanyName  ,Count(*) CountPoints from '+
                            '(SELECT P.PostNo, AP.AddressNo,C.CompanyName ' +
                            'FROM '+
                            QDB.FieldValues['DataBaseName']+'.dbo.NaklR as NR, '+
                            QDB.FieldValues['DataBaseName']+'.dbo.Post as P, '+
                            QDB.FieldValues['DataBaseName']+'.dbo.AddressPost as AP, '+
                            QDB.FieldValues['DataBaseName']+'.dbo.Rashod  as R , '+
                            QDB.FieldValues['DataBaseName']+'.dbo.Company  as C ,'+
                            QDB.FieldValues['DataBaseName']+'.dbo.Tovar as T  '+
                           { 'left outer join Company  '+
                            ' on Company.CompanyNo=T.CompanyNo '+ }
                            'WHERE (NR.DateNakl>='+chr(39)+FormatDateTime('MM.dd.yyyy', StrTodate(ListDate_DB.Strings[0]))+chr(39)+')    and '+
                            ' (NR.DateNakl<='+chr(39)+FormatDateTime('MM.dd.yyyy',EncodeDate(Year,Month,Day)-1)+chr(39)+')      and    '+
                            '(NR.NaklNo=R.NaklNo)    and        '+
                            '(NR.PostNo=P.PostNo)      and        '+
                            ' (NR.PostNo=AP.PostNo) and     '+
                            '(NR.AddressNo=AP.AddressNo) and  '+
                            '(R.TovarNo=T.TovarNo)  and   '+
                            '(NR.VidNaklNo in '+VidNakl+' )   and   '+
                            '(T.CompanyNo = C.CompanyNo)  '+
                            'GROUP BY P.PostNo, AP.AddressNo,C.CompanyName)  as TT  '+
                            'GROUP BY CompanyName  '+
                            'order by CompanyName');
           {Inc(Povotor);
          end; }
       QDB.Next;
      end;
 // +chr(39)+DateToStr(StrTodate(ListDate_DB.Strings[0]))+chr(39)+
//  +chr(39)+DateToStr(StrTodate(ListDate_DB.Strings[ListDate_DB.count-1])+31)+chr(39)+
 QSTochki.Close;
 QSTochki.MacroByName('SQL').AsString:=Memo1.Text;
 QSTochki.Open;

 ShowMessage(FormatDateTime('MM.dd.yyyy', StrTodate(ListDate_DB.Strings[0])));
 ShowMessage(FormatDateTime('MM.dd.yyyy',EncodeDate(Year,Month,Day)-1));

  RecNo:=0;
  FieldCountAdd:=0;
  mdGridProdaji.First;
  While not mdGridProdaji.Eof do
       begin
        QDB.First;
         RecNo:=0;
        RecCount:=0;
        While not QDB.Eof do
            begin
             {If RecCount > 0 Then
               FieldCountAdd:=2;}
              For FieldCount:=0 to Listdate.Count-1  do
                 begin
                  If mdGridProdaji.FieldValues['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(RecNo)] <> Null Then
                    begin
                      All_P:=All_P+mdGridProdaji.FieldValues['Fact_P'+QDB.FieldValues['DataBaseName']+IntToStr(RecNo)] ;
                      All_T:=All_T+mdGridProdaji.FieldValues['Fact_T'+QDB.FieldValues['DataBaseName']+IntToStr(RecNo)] ;
                    end
                       else
                           begin
                             All_P:=All_P+0;
                             All_T:=All_T+0;
                             end;
                  inc(RecNo);
                 end;

             QDB.Next;

            end;
         mdGridProdaji.Edit;
         mdGridProdaji.FieldByName('Prodaj_all').AsFloat:=All_P;
         mdGridProdaji.FieldByName('Tochek_all').AsInteger:=All_T;
         mdGridProdaji.Post;
         All_P:=0;
         All_T:=0;
        mdGridProdaji.Next;
       end;
 Count_point:=Length(PointN);
 If (ListDate_DB.Count >1) or (Count_point>3) Then
   begin
 mdGridProdaji.First;
 While Not mdGridProdaji.Eof do
      begin
       QSTochki.First;
       While not QSTochki.Eof do
         begin
          If mdGridProdaji.FieldValues['Brend'] = QSTochki.FieldValues['Brend'] Then
            begin
             If  (mdGridProdaji.FieldValues['Tochek_all'] <> 0) and (mdGridProdaji.FieldValues['Tochek_all'] <>QSTochki.FieldValues['Count'] )   then
               begin
                  //If  (ListDate_DB.Count<>1) and (List_DB.Count<>1) Then
                    // begin
                      mdGridProdaji.Edit;
                      mdGridProdaji.FieldByName('Tochek_all').AsInteger:=QSTochki.FieldValues['Count'];//QSTochki.FieldValues['Addr_Count'];
                      mdGridProdaji.Post;
                    //end;  
               end; 
              //Addr_Count
            end;

          QSTochki.Next;
         end;
       mdGridProdaji.Next;
      end;
  end; 

 QDrop.Close;
 QDrop.Open;
 mdGridProdaji.First;
 mdGridProdaji.SortOnFields('Brend');
 DBGridEh1.DataSource:=DataSource1;
 ClearAll();
 Gauge1.Visible:=false;


end;

procedure TfmProdajiPoFilialam_zaperiod.CEVidNaklButtonClick(
  Sender: TObject);
var
P: TPoint;
begin
 CLBVidNakl.Width:=CEVidNakl.Width;
 CLBVidNakl.Height:=225;
 P.x:=0;
 P.y:=CEVidNakl.Height;
 CLBVidNakl.Left:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEVidNakl.ClientToScreen(P)).x;
 CLBVidNakl.Top:=fmProdajiPoFilialam_zaperiod.ScreenToClient(CEVidNakl.ClientToScreen(P)).y;
 CLBVidNakl.Ctl3D:=False;
 CLBVidNakl.Show;
 CLBVidNakl.SetFocus;

end;

procedure TfmProdajiPoFilialam_zaperiod.CLBVidNaklKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CLBVidNakl.Items.Count-1 do
                CLBVidNakl.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CLBVidNakl.Items.Count-1 do
                CLBVidNakl.Checked[i]:=True;
              end;
              end;

end;

procedure TfmProdajiPoFilialam_zaperiod.CLBVidNaklExit(Sender: TObject);
var
  count: integer;
  Name: string;
begin
   CLBVidNakl.Visible:=false;
   For count:=0 to CLBVidNakl.Count-1 do
      begin
        If CLBVidNakl.Checked[count] = True Then
          begin
           Name:=Name+','+CLBVidNakl.Items.Strings[count];
           VidNakl:=VidNakl+','+IntToStr(Integer(CLBVidNakl.Items.Objects[count]));
          end;
      end;
  Delete(VidNakl,1,1);
  VidNakl:='('+VidNakl+')';
  CEVidNakl.Text:=Name;
end;

procedure TfmProdajiPoFilialam_zaperiod.ToolButton2Click(Sender: TObject);
begin
  PrintToFr3(DBGridEh1,'','');
end;

procedure TfmProdajiPoFilialam_zaperiod.SpinEdit1Change(Sender: TObject);
begin
CEPeriod.Text:='';
end;

end.
