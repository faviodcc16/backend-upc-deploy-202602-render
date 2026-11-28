package com.empresa.service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.PagoServicio;
import com.empresa.repository.PagoServicioRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PagoServicioServiceImpl implements PagoServicioService {

    private final PagoServicioRepository repository;

    @Override
    public List<PagoServicio> listaPagoServicio() {
        return repository.findAll();
    }

    @Override
    public PagoServicio insertaActualizaPagoServicio(PagoServicio obj) {
        if (obj.getFechaPago() == null) {
            obj.setFechaPago(LocalDateTime.now());
        }
        return repository.save(obj);
    }

    @Override
    public Optional<PagoServicio> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaPagoServicio(int id) {
        repository.deleteById(id);
    }
}
