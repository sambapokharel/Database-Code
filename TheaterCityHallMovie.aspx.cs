using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class TheaterCityHallMovie : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindTheatreDropDown();
            }
        }

        private void BindTheatreDropDown()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT THEATRE_ID, THEATRE_NAME FROM THEATRE_3 ORDER BY THEATRE_NAME");
            ddlTheatre.DataSource = dt;
            ddlTheatre.DataTextField = "THEATRE_NAME";
            ddlTheatre.DataValueField = "THEATRE_ID";
            ddlTheatre.DataBind();
            ddlTheatre.Items.Insert(0, new ListItem("-- Select a Theater --", ""));
        }

        protected void ddlTheatre_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlTheatre.SelectedValue))
            {
                pnlResults.Visible = false;
                return;
            }

            int theatreId = Convert.ToInt32(ddlTheatre.SelectedValue);
            LoadTheatreInfo(theatreId);
            LoadMovieShowtimes(theatreId);
            pnlResults.Visible = true;
        }

        private void LoadTheatreInfo(int theatreId)
        {
            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT THEATRE_NAME, THEATRE_PHONE FROM THEATRE_3 WHERE THEATRE_ID = :id",
                new OracleParameter("id", theatreId));

            if (dt.Rows.Count > 0)
            {
                lblTheatreName.Text = dt.Rows[0]["THEATRE_NAME"].ToString();
                lblTheatrePhone.Text = dt.Rows[0]["THEATRE_PHONE"].ToString();
            }

            // Total halls count
            object hallCount = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM HALL_3 WHERE THEATRE_ID = :id",
                new OracleParameter("id", theatreId));
            lblTotalHalls.Text = hallCount.ToString();
        }

        private void LoadMovieShowtimes(int theatreId)
        {
            // SQL Query: Get all movies and showtimes for the selected theater
            string sql = @"
                SELECT M.MOVIE_TITLE, M.GENRE_NAME, M.LANGUAGE_NAME, M.MOVIE_DURATION,
                       H.HALL_NAME, S.SHOW_DATE, TS.TIME_LABEL, TS.START_TIME, TS.END_TIME,
                       S.TICKET_PRICE, S.HOLIDAY_FLAG
                FROM SHOW_3 S
                JOIN MOVIE_3 M ON S.MOVIE_ID = M.MOVIE_ID
                JOIN HALL_3 H ON S.HALL_ID = H.HALL_ID
                JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID
                JOIN TIME_SLOT_3 TS ON S.TIME_SLOT_ID = TS.TIME_SLOT_ID
                WHERE T.THEATRE_ID = :theatreId
                ORDER BY S.SHOW_DATE DESC, TS.START_TIME";

            DataTable dt = DbHelper.ExecuteQuery(sql, new OracleParameter("theatreId", theatreId));
            gvMovieShowtimes.DataSource = dt;
            gvMovieShowtimes.DataBind();
        }

        protected void gvMovieShowtimes_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMovieShowtimes.PageIndex = e.NewPageIndex;
            if (!string.IsNullOrEmpty(ddlTheatre.SelectedValue))
            {
                LoadMovieShowtimes(Convert.ToInt32(ddlTheatre.SelectedValue));
            }
        }
    }
}
