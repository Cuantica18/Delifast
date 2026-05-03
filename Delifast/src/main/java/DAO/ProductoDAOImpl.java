package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import conexion.Conexion;
import models.CarritoItem;
import models.Producto;

public class ProductoDAOImpl implements ProductoDAO {

	@Override
	public List<Producto> listar() {
	    List<Producto> lista = new ArrayList<>();

	    String sql = "SELECT id, nombre, precio, stock, imagen, categoria, vendidos FROM productos";

	    try (Connection cn = Conexion.obtenerConexion();
	         PreparedStatement ps = cn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Producto p = new Producto();
	            p.setProductoId(rs.getInt("id")); 
	            p.setNombre(rs.getString("nombre"));
	            p.setPrecio(rs.getDouble("precio"));
	            p.setStock(rs.getInt("stock"));
	            p.setImagen(rs.getString("imagen"));
	            p.setCategoria(rs.getString("categoria"));

	            
	            p.setVendidos(rs.getInt("vendidos"));

	            lista.add(p);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return lista;
	}
	@Override
	public void actualizar(Producto p) {
	    String sql = "UPDATE productos SET nombre=?, precio=?, stock=? WHERE id=?";

	    try (Connection cn = Conexion.obtenerConexion();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setString(1, p.getNombre());
	        ps.setDouble(2, p.getPrecio());
	        ps.setInt(3, p.getStock());
	        ps.setInt(4, p.getProductoId());

	        ps.executeUpdate();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	@Override
	public Producto obtenerProducto(int id) {
	    Producto p = null;

	    String sql = "SELECT * FROM productos WHERE id = ?";

	    try (Connection cn = Conexion.obtenerConexion();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setInt(1, id);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            p = new Producto();
	            p.setProductoId(rs.getInt("id"));
	            p.setNombre(rs.getString("nombre"));
	            p.setPrecio(rs.getDouble("precio"));
	            p.setStock(rs.getInt("stock"));
	            p.setImagen(rs.getString("imagen"));
	            p.setCategoria(rs.getString("categoria"));
	            p.setVendidos(rs.getInt("vendidos"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return p;
	}

    @Override
    public void insertar(Producto p) {
        String sql = "INSERT INTO productos(nombre, precio, stock, imagen, categoria) VALUES (?, ?, ?, ?, ?)";
        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            
            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setInt(3, p.getStock());
            ps.setString(4, p.getImagen());
            ps.setString(5, p.getCategoria());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public boolean reducirStock(int id, int cantidad) {

        String sql = "UPDATE productos " + "SET stock = stock - ?, vendidos = vendidos + ? " +
                     "WHERE id = ? AND stock >= ?";

        try (Connection cn = Conexion.obtenerConexion(); 
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, cantidad);
            ps.setInt(2, cantidad);
            ps.setInt(3, id);
            ps.setInt(4, cantidad); 
            int filas = ps.executeUpdate();

            if (filas > 0) {
                System.out.println("Venta realizada");
                return true;
            } else {
                System.out.println("Stock insuficiente");
                return false;
            }

        } catch (Exception e) { 
            e.printStackTrace(); 
        }

        return false;
    }
    @Override
    public void eliminar(int id) {
        String sql = "DELETE FROM productos WHERE id = ?";
        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public CarritoItem obtenerPorId(int id) {
        CarritoItem item = null;
        String sql = "SELECT id, nombre, precio FROM productos WHERE id = ?";
        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    item = new CarritoItem();
                    item.setId(rs.getInt("id"));
                    item.setNombre(rs.getString("nombre"));
                    item.setPrecio(rs.getDouble("precio"));
                    item.setCantidad(1); 
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return item;
    }
}