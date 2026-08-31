<%-- 
    Document   : index
    Created on : 30/08/2026, 7:06:28 p. m.
    Author     : leyder-balmaceda
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Entry Form</h1>

        <form name="Name Input Form" action="response.jsp" method="GET">
            Enter your name:
            <input type="text" name="name" /><br/><br/>

            Fecha de nacimiento:
            <input type="date" name="fechaNacimiento" /><br/><br/>

            <input type="submit" value="OK" />
        </form>
    </body>
</html>