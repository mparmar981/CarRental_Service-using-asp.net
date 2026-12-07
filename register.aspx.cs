using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CarRental_Service2
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void create_account(object sender, EventArgs e)
        {
            string name    = Request.Form["txtnm"];
            string gender  = Request.Form["ddlgender"];
            string email   = Request.Form["txtemail"];
            string password = Request.Form["txtpwd"];
            string city    = Request.Form["ddlcity"];
            string mobile  = Request.Form["txtmobile"];
            string address = Request.Form["txtaddress"];

            if (string.IsNullOrWhiteSpace(name)   || string.IsNullOrWhiteSpace(gender) ||
                string.IsNullOrWhiteSpace(email)   || string.IsNullOrWhiteSpace(password) ||
                string.IsNullOrWhiteSpace(city)    || string.IsNullOrWhiteSpace(mobile))
            {
                lblMsg.Text    = "Please fill in all required fields.";
                lblMsg.Visible = true;
                return;
            }

            string imagePath = string.Empty;
            if (flpimg.HasFile)
            {
                string folder = Server.MapPath("~/Images/");
                if (!System.IO.Directory.Exists(folder))
                    System.IO.Directory.CreateDirectory(folder);

                imagePath = "Images/" + flpimg.FileName;
                flpimg.SaveAs(Server.MapPath(imagePath));
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Check duplicate email
                using (SqlCommand chk = new SqlCommand(
                    "SELECT COUNT(*) FROM dbo.emp_tbl WHERE Email = @email", con))
                {
                    chk.Parameters.AddWithValue("@email", email.Trim());
                    int count = (int)chk.ExecuteScalar();
                    if (count > 0)
                    {
                        lblMsg.Text    = "An account with this email already exists.";
                        lblMsg.Visible = true;
                        return;
                    }
                }

                // Insert into Emp_tbl — columns: Name, Gender, Email, Password, City, Address, Mobile, Image
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO dbo.emp_tbl (Name, Gender, Email, Password, City, Address, Mobile, Image) " +
                    "VALUES (@name, @gender, @email, @password, @city, @address, @mobile, @image)", con))
                {
                    cmd.Parameters.AddWithValue("@name",     name.Trim());
                    cmd.Parameters.AddWithValue("@gender",   gender);
                    cmd.Parameters.AddWithValue("@email",    email.Trim());
                    cmd.Parameters.AddWithValue("@password", password);
                    cmd.Parameters.AddWithValue("@city",     city);
                    cmd.Parameters.AddWithValue("@address",  string.IsNullOrWhiteSpace(address) ? (object)DBNull.Value : address.Trim());
                    cmd.Parameters.AddWithValue("@mobile",   mobile.Trim());
                    cmd.Parameters.AddWithValue("@image",    string.IsNullOrEmpty(imagePath) ? (object)DBNull.Value : imagePath);

                    cmd.ExecuteNonQuery();
                }
            }

            Response.Redirect("login.aspx?registered=true");
        }
    }
}
