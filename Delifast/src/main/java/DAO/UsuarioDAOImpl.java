package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import conexion.Conexion;
import models.Administrador;

public class UsuarioDAOImpl implements UsuarioDAO {

	@Override
	public List<Administrador> listar() {
	    List<Administrador> lista = new ArrayList<>();
	    String sql = "SELECT id, email, password, nombre FROM administrador";
	    try (Connection con = Conexion.obtenerConexion();
	         PreparedStatement ps = con.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {
	        while (rs.next()) {
	            Administrador a = new Administrador();
	            a.setId(rs.getInt("id"));
	            a.setEmail(rs.getString("email"));
	            a.setPassword(rs.getString("password"));
	            a.setNombre(rs.getString("nombre"));
	            lista.add(a);
	        }
	    } catch (Exception e) { e.printStackTrace(); }
	    return lista;
	}

	@Override
	public void insertar(Administrador a) {
	    String sql = "INSERT INTO administrador (email, password, nombre) VALUES (?, ?, ?)";
	    try (Connection con = Conexion.obtenerConexion();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setString(1, a.getEmail());
	        ps.setString(2, a.getPassword());
	        ps.setString(3, a.getNombre());
	        ps.executeUpdate();
	    } catch (Exception e) { e.printStackTrace(); }
	}

	@Override
	public void actualizar(Administrador a) {
	    String sql = "UPDATE administrador SET email=?, password=?, nombre=? WHERE id=?";
	    try (Connection con = Conexion.obtenerConexion();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setString(1, a.getEmail());
	        ps.setString(2, a.getPassword());
	        ps.setString(3, a.getNombre());
	        ps.setInt(4, a.getId());
	        ps.executeUpdate();
	    } catch (Exception e) { e.printStackTrace(); }
	}

	@Override
	public Administrador obtenerPorId(int id) {
	    Administrador a = null;
	    String sql = "SELECT * FROM administrador WHERE id = ?";
	    try (Connection con = Conexion.obtenerConexion();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setInt(1, id);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            a = new Administrador();
	            a.setId(rs.getInt("id"));
	            a.setEmail(rs.getString("email"));
	            a.setPassword(rs.getString("password"));
	            a.setNombre(rs.getString("nombre"));
	        }
	    } catch (Exception e) { e.printStackTrace(); }
	    return a;
	}
	@Override
	public void eliminar(int id) {
	    String sql = "DELETE FROM administrador WHERE id = ?";
	    try (Connection con = Conexion.obtenerConexion();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        
	        ps.setInt(1, id);
	        ps.executeUpdate();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
}