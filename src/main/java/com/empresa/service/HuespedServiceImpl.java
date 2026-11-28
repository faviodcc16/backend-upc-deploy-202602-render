package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Huesped;
import com.empresa.repository.HuespedRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class HuespedServiceImpl implements HuespedService {

    private final HuespedRepository repository;

    @Override
    public List<Huesped> listaHuesped() {
        return repository.findAll();
    }

    @Override
    public Huesped insertaActualizaHuesped(Huesped obj) {
        if (obj.getEstado() == null) {
            obj.setEstado("1");
        }
        return repository.save(obj);
    }

    @Override
    public Optional<Huesped> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaHuesped(int id) {
        repository.deleteById(id);
    }
}
