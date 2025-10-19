package project_vault.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import project_vault.dao.ProjectDao;
import project_vault.dto.Project;
@WebServlet("/add")
public class Add extends HttpServlet{
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	String name=req.getParameter("name");
	String client=req.getParameter("client");
	String startDate=req.getParameter("startDate");
	String endDate=req.getParameter("endDate");
	String status=req.getParameter("status");
	Project project = new Project();
	project.setName(name);
	project.setClient(client);
	project.setStartDate(startDate);
	project.setEndDate(endDate);
	project.setStatus(status);
	System.out.println(project);
	ProjectDao projectDao = new ProjectDao();
	String msg = projectDao.add(project);
	req.setAttribute("message", msg);
	RequestDispatcher r = req.getRequestDispatcher("add.jsp");
	r.forward(req, resp);
		

}
}
