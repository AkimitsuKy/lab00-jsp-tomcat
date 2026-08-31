<%-- 
    Document   : response
    Created on : 30/08/2026, 7:08:43 p. m.
    Author     : leyder-balmaceda
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>

        <jsp:useBean id="mybean" scope="session" class="org.mypackage.hello.NameHandler" />
        <jsp:setProperty name="mybean" property="name" />
        <jsp:setProperty name="mybean" property="fechaNacimiento" />

        <jsp:useBean id="clock" class="java.util.Date" />

        <c:choose>
            <c:when test="${clock.hours < 12}">
                <h1>Buenos d&iacute;as, <jsp:getProperty name="mybean" property="name" />!</h1>
            </c:when>
            <c:when test="${clock.hours < 19}">
                <h1>Buenas tardes, <jsp:getProperty name="mybean" property="name" />!</h1>
            </c:when>
            <c:otherwise>
                <h1>Buenas noches, <jsp:getProperty name="mybean" property="name" />!</h1>
            </c:otherwise>
        </c:choose>

        <p>Tu edad es: <jsp:getProperty name="mybean" property="edad" /> a&ntilde;os</p>

    </body>
</html>