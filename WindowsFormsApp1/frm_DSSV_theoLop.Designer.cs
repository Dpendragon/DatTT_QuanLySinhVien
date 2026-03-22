namespace WindowsFormsApp1
{
    partial class frm_DSSV_theoLop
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
            this.dgv_DSSV_TheoLop = new System.Windows.Forms.DataGridView();
            ((System.ComponentModel.ISupportInitialize)(this.dgv_DSSV_TheoLop)).BeginInit();
            this.SuspendLayout();
            // 
            // dgv_DSSV_TheoLop
            // 
            this.dgv_DSSV_TheoLop.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgv_DSSV_TheoLop.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dgv_DSSV_TheoLop.Location = new System.Drawing.Point(0, 0);
            this.dgv_DSSV_TheoLop.Name = "dgv_DSSV_TheoLop";
            this.dgv_DSSV_TheoLop.RowHeadersWidth = 62;
            this.dgv_DSSV_TheoLop.RowTemplate.Height = 28;
            this.dgv_DSSV_TheoLop.Size = new System.Drawing.Size(800, 450);
            this.dgv_DSSV_TheoLop.TabIndex = 0;
            // 
            // frm_DSSV_theoLop
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 20F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(800, 450);
            this.Controls.Add(this.dgv_DSSV_TheoLop);
            this.Name = "frm_DSSV_theoLop";
            this.Text = "frm_DSSV_theoLop";
            this.Load += new System.EventHandler(this.frm_DSSV_TheoLop_Load);
            ((System.ComponentModel.ISupportInitialize)(this.dgv_DSSV_TheoLop)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.DataGridView dgv_DSSV_TheoLop;
    }
}