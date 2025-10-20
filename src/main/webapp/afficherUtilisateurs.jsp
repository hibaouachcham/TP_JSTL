<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<sql:setDataSource var="db" driver="com.mysql.cj.jdbc.Driver"
     url="jdbc:mysql://localhost:3306/TestDB"
     user="root" password="Hiba123@#" />

<sql:query var="result" dataSource="${db}">
  SELECT * FROM utilisateurs;
</sql:query>

<c:choose>
  <c:when test="${not empty result.rows}">
    <table border="1">
      <tr><th>ID</th><th>Nom</th><th>Email</th></tr>
      <c:forEach var="row" items="${result.rows}">
        <tr>
          <td>${row.id}</td>
          <td>${row.nom}</td>
          <td>${row.email}</td>
        </tr>
      </c:forEach>
    </table>
  </c:when>
  <c:otherwise>
    <p>Aucun utilisateur trouvé.</p>
  </c:otherwise>
</c:choose>
