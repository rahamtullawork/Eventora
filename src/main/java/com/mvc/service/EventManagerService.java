package com.mvc.service;

import java.util.List;

import org.jspecify.annotations.Nullable;
import org.springframework.stereotype.Service;

import com.mvc.dao.EventManagerRepository;
import com.mvc.model.EventManager;

@Service
public class EventManagerService {

	private EventManagerRepository managerRepository;

	public EventManagerService(EventManagerRepository managerRepository) {
		super();
		this.managerRepository = managerRepository;
	}

	public EventManager checkUser(String email, String password) {
		// TODO Auto-generated method stub
		return managerRepository.findByEmailAndPassword(email, password).orElse(new EventManager());
	}

	public List<EventManager> getAllManagers() {
		// TODO Auto-generated method stub
		return managerRepository.findAll();
	}

	public EventManager addEventManager(EventManager manager) {
		return managerRepository.save(manager);
	}

	public EventManager getManagerById(int id) {
		// TODO Auto-generated method stub
		return managerRepository.findById(id).orElse(new EventManager());
	}

	public void updateManager(EventManager manager) {
		managerRepository.save(manager);

	}

	public void deleteManager(int id) {

		EventManager manager = managerRepository.findById(id).orElse(new EventManager());

		if (manager.getId() == 0) {
			return;
		}

		managerRepository.delete(manager);
	}

}
