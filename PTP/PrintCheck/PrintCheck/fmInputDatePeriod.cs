using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace PrintCheck
{
    public partial class fmInputDatePeriod : Form
    {
        public fmInputDatePeriod()
        {
            InitializeComponent();
            dateTimePicker1.Value = DateTime.Today.AddDays(1);
            dateTimePicker2.Value = DateTime.Today.AddDays(1);
        }

        private void bnOK_Click(object sender, EventArgs e)
        {
            Data.DateBegin = dateTimePicker1.Value;
            Data.DateEnd = dateTimePicker2.Value;
        }
    }
}