<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartExam.aspx.cs" Inherits="OnlineExaminationSystem.Student.StartExam" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Start Exam</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        .exam-container {
            width: 500px;
            margin: 100px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            color: #333;
        }

        input, select, button {
            width: 80%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        button {
            background: #0066cc;
            color: #fff;
            border: none;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #004d99;
        }

        .msg {
            color: red;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="exam-container">
            <h2>Welcome to the Examination</h2>

           

            <asp:DropDownList ID="ddlCandidate" runat="server"></asp:DropDownList><br />
            <asp:DropDownList ID="ddlSubject" runat="server"></asp:DropDownList><br />

            <asp:Button ID="btnStart" runat="server" Text="Start Exam" OnClick="btnStart_Click" /><br />

            <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
        </div>
    </form>
</body>
</html>
