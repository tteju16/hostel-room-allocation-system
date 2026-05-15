<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Allocations - Hostel HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-building"></i> Hostel HMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white" href="/rooms">Rooms</a>
            <a class="nav-link text-white" href="/students">Students</a>
            <a class="nav-link text-white active" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Room Allocations</h2>
        <a href="/allocations/add" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Allocate Room</a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Student</th>
            <th>Student ID</th>
            <th>Room</th>
            <th>Type</th>
            <th>Allocated On</th>
            <th>Vacated On</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="a" items="${allocations}" varStatus="vs">
            <tr>
                <td>${vs.count}</td>
                <td>${a.student.name}</td>
                <td>${a.student.studentId}</td>
                <td>${a.room.roomNumber}</td>
                <td>${a.room.type}</td>
                <td>${a.allocationDate}</td>
                <td>${a.vacatingDate != null ? a.vacatingDate : '-'}</td>
                <td>
                    <c:choose>
                        <c:when test="${a.status == 'ACTIVE'}">
                            <span class="badge bg-success">ACTIVE</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-secondary">VACATED</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${a.status == 'ACTIVE'}">
                        <a href="/allocations/vacate/${a.id}" class="btn btn-sm btn-outline-warning"
                           onclick="return confirm('Vacate room for ${a.student.name}?')">Vacate</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty allocations}">
            <tr><td colspan="9" class="text-center text-muted">No allocations found.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
