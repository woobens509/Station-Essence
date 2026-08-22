/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.time.LocalDate;
import java.util.Comparator;
import java.util.Random;

/**
 *
 * @author hp
 */
public class CommandeModel {
    private String id;
    private double qteG;
    private double qteD;
    private LocalDate dateC;
    private String etat;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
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

    public LocalDate getDateC() {
        return dateC;
    }

    public void setDateC(LocalDate dateC) {
        this.dateC = dateC;
    }

    public String getEtat() {
        return etat;
    }

    public void setEtat(String etat) {
        this.etat = etat;
    }
    
     public String RandomId() {
        Random random = new Random();
        int max = 9999;
        int min = 1000;
        String id = "" + random.nextInt(max - min + 1) + min;
        return id;
    }
}
