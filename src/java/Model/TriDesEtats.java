/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.util.Comparator;

/**
 *
 * @author hp
 */
public class TriDesEtats implements Comparator<CommandeModel>{

    @Override
    public int compare(CommandeModel o1, CommandeModel o2) {
        return o1.getEtat().compareTo(o2.getEtat());
    }
    
}

