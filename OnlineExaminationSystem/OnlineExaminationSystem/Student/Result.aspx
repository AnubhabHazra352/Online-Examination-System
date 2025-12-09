<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="OnlineExaminationSystem.Student.Result" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Your Result</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            background: #f0f4f8;
            font-family: Arial, sans-serif;
        }

        .result-container {
            width: 400px;
            margin: 100px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        h2 {
            font-size: 26px;
            color: #333;
            margin-bottom: 20px;
            font-weight: 600;
        }

        #lblScore {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 20px;
            font-size: 22px;
            color: #fff;
            background: #007bff;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,123,255,0.3);
        }

        .btn-back {
            margin-top: 25px;
            display: inline-block;
            background: #28a745;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn-back:hover {
            background: #1e7e34;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
    </style>

</head>
<body>

<form id="form1" runat="server">
    <div class="result-container">
        <h2>Your Exam Result</h2>

        <asp:Label ID="lblScore" runat="server"></asp:Label>

        <br /><br />
        <a href="StartExam.aspx" class="btn-back">Back to Exam Page</a>
    </div>
</form>

</body>
</html>
