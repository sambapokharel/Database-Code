using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class ShowtimesDetails : Page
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
            // Movies
            DataTable dtMovies = DbHelper.ExecuteQuery("SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE_3 ORDER BY MOVIE_TITLE");
            ddlMovieInsert.DataSource = dtMovies;
            ddlMovieInsert.DataTextField = "MOVIE_TITLE";
            ddlMovieInsert.DataValueField = "MOVIE_ID";
            ddlMovieInsert.DataBind();
            ddlMovieInsert.Items.Insert(0, new ListItem("-- Select Movie --", ""));

            // Halls (with theatre name)
            DataTable dtHalls = DbHelper.ExecuteQuery(
                @"SELECT H.HALL_ID, H.HALL_NAME || ' - ' || T.THEATRE_NAME AS HALL_DISPLAY 
                  FROM HALL_3 H JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID ORDER BY T.THEATRE_NAME, H.HALL_NAME");
            ddlHallInsert.DataSource = dtHalls;
            ddlHallInsert.DataTextField = "HALL_DISPLAY";
            ddlHallInsert.DataValueField = "HALL_ID";
            ddlHallInsert.DataBind();
            ddlHallInsert.Items.Insert(0, new ListItem("-- Select Hall --", ""));

            // Time Slots
            DataTable dtSlots = DbHelper.ExecuteQuery("SELECT TIME_SLOT_ID, TIME_LABEL || ' (' || START_TIME || ' - ' || END_TIME || ')' AS SLOT_DISPLAY FROM TIME_SLOT_3 ORDER BY TIME_SLOT_ID");
            ddlTimeSlotInsert.DataSource = dtSlots;
            ddlTimeSlotInsert.DataTextField = "SLOT_DISPLAY";
            ddlTimeSlotInsert.DataValueField = "TIME_SLOT_ID";
            ddlTimeSlotInsert.DataBind();
            ddlTimeSlotInsert.Items.Insert(0, new ListItem("-- Select Time Slot --", ""));
        }

        private void BindGrid()
        {
            string sql = @"SELECT S.SHOW_ID, S.MOVIE_ID, M.MOVIE_TITLE, S.HALL_ID, H.HALL_NAME, T.THEATRE_NAME,
                           S.TIME_SLOT_ID, TS.TIME_LABEL, TS.START_TIME, TS.END_TIME,
                           S.SHOW_DATE, S.TICKET_PRICE, S.HOLIDAY_FLAG
                           FROM SHOW_3 S
                           JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID
                           JOIN HALL_3 H ON S.HALL_ID = H.HALL_ID
                           JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID
                           JOIN TIME_SLOT_3 TS ON S.TIME_SLOT_ID = TS.TIME_SLOT_ID
                           ORDER BY S.SHOW_DATE DESC, S.SHOW_ID";
            DataTable dt = DbHelper.ExecuteQuery(sql);
            gvShows.DataSource = dt;
            gvShows.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                string sql = @"INSERT INTO SHOW_3 (SHOW_ID, MOVIE_ID, HALL_ID, TIME_SLOT_ID, SHOW_DATE, TICKET_PRICE, HOLIDAY_FLAG)
                               VALUES (seq_show_id.NEXTVAL, :movieid, :hallid, :timeslotid, :showdate, :ticketprice, :holidayflag)";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("movieid", Convert.ToInt32(ddlMovieInsert.SelectedValue)),
                    new OracleParameter("hallid", Convert.ToInt32(ddlHallInsert.SelectedValue)),
                    new OracleParameter("timeslotid", Convert.ToInt32(ddlTimeSlotInsert.SelectedValue)),
                    new OracleParameter("showdate", DateTime.Parse(txtShowDate.Text)),
                    new OracleParameter("ticketprice", Convert.ToDecimal(txtTicketPrice.Text)),
                    new OracleParameter("holidayflag", ddlHolidayInsert.SelectedValue)
                );

                ShowMessage("Showtime added successfully!", true);
                ClearForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvShows_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvShows.EditIndex = e.NewEditIndex;
            BindGrid();

            GridViewRow row = gvShows.Rows[e.NewEditIndex];
            int showId = Convert.ToInt32(gvShows.DataKeys[e.NewEditIndex].Value);

            // Get current show data
            DataTable dtShow = DbHelper.ExecuteQuery("SELECT MOVIE_ID, HALL_ID, TIME_SLOT_ID FROM SHOW_3 WHERE SHOW_ID = :id",
                new OracleParameter("id", showId));

            if (dtShow.Rows.Count > 0)
            {
                // Movie dropdown
                DropDownList ddlMovie = (DropDownList)row.FindControl("ddlMovieEdit");
                DataTable dtMovies = DbHelper.ExecuteQuery("SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE_3 ORDER BY MOVIE_TITLE");
                ddlMovie.DataSource = dtMovies;
                ddlMovie.DataTextField = "MOVIE_TITLE";
                ddlMovie.DataValueField = "MOVIE_ID";
                ddlMovie.DataBind();
                ddlMovie.SelectedValue = dtShow.Rows[0]["MOVIE_ID"].ToString();

                // Hall dropdown
                DropDownList ddlHall = (DropDownList)row.FindControl("ddlHallEdit");
                DataTable dtHalls = DbHelper.ExecuteQuery(
                    @"SELECT H.HALL_ID, H.HALL_NAME || ' - ' || T.THEATRE_NAME AS HALL_DISPLAY 
                      FROM HALL_3 H JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID ORDER BY T.THEATRE_NAME");
                ddlHall.DataSource = dtHalls;
                ddlHall.DataTextField = "HALL_DISPLAY";
                ddlHall.DataValueField = "HALL_ID";
                ddlHall.DataBind();
                ddlHall.SelectedValue = dtShow.Rows[0]["HALL_ID"].ToString();

                // Time slot dropdown
                DropDownList ddlSlot = (DropDownList)row.FindControl("ddlTimeSlotEdit");
                DataTable dtSlots = DbHelper.ExecuteQuery("SELECT TIME_SLOT_ID, TIME_LABEL || ' (' || START_TIME || ' - ' || END_TIME || ')' AS SLOT_DISPLAY FROM TIME_SLOT_3 ORDER BY TIME_SLOT_ID");
                ddlSlot.DataSource = dtSlots;
                ddlSlot.DataTextField = "SLOT_DISPLAY";
                ddlSlot.DataValueField = "TIME_SLOT_ID";
                ddlSlot.DataBind();
                ddlSlot.SelectedValue = dtShow.Rows[0]["TIME_SLOT_ID"].ToString();
            }
        }

        protected void gvShows_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvShows.EditIndex = -1;
            BindGrid();
        }

        protected void gvShows_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvShows.Rows[e.RowIndex];
                int id = Convert.ToInt32(gvShows.DataKeys[e.RowIndex].Value);

                DropDownList ddlMovie = (DropDownList)row.FindControl("ddlMovieEdit");
                DropDownList ddlHall = (DropDownList)row.FindControl("ddlHallEdit");
                DropDownList ddlSlot = (DropDownList)row.FindControl("ddlTimeSlotEdit");
                string showDate = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();
                string price = ((TextBox)row.Cells[5].Controls[0]).Text.Trim();
                string holiday = ((TextBox)row.Cells[6].Controls[0]).Text.Trim();

                string sql = @"UPDATE SHOW_3 SET MOVIE_ID = :movieid, HALL_ID = :hallid, TIME_SLOT_ID = :timeslotid,
                               SHOW_DATE = :showdate, TICKET_PRICE = :price, HOLIDAY_FLAG = :holiday 
                               WHERE SHOW_ID = :id";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("movieid", Convert.ToInt32(ddlMovie.SelectedValue)),
                    new OracleParameter("hallid", Convert.ToInt32(ddlHall.SelectedValue)),
                    new OracleParameter("timeslotid", Convert.ToInt32(ddlSlot.SelectedValue)),
                    new OracleParameter("showdate", DateTime.Parse(showDate)),
                    new OracleParameter("price", Convert.ToDecimal(price)),
                    new OracleParameter("holiday", holiday),
                    new OracleParameter("id", id)
                );

                gvShows.EditIndex = -1;
                ShowMessage("Showtime updated successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvShows_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvShows.DataKeys[e.RowIndex].Value);
                DbHelper.ExecuteNonQuery("DELETE FROM SHOW_3 WHERE SHOW_ID = :id",
                    new OracleParameter("id", id));
                ShowMessage("Showtime deleted successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvShows_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvShows.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            ddlMovieInsert.SelectedIndex = 0;
            ddlHallInsert.SelectedIndex = 0;
            ddlTimeSlotInsert.SelectedIndex = 0;
            txtShowDate.Text = "";
            txtTicketPrice.Text = "";
            ddlHolidayInsert.SelectedIndex = 0;
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = isSuccess ? "msg-success" : "msg-error";
            lblMessage.Visible = true;
        }
    }
}
