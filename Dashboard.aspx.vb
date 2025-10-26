Public Class Dashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("FullName") IsNot Nothing Then
                lblName.Text = Session("FullName").ToString()
                lblAddress.Text = Session("Address").ToString()
                lblAge.Text = Session("Age").ToString()
                lblEmail.Text = Session("Email").ToString()
            Else
                Response.Redirect("Login.aspx")
            End If
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class
