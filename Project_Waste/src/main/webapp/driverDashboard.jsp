<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Driver</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
        crossorigin="anonymous"></script>
    <!-- External CSS -->
    <link rel="stylesheet" href="css/driver.css">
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

    <!-- Driver Section------------------------------------------------------------------------------------------------- -->

    <section id="driver">
        <div class="driver">
            <div class="sub-driver">
                <div class="driver-log-btn">
                    <div class="driver-head-btn">
                        <h2 class="driver-head">Driver</h2>
                        <button id="driver-logout" class="logout-btn"><a class="link-light" href="index.jsp">Log Out</a></button>
                    </div>
                </div>

                <div class="driver-info">
                    <table class="driver-detail">
                    <%
                    String dname=(String)session.getAttribute("myname");
                    String demail=(String)session.getAttribute("myemail");
                    String dmobile=(String)session.getAttribute("mymobile");
                    String dpin=(String)session.getAttribute("mypin");
                    %>
                        <tr>
                            <td class="name">Name</td>
                            <td>:   <%= dname %></td>
                           
                            <td id="name-detail" class="name-detail"></td>
                        </tr>
                        <tr>
                            <td class="email">Email</td>
                            <td>:   <%= demail %></td>
                            <td id="email-detail" class="email-detail"></td>
                        </tr>
                        <tr>
                            <td class="mobile">Mobile No.</td>
                            <td>:   <%= dmobile %></td>
                            <td id="mobile-detail" class="mobile-detail"></td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </section>

    <!-- Driver Detail------------------------------------------------------------------------------------------------- -->
    <section class="driver" id="driver">
        <div class="sub-req">
            <!-- button 1 -->
            <button class="btn btn-dark btn-lg btn-request" type="button" data-bs-toggle="collapse"
                data-bs-target="#requestDrop" aria-expanded="false" aria-controls="requestDrop">
                View Request
            </button>
            <div class="collapse" id="requestDrop">
                <div class="card card-body">
                    <div id="pending" class="pending">
                        <h4>Your Pending Request</h4>
                        <div class="admin-info">
                            <table class="driver-pending">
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
	 
       Class.forName("com.mysql.jdbc.Driver");
       String url="jdbc:mysql://localhost:3306/wastedb";
       String username="root";
       String password="Pooja@2002";
       String query="SELECT DISTINCT ID,CNAME,CEMAIL,CPHNO,CADD,CPIN,REDISPTB.WID,WTYPE,CQUANT,CPRO FROM DRIVERREG,REDISPTB,WASTEINFO WHERE (REDISPTB.CPIN="+dpin+") AND (REDISPTB.WID=WASTEINFO.WID) ORDER BY ID";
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
        out.println("exception : "+e.getMessage());
   }
   %>   
      
                                  
                              
   
                        </div>
                    </div>
                </div>
            </div>
           
    </section>

</body>
</html>

