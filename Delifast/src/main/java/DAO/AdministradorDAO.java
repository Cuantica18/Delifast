package DAO;

import models.Administrador;

public interface AdministradorDAO {
    Administrador validar(String email, String password);
}