package org.study.librarymanagement.user.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.user.vo.EmailVerificationVO;

@Mapper
public interface EmailVerificationMapper {
    // 인증코드 저장
    int insertCode(EmailVerificationVO vo);
    // 유효한 코드 조회 (만료시간 이내, 미사용)
    EmailVerificationVO findValidCode(EmailVerificationVO vo);
    // 사용완료 처리
    int updateIsUsed(EmailVerificationVO vo);
}
