/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import DBConnection.DBConnection;
import Model.StationModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author hp
 */
public class StationDAO implements ServiceDAO<StationModel>{
    Connection con=null;
    PreparedStatement ps=null;
    ResultSet rs=null;
    StationModel staM=new StationModel();
    private boolean test;

    public boolean isTest() {
        return test;
    }

    public void setTest(boolean test) {
        this.test = test;
    }
    
    
    @Override
    public void enregistrer(StationModel e) {
        String requete="INSERT INTO Station(nom,cptG,cptD) VALUES(?,?,?)";
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setString(1, e.getNom());
            ps.setDouble(2, e.getCptG());
            ps.setDouble(3, e.getCptD());
           
            
            int n=ps.executeUpdate();
            if(n>0)
                this.setTest(true);
            else
                this.setTest(false);
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void modifier(StationModel e) {
       String requete="UPDATE STATION SET CPTG=?, CPTD=? WHERE ID=?";
       con=DBConnection.connecter();
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1, e.getCptG());
            ps.setDouble(2,e.getCptD());
            ps.setInt(3, e.getID());
            
            int n=ps.executeUpdate();
            if(n>0)
                this.setTest(true);
            else
                this.setTest(false);
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<StationModel> afficher() {
        List<StationModel> liste=new ArrayList<>();
        StationModel stm=null;
        
        String requete="SELECT * FROM STATION";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            rs=ps.executeQuery();
            while(rs.next()){
                stm=new StationModel();
                stm.setID(rs.getInt(1));
                stm.setNom(rs.getString(2));
                stm.setCptG(rs.getDouble(3));
                stm.setpUtG(rs.getDouble(4));
                stm.setCptD(rs.getDouble(5));
                stm.setpUtD(rs.getDouble(6));
                stm.setQteG(rs.getDouble(7));
                stm.setQteD(rs.getDouble(8));
                
                liste.add(stm);
                
            }
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return liste;
    }

    @Override
    public void ajouterG(StationModel t) {
        String requete="UPDATE Station SET qteG=qteG+? WHERE id=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getQteG());
            ps.setInt(2, t.getID());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void ajouterD(StationModel t) {
        String requete="UPDATE Station SET qteD=qteD+? WHERE id=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getQteD());
            ps.setInt(2, t.getID());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void retirerG(StationModel t) {
        String requete="UPDATE Station SET qteG=qteG-? WHERE nom=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getQteG());
            ps.setString(2, t.getNom());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void retirerD(StationModel t) {
       String requete="UPDATE Station SET qteD=qteD-? WHERE nom=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getQteD());
             ps.setString(2, t.getNom());
             
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void supprimer(StationModel e) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void modifierUtG(StationModel t) {
        String requete="UPDATE Station SET pUtG=? WHERE nom=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getpUtG());
            ps.setString(2, t.getNom());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void modifierUtD(StationModel t) {
        String requete="UPDATE Station SET pUtD=? WHERE nom=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setDouble(1,t.getpUtD());
             ps.setString(2, t.getNom());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<StationModel> rechercherCritere(String critere) {
        StationModel stm=null;
        List<StationModel> list=new ArrayList<>();
        
        String requete="SELECT * FROM Station WHERE nom LIKE? OR cptG LIKE? OR pUtG LIKE?"
                + " OR cptD LIKE? OR pUtD LIKE? OR qteG LIKE? OR qteD LIKE?";
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            
            critere="%"+critere+"%";
            
            ps.setString(1, critere);
            ps.setString(2,critere);
            ps.setString(3, critere);
            ps.setString(4, critere);
            ps.setString(5,critere);
            ps.setString(6, critere);
            ps.setString(7, critere);
            
            rs=ps.executeQuery();
            while(rs.next()){
                stm=new StationModel();
                stm.setID(rs.getInt(1));
                stm.setNom(rs.getString(2));
                stm.setCptG(rs.getDouble(3));
                stm.setpUtG(rs.getDouble(4));
                stm.setCptD(rs.getDouble(5));
                stm.setpUtD(rs.getDouble(6));
                stm.setQteG(rs.getDouble(7));
                stm.setQteD(rs.getDouble(8));
                
                list.add(stm);
                
            }
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(StationDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
}
