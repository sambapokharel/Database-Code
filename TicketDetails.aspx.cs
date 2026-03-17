using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class TicketDetails : Page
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
            // Customers
            DataTable dtCustomers = DbHelper.ExecuteQuery("SELECT CUSTOMER_ID, CUSTOMER_NAME FROM CUSTOMER_3 ORDER BY CUSTOMER_NAME");
            ddlCustomerInsert.DataSource = dtCustomers;
            ddlCustomerInsert.DataTextField = "CUSTOMER_NAME";
            ddlCustomerInsert.DataValueField = "CUSTOMER_ID";
            ddlCustomerInsert.DataBind();
            ddlCustomerInsert.Items.Insert(0, new ListItem("-- Select Customer --", ""));

            // Shows (movie title + date)
            DataTable dtShows = DbHelper.ExecuteQuery(
                @"SELECT S.SHOW_ID, M.MOVIE_TITLE || ' - ' || TO_CHAR(S.SHOW_DATE, 'DD-MON-YYYY') || ' (' || TS.TIME_LABEL || ')' AS SHOW_DISPLAY
                  FROM SHOW_3 S 
                  JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID 
                  JOIN TIME_SLOT_3 TS ON S.TIME_SLOT_ID = TS.TIME_SLOT_ID
                  ORDER BY S.SHOW_DATE DESC");
            ddlShowInsert.DataSource = dtShows;
            ddlShowInsert.DataTextField = "SHOW_DISPLAY";
            ddlShowInsert.DataValueField = "SHOW_ID";
            ddlShowInsert.DataBind();
            ddlShowInsert.Items.Insert(0, new ListItem("-- Select Show --", ""));
        }

        private void BindGrid()
        {
            string sql = @"SELECT TK.TICKET_ID, TK.CUSTOMER_ID, C.CUSTOMER_NAME, TK.SHOW_ID, 
                           M.MOVIE_TITLE, S.SHOW_DATE, TK.SEAT_NUMBER, TK.SEAT_ROW, 
                           TK.BOOKING_DATE, TK.PAYMENT_STATUS
                           FROM TICKET_3 TK
                           JOIN CUSTOMER_3 C ON TK.CUSTOMER_ID = C.CUSTOMER_ID
                           JOIN SHOW_3 S ON TK.SHOW_ID = S.SHOW_ID
                           JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID
                           ORDER BY TK.TICKET_ID DESC";
            DataTable dt = DbHelper.ExecuteQuery(sql);
            gvTickets.DataSource = dt;
            gvTickets.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                string sql = @"INSERT INTO TICKET_3 (TICKET_ID, CUSTOMER_ID, SHOW_ID, SEAT_NUMBER, SEAT_ROW, BOOKING_DATE, PAYMENT_STATUS)
                               VALUES (seq_ticket_id.NEXTVAL, :customerid, :showid, :seatnumber, :seatrow, :bookingdate, :paymentstatus)";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("customerid", Convert.ToInt32(ddlCustomerInsert.SelectedValue)),
                    new OracleParameter("showid", Convert.ToInt32(ddlShowInsert.SelectedValue)),
                    new OracleParameter("seatnumber", Convert.ToInt32(txtSeatNumber.Text)),
                    new OracleParameter("seatrow", txtSeatRow.Text.Trim().ToUpper()),
                    new OracleParameter("bookingdate", string.IsNullOrEmpty(txtBookingDate.Text) ? DateTime.Now : DateTime.Parse(txtBookingDate.Text)),
                    new OracleParameter("paymentstatus", ddlStatusInsert.SelectedValue)
                );

                ShowMessage("Ticket booked successfully!", true);
                ClearForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvTickets_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTickets.EditIndex = e.NewEditIndex;
            BindGrid();

            GridViewRow row = gvTickets.Rows[e.NewEditIndex];
            int ticketId = Convert.ToInt32(gvTickets.DataKeys[e.NewEditIndex].Value);

            DataTable dtTicket = DbHelper.ExecuteQuery("SELECT CUSTOMER_ID, SHOW_ID, PAYMENT_STATUS FROM TICKET_3 WHERE TICKET_ID = :id",
                new OracleParameter("id", ticketId));

            if (dtTicket.Rows.Count > 0)
            {
                // Customer dropdown
                DropDownList ddlCust = (DropDownList)row.FindControl("ddlCustomerEdit");
                DataTable dtCustomers = DbHelper.ExecuteQuery("SELECT CUSTOMER_ID, CUSTOMER_NAME FROM CUSTOMER_3 ORDER BY CUSTOMER_NAME");
                ddlCust.DataSource = dtCustomers;
                ddlCust.DataTextField = "CUSTOMER_NAME";
                ddlCust.DataValueField = "CUSTOMER_ID";
                ddlCust.DataBind();
                ddlCust.SelectedValue = dtTicket.Rows[0]["CUSTOMER_ID"].ToString();

                // Show dropdown
                DropDownList ddlShow = (DropDownList)row.FindControl("ddlShowEdit");
                DataTable dtShows = DbHelper.ExecuteQuery(
                    @"SELECT S.SHOW_ID, M.MOVIE_TITLE || ' - ' || TO_CHAR(S.SHOW_DATE, 'DD-MON-YYYY') AS SHOW_DISPLAY
                      FROM SHOW_3 S JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID ORDER BY S.SHOW_DATE DESC");
                ddlShow.DataSource = dtShows;
                ddlShow.DataTextField = "SHOW_DISPLAY";
                ddlShow.DataValueField = "SHOW_ID";
                ddlShow.DataBind();
                ddlShow.SelectedValue = dtTicket.Rows[0]["SHOW_ID"].ToString();

                // Status dropdown
                DropDownList ddlStatus = (DropDownList)row.FindControl("ddlStatusEdit");
                ddlStatus.SelectedValue = dtTicket.Rows[0]["PAYMENT_STATUS"].ToString();
            }
        }

        protected void gvTickets_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTickets.EditIndex = -1;
            BindGrid();
        }

        protected void gvTickets_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvTickets.Rows[e.RowIndex];
                int id = Convert.ToInt32(gvTickets.DataKeys[e.RowIndex].Value);

                DropDownList ddlCust = (DropDownList)row.FindControl("ddlCustomerEdit");
                DropDownList ddlShow = (DropDownList)row.FindControl("ddlShowEdit");
                string seatNumber = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
                string seatRow = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();
                DropDownList ddlStatus = (DropDownList)row.FindControl("ddlStatusEdit");

                string sql = @"UPDATE TICKET_3 SET CUSTOMER_ID = :customerid, SHOW_ID = :showid, 
                               SEAT_NUMBER = :seatnumber, SEAT_ROW = :seatrow, PAYMENT_STATUS = :status 
                               WHERE TICKET_ID = :id";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("customerid", Convert.ToInt32(ddlCust.SelectedValue)),
                    new OracleParameter("showid", Convert.ToInt32(ddlShow.SelectedValue)),
                    new OracleParameter("seatnumber", Convert.ToInt32(seatNumber)),
                    new OracleParameter("seatrow", seatRow.ToUpper()),
                    new OracleParameter("status", ddlStatus.SelectedValue),
                    new OracleParameter("id", id)
                );

                gvTickets.EditIndex = -1;
                ShowMessage("Ticket updated successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvTickets_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvTickets.DataKeys[e.RowIndex].Value);
                DbHelper.ExecuteNonQuery("DELETE FROM TICKET_3 WHERE TICKET_ID = :id",
                    new OracleParameter("id", id));
                ShowMessage("Ticket deleted successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvTickets_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTickets.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            ddlCustomerInsert.SelectedIndex = 0;
            ddlShowInsert.SelectedIndex = 0;
            txtSeatNumber.Text = "";
            txtSeatRow.Text = "";
            txtBookingDate.Text = "";
            ddlStatusInsert.SelectedIndex = 0;
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = isSuccess ? "msg-success" : "msg-error";
            lblMessage.Visible = true;
        }
    }
}
