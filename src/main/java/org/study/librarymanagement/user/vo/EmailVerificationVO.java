package org.study.librarymanagement.user.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class EmailVerificationVO {
    private Long verifyId;
    private String email;
    private String code;
    private String expiresAt;
    private int isUsed;
    private String createdAt;
}
