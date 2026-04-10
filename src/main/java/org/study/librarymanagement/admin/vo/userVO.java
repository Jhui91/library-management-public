package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class userVO {
    private String user_id,
    name,
    email ,
    password_hash,
    phone,
    address,
    role,
    statusT,
    grade,
    sns_provider,
    sns_id,
    sns_email,
    email_verified,
    terms_agreed,
    privacy_agreed,
    last_login_at,
    is_deleted,
    created_at;

}
