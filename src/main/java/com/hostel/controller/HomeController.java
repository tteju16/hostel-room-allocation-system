package com.hostel.controller;

import com.hostel.service.AllocationService;
import com.hostel.service.RoomRequestService;
import com.hostel.service.RoomService;
import com.hostel.service.StudentService;
import com.hostel.model.Room;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final RoomService roomService;
    private final StudentService studentService;
    private final AllocationService allocationService;
    private final RoomRequestService requestService;

    public HomeController(RoomService roomService, StudentService studentService,
                          AllocationService allocationService, RoomRequestService requestService) {
        this.roomService = roomService;
        this.studentService = studentService;
        this.allocationService = allocationService;
        this.requestService = requestService;
    }

    @GetMapping("/")
    public String dashboard(Model model) {
        model.addAttribute("totalRooms", roomService.countAll());
        model.addAttribute("availableRooms", roomService.countByStatus(Room.RoomStatus.AVAILABLE));
        model.addAttribute("totalStudents", studentService.countAll());
        model.addAttribute("activeAllocations", allocationService.countActive());
        model.addAttribute("pendingRequests", requestService.countPending());
        return "index";
    }
}
