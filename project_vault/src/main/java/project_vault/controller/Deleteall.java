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
@WebServlet("/deleteall")
public class Deleteall extends HttpServlet {
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	ProjectDao projectDao = new ProjectDao();
	String msg=projectDao.deleteall();
	req.setAttribute("msg", msg);
	RequestDispatcher r = req.getRequestDispatcher("display_project.jsp");
	r.forward(req, resp);
	};
}

