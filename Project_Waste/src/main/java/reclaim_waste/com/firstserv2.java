package reclaim_waste.com;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class firstserv2
 */
@WebServlet("/firstserv2")
public class firstserv2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 RequestDispatcher rd=null;
		try {
			
			String sourceValue = request.getParameter("sourceValue");
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/wastedb","root","Pooja@2002");
			//Statement stmt=con.createStatement();
			String sql="UPDATE COMPLAINTTB SET COSTATUS='Complete' WHERE ID=?";
			PreparedStatement selectStmt = con.prepareStatement(sql);
           selectStmt.setString(1, sourceValue);
           int count=selectStmt.executeUpdate();
          
           if(count>0) 
           {
           	request.setAttribute("status","success");
             rd=request.getRequestDispatcher("/adminDashboard1.jsp");
           }else {
           	request.setAttribute("status","failed");
				rd =request.getRequestDispatcher("adminDashboard1.jsp");
				
           }
           rd.forward(request,response);
		}catch(Exception e) {
			e.fillInStackTrace();
			//response.setContentType("text/html");
			//out.print("<h3 style='color:red'>Exception occured : "+e.getMessage()+"</h3>");
			request.setAttribute("status","failed");
	         rd = request.getRequestDispatcher("/adminDashboard1.jsp");
			rd.include(request, response);
			response.getWriter().println("Error transferring data: " + e.getMessage());
		}
	}
}
