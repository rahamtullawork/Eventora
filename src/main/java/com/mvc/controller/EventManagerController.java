package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.EventManager;
import com.mvc.service.EventManagerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class EventManagerController {
	private EventManagerService managerService;

	public EventManagerController(EventManagerService managerService) {
		super();
		this.managerService = managerService;
	}

	@RequestMapping("/login")
	public ModelAndView userLogin(@RequestParam String email, @RequestParam String password, HttpSession session) {
		EventManager obj = managerService.checkUser(email, password);
		ModelAndView mv;
		if (obj.getUserRole().equalsIgnoreCase("admin")) {
			mv = new ModelAndView("admin.jsp");
			session.setAttribute("email", obj.getEmail());
			session.setAttribute("role", obj.getUserRole().toLowerCase());
		} else if (obj.getUserRole().equalsIgnoreCase("manager")) {
			mv = new ModelAndView("eventmanager.jsp");
			session.setAttribute("email", obj.getEmail());
			session.setAttribute("role", obj.getUserRole().toLowerCase());
		} else {
			mv = new ModelAndView("login.jsp");
		}

		return mv;
	}

	@RequestMapping("/logout")
	public ModelAndView logout(HttpSession session) {

		session.invalidate();

		return new ModelAndView("login.jsp");
	}

	@RequestMapping("findAllManagers")
	public ModelAndView getAllManagers() {
		List<EventManager> managerList = managerService.getAllManagers();
		ModelAndView mv = new ModelAndView("viewManagers.jsp");
		mv.addObject("managerList", managerList);
		return mv;
	}

	@RequestMapping("/addEventManager")
	public ModelAndView addEventManager(@ModelAttribute EventManager manager, HttpSession session) {

		manager.setUserRole("manager");

		EventManager eventManager = managerService.addEventManager(manager);

		if (eventManager != null && eventManager.getId() != 0) {
			session.setAttribute("status", "success");
			session.setAttribute("message", "Event manager added successfully!");
		} else {
			session.setAttribute("status", "error");
			session.setAttribute("message", "Error adding event manager!");
		}

		return new ModelAndView("findAllManagers");
	}

	@RequestMapping("/getManager")
	public ModelAndView getManager(@RequestParam int id) {

		EventManager manager = managerService.getManagerById(id);
		ModelAndView mv;

		if (manager.getId() != 0) {
			mv = new ModelAndView("editManager.jsp");
			mv.addObject("manager", manager);
		} else {
			mv = new ModelAndView("findAllManagers");
		}
		return mv;
	}

	@RequestMapping("/updateManager")
	public ModelAndView updateManager(@ModelAttribute EventManager manager, HttpSession session) {

		EventManager existingManager = managerService.getManagerById(manager.getId());

		if (existingManager != null && existingManager.getId() != 0) {
			manager.setPassword(existingManager.getPassword());
			manager.setUserRole(existingManager.getUserRole());

			managerService.updateManager(manager);

			session.setAttribute("status", "success");
			session.setAttribute("message", "Event manager updated successfully!");
		} else {
			session.setAttribute("status", "error");
			session.setAttribute("message", "Error updating event manager!");
		}

		return new ModelAndView("findAllManagers");
	}

	@RequestMapping("/deleteManager")
	public ModelAndView deleteManager(@RequestParam int id, HttpSession session) {

		if (!"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
			return new ModelAndView("login.jsp");
		}

		try {
			managerService.deleteManager(id);
			session.setAttribute("status", "success");
			session.setAttribute("message", "Event manager deleted successfully!");
		} catch (Exception e) {
			session.setAttribute("status", "error");
			session.setAttribute("message", "Error deleting event manager!");
		}

		return new ModelAndView("findAllManagers");
	}

}
