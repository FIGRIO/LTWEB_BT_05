<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <jsp:include page="/WEB-INF/views/layout.jsp">
            <jsp:param name="body" value="/WEB-INF/views/_access_denied_body.jsp" />
        </jsp:include>