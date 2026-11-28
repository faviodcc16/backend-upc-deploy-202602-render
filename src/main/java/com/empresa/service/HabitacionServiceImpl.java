package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Habitacion;
import com.empresa.repository.HabitacionRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class HabitacionServiceImpl implements HabitacionService {

    private final HabitacionRepository repository;

    @Override
    public List<Habitacion> listaHabitacion() {
        return repository.findAll();
    }

    @Override
    public Habitacion insertaActualizaHabitacion(Habitacion obj) {
        return repository.save(obj);
    }

    @Override
    public Optional<Habitacion> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaHabitacion(int id) {
        repository.deleteById(id);
    }
}
