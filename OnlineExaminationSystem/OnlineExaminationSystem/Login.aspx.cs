using System;
using System.Data.SqlClient;
using System.Configuration;

namespace OnlineExaminationSystem
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string query = "SELECT * FROM Users WHERE Username=@u AND Password=@p";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", txtUser.Text);
                cmd.Parameters.AddWithValue("@p", txtPass.Text);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["UserId"] = dr["UserId"].ToString();
                    Session["Role"] = dr["Role"].ToString();

                    if (dr["Role"].ToString() == "Admin")
                        Response.Redirect("~/Admin/AdminDashboard.aspx");
                    else
                        Response.Redirect("~/Student/StartExam.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid username or password!";
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
            finally
            {
                con.Close();
            }
        }

    }
}
