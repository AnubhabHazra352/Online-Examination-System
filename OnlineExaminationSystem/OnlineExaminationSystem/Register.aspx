<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="OnlineExaminationSystem.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
        }

        .register-container {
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

        input {
            width: 95%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            background: #ffdd57;
            border: none;
            color: black;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-register:hover {
            background: #ffcf57;
        }

        .message {
            margin-top: 15px;
            font-size: 14px;
            color: red;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="register-container">

        <h2>Create Account</h2>

        <div class="textbox">
            <asp:TextBox ID="txtUser" runat="server" Placeholder="Username"></asp:TextBox>
        </div>

        <div class="textbox">
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>
        </div>

       

        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="message"></asp:Label>
        <br />
       Have an account?<a href="Login.aspx">Login</a>
    </div>
</form>
</body>
</html>
