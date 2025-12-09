<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddQuestion.aspx.cs" Inherits="OnlineExaminationSystem.Admin.AddQuestion" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Question</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #555;
        }

        .form-group input[type="text"],
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            border-color: #0066cc;
            box-shadow: 0 0 5px rgba(0,102,204,0.3);
        }

        .btn-save {
            width: 100%;
            padding: 12px;
            background-color: #0066cc;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-save:hover {
            background-color: #004d99;
        }

        .msg-label {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Add New Question</h2>

            <div class="form-group">
                <label>Question:</label>
                <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Rows="4" Placeholder="Enter question here"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Option A:</label>
                <asp:TextBox ID="txtA" runat="server" Placeholder="Option A"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Option B:</label>
                <asp:TextBox ID="txtB" runat="server" Placeholder="Option B"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Option C:</label>
                <asp:TextBox ID="txtC" runat="server" Placeholder="Option C"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Option D:</label>
                <asp:TextBox ID="txtD" runat="server" Placeholder="Option D"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Correct Answer:</label>
                <asp:DropDownList ID="ddlCorrect" runat="server">
                    <asp:ListItem>A</asp:ListItem>
                    <asp:ListItem>B</asp:ListItem>
                    <asp:ListItem>C</asp:ListItem>
                    <asp:ListItem>D</asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Save Question" CssClass="btn-save" OnClick="btnSave_Click" />

            <asp:Label ID="lblMsg" runat="server" CssClass="msg-label" ForeColor="green"></asp:Label>
        </div>
    </form>
</body>
</html>
