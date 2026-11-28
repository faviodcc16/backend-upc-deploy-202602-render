package com.empresa.service;

import java.util.List;
import java.util.Optional;

import com.empresa.entity.Habitacion;

public interface HabitacionService {
    List<Habitacion> listaHabitacion();
    Habitacion insertaActualizaHabitacion(Habitacion obj);
    Optional<Habitacion> buscaPorId(int id);
    void eliminaHabitacion(int id);
}
