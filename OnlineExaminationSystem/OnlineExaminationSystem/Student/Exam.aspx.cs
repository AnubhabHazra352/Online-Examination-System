using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace OnlineExaminationSystem.Student
{
    public partial class Exam : System.Web.UI.Page
    {
        private string cs = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] == null
                    || Session["CandidateId"] == null
                    || Session["SubjectId"] == null)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadQuestions();
                Session["index"] = 0;
                Session["answers"] = new Dictionary<int, string>();

                BindQuestionNav();
                ShowQuestion(0);
            }
        }

        // LOAD ALL QUESTIONS FOR THIS SUBJECT
        private void LoadQuestions()
        {
            int subjectId = Convert.ToInt32(Session["SubjectId"]);

            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT QuestionId FROM Questions WHERE SubjectId=@sid ORDER BY QuestionId", con))
            {
                cmd.Parameters.AddWithValue("@sid", subjectId);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            List<int> qids = new List<int>();
            foreach (DataRow dr in dt.Rows)
                qids.Add((int)dr["QuestionId"]);

            Session["qids"] = qids;
        }

        // RIGHT PANEL QUESTION NAVIGATION
        private void BindQuestionNav()
        {
            rptQuestions.DataSource = Session["qids"] as List<int>;
            rptQuestions.DataBind();
        }

        // DISPLAY A QUESTION
        private void ShowQuestion(int index)
        {
            List<int> qids = Session["qids"] as List<int>;
            if (index < 0 || index >= qids.Count) return;

            int qid = qids[index];

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM Questions WHERE QuestionId=@qid", con))
            {
                cmd.Parameters.AddWithValue("@qid", qid);
                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblQ.Text = dr["QuestionText"].ToString();
                        rbOptions.Items.Clear();

                        rbOptions.Items.Add(new ListItem(dr["OptionA"].ToString(), "A"));
                        rbOptions.Items.Add(new ListItem(dr["OptionB"].ToString(), "B"));
                        rbOptions.Items.Add(new ListItem(dr["OptionC"].ToString(), "C"));
                        rbOptions.Items.Add(new ListItem(dr["OptionD"].ToString(), "D"));

                        ViewState["CorrectAnswer"] = dr["CorrectAnswer"].ToString();
                    }
                }
            }

            // RESTORE EXISTING ANSWER
            var answers = Session["answers"] as Dictionary<int, string>;
            if (answers.ContainsKey(qid))
            {
                if (rbOptions.Items.FindByValue(answers[qid]) != null)
                {
                    rbOptions.SelectedValue = answers[qid];
                }
                else rbOptions.ClearSelection();
            }
            else rbOptions.ClearSelection();

            Session["index"] = index;
        }

        // SAVE USER'S ANSWER
        private void SaveAnswer()
        {
            List<int> qids = Session["qids"] as List<int>;
            var answers = Session["answers"] as Dictionary<int, string>;

            int index = Convert.ToInt32(Session["index"]);
            int qid = qids[index];

            if (!string.IsNullOrEmpty(rbOptions.SelectedValue))
            {
                answers[qid] = rbOptions.SelectedValue;
            }
            else if (answers.ContainsKey(qid))
            {
                answers.Remove(qid);
            }

            Session["answers"] = answers;
        }

        // BUTTON NEXT
        protected void btnNext_Click(object sender, EventArgs e)
        {
            SaveAnswer();

            int index = Convert.ToInt32(Session["index"]);
            index++;

            List<int> qids = Session["qids"] as List<int>;
            if (index >= qids.Count)
            {
                Response.Redirect("~/Student/Finish.aspx");
                return;
            }

            ShowQuestion(index);
            BindQuestionNav();
        }

        // BUTTON PREVIOUS
        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            SaveAnswer();

            int index = Convert.ToInt32(Session["index"]);
            index = Math.Max(0, index - 1);

            ShowQuestion(index);
            BindQuestionNav();
        }

        // RIGHT PANEL NAV BUTTON CLICK
        protected void QuestionNav_Click(object sender, EventArgs e)
        {
            SaveAnswer();

            Button btn = sender as Button;
            int targetIndex = Convert.ToInt32(btn.CommandArgument);

            ShowQuestion(targetIndex);
            BindQuestionNav();
        }

        // COLOR SELECTED QUESTION IN RIGHT PANEL
        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item ||
                e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Button btn = (Button)e.Item.FindControl("navBtn");

                int qid = (int)e.Item.DataItem;
                btn.CommandArgument = e.Item.ItemIndex.ToString();

                var answers = Session["answers"] as Dictionary<int, string>;

                if (answers.ContainsKey(qid))
                {
                    btn.CssClass = "navBtn answered"; // GREEN BUTTON
                }
                else
                {
                    btn.CssClass = "navBtn";
                }

                btn.ID = "navBtn_" + qid;
            }
        }
    }
}
