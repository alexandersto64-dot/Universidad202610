using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using Universidad202610.Datos;
using Universidad202610.Entidades;

namespace Universidad202610.Formularios
{
    public partial class FrmDocentes : Form
    {
        DocenteDAL docenteDAL = new DocenteDAL();
        int idDocente;

        public FrmDocentes()
        {
            InitializeComponent();
        }

        private void groupBox3_Enter(object sender, EventArgs e)
        {

        }

        private void FrmDocentes_Load(object sender, EventArgs e)
        {
            cboProfesión.SelectedIndex = -1;
            cboProfesión.DataSource = docenteDAL.ListarProfesiones();
            cboProfesión.DisplayMember = "NombreProfesion";
            cboProfesión.ValueMember = "CodigoProfesion";

            //dgvDocentes.DataSource = docenteDAL.ListarDocentes();
        }

        private void BTNMOSTRAR_Click(object sender, EventArgs e)
        {
            dgvDocentes.DataSource = docenteDAL.ListarDocentes();
        }

        private void dgvDocentes_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            idDocente = Convert.ToInt32(dgvDocentes.CurrentRow.Cells["CodigoDocente"].Value);

            txtDni.Text = dgvDocentes.CurrentRow.Cells["Dni"].Value.ToString();
            txtApellidos.Text = dgvDocentes.CurrentRow.Cells["Apellidos"].Value.ToString();
            txtNombres.Text = dgvDocentes.CurrentRow.Cells["Nombres"].Value.ToString(); 
            txtCorreo.Text = dgvDocentes.CurrentRow.Cells["Correo"].Value.ToString();
            txtLugar.Text = dgvDocentes.CurrentRow.Cells["LugarProcedencia"].Value.ToString();
            txtTel1.Text = dgvDocentes.CurrentRow.Cells["Telefono1"].Value.ToString();
            txtTel2.Text = dgvDocentes.CurrentRow.Cells["Telefono2"].Value.ToString();
            dtpFecha.Value = Convert.ToDateTime(dgvDocentes.CurrentRow.Cells["FechaNacimiento"].Value);

        }
        private bool Validar()
        { 
            if (txtDni.Text.Length !=8) return false;
            if (txtApellidos.Text == "" || txtNombres.Text=="") return false;
            if (!txtCorreo.Text.Contains("@")) return false;
            return true;
        }

        private void BTNGUARDAR_Click(object sender, EventArgs e)
        {
            if (!Validar()) return;
            Docente d = new Docente
            {
                Dni = txtDni.Text,
                Apellidos = txtApellidos.Text,
                Nombres = txtNombres.Text,
                FechaNacimiento = dtpFecha.Value,
                LugarProcedencia = txtLugar.Text,
                Telefono1 = txtTel1.Text,
                Telefono2 = txtTel2.Text,
                Correo = txtCorreo.Text,
                CodigoProfesion = Convert.ToInt32(cboProfesión.SelectedValue)
            };
            MessageBox.Show(docenteDAL.InsertarDocente(d));
             dgvDocentes.DataSource = docenteDAL.ListarDocentes();
            LimpiarFormulario();
            {
                
            }
        }

        private void BTNMODIFICAR_Click(object sender, EventArgs e)
        {
            if (!Validar()) return;
            Docente d = new Docente
            {
                CodigoDocente = idDocente,
                Dni = txtDni.Text,
                Apellidos = txtApellidos.Text,
                Nombres = txtNombres.Text,
                FechaNacimiento = dtpFecha.Value,
                LugarProcedencia = txtLugar.Text,
                Telefono1 = txtTel1.Text,
                Telefono2 = txtTel2.Text,
                Correo = txtCorreo.Text,
                CodigoProfesion = Convert.ToInt32(cboProfesión.SelectedValue)
            };
            MessageBox.Show(docenteDAL.ActualizarDocente(d));
                dgvDocentes.DataSource = docenteDAL.ListarDocentes();
            LimpiarFormulario();
            {

            }
        }

        private void BTNELIMINAR_Click(object sender, EventArgs e)
        {
            MessageBox.Show(docenteDAL.EliminarDocente(idDocente));
            dgvDocentes.DataSource = docenteDAL.ListarDocentes(); 
            LimpiarFormulario();
        }

        private void cbBuscar_CheckedChanged(object sender, EventArgs e)
        {

        }

        private void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            dgvDocentes.DataSource = docenteDAL.BuscarDocente(txtBuscar.Text);
        }

        private void BTNSALIR_Click(object sender, EventArgs e)
        {
            Close();
        }

        private void BTNNUEVO_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }
        private void LimpiarFormulario()
        {
            txtDni.Clear();
            txtApellidos.Clear();
            txtNombres.Clear();
            txtCorreo.Clear();
            txtLugar.Clear();
            txtTel1.Clear();
            txtTel2.Clear();
            
            //Reset ComboBox
            cboProfesión.SelectedIndex = -1;
            //Reset fecha
            dtpFecha.Value = DateTime.Now;
            //Reset ID
            idDocente = 0;
            // Quitar selección del DataGridView
            dgvDocentes.ClearSelection();
            //Opcional: Poner el foco en el primer campo
            txtDni.Focus();
        }
    }
}
