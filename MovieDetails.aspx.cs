using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class MovieDetails : Page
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
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM MOVIE_3 ORDER BY MOVIE_ID");
            gvMovies.DataSource = dt;
            gvMovies.DataBind();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                string sql = @"INSERT INTO MOVIE_3 (MOVIE_ID, MOVIE_TITLE, MOVIE_DURATION, LANGUAGE_NAME, GENRE_NAME, RELEASE_DATE)
                               VALUES (seq_movie_id.NEXTVAL, :title, :duration, :lang, :genre, :reldate)";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("title", txtTitle.Text.Trim()),
                    new OracleParameter("duration", string.IsNullOrEmpty(txtDuration.Text) ? (object)DBNull.Value : Convert.ToInt32(txtDuration.Text)),
                    new OracleParameter("lang", txtLanguage.Text.Trim()),
                    new OracleParameter("genre", txtGenre.Text.Trim()),
                    new OracleParameter("reldate", string.IsNullOrEmpty(txtReleaseDate.Text) ? (object)DBNull.Value : DateTime.Parse(txtReleaseDate.Text))
                );

                ShowMessage("Movie added successfully!", true);
                ClearForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvMovies_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvMovies.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvMovies_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvMovies.EditIndex = -1;
            BindGrid();
        }

        protected void gvMovies_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvMovies.Rows[e.RowIndex];
                int id = Convert.ToInt32(gvMovies.DataKeys[e.RowIndex].Value);
                string title = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
                string duration = ((TextBox)row.Cells[2].Controls[0]).Text.Trim();
                string language = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
                string genre = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();

                string sql = @"UPDATE MOVIE_3 SET MOVIE_TITLE = :title, MOVIE_DURATION = :duration, 
                               LANGUAGE_NAME = :lang, GENRE_NAME = :genre WHERE MOVIE_ID = :id";
                DbHelper.ExecuteNonQuery(sql,
                    new OracleParameter("title", title),
                    new OracleParameter("duration", string.IsNullOrEmpty(duration) ? (object)DBNull.Value : Convert.ToInt32(duration)),
                    new OracleParameter("lang", language),
                    new OracleParameter("genre", genre),
                    new OracleParameter("id", id)
                );

                gvMovies.EditIndex = -1;
                ShowMessage("Movie updated successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvMovies_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvMovies.DataKeys[e.RowIndex].Value);
                DbHelper.ExecuteNonQuery("DELETE FROM MOVIE_3 WHERE MOVIE_ID = :id",
                    new OracleParameter("id", id));
                ShowMessage("Movie deleted successfully!", true);
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void gvMovies_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMovies.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDuration.Text = "";
            txtLanguage.Text = "";
            txtGenre.Text = "";
            txtReleaseDate.Text = "";
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = isSuccess ? "msg-success" : "msg-error";
            lblMessage.Visible = true;
        }
    }
}
