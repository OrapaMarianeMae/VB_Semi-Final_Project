<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Dashboard.aspx.vb" Inherits="MarianeOrapa_Project.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard - MarianeOrapa_Project</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(120deg, #83A6CE, #E5C9D7);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        form {
            background-color: #0B1B32;
            color: #E5C9D7;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 6px 25px rgba(0,0,0,0.4);
            width: 420px;
            text-align: center;
        }

        h2 {
            color: #C48CB3;
            margin-bottom: 25px;
        }

        p {
            text-align: left;
            font-size: 15px;
            margin: 8px 0;
            background-color: #26415E;
            padding: 10px;
            border-radius: 10px;
        }

        asp\:Button {
            background-color: #C48CB3;
            color: #0B1B32;
            border: none;
            border-radius: 10px;
            padding: 10px 0;
            width: 100%;
            cursor: pointer;
            font-weight: bold;
            margin-top: 20px;
            transition: 0.3s;
        }

        asp\:Button:hover {
            background-color: #E5C9D7;
            color: #0D1E4C;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Welcome, <asp:Label ID="lblName" runat="server" /></h2>

        <p><strong>Address:</strong> <asp:Label ID="lblAddress" runat="server" /></p>
        <p><strong>Age:</strong> <asp:Label ID="lblAge" runat="server" /></p>
        <p><strong>Email:</strong> <asp:Label ID="lblEmail" runat="server" /></p>

        <asp:Button ID="btnLogout" runat="server" Text="Logout" />
    </form>
</body>
</html>
