Imports MySql.Data.MySqlClient

Public Class Login
    Inherits System.Web.UI.Page

    Dim con As New MySqlConnection("server=localhost;userid=root;password=Root123#;database=mari_db")

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
        Try
            con.Open()
            Dim cmd As New MySqlCommand("SELECT * FROM users WHERE Username=@Username AND Password=@Password", con)
            cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim())
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim())

            Dim reader As MySqlDataReader = cmd.ExecuteReader()
            If reader.HasRows Then
                reader.Read()
                Session("FullName") = reader("FullName").ToString()
                Session("Address") = reader("Address").ToString()
                Session("Age") = reader("Age").ToString()
                Session("Email") = reader("Email").ToString()
                reader.Close()
                con.Close()

                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alertMessage", "alert('Login successful!');window.location='Dashboard.aspx';", True)
            Else
                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alertMessage", "alert('Invalid username or password!');", True)
            End If
            con.Close()
        Catch ex As Exception
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alertMessage", $"alert('Error: {ex.Message}');", True)
        End Try
    End Sub
End Class
