package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.empresa.entity.Huesped;

public interface HuespedRepository extends JpaRepository<Huesped, Integer> {
}
