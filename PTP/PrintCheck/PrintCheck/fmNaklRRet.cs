using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using System.Data.SqlClient;
using ConfigXML;
using System.Threading;
using System.Globalization;

namespace PrintCheck
{
    public partial class fmNaklRRet : Form
    {
        BindingSource bSrc;
        public SqlConnection SQLCon;
        DataSet dsPlat;
        DataSet dsRashod;
        SqlDataAdapter daRashod;
        SqlDataAdapter daPlat;
        decimal PriceToFP;
        decimal KolToFP; decimal KolOpl;
        int NalogNDS; int Divided;
        SqlDataReader reader;
        int ArticleNo; 
        string NameTovar;

        public fmNaklRRet()
        {

            InitializeComponent();
            bSrc = new BindingSource();
            this.SetBounds(Screen.GetWorkingArea(this).X, Screen.GetWorkingArea(this).X, Screen.GetWorkingArea(this).Width, Screen.GetWorkingArea(this).Height);
            try
            {
                Config setup1;
                setup1 = new Config(Application.StartupPath + "\\setup.xml");

                SQLCon = new SqlConnection();
                SQLCon.ConnectionString = "server=" + setup1.ReadParam("Connect", "Server") + ";uid=" + fmMain.var1.CryptPassword("OQLbcodm") + ";pwd=" + fmMain.var1.CryptPassword("Jcoi|m") + ";database=" + setup1.ReadParam("Connect", "DataBaseName");
                SQLCon.Open();

                SqlCommand cmd = new SqlCommand(@"SELECT CONVERT(bit,0) Sel,PlatIS.PlatNo, PlatIS.NaklNo ,CheckNo,PlatIS.DateInsert,PlatIS.Summa,
                                                         ISNULL(NaklR.Nom,'') Nom, ISNULL(NaklR.DateNakl,'') DateNakl
                                                  FROM PlatIS left join NaklR on PlatIS.NaklNo=NaklR.NaklNo
                                                  WHERE PlatIS.DateInsert between @DateBegin and DATEADD(day,1,@DateEnd)
                                                    and ISNULL(TipPlat,0) = 0
                                                  ORDER BY PlatIS.NaklNo,PlatIS.CheckNo ", SQLCon);
                cmd.CommandType = CommandType.Text;
                cmd.CommandTimeout = 600;
                cmd.Parameters.Add("@DateBegin", SqlDbType.DateTime).Value = Data.DateBegin;
                cmd.Parameters.Add("@DateEnd", SqlDbType.DateTime).Value = Data.DateEnd;

                dsPlat = new DataSet();
                daPlat = new SqlDataAdapter(cmd);
                try
                {
                    daPlat.Fill(dsPlat, "Plat");
                }
                catch (Exception e1)
                {
                    MessageBox.Show(e1.ToString(), "Ошибка загрузки накладных!");
                }


                bSrc.DataSource = dsPlat.Tables["Plat"].DefaultView;
                dataGridView1.DataSource = bSrc;
                dataGridView1.Focus();

            }
            catch (Exception e2)
            {
                MessageBox.Show(e2.ToString(), "Ошибка подключения к базе");
               // Application.Exit();
            }
            finally
            {
                SQLCon.Close();
            }

        }


        private void bnSelect_Click(object sender, EventArgs e)
        {
            for (int i = 0; i < dsPlat.Tables[0].DefaultView.Count; i++)
            {
                dsPlat.Tables[0].DefaultView[i]["Sel"] = true;
            }
            dataGridView1.Refresh();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            for (int i = 0; i < dsPlat.Tables[0].DefaultView.Count; i++)
            {
                dsPlat.Tables[0].DefaultView[i]["Sel"] = false;
            }
            dataGridView1.Refresh();
        }

        private void bnPrint_Click(object sender, EventArgs e)
        {
            try
            {
                int PlatNo;
                if (dsPlat.Tables[0].DefaultView.Count == 0)
                    return;

                SqlCommand cmd2 = new SqlCommand(@"select SC.TovarNo,SC.Kol,SC.Price,SC.PlatNo,Tovar.TipNDS,ISNULL(VidTov.Spirt,0) Spirt,
                                                          Tovar.NameTovar,Tovar.TipNDS,ISNULL(VidTov.Spirt,0) Spirt
                                                   from Tovar join SaleCashIS SC on (Tovar.TovarNo=SC.TovarNo)
                                                              left join VidTov on (Tovar.VidNo=VidTov.VidNo)
                                                   where SC.PlatNo=@PlatNo ", SQLCon);

                cmd2.CommandType = CommandType.Text;
                cmd2.CommandTimeout = 600;

                SqlCommand cmd3 = new SqlCommand("GetArticle", SQLCon);
                cmd3.CommandType = CommandType.StoredProcedure;
                cmd3.CommandTimeout = 600;

                SqlCommand cmd4 = new SqlCommand("InsertPlatIS", SQLCon);
                cmd4.CommandType = CommandType.StoredProcedure;
                cmd4.Parameters.Add("@NaklNo", SqlDbType.Int);
                cmd4.Parameters.Add("@CheckNo", SqlDbType.Int);
                cmd4.Parameters.Add("@TipPlat", SqlDbType.Int);
                cmd4.Parameters.Add("@Summa", SqlDbType.Decimal);
                SqlParameter parameter = cmd4.Parameters.Add("PlatNo", SqlDbType.Int);
                parameter.Direction = ParameterDirection.Output;

                SqlCommand cmd5 = new SqlCommand(@"INSERT INTO SaleCashIS(TovarNo,Kol,Price,Tip,PlatNo)
                                                   VALUES (@TovarNo,@Kol,@Price,@Tip,@PlatNo)", SQLCon);
                cmd5.CommandType = CommandType.Text;
                cmd5.Parameters.Add("@TovarNo", SqlDbType.Int);
                cmd5.Parameters.Add("@Kol", SqlDbType.Decimal);
                cmd5.Parameters.Add("@Price", SqlDbType.Decimal);
                cmd5.Parameters.Add("@Tip", SqlDbType.Int);
                cmd5.Parameters.Add("@PlatNo", SqlDbType.Int);

                SQLCon.Open();

                if (fmMain.var1.InitFP() != 1)
                    return;

                for (int i = 0; i < dsPlat.Tables[0].DefaultView.Count; i++)
                {
                    if (dsPlat.Tables[0].DefaultView[i]["Sel"].ToString() == "True")
                    {
                        cmd2.Parameters.Clear();
                        cmd2.Parameters.Add("@PlatNo", SqlDbType.Int).Value = dsPlat.Tables[0].DefaultView[i]["PlatNo"];
                        daRashod = new SqlDataAdapter(cmd2);
                        dsRashod = new DataSet();
                        daRashod.Fill(dsRashod, "Rashod");

                        if (fmMain.var1.FP.OpenReturnCheck("1") ==0) return;

                        int res=0;
                        //   fmMain.var1.FP.FreeTextLine(1,1,0,"Конечный потребитель");
                        for (int j = 0; j < dsRashod.Tables[0].DefaultView.Count; j++)
                        {
                            PriceToFP = Math.Round(Convert.ToDecimal(dsRashod.Tables[0].DefaultView[j]["Price"]), 2) * 100;
                            KolOpl = Convert.ToDecimal(dsRashod.Tables[0].DefaultView[j]["Kol"]);

                            switch (dsRashod.Tables[0].DefaultView[j]["TipNDS"].ToString())
                            {
                                case "1": if ( Convert.ToBoolean(dsRashod.Tables[0].DefaultView[j]["Spirt"]) == false) { NalogNDS = 1; } else NalogNDS = 2; break;
                                default: NalogNDS = 0; break;

                            }

                            if (Math.Abs(KolOpl - Math.Truncate(KolOpl)) >= 0.001m)
                            {
                                Divided = 1;
                                KolToFP = KolOpl * 1000;
                            }
                            else
                            {
                                Divided = 0;
                                KolToFP = KolOpl;
                            }

                            if ((Divided == 1) & (KolOpl > 99.99m))
                            {
                                cmd3.Parameters.Clear();
                                cmd3.Parameters.Add("@KassaNo", SqlDbType.Int).Value = 99;
                                cmd3.Parameters.Add("@Tip", SqlDbType.Int).Value = 1; //товар
                                cmd3.Parameters.Add("@TovarNo", SqlDbType.Int).Value = Convert.ToInt32(dsRashod.Tables[0].DefaultView[j]["TovarNo"]);
                                cmd3.Parameters.Add("@Divided", SqlDbType.Int).Value = 0;
                                cmd3.Parameters.Add("@NameTovar", SqlDbType.VarChar).Value = dsRashod.Tables[0].DefaultView[j]["NameTovar"].ToString();
                                reader = cmd3.ExecuteReader();
                                while (reader.Read())
                                {
                                    ArticleNo = reader.GetInt16(0);
                                    NameTovar = reader.GetString(1);
                                }
                                reader.Close();

                                res= fmMain.var1.FP.FiscalLine(NameTovar, Convert.ToInt32(Math.Truncate(KolOpl)), Convert.ToInt32(PriceToFP), 0, NalogNDS, 0, ArticleNo);
                                if (res != 0)
                                {

                                    cmd3.Parameters["@Divided"].Value = 1;
                                    reader = cmd3.ExecuteReader();
                                    while (reader.Read())
                                    {
                                        ArticleNo = reader.GetInt16(0);
                                        NameTovar = reader.GetString(1);
                                    }
                                    reader.Close();

                                    res =fmMain.var1.FP.FiscalLine(NameTovar, Convert.ToInt32((KolOpl - Math.Truncate(KolOpl)) * 1000), Convert.ToInt32(PriceToFP), 1, NalogNDS, 0, ArticleNo);
                                    if (res == 0)
                                    {
                                        fmMain.var1.FP.AbortCheck();
                                        MessageBox.Show("Возвратный чек отменен, код платежа" + dsPlat.Tables[0].DefaultView[i]["PlatNo"].ToString(), "Внимание", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                        this.Focus();
                                        break;
                                    }
                                }
                                else
                                {
                                    fmMain.var1.FP.AbortCheck();
                                    MessageBox.Show("Возвратный чек отменен, код платежа " + dsPlat.Tables[0].DefaultView[i]["PlatNo"].ToString(), "Внимание", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                    this.Focus();
                                    break;
                                }
                            }
                            else
                            {
                                cmd3.Parameters.Clear();
                                cmd3.Parameters.Add("@KassaNo", SqlDbType.Int).Value = 99;
                                cmd3.Parameters.Add("@Tip", SqlDbType.Int).Value = 1;
                                cmd3.Parameters.Add("@TovarNo", SqlDbType.Int).Value = Convert.ToInt32(dsRashod.Tables[0].DefaultView[j]["TovarNo"]);
                                cmd3.Parameters.Add("@Divided", SqlDbType.Int).Value = Divided;
                                cmd3.Parameters.Add("@NameTovar", SqlDbType.VarChar).Value = dsRashod.Tables[0].DefaultView[j]["NameTovar"].ToString();
                                reader = cmd3.ExecuteReader();
                                while (reader.Read())
                                {
                                    ArticleNo = reader.GetInt16(0);
                                    NameTovar = reader.GetString(1);
                                }
                                reader.Close();

                                //fmMain.var1.FP.SetDoubledTaxCalcMode(2, 1);
                                res = fmMain.var1.FP.FiscalLine(NameTovar, Convert.ToInt32(KolToFP), Convert.ToInt32(PriceToFP), Divided, NalogNDS, 0, ArticleNo);
                                if (res == 0)
                                {
                                    fmMain.var1.FP.AbortCheck();
                                    MessageBox.Show("Возвратный чек отменен, код платежа " + dsPlat.Tables[0].DefaultView[i]["PlatNo"].ToString(), "Внимание", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                    this.Focus();
                                    break;
                                }
                            }

                        }
                        if (res > 0)
                        {
                           // fmMain.var1.FP.FreeTextLine(0, 1, 0, "Накл. " + dsPlat.Tables[0].DefaultView[i]["Nom"].ToString() + " от " + Convert.ToDateTime(dsPlat.Tables[0].DefaultView[i]["DateNakl"].ToString()).ToString("dd.MM.yyyy"));
                            decimal Summa = fmMain.var1.FP.CloseCheck();

                            //  fmMain.var1.FP.PutSumToDisplay(Convert.ToInt32(Summa*100),2);
                            if (Summa > 0)
                            {
                                string[] parts = fmMain.var1.FP.GetCheckResult().Split(';');

                                cmd4.Parameters["@NaklNo"].Value = dsPlat.Tables[0].DefaultView[i]["NaklNo"];
                                cmd4.Parameters["@CheckNo"].Value = Int32.Parse(parts[0]);
                                cmd4.Parameters["@Summa"].Value = Summa / 100;
                                cmd4.Parameters["@TipPlat"].Value = 1; // 0 - обычный чек, 1 -возвратный чек
                                cmd4.ExecuteNonQuery();
                                PlatNo = Convert.ToInt32(parameter.Value);

                                for (int j = 0; j < dsRashod.Tables[0].DefaultView.Count; j++)
                                {
                                    cmd5.Parameters["@TovarNo"].Value = dsRashod.Tables[0].DefaultView[j]["TovarNo"];
                                    cmd5.Parameters["@Kol"].Value = (-1)*Convert.ToDecimal(dsRashod.Tables[0].DefaultView[j]["Kol"]);
                                    cmd5.Parameters["@Price"].Value = dsRashod.Tables[0].DefaultView[j]["Price"];
                                    cmd5.Parameters["@Tip"].Value = 1;
                                    cmd5.Parameters["@PlatNo"].Value = PlatNo;
                                    cmd5.ExecuteNonQuery();
                                }
                            }
                        }


                    /////
                    }
                }
                dsPlat.Clear();
                daPlat.Fill(dsPlat, "Plat");
            }
            catch (Exception e3)
            {
                MessageBox.Show(e3.ToString(), "Ошибка печати чеков");
            }
            finally
            {
                fmMain.var1.FP.Done();
                SQLCon.Close();
                this.Focus();
            }
  
        }

        private void bnRefresh_Click(object sender, EventArgs e)
        {
            dsPlat.Clear();
            daPlat.Fill(dsPlat, "Plat");
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {

        }

    }
}