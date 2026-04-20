package org.study.librarymanagement.user.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateProfileRequest {

    private String name;
    private String phone;
    private String address;

    private String newPassword;
    private String confirmPassword;
}
