package org.study.librarymanagement.home.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.home.vo.SlideVO;

import java.util.List;

@Mapper
public interface SlideMapper {
    List<SlideVO> getActiveSlides();
    List<SlideVO> getAllSlides();
    SlideVO getSlideById(@Param("slideId") int slideId);
    int countActiveSlides();
    void insertSlide(SlideVO slide);
    void updateSlide(SlideVO slide);
    void deleteSlide(@Param("slideId") int slideId);
}
