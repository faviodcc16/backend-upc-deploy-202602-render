package com.empresa.service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Estancia;
import com.empresa.repository.EstanciaRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class EstanciaServiceImpl implements EstanciaService {

    private final EstanciaRepository repository;

    @Override
    public List<Estancia> listaEstancia() {
        return repository.findAll();
    }

    @Override
    public Estancia insertaActualizaEstancia(Estancia obj) {
        if (obj.getCheckInReal() == null) {
            obj.setCheckInReal(LocalDateTime.now());
        }
        return repository.save(obj);
    }

    @Override
    public Optional<Estancia> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaEstancia(int id) {
        repository.deleteById(id);
    }
}
