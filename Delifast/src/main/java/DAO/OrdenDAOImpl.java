package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.Conexion;
import models.Orden;

public class OrdenDAOImpl implements OrdenDAO {

   
    @Override
    public List<Orden> listarTodas() {
        List<Orden> lista = new ArrayList<>();
        String sql = "SELECT id, fecha, total FROM pedido ORDER BY id DESC";

        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Orden o = new Orden();
                o.setId(rs.getInt("id"));
                o.setFecha(rs.getString("fecha"));
                o.setTotal(rs.getDouble("total"));
                lista.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    
    @Override
    public void insertarPedido(double total) {
        String sql = "INSERT INTO pedido(fecha, total) VALUES (NOW(), ?)";

        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setDouble(1, total);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

 
    @Override
    public Orden obtenerPorId(int id) {
        Orden o = null;
        String sql = "SELECT id, fecha, total FROM pedido WHERE id = ?";

        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                o = new Orden();
                o.setId(rs.getInt("id"));
                o.setFecha(rs.getString("fecha"));
                o.setTotal(rs.getDouble("total"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return o;
    }

    
    @Override
    public void eliminar(int id) {
        String sql = "DELETE FROM pedido WHERE id = ?";

        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    
    @Override
    public void actualizarEstado(int id, String estado) {
        String sql = "UPDATE pedido SET estado = ? WHERE id = ?";

        try (Connection cn = Conexion.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setInt(2, id);
            ps.executeUpdate();

        } catch (Exception e) {
            System.out.println("No existe columna estado aún");
        }
    }
}