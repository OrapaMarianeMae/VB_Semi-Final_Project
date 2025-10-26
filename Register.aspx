<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Register.aspx.vb" Inherits="MarianeOrapa_Project.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register - MarianeOrapa_Project</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #C48CB3, #E5C9D7);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background-color: #0D1E4C;
            color: #E5C9D7;
            padding: 40px 50px;
            border-radius: 20px;
            width: 400px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        }

        h2 {
            color: #83A6CE;
            text-align: center;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
        }

        .textbox {
            width: 100%;
            padding: 10px 12px;
            border: 2px solid #26415E;
            border-radius: 10px;
            background-color: #26415E;
            color: #E5C9D7;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
            box-sizing: border-box;
        }

        .textbox::placeholder {
            color: #A9B8D0;
        }

        .textbox:focus {
            border-color: #C48CB3;
            box-shadow: 0 0 8px #C48CB3;
        }

        .aspNetButton {
            background-color: #C48CB3;
            color: #0B1B32;
            border: none;
            border-radius: 10px;
            padding: 10px 0;
            width: 100%;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
            font-size: 15px;
        }

        .aspNetButton:hover {
            background-color: #E5C9D7;
            color: #0D1E4C;
            transform: scale(1.03);
        }

        .footer {
            text-align: center;
            margin-top: 15px;
        }

        a {
            color: #83A6CE;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>User Registration</h2>

            <div class="form-group">
                <label>Full Name:</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="textbox" placeholder="Enter full name" />
            </div>

            <div class="form-group">
                <label>Address:</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="textbox" placeholder="Enter address" />
            </div>

            <div class="form-group">
                <label>Age:</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="textbox" placeholder="Enter age" />
            </div>

            <div class="form-group">
                <label>Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="textbox" placeholder="Enter email" />
            </div>

            <div class="form-group">
                <label>Username:</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox" placeholder="Enter username" />
            </div>

            <div class="form-group">
                <label>Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" TextMode="Password" placeholder="Enter password" />
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="aspNetButton" />

            <div class="footer">
                Already have an account? <a href="Login.aspx">Sign In</a>
            </div>
        </div>
    </form>
</body>
</html>
