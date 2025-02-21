<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%
    int value = 5;
    request.setAttribute("value",value);

%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>Calculo</h1>
    <h2>Tabuada do 5, foda</h2>
    <% for (int i = 0;i <=10;i++){
        out.println(value*i);
    }
    %>

    <hr />
    <c:forEach begin="0" end="10" var="num">
        ${num * value} 
    </c:forEach>

</body>
</html>