package ma.entraide.siipe.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import ma.entraide.siipe.dto.request.FormationContinueRequest;
import ma.entraide.siipe.dto.response.FormationContinueResponse;
import ma.entraide.siipe.entity.User;
import ma.entraide.siipe.enums.Role;
import ma.entraide.siipe.repository.EtablissementCentreRepository;
import ma.entraide.siipe.service.FormationContinueService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/api/formations")
@PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
@RequiredArgsConstructor
public class FormationContinueController {

    private final FormationContinueService formationService;
    private final EtablissementCentreRepository etablissementCentreRepository;

    @GetMapping
    public ResponseEntity<List<FormationContinueResponse>> getAll(@AuthenticationPrincipal User user) {
        if (isProvinceScoped(user)) {
            if (user.getProvince() == null) return ResponseEntity.ok(List.of());
            return ResponseEntity.ok(formationService.getByProvince(user.getProvince().getId()));
        }
        if (user.getRole() == Role.ROLE_COORDINATION) {
            if (user.getRegion() == null) return ResponseEntity.ok(List.of());
            return ResponseEntity.ok(formationService.getByRegion(user.getRegion().getId()));
        }
        return ResponseEntity.ok(formationService.getAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<FormationContinueResponse> getById(@PathVariable Long id, @AuthenticationPrincipal User user) {
        FormationContinueResponse response = formationService.getById(id);
        checkScope(user, response.getProvinceId(), response.getRegionId());
        return ResponseEntity.ok(response);
    }

    @GetMapping("/etablissement/{etablissementId}")
    public ResponseEntity<List<FormationContinueResponse>> getByEtablissement(@PathVariable Long etablissementId) {
        return ResponseEntity.ok(formationService.getByEtablissement(etablissementId));
    }

    @PostMapping
    public ResponseEntity<FormationContinueResponse> create(@Valid @RequestBody FormationContinueRequest request,
                                                             @AuthenticationPrincipal User user) {
        checkWriteScope(user, request.getEtablissementCentreId());
        return ResponseEntity.status(HttpStatus.CREATED).body(formationService.create(request));
    }

    @PutMapping("/{id}")
    public ResponseEntity<FormationContinueResponse> update(@PathVariable Long id,
                                                            @Valid @RequestBody FormationContinueRequest request,
                                                            @AuthenticationPrincipal User user) {
        FormationContinueResponse existing = formationService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        checkWriteScope(user, request.getEtablissementCentreId());
        return ResponseEntity.ok(formationService.update(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
    public ResponseEntity<Void> delete(@PathVariable Long id, @AuthenticationPrincipal User user) {
        FormationContinueResponse existing = formationService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        formationService.delete(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/attestation")
    public ResponseEntity<FormationContinueResponse> uploadAttestation(@PathVariable Long id,
                                                                       @RequestParam("file") MultipartFile file,
                                                                       @AuthenticationPrincipal User user) {
        FormationContinueResponse existing = formationService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        return ResponseEntity.ok(formationService.uploadAttestation(id, file));
    }

    // ROLE_CHEF_SERVICE/ROLE_CHEF_DIVISION are scoped like ROLE_DELEGUE (by
    // province) rather than seeing every province nationally.
    private boolean isProvinceScoped(User user) {
        return user.getRole() == Role.ROLE_DELEGUE
                || user.getRole() == Role.ROLE_CHEF_SERVICE
                || user.getRole() == Role.ROLE_CHEF_DIVISION;
    }

    private void checkScope(User user, Long provinceId, Long regionId) {
        if (isProvinceScoped(user)) {
            Long userProvinceId = user.getProvince() != null ? user.getProvince().getId() : null;
            if (userProvinceId == null || !userProvinceId.equals(provinceId)) {
                throw new AccessDeniedException("Accès refusé : cette formation n'appartient pas à votre province");
            }
        } else if (user.getRole() == Role.ROLE_COORDINATION) {
            Long userRegionId = user.getRegion() != null ? user.getRegion().getId() : null;
            if (userRegionId == null || !userRegionId.equals(regionId)) {
                throw new AccessDeniedException("Accès refusé : cette formation n'appartient pas à votre région");
            }
        }
    }

    private void checkWriteScope(User user, Long etablissementCentreId) {
        if (user.getRole() == Role.ROLE_ADMIN) return;
        if (isProvinceScoped(user)) {
            Long userProvinceId = user.getProvince() != null ? user.getProvince().getId() : null;
            Long targetProvinceId = resolveProvinceId(etablissementCentreId);
            if (userProvinceId == null || targetProvinceId == null || !userProvinceId.equals(targetProvinceId)) {
                throw new AccessDeniedException("Accès refusé : cette formation n'appartient pas à votre province");
            }
        } else if (user.getRole() == Role.ROLE_COORDINATION) {
            Long userRegionId = user.getRegion() != null ? user.getRegion().getId() : null;
            Long targetRegionId = resolveRegionId(etablissementCentreId);
            if (userRegionId == null || targetRegionId == null || !userRegionId.equals(targetRegionId)) {
                throw new AccessDeniedException("Accès refusé : cette formation n'appartient pas à votre région");
            }
        }
    }

    private Long resolveProvinceId(Long etablissementCentreId) {
        if (etablissementCentreId == null) return null;
        return etablissementCentreRepository.findById(etablissementCentreId)
                .map(e -> e.getProvince() != null ? e.getProvince().getId() : null)
                .orElse(null);
    }

    private Long resolveRegionId(Long etablissementCentreId) {
        if (etablissementCentreId == null) return null;
        return etablissementCentreRepository.findById(etablissementCentreId)
                .map(e -> e.getRegion() != null ? e.getRegion().getId() : null)
                .orElse(null);
    }
}
