<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head><title>Date actuelle</title></head>
<body>
  <h2>Date et heure actuelles :</h2>
  <fmt:formatDate value="${now}" pattern="dd/MM/yyyy HH:mm:ss" />
</body>
</html>

<jsp:useBean id="now" class="java.util.Date" />
