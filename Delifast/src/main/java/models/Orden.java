package models;

public class Orden {
    private int id;
   
    private double total;
    private String fecha;
   

   public Orden() {  }

   public int getId() {return id;}
   public void setId(int id) {this.id = id;}
   public double getTotal() {return total;}
   public void setTotal(double total) {this.total = total;}
   public String getFecha() {return fecha;}
   public void setFecha(String fecha) {this.fecha = fecha;}

}