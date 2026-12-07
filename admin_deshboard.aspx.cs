using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace CarRental_Service2
{
    public partial class admin_dashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        // ── Page Load ───────────────────────────────────────────────
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                FillUsers();
            }
        }

        // ── Stats ───────────────────────────────────────────────────
        void LoadStats()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmd;

                cmd = new SqlCommand("SELECT COUNT(*) FROM dbo.emp_tbl", con);
                lblTotalUsers.Text = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM dbo.emp_tbl WHERE Gender='Male'", con);
                lblMaleCount.Text = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM dbo.emp_tbl WHERE Gender='Female'", con);
                lblFemaleCount.Text = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand(
                    "SELECT COUNT(DISTINCT City) FROM dbo.emp_tbl", con);
                lblCityCount.Text = cmd.ExecuteScalar().ToString();
            }
        }

        // ── Fill GridView ────────────────────────────────────────────
        void FillUsers(string search = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string q = string.IsNullOrEmpty(search)
                    ? "SELECT Id, Name, Gender, Email, Mobile, City, Address " +
                      "FROM dbo.emp_tbl ORDER BY Id DESC"
                    : "SELECT Id, Name, Gender, Email, Mobile, City, Address " +
                      "FROM dbo.emp_tbl WHERE Name LIKE @s OR Email LIKE @s " +
                      "ORDER BY Id DESC";

                SqlDataAdapter da = new SqlDataAdapter(q, con);
                if (!string.IsNullOrEmpty(search))
                    da.SelectCommand.Parameters.AddWithValue("@s", "%" + search + "%");

                DataSet ds = new DataSet();
                da.Fill(ds);
                gvUsers.DataSource = ds;
                gvUsers.DataBind();
            }
        }

        // ── Search ───────────────────────────────────────────────────
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            FillUsers(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            FillUsers();
        }

        // ── Paging ───────────────────────────────────────────────────
        protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsers.PageIndex = e.NewPageIndex;
            FillUsers(txtSearch.Text.Trim());
        }

        // ── Row Commands (delete) ─────────────────────────────────────
        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_del")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand(
                        "DELETE FROM dbo.emp_tbl WHERE Id = @id", con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(e.CommandArgument));
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMsg.Text    = "User deleted successfully.";
                lblMsg.Visible = true;
                LoadStats();
                FillUsers(txtSearch.Text.Trim());
            }
        }

        // ── Logout ───────────────────────────────────────────────────
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("login.aspx");
        }
    }
}
