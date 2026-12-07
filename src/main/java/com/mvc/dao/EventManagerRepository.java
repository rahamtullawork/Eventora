package com.mvc.dao;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.mvc.model.EventManager;

@Repository
public interface EventManagerRepository extends JpaRepository<EventManager, Integer> {

	public Optional<EventManager> findByEmailAndPassword(String email, String password);

}
