package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.empresa.entity.Estancia;

public interface EstanciaRepository extends JpaRepository<Estancia, Integer> {
}
