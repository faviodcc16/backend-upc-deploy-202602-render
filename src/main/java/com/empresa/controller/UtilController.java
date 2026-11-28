package com.empresa.controller;

import java.util.List;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.dto.UsuarioResponseDto;
import com.empresa.entity.DataCatalogo;
import com.empresa.entity.Estancia;
import com.empresa.entity.Habitacion;
import com.empresa.entity.Huesped;
import com.empresa.entity.Reserva;
import com.empresa.service.DataCatalogoService;
import com.empresa.service.EstanciaService;
import com.empresa.service.HabitacionService;
import com.empresa.service.HuespedService;
import com.empresa.service.ReservaService;
import com.empresa.service.UsuarioService;
import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/util")
@RequiredArgsConstructor
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
public class UtilController {

	private final DataCatalogoService dataCatalogoService;
	private final UsuarioService usuarioService;
	private final HuespedService huespedService;
	private final HabitacionService habitacionService;
	private final ReservaService reservaService;
	private final EstanciaService estanciaService;

	// ---------------------------------------------------------------
	// Combos de claves foraneas hacia otras tablas
	// ---------------------------------------------------------------

	// Huesped (idUsuario)
	@GetMapping("/listaUsuarios")
	@ResponseBody
	public List<UsuarioResponseDto> listaUsuarios() {
		return usuarioService.listaUsuarios();
	}

	// Reserva (idHuesped)
	@GetMapping("/listaHuespedes")
	@ResponseBody
	public List<Huesped> listaHuespedes() {
		return huespedService.listaHuesped();
	}

	// Reserva (idHabitacion)
	@GetMapping("/listaHabitaciones")
	@ResponseBody
	public List<Habitacion> listaHabitaciones() {
		return habitacionService.listaHabitacion();
	}

	// Estancia (idReserva)
	@GetMapping("/listaReservas")
	@ResponseBody
	public List<Reserva> listaReservas() {
		return reservaService.listaReserva();
	}

	// PagoServicio (idEstancia)
	@GetMapping("/listaEstancias")
	@ResponseBody
	public List<Estancia> listaEstancias() {
		return estanciaService.listaEstancia();
	}

	// ---------------------------------------------------------------
	// Combos de claves foraneas hacia datacatalogo
	// ---------------------------------------------------------------

	// Habitacion (idTipoHabitacion)
	@GetMapping("/listaTipoHabitacion")
	@ResponseBody
	public List<DataCatalogo> listaTipoHabitacion() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_01_TIPO_HABITACION);
	}

	// Habitacion (idEstadoHabitacion)
	@GetMapping("/listaEstadoHabitacion")
	@ResponseBody
	public List<DataCatalogo> listaEstadoHabitacion() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_02_ESTADO_HABITACION);
	}

	// Reserva (idEstadoReserva)
	@GetMapping("/listaEstadoReserva")
	@ResponseBody
	public List<DataCatalogo> listaEstadoReserva() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_03_ESTADO_RESERVA);
	}

	// PagoServicio (idMetodoPago)
	@GetMapping("/listaMetodoPago")
	@ResponseBody
	public List<DataCatalogo> listaMetodoPago() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_04_METODO_PAGO);
	}

	// PagoServicio (idTipoServicio)
	@GetMapping("/listaTipoServicioHotel")
	@ResponseBody
	public List<DataCatalogo> listaTipoServicioHotel() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_05_TIPO_SERVICIO_HOTEL);
	}

	// Estancia (idEstadoEstancia)
	@GetMapping("/listaEstadoEstancia")
	@ResponseBody
	public List<DataCatalogo> listaEstadoEstancia() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_06_ESTADO_ESTANCIA);
	}

	// Huesped (idTipoHuesped)
	@GetMapping("/listaTipoHuesped")
	@ResponseBody
	public List<DataCatalogo> listaTipoHuesped() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_07_TIPO_HUESPED);
	}
}
