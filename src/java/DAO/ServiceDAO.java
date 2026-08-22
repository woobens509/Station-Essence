/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package DAO;
import java.util.List;
//import javafx.collections.ObservableList;
/**
 *
 * @author hp
 */
public interface ServiceDAO<T> {
    void enregistrer(T e);
    void modifier(T e);
    List<T> afficher();
    void ajouterG(T e);
    void ajouterD(T e);
    void retirerG(T e);
    void retirerD(T e);
    void supprimer(T e);
    void modifierUtG(T e);
    void modifierUtD(T e);
    List<T> rechercherCritere(String critere);
}
