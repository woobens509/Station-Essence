/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

/**
 *
 * @author hp
 */
public class StationModel {
    private int ID;
    private String nom;
    private double cptG;
    private double pUtG;
     private double cptD;
    private double pUtD;
    private double qteG;
    private double qteD;

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    
    
    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public double getCptG() {
        return cptG;
    }

    public void setCptG(double cptG) {
        this.cptG = cptG;
    }

    public double getpUtG() {
        return pUtG;
    }

    public void setpUtG(double pUtG) {
        this.pUtG = pUtG;
    }

    public double getCptD() {
        return cptD;
    }

    public void setCptD(double cptD) {
        this.cptD = cptD;
    }

    public double getpUtD() {
        return pUtD;
    }

    public void setpUtD(double pUtD) {
        this.pUtD = pUtD;
    }

    public double getQteG() {
        return qteG;
    }

    public void setQteG(double qteG) {
        this.qteG = qteG;
    }

    public double getQteD() {
        return qteD;
    }

    public void setQteD(double qteD) {
        this.qteD = qteD;
    }
   
}
