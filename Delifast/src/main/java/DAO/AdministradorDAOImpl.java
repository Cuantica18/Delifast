package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.Conexion;
import models.Administrador;

public class AdministradorDAOImpl implements AdministradorDAO {

    @Override
    public Administrador validar(String email, String password) {

        Administrador admin = null;

        try {
            Connection con = Conexion.obtenerConexion();

        
            String sql = "SELECT id, email, nombre FROM administrador WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Administrador();
                admin.setId(rs.getInt("id"));
                admin.setEmail(rs.getString("email"));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
   
}