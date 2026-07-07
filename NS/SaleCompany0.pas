unit SaleCompany0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, RXDBCtrl, ExtCtrls, DBTables, StdCtrls, Buttons,
  frxDBSet, frxClass, RxQuery;

type
  TfmSaleCompany = class(TForm)
    Panel1: TPanel;
    dsSaleCompany: TDataSource;
    Panel2: TPanel;
    bbExit: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    bbPrint: TBitBtn;
    quSaleCompany: TRxQuery;
    quSaleCompanyNaklNo: TIntegerField;
    quSaleCompanyNom: TIntegerField;
    quSaleCompanySumma: TBCDField;
    quSaleCompanyDateNakl: TDateTimeField;
    quSaleCompanyName: TStringField;
    quSaleCompanySummaCompany: TBCDField;
    quSaleCompanyKol: TBCDField;
    ListBox1: TListBox;
    quCompanyes: TRxQuery;
    quCompanyesCompanyName: TStringField;
    quSaleCompanyLiters: TBCDField;
    quSotruds: TRxQuery;
    ListBox2: TListBox;
    quSotrudsSotrudName: TStringField;
    quSaleCompanySotrudName: TStringField;
    quKolPoint: TRxQuery;
    quKolPointKolPoint: TIntegerField;
    quSaleCompanySotrudNo: TSmallintField;
    quSaleCompanyKolPoint: TBCDField;
    quSaleCompanyAddress: TStringField;
    quAllKolPoint: TRxQuery;
    quKolPointSotrudNo: TSmallintField;
    QSaleCompany_report3: TRxQuery;
    QSaleCompany_report3Name: TStringField;
    QSaleCompany_report3Address: TStringField;
    QSaleCompany_report3SotrudName: TStringField;
    QSaleCompany_report3SotrudNo: TIntegerField;
    QSaleCompany_report3KolPoint: TIntegerField;
    frxDBDSaleCompany: TfrxDBDataset;
    frxDBDataset2_Rep2: TfrxDBDataset;
    frxReport1: TfrxReport;
    frxDBData1: TfrxDBDataset;
    RxDBGrid1: TRxDBGrid;
    quWork: TRxQuery;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    CompanyNames,RepTitle:string;
    KolPointSummary:double;
  public
    { Public declarations }
  end;

var
  fmSaleCompany: TfmSaleCompany;
  procedure SaleCompany;
implementation

uses SelectCompany0, GetDate0, qrSaleCompany0,
  SelectSotrud0, SelectItem0, NaklR0, SelectVidNakl0, data, dataPrint;

{$R *.DFM}

procedure SaleCompany;
var
 Period:TPeriodDate;
 Companyes,Sotruds,VidNakl:string;
begin
 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmSaleCompany:=TfmSaleCompany.Create(Application);
 try
 with fmSaleCompany do
  begin
   RepTitle:='Отчет за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   ListBox2.Items.Clear;
   quSotruds.MacroByName('Sotruds').AsString:=Sotruds;
   quSotruds.Open;
   while not quSotruds.Eof do
    begin
     ListBox2.Items.Add(quSotrudsSotrudName.AsString);
     quSotruds.Next;
    end;
   quSotruds.Close;


   Label6.Caption:=DateToStr(Period[1])+'-'+DateToStr(Period[2]);

   ListBox1.Items.Clear;
   CompanyNames:='';
   with quCompanyes.MacroByName('Companyes') do
   begin
     DataType := ftMemo;
     Size := Length(Companyes);
     Value := Companyes;
   end;
   quCompanyes.Open;
   while not quCompanyes.Eof do
    begin
     CompanyNames:=CompanyNames+quCompanyesCompanyName.AsString+', ';
     ListBox1.Items.Add(quCompanyesCompanyName.AsString);
     quCompanyes.Next;
    end;
   quCompanyes.Close;

   quKolPoint.ParamByName('DateBegin').AsDate:=Period[1];
   quKolPoint.ParamByName('DateEnd').AsDate:=Period[2];
   quKolPoint.MacroByName('VidNakl').AsString:=VidNakl;
   quKolPoint.MacroByName('Companyes').AsString:=Companyes;
   quKolPoint.MacroByName('Sotruds').AsString:=Sotruds;
   quKolPoint.Open;

   quAllKolPoint.ParamByName('DateBegin').AsDate:=Period[1];
   quAllKolPoint.ParamByName('DateEnd').AsDate:=Period[2];
   quAllKolPoint.MacroByName('VidNakl').AsString:=VidNakl;
   quAllKolPoint.MacroByName('Companyes').AsString:=Companyes;
   quAllKolPoint.MacroByName('Sotruds').AsString:=Sotruds;
   quAllKolPoint.Open;



   quSaleCompany.ParamByName('DateBegin').AsDate:=Period[1];
   quSaleCompany.ParamByName('DateEnd').AsDate:=Period[2];
   quSaleCompany.MacroByName('Companyes').AsString:=Companyes;
   quSaleCompany.MacroByName('Sotruds').AsString:=Sotruds;
   quSaleCompany.MacroByName('VidNakl').AsString:=VidNakl;
   quSaleCompany.MacroByName('_order').AsString:='Post.Name,AddressPost.Address,NaklR.DateNakl';
   quSaleCompany.Open;

   quWork.Close;
   quWork.ParamByName('DateBegin').AsDate:=Period[1];
   quWork.ParamByName('DateEnd').AsDate:=Period[2];
   quWork.MacroByName('Companyes').AsString:=Companyes;
   quWork.MacroByName('Sotruds').AsString:=Sotruds;
   quWork.MacroByName('VidNakl').AsString:=VidNakl;


   QSaleCompany_report3.Close;
   QSaleCompany_report3.ParamByName('DateBegin').AsDate:=Period[1];
   QSaleCompany_report3.ParamByName('DateEnd').AsDate:=Period[2];
   QSaleCompany_report3.MacroByName('Companyes').AsString:=Companyes;
   QSaleCompany_report3.MacroByName('Sotruds').AsString:=Sotruds;
   QSaleCompany_report3.MacroByName('VidNakl').AsString:=VidNakl;
   QSaleCompany_report3.Open;
  end;
 Screen.Cursor:=crDefault;
 fmSaleCompany.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmSaleCompany.quSaleCompany.Close;
 fmSaleCompany.quKolPoint.Close;
 fmSaleCompany.quWork.Close;
 fmSaleCompany.Free;
 end;
end;

procedure TfmSaleCompany.RxDBGrid1DblClick(Sender: TObject);
begin
 dmDataModule.BlockRashodEDIT :=False;
 EditNaklREx(quSaleCompanyNaklNo.AsInteger);
end;

procedure TfmSaleCompany.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNaklREx(quSaleCompanyNaklNo.AsInteger);
            end;
  VK_SPACE :begin
             RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            end;
 end;
end;

procedure TfmSaleCompany.bbPrintClick(Sender: TObject);
var
 Rec: TBookmarkStr;
 i,j: integer;
 ResultStr: string;
begin
 i:=SelectItem('Печать',['1','2','3']);

 case i of
  0:begin
     Rec:=quSaleCompany.Bookmark;

    quWork.Close;
    quWork.MacroByName('_order').AsString:='Post.Name,AddressPost.Address,NaklR.DateNakl';

    if (RxDBGrid1.SelectedRows.Count > 0) then
      begin
       ResultStr := '(';
       for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
        begin
         quSaleCompany.Bookmark:= RxDBGrid1.SelectedRows[j];
         ResultStr:= ResultStr+quSaleCompanyNaklNo.AsString+',';
        end;
       ResultStr:= Copy(ResultStr,1,Length(ResultStr)-1)+')';
       quWork.MacroByName('_where').AsString:= 'NaklR.NaklNo in '+ResultStr;
      end
    else quWork.MacroByName('_where').AsString:= '0=0';

    quWork.Open;


 //    quSaleCompany.Close;
 //    quSaleCompany.MacroByName('_order').AsString:='Post.Name,AddressPost.Address,NaklR.DateNakl';
 //    quSaleCompany.Open;

     with dmPrint do
     begin
       frxDBData1.DataSet := quWork;
       frxReport1.LoadFromFile(PathFR3+'CompanySotrud0.fr3',true);
       frxReport1.ShowReport;
     end;

 //    quSaleCompany.Close;
 //    quSaleCompany.MacroByName('_where').AsString:= ' 0=0';
 //    quSaleCompany.Open;
     {
     qrSaleCompany:=TqrSaleCompany.Create(Application);
     try
     qrSaleCompany.Preview;
     finally
     qrSaleCompany.Free;
     end; }

     quSaleCompany.Bookmark:=Rec;
    end;
  1:begin
     quSaleCompany.DisableControls;
     try
     quSaleCompany.Close;
     quSaleCompany.MacroByName('_order').AsString:='SotrudName,Post.Name,AddressPost.Address,NaklR.DateNakl';
     quSaleCompany.Open;
     ChDir(ExtractFilePath(ParamStr(0)));
     KolPointSummary:=0;
     frxReport1.LoadFromFile(PathFR3+'Sotrud0.fr3');  //Sotrud0.fr3
     frxReport1.ShowReport;
     finally
     quSaleCompany.EnableControls;
     end
    end;
  2:begin
     quSaleCompany.DisableControls;
     try
     {QSaleCompany_report3.Close;
     QSaleCompany_report3.ParamByName('DateBegin').AsDate:=Period[1];
     QSaleCompany_report3.ParamByName('DateEnd').AsDate:=Period[2];
     QSaleCompany_report3.MacroByName('Companyes').AsString:=Companyes;
     QSaleCompany_report3.MacroByName('Sotruds').AsString:=Sotruds;
     QSaleCompany_report3.MacroByName('VidNakl').AsString:=VidNakl;
     QSaleCompany_report3.Open;}
     {quSaleCompany.Close;
     quSaleCompany.MacroByName('_order').AsString:='SotrudName,Post.Name,NaklR.DateNakl';
     quSaleCompany.Open;}
     ChDir(ExtractFilePath(ParamStr(0)));
     KolPointSummary:=0;
     frxReport1.LoadFromFile(PathFR3+'Sotrud1.fr3',true);
     frxReport1.ShowReport;
     finally
     quSaleCompany.EnableControls;
     end
    end;
 end;
end;

procedure TfmSaleCompany.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quSaleCompanyNaklNo.AsInteger;
 quSaleCompany.Close;
 case ACol of
  0:quSaleCompany.MacroByName('_order').AsString:='NaklR.NaklNo';
  1:quSaleCompany.MacroByName('_order').AsString:='NaklR.Nom,NaklR.DateNakl';
  2:quSaleCompany.MacroByName('_order').AsString:='NaklR.DateNakl,Post.Name';
  3:quSaleCompany.MacroByName('_order').AsString:='Post.Name,NaklR.DateNakl';
  4:quSaleCompany.MacroByName('_order').AsString:='6,NaklR.DateNakl';
  5:quSaleCompany.MacroByName('_order').AsString:='NaklR.Summa,NaklR.DateNakl';
  6:quSaleCompany.MacroByName('_order').AsString:='Kol,NaklR.DateNakl';
  7:quSaleCompany.MacroByName('_order').AsString:='Liters,NaklR.DateNakl';
 end;
 quSaleCompany.Open;
 quSaleCompany.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmSaleCompany.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='CompanyNames' then
  ParValue:=CompanyNames;

 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='mmm' then
  begin
   KolPointSummary:=KolPointSummary+quSaleCompanyKolPoint.AsFloat;
   ParValue:='';
  end;

 if ParName='vvv' then
  begin
   KolPointSummary:=KolPointSummary+1;
   ParValue:='';
  end;

 if ParName='KolPointSummary' then
  ParValue:=quAllKolPoint.FieldValues['KolPoint'];

end;

end.
