package DAO;

import java.util.List;
import models.Orden;

public interface OrdenDAO {

    List<Orden> listarTodas();
    void insertarPedido(double total);
    Orden obtenerPorId(int id);
    void eliminar(int id);
    void actualizarEstado(int id, String nuevoEstado);
}