<%@page import="java.util.*" %>
<%@page import="project_vault.dto.Project"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Project Details | ProjectVault</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f5f7fa;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: flex-start;
        min-height: 100vh;
        margin: 0;
        padding: 40px 20px;
    }

    h2 {
        color: #1B3C53;
        margin-bottom: 20px;
        text-align: center;
    }

    .message {
        font-size: 16px;
        padding: 12px 20px;
        border-radius: 8px;
        margin-bottom: 20px;
        text-align: center;
        width: fit-content;
    }

    .success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .error {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    table {
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        border-radius: 8px;
        overflow: hidden;
        width: 90%;
        max-width: 900px;
        margin-bottom: 30px;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 12px;
        text-align: left;
    }

    th {
        background-color: #1B3C53;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    .no-data {
        color: #721c24;
        font-size: 18px;
        background-color: #f8d7da;
        padding: 10px 20px;
        border-radius: 6px;
    }

    a {
        display: inline-block;
        text-decoration: none;
        background-color: #1B3C53;
        color: white;
        padding: 10px 20px;
        border-radius: 5px;
        transition: background-color 0.3s;
    }

    a:hover {
        background-color: #456882;
    }

    @media (max-width: 700px) {
        table {
            width: 100%;
            font-size: 14px;
        }
        th, td {
            padding: 8px;
        }
    }
</style>
</head>
<body>
<h2>Project Details</h2>

<%
    String msg = (String) request.getAttribute("message");
    Project singleProject = (Project) request.getAttribute("project");
    List<Project> projectList = (List<Project>) request.getAttribute("Objects");
%>

<% if (msg != null) { %>
    <div class="message <%= msg.toLowerCase().contains("no") || msg.toLowerCase().contains("not") ? "error" : "success" %>">
        <%= msg %>
    </div>
<% } %>

<% if (singleProject != null) { %>
    <table>
        <tr><th>ID</th><td><%= singleProject.getId() %></td></tr>
        <tr><th>Name</th><td><%= singleProject.getName() %></td></tr>
        <tr><th>Client</th><td><%= singleProject.getClient() %></td></tr>
        <tr><th>Start Date</th><td><%= singleProject.getStartDate() %></td></tr>
        <tr><th>End Date</th><td><%= singleProject.getEndDate() %></td></tr>
        <tr><th>Status</th><td><%= singleProject.getStatus() %></td></tr>
    </table>

<% } else if (projectList != null && !projectList.isEmpty()) { %>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Client</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Status</th>
        </tr>
        <% for (Project p : projectList) { %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getClient() %></td>
                <td><%= p.getStartDate() %></td>
                <td><%= p.getEndDate() %></td>
                <td><%= p.getStatus() %></td>
            </tr>
        <% } %>
    </table>
<% } else if (msg == null) { %>
    <p class="no-data">No project data available.</p>
<% } %>

<a href="index.jsp">Back to Home</a>

</body>
</html>
