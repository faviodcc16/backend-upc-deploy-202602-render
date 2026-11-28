package com.empresa.service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Reserva;
import com.empresa.repository.ReservaRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class ReservaServiceImpl implements ReservaService {

    private final ReservaRepository repository;

    @Override
    public List<Reserva> listaReserva() {
        return repository.findAll();
    }

    @Override
    public Reserva insertaActualizaReserva(Reserva obj) {
        if (obj.getFechaReserva() == null) {
            obj.setFechaReserva(LocalDateTime.now());
        }
        return repository.save(obj);
    }

    @Override
    public Optional<Reserva> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaReserva(int id) {
        repository.deleteById(id);
    }
}
