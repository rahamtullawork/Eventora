package com.mvc.dao;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mvc.model.Event;
import com.mvc.model.EventManager;

@Repository
public interface EventRepository extends JpaRepository<Event, Integer>{
	public List<Event> findByManagerEmail(String managerEmail);
}
