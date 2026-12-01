package ma.entraide.siipe.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;
import ma.entraide.siipe.enums.Role;

@Data
public class CreateUserRequest {
    @NotBlank
    private String nom;
    @NotBlank
    private String prenom;
    @NotBlank @Email
    private String email;
    @NotBlank @Size(min = 8)
    private String password;
    @NotNull
    private Role role;
    private Long regionId;
    private Long provinceId;
    private Long etablissementCentreId;
}
