package DAO;

import java.util.List;
import models.Producto;
import models.CarritoItem;

public interface ProductoDAO {
    List<Producto> listar();
    void insertar(Producto p);
    void actualizar(Producto p);        
    void eliminar(int id);
    Producto obtenerProducto(int id);   

    boolean reducirStock(int id, int cantidad);
    CarritoItem obtenerPorId(int id);   
}