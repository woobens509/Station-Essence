/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import DBConnection.DBConnection;
import Model.VenteModel;
import java.util.List;
import java.sql.*;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author hp
 */
public class VenteDAO implements ServiceDAO<VenteModel> {
    Connection con=null;
    PreparedStatement ps=null;
    ResultSet  rs=null;
    private boolean test;

    public boolean isTest() {
        return test;
    }

    public void setTest(boolean test) {
        this.test = test;
    }
    
    @Override
    public void enregistrer(VenteModel e) {
        String requete="INSERT INTO Vente VALUES(?,?,?,?,?)";
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setString(1, e.RandomId());
            ps.setString(2, e.getStation());
            ps.setDouble(3, e.getQteGC());
            ps.setDouble(4, e.getQteDC());
            ps.setString(5, e.getDate().format(DateTimeFormatter.ofPattern("yyyy/MM/dd")));
            int n=ps.executeUpdate();
            if(n>0)
                this.setTest(true);
            else{
                this.setTest(false);
            }
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(VenteDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void modifier(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public List<VenteModel> afficher() {
        List<VenteModel> liste=new ArrayList<>();
       VenteModel vente=null;
       
       String requete="SELECT * FROM Vente";
       
       con=DBConnection.connecter();
       
        try {
            ps=con.prepareStatement(requete);
            rs=ps.executeQuery();
            while(rs.next()){
                vente=new VenteModel();
                vente.setId(rs.getString(1));
                vente.setStation(rs.getString(2));
                vente.setQteGC(rs.getDouble(3));
                vente.setQteDC(rs.getDouble(4));
                vente.setDate(LocalDate.parse(rs.getString(5), DateTimeFormatter.ofPattern("yyyy/MM/dd")));
                liste.add(vente);
            }
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return liste;
    }

    @Override
    public void ajouterG(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void ajouterD(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void retirerG(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void retirerD(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void supprimer(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void modifierUtG(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void modifierUtD(VenteModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public List<VenteModel> rechercherCritere(String critere) {
        List<VenteModel> list=new ArrayList<>();
       VenteModel vente=null;
       
       String requete="SELECT * FROM Vente WHERE id LIKE ? OR station LIKE ? OR qteGC LIKE ? OR qteDC LIKE ? OR date LIKE ? ";
       con=DBConnection.connecter();
       
        try {
            ps=con.prepareStatement(requete);
            critere="%"+critere+"%";
            
            ps.setString(1, critere);
            ps.setString(2,critere);
            ps.setString(3, critere);
            ps.setString(4, critere);
            ps.setString(5, critere);
            
            rs=ps.executeQuery();
            
            while(rs.next()){
                vente=new VenteModel();
                vente.setId(rs.getString(1));
                vente.setStation(rs.getString(2));
                vente.setQteGC(rs.getDouble(3));
                vente.setQteDC(rs.getDouble(4));
                vente.setDate(LocalDate.parse(rs.getString(5), DateTimeFormatter.ofPattern("yyyy/MM/dd")));
                list.add(vente);
            }
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
}
