<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>

<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
    <!-- Nav Bar Section------------------------------------------------------------------------------------------------- -->
   <%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
    <section id="nav-bar">
        <div class="fixed-top">
            <nav class="navbar navbar-light bg-light">
                <div class="container-fluid">
                   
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
                                    <a class="nav-link" aria-current="page" href="#information">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#">Link</a>
                                </li>
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle" href="#" id="offcanvasNavbarDropdown"
                                        role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                        Dropdown
                                    </a>
                                    <ul class="dropdown-menu" aria-labelledby="offcanvasNavbarDropdown">
                                        <li><a class="dropdown-item" href="#">Action</a></li>
                                        <li><a class="dropdown-item" href="#">Another action</a></li>
                                        <li><a class="dropdown-item" href="#">Something else here</a></li>
                                    </ul>
                                </li>
                            </ul>
                            <!-- <form class="d-flex">
                                <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
                                <button class="btn btn-outline-success" type="submit">Search</button>
                            </form> -->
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
                        <h2 class="admin-head">Dirver Details</h2>
                        <button id="admin-logout" class="logout-btn"><a class="link-light" href="adminDashboard1.jsp">Home</a></button>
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
                    View 
                </button>
                <div class="collapse" id="requestDrop">
                    <div class="card card-body">
                        <div id="request-pending" class="pending">
                            <div class="admin-info">
                                <table class="admin-pending">
                                    <tr>
                                        <th class="name">Name</th>
                                        <th class="adh">Aadhar No.</th>
                                        <th class="add">Address</th>
                                        <th class="st">State</th>                    
                                        <th class="ci">City</th>                    
                                        <th class="pi">Pin code</th>                    
                                        <th class="exp">Experience</th>                    
                                        <th class="mob">Mobile</th>                    
                                        <th class="em">Email</th>                    
                                        <th class="pas">Password</th>
                                        <th class="conpass">Confirm Password</th>                                        
                                    </tr>
  <% 
   try
   {
       Class.forName("com.mysql.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="select * from driverreg";
       Connection conn=DriverManager.getConnection(url, username, password);
       Statement stmt=conn.createStatement();
       ResultSet rs=stmt.executeQuery(query);
       while(rs.next())
       {
    	   
   %>
   
                                    
                                    <tr>
                                        <td class="rp-c1-r1"><%out.println(rs.getString("dname")); %></td>
                                        <td class="rp-c2-r1"><%out.println(rs.getString("adhrno")); %></td>
                                        <td class="rp-c3-r1"><%out.println(rs.getString("dadd")); %></td>
                                        <td class="rp-c4-r1"><%out.println(rs.getString("dstate")); %></td>
                                        <td class="rp-c5-r1"><%out.println(rs.getString("dcity")); %></td>
                                        <td class="rp-c6-r1"><%out.println(rs.getString("dpin")); %></td>
                                        <td class="rp-c7-r1"><%out.println(rs.getString("dexperi")); %></td>
                                        <td class="rp-c8-r1"><%out.println(rs.getString("dmobile")); %></td>
                                        <td class="rp-c9-r1"><%out.println(rs.getString("demail")); %></td>  
                                        <td class="rp-c10-r1"><%out.println(rs.getString("dpwd")); %></td>  
                                        <td class="rp-c11-r1"><%out.println(rs.getString("dconpwd")); %></td>                     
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
                <br>
                
            </div>
            
        </div>
    </section>


</body>

</html>
