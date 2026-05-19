<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Admin</title>
    <!-- Link  -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
        crossorigin="anonymous"></script>
    <!-- External CSS -->
    <link rel="stylesheet" href="css/admin.css">
</head>

<body>

<input type="hidden" id="status" value="<%= request.getAttribute("status") %>">
    <!-- Nav Bar Section------------------------------------------------------------------------------------------------- -->
    <%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
    <section id="nav-bar">
        <div class="fixed-top">
            <nav class="navbar navbar-light bg-light">
                <div class="container-fluid">
                    <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas"
                        data-bs-target="#offcanvasNavbar" aria-controls="offcanvasNavbar">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="offcanvas offcanvas-start" tabindex="-1" id="offcanvasNavbar"
                        aria-labelledby="offcanvasNavbarLabel">
                        <div class="offcanvas-header">
                            <button type="button" class="btn-close text-reset btn-lg" data-bs-dismiss="offcanvas"
                                aria-label="Close"></button>
                            <h5 class="offcanvas-title" id="offcanvasNavbarLabel">Reclaim Waste</h5>
                        </div>
                        <div class="offcanvas-body">
                            <ul class="navbar-nav justify-content-start flex-grow-1 pe-3">
                                <li class="nav-item">
                                    <a class="nav-link" aria-current="page" href="driveropt.jsp">Driver Register</a>
                                </li>
                                <li class="nav-item">
                                     <a class="nav-link" aria-current="page" href="driverdetail.jsp">Driver Details</a>
                                </li>
                                 <li class="nav-item">
                                     <a class="nav-link" aria-current="page" href="userdetail.jsp">User Details</a>
                                </li>
                                
                                
                            </ul>
                            <!-- <form class="d-flex">
                                <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
                                <button class="btn btn-outline-success" type="submit">Search</button>
                            </form> -->
                        </div>
                    </div>
                    <div class="brand-link">
                        <a class="navbar-brand" href="index.html">Reclaim Waste</a>
                        <div class="link-group">
                            <a href="index.jsp" class="nav-link link-secondary">Home</a>
                            <!-- <a href="" id="user-reg" class="nav-link link-secondary">User</a>
                            <a href="" id="admin-reg" class="nav-link link-secondary">Admin</a>
                            <a href="" id="Driver-reg" class="nav-link link-secondary">Driver</a> -->
                            <a href="index.jsp" class="nav-link link-secondary">About</a>
                        </div>
                    </div>
                </div>
            </nav>
        </div>
    </section>

    <!-- Admin Section------------------------------------------------------------------------------------------------- -->

    <section id="admin">
        <div class="admin">
            <div class="sub-admin">
                <div class="admin-log-btn">
                    <div class="admin-head-btn">
                        <h2 class="admin-head">Admin</h2>
                        <button id="admin-logout" class="logout-btn"><a class="link-light" href="index.jsp">Log Out</a></button>
                    </div>
                </div>

                <div class="admin-info">
                    <table class="admin-detail">
                    <%
                    String adname=(String)session.getAttribute("myname");
                    String ademail=(String)session.getAttribute("myemail");
                    String amobile=(String)session.getAttribute("mymobile");

                    %>
                    
                        <tr>
                            <td class="name">Name</td>
                            <td>: <%= adname %></td>
                            <td class="name-detail"></td>
                        </tr>
                        <tr>
                            <td class="email">Email</td>
                            <td>: <%= ademail %></td>
                            <td class="email-detail"></td>
                        </tr>
                        <tr>
                            <td class="mobile">Mobile No.</td>
                            <td>: <%= amobile %></td>
                            <td class="mobile-detail"></td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </section>

    <!-- Admin Detail------------------------------------------------------------------------------------------------- -->
    <section class="admin" id="admin">
        <div class="request-complain">
            <div class="sub-req-com">
                <!-- button 1 -->
                <button class="btn btn-dark btn-lg btn-request" type="button" data-bs-toggle="collapse" data-bs-target="#requestDrop"
                    aria-expanded="false" aria-controls="requestDrop">
                    View Request
                </button>
                <div class="collapse" id="requestDrop">
                    <div class="card card-body">
                        <div id="request-pending" class="pending">
                           <h4>Pending</h4>
                            <div class="admin-info">
                                <table class="admin-pending">
                                    <tr>
                                        <th class="serial">S.No.</th>
                                        <th class="name">Name</th>
                                        <th class="email">Email</th>
                                        <th class="mobile">Mobile No.</th>
                                        <th class="address">Address</th>    
                                        <th class="pin">Pin Code</th>
                                        <th class="wid">Waste Id</th>
                                        <th class="wtype">Waste Type</th>
                                        <th class="quantity">Quantity</th>
                                       
                                        <th class="process">Process</th>         
                                    </tr>
                                   
   <% 
   try
   {
       Class.forName("com.mysql.cj.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="SELECT DISTINCT ID,CNAME,CEMAIL,CPHNO,CADD,CPIN,REDISPTB.WID,WTYPE,CQUANT,CPRO FROM REDISPTB,WASTEINFO WHERE (cstatus='pending') AND (REDISPTB.WID=WASTEINFO.WID)";
       Connection conn=DriverManager.getConnection(url, username, password);
       Statement stmt=conn.createStatement();
       ResultSet rs=stmt.executeQuery(query);
       while(rs.next())
       {
    	   
   %>
              
                                    <tr>
                                        <td class="rp-c1-r1"><%out.println(rs.getInt("id")); %></td>
                                        <td class="rp-c2-r1"><%out.println(rs.getString("cname")); %></td>
                                        <td class="rp-c3-r1"><%out.println(rs.getString("cemail")); %></td>
                                        <td class="rp-c4-r1"><%out.println(rs.getString("cphno")); %></td>
                                        <td class="rp-c5-r1"><%out.println(rs.getString("cadd")); %></td>
                                        <td class="rp-c6-r1"><%out.println(rs.getString("cpin")); %></td>
                                        <td class="rp-c7-r1"><%out.println(rs.getInt("wid")); %></td>
                                         <td class="rp-c8-r1"><%out.println(rs.getString("wtype")); %></td>
                                        <td class="rp-c9-r1"><%out.println(rs.getString("cquant")); %></td>
                                        <td class="rp-c10-r1"><%out.println(rs.getString("cpro")); %></td>                       
                                    </tr>
                                     <%
       }
   %>
                              
                                </table>
                                 <%
        rs.close();
        stmt.close();
        conn.close();
   }
   catch(Exception e)
   {
        e.printStackTrace();
   }
   %>
                            </div>
                        </div>
                        <div id="request-complete" class="complete">
                            <h4>Complete</h4>
                            <div class="admin-info">
                                <table class="admin-complete">
                                   <tr>
                                        <th class="serial">S.No.</th>
                                        <th class="name">Name</th>
                                        <th class="email">Email</th>
                                        <th class="mobile">Mobile No.</th>
                                        <th class="address">Address</th>    
                                        <th class="pin">Pin Code</th>
                                        <th class="wid">Waste Id</th>
                                       <th class="wtype">Waste Type</th>
                                        <th class="quantity">Quantity</th>
                                       
                                        <th class="process">Process</th>             
                                    </tr>
                                   <% 
   try
   {
       Class.forName("com.mysql.cj.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="SELECT DISTINCT ID,CNAME,CEMAIL,CPHNO,CADD,CPIN,REDISPTB.WID,WTYPE,CQUANT,CPRO FROM REDISPTB,WASTEINFO WHERE LOWER(cstatus)='complete'  AND (REDISPTB.WID=WASTEINFO.WID)";
       Connection conn=DriverManager.getConnection(url, username, password);
       Statement stmt=conn.createStatement();
       ResultSet rs=stmt.executeQuery(query);
       while(rs.next())
       {
    	   
   %>
   
                                    
                                    <tr>
                                        <td class="rp-c1-r1"><%out.println(rs.getInt("id")); %></td>
                                        <td class="rp-c2-r1"><%out.println(rs.getString("cname")); %></td>
                                        <td class="rp-c3-r1"><%out.println(rs.getString("cemail")); %></td>
                                        <td class="rp-c4-r1"><%out.println(rs.getString("cphno")); %></td>
                                        <td class="rp-c5-r1"><%out.println(rs.getString("cadd")); %></td>
                                        <td class="rp-c6-r1"><%out.println(rs.getString("cpin")); %></td>
                                        <td class="rp-c7-r1"><%out.println(rs.getInt("wid")); %></td>
                                         <td class="rp-c8-r1"><%out.println(rs.getString("wtype")); %></td>
                                        <td class="rp-c9-r1"><%out.println(rs.getString("cquant")); %></td>
                                        <td class="rp-c10-r1"><%out.println(rs.getString("cpro")); %></td>                       
                                    </tr>
                                     <%
       }
   %>
                              
                                </table>
                                 <%
        rs.close();
        stmt.close();
        conn.close();
   }
   catch(Exception e)
   {
        e.printStackTrace();
   }
   %>
                                  
                              
                                
                            </div>
                        </div>
                    </div>
                </div>
                <div>
                <br>
                <br>
              <!--    <input type="text" value="enter sr_no."><br><br>-->
             	<button id="admin-logout" class="logout-btn"><a class="link-light" href="update1logic.jsp">Update</a></button>
                                 </div>               
                <br>
                <!-- Button 2 -->
                <button class="btn btn-dark btn-lg btn-complaint" type="button" data-bs-toggle="collapse" data-bs-target="#completeDrop"
                    aria-expanded="false" aria-controls="completeDrop">
                    View Complaint
                </button>
                <div class="collapse" id="completeDrop">
                    <div class="card card-body">
                        <div id="complain-pending" class="pending">
                            <h4>Pending</h4>
                            <div class="admin-info">
                                <table class="admin-pending">
                                    <tr>
                                          <th class="serial">Id</th>
                                        <th class="name">Name</th>
                                        <th class="email">Email</th>
                                        <th class="mobile">Mobile No.</th>
                                        <th class="complaint">Complaint</th>    
                                                              
                                    </tr>
                                   <% 
   try
   {
       Class.forName("com.mysql.cj.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="select * from complainttb where costatus='Pending'";
       Connection conn=DriverManager.getConnection(url, username, password);
       Statement stmt=conn.createStatement();
       ResultSet rs=stmt.executeQuery(query);
       while(rs.next())
       {
    	   
   %>
   
                                    
                                    <tr>
                                       <td class="rp-c1-r1"><%out.println(rs.getInt("id")); %></td>
                                        <td class="rp-c2-r1"><%out.println(rs.getString("coname")); %></td>
                                        <td class="rp-c3-r1"><%out.println(rs.getString("coemail")); %></td>
                                        <td class="rp-c4-r1"><%out.println(rs.getString("cophno")); %></td>
                                        <td class="rp-c5-r1"><%out.println(rs.getString("compt")); %></td>           
                                    </tr>
                                     <%
       }
   %>
                              
                                </table>
                                 <%
        rs.close();
        stmt.close();
        conn.close();
   }
   catch(Exception e)
   {
        e.printStackTrace();
   }
   %>
                            </div>
                        </div>
                        <div id="complain-complete" class="complete">
                            <h4>Complete</h4>
                            <div class="admin-info">
                                <table class="admin-complete">
                                    <tr>
                                         <th class="serial">Id</th>
                                        <th class="name">Name</th>
                                        <th class="email">Email</th>
                                        <th class="mobile">Mobile No.</th>
                                        <th class="complaint">Complaint</th>                       
                                    </tr>
                                    <% 
   try
   {
       Class.forName("com.mysql.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="select * from complainttb where costatus='complete'";
       Connection conn=DriverManager.getConnection(url, username, password);
       Statement stmt=conn.createStatement();
       ResultSet rs=stmt.executeQuery(query);
       while(rs.next())
       {
    	   
   %>
   
                                    
                                    <tr>
                                        <td class="rp-c1-r1"><%out.println(rs.getInt("id")); %></td>
                                        <td class="rp-c2-r1"><%out.println(rs.getString("coname")); %></td>
                                        <td class="rp-c3-r1"><%out.println(rs.getString("coemail")); %></td>
                                        <td class="rp-c4-r1"><%out.println(rs.getString("cophno")); %></td>
                                        <td class="rp-c5-r1"><%out.println(rs.getString("compt")); %></td>
                                                               
                                    </tr>
                                     <%
       }
   %>
                              
                                </table>
                                 <%
        rs.close();
        stmt.close();
        conn.close();
   }
   catch(Exception e)
   {
        e.printStackTrace();
   }
   %>
                            </div>
                        </div>
                    </div>
                </div>
                <div>
                <br>
                <br>
                
             	<button id="admin-logout" class="logout-btn"><a class="link-light" href="update2logic.jsp">Update</a></button>
                                 </div>               
                <br>
             
            
             
            
        </div>
        
    </section>
    
<!-- JS -->
	<script src="vendor/jquery/jquery.min.js"></script>
	<script src="js/main.js"></script>
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    <link rel="stylesheet" href="alert/dist/sweetalert.css">

<script type="text/javascript">
  var status=document.getElementById("status").value;
  if(status=="success"){
	  swal("Congratulations","Status Change","success");
  }else if(status=="failed"){
	  swal("Sorry","No status Change\n TRY AGAIN","error");
  }
</script>

</body>

</html>