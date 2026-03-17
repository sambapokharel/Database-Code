using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class UserDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM CUSTOMER_3 ORDER BY CUSTOMER_ID");
            gvCustomers.DataSource = dt;
            gvCustomers.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                string sql = @"INSERT INTO CUSTOMER_3 (CUSTOMER_ID, CUSTOMER_NAME, CUSTOMER_ADDRESS, CUSTOMER_EMAIL, CUSTOMER_PHONE, CUSTOMER_JOIN_DATE)
                               VALUES (seq_customer_id.NEXTVAL, :name, :address, :email, :phone, :joindate)";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("name", txtName.Text.Trim()),
                    new OracleParameter("address", txtAddress.Text.Trim()),
                    new OracleParameter("email", txtEmail.Text.Trim()),
                    new OracleParameter("phone", txtPhone.Text.Trim()),
                    new OracleParameter("joindate", string.IsNullOrEmpty(txtJoinDate.Text) ? (object)DBNull.Value : DateTime.Parse(txtJoinDate.Text))
                );

                ShowMessage("Customer added successfully!", true);
                ClearForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvCustomers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCustomers.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvCustomers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCustomers.EditIndex = -1;
            BindGrid();
        }

        protected void gvCustomers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvCustomers.Rows[e.RowIndex];
                int id = Convert.ToInt32(gvCustomers.DataKeys[e.RowIndex].Value);
                string name = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
                string email = ((TextBox)row.Cells[2].Controls[0]).Text.Trim();
                string phone = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
                string address = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();

                string sql = @"UPDATE CUSTOMER_3 SET CUSTOMER_NAME = :name, CUSTOMER_EMAIL = :email, 
                               CUSTOMER_PHONE = :phone, CUSTOMER_ADDRESS = :address WHERE CUSTOMER_ID = :id";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("name", name),
                    new OracleParameter("email", email),
                    new OracleParameter("phone", phone),
                    new OracleParameter("address", address),
                    new OracleParameter("id", id)
                );

                gvCustomers.EditIndex = -1;
                ShowMessage("Customer updated successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvCustomers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvCustomers.DataKeys[e.RowIndex].Value);
                DbHelper.ExecuteNonQuery("DELETE FROM CUSTOMER_3 WHERE CUSTOMER_ID = :id",
                    new OracleParameter("id", id));

                ShowMessage("Customer deleted successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvCustomers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvCustomers.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtAddress.Text = "";
            txtJoinDate.Text = "";
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = isSuccess ? "msg-success" : "msg-error";
            lblMessage.Visible = true;
        }
    }
}
