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
            this.bnSet = new System.Windows.Forms.Button();
            this.bnCancel = new System.Windows.Forms.Button();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.bnPrint = new System.Windows.Forms.Button();
            this.panel1.SuspendLayout();
            this.SuspendLayout();
            // 
            // imageList1
            // 
            this.imageList1.ImageStream = ((System.Windows.Forms.ImageListStreamer)(resources.GetObject("imageList1.ImageStream")));
            this.imageList1.TransparentColor = System.Drawing.Color.Transparent;
            this.imageList1.Images.SetKeyName(0, "Exit.ico");
            this.imageList1.Images.SetKeyName(1, "Application.ico");
            this.imageList1.Images.SetKeyName(2, "Equipment.ico");
            // 
            // panel1
            // 
            this.panel1.Controls.Add(this.bnPrint);
            this.panel1.Controls.Add(this.bnCancel);
            this.panel1.Controls.Add(this.bnSet);
            this.panel1.Dock = System.Windows.Forms.DockStyle.Top;
            this.panel1.Location = new System.Drawing.Point(0, 0);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(405, 51);
            this.panel1.TabIndex = 0;
            // 
            // bnSet
            // 
            this.bnSet.ImageIndex = 2;
            this.bnSet.ImageList = this.imageList1;
            this.bnSet.Location = new System.Drawing.Point(3, 0);
            this.bnSet.Name = "bnSet";
            this.bnSet.Size = new System.Drawing.Size(75, 44);
            this.bnSet.TabIndex = 0;
            this.bnSet.Text = "Настройки";
            this.bnSet.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnSet.UseVisualStyleBackColor = true;
            // 
            // bnCancel
            // 
            this.bnCancel.ImageIndex = 0;
            this.bnCancel.ImageList = this.imageList1;
            this.bnCancel.Location = new System.Drawing.Point(305, 0);
            this.bnCancel.Name = "bnCancel";
            this.bnCancel.Size = new System.Drawing.Size(77, 44);
            this.bnCancel.TabIndex = 1;
            this.bnCancel.Text = "Выход";
            this.bnCancel.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnCancel.UseVisualStyleBackColor = true;
            // 
            // groupBox1
            // 
            this.groupBox1.Dock = System.Windows.Forms.DockStyle.Top;
            this.groupBox1.Location = new System.Drawing.Point(0, 51);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(405, 133);
            this.groupBox1.TabIndex = 1;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Сервисные функции";
            this.groupBox1.UseCompatibleTextRendering = true;
            // 
            // bnPrint
            // 
            this.bnPrint.ImageIndex = 1;
            this.bnPrint.ImageList = this.imageList1;
            this.bnPrint.Location = new System.Drawing.Point(84, 0);
            this.bnPrint.Name = "bnPrint";
            this.bnPrint.Size = new System.Drawing.Size(88, 44);
            this.bnPrint.TabIndex = 1;
            this.bnPrint.Text = "Печать чеков";
            this.bnPrint.TextImageRelation = System.Windows.Forms.TextImageRelation.TextAboveImage;
            this.bnPrint.UseVisualStyleBackColor = true;
            // 
            // fmMain
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(405, 423);
            this.Controls.Add(this.groupBox1);
            this.Controls.Add(this.panel1);
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.Name = "fmMain";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Печать чеков";
            this.WindowState = System.Windows.Forms.FormWindowState.Minimized;
            this.Load += new System.EventHandler(this.fmMain_Load);
            this.panel1.ResumeLayout(false);
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.ImageList imageList1;
        private System.Windows.Forms.Panel panel1;
        private System.Windows.Forms.Button bnCancel;
        private System.Windows.Forms.Button bnSet;
        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.Button bnPrint;
    }
}

