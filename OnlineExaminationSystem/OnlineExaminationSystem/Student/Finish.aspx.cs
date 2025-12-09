using System;

namespace OnlineExaminationSystem.Student
{
    public partial class Finish : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblMsg.Text = "Your exam is completed. Click below to view result.";
        }

        protected void btnResult_Click(object sender, EventArgs e)
        {
            Response.Redirect("Result.aspx");
        }
    }
}
