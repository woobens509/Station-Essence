<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>

<html>
    <body>
        <%!
            StationModel station=new StationModel();
            StationDAO statD=new StationDAO();
            DecimalFormat df=new DecimalFormat("#.##");
        %>   
        <%
            String nom1=(String)session.getAttribute("nom");
            if(nom1==null)
                response.sendRedirect("/ProjetWeb");
        %>
        <%  
            String nom=request.getParameter("nom");
            double cptG=Double.parseDouble(request.getParameter("cptG"));
            double cptD=Double.parseDouble((request.getParameter("cptD")));

            String t1=df.format(cptG);
            String t2=df.format(cptD);


                station.setNom(nom);
                station.setCptG(Double.parseDouble(t1));
                station.setCptD(Double.parseDouble(t2));
        %>
    <center>
        <script>
                <%statD.enregistrer(station);
                  if(statD.isTest()==true){%>
                      alert("Station enregistrée avec succes !");
                 <% 
                     statD.setTest(false);
                     }
                  else{%>
                      alert("Erreur : Impossible d'enregistrer cette station ! ");
                  <%}
                %>
                
            window.location.href="../../View/Stations/stations.jsp";
        </script>
    </center>    
    </body>
</html>

