<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Zumba Management System</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #667eea, #764ba2);
        margin: 0;
        padding: 0;
        color: #fff;
    }

    .container {
        width: 80%;
        margin: auto;
        margin-top: 60px;
        background: #ffffff;
        color: #333;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    }

    h1 {
        text-align: center;
        color: #764ba2;
        margin-bottom: 10px;
    }

    p {
        text-align: center;
        color: #555;
    }

    .card-container {
        display: flex;
        justify-content: space-around;
        margin-top: 40px;
    }

    .card {
        width: 30%;
        background: #f5f5f5;
        border-radius: 10px;
        padding: 20px;
        text-align: center;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    .card h3 {
        color: #667eea;
        margin-bottom: 10px;
    }

    .btn {
        display: inline-block;
        margin-top: 15px;
        padding: 10px 20px;
        background: #667eea;
        color: #fff;
        text-decoration: none;
        border-radius: 5px;
        transition: background 0.3s;
    }

    .btn:hover {
        background: #764ba2;
    }

    footer {
        text-align: center;
        margin-top: 40px;
        color: #777;
        font-size: 14px;
    }
</style>

</head>

<body>

<div class="container">
    <h1>💃 Zumba Management System</h1>
    <p>Manage Clients, Batches and Trainers efficiently</p>

    <div class="card-container">

        <div class="card">
            <h3>➕ Add Client</h3>
            <p>Register new clients into the system</p>
            <a href="<%=request.getContextPath()%>/addClient.jsp" class="btn">Add Client</a>
        </div>

        <div class="card">
            <h3>👥 View Clients</h3>
            <p>View all registered clients with batch details</p>
            <a href="<%=request.getContextPath()%>/viewClients" class="btn">View Clients</a>
        </div>

    </div>

    <footer>
        © 2026 Zumba Management System | Developed by You
    </footer>
</div>

</body>
</html>
