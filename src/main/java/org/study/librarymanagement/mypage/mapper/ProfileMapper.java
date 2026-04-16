package org.study.librarymanagement.mypage.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.user.vo.UserVO;

@Mapper
public interface ProfileMapper {
    UserVO getProfileList(String user_id);
}
