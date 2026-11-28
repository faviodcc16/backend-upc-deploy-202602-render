package com.empresa.entity;

import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import jakarta.persistence.*;
import lombok.*;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "estancia")
public class Estancia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idEstancia")
    private Integer idEstancia;

    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler" })
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idReserva", nullable = false)
    private Reserva reserva;

    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler" })
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idEstadoEstancia", nullable = false)
    private DataCatalogo estadoEstancia;

    @Column(name = "checkInReal")
    private LocalDateTime checkInReal;

    @Column(name = "checkOutReal")
    private LocalDateTime checkOutReal;

    @Column(name = "observaciones", columnDefinition = "TEXT")
    private String observaciones;
}
