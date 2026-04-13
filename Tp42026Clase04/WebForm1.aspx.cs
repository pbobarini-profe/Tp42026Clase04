using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tp42026Clase04
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                if (TextBox1.Text != string.Empty && TextBox2.Text != string.Empty)
                {
                    int resultado = SqlDataSource1.Insert();
                    if (resultado <= 0)
                    {
                        throw new Exception("No se pudo insertar el registro");
                    }
                }
                else
                {
                    throw new Exception("Complete los campos para insertar el registro");
                }
            }
            catch(Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            try
            {
                if (TextBox1.Text != string.Empty && TextBox2.Text != string.Empty && ListBox1.SelectedItem.Text != string.Empty)
                {
                    int resultado = SqlDataSource1.Update();
                    if (resultado <= 0)
                    {
                        throw new Exception("No se pudo actualizar el registro");
                    }
                }
                else
                {
                    throw new Exception("Complete los campos para actualizar el registro");
                }
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }
        }

        protected void ListBox1_SelectedIndexChanged(object sender, EventArgs e)
        {
            SqlDataSource3.DataSourceMode = SqlDataSourceMode.DataReader;
            SqlDataReader sqlDataReader = (SqlDataReader)SqlDataSource3.Select(DataSourceSelectArguments.Empty);
            if (sqlDataReader.Read()) {
                TextBox1.Text = sqlDataReader["Username"].ToString();
                TextBox2.Text = sqlDataReader["Password"].ToString();
                DropDownList1.SelectedValue = sqlDataReader["IdUsuarioTipo"].ToString();
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            SqlDataSource1.DeleteParameters["Id"].DefaultValue = ListBox1.SelectedValue;
            try
            {
                if (ListBox1.SelectedItem.Text != string.Empty)
                {
                    int resultado = SqlDataSource1.Delete();
                    if (resultado <= 0)
                    {
                        throw new Exception("No se pudo borrar el registro");
                    }
                }
                else
                {
                    throw new Exception("Seleccione un registro para borrar el registro");
                }
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }
        }
    }
}