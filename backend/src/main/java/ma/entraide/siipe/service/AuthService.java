package ma.entraide.siipe.service;

import lombok.RequiredArgsConstructor;
import ma.entraide.siipe.dto.request.ChangePasswordRequest;
import ma.entraide.siipe.dto.request.LoginRequest;
import ma.entraide.siipe.dto.response.LoginResponse;
import ma.entraide.siipe.entity.User;
import ma.entraide.siipe.exception.BadRequestException;
import ma.entraide.siipe.exception.ResourceNotFoundException;
import ma.entraide.siipe.repository.UserRepository;
import ma.entraide.siipe.util.JwtUtil;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final JwtUtil jwtUtil;
    private final AuthenticationManager authenticationManager;
    private final PasswordEncoder passwordEncoder;

    public LoginResponse login(LoginRequest request) {
        try {
            authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(request.getEmail(), request.getPassword())
            );
        } catch (AuthenticationException e) {
            throw new BadRequestException("Email ou mot de passe incorrect");
        }

        User user = userRepository.findByEmail(request.getEmail())
                .orElseThrow(() -> new ResourceNotFoundException("Utilisateur non trouvé"));

        String token = jwtUtil.generateToken(user);

        return LoginResponse.builder()
                .token(token)
                .email(user.getEmail())
                .nom(user.getNom())
                .prenom(user.getPrenom())
                .role(user.getRole().name())
                .provinceId(user.getProvince() != null ? user.getProvince().getId() : null)
                .provinceNom(user.getProvince() != null ? user.getProvince().getNomFr() : null)
                .regionId(user.getRegion() != null ? user.getRegion().getId() : null)
                .regionNom(user.getRegion() != null ? user.getRegion().getNomFr() : null)
                .etablissementCentreId(user.getEtablissementCentre() != null ? user.getEtablissementCentre().getId() : null)
                .etablissementCentreNom(user.getEtablissementCentre() != null ? user.getEtablissementCentre().getNomFr() : null)
                .build();
    }

    public void changeOwnPassword(User user, ChangePasswordRequest request) {
        if (!passwordEncoder.matches(request.getCurrentPassword(), user.getPassword())) {
            throw new BadRequestException("Mot de passe actuel incorrect");
        }
        user.setPassword(passwordEncoder.encode(request.getNewPassword()));
        userRepository.save(user);
    }
}
