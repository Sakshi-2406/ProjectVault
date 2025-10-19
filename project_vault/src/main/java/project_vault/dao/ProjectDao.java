package project_vault.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;

import project_vault.dto.Project;

public class ProjectDao {
EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("dev");
EntityManager entityManager = entityManagerFactory.createEntityManager();
EntityTransaction entityTransaction = entityManager.getTransaction();

public String add(Project project) {
	entityTransaction.begin();
	entityManager.persist(project);
	entityTransaction.commit();
	return "Project added Successfully";
}
public Object findbyid(int id) {
	Project project = entityManager.find(Project.class, id);
	if(project==null) {
		return "no Data found with id";
	}
	else {
		return project;
	}
}
public List<Project> findall() {
	Query q = entityManager.createQuery("select a from Project a");
	List<Project> list=q.getResultList();
	return list;
}
public String deletebyid(int id) {
	Project project = entityManager.find(Project.class, id);
	if(project==null) {
		return "no data found with id";
	}
	else {
		entityTransaction.begin();
		entityManager.remove(project);
		entityTransaction.commit();
		return "Data deleted Successfully";
	}
}
public String deleteall() {
	Query q = entityManager.createQuery("select a from Project a");
	List<Project> list=q.getResultList();
	if(list.isEmpty()) {
		return "no data found";
	}
	else {
		for(Project p:list) {
			entityTransaction.begin();
			entityManager.remove(p);
			entityTransaction.commit();
		}
		return "data deleted";
	}
}
}
