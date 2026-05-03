package DAO;

import java.util.List;
import models.Administrador;

public interface UsuarioDAO {
    List<Administrador> listar();
   
	void insertar(Administrador a);
	void actualizar(Administrador a);
	Administrador obtenerPorId(int id);

	void eliminar(int id);
    
}