<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Find Project by ID | ProjectVault</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f5f7fa;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        margin: 0;
    }

    h2 {
        color: #1B3C53;
        margin-bottom: 20px;
        text-align: center;
    }

    form {
        background: white;
        padding: 25px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        text-align: center;
    }

    input[type="number"] {
        width: 250px;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        margin-bottom: 15px;
        font-size: 16px;
    }

    button {
        background-color: #1B3C53;
        color: white;
        border: none;
        padding: 10px 18px;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s;
    }

    button:hover {
        background-color: #456882;
    }

    footer {
        margin-top: 40px;
        color: #777;
        font-size: 14px;
    }

    @media (max-width: 600px) {
        form {
            width: 80%;
            padding: 20px;
        }
        input[type="number"] {
            width: 100%;
        }
    }
</style>
</head>
<body>

    <h2>Delete Project by ID</h2>

    <form action="delete" method="post">
        <input type="number" name="id" placeholder="Enter Project ID" required>
        <br>
        <button type="submit">Delete</button>
        <br>
        <a href="index.jsp">Back to Home</a>
    </form>
<% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="message"><%= msg %></div>
    <% 
        }
    %>
    <footer>
        © 2025 ProjectVault | Developed by Sakshi Kulkarni
    </footer>

</body>
</html>