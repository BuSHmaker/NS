namespace PrintCheck
{
    partial class fmNaklR
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(fmNaklR));
            System.Windows.Forms.DataGridViewCellStyle dataGridViewCellStyle1 = new System.Windows.Forms.DataGridViewCellStyle();
            System.Windows.Forms.DataGridViewCellStyle dataGridViewCellStyle2 = new System.Windows.Forms.DataGridViewCellStyle();
            System.Windows.Forms.DataGridViewCellStyle dataGridViewCellStyle3 = new System.Windows.Forms.DataGridViewCellStyle();
            System.Windows.Forms.DataGridViewCellStyle dataGridViewCellStyle4 = new System.Windows.Forms.DataGridViewCellStyle();
            System.Windows.Forms.DataGridViewCellStyle dataGridViewCellStyle5 = new System.Windows.Forms.DataGridViewCellStyle();
            this.imageList1 = new System.Windows.Forms.ImageList(this.components);
            this.panel1 = new System.Windows.Forms.Panel();
            this.bnRefresh = new System.Windows.Forms.Button();
            this.bnDeselect = new System.Windows.Forms.Button();
            this.bnPrint = new System.Windows.Forms.Button();
            this.bnSelect = new System.Windows.Forms.Button();
            this.bnExit = new System.Windows.Forms.Button();
            this.dataGridView1 = new System.Windows.Forms.DataGridView();
            this.cnSelect = new System.Windows.Forms.DataGridViewCheckBoxColumn();
            this.cnNaklNo = new System.Windows.Forms.DataGridViewTextBoxColumn();
            this.cnNom = new System.Windows.Forms.DataGridViewTextBoxColumn();
            this.cnDateNakl = new System.Windows.Forms.DataGridViewTextBoxColumn();
            this.cnSumma = new System.Windows.Forms.DataGridViewTextBoxColumn();
            this.cnSummaDolg = new System.Windows.Forms.DataGridViewTextBoxColumn();
            this.cnPlatIS = new System.Windows.Forms.DataGridViewCheckBoxColumn();
            this.panel1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dataGridView1)).BeginInit();
            this.SuspendLayout();
            // 
            // imageList1
            // 
            this.imageList1.ImageStream = ((System.Windows.Forms.ImageListStreamer)(resources.GetObject("imageList1.ImageStream")));
            this.imageList1.TransparentColor = System.Drawing.Color.Transparent;
            this.imageList1.Images.SetKeyName(0, "Cancel.ico");
            this.imageList1.Images.SetKeyName(1, "OK.ico");
            this.imageList1.Images.SetKeyName(2, "Exit.ico");
            this.imageList1.Images.SetKeyName(3, "Print.ico");
            this.imageList1.Images.SetKeyName(4, "Refresh.ico");
            // 
            // panel1
            // 
            this.panel1.Controls.Add(this.bnRefresh);
            this.panel1.Controls.Add(this.bnDeselect);
            this.panel1.Controls.Add(this.bnPrint);
            this.panel1.Controls.Add(this.bnSelect);
            this.panel1.Controls.Add(this.bnExit);
            this.panel1.Dock = System.Windows.Forms.DockStyle.Top;
            this.panel1.Location = new System.Drawing.Point(0, 0);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(554, 47);
            this.panel1.TabIndex = 1;
            // 
            // bnRefresh
            // 
            this.bnRefresh.ImageIndex = 4;
            this.bnRefresh.ImageList = this.imageList1;
            this.bnRefresh.Location = new System.Drawing.Point(165, 3);
            this.bnRefresh.Name = "bnRefresh";
            this.bnRefresh.Size = new System.Drawing.Size(75, 41);
            this.bnRefresh.TabIndex = 4;
            this.bnRefresh.Text = "Обновить";
            this.bnRefresh.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnRefresh.UseVisualStyleBackColor = true;
            this.bnRefresh.Click += new System.EventHandler(this.bnRefresh_Click);
            // 
            // bnDeselect
            // 
            this.bnDeselect.Location = new System.Drawing.Point(84, 3);
            this.bnDeselect.Name = "bnDeselect";
            this.bnDeselect.Size = new System.Drawing.Size(75, 41);
            this.bnDeselect.TabIndex = 3;
            this.bnDeselect.Text = "Убрать выделение";
            this.bnDeselect.UseVisualStyleBackColor = true;
            this.bnDeselect.Click += new System.EventHandler(this.button1_Click);
            // 
            // bnPrint
            // 
            this.bnPrint.Location = new System.Drawing.Point(318, 3);
            this.bnPrint.Name = "bnPrint";
            this.bnPrint.Size = new System.Drawing.Size(75, 41);
            this.bnPrint.TabIndex = 2;
            this.bnPrint.Text = "Печать чеков";
            this.bnPrint.UseVisualStyleBackColor = true;
            this.bnPrint.Click += new System.EventHandler(this.bnPrint_Click);
            // 
            // bnSelect
            // 
            this.bnSelect.Location = new System.Drawing.Point(3, 3);
            this.bnSelect.Name = "bnSelect";
            this.bnSelect.Size = new System.Drawing.Size(75, 41);
            this.bnSelect.TabIndex = 1;
            this.bnSelect.Text = "Выделить все";
            this.bnSelect.UseVisualStyleBackColor = true;
            this.bnSelect.Click += new System.EventHandler(this.bnSelect_Click);
            // 
            // bnExit
            // 
            this.bnExit.DialogResult = System.Windows.Forms.DialogResult.Cancel;
            this.bnExit.ImageIndex = 2;
            this.bnExit.ImageList = this.imageList1;
            this.bnExit.Location = new System.Drawing.Point(452, 3);
            this.bnExit.Name = "bnExit";
            this.bnExit.Size = new System.Drawing.Size(75, 41);
            this.bnExit.TabIndex = 0;
            this.bnExit.Text = "Выход";
            this.bnExit.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnExit.UseVisualStyleBackColor = true;
            // 
            // dataGridView1
            // 
            this.dataGridView1.AllowUserToAddRows = false;
            this.dataGridView1.AllowUserToDeleteRows = false;
            this.dataGridView1.BackgroundColor = System.Drawing.SystemColors.ControlLightLight;
            this.dataGridView1.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dataGridView1.Columns.AddRange(new System.Windows.Forms.DataGridViewColumn[] {
            this.cnSelect,
            this.cnNaklNo,
            this.cnNom,
            this.cnDateNakl,
            this.cnSumma,
            this.cnSummaDolg,
            this.cnPlatIS});
            this.dataGridView1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dataGridView1.Location = new System.Drawing.Point(0, 47);
            this.dataGridView1.Name = "dataGridView1";
            this.dataGridView1.RowHeadersWidth = 25;
            this.dataGridView1.Size = new System.Drawing.Size(554, 294);
            this.dataGridView1.TabIndex = 2;
            this.dataGridView1.CellContentClick += new System.Windows.Forms.DataGridViewCellEventHandler(this.dataGridView1_CellContentClick);
            // 
            // cnSelect
            // 
            this.cnSelect.DataPropertyName = "Sel";
            this.cnSelect.HeaderText = "";
            this.cnSelect.Name = "cnSelect";
            this.cnSelect.Resizable = System.Windows.Forms.DataGridViewTriState.True;
            this.cnSelect.SortMode = System.Windows.Forms.DataGridViewColumnSortMode.Automatic;
            this.cnSelect.Width = 50;
            // 
            // cnNaklNo
            // 
            this.cnNaklNo.DataPropertyName = "NaklNo";
            dataGridViewCellStyle1.Alignment = System.Windows.Forms.DataGridViewContentAlignment.TopRight;
            this.cnNaklNo.DefaultCellStyle = dataGridViewCellStyle1;
            this.cnNaklNo.HeaderText = "Код";
            this.cnNaklNo.Name = "cnNaklNo";
            this.cnNaklNo.ReadOnly = true;
            this.cnNaklNo.Width = 70;
            // 
            // cnNom
            // 
            this.cnNom.DataPropertyName = "Nom";
            dataGridViewCellStyle2.Alignment = System.Windows.Forms.DataGridViewContentAlignment.TopRight;
            this.cnNom.DefaultCellStyle = dataGridViewCellStyle2;
            this.cnNom.HeaderText = "№";
            this.cnNom.Name = "cnNom";
            this.cnNom.ReadOnly = true;
            this.cnNom.Width = 70;
            // 
            // cnDateNakl
            // 
            this.cnDateNakl.DataPropertyName = "DateNakl";
            dataGridViewCellStyle3.Alignment = System.Windows.Forms.DataGridViewContentAlignment.TopCenter;
            dataGridViewCellStyle3.Format = "d";
            dataGridViewCellStyle3.NullValue = null;
            this.cnDateNakl.DefaultCellStyle = dataGridViewCellStyle3;
            this.cnDateNakl.HeaderText = "Дата";
            this.cnDateNakl.Name = "cnDateNakl";
            this.cnDateNakl.ReadOnly = true;
            // 
            // cnSumma
            // 
            this.cnSumma.DataPropertyName = "Summa";
            dataGridViewCellStyle4.Alignment = System.Windows.Forms.DataGridViewContentAlignment.TopRight;
            dataGridViewCellStyle4.Format = "N2";
            dataGridViewCellStyle4.NullValue = null;
            this.cnSumma.DefaultCellStyle = dataGridViewCellStyle4;
            this.cnSumma.HeaderText = "Сумма";
            this.cnSumma.Name = "cnSumma";
            this.cnSumma.ReadOnly = true;
            // 
            // cnSummaDolg
            // 
            this.cnSummaDolg.DataPropertyName = "SummaDolg";
            dataGridViewCellStyle5.Alignment = System.Windows.Forms.DataGridViewContentAlignment.TopRight;
            dataGridViewCellStyle5.Format = "N2";
            dataGridViewCellStyle5.NullValue = null;
            this.cnSummaDolg.DefaultCellStyle = dataGridViewCellStyle5;
            this.cnSummaDolg.HeaderText = "Долг";
            this.cnSummaDolg.Name = "cnSummaDolg";
            this.cnSummaDolg.ReadOnly = true;
            // 
            // cnPlatIS
            // 
            this.cnPlatIS.DataPropertyName = "PlatIS";
            this.cnPlatIS.HeaderText = "Чек пробит";
            this.cnPlatIS.Name = "cnPlatIS";
            this.cnPlatIS.ReadOnly = true;
            this.cnPlatIS.Width = 80;
            // 
            // fmNaklR
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.CancelButton = this.bnExit;
            this.ClientSize = new System.Drawing.Size(554, 341);
            this.Controls.Add(this.dataGridView1);
            this.Controls.Add(this.panel1);
            this.Name = "fmNaklR";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Список накладных";
            this.panel1.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.dataGridView1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.ImageList imageList1;
        private System.Windows.Forms.Panel panel1;
        private System.Windows.Forms.Button bnSelect;
        private System.Windows.Forms.Button bnExit;
        private System.Windows.Forms.Button bnPrint;
        private System.Windows.Forms.DataGridView dataGridView1;
        private System.Windows.Forms.Button bnDeselect;
        private System.Windows.Forms.Button bnRefresh;
        private System.Windows.Forms.DataGridViewCheckBoxColumn cnSelect;
        private System.Windows.Forms.DataGridViewTextBoxColumn cnNaklNo;
        private System.Windows.Forms.DataGridViewTextBoxColumn cnNom;
        private System.Windows.Forms.DataGridViewTextBoxColumn cnDateNakl;
        private System.Windows.Forms.DataGridViewTextBoxColumn cnSumma;
        private System.Windows.Forms.DataGridViewTextBoxColumn cnSummaDolg;
        private System.Windows.Forms.DataGridViewCheckBoxColumn cnPlatIS;
    }
}