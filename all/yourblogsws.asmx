<%@ WebService Language="C#" Class="yourblogsws" %>

using System;
using System.Web;
using System.Web.Services;
using System.Web.Services.Protocols;
using System.Data;
using System.Data.SqlClient;

[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
public class yourblogsws  : System.Web.Services.WebService {

    [WebMethod]
    public int BlogCount()
    {
        // Using the central Database connection string
        using (SqlConnection con = new SqlConnection(Database.ConnectionString))
        {
            try
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT COUNT(bid) FROM blogs", con);
                return (int)cmd.ExecuteScalar(); 
            }
            catch
            {
                return -1; 
            }
        }
    }

    [WebMethod]
    public DataSet RecentBlogs(int count)
    {
        if (count <= 0) count = 5; // Default safe value
        
        using (SqlConnection con = new SqlConnection(Database.ConnectionString))
        {
            try
            {
                // Top count is safe as int, but good practice to limit max
                string sql = "SELECT TOP " + count + " title, url = '~/showblog.aspx?bid=' + LTRIM(STR(bid)) FROM blogs ORDER BY bid DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataSet ds = new DataSet();
                da.Fill(ds, "blogs");
                
                // Fix URLs to be absolute if needed, or relative
                // For now, keeping logic similar but pointing to root showblog.aspx which is the modernized one
                return ds;
            }
            catch
            {
                return null;
            }
        }
    }

    [WebMethod]
    public DataSet Search(string pattern)
    {
        using (SqlConnection con = new SqlConnection(Database.ConnectionString))
        {
            try
            {
                // Fix SQL Injection
                string sql = "SELECT title, url = '~/showblog.aspx?bid=' + LTRIM(STR(bid)) FROM blogs WHERE title LIKE @pattern";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@pattern", "%" + pattern + "%");
                
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                da.Fill(ds, "blogs");
                return ds;
            }
            catch
            {
                return null;
            }
        }
    }
}

