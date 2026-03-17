using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class MovieOccupancyPerformer : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMovieDropDown();
            }
        }

        private void BindMovieDropDown()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE_3 ORDER BY MOVIE_TITLE");
            ddlMovie.DataSource = dt;
            ddlMovie.DataTextField = "MOVIE_TITLE";
            ddlMovie.DataValueField = "MOVIE_ID";
            ddlMovie.DataBind();
            ddlMovie.Items.Insert(0, new ListItem("-- Select a Movie --", ""));
        }

        protected void ddlMovie_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlMovie.SelectedValue))
            {
                pnlResults.Visible = false;
                return;
            }

            int movieId = Convert.ToInt32(ddlMovie.SelectedValue);
            LoadMovieInfo(movieId);
            LoadOccupancyData(movieId);
            pnlResults.Visible = true;
        }

        private void LoadMovieInfo(int movieId)
        {
            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT MOVIE_TITLE, GENRE_NAME, LANGUAGE_NAME, MOVIE_DURATION FROM MOVIE_3 WHERE MOVIE_ID = :id",
                new OracleParameter("id", movieId));

            if (dt.Rows.Count > 0)
            {
                lblMovieTitle.Text = dt.Rows[0]["MOVIE_TITLE"].ToString();
                lblGenre.Text = dt.Rows[0]["GENRE_NAME"].ToString();
                lblLanguage.Text = dt.Rows[0]["LANGUAGE_NAME"].ToString();
                lblDuration.Text = dt.Rows[0]["MOVIE_DURATION"].ToString() + " minutes";
            }
        }

        private void LoadOccupancyData(int movieId)
        {
            /* 
             * SQL Query: Calculate seat occupancy percentage for each theater/city hall
             * Occupancy = (Count of PAID tickets / Hall Capacity) x 100
             * Only PAID tickets are counted (excludes BOOKED and CANCELLED)
             * Results ordered by occupancy descending, limited to top 3
             */
            string sql = @"
                SELECT * FROM (
                    SELECT T.THEATRE_NAME, L.CITY_NAME, H.HALL_NAME, H.HALL_CAPACITY,
                           COUNT(TK.TICKET_ID) AS PAID_TICKETS,
                           ROUND((COUNT(TK.TICKET_ID) / H.HALL_CAPACITY) * 100, 2) AS OCCUPANCY_PERCENT
                    FROM SHOW_3 S
                    JOIN HALL_3 H ON S.HALL_ID = H.HALL_ID
                    JOIN THEATRE_3 T ON H.THEATRE_ID = T.THEATRE_ID
                    JOIN LOCATION_3 L ON H.LOCATION_ID = L.LOCATION_ID
                    LEFT JOIN TICKET_3 TK ON S.SHOW_ID = TK.SHOW_ID AND TK.PAYMENT_STATUS = 'PAID'
                    WHERE S.MOVIE_ID = :movieId
                    GROUP BY T.THEATRE_NAME, L.CITY_NAME, H.HALL_NAME, H.HALL_CAPACITY
                    ORDER BY OCCUPANCY_PERCENT DESC
                ) WHERE ROWNUM <= 3";

            DataTable dt = DbHelper.ExecuteQuery(sql, new OracleParameter("movieId", movieId));
            gvOccupancy.DataSource = dt;
            gvOccupancy.DataBind();
        }

        protected void gvOccupancy_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // You can add additional row-level formatting here if needed
        }
    }
}
