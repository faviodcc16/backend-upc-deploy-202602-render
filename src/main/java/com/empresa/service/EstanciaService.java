package com.empresa.service;

import java.util.List;
import java.util.Optional;

import com.empresa.entity.Estancia;

public interface EstanciaService {
    List<Estancia> listaEstancia();
    Estancia insertaActualizaEstancia(Estancia obj);
    Optional<Estancia> buscaPorId(int id);
    void eliminaEstancia(int id);
}
