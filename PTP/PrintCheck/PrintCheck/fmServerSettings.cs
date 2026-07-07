using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace PrintCheck
{
    public partial class fmServerSettings : Form
    {
        public fmServerSettings()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {

        }

        private void Apply_Click(object sender, EventArgs e)
        {
            
            fmMain.var1.setup.WriteParam("Connect", "Server", ServerName.Text);
            fmMain.var1.setup.WriteParam("Connect", "DataBaseName", DataBaseName.Text);
            fmMain.var1.setup.WriteParam("Fiscal", "Port", numUpDown.Value.ToString());
            Data.Port = Convert.ToInt32( numUpDown.Value);
        }

        private void fmServerSettings_Load(object sender, EventArgs e)
        {
            ServerName.Text = fmMain.var1.setup.ReadParam("Connect", "Server");
            DataBaseName.Text = fmMain.var1.setup.ReadParam("Connect", "DataBaseName");
            numUpDown.Value = Convert.ToDecimal( fmMain.var1.setup.ReadParam("Fiscal", "Port"));
        }

        
    }
}