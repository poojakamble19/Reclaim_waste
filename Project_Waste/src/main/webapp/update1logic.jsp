<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Request Status</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: #f4f6f8;
        padding-top: 80px; /* pushes content down */
    }

    .container {
        width: 350px;
        margin: auto;
        background: #fff;
        padding: 25px 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #222;
    }

    .form-group {
        margin-bottom: 20px;
        text-align: left;
    }

    label {
        font-weight: 600;
        display: block;
        margin-bottom: 6px;
        color: #111;
    }

    input {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #bbb;
        font-size: 14px;
    }

    input:focus {
        border-color: #4facfe;
        outline: none;
        box-shadow: 0 0 4px rgba(79,172,254,0.4);
    }

    button {
        width: 100%;
        padding: 12px;
        background: #4facfe;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
    }

    button:hover {
        background: #2f8efc;
    }

</style>
</head>

<body>

<div class="container">
    <h2>Update Request Status</h2>

    <form action="firstserv1" method="post">
        <div class="form-group">
            <label>Enter Value</label>
            <input type="text" name="sourceValue" placeholder="Enter request ID or value" required>
        </div>

        <button type="submit">Change Status</button>
    </form>
</div>

</body>
</html>