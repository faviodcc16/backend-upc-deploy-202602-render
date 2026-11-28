package com.empresa.service;

import java.util.List;
import java.util.Optional;

import com.empresa.entity.Huesped;

public interface HuespedService {
    List<Huesped> listaHuesped();
    Huesped insertaActualizaHuesped(Huesped obj);
    Optional<Huesped> buscaPorId(int id);
    void eliminaHuesped(int id);
}
