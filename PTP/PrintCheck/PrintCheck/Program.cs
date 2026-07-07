using System;
using System.Collections.Generic;
using System.Windows.Forms;

namespace PrintCheck
{
    static class Program
    {
        /// <summary>
        /// The main entry point for the application.
        /// </summary>
        [STAThread]
        static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            Application.Run(new fmMain());
        }
    }

    static class Data
    {
        public static int Value;
        public static DateTime DateBegin;
        public static DateTime DateEnd;
        public static int Port;
    }

}