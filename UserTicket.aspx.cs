using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class UserTicket : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCustomerDropDown();
            }
        }

        private void BindCustomerDropDown()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT CUSTOMER_ID, CUSTOMER_NAME FROM CUSTOMER_3 ORDER BY CUSTOMER_NAME");
            ddlCustomer.DataSource = dt;
            ddlCustomer.DataTextField = "CUSTOMER_NAME";
            ddlCustomer.DataValueField = "CUSTOMER_ID";
            ddlCustomer.DataBind();
            ddlCustomer.Items.Insert(0, new ListItem("-- Select a Customer --", ""));
        }

        protected void ddlCustomer_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlCustomer.SelectedValue))
            {
                pnlUserInfo.Visible = false;
                return;
            }

            int customerId = Convert.ToInt32(ddlCustomer.SelectedValue);
            LoadCustomerInfo(customerId);
            LoadTicketHistory(customerId);
            pnlUserInfo.Visible = true;
        }

        private void LoadCustomerInfo(int customerId)
        {
            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT * FROM CUSTOMER_3 WHERE CUSTOMER_ID = :id",
                new OracleParameter("id", customerId));

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                lblCustId.Text = row["CUSTOMER_ID"].ToString();
                lblCustName.Text = row["CUSTOMER_NAME"].ToString();
                lblCustEmail.Text = row["CUSTOMER_EMAIL"].ToString();
                lblCustPhone.Text = row["CUSTOMER_PHONE"].ToString();
                lblCustAddress.Text = row["CUSTOMER_ADDRESS"].ToString();
                lblCustJoinDate.Text = Convert.ToDateTime(row["CUSTOMER_JOIN_DATE"]).ToString("dd-MMM-yyyy");
            }
        }

        private void LoadTicketHistory(int customerId)
        {
            // SQL Query: Get all tickets bought by this customer in the last 6 months
            string sql = @"
                SELECT TK.TICKET_ID, M.MOVIE_TITLE, T.THEATRE_NAME, H.HALL_NAME,
                       S.SHOW_DATE, TS.TIME_LABEL, TK.SEAT_ROW, TK.SEAT_NUMBER,
                       S.TICKET_PRICE, TK.BOOKING_DATE, TK.PAYMENT_STATUS
                FROM TICKET_3 TK
                JOIN SHOW_3 S ON TK.SHOW_ID = S.SHOW_ID
                JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID
                JOIN HALL_3 H ON S.HALL_ID = H.HALL_ID
                JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID
                JOIN TIME_SLOT_3 TS ON S.TIME_SLOT_ID = TS.TIME_SLOT_ID
                WHERE TK.CUSTOMER_ID = :customerId
                AND TK.BOOKING_DATE >= ADD_MONTHS(SYSDATE, -6)
                ORDER BY TK.BOOKING_DATE DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql, new OracleParameter("customerId", customerId));
            gvTickets.DataSource = dt;
            gvTickets.DataBind();
        }

        protected void gvTickets_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTickets.PageIndex = e.NewPageIndex;
            if (!string.IsNullOrEmpty(ddlCustomer.SelectedValue))
            {
                LoadTicketHistory(Convert.ToInt32(ddlCustomer.SelectedValue));
            }
        }
    }
}
