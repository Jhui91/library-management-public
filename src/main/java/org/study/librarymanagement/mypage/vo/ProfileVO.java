package org.study.librarymanagement.mypage.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ProfileVO {
    private String userId,
            name,
            email ,
            passwordHash,
            phone,
            address ,
            role,
            status,
            grade,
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