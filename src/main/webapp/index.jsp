<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    int[] valores = {1,2,3,4,5};
    request.setAttribute("valores", valores);

    int opcao = 1;
    request.setAttribute("opcao",opcao);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>HelloWOlrd</h1>
    <%
        for(int i = 0;i<5;i++){
            out.println("<h2>"+valores[i]+"</h2>");
        }
    %>
    <hr/>
    <c:forEach var="item" items="${valores}">
        ${item} <br/>
        <c:if test="${item == 5}"> Fim </c:if>
    </c:forEach>
    <hr/>
    <c:choose>
        <c:when test="${opcao == 1}">Bom dia </c:when>
        <c:otherwise>Olá </c:otherwise>
    </c:choose>
</body>
</html>