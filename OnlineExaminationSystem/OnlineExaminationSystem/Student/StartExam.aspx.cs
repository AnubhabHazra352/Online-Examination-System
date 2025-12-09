using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;

namespace OnlineExaminationSystem.Student
{
    public partial class StartExam : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Student")
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
            {
                LoadCandidates();
                LoadSubjects();
            }
        }

        private void LoadCandidates()
        {
            SqlCommand cmd = new SqlCommand("SELECT CandidateId, CandidateName FROM Candidates", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            ddlCandidate.DataSource = dr;
            ddlCandidate.DataTextField = "CandidateName";
            ddlCandidate.DataValueField = "CandidateId";
            ddlCandidate.DataBind();
            con.Close();

            ddlCandidate.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Select Candidate--", "0"));
        }

        private void LoadSubjects()
        {
            SqlCommand cmd = new SqlCommand("SELECT SubjectId, SubjectName FROM Subjects", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            ddlSubject.DataSource = dr;
            ddlSubject.DataTextField = "SubjectName";
            ddlSubject.DataValueField = "SubjectId";
            ddlSubject.DataBind();
            con.Close();

            ddlSubject.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Select Subject--", "0"));
        }

        protected void btnStart_Click(object sender, EventArgs e)
        {
            if (ddlCandidate.SelectedValue == "0" || ddlSubject.SelectedValue == "0")
            {
                lblMsg.Text = "Please select both Candidate and Subject!";
                return;
            }

            int candidateId = Convert.ToInt32(ddlCandidate.SelectedValue);
            int subjectId = Convert.ToInt32(ddlSubject.SelectedValue);

            List<int> qids = new List<int>();

            SqlCommand cmd = new SqlCommand(
                "SELECT QuestionId FROM Questions WHERE CandidateId=@cid AND SubjectId=@sid", con);
            cmd.Parameters.AddWithValue("@cid", candidateId);
            cmd.Parameters.AddWithValue("@sid", subjectId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                qids.Add(Convert.ToInt32(dr["QuestionId"]));
            }
            con.Close();

            if (qids.Count == 0)
            {
                lblMsg.Text = "No questions found for the selected Candidate and Subject.";
                return;
            }

            // Save selections in session
            Session["CandidateId"] = candidateId;
            Session["SubjectId"] = subjectId;
            Session["qids"] = qids;
            Session["index"] = 0;
            Session["score"] = 0;

            Response.Redirect("Exam.aspx");
        }
    }
}
