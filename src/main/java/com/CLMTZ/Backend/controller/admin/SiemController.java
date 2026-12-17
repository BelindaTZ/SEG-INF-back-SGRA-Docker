package com.CLMTZ.Backend.controller.admin;

import com.CLMTZ.Backend.config.UserContextHolder;
import com.CLMTZ.Backend.dto.security.session.UserContext;
import com.CLMTZ.Backend.service.admin.SiemMonitor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/admin/siem")
public class SiemController {
    private final SiemMonitor monitor;

    public SiemController(SiemMonitor monitor) {
        this.monitor = monitor;
    }

    @GetMapping
    public SiemMonitor.Dashboard dashboard(@RequestParam(defaultValue = "24") int hours,
            @RequestParam(defaultValue = "0") int eventPage,
            @RequestParam(defaultValue = "0") int alertPage,
            @RequestParam(defaultValue = "") String search,
            @RequestParam(required = false) String rule,
            @RequestParam(required = false) Integer level) {
        UserContext user = UserContextHolder.getContext();
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }
        if (user.getRoles() == null || user.getRoles().stream()
                .noneMatch(roleName -> "admin".equalsIgnoreCase(roleName) || "administrador".equalsIgnoreCase(roleName))) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN);
        }
        if ((hours != 1 && hours != 24) || eventPage < 0 || eventPage > 399
                || alertPage < 0 || alertPage > 399 || search.length() > 128
                || (level != null && (level < 0 || level > 16))
                || (rule != null && !rule.matches("[0-9]{1,8}"))) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Filtros del SIEM inválidos");
        }
        return monitor.read(hours, eventPage, alertPage, search, rule, level);
    }
}
