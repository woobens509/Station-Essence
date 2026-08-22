<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
   <head>
      <meta charset="utf-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Login UI</title>
      <link rel="stylesheet" href="Login.css">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css"/>
      
   </head>
   <body>
      <div class="login-form">
         <div class="text">
            LOGIN
         </div>
          <form action="login.jsp" autocomplete="false" method="POST">
            <div class="field">
               <div class="fas fa-envelope"></div>
               <input name="user" type="text" placeholder="Username" required>
            </div>
            <div class="field">
               <div class="fas fa-lock"></div>
               <input name="pass" type="password" placeholder="Password" required >
            </div>
            <button>LOGIN</button>
             
            
         </form>
      </div>
       <%
        String user=request.getParameter("user");
        String pass=request.getParameter("pass");
        session.invalidate();
         session=request.getSession();
         
         
        if(user!=null && pass!=null){
            if(user.equalsIgnoreCase("Admin") && pass.equalsIgnoreCase("1234")){%>
                
            <script>
                    alert("Connexion Reussie !");
                    <%
                        session.setAttribute("nom", user);
                        session.setAttribute("pass", pass); 
                     %>
                    window.location.href="index.jsp";
            </script>
            
          <% } 
        else{%>
            <script>
                     alert("Erreur : Ce compte n\'existe pas dans le systeme. ");
                    
                    window.location.href="login.jsp";
                   
            </script>
        <% }
     }  
    %>
   </body>
</html>