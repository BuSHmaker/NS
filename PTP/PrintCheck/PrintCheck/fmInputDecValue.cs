using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace PrintCheck
{
    public partial class fmInputDecValue : Form
    {
        public fmInputDecValue()
        {
            InitializeComponent();
            numericUD.Select(0,10);
        }

        private void bnOK_Click(object sender, EventArgs e)
        {
            Data.Value = Convert.ToInt32(numericUD.Value*100);
        }
    }
}