<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Rooms - Hostel HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-building"></i> Hostel HMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white active" href="/rooms">Rooms</a>
            <a class="nav-link text-white" href="/students">Students</a>
            <a class="nav-link text-white" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Rooms</h2>
        <a href="/rooms/add" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Room</a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Room No.</th>
            <th>Type</th>
            <th>Floor</th>
            <th>Capacity</th>
            <th>Occupied</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="room" items="${rooms}" varStatus="s">
            <tr>
                <td>${s.count}</td>
                <td><strong>${room.roomNumber}</strong></td>
                <td>${room.type}</td>
                <td>${room.floor}</td>
                <td>${room.type.capacity}</td>
                <td>${occupancy[room.id]} / ${room.type.capacity}</td>
                <td>
                    <c:choose>
                        <c:when test="${room.status == 'AVAILABLE'}">
                            <span class="badge bg-success">AVAILABLE</span>
                        </c:when>
                        <c:when test="${room.status == 'OCCUPIED'}">
                            <span class="badge bg-danger">OCCUPIED</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-warning text-dark">MAINTENANCE</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a href="/rooms/edit/${room.id}" class="btn btn-sm btn-outline-secondary">Edit</a>
                    <a href="/rooms/delete/${room.id}" class="btn btn-sm btn-outline-danger"
                       onclick="return confirm('Delete room ${room.roomNumber}?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty rooms}">
            <tr><td colspan="8" class="text-center text-muted">No rooms found. Add one to get started.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
