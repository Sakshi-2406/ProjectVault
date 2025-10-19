package project_vault.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import project_vault.dao.ProjectDao;
@WebServlet("/delete")
public class Deletebyid extends HttpServlet{

@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
	String id = req.getParameter("id");
	int pid=Integer.parseInt(id);
	ProjectDao projectDao = new ProjectDao();
	String msg = projectDao.deletebyid(pid);
	req.setAttribute("msg", msg);
	RequestDispatcher r = req.getRequestDispatcher("deletebyid.jsp");
	r.forward(req, resp);		
}
}
