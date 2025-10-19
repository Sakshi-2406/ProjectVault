<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Project | ProjectVault</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .form-container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            width: 90%;
            max-width: 500px;
        }

        h2 {
            text-align: center;
            color: #1B3C53;
            margin-bottom: 25px;
        }

        form label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #333;
        }

        form input, form select {
            width: 100%;
            padding: 10px 12px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }

        form button {
            background-color: #1B3C53;
            color: white;
            border: none;
            padding: 12px;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
            width: 100%;
            transition: background-color 0.3s, transform 0.2s;
        }

        form button:hover {
            background-color: #456882;
            transform: scale(1.02);
        }

        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #1B3C53;
        }

        a:hover {
            text-decoration: underline;
        }

        @media (max-width: 400px) {
            .form-container {
                padding: 20px;
            }

            form button {
                font-size: 16px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>

    <div class="form-container">
        <h2>Add New Project</h2>
        <% String msg =(String) request.getAttribute("message");
        if(msg != null) { %>
        <p style="color: green; text-align:center;"><%= msg %></p>
 <% }
        %>
        <form action="add" method="post">
            <label for="name">Project Name:</label>
            <input type="text" id="name" name="name" required>

            <label for="client">Client Name:</label>
            <input type="text" id="client" name="client" required>

            <label for="startDate">Start Date:</label>
            <input type="date" id="startDate" name="startDate" required>

            <label for="endDate">End Date:</label>
            <input type="date" id="endDate" name="endDate" required>

            <label for="status">Status:</label>
            <select id="status" name="status" required>
                <option value="">--Select Status--</option>
                <option value="Not Started">Not Started</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>

            <button type="submit">Add Project</button>
        </form>
        <a href="index.jsp">Back to Home</a>
    </div>

</body>
</html>
