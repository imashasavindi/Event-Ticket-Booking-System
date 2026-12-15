<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Manage Users" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-6">
        <h2><i class="fas fa-users-cog me-2"></i>User Management</h2>
    </div>
    <div class="col-md-6 text-md-end">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        <div class="card shadow mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fas fa-users me-2"></i>Regular Users</h4>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty regularUsers}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Username</th>
                                    <th>Full Name</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${regularUsers}" var="user">
                                    <tr>
                                        <td>${user.id}</td>
                                        <td>${user.username}</td>
                                        <td>${user.fullName}</td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <a href="${pageContext.request.contextPath}/admin/makeAdmin/${user.id}" class="btn btn-sm btn-success"
                                                   onclick="return confirm('Make this user an admin?');">
                                                    <i class="fas fa-user-shield"></i> Make Admin
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>No regular users found.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="card shadow mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fas fa-user-shield me-2"></i>Administrators</h4>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty adminUsers}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Username</th>
                                    <th>Full Name</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${adminUsers}" var="admin">
                                    <tr>
                                        <td>${admin.id}</td>
                                        <td>${admin.username}</td>
                                        <td>${admin.fullName}</td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <a href="${pageContext.request.contextPath}/admin/removeAdmin/${admin.id}"
                                                   class="btn btn-sm btn-warning"
                                                   onclick="return confirm('Remove admin privileges from this user?');">
                                                    <i class="fas fa-user"></i> Remove Admin
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>No admin users found.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />