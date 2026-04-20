package org.study.librarymanagement.user.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.jspecify.annotations.Nullable;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UserVO {
    private String userId,
    name,
    email ,
    passwordHash,
    phone,
    address ,
    role,
    status,
    grade,
    currentLoanCount,
    snsProvider,
    snsId ,
    snsEmail ,
    emailVerified,
    termsAgreed,
    privacyAgreed,
    lastLoginAt,
    isDeleted,
    createdAt ,
    updatedAt;


}
