<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Finish.aspx.cs" Inherits="OnlineExaminationSystem.Student.Finish" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Exam Completed</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        .finish-container {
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

        .score-box {
            margin: 20px 0;
            padding: 20px;
            background: #e7f3fe;
            border: 2px solid #2196F3;
            border-radius: 8px;
            font-size: 18px;
            color: #333;
        }

        .btn-home {
            padding: 12px 25px;
            background: #28a745;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn-home:hover {
            background: #218838;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="finish-container">
            <h2>Exam Completed</h2>

            <div class="score-box">
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <asp:Button ID="btnResult" runat="server" Text="Go to Dashboard" CssClass="btn-home" OnClick="btnResult_Click"/>
        </div>
    </form>
</body>
</html>
