 unit DBGridExportToExcel;
interface
 uses Windows, COMObj, ExcelXP, SysUtils, Classes, db, DBGrids,
      StdCtrls, Forms, Controls, DBGridEh, RXDBCtrl, variants;

  Procedure SendtoExcel(dbGrid1: TDBGrid; dbGridEh1: TDBGridEh; DBGriDRX1: TRxDBGrid);
implementation

Procedure SendtoExcel(dbGrid1: TDBGrid; dbGridEh1: TDBGridEh; DBGriDRX1: TRxDBGrid);
Var
   I,l : Integer;
   ExcelApp, Workbook, Range, Cell1, Cell2, ArrayData: Variant;
   BeginCol, BeginRow, j: integer;
   RowCount, ColCount, RowCount1, ColCount1, RowCount2, ColCount2: Integer;
   Querys: Tdataset;
Begin
   BeginCol := 1;
   BeginRow := 2;
   if dbgrideh1<>nil then
   Begin
    RowCount := dbgrideh1.DataSource.DataSet.RecordCount+1;
    ColCount := dbgrideh1.DataSource.DataSet.FieldDefs.Count+1;
   end;
   if dbgrid1<>nil then
   Begin
    RowCount1 := RowCount+dbgrid1.DataSource.DataSet.RecordCount+1;
    ColCount1 := ColCount+dbgrid1.DataSource.DataSet.FieldDefs.Count+1;
   end;
   if dbgridRx1<>nil then
   Begin
    RowCount2 := RowCount+dbgridrx1.DataSource.DataSet.RecordCount+1;
    ColCount2 := RowCount+dbgridrx1.DataSource.DataSet.FieldDefs.Count+1;
   end;
   try
     ExcelApp:= CreateOleObject('Excel.Application');
    except
     exit;
    end;
    // Отключаем реакцию Excel на события, чтобы ускорить вывод информации
    ExcelApp.Application.EnableEvents := false;
    Workbook := ExcelApp.WorkBooks.Add(xlWBatWorkSheet);
    l:=0;
   if dbgrideh1<>nil
   then
   Begin
    BeginCol := 1;
    BeginRow := 2;
    Querys:=dbGridEh1.DataSource.DataSet;
    ExcelApp.WorkBooks[1].WorkSheets[1].name := 'Data sheet1';
    ArrayData := VarArrayCreate([1, RowCount, 1, ColCount], varVariant);
    // Заполняем массив
    Querys.DisableControls;
    Querys.First;
    for j := 1 to dbGridEh1.Columns.Count
    do    // Iterate
    begin
     if dbGridEh1.Columns.Items[j-1].Visible
     then
      ArrayData[1, J] :=dbGridEh1.Columns.Items[j-1].Title.Caption;
    end;    // for
    i:=2;
    While Not Querys.eof Do
    Begin
     For J := 1 To dbGridEh1.FieldCount Do
      if dbGridEh1.Columns.Items[j-1].Visible
      then
       ArrayData[i, J] :=Querys.FieldbyName(dbGridEh1.Fields[j-1].FieldName).value;
     Querys.Next;
     inc(i);
    End;
    l:=i;
    Querys.EnableControls;
    //   Левая верхняя ячейка области, в которую будем выводить данные
    Cell1 := WorkBook.WorkSheets[1].Cells[BeginRow, BeginCol];
    // Правая нижняя ячейка области, в которую будем выводить данные
    Cell2 := WorkBook.WorkSheets[1].Cells[BeginRow + RowCount - 1,BeginCol + ColCount - 1];
    // Область, в которую будем выводить данные
    Range := WorkBook.WorkSheets[1].Range[Cell1, Cell2];
    // А вот и сам вывод данных
    // Намного быстрее поячеечного присвоения
    Range.Value := ArrayData;
    // Делаем Excel видимым
    ExcelApp.Visible := True;
   end;
   //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
   if dbgrid1<>nil
   then
   Begin
    BeginRow := BeginRow+l+1;
    Querys:=dbGrid1.DataSource.DataSet;
    ArrayData := VarArrayCreate([1, RowCount1, 1, ColCount1], varVariant);
    // Размеры выводимого массива данных
    // Заполняем массив
    Querys.DisableControls;
    Querys.First;
    for j := 1 to dbGrid1.Columns.Count
    do    // Iterate
    begin
     if dbGrid1.Columns.Items[j-1].Visible
     then
      ArrayData[1, J] :=dbGrid1.Columns.Items[j-1].Title.Caption;
    end;    // for
    i:=2;
    While Not Querys.eof Do
    Begin
     For J := 1 To dbGrid1.FieldCount Do
      if dbGrid1.Columns.Items[j-1].Visible
      then
        ArrayData[i, J] :=Querys.FieldbyName(dbGrid1.Fields[j-1].FieldName).value;
     Querys.Next;
     inc(i);
    End;
    l:=i;
    Querys.EnableControls;
    //   Левая верхняя ячейка области, в которую будем выводить данные
    Cell1 := WorkBook.WorkSheets[1].Cells[BeginRow, BeginCol];
    // Правая нижняя ячейка области, в которую будем выводить данные
    Cell2 := WorkBook.WorkSheets[1].Cells[BeginRow + RowCount1 - 1,BeginCol + ColCount1 - 1];
    // Область, в которую будем выводить данные
    Range := WorkBook.WorkSheets[1].Range[Cell1, Cell2];
    // А вот и сам вывод данных
    // Намного быстрее поячеечного присвоения
    Range.Value := ArrayData;
    // Делаем Excel видимым
    ExcelApp.Visible := True;
   end;
   //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
   if dbgridRx1<>nil
   then
   Begin
    BeginRow := BeginRow+l+1;
    Querys:=dbGridRx1.DataSource.DataSet;
    ArrayData := VarArrayCreate([1, RowCount2, 1, ColCount2], varVariant);
    // Заполняем массив
    Querys.DisableControls;
    Querys.First;
    for j := 1 to dbGridRx1.Columns.Count
    do    // Iterate
    begin
     if dbGridRx1.Columns.Items[j-1].Visible
     then
      ArrayData[1, J] :=dbGridRx1.Columns.Items[j-1].Title.Caption;
    end;    // for
    i:=2;
    While Not Querys.eof Do
    Begin
     For J := 1 To dbGridRx1.FieldCount Do
      if dbGridRx1.Columns.Items[j-1].Visible
      then
        ArrayData[i, J] :=Querys.FieldbyName(dbGridRx1.Fields[j-1].FieldName).value;
     Querys.Next;
     inc(i);
    End;
    Querys.EnableControls;
    //   Левая верхняя ячейка области, в которую будем выводить данные
    Cell1 := WorkBook.WorkSheets[3].Cells[BeginRow, BeginCol];
    // Правая нижняя ячейка области, в которую будем выводить данные
    Cell2 := WorkBook.WorkSheets[3].Cells[BeginRow + RowCount2 - 1,BeginCol + ColCount2 - 1];
    // Область, в которую будем выводить данные
    Range := WorkBook.WorkSheets[3].Range[Cell1, Cell2];
    // А вот и сам вывод данных
    // Намного быстрее поячеечного присвоения
    Range.Value := ArrayData;
    // Делаем Excel видимым
    ExcelApp.Visible := True;
   end;
 End;
end.
