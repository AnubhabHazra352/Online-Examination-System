using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineExaminationSystem.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCandidates();
                LoadSubjects();
                HideAllPanels();
            }
        }

        private void HideAllPanels()
        {
            panelCandidate.Visible = false;
            panelSubject.Visible = false;
            panelStudent.Visible = false;
            panelQuestion.Visible = false;
        }

        protected void btnShowCandidate_Click(object sender, EventArgs e)
        {
            HideAllPanels();
            panelCandidate.Visible = true;
        }

        protected void btnShowSubject_Click(object sender, EventArgs e)
        {
            HideAllPanels();
            panelSubject.Visible = true;
        }

        protected void btnShowStudent_Click(object sender, EventArgs e)
        {
            HideAllPanels();
            panelStudent.Visible = true;
        }

        protected void btnShowQuestion_Click(object sender, EventArgs e)
        {
            HideAllPanels();
            panelQuestion.Visible = true;
            LoadCandidates();
            LoadSubjects();
        }

        private void LoadCandidates()
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT CandidateId, CandidateName FROM Candidates", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            ddlCandidate.DataSource = dt;
            ddlCandidate.DataTextField = "CandidateName";
            ddlCandidate.DataValueField = "CandidateId";
            ddlCandidate.DataBind();
        }

        private void LoadSubjects()
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT SubjectId, SubjectName FROM Subjects", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            ddlSubject.DataSource = dt;
            ddlSubject.DataTextField = "SubjectName";
            ddlSubject.DataValueField = "SubjectId";
            ddlSubject.DataBind();
        }

        protected void btnAddCandidate_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Candidates (CandidateName) VALUES (@name)", con);
            cmd.Parameters.AddWithValue("@name", txtCandidate.Text);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            lblCandidateMsg.Text = "Candidate Added Successfully!";
            txtCandidate.Text = "";
            LoadCandidates();
        }

        protected void btnAddSubject_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Subjects (SubjectName) VALUES (@name)", con);
            cmd.Parameters.AddWithValue("@name", txtSubject.Text);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            lblSubjectMsg.Text = "Subject Added Successfully!";
            txtSubject.Text = "";
            LoadSubjects();
        }

        protected void btnAddStudent_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Students (StudentName, Email, Password) VALUES (@name, @email, @pass)", con);
            cmd.Parameters.AddWithValue("@name", txtStudent.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@pass", txtPassword.Text);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            lblStudentMsg.Text = "Student Added Successfully!";
            txtStudent.Text = txtEmail.Text = txtPassword.Text = "";
        }

        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Questions
                (CandidateId, SubjectId, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer)
                VALUES (@cid, @sid, @q, @a, @b, @c, @d, @ca)", con);

            cmd.Parameters.AddWithValue("@cid", ddlCandidate.SelectedValue);
            cmd.Parameters.AddWithValue("@sid", ddlSubject.SelectedValue);
            cmd.Parameters.AddWithValue("@q", txtQuestion.Text);
            cmd.Parameters.AddWithValue("@a", txtA.Text);
            cmd.Parameters.AddWithValue("@b", txtB.Text);
            cmd.Parameters.AddWithValue("@c", txtC.Text);
            cmd.Parameters.AddWithValue("@d", txtD.Text);
            cmd.Parameters.AddWithValue("@ca", ddlCorrect.SelectedValue);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            lblQuestionMsg.Text = "Question Added Successfully!";
            txtQuestion.Text = txtA.Text = txtB.Text = txtC.Text = txtD.Text = "";
            ddlCorrect.SelectedIndex = 0;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // clear session and logout
            Session.Clear();
            Session.Abandon();

            // optional: clear session cookie
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                var cookie = new System.Web.HttpCookie("ASP.NET_SessionId");
                cookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(cookie);
            }

            Response.Redirect("~/index.aspx");  // or Index.aspx
        }
    }
}
