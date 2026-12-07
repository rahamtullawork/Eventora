package com.mvc.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.mvc.dao.EventRepository;
import com.mvc.model.Event;

@Service
public class EventService {
	
	private EventRepository repository;
	

	public EventService(EventRepository repository) {
		super();
		this.repository = repository;
	}


	public Event saveEvent(Event event) {
		// TODO Auto-generated method stub
		return repository.save(event);
	}


	public List<Event> getAllEvents() {
		// TODO Auto-generated method stub
		return repository.findAll();
	}
	
	public Event loadEvent(int id) {
		return repository.findById(id).orElse(new Event());
	}


	public Event assignManager(int eventId, String managerEmail) {
		Event event = repository.findById(eventId).orElse(new Event());
		
		if(event.getEventId() !=0) {
			event.setManagerEmail(managerEmail);
			return repository.save(event);
		}
		
		return event;
	}


	public Event deleteEvent(int id) {
		Event event = repository.findById(id).orElse(new Event());
		
		if(event.getEventId() != 0) {
			repository.delete(event);
		}
		
		return event;
	}


	public List<Event> getEventsByManager(String email) {
		// TODO Auto-generated method stub
		return repository.findByManagerEmail(email);
	}

}
