unit PrintPost0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, ToolEdit, Db, DBTables,
  CurrEdit, RxQuery, frxDBSet, frxClass, DateUtil;

type
  TfmPrintPost = class(TForm)
    PageControl1: TPageControl;
    tsContracts: TTabSheet;
    tsLicense: TTabSheet;
    Panel1: TPanel;
    tsColnPrice: TTabSheet;
    bbPrint: TBitBtn;
    bbOk: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    ceCompanyes: TComboEdit;
    ceColnPrice: TComboEdit;
    quPostEndLicense: TQuery;
    quPostEndLicenseSotrudName: TStringField;
    quPostEndLicenseName: TStringField;
    quPostEndLicenseLicenseEndDate: TDateTimeField;
    Label5: TLabel;
    deDateLicense: TDateEdit;
    GroupBox1: TGroupBox;
    rbExistsRashod: TRadioButton;
    rbNotExistsRashod: TRadioButton;
    Label6: TLabel;
    cbKassa: TCheckBox;
    ceDayDelayKASSA: TCurrencyEdit;
    cbBank: TCheckBox;
    ceDayDelayBank: TCurrencyEdit;
    Panel2: TPanel;
    gbSotrud: TGroupBox;
    rbAll: TRadioButton;
    rbSotrud: TRadioButton;
    rbGroupSotrud: TRadioButton;
    ceSotrud: TComboEdit;
    ceGroupSotrud: TComboEdit;
    quWork: TQuery;
    Label3: TLabel;
    ceTipContracts: TComboEdit;
    quPostContracts: TRxQuery;
    quPostContractsName: TStringField;
    quPostContractsAddress: TStringField;
    quPostContractsSotrudName: TStringField;
    quPostContractsNameContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quPostContractsNomContract: TStringField;
    quPostContractsGroupSotrudName: TStringField;
    quPostContractsNameTipContract: TStringField;
    rgDateContract: TRadioGroup;
    deBegin: TDateEdit;
    deEnd: TDateEdit;
    frxDB1: TfrxDBDataset;
    dsPost: TDataSource;
    Label4: TLabel;
    deDateTabacoLicense: TDateEdit;
    quPostLicense: TRxQuery;
    quPostLicenseName: TStringField;
    quPostLicenseAddress: TStringField;
    quPostLicenseSotrudName: TStringField;
    quPostLicenseGroupSotrudName: TStringField;
    quPostLicenseLicenseDate: TDateTimeField;
    quPostLicenseLicenseVidNo: TSmallintField;
    quPostLicenseLicenseEndDate: TDateTimeField;
    quPostLicenseTobacoLicenseNo: TStringField;
    quPostLicenseTobacoLicenseDate: TDateTimeField;
    quPostLicenseTobacoLicenseVidNo: TSmallintField;
    quPostLicenseTobacoLicenseEndDate: TDateTimeField;
    quPostLicenseLicenseNo: TStringField;
    edKolMonth: TRxCalcEdit;
    quPostColnPrice: TRxQuery;
    quPostColnPriceName: TStringField;
    quPostColnPriceAddress: TStringField;
    quPostColnPriceSotrudName: TStringField;
    quPostColnPriceGroupSotrudName: TStringField;
    quPostColnPriceDayDelayKASSA: TSmallintField;
    quPostColnPriceDayDelayBank: TSmallintField;
    frxDB2: TfrxDBDataset;
    frxDB3: TfrxDBDataset;
    ceDayDelayBankDo: TCurrencyEdit;
    Label7: TLabel;
    ceDayDelayKASSADo: TCurrencyEdit;
    Label8: TLabel;
    frxReport1: TfrxReport;
    procedure ceGroupSotrudButtonClick(Sender: TObject);
    procedure rbAllClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ceSotrudButtonClick(Sender: TObject);
    procedure cbBankClick(Sender: TObject);
    procedure cbKassaClick(Sender: TObject);
    procedure ceCompanyesButtonClick(Sender: TObject);
    procedure rbExistsRashodClick(Sender: TObject);
    procedure ceColnPriceButtonClick(Sender: TObject);
    procedure ceTipContractsButtonClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure PrintPostContract;
    procedure PrintPostLicense;
    procedure PrintPostColnPrice;
    procedure SaveInMacrosSotrudsQuery(RxQuery:TRxQuery);
    procedure FormCreate(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    pGroupSotrud, pSotruds,
    pCompanyes, pColnPrice, pTipContracts:string;
  public
    { Public declarations }
  end;

var
  fmPrintPost: TfmPrintPost;
  procedure PrintPost;
implementation

uses SelectGroupSotrud0, SelectSotrud0, SelectCompany0, SelectColnPrice,
  SelectTipContract0,data;

{$R *.DFM}
procedure PrintPost;
begin
 fmPrintPost:=TfmPrintPost.Create(Application);
 try
 fmPrintPost.ShowModal;
 finally
 fmPrintPost.Free;
 end;
end;

procedure TfmPrintPost.ceGroupSotrudButtonClick(Sender: TObject);
begin
 pGroupSotrud:=SelectGroupSotrud;
 if pGroupSotrud='' then
  begin
   rbAll.Checked:=True;
   ceGroupSotrud.Text:='';
  end
 else
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select GroupSotrudName from GroupSotrud where GroupSotrudNo in '+pGroupSotrud);
   quWork.Open;
   ceGroupSotrud.Text:='';
   while not quWork.Eof do
    begin
     if ceGroupSotrud.Text <> '' then ceGroupSotrud.Text:=ceGroupSotrud.Text+',';
     ceGroupSotrud.Text:=ceGroupSotrud.Text+quWork.Fields[0].AsString;
     quWork.Next;
    end;
   quWork.Close;
  end;
 ceGroupSotrud.Hint:=ceGroupSotrud.Text;
end;

procedure TfmPrintPost.rbAllClick(Sender: TObject);
begin
 ceGroupSotrud.Enabled:=rbGroupSotrud.Checked;
 if ceGroupSotrud.Enabled then
   ceGroupSotrud.Color:=clWindow
 else
  ceGroupSotrud.Color:=clInactiveCaptionText;

 ceSotrud.Enabled:=rbSotrud.Checked;
 if ceSotrud.Enabled then
   ceSotrud.Color:=clWindow
 else
  ceSotrud.Color:=clInactiveCaptionText;
end;

procedure TfmPrintPost.FormShow(Sender: TObject);
begin
 rbAllClick(nil);
 rbExistsRashodClick(nil);
 deDateLicense.Date:=Date();
end;

procedure TfmPrintPost.ceSotrudButtonClick(Sender: TObject);
begin
 pSotruds:=SelectSotrud;
 if pSotruds='' then
  begin
   rbAll.Checked:=True;
   ceSotrud.Text:='';
  end
 else
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SotrudName from Sotrud where SotrudNo in '+pSotruds);
   quWork.Open;
   ceSotrud.Text:='';
   while not quWork.Eof do
    begin
     if ceSotrud.Text <> '' then ceSotrud.Text:=ceSotrud.Text+',';
     ceSotrud.Text:=ceSotrud.Text+quWork.Fields[0].AsString;
     quWork.Next;
    end;
   quWork.Close;
  end;
 ceSotrud.Hint:=ceSotrud.Text;
end;

procedure TfmPrintPost.cbBankClick(Sender: TObject);
begin
 ceDayDelayBank.Enabled:=cbBank.Checked;
 ceDayDelayBankDo.Enabled:=cbBank.Checked;
end;

procedure TfmPrintPost.cbKassaClick(Sender: TObject);
begin
 ceDayDelayKASSA.Enabled:=cbKassa.Checked;
 ceDayDelayKASSADo.Enabled:=cbKassa.Checked;
end;

procedure TfmPrintPost.ceCompanyesButtonClick(Sender: TObject);
begin
 pCompanyes:=SelectCompany;
 if pCompanyes='' then
  ceCompanyes.Text:=''
 else
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select CompanyName from Company where CompanyNo in '+pCompanyes);
   quWork.Open;
   ceCompanyes.Text:='';
   while not quWork.Eof do
    begin
     if ceCompanyes.Text <> '' then ceCompanyes.Text:=ceCompanyes.Text+',';
     ceCompanyes.Text:=ceCompanyes.Text+quWork.Fields[0].AsString;
     quWork.Next;
    end;
   quWork.Close;
  end;
 ceCompanyes.Hint:=ceCompanyes.Text;
end;

procedure TfmPrintPost.rbExistsRashodClick(Sender: TObject);
begin
 edKolMonth.Enabled:=rbExistsRashod.Checked;
end;

procedure TfmPrintPost.ceColnPriceButtonClick(Sender: TObject);
begin
 pColnPrice:=SelColnPrice(dmDataModule.quColnPrice);
 if pColnPrice='' then
  ceColnPrice.Text:=''
 else
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select ColnPriceName from ColnPrice where ColnPriceNo in '+pColnPrice);
   quWork.Open;
   ceColnPrice.Text:='';
   while not quWork.Eof do
    begin
     if ceColnPrice.Text <> '' then ceColnPrice.Text:=ceColnPrice.Text+',';
     ceColnPrice.Text:=ceColnPrice.Text+quWork.Fields[0].AsString;
     quWork.Next;
    end;
   quWork.Close;
  end;
 ceColnPrice.Hint:=ceColnPrice.Text;
end;

procedure TfmPrintPost.ceTipContractsButtonClick(Sender: TObject);
begin
 pTipContracts:=SelTipContract;
 if pTipContracts='' then
  ceTipContracts.Text:=''
 else
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT  NameTipContract FROM TipContracts where TipContract in '+pTipContracts);
   quWork.Open;
   ceTipContracts.Text:='';
   while not quWork.Eof do
    begin
     if ceTipContracts.Text <> '' then ceTipContracts.Text:=ceTipContracts.Text+',';
     ceTipContracts.Text:=ceTipContracts.Text+quWork.Fields[0].AsString;
     quWork.Next;
    end;
   quWork.Close;
  end;
 ceTipContracts.Hint:=ceTipContracts.Text;
end;

procedure TfmPrintPost.PageControl1Change(Sender: TObject);
begin
 case PageControl1.ActivePageIndex of
      0: begin bbPrint.Enabled := True  end;
      1: begin bbPrint.Enabled := TRUe end;
      2: begin bbPrint.Enabled := TRUE end;
 end;
end;

procedure TfmPrintPost.bbPrintClick(Sender: TObject);
begin
 case PageControl1.ActivePageIndex of
      0: PrintPostContract;
      1: PrintPostLicense;
      2: PrintPostColnPrice;
 end;
end;
procedure TfmPrintPost.SaveInMacrosSotrudsQuery(RxQuery:TRxQuery);
begin
  if (pSotruds <> '') and rbSotrud.Checked then
   RxQuery.MacroByName('_where').AsString := RxQuery.MacroByName('_where').AsString+
   ' and  Sotrud.SotrudNo in ' + pSotruds;

  if (pGroupSotrud <> '') and rbGroupSotrud.Checked then
   RxQuery.MacroByName('_where').AsString := RxQuery.MacroByName('_where').AsString+
   ' and  GroupSotrud.GroupSotrudNo in ' + pGroupSotrud;
end;

procedure TfmPrintPost.PrintPostContract;
begin
  quPostContracts.close;
  quPostContracts.MacroByName('_where').AsString := '0=0';
  if pTipContracts <> '' then
   quPostContracts.MacroByName('_where').AsString := quPostContracts.MacroByName('_where').AsString+
   ' and Contracts.TipContract in '+pTipContracts;

   // Обработка выбора сотрудников
  SaveInMacrosSotrudsQuery(quPostContracts);

  if rgDateContract.ItemIndex = 1 then
     begin
      if ValidDate(deBegin.Date) and (deBegin.Date <> 0) then
      quPostContracts.MacroByName('_where').AsString := quPostContracts.MacroByName('_where').AsString+
      ' and  Contracts.DateContract >= :DateBegin ';
      if ValidDate(deEnd.Date) and (deEnd.Date <> 0) then
      quPostContracts.MacroByName('_where').AsString := quPostContracts.MacroByName('_where').AsString+
      ' and  Contracts.DateContract <= :DateEnd ';
      quPostContracts.Prepare;
      if ValidDate(deBegin.Date) and (deBegin.Date <> 0) then
      quPostContracts.ParambyName('DateBegin').asDate := deBegin.Date;
      if ValidDate(deEnd.Date) and (deEnd.Date <> 0) then
      quPostContracts.ParambyName('DateEnd').asDate := deEnd.Date;
     end;
 dsPost.DataSet := quPostContracts;
 quPostContracts.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PostContracts0.fr3');
 frxReport1.ShowReport;
 quPostContracts.Close;
end;

procedure TfmPrintPost.FormCreate(Sender: TObject);
begin
  pGroupSotrud := '';
  pSotruds := '';
  pCompanyes := '';
  pColnPrice := '';
  pTipContracts := '';
end;

procedure TfmPrintPost.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
   if  ParName = 'CountContracts' then
    case PageControl1.ActivePageIndex of
      0: ParValue := quPostContracts.RecordCount;
      1: ParValue := quPostLicense.RecordCount;
      2: ParValue := quPostColnPrice.RecordCount;
 end;



end;

procedure TfmPrintPost.PrintPostLicense;
begin
  quPostLicense.close;
  quPostLicense.MacroByName('_where').AsString := '0=0';
   // Обработка выбора сотрудников
  SaveInMacrosSotrudsQuery(quPostLicense);
  if ValidDate(deDateLicense.Date) and (deDateLicense.Date <> 0) then
  quPostLicense.MacroByName('_where').AsString := quPostLicense.MacroByName('_where').AsString+
  ' and  AddressPost.LicenseEndDate < :LicenseEndDate ';
  if ValidDate(deDateTabacoLicense.Date) and (deDateTabacoLicense.Date <> 0) then
  quPostLicense.MacroByName('_where').AsString := quPostLicense.MacroByName('_where').AsString+
  ' and  AddressPost.TobacoLicenseEndDate < :TobacoLicenseEndDate ';

  if rbExistsRashod.Checked then
      quPostLicense.MacroByName('_where').AsString := quPostLicense.MacroByName('_where').AsString+
      ' and  NaklR.DateNakl >= :DateNakl';
  //Подготовка ввода параметров
  quPostLicense.Prepare;

  if rbExistsRashod.Checked then
    quPostLicense.ParambyName('DateNakl').asDate := IncMonth(Date(),-Round(edKolMonth.Value));

  if ValidDate(deDateLicense.Date) and (deDateLicense.Date <> 0) then
  quPostLicense.ParambyName('LicenseEndDate').asDate := deDateLicense.Date;

  if ValidDate(deDateTabacoLicense.Date) and (deDateTabacoLicense.Date <> 0) then
  quPostLicense.ParambyName('TobacoLicenseEndDate').asDate := deDateTabacoLicense.Date;
 dsPost.DataSet := quPostLicense;
 quPostLicense.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PostLicense0.fr3');
 frxReport1.ShowReport;
 quPostLicense.Close;
end;

{PostNo in (select PostNo
                  from PostColnPrice
                  where CompanyNo in %Companyes and
                        ColnPrice in %ColnPrice)}


procedure TfmPrintPost.PrintPostColnPrice;
begin
  quPostColnPrice.close;
  quPostColnPrice.MacroByName('_where').AsString := '0=0';
   // Обработка выбора сотрудников
  SaveInMacrosSotrudsQuery(quPostColnPrice);

  if (pCompanyes <> '') or  (pColnPrice <> '') then
   begin
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
     ' and Post.PostNo in (select PostNo from PostColnPrice where ';
  if pCompanyes <> '' then
    begin
      quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
        'CompanyNo in '+ pCompanyes;
     if pColnPrice <> '' then
       quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
       ' and ColnPrice in '+ pColnPrice;
     end
    else
     if pColnPrice <> '' then
       quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
       ' ColnPrice in '+ pColnPrice;
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+ ')';
   end;

 if cbBank.Checked then
  begin
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
    ' and (PostToDelayGroup.DayDelayBank >= '+FloatToStr(ceDayDelayBank.Value)+')';
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
    ' and (PostToDelayGroup.DayDelayBank <= '+FloatToStr(ceDayDelayBankDo.Value)+')';
  end;
 if cbKassa.Checked then
   begin
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
    ' and (PostToDelayGroup.DayDelayKASSA >= '+FloatToStr(ceDayDelayKASSA.Value)+')';
    quPostColnPrice.MacroByName('_where').AsString := quPostColnPrice.MacroByName('_where').AsString+
    ' and (PostToDelayGroup.DayDelayKASSA <= '+FloatToStr(ceDayDelayKASSADo.Value)+')';
   end;
  //Подготовка ввода параметров
 quPostColnPrice.Prepare;

 dsPost.DataSet := quPostColnPrice;
 quPostColnPrice.Open;
// ShowMessage('Записей: '+intToStr(quPostColnPrice.RecordCount));
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PostColnPrice0.fr3');
 frxReport1.ShowReport;
 quPostColnPrice.Close;
end;

end.
