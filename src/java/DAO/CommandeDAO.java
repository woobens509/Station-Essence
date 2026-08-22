/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import DBConnection.DBConnection;
import Model.CommandeModel;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author hp
 */
public class CommandeDAO implements ServiceDAO<CommandeModel> {
    Connection con=null;
    PreparedStatement ps=null;
    ResultSet rs=null;
    CommandeModel comM=new CommandeModel();
    boolean testEnrCom=false;

    public boolean isTestEnrCom() {
        return testEnrCom;
    }

    public void setTestEnrCom(boolean testEnrCom) {
        this.testEnrCom = testEnrCom;
    }
    
    @Override
    public void enregistrer(CommandeModel e) {
       String requete="INSERT INTO Commande VALUES (?,?,?,?,?)";
       con=DBConnection.connecter();
       
        try {
            ps=con.prepareStatement(requete);
            ps.setString(1,e.RandomId());
            ps.setDouble(2,e.getQteG());
            ps.setDouble(3, e.getQteD());
            ps.setString(4,e.getDateC().format(DateTimeFormatter.ofPattern("yyyy/MM/dd")));
            ps.setString(5, e.getEtat());
            
            int n=ps.executeUpdate();
            if(n>0)
                this.setTestEnrCom(true);
            else
                this.setTestEnrCom(false);
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void modifier(CommandeModel e) {
        String requete="UPDATE Commande SET etat=? WHERE id=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            ps.setString(1, e.getEtat());
            ps.setString(2, e.getId());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }

    @Override
    public List<CommandeModel> afficher() {
       List<CommandeModel> liste=new ArrayList<>();
       CommandeModel com=null;
       
       String requete="SELECT * FROM COMMANDE";
       
       con=DBConnection.connecter();
       
        try {
            ps=con.prepareStatement(requete);
            rs=ps.executeQuery();
            while(rs.next()){
                com=new CommandeModel();
                com.setId(rs.getString(1));
                com.setQteG(rs.getDouble(2));
                com.setQteD(rs.getDouble(3));
                com.setDateC(LocalDate.parse(rs.getString(4), DateTimeFormatter.ofPattern("yyyy/MM/dd")));
                com.setEtat(rs.getString(5));
                liste.add(com);
            }

            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return liste;
    }

    @Override
    public void ajouterG(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void ajouterD(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void retirerG(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void retirerD(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void supprimer(CommandeModel e) {
        String requete="DELETE FROM Commande WHERE etat=?";
        
        con=DBConnection.connecter();
        
        try {
            ps=con.prepareStatement(requete);
            
            ps.setString(1, e.getEtat());
            
            ps.executeUpdate();
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void modifierUtG(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void modifierUtD(CommandeModel t) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public List<CommandeModel> rechercherCritere(String critere) {
        CommandeModel com=null;
        
        List<CommandeModel> l= new ArrayList<>();
        String requete="SELECT * FROM COMMANDE WHERE ID LIKE ? OR ETAT LIKE ? OR QTEG LIKE ? OR QTED LIKE ? OR DATEC LIKE ? ";
        
        con=DBConnection.connecter();
        
        
        try {
            ps=con.prepareStatement(requete);
            
            critere="%"+critere+"%";
        
            ps.setString(1, critere);
            ps.setString(2, critere);
            ps.setString(3, critere);
            ps.setString(4, critere);
            ps.setString(5, critere);
            
            rs=ps.executeQuery();
            while(rs.next()){
                com=new CommandeModel();
                com.setId(rs.getString(1));
                com.setQteG(rs.getDouble(2));
                com.setQteD(rs.getDouble(3));
                com.setDateC(LocalDate.parse(rs.getString(4), DateTimeFormatter.ofPattern("yyyy/MM/dd")));
                com.setEtat(rs.getString(5));
                l.add(com);
            }
            
            DBConnection.deconnecter(rs, ps, con);
        } catch (SQLException ex) {
            Logger.getLogger(CommandeDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return l;
    }
    
}
