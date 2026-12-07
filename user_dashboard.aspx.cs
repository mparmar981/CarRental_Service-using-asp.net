
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace CarRental_Service2
{
    public partial class user_dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check user login session
            if (Session["uid"] == null)
            {
                Response.Redirect("~/login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                LoadUserData();
            }
        }

        private void LoadUserData()
        {
            string connectionString =
                ConfigurationManager.ConnectionStrings[
                    "MyDBConnection"].ConnectionString;

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    string query = @"SELECT Id, Email
                                     FROM emp_tbl
                                     WHERE Id = @Id";

                    using (SqlCommand cmd =
                        new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue(
                            "@Id", Session["uid"]);

                        con.Open();

                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                lblUserId.Text = dr["Id"].ToString();
                                lblEmail.Text = dr["Email"].ToString();

                                // Display email as welcome name
                                lblUserName.Text =
                                    dr["Email"].ToString();
                            }
                            else
                            {
                                Session.Clear();
                                Session.Abandon();

                                Response.Redirect("~/login.aspx", false);
                                Context.ApplicationInstance.CompleteRequest();
                                return;
                            }
                        }
                    }
                }
            }
            catch (Exception)
            {
                lblUserName.Text = "Member";
                lblEmail.Text = "Unable to load account information";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("~/login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
