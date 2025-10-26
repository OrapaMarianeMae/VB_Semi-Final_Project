Imports MySql.Data.MySqlClient

Public Class Register
    Inherits System.Web.UI.Page

    Dim con As New MySqlConnection("server=localhost;userid=root;password=Root123#;database=mari_db")

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs) Handles btnRegister.Click
        Try
            con.Open()
            Dim query As String = "INSERT INTO users (FullName, Address, Age, Email, Username, Password) VALUES (@FullName, @Address, @Age, @Email, @Username, @Password)"
            Dim cmd As New MySqlCommand(query, con)
            cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim())
            cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim())
            cmd.Parameters.AddWithValue("@Age", txtAge.Text.Trim())
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())
            cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim())
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim())
            cmd.ExecuteNonQuery()
            con.Close()

            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alertMessage", "alert('Registered successfully! Redirecting to login...');window.location='Login.aspx';", True)
        Catch ex As Exception
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alertMessage", $"alert('Error: {ex.Message}');", True)
        End Try
    End Sub
End Class
