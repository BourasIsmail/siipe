package ma.entraide.siipe.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import ma.entraide.siipe.dto.request.SubventionRequest;
import ma.entraide.siipe.dto.response.SubventionResponse;
import ma.entraide.siipe.entity.User;
import ma.entraide.siipe.enums.Role;
import ma.entraide.siipe.repository.EtablissementCentreRepository;
import ma.entraide.siipe.service.SubventionService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/api/subventions")
@RequiredArgsConstructor
public class SubventionController {

    private final SubventionService subventionService;
    private final EtablissementCentreRepository etablissementCentreRepository;

    @GetMapping
    public ResponseEntity<List<SubventionResponse>> getAll(@AuthenticationPrincipal User user) {
        if (isProvinceScoped(user)) {
            if (user.getProvince() == null) return ResponseEntity.ok(List.of());
            return ResponseEntity.ok(subventionService.getByProvince(user.getProvince().getId()));
        }
        if (user.getRole() == Role.ROLE_COORDINATION) {
            if (user.getRegion() == null) return ResponseEntity.ok(List.of());
            return ResponseEntity.ok(subventionService.getByRegion(user.getRegion().getId()));
        }
        return ResponseEntity.ok(subventionService.getAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<SubventionResponse> getById(@PathVariable Long id, @AuthenticationPrincipal User user) {
        SubventionResponse response = subventionService.getById(id);
        checkScope(user, response.getProvinceId(), response.getRegionId());
        return ResponseEntity.ok(response);
    }

    @PostMapping
    @PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
    public ResponseEntity<SubventionResponse> create(@Valid @RequestBody SubventionRequest request,
                                                       @AuthenticationPrincipal User user) {
        checkWriteScope(user, request.getEtablissementId());
        return ResponseEntity.status(HttpStatus.CREATED).body(subventionService.create(request));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
    public ResponseEntity<SubventionResponse> update(@PathVariable Long id,
                                                     @Valid @RequestBody SubventionRequest request,
                                                     @AuthenticationPrincipal User user) {
        SubventionResponse existing = subventionService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        checkWriteScope(user, request.getEtablissementId());
        return ResponseEntity.ok(subventionService.update(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
    public ResponseEntity<Void> delete(@PathVariable Long id, @AuthenticationPrincipal User user) {
        SubventionResponse existing = subventionService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        subventionService.delete(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/convention")
    @PreAuthorize("hasAnyRole('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_COORDINATION')")
    public ResponseEntity<SubventionResponse> uploadConvention(@PathVariable Long id,
                                                               @RequestParam("file") MultipartFile file,
                                                               @AuthenticationPrincipal User user) {
        SubventionResponse existing = subventionService.getById(id);
        checkScope(user, existing.getProvinceId(), existing.getRegionId());
        return ResponseEntity.ok(subventionService.uploadConvention(id, file));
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
                throw new AccessDeniedException("Accès refusé : cette subvention n'appartient pas à votre province");
            }
        } else if (user.getRole() == Role.ROLE_COORDINATION) {
            Long userRegionId = user.getRegion() != null ? user.getRegion().getId() : null;
            if (userRegionId == null || !userRegionId.equals(regionId)) {
                throw new AccessDeniedException("Accès refusé : cette subvention n'appartient pas à votre région");
            }
        }
    }

    private void checkWriteScope(User user, Long etablissementId) {
        if (user.getRole() == Role.ROLE_ADMIN) return;
        if (isProvinceScoped(user)) {
            Long userProvinceId = user.getProvince() != null ? user.getProvince().getId() : null;
            Long targetProvinceId = resolveProvinceId(etablissementId);
            if (userProvinceId == null || targetProvinceId == null || !userProvinceId.equals(targetProvinceId)) {
                throw new AccessDeniedException("Accès refusé : cette subvention n'appartient pas à votre province");
            }
        } else if (user.getRole() == Role.ROLE_COORDINATION) {
            Long userRegionId = user.getRegion() != null ? user.getRegion().getId() : null;
            Long targetRegionId = resolveRegionId(etablissementId);
            if (userRegionId == null || targetRegionId == null || !userRegionId.equals(targetRegionId)) {
                throw new AccessDeniedException("Accès refusé : cette subvention n'appartient pas à votre région");
            }
        }
    }

    private Long resolveProvinceId(Long etablissementId) {
        if (etablissementId == null) return null;
        return etablissementCentreRepository.findById(etablissementId)
                .map(e -> e.getProvince() != null ? e.getProvince().getId() : null)
                .orElse(null);
    }

    private Long resolveRegionId(Long etablissementId) {
        if (etablissementId == null) return null;
        return etablissementCentreRepository.findById(etablissementId)
                .map(e -> e.getRegion() != null ? e.getRegion().getId() : null)
                .orElse(null);
    }
}
