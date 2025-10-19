package project_vault.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import project_vault.dao.ProjectDao;
@WebServlet("/find")
public class Findbyid extends HttpServlet{
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	String id = req.getParameter("id");
	int pid=Integer.parseInt(id);
	ProjectDao projectDao = new ProjectDao();
	Object result = projectDao.findbyid(pid);
	if(result instanceof String) {
		req.setAttribute("message", result); //if no project found
	}
	else {
		req.setAttribute("project", result);
	}
	RequestDispatcher r = req.getRequestDispatcher("display_project.jsp");
	r.forward(req, resp);
	
}
}
