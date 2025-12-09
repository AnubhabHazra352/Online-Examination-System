<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="OnlineExaminationSystem.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        .login-container {
            width: 350px;
            margin: 80px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
        }

        .textbox {
            width: 100%;
            margin-bottom: 20px;
        }

        .textbox input[type="text"],
        .textbox input[type="password"] {
            width: 95%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .textbox input:focus {
            border-color: #0066cc;
            box-shadow: 0 0 5px rgba(0,102,204,0.5);
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            background: #ffdd57;
            border: none;
            color: black;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-login:hover {
            background: #ffcf57;
        }

        .error-label {
            margin-top: 15px;
            display: block;
            font-size: 14px;
            color: red;
        }
    </style>

</head>
<body>
<form id="form1" runat="server">
    <div class="login-container">

        <h2>Online Examination System</h2>

        <div class="textbox">
            <asp:TextBox ID="txtUser" runat="server" Placeholder="Username"></asp:TextBox>
        </div>

        <div class="textbox">
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click"/>

        Don't have an account?<a href="Register.aspx">Register</a>

        <asp:Label ID="lblMsg" runat="server" CssClass="error-label"></asp:Label>

    </div>
</form>
</body>
</html>
