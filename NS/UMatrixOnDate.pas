unit UMatrixOnDate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, Grids, DBGridEh, DB, RxMemDS, DBTables,
  RxQuery, frxClass, frxDBSet;

type
  TfmMatrixOnDate = class(TForm)
    DBGridEh1: TDBGridEh;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    mdDateOnAgent: TRxMemoryData;
    QSDataOnAgent: TRxQuery;
    DataSource1: TDataSource;
    frxDBAgentdata: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure ToolButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMatrixOnDate: TfmMatrixOnDate;

implementation

uses data, UMatrixAgents;

{$R *.dfm}

procedure TfmMatrixOnDate.ToolButton1Click(Sender: TObject);

begin
      frxReport1.LoadFromFile(PathFR3+'Matrix_Agent_Date.fr3',true);
      frxReport1.ShowReport;
end;

procedure TfmMatrixOnDate.FormCreate(Sender: TObject);
 var
  i: integer;
  FieldName: String;
begin
  FieldName:='';
  mdDateOnAgent.Close;
  mdDateOnAgent.FieldDefs.Update;

  QSDataOnAgent.Active:=false;
  QSDataOnAgent.ParamByName('NameAgent').Value:=fmMatrixAgents.NameAgent;
  QSDataOnAgent.Active:=true;

  mdDateOnAgent.FieldDefs.Add('Навыки',ftString,64);
  mdDateOnAgent.FieldDefList.FieldDefs[mdDateOnAgent.FieldDefs.Count-1].CreateField(mdDateOnAgent);

  For i:=0 to QSDataOnAgent.RecordCount-1 do
     begin
       If  DateToStr(QSDataOnAgent.FieldValues['DateMatrix']) <> FieldName Then
           begin
           mdDateOnAgent.FieldDefs.Add('Дата|'+DateToStr(QSDataOnAgent.FieldValues['DateMatrix']),ftFloat);
           mdDateOnAgent.FieldDefList.FieldDefs[mdDateOnAgent.FieldDefs.Count-1].CreateField(mdDateOnAgent);
           end;
       FieldName:=QSDataOnAgent.FieldValues['DateMatrix'];
       QSDataOnAgent.Next;

     end;
  mdDateOnAgent.Open;
  QSDataOnAgent.First;
  FieldName:='';
  FieldName:=DateToStr(QSDataOnAgent.FieldValues['DateMatrix']);
  While Not  QSDataOnAgent.Eof do
      begin

        If DateToStr(QSDataOnAgent.FieldValues['DateMatrix']) = FieldName Then
           begin
            mdDateOnAgent.Append;
            mdDateOnAgent.FieldByName('Навыки').AsString:=QSDataOnAgent.FieldValues['NameNavuk'];
            mdDateOnAgent.FieldByName('Дата|'+DateToStr(QSDataOnAgent.FieldValues['DateMatrix'])).AsFloat:=QSDataOnAgent.FieldValues['Mark'];
            mdDateOnAgent.Post;
         end
            else
                begin
                  Break;
                end;

        FieldName:=DateToStr(QSDataOnAgent.FieldValues['DateMatrix']);
        QSDataOnAgent.Next;

         end;
  While Not  QSDataOnAgent.Eof do
       begin

                  mdDateOnAgent.First;
                  While not mdDateOnAgent.Eof do
                      begin
                        If mdDateOnAgent.FieldValues['Навыки'] = QSDataOnAgent.FieldValues['NameNavuk'] then
                           begin
                            mdDateOnAgent.Edit;
                            mdDateOnAgent.FieldByName('Дата|'+DateToStr(QSDataOnAgent.FieldValues['DateMatrix'])).AsFloat:=QSDataOnAgent.FieldValues['Mark'];
                            mdDateOnAgent.Post;
                           end;
                        mdDateOnAgent.Next;
                      end;
                   QSDataOnAgent.Next;
                end;


  For i:=1 to   DBGridEh1.Columns.Count-1 do
     begin
        DBGridEh1.Columns.Items[i].DisplayFormat:='#,##0.00';
     end;
end;

procedure TfmMatrixOnDate.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName='FIO' then
  begin
   Value:=fmMatrixAgents.NameAgent;
  end;
end;

end.
