<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="utf-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1" />
            <title>Videos - BT05</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/header.jspf" />
            <div style="color:blue; padding:8px;">DEBUG: videos.jsp start (static marker)</div>

            <div class="container mt-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3>Videos</h3>
                    <!-- DEBUG: render marker -->
                    <h4 style="color:red; margin-left:20px;">DEBUG: videos body rendered @ <%= new java.util.Date() %>
                    </h4>
                    <div>
                        <form class="d-inline" method="get" action="/admin/videos">
                            <input class="form-control d-inline-block" style="width:250px;" name="q" value="${q}"
                                placeholder="Search title..." />
                            <button class="btn btn-sm btn-outline-secondary">Search</button>
                        </form>
                        <a class="btn btn-primary ms-2" href="/admin/videos/new">New Video</a>
                    </div>
                </div>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Views</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="v" items="${videos}">
                            <tr>
                                <td>${v.id}</td>
                                <td>${v.title}</td>
                                <td>${v.category != null ? v.category.categoryname : ''}</td>
                                <td>${v.views}</td>
                                <td>
                                    <a class="btn btn-sm btn-outline-secondary"
                                        href="/admin/videos/edit/${v.id}">Edit</a>
                                    <a class="btn btn-sm btn-outline-danger"
                                        href="/admin/videos/delete/${v.id}">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/views/footer.jspf" />
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>