package models;

public class Producto {

    private int productoId;
    private String nombre;
    private double precio;
    private int stock;
    private String imagen;
    private String categoria;
    private int vendidos;

   
    public Producto() {}

    public int getProductoId() { return productoId;}
    public void setProductoId(int productoId) {this.productoId = productoId;}
    public String getNombre() {return nombre;}
    public void setNombre(String nombre) {this.nombre = nombre;}
    public double getPrecio() {return precio;}
    public void setPrecio(double precio) {this.precio = precio;}
    public int getStock() {return stock;}
    public void setStock(int stock) {this.stock = stock;}   
    public String getImagen() {return imagen;}
    public void setImagen(String imagen) {this.imagen = imagen;}
    public String getCategoria() {return categoria;}
    public void setCategoria(String categoria) {this.categoria = categoria;}
	public int getVendidos() {return vendidos;}
	public void setVendidos(int vendidos) {this.vendidos = vendidos;}
   
}
