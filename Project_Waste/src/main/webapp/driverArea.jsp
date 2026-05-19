<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Driver</title>
  
</head>
<body>
<form action="DriverAreaSelect" method="post">
  <div class="mb-3">
        <%
         String dpin=(String)session.getAttribute("mypin");
         %>
       <label for="exampleInputPin" class="form-label">Enter your Pin Code</label>
        <input type="number"  name="pin" class="form-control" id="exampleInputPin" required>
    </div>
  <input id="recycle-save" class="recycle-btn btn btn-primary" type="submit" value="SUBMIT">
  </form>
</body>
</html>
