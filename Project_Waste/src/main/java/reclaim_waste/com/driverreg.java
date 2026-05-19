package reclaim_waste.com;

import java.io.IOException;
import java.io.PrintWriter;
//import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/driverreg")
public class driverreg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
		throws ServletException, IOException {
		
		//PrintWriter out = response.getWriter();
		RequestDispatcher dispatcher = null;
		
		String dname=request.getParameter("name");
		String adhrno=request.getParameter("aadharNumber");
		String dadd=request.getParameter("address");
		String dstate=request.getParameter("state");
		String dcity=request.getParameter("city");
		String dpin=request.getParameter("pin");
		String dexperi=request.getParameter("exp");
		String dmobile=request.getParameter("mob");
		String demail=request.getParameter("email");
		String dpwd=request.getParameter("pass");
	    String dconpwd=request.getParameter("compass");
		
		Connection con=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		     con=DriverManager.getConnection("jdbc:mysql://localhost:3306/wastedb","root","Pooja@2002");
			PreparedStatement pst=con.prepareStatement("INSERT into driverreg(dname,adhrno,dadd,dstate,dcity,dpin,dexperi,dmobile,demail,dpwd,dconpwd) values(?,?,?,?,?,?,?,?,?,?,?)");
			pst.setString(1, dname);
			pst.setString(2, adhrno);
			pst.setString(3, dadd);
			pst.setString(4, dstate);
			pst.setString(5, dcity);
			pst.setString(6, dpin);
			pst.setString(7, dexperi);
			pst.setString(8, dmobile);
            pst.setString(9, demail);
			pst.setString(10, dpwd);
			pst.setString(11, dconpwd);

			
			
			int rowCount =pst.executeUpdate();
			//dispatcher=request.getRequestDispatcher("reg.jsp");
			if(rowCount>0) {
				
				request.setAttribute("status","success");
				dispatcher=request.getRequestDispatcher("/driveropt.jsp");
			}else {
				request.setAttribute("status","failed");
				dispatcher=request.getRequestDispatcher("/driveropt.jsp");
			}
			
			
			dispatcher.forward(request,response);
			
		}catch(Exception e) {
			//e.printStackTrace();
			e.fillInStackTrace();
			response.setContentType("text/html");
			PrintWriter out=response.getWriter();
			out.print("<h3 style='color:red'>Exception occured : "+e.getMessage()+"</h3>");
			///request.setAttribute("status","failed");
	         dispatcher = request.getRequestDispatcher("/driveropt.jsp");
			dispatcher.include(request, response);
		}finally {
			try {
			con.close();
			}catch(SQLException e) {
				e.printStackTrace();
			}
		}
			
	}	

}
