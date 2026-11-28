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

import com.empresa.entity.Estancia;
import com.empresa.service.EstanciaService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/estancia")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class EstanciaController {

    private final EstanciaService service;

    @GetMapping
    public ResponseEntity<List<Estancia>> lista() {
        return ResponseEntity.ok(service.listaEstancia());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Estancia> buscaPorId(@PathVariable int id) {
        return service.buscaPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Estancia> registra(@RequestBody Estancia obj) {
        return ResponseEntity.ok(service.insertaActualizaEstancia(obj));
    }

    @PutMapping
    public ResponseEntity<Estancia> actualiza(@RequestBody Estancia obj) {
        return ResponseEntity.ok(service.insertaActualizaEstancia(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaEstancia(id);
        return ResponseEntity.ok().build();
    }
}
