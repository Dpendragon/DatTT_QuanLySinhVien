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
    public partial class frm_DSSV_theoLop : Form
    {
        DataBaseDataContext db = new DataBaseDataContext();

        public frm_DSSV_theoLop()
        {
            InitializeComponent();
        }

        String maLopDuocChon;

        public frm_DSSV_theoLop(String maLop, String tenLop)
        {
            InitializeComponent();
            maLopDuocChon = maLop;

            this.Text = "Danh sách sinh viên lớp: " + tenLop;
        }

        private void frm_DSSV_TheoLop_Load(object sender, EventArgs e)
        {
            var DSSV = from sv in db.SinhViens
                             where sv.Lop == maLopDuocChon
                             select new
                             {
                                 sv.MaSV,
                                 sv.TenSV,
                                 sv.GioiTinh,
                                 sv.NgaySinh
                             };

            dgv_DSSV_TheoLop.DataSource = DSSV.ToList();
        }
    }
}
