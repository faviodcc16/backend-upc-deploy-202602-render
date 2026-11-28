package com.empresa.service;

import java.util.List;
import java.util.Optional;

import com.empresa.entity.PagoServicio;

public interface PagoServicioService {
    List<PagoServicio> listaPagoServicio();
    PagoServicio insertaActualizaPagoServicio(PagoServicio obj);
    Optional<PagoServicio> buscaPorId(int id);
    void eliminaPagoServicio(int id);
}
