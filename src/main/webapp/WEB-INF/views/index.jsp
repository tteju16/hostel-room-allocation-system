<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hostel Room Allocation System</title>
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
            <a class="nav-link text-white" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Dashboard</h2>
    <div class="row g-3">
        <div class="col-md-4">
            <div class="card text-white bg-primary">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Total Rooms</h6>
                        <h2 class="mb-0">${totalRooms}</h2>
                    </div>
                    <i class="bi bi-door-open fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/rooms" class="text-white text-decoration-none">View all rooms &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-success">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Available Rooms</h6>
                        <h2 class="mb-0">${availableRooms}</h2>
                    </div>
                    <i class="bi bi-check-circle fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/rooms" class="text-white text-decoration-none">Check availability &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-info">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Registered Students</h6>
                        <h2 class="mb-0">${totalStudents}</h2>
                    </div>
                    <i class="bi bi-people fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/students" class="text-white text-decoration-none">Manage students &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-secondary">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Active Allocations</h6>
                        <h2 class="mb-0">${activeAllocations}</h2>
                    </div>
                    <i class="bi bi-person-check fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/allocations" class="text-white text-decoration-none">View allocations &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-warning">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Pending Requests</h6>
                        <h2 class="mb-0">${pendingRequests}</h2>
                    </div>
                    <i class="bi bi-clock fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/requests" class="text-white text-decoration-none">Review requests &rarr;</a></div>
            </div>
        </div>
    </div>

    <div class="row mt-4">
        <div class="col">
            <h5>Quick Actions</h5>
            <a href="/rooms/add" class="btn btn-outline-primary me-2">Add Room</a>
            <a href="/students/add" class="btn btn-outline-info me-2">Register Student</a>
            <a href="/allocations/add" class="btn btn-outline-success me-2">Allocate Room</a>
            <a href="/requests/add" class="btn btn-outline-warning">Submit Request</a>
        </div>
    </div>
</div>
</body>
</html>
