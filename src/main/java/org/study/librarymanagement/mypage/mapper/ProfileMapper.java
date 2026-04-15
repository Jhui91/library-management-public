package org.study.librarymanagement.mypage.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.mypage.vo.ProfileVO;

import java.util.List;

@Mapper
public interface ProfileMapper {
    List<ProfileVO> getProfileList(String user_id);
}
