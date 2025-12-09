using System;
using System.Data.SqlClient;
using System.Configuration;

namespace OnlineExaminationSystem.Student
{
    public partial class Result : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            int score = (int)Session["score"];
            int userId = Convert.ToInt32(Session["UserId"]);

            lblScore.Text = "Your Score: " + score;

            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Results (UserId, Score) VALUES (@u, @s)", con);

            cmd.Parameters.AddWithValue("@u", userId);
            cmd.Parameters.AddWithValue("@s", score);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }
    }
}
