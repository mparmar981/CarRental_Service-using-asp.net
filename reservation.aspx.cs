
using System;
using System.Web.UI;

namespace CarRental_Service2
{
    public partial class reservation : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblBookingId.Text = GetValue("ref");
                lblCar.Text = GetValue("car");
                lblRate.Text = "$" + GetValue("rate") + "/day";
                lblDuration.Text = GetValue("days") + " days";

                lblPickup.Text = GetValue("pickup");
                lblReturn.Text = GetValue("return");
                lblPickupDate.Text = GetValue("pickupDate");
                lblReturnDate.Text = GetValue("returnDate");

                lblDriver.Text = GetValue("driver");
                lblLicense.Text = GetValue("license");

                lblSubtotal.Text = "$" + GetValue("subtotal");
                lblInsurance.Text = "$" + GetValue("insurance");
                lblTax.Text = "$" + GetValue("tax");
                lblTotal.Text = "$" + GetValue("total");
            }
        }

        private string GetValue(string key)
        {
            string value = Request.QueryString[key];

            if (string.IsNullOrWhiteSpace(value))
                return "Not provided";

            return Server.HtmlEncode(value);
        }
    }
}
