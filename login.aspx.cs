using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Xml;


namespace CarRental_Service2
{
    public partial class login : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;

        string s = ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        void getCon()
        {
            con = new SqlConnection(s);
            con.Open(); 
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                Response.Redirect("user_dashboard.aspx", true);
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!(string.IsNullOrEmpty(emltxt.Text)) && !(string.IsNullOrEmpty(pwdtxt.Text)))
            {
                getCon();

                da = new SqlDataAdapter(
                    "SELECT * FROM emp_tbl WHERE Email='" + emltxt.Text + "' AND Password='" + pwdtxt.Text + "'",
                    con
                );

                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    Session["uid"] = ds.Tables[0].Rows[0]["Id"].ToString();
                    Session["admin"] = emltxt.Text;

                    Response.Redirect("user_dashboard.aspx", true);
                }
                else
                {
                    Response.Write("<script>alert('Invalid Email or Password')</script>");
                }


            }
        }

       
    }
}
