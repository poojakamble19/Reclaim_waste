<!DOCTYPE html>
<html>
<head>
<title>Driver Registration</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: #ffffff; /* WHITE BACKGROUND */
        background: #f4f6f8;
        font-family: 'Segoe UI', sans-serif;
        margin: 0;
        padding: 20px 0;   
    }
    html, body {
    height: auto;
    overflow-y: auto;  /* enables scrolling */
    }
    
    .container {
        
	    width: 420px;
	    margin: 40px auto;   /* centers horizontally + moves down */
	    background: #ffffff;
	    padding: 25px 30px;
	    border-radius: 10px;
	    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        margin-top: 20px;
        color: #222;
    }

    .form-group {
        margin-bottom: 15px;
    }

    label {
        font-weight: 600;
        font-size: 14px;
        margin-bottom: 6px;
        display: block;
        color: #222; /* DARKER LABEL FIX */
    }

    input, textarea {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
        font-size: 14px;
    }

    input:focus, textarea:focus {
        border-color: #4facfe;
        box-shadow: 0 0 5px rgba(79,172,254,0.4);
    }

    textarea {
        resize: none;
    }

    .row {
        display: flex;
        gap: 10px;
    }

    .row .form-group {
        flex: 1;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: #4facfe;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #2f8efc;
        transform: scale(1.02);
    }

</style>
</head>

<body>

<input type="hidden" id="status" value="<%= request.getAttribute("status") %>">

<div class="container">
    <h2>Driver Registration</h2>

    <form action="driverreg" method="post">

        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="form-group">
            <label>Aadhar Number</label>
            <input type="text" name="aadharNumber" minlength="12" maxlength="12" required>
        </div>

        <div class="form-group">
            <label>Address</label>
            <textarea name="address" rows="3" required></textarea>
        </div>

        <div class="row">
            <div class="form-group">
                <label>State</label>
                <input type="text" name="state" required>
            </div>

            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" required>
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Pin Code</label>
                <input type="text" name="pin" required>
            </div>

            <div class="form-group">
                <label>Experience</label>
                <input type="text" name="exp" required>
            </div>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Mobile</label>
                <input type="text" name="mob" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="text" name="email" required>
            </div>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="pass" required>
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <input type="password" name="compass" required>
        </div>

        <button class="btn" type="submit">Register</button>

    </form>
</div>

<!-- SweetAlert -->
<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>

<script>
    var status = document.getElementById("status").value;

    if(status === "success"){
        swal("Success", "Driver Registered Successfully", "success");
    }
    else if(status === "failed"){
        swal("Error", "Invalid Data or Email already exists", "error");
    }
</script>

</body>
</html>