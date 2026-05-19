package reclaim_waste.com;

import java.io.IOException;
import java.sql.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String uemail=request.getParameter("username");
		String upwd=request.getParameter("password");
		HttpSession session=request.getSession();
		RequestDispatcher dispatcher=null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/wastedb?useSSL=false","root","Pooja@2002");
			PreparedStatement pst=con.prepareStatement("SELECT * from userlogintb WHERE uemail = ? AND upwd = ?");
			pst.setString(1, uemail);
			pst.setString(2, upwd);
			
			ResultSet rs =pst.executeQuery();
			if(rs.next()) {
				//request.setAttribute("", con);
				session.setAttribute("myname",rs.getString("uname"));
				session.setAttribute("myemail",rs.getString("uemail"));
				session.setAttribute("mymobile",rs.getString("umobile"));
				session.setAttribute("mypwd",rs.getString("upwd"));
				
				dispatcher =request.getRequestDispatcher("userDashboard1.jsp");
				
			}else {
				request.setAttribute("status","failed");
				dispatcher =request.getRequestDispatcher("userlogin.jsp");
				
			}
			dispatcher.forward(request,response);
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}
