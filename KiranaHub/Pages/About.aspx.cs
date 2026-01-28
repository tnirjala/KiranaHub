using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages
{
    public partial class About : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindTeamMembers();
                BindFAQs();
            }
        }

        private void BindTeamMembers()
        {
            var teamMembers = new List<TeamMember>
            {
                new TeamMember { Name = "Nirjala Thapa", Position = "Founder & CEO", ImageUrl = "/Assets/Images/Nirjala.jpg" },
                new TeamMember { Name = "Harish Singh Air", Position = "Head of Operations", ImageUrl = "/Assets/Images/Harish.jpg" },
                new TeamMember { Name = "Nishan Tamang", Position = "Quality Control", ImageUrl = "/Assets/Images/nimo.jpg" },

            };

            rptTeam.DataSource = teamMembers;
            rptTeam.DataBind();
        }

        private void BindFAQs()
        {
            var faqs = new List<FAQ>
            {
                new FAQ {
                    Question = "How does KiranaHub ensure the quality of its products?",
                    Answer = "We have a rigorous quality control process. Our team personally selects produce from trusted suppliers, checks expiration dates on all packaged goods, and maintains proper temperature control during storage and delivery. Plus, we offer a 100% satisfaction guarantee - if you're not happy with any item, we'll refund or replace it."
                },
                new FAQ {
                    Question = "What are your delivery hours and areas?",
                    Answer = "We deliver daily from 8am to 10pm in most metropolitan areas. Our service currently covers the entire city and surrounding suburbs. During checkout, you can select your preferred delivery window (2-hour slots) and see if we deliver to your address."
                },
                new FAQ {
                    Question = "Can I modify or cancel my order after placing it?",
                    Answer = "Yes! You can modify or cancel your order up until we begin preparing it (usually about 1 hour before your delivery window starts). Just log into your account or contact our customer service team for assistance."
                },
                new FAQ {
                    Question = "Do you offer contactless delivery?",
                    Answer = "Absolutely. All our deliveries are contactless by default. Your driver will leave your groceries at your doorstep, ring the bell, and step back to a safe distance. You can also include special delivery instructions during checkout."
                },
                new FAQ {
                    Question = "How do you handle substitutions for out-of-stock items?",
                    Answer = "If an item you ordered is unavailable, our shoppers will contact you to suggest a similar replacement. You can approve the substitution, choose a different item, or decline it for a refund. You can also set your substitution preferences in your account settings."
                }
            };

            rptFaqs.DataSource = faqs;
            rptFaqs.DataBind();
        }
    }

    public class TeamMember
    {
        public string Name { get; set; }
        public string Position { get; set; }
        public string ImageUrl { get; set; }
    }

    public class FAQ
    {
        public string Question { get; set; }
        public string Answer { get; set; }
    }
}
