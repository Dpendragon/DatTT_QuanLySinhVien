using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace WindowsFormsApp1
{
    public partial class frm_main : Form
    {
        public frm_main()
        {
            InitializeComponent();
        }

        private void ShowUserControl(UserControl uc)
        {
            pnl_body.Controls.Clear();
            uc.Dock = DockStyle.Fill;
            pnl_body.Controls.Add(uc);
        }

        private void menu_QuanLySinhVien_Click(object sender, EventArgs e)
        {
            uc_QLSV ucSV = new uc_QLSV();
            ShowUserControl(ucSV);
        }

        private void menu_QuanLyLopHoc_Click(object sender, EventArgs e)
        {
            uc_QLLH ucLH = new uc_QLLH();
            ShowUserControl(ucLH);
        }

        private void menu_DangXuat_Click(object sender, EventArgs e)
        {
            this.Hide();
            frm_Login frmLogin = new frm_Login();
            frmLogin.ShowDialog();
            this.Close();
        }
    }
}
