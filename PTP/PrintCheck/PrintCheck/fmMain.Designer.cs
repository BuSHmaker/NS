namespace PrintCheck
{
    partial class fmMain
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(fmMain));
            this.imageList1 = new System.Windows.Forms.ImageList(this.components);
            this.panel1 = new System.Windows.Forms.Panel();
            this.bnReturn = new System.Windows.Forms.Button();
            this.bnPrint = new System.Windows.Forms.Button();
            this.bnCancel = new System.Windows.Forms.Button();
            this.bnSet = new System.Windows.Forms.Button();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.bnNullCheck = new System.Windows.Forms.Button();
            this.bnDelCash = new System.Windows.Forms.Button();
            this.bnAddCash = new System.Windows.Forms.Button();
            this.groupBox2 = new System.Windows.Forms.GroupBox();
            this.bnPerFiscRep = new System.Windows.Forms.Button();
            this.bnZReport = new System.Windows.Forms.Button();
            this.bnXReport = new System.Windows.Forms.Button();
            this.statusStrip1 = new System.Windows.Forms.StatusStrip();
            this.toolStripStatusLabel1 = new System.Windows.Forms.ToolStripStatusLabel();
            this.panel1.SuspendLayout();
            this.groupBox1.SuspendLayout();
            this.groupBox2.SuspendLayout();
            this.statusStrip1.SuspendLayout();
            this.SuspendLayout();
            // 
            // imageList1
            // 
            this.imageList1.ImageStream = ((System.Windows.Forms.ImageListStreamer)(resources.GetObject("imageList1.ImageStream")));
            this.imageList1.TransparentColor = System.Drawing.Color.Transparent;
            this.imageList1.Images.SetKeyName(0, "Exit.ico");
            this.imageList1.Images.SetKeyName(1, "Application.ico");
            this.imageList1.Images.SetKeyName(2, "Equipment.ico");
            this.imageList1.Images.SetKeyName(3, "Add.ico");
            this.imageList1.Images.SetKeyName(4, "Remove.ico");
            this.imageList1.Images.SetKeyName(5, "Print.ico");
            this.imageList1.Images.SetKeyName(6, "Go back.ico");
            this.imageList1.Images.SetKeyName(7, "Redo.ico");
            this.imageList1.Images.SetKeyName(8, "Undo.ico");
            // 
            // panel1
            // 
            this.panel1.Controls.Add(this.bnReturn);
            this.panel1.Controls.Add(this.bnPrint);
            this.panel1.Controls.Add(this.bnCancel);
            this.panel1.Controls.Add(this.bnSet);
            this.panel1.Dock = System.Windows.Forms.DockStyle.Top;
            this.panel1.Location = new System.Drawing.Point(0, 0);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(405, 51);
            this.panel1.TabIndex = 0;
            // 
            // bnReturn
            // 
            this.bnReturn.ImageIndex = 8;
            this.bnReturn.ImageList = this.imageList1;
            this.bnReturn.Location = new System.Drawing.Point(131, 4);
            this.bnReturn.Name = "bnReturn";
            this.bnReturn.Size = new System.Drawing.Size(88, 44);
            this.bnReturn.TabIndex = 2;
            this.bnReturn.Text = "Возврат";
            this.bnReturn.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnReturn.UseVisualStyleBackColor = true;
            this.bnReturn.Click += new System.EventHandler(this.bnReturn_Click);
            // 
            // bnPrint
            // 
            this.bnPrint.ImageIndex = 5;
            this.bnPrint.ImageList = this.imageList1;
            this.bnPrint.Location = new System.Drawing.Point(12, 4);
            this.bnPrint.Name = "bnPrint";
            this.bnPrint.Size = new System.Drawing.Size(88, 44);
            this.bnPrint.TabIndex = 1;
            this.bnPrint.Text = "Печать чеков";
            this.bnPrint.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnPrint.UseVisualStyleBackColor = true;
            this.bnPrint.Click += new System.EventHandler(this.bnPrint_Click);
            // 
            // bnCancel
            // 
            this.bnCancel.ImageIndex = 0;
            this.bnCancel.ImageList = this.imageList1;
            this.bnCancel.Location = new System.Drawing.Point(325, 4);
            this.bnCancel.Name = "bnCancel";
            this.bnCancel.Size = new System.Drawing.Size(77, 44);
            this.bnCancel.TabIndex = 0;
            this.bnCancel.Text = "Выход";
            this.bnCancel.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnCancel.UseVisualStyleBackColor = true;
            this.bnCancel.Click += new System.EventHandler(this.bnCancel_Click);
            // 
            // bnSet
            // 
            this.bnSet.ImageIndex = 2;
            this.bnSet.ImageList = this.imageList1;
            this.bnSet.Location = new System.Drawing.Point(235, 4);
            this.bnSet.Name = "bnSet";
            this.bnSet.Size = new System.Drawing.Size(75, 44);
            this.bnSet.TabIndex = 3;
            this.bnSet.Text = "Настройки";
            this.bnSet.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnSet.UseVisualStyleBackColor = true;
            this.bnSet.Click += new System.EventHandler(this.bnSet_Click);
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this.bnNullCheck);
            this.groupBox1.Controls.Add(this.bnDelCash);
            this.groupBox1.Controls.Add(this.bnAddCash);
            this.groupBox1.Dock = System.Windows.Forms.DockStyle.Top;
            this.groupBox1.Location = new System.Drawing.Point(0, 51);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(405, 93);
            this.groupBox1.TabIndex = 1;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Сервисные функции";
            this.groupBox1.UseCompatibleTextRendering = true;
            // 
            // bnNullCheck
            // 
            this.bnNullCheck.ImageIndex = 4;
            this.bnNullCheck.Location = new System.Drawing.Point(254, 29);
            this.bnNullCheck.Name = "bnNullCheck";
            this.bnNullCheck.Size = new System.Drawing.Size(97, 49);
            this.bnNullCheck.TabIndex = 2;
            this.bnNullCheck.Text = "Нулевой чек";
            this.bnNullCheck.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnNullCheck.UseVisualStyleBackColor = true;
            this.bnNullCheck.Click += new System.EventHandler(this.button1_Click);
            // 
            // bnDelCash
            // 
            this.bnDelCash.ImageIndex = 4;
            this.bnDelCash.ImageList = this.imageList1;
            this.bnDelCash.Location = new System.Drawing.Point(131, 29);
            this.bnDelCash.Name = "bnDelCash";
            this.bnDelCash.Size = new System.Drawing.Size(97, 49);
            this.bnDelCash.TabIndex = 1;
            this.bnDelCash.Text = "Изъять наличность";
            this.bnDelCash.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnDelCash.UseVisualStyleBackColor = true;
            this.bnDelCash.Click += new System.EventHandler(this.bnDelCash_Click);
            // 
            // bnAddCash
            // 
            this.bnAddCash.ImageIndex = 3;
            this.bnAddCash.ImageList = this.imageList1;
            this.bnAddCash.Location = new System.Drawing.Point(12, 29);
            this.bnAddCash.Name = "bnAddCash";
            this.bnAddCash.Size = new System.Drawing.Size(97, 49);
            this.bnAddCash.TabIndex = 0;
            this.bnAddCash.Text = "Внести наличность";
            this.bnAddCash.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnAddCash.UseVisualStyleBackColor = true;
            this.bnAddCash.Click += new System.EventHandler(this.bnAddCash_Click);
            // 
            // groupBox2
            // 
            this.groupBox2.Controls.Add(this.bnPerFiscRep);
            this.groupBox2.Controls.Add(this.bnZReport);
            this.groupBox2.Controls.Add(this.bnXReport);
            this.groupBox2.Dock = System.Windows.Forms.DockStyle.Top;
            this.groupBox2.Location = new System.Drawing.Point(0, 144);
            this.groupBox2.Name = "groupBox2";
            this.groupBox2.Size = new System.Drawing.Size(405, 79);
            this.groupBox2.TabIndex = 2;
            this.groupBox2.TabStop = false;
            this.groupBox2.Text = "Отчеты";
            // 
            // bnPerFiscRep
            // 
            this.bnPerFiscRep.AccessibleRole = System.Windows.Forms.AccessibleRole.None;
            this.bnPerFiscRep.ImageIndex = 4;
            this.bnPerFiscRep.Location = new System.Drawing.Point(254, 19);
            this.bnPerFiscRep.Name = "bnPerFiscRep";
            this.bnPerFiscRep.Size = new System.Drawing.Size(97, 49);
            this.bnPerFiscRep.TabIndex = 5;
            this.bnPerFiscRep.Text = "Периодический фиск. отчет";
            this.bnPerFiscRep.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnPerFiscRep.UseVisualStyleBackColor = true;
            this.bnPerFiscRep.Click += new System.EventHandler(this.bnPerFiscRep_Click);
            // 
            // bnZReport
            // 
            this.bnZReport.ImageIndex = 4;
            this.bnZReport.Location = new System.Drawing.Point(131, 19);
            this.bnZReport.Name = "bnZReport";
            this.bnZReport.Size = new System.Drawing.Size(97, 49);
            this.bnZReport.TabIndex = 4;
            this.bnZReport.Text = "Z-отчет";
            this.bnZReport.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnZReport.UseVisualStyleBackColor = true;
            this.bnZReport.Click += new System.EventHandler(this.bnZReport_Click);
            // 
            // bnXReport
            // 
            this.bnXReport.ImageIndex = 4;
            this.bnXReport.Location = new System.Drawing.Point(12, 19);
            this.bnXReport.Name = "bnXReport";
            this.bnXReport.Size = new System.Drawing.Size(97, 49);
            this.bnXReport.TabIndex = 3;
            this.bnXReport.Text = "X-отчет";
            this.bnXReport.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnXReport.UseVisualStyleBackColor = true;
            this.bnXReport.Click += new System.EventHandler(this.bnXReport_Click);
            // 
            // statusStrip1
            // 
            this.statusStrip1.Items.AddRange(new System.Windows.Forms.ToolStripItem[] {
            this.toolStripStatusLabel1});
            this.statusStrip1.Location = new System.Drawing.Point(0, 240);
            this.statusStrip1.Name = "statusStrip1";
            this.statusStrip1.Size = new System.Drawing.Size(405, 22);
            this.statusStrip1.SizingGrip = false;
            this.statusStrip1.TabIndex = 3;
            this.statusStrip1.Text = "statusStrip1";
            // 
            // toolStripStatusLabel1
            // 
            this.toolStripStatusLabel1.Name = "toolStripStatusLabel1";
            this.toolStripStatusLabel1.Size = new System.Drawing.Size(0, 17);
            // 
            // fmMain
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(405, 262);
            this.Controls.Add(this.statusStrip1);
            this.Controls.Add(this.groupBox2);
            this.Controls.Add(this.groupBox1);
            this.Controls.Add(this.panel1);
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.MaximizeBox = false;
            this.Name = "fmMain";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Печать чеков";
            this.panel1.ResumeLayout(false);
            this.groupBox1.ResumeLayout(false);
            this.groupBox2.ResumeLayout(false);
            this.statusStrip1.ResumeLayout(false);
            this.statusStrip1.PerformLayout();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Panel panel1;
        private System.Windows.Forms.Button bnCancel;
        private System.Windows.Forms.Button bnSet;
        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.Button bnPrint;
        private System.Windows.Forms.Button bnDelCash;
        private System.Windows.Forms.Button bnAddCash;
        private System.Windows.Forms.GroupBox groupBox2;
        private System.Windows.Forms.StatusStrip statusStrip1;
        private System.Windows.Forms.ToolStripStatusLabel toolStripStatusLabel1;
        public System.Windows.Forms.ImageList imageList1;
        private System.Windows.Forms.Button bnNullCheck;
        private System.Windows.Forms.Button bnXReport;
        private System.Windows.Forms.Button bnPerFiscRep;
        private System.Windows.Forms.Button bnZReport;
        private System.Windows.Forms.Button bnReturn;
    }
}

