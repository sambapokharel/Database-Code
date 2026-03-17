using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class TheaterCityHallDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDropDowns();
                BindGrid();
            }
        }

        private void BindDropDowns()
        {
            // Bind Theatre dropdown
            DataTable dtTheatre = DbHelper.ExecuteQuery("SELECT THEATRE_ID, THEATRE_NAME FROM THEATRE_3 ORDER BY THEATRE_NAME");
            ddlTheatreInsert.DataSource = dtTheatre;
            ddlTheatreInsert.DataTextField = "THEATRE_NAME";
            ddlTheatreInsert.DataValueField = "THEATRE_ID";
            ddlTheatreInsert.DataBind();
            ddlTheatreInsert.Items.Insert(0, new ListItem("-- Select Theatre --", ""));

            // Bind Location dropdown
            DataTable dtLocation = DbHelper.ExecuteQuery("SELECT LOCATION_ID, CITY_NAME || ', ' || STATE_NAME AS LOCATION_DISPLAY FROM LOCATION_3 ORDER BY CITY_NAME");
            ddlLocationInsert.DataSource = dtLocation;
            ddlLocationInsert.DataTextField = "LOCATION_DISPLAY";
            ddlLocationInsert.DataValueField = "LOCATION_ID";
            ddlLocationInsert.DataBind();
            ddlLocationInsert.Items.Insert(0, new ListItem("-- Select Location --", ""));
        }

        private void BindGrid()
        {
            string sql = @"SELECT H.HALL_ID, H.HALL_NAME, H.HALL_NUMBER, H.HALL_CAPACITY,
                           H.THEATRE_ID, T.THEATRE_NAME, H.LOCATION_ID, L.CITY_NAME, L.STATE_NAME
                           FROM HALL_3 H
                           JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID
                           JOIN LOCATION_3 L ON H.LOCATION_ID = L.LOCATION_ID
                           ORDER BY H.HALL_ID";
            DataTable dt = DbHelper.ExecuteQuery(sql);
            gvHalls.DataSource = dt;
            gvHalls.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                string sql = @"INSERT INTO HALL_3 (HALL_ID, THEATRE_ID, LOCATION_ID, HALL_NAME, HALL_NUMBER, HALL_CAPACITY)
                               VALUES (seq_hall_id.NEXTVAL, :theatreid, :locationid, :hallname, :hallnumber, :hallcapacity)";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("theatreid", Convert.ToInt32(ddlTheatreInsert.SelectedValue)),
                    new OracleParameter("locationid", Convert.ToInt32(ddlLocationInsert.SelectedValue)),
                    new OracleParameter("hallname", txtHallName.Text.Trim()),
                    new OracleParameter("hallnumber", Convert.ToInt32(txtHallNumber.Text)),
                    new OracleParameter("hallcapacity", Convert.ToInt32(txtHallCapacity.Text))
                );

                ShowMessage("Hall added successfully!", true);
                ClearForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvHalls_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvHalls.EditIndex = e.NewEditIndex;
            BindGrid();

            // Set dropdown values in edit row
            GridViewRow row = gvHalls.Rows[e.NewEditIndex];
            DropDownList ddlTheatre = (DropDownList)row.FindControl("ddlTheatreEdit");
            DropDownList ddlLocation = (DropDownList)row.FindControl("ddlLocationEdit");

            // Populate theatre dropdown
            DataTable dtTheatre = DbHelper.ExecuteQuery("SELECT THEATRE_ID, THEATRE_NAME FROM THEATRE_3 ORDER BY THEATRE_NAME");
            ddlTheatre.DataSource = dtTheatre;
            ddlTheatre.DataTextField = "THEATRE_NAME";
            ddlTheatre.DataValueField = "THEATRE_ID";
            ddlTheatre.DataBind();
            ddlTheatre.SelectedValue = gvHalls.DataKeys[e.NewEditIndex]["HALL_ID"].ToString();

            // Get the theatre_id from databind
            DataTable dtHall = DbHelper.ExecuteQuery("SELECT THEATRE_ID, LOCATION_ID FROM HALL_3 WHERE HALL_ID = :id",
                new OracleParameter("id", Convert.ToInt32(gvHalls.DataKeys[e.NewEditIndex].Value)));
            if (dtHall.Rows.Count > 0)
            {
                ddlTheatre.SelectedValue = dtHall.Rows[0]["THEATRE_ID"].ToString();
            }

            // Populate location dropdown
            DataTable dtLocation = DbHelper.ExecuteQuery("SELECT LOCATION_ID, CITY_NAME || ', ' || STATE_NAME AS LOCATION_DISPLAY FROM LOCATION_3 ORDER BY CITY_NAME");
            ddlLocation.DataSource = dtLocation;
            ddlLocation.DataTextField = "LOCATION_DISPLAY";
            ddlLocation.DataValueField = "LOCATION_ID";
            ddlLocation.DataBind();
            if (dtHall.Rows.Count > 0)
            {
                ddlLocation.SelectedValue = dtHall.Rows[0]["LOCATION_ID"].ToString();
            }
        }

        protected void gvHalls_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvHalls.EditIndex = -1;
            BindGrid();
        }

        protected void gvHalls_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvHalls.Rows[e.RowIndex];
                int id = Convert.ToInt32(gvHalls.DataKeys[e.RowIndex].Value);
                DropDownList ddlTheatre = (DropDownList)row.FindControl("ddlTheatreEdit");
                DropDownList ddlLocation = (DropDownList)row.FindControl("ddlLocationEdit");
                string hallName = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
                string hallNumber = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();
                string hallCapacity = ((TextBox)row.Cells[5].Controls[0]).Text.Trim();

                string sql = @"UPDATE HALL_3 SET THEATRE_ID = :theatreid, LOCATION_ID = :locationid, 
                               HALL_NAME = :hallname, HALL_NUMBER = :hallnumber, HALL_CAPACITY = :hallcapacity 
                               WHERE HALL_ID = :id";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("theatreid", Convert.ToInt32(ddlTheatre.SelectedValue)),
                    new OracleParameter("locationid", Convert.ToInt32(ddlLocation.SelectedValue)),
                    new OracleParameter("hallname", hallName),
                    new OracleParameter("hallnumber", Convert.ToInt32(hallNumber)),
                    new OracleParameter("hallcapacity", Convert.ToInt32(hallCapacity)),
                    new OracleParameter("id", id)
                );

                gvHalls.EditIndex = -1;
                ShowMessage("Hall updated successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvHalls_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvHalls.DataKeys[e.RowIndex].Value);
                DbHelper.ExecuteNonQuery("DELETE FROM HALL_3 WHERE HALL_ID = :id",
                    new OracleParameter("id", id));
                ShowMessage("Hall deleted successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvHalls_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvHalls.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            ddlTheatreInsert.SelectedIndex = 0;
            ddlLocationInsert.SelectedIndex = 0;
            txtHallName.Text = "";
            txtHallNumber.Text = "";
            txtHallCapacity.Text = "";
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = isSuccess ? "msg-success" : "msg-error";
            lblMessage.Visible = true;
        }
    }
}
