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

import com.empresa.entity.Huesped;
import com.empresa.service.HuespedService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/huesped")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class HuespedController {

    private final HuespedService service;

    @GetMapping
    public ResponseEntity<List<Huesped>> lista() {
        return ResponseEntity.ok(service.listaHuesped());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Huesped> buscaPorId(@PathVariable int id) {
        return service.buscaPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Huesped> registra(@RequestBody Huesped obj) {
        return ResponseEntity.ok(service.insertaActualizaHuesped(obj));
    }

    @PutMapping
    public ResponseEntity<Huesped> actualiza(@RequestBody Huesped obj) {
        return ResponseEntity.ok(service.insertaActualizaHuesped(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaHuesped(id);
        return ResponseEntity.ok().build();
    }
}
