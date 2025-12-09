using System;
using System.Data.SqlClient;
using System.Configuration;

namespace OnlineExaminationSystem
{
    public partial class Register : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtUser.Text == "" || txtPass.Text == "")
                {
                    lblMsg.Text = "All fields are required!";
                    return;
                }

                // Check if username exists
                string checkUser = "SELECT COUNT(*) FROM Users WHERE Username=@u";
                SqlCommand checkCmd = new SqlCommand(checkUser, con);
                checkCmd.Parameters.AddWithValue("@u", txtUser.Text);

                con.Open();
                int userExists = (int)checkCmd.ExecuteScalar();
                con.Close();

                if (userExists > 0)
                {
                    lblMsg.Text = "Username already exists!";
                    return;
                }

                // Insert default role = Student
                string insertQuery =
                    "INSERT INTO Users (Username, Password, Role) VALUES (@u, @p, 'Student')";

                SqlCommand cmd = new SqlCommand(insertQuery, con);
                cmd.Parameters.AddWithValue("@u", txtUser.Text);
                cmd.Parameters.AddWithValue("@p", txtPass.Text);

                con.Open();
                cmd.ExecuteNonQuery();

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "Registration successful!";

                txtUser.Text = "";
                txtPass.Text = "";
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
