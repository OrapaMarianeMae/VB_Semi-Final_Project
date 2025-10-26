<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="MarianeOrapa_Project.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - MarianeOrapa_Project</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #E5C9D7, #83A6CE);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background-color: #0B1B32;
            color: #E5C9D7;
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            width: 350px;
            text-align: center;
        }

        h2 {
            color: #C48CB3;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 18px;
            text-align: left;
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
            color: #0B1B32;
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
            <h2>Sign In</h2>

            <div class="form-group">
                <label>Username:</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox" placeholder="Enter username" />
            </div>

            <div class="form-group">
                <label>Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" TextMode="Password" placeholder="Enter password" />
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="aspNetButton" />

            <div class="footer">
                Don’t have an account? <a href="Register.aspx">Register here</a>
            </div>
        </div>
    </form>
</body>
</html>
