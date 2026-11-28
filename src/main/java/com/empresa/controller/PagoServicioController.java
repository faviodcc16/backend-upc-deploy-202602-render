package com.empresa.controller;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.entity.PagoServicio;
import com.empresa.service.PagoServicioService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/pagoServicio")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class PagoServicioController {

    private final PagoServicioService service;

    @GetMapping
    public ResponseEntity<List<PagoServicio>> lista() {
        return ResponseEntity.ok(service.listaPagoServicio());
    }

    @GetMapping("/{id}")
    public ResponseEntity<PagoServicio> buscaPorId(@PathVariable int id) {
        return service.buscaPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<PagoServicio> registra(@RequestBody PagoServicio obj) {
        return ResponseEntity.ok(service.insertaActualizaPagoServicio(obj));
    }

    @PutMapping
    public ResponseEntity<PagoServicio> actualiza(@RequestBody PagoServicio obj) {
        return ResponseEntity.ok(service.insertaActualizaPagoServicio(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaPagoServicio(id);
        return ResponseEntity.ok().build();
    }
}
