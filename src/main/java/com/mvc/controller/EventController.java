package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Event;
import com.mvc.model.EventManager;
import com.mvc.service.EventManagerService;
import com.mvc.service.EventService;

import jakarta.servlet.http.HttpSession;

@Controller
public class EventController {
	private EventService service;
	private EventManagerService managerService;

	public EventController(EventService service, EventManagerService managerService) {
		super();
		this.service = service;
		this.managerService = managerService;
	}

	@RequestMapping("/registerEvent")
	public ModelAndView registerEvent(@ModelAttribute Event event) {

		Event obj = service.saveEvent(event);

		ModelAndView mv = new ModelAndView("registerEvent.jsp");

		if (obj != null) {
			mv.addObject("status", "Event registered Successfully...........");
		} else {
			mv.addObject("status", "Error in registering the Event...........");
		}

		return mv;
	}

	@RequestMapping("/findAllEvents")
	public ModelAndView findAllEvents() {
		List<Event> eventList = service.getAllEvents();
		ModelAndView mv = new ModelAndView("viewEvents.jsp");
		mv.addObject("eventList", eventList);

		return mv;
	}

	@RequestMapping("/saveEvent")
    public ModelAndView saveEvent(@ModelAttribute Event event, HttpSession session) {
        String role = (String) session.getAttribute("role");
        event.setManagerEmail((String) session.getAttribute("email"));
        
        Event obj = service.saveEvent(event);
        
        ModelAndView mv;
        if ("admin".equalsIgnoreCase(role)) {
            mv = new ModelAndView("findAllEvents");
        } else {
            mv = new ModelAndView("findMyEvents");
        }

        if (obj != null) {
            session.setAttribute("status", "success");
            session.setAttribute("message", "Event registered successfully!");
        } else {
            session.setAttribute("status", "error");
            session.setAttribute("message", "Error in registering the event.");
        }

        return mv;
    }

	@RequestMapping("/loadEvent")
	public ModelAndView loadEvent(@RequestParam int id) {
		Event event = service.loadEvent(id);

		ModelAndView mv = new ModelAndView("editEvent.jsp");

		if (event.getEventId() != 0) {
			mv.addObject("event", event);
			System.out.println(event.getClientName());
		} else {
			mv = new ModelAndView("findAllEvents");
			mv.addObject("status", "Event not found");
		}

		return mv;

	}
	@RequestMapping("/updateEvent")
    public ModelAndView updateEvent(@ModelAttribute Event event, HttpSession session) {
        if("manager".equalsIgnoreCase((String) session.getAttribute("role"))) {
            event.setManagerEmail((String) session.getAttribute("email"));
        }
        Event updatedEvent = service.saveEvent(event);
        String role = (String) session.getAttribute("role");

        ModelAndView mv;
        if ("admin".equalsIgnoreCase(role)) {
            mv = new ModelAndView("findAllEvents");
        } else {
            mv = new ModelAndView("findMyEvents");
        }

        if (updatedEvent != null) {
            session.setAttribute("status", "success");
            session.setAttribute("message", "Event updated successfully!");
        } else {
            session.setAttribute("status", "error");
            session.setAttribute("message", "Error updating event!");
        }

        return mv;
    }

	@RequestMapping("/loadAssignEvent")
	public ModelAndView loadAssignEvent(@RequestParam int id, HttpSession session) {
		if (!"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
			return new ModelAndView("login.jsp");
		}

		ModelAndView mv = new ModelAndView("assignEvent.jsp");
		List<EventManager> managersList = managerService.getAllManagers();
		mv.addObject("managers", managersList);
		mv.addObject("events", service.getAllEvents());

		return mv;
	}

	@RequestMapping("/assignEvent")
	public ModelAndView assignEvent(@RequestParam String managerEmail, @RequestParam int eventId, HttpSession session) {
		if (!"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
			return new ModelAndView("login.jsp");
		}

		Event updateEvent = service.assignManager(eventId, managerEmail);

		if (updateEvent != null && updateEvent.getEventId() != 0) {
			session.setAttribute("status", "success");
			session.setAttribute("message", "Event assigned successfully!");
		} else {
			session.setAttribute("status", "error");
			session.setAttribute("message", "Error assigning event!");
		}

		return new ModelAndView("findAllEvents");
	}

	@RequestMapping("/delete")
	public ModelAndView deleteEvent(@RequestParam int id, HttpSession session) {

		String role = (String) session.getAttribute("role");
		System.out.println(role);
		ModelAndView mv;
		if (!"admin".equalsIgnoreCase(role) && !"manager".equalsIgnoreCase(role)) {
			return new ModelAndView("login.jsp");
		}

		Event deletedEvent = service.deleteEvent(id);

		if (deletedEvent != null && deletedEvent.getEventId() != 0) {
			session.setAttribute("status", "success");
			session.setAttribute("message", "Event deleted successfully!");
		} else {
			session.setAttribute("status", "error");
			session.setAttribute("message", "Error deleting event or event not found!");
		}

		if ("admin".equalsIgnoreCase(role)) {
			mv = new ModelAndView("findAllEvents");
		} else {
			mv = new ModelAndView("findMyEvents");
		}
		return mv;
	}
	
	@RequestMapping("/findMyEvents")
	public ModelAndView findMyEvents(HttpSession session) {
		String email =  (String) session.getAttribute("email");
		if(email == null) {
			return new ModelAndView("login.jsp");
		}
		List<Event> eventList = service.getEventsByManager(email);
		ModelAndView mv = new ModelAndView("viewEvents.jsp");
		mv.addObject("eventList", eventList);

		return mv;
	}
}
