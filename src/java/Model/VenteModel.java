/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.time.LocalDate;
import java.util.Random;

/**
 *
 * @author hp
 */
public class VenteModel {
    private String id;
    private String station;
    private double qteGC;
    private double qteDC;
    private LocalDate date;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getStation() {
        return station;
    }

    public void setStation(String station) {
        this.station = station;
    }

    public double getQteGC() {
        return qteGC;
    }

    public void setQteGC(double qteGC) {
        this.qteGC = qteGC;
    }

    public double getQteDC() {
        return qteDC;
    }

    public void setQteDC(double qteDC) {
        this.qteDC = qteDC;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }
    
    public String RandomId() {
        Random random = new Random();
        int max = 9999;
        int min = 1000;
        String id = "" + random.nextInt(max - min + 1) + min;
        return id;
    }
}
