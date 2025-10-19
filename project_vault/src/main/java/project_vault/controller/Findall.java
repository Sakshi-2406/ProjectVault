package project_vault.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import project_vault.dao.ProjectDao;
import project_vault.dto.Project;
@WebServlet("/findall")
public class Findall extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	ProjectDao projectDao = new ProjectDao();
	List<Project> list=projectDao.findall();
	req.setAttribute("Objects", list);
	RequestDispatcher r = req.getRequestDispatcher("display_project.jsp");
	r.forward(req, resp);
}
}
