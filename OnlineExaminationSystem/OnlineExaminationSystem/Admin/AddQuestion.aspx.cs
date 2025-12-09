using System;
using System.Configuration;
using System.Data.SqlClient;

namespace OnlineExaminationSystem.Admin
{
    public partial class AddQuestion : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Login.aspx");
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string query = @"INSERT INTO Questions
                (QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer)
                VALUES (@q, @a, @b, @c, @d, @ca)";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@q", txtQuestion.Text);
            cmd.Parameters.AddWithValue("@a", txtA.Text);
            cmd.Parameters.AddWithValue("@b", txtB.Text);
            cmd.Parameters.AddWithValue("@c", txtC.Text);
            cmd.Parameters.AddWithValue("@d", txtD.Text);
            cmd.Parameters.AddWithValue("@ca", ddlCorrect.SelectedValue);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            lblMsg.Text = "Question Added Successfully!";

            txtQuestion.Text = "";
            txtA.Text = "";
            txtB.Text = "";
            txtC.Text = "";
            txtD.Text = "";
            ddlCorrect.SelectedIndex = 0;
        }
    }
}
