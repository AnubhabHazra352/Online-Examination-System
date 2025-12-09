<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="OnlineExaminationSystem.Admin.AdminDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; background:#f5f5f5; margin:0; padding:0; }
        .wrapper { display: flex; height:100vh; }
        
        /* LEFT SIDE PANEL */
        .sidebar {
            width: 250px;
            background: #003366;
            padding-top: 20px;
            color: #fff;
        }
        .sidebar a {
            display:block;
            padding:15px;
            color: #fff;
            text-decoration:none;
            cursor:pointer;
            transition:0.3s;
        }
        .sidebar a:hover {
            background:#0055aa;
        }

        /* RIGHT CONTENT AREA */
        .content {
            flex:1;
            padding:30px;
            background:white;
            overflow-y:auto;
        }

        h2 { color:#003366; margin-bottom:20px; }
        .form-group { margin-bottom:15px; }
        .form-group label { font-weight:bold; display:block; }
        .form-group input, .form-group select, .form-group textarea {
            width:100%; padding:10px; border:1px solid #ccc; border-radius:5px;
        }
        .btn { padding:10px 20px; background:#0066cc; color:white; border:none; border-radius:5px; }
        .msg { font-weight:bold; margin-top:10px; }
        .menu {
    display:block;
    padding:15px;
    color:white;
    text-decoration:none;
}
.menu:hover {
    background:#0055aa;
}

    </style>
</head>

<body>
<form id="form1" runat="server">
<div class="wrapper">

    <!-- LEFT MENU -->
<div class="sidebar">

    <asp:LinkButton ID="lnkCandidate" runat="server" CssClass="menu" OnClick="btnShowCandidate_Click">
        Add Candidate
    </asp:LinkButton>

    <asp:LinkButton ID="lnkSubject" runat="server" CssClass="menu" OnClick="btnShowSubject_Click">
        Add Subject
    </asp:LinkButton>

    <asp:LinkButton ID="lnkStudent" runat="server" CssClass="menu" OnClick="btnShowStudent_Click">
        Add Student
    </asp:LinkButton>

    <asp:LinkButton ID="lnkQuestion" runat="server" CssClass="menu" OnClick="btnShowQuestion_Click">
        Add Question
    </asp:LinkButton>

    <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" />


</div>


    <!-- RIGHT CONTENT -->
    <div class="content">

        <!-- Add Candidate Panel -->
        <asp:Panel ID="panelCandidate" runat="server" Visible="false">
            <h2>Add Candidate</h2>
            <div class="form-group">
                <label>Candidate Name</label>
                <asp:TextBox ID="txtCandidate" runat="server"></asp:TextBox>
            </div>
            <asp:Button ID="btnAddCandidate" runat="server" Text="Add Candidate" CssClass="btn" OnClick="btnAddCandidate_Click"/>
            <asp:Label ID="lblCandidateMsg" runat="server" CssClass="msg" ForeColor="Green"></asp:Label>
        </asp:Panel>

        <!-- Add Subject Panel -->
        <asp:Panel ID="panelSubject" runat="server" Visible="false">
            <h2>Add Subject</h2>
            <div class="form-group">
                <label>Subject Name</label>
                <asp:TextBox ID="txtSubject" runat="server"></asp:TextBox>
            </div>
            <asp:Button ID="btnAddSubject" runat="server" Text="Add Subject" CssClass="btn" OnClick="btnAddSubject_Click"/>
            <asp:Label ID="lblSubjectMsg" runat="server" CssClass="msg" ForeColor="Green"></asp:Label>
        </asp:Panel>

        <!-- Add Student Panel -->
        <asp:Panel ID="panelStudent" runat="server" Visible="false">
            <h2>Add Student</h2>
            <div class="form-group"><label>Student Name</label><asp:TextBox ID="txtStudent" runat="server"></asp:TextBox></div>
            <div class="form-group"><label>Email</label><asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></div>
            <div class="form-group"><label>Password</label><asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox></div>
            <asp:Button ID="btnAddStudent" runat="server" Text="Add Student" CssClass="btn" OnClick="btnAddStudent_Click"/>
            <asp:Label ID="lblStudentMsg" runat="server" CssClass="msg" ForeColor="Green"></asp:Label>
        </asp:Panel>

        <!-- Add Question Panel -->
        <asp:Panel ID="panelQuestion" runat="server" Visible="false">
            <h2>Add Question</h2>

            <div class="form-group">
                <label>Select Candidate</label>
                <asp:DropDownList ID="ddlCandidate" runat="server"></asp:DropDownList>
            </div>

            <div class="form-group">
                <label>Select Subject</label>
                <asp:DropDownList ID="ddlSubject" runat="server"></asp:DropDownList>
            </div>

            <div class="form-group"><label>Question</label>
                <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox></div>

            <div class="form-group"><label>Option A</label><asp:TextBox ID="txtA" runat="server"></asp:TextBox></div>
            <div class="form-group"><label>Option B</label><asp:TextBox ID="txtB" runat="server"></asp:TextBox></div>
            <div class="form-group"><label>Option C</label><asp:TextBox ID="txtC" runat="server"></asp:TextBox></div>
            <div class="form-group"><label>Option D</label><asp:TextBox ID="txtD" runat="server"></asp:TextBox></div>

            <div class="form-group">
                <label>Correct Answer</label>
                <asp:DropDownList ID="ddlCorrect" runat="server">
                    <asp:ListItem>A</asp:ListItem>
                    <asp:ListItem>B</asp:ListItem>
                    <asp:ListItem>C</asp:ListItem>
                    <asp:ListItem>D</asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnAddQuestion" runat="server" Text="Add Question" CssClass="btn" OnClick="btnAddQuestion_Click"/>
            <asp:Label ID="lblQuestionMsg" runat="server" CssClass="msg" ForeColor="Green"></asp:Label>
        </asp:Panel>

    </div>

</div>
</form>
</body>
</html>
