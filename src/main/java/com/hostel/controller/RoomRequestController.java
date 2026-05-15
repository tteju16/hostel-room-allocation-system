package com.hostel.controller;

import com.hostel.model.Room;
import com.hostel.model.RoomRequest;
import com.hostel.service.RoomRequestService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.time.LocalDate;

@Controller
@RequestMapping("/requests")
public class RoomRequestController {

    private final RoomRequestService requestService;

    public RoomRequestController(RoomRequestService requestService) {
        this.requestService = requestService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("requests", requestService.getAllRequests());
        return "requests/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("request", new RoomRequest());
        model.addAttribute("roomTypes", Room.RoomType.values());
        return "requests/form";
    }

    @PostMapping("/add")
    public String submitRequest(@ModelAttribute RoomRequest request, RedirectAttributes ra) {
        request.setRequestDate(LocalDate.now());
        request.setStatus(RoomRequest.RequestStatus.PENDING);
        requestService.save(request);
        ra.addFlashAttribute("success", "Room request submitted successfully.");
        return "redirect:/requests";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable Long id, RedirectAttributes ra) {
        requestService.approve(id);
        ra.addFlashAttribute("success", "Request approved.");
        return "redirect:/requests";
    }

    @GetMapping("/reject/{id}")
    public String reject(@PathVariable Long id, RedirectAttributes ra) {
        requestService.reject(id);
        ra.addFlashAttribute("success", "Request rejected.");
        return "redirect:/requests";
    }
}
