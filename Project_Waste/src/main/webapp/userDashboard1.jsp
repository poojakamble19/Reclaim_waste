<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User</title>
    <!-- Link  -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
        crossorigin="anonymous"></script>
    <!-- External CSS -->
    <link rel="stylesheet" href="css/user.css">
</head>

<body>
    <!-- Nav Bar Section------------------------------------------------------------------------------------------------- -->
    <input type="hidden" id="status" value="<%= request.getAttribute("status") %>">
    
    <section id="nav-bar">
        <div class="fixed-top">
            <nav class="navbar navbar-light bg-light">
                <div class="container-fluid">
                    
                    <div class="offcanvas offcanvas-start" tabindex="-1" id="offcanvasNavbar"
                        aria-labelledby="offcanvasNavbarLabel">
                    </div>
                    <div class="brand-link">
                        <a class="navbar-brand" href="index.jsp">Reclaim Waste</a>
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

    <!-- User Section------------------------------------------------------------------------------------------------- -->

    <section id="user">
        <div class="user">
            <div class="sub-user">
                <div class="user-log-btn">
                    <div class="user-head-btn">
                        <h2 class="user-head">User</h2>
                        <button id="user-logout" class="logout-btn"><a class="link-light" href="index.jsp">Log Out</a></button>
                    </div>
                </div>

                <div class="user-info">
                    <table class="user-detail">
                     <%
                    String uname=(String)session.getAttribute("myname");
                    String uemail=(String)session.getAttribute("myemail");
                    String umobile=(String)session.getAttribute("mymobile");
                    %>
                        <tr>
                            <td class="name">Name</td>
                            <td>: <%= uname %></td>
                            <td class="name-detail"></td>
                        </tr>
                        <tr>
                            <td class="email">Email</td>
                            <td>: <%= uemail %></td>
                            <td class="email-detail="></td>
                        </tr>
                        <tr>
                            <td class="mobile">Mobile No.</td>
                            <td>: <%= umobile %></td>
                            <td class="mobile-detail"></td>
                        </tr>
                    </table>
                </div>
                <div class="row row-l-r">
                    <div class="btn-gr col-4">
                        <button id="recycle" class="reg-btn btn btn-lg btn-dark bold">Register to Recycle</button>
                        <button id="disposal" class="reg-btn btn btn-lg btn-dark">Register to Disposal</button>
                        <button id="complain" class="reg-btn btn btn-lg btn-dark">Register Complain</button>
                    </div>

                    <div class="register-form col-8">
                        <div id="recycle" class="recycle">
                            <form action="Recycle" method="post">
                                <div class="mb-3">
                                    <label for="exampleInputName" class="form-label">Name</label>
                                    <input type="text" name="name" class="form-control" id="exampleInputName" required>
                                    <!-- <div id="nameHelp" class="form-text">Enter Your Name.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputEmail1" class="form-label">Email address</label>
                                    <input type="email"  name="email" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" required>
                                    <!-- <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputNumber" class="form-label">Mobile Number</label>
                                    <input type="number"  name="phno" class="form-control" id="exampleInputNumber" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Mobile No.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputAddress" class="form-label">Address</label>
                                    <input type="text"  name="add" class="form-control" id="exampleInputAddress" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Current Address</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputPin" class="form-label">Pin Code</label>
                                    <input type="number"  name="pin" class="form-control" id="exampleInputPin" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Pin Code</div> -->
                                </div>

                                <div class="mb-3 material-checkbox">
                                    <div>
                                        <label for="exampleInputmaterial" class="form-label">Material Type:</label>
                                        <!-- <div id="materialHelp" class="form-text">Enter Your Material Type</div> -->
                                    </div>
                                    <div class="checkbox-gr">
                                        <div>
                                            <div class="glass">
                                                <input type="radio" id="exampleCheckGlass" name="mtype" value="1">
                                                <label class="form-check-label" for="exampleCheckGlass">Glass</label>
                                            </div>
                                            <div class="plastic">
                                                <input type="radio" id="exampleCheckPlastic" name="mtype" value="2">
                                                <label class="form-check-label"
                                                    for="exampleCheckPlastic">Plastic</label>
                                            </div>
                                            <div class="paper">
                                                <input type="radio" id="exampleCheckPaper" name="mtype" value="3">
                                                <label class="form-check-label" for="exampleCheckPaper">Paper</label>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="steel">
                                                <input type="radio" id="exampleCheckSteel" name="mtype" value="4">
                                                <label class="form-check-label" for="exampleCheckSteel">Steel</label>
                                            </div>
                                            <div class="electronic">
                                                <input type="radio" id="exampleCheckElectronic" name="mtype" value="5">
                                                <label class="form-check-label"
                                                    for="exampleCheckElectronic">Electronic</label>
                                            </div>
                                            <div class="textile">
                                                <input type="radio" id="exampleCheckTextile" name="mtype" value="5">
                                                <label class="form-check-label"
                                                    for="exampleCheckTextile">Textile</label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                               
                                <div class="mb-3">
                                    <label for="exampleInputNumber" class="form-label">Quantity (in KG)</label>
                                    <input type="text"  name="quantity" class="form-control" id="exampleInputNumber" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Mobile No.</div> -->
                                </div>
                                <hr>
                                <div class="mb-3 process-checkbox">
                                    <div class="Process">
                                        <label for="exampleInputProcess" class="form-label">Process:</label>
                                        <!-- <div id="materialHelp" class="form-text">Enter Your Material Type</div> -->
                                    </div>
                                    <div class="process-check">
                                        <input type="checkbox"  name="process" id="exampleCheckProcess" value="Recycle"checked>
                                        <label class="form-check-label" for="exampleCheckProcess">Recycle</label>
                                    </div>
                                </div>
                                <hr>
                                <input id="recycle-save" class="recycle-btn btn btn-primary" type="submit" value="Save">
                            </form>
                        </div>
                        <div id="disposal" class="disposal disable">
                            <form action="Recycle" method="post">
                                <div class="mb-3">
                                    <label for="exampleInputName" class="form-label">Name</label>
                                    <input type="text" name="name" class="form-control" id="exampleInputName" required>
                                    <!-- <div id="nameHelp" class="form-text">Enter Your Name.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputEmail1" class="form-label">Email address</label>
                                    <input type="email" name="email" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" required>
                                    <!-- <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputNumber" class="form-label">Mobile Number</label>
                                    <input type="number"  name="phno" class="form-control" id="exampleInputNumber" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Mobile No.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputAddress" class="form-label">Address</label>
                                    <input type="text"  name="add" class="form-control" id="exampleInputAddress" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Current Address</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputPin" class="form-label">Pin Code</label>
                                    <input type="number" name="pin" class="form-control" id="exampleInputPin" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Pin Code</div> -->
                                </div>

                                <div class="mb-3 material-checkbox">
                                    <div>
                                        <label for="exampleInputmaterial" class="form-label">Material Type:</label>
                                        <!-- <div id="materialHelp" class="form-text">Enter Your Material Type</div> -->
                                    </div>
                                    <div class="checkbox-gr">
                                        <div>
                                            <div class="glass">
                                                <input type="radio" id="exampleCheckGlass" name="mtype" value="1">
                                                <label class="form-check-label" for="exampleCheckGlass">Glass</label>
                                            </div>
                                            <div class="plastic">
                                                <input type="radio" id="exampleCheckPlastic" name="mtype" value="2">
                                                <label class="form-check-label"
                                                    for="exampleCheckPlastic">Plastic</label>
                                            </div>
                                            <div class="paper">
                                                <input type="radio" id="exampleCheckPaper" name="mtype" value="3">
                                                <label class="form-check-label" for="exampleCheckPaper">Paper</label>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="steel">
                                                <input type="radio" id="exampleCheckSteel" name="mtype" value="4">
                                                <label class="form-check-label" for="exampleCheckSteel">Steel</label>
                                            </div>
                                            <div class="electronic">
                                                <input type="radio" id="exampleCheckElectronic" name="mtype" value="5">
                                                <label class="form-check-label"
                                                    for="exampleCheckElectronic">Electronic</label>
                                            </div>
                                            <div class="textile">
                                                <input type="radio" id="exampleCheckTextile" name="mtype" value="6">
                                                <label class="form-check-label"
                                                    for="exampleCheckTextile">Textile</label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputNumber" class="form-label">Quantity (in KG)</label>
                                    <input type="text"  name="quantity" class="form-control" id="exampleInputNumber" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Mobile No.</div> -->
                                </div>
                                <hr>
                                <div class="mb-3 process-checkbox">
                                    <div class="Process">
                                        <label for="exampleInputProcess"   class="form-label">Process:</label>
                                        <!-- <div id="materialHelp" class="form-text">Enter Your Material Type</div> -->
                                    </div>
                                    <div class="process-check">
                                        <input type="checkbox" id="exampleCheckProcess" name="process" value="Disposal" checked>
                                        <label class="form-check-label" for="exampleCheckProcess">Disposal</label>
                                    </div>
                                </div>
                                <hr>
                                <input id="disposal-save" class="disopsal-btn btn btn-primary" type="submit"
                                    value="Save">
                            </form>
                        </div>
                        <div id="Complain" class="complain disable">
                            <form action="complaint" method="post">
                                <div class="mb-3">
                                    <label for="exampleInputName" class="form-label">Name</label>
                                    <input type="text" name="name" class="form-control" id="exampleInputName" required>
                                    <!-- <div id="nameHelp" class="form-text">Enter Your Name.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputEmail1" class="form-label">Email address</label>
                                    <input type="email" name="email" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" required>
                                    <!-- <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div> -->
                                </div>
                                <div class="mb-3">
                                    <label for="exampleInputNumber" class="form-label">Mobile Number</label>
                                    <input type="number" name="phno" class="form-control" id="exampleInputNumber" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Mobile No.</div> -->
                                </div>
                           
                                <div class="mb-3">
                                    <label for="exampleInputComplain" class="form-label">Complain</label>
                                    <input type="text" name="complaint" class="form-control" id="exampleInputComplain" required>
                                    <!-- <div id="numberHelp" class="form-text">Enter Your Complain</div> -->
                                </div>
                                <input id="complain-save" class="complain-btn btn btn-primary" type="submit"
                                    value="Save">
                            </form>
                           
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
   
   
    <div id="overlay" class="overlay disable"></div>




    <!-- Link to JavaScript File-------------------------------------------------------- -->

    <script src="user.js"></script>
    <!-- JS -->
	<script src="vendor/jquery/jquery.min.js"></script>
	<script src="js/main.js"></script>
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    <link rel="stylesheet" href="alert/dist/sweetalert.css">

<script type="text/javascript">
  var status=document.getElementById("status").value;
  if(status=="success"){
	  swal("Congratulations","Order Registerd Successfully","success");
  }else if(status=="failed"){
	  swal("Sorry","Invalid Data","error");
  }
</script>
</body>

</html>