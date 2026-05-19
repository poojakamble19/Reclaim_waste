package reclaim_waste.com;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class DriverlogServlet
 */
@WebServlet("/DriverlogServlet")
public class DriverlogServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/wastedb","root","Pooja@2002");
			String demail=request.getParameter("username");
			String dpwd=request.getParameter("password");
			PreparedStatement ps =con.prepareStatement("select * from driverreg where demail=? and dpwd=? ");
			ps.setString(1, demail);
			ps.setString(2, dpwd);
			ResultSet rs=ps.executeQuery();
			RequestDispatcher rd=null;
			HttpSession session=request.getSession();
			if(rs.next())
			{
				session.setAttribute("myname",rs.getString("dname"));
				session.setAttribute("myemail",rs.getString("demail"));
				session.setAttribute("mymobile",rs.getString("dmobile"));
				session.setAttribute("mypin",rs.getString("dpin"));
				
			  rd=request.getRequestDispatcher("driverDashboard.jsp");
			  
				//rd.forward(request,response);
			}
			else
			{
				request.setAttribute("status","failed");
				rd =request.getRequestDispatcher("driverlogin.jsp");
				
			}
			rd.forward(request,response);
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}