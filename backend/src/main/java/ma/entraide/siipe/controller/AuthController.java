package ma.entraide.siipe.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import ma.entraide.siipe.dto.request.ChangePasswordRequest;
import ma.entraide.siipe.dto.request.LoginRequest;
import ma.entraide.siipe.dto.response.LoginResponse;
import ma.entraide.siipe.entity.User;
import ma.entraide.siipe.service.AuthService;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@Valid @RequestBody LoginRequest request) {
        return ResponseEntity.ok(authService.login(request));
    }

    @PutMapping("/change-password")
    public ResponseEntity<Map<String, String>> changePassword(@Valid @RequestBody ChangePasswordRequest request,
                                                               @AuthenticationPrincipal User user) {
        authService.changeOwnPassword(user, request);
        return ResponseEntity.ok(Map.of("message", "Mot de passe modifié avec succès."));
    }
}
