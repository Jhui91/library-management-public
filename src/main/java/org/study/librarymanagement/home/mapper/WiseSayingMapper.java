package org.study.librarymanagement.home.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.home.vo.WiseSayingVO;

import java.util.List;

@Mapper
public interface WiseSayingMapper {
    WiseSayingVO getRandomWiseSaying();
    List<WiseSayingVO> getAllWiseSayings();
    WiseSayingVO getWiseSayingById(@Param("id") int id);
    void insertWiseSaying(WiseSayingVO vo);
    void updateWiseSaying(WiseSayingVO vo);
    void deleteWiseSaying(@Param("id") int id);
}
