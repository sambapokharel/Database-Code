using System;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                // Total Movies
                object movieCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM MOVIE_3");
                lblTotalMovies.Text = movieCount != null ? movieCount.ToString() : "0";

                // Total Customers
                object customerCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM CUSTOMER_3");
                lblTotalCustomers.Text = customerCount != null ? customerCount.ToString() : "0";

                // Total Tickets
                object ticketCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM TICKET_3");
                lblTotalTickets.Text = ticketCount != null ? ticketCount.ToString() : "0";

                // Total Theatres
                object theatreCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM THEATRE_3");
                lblTotalTheatres.Text = theatreCount != null ? theatreCount.ToString() : "0";
            }
            catch (Exception)
            {
                // If database is not connected yet, show default zeros
                lblTotalMovies.Text = "0";
                lblTotalCustomers.Text = "0";
                lblTotalTickets.Text = "0";
                lblTotalTheatres.Text = "0";
            }
        }
    }
}
