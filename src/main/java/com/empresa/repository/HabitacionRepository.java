package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.empresa.entity.Habitacion;

public interface HabitacionRepository extends JpaRepository<Habitacion, Integer> {
}
