package org.study.librarymanagement.home.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.home.vo.WiseSayingVO;

@Mapper
public interface WiseSayingMapper {
    WiseSayingVO getRandomWiseSaying();
}
