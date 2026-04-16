package org.study.librarymanagement.mypage.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.mypage.mapper.MyPageMapper;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;

@Service
public class MyServiceImpl implements MyPageService {
    @Autowired
    private MyPageMapper myPageMapper;

    @Override
    public int getCountLoan(UserVO uvo) {
        return myPageMapper.getCountLoan(uvo);
    }

    @Override
    public int getCountReserve(UserVO uvo) {
        return myPageMapper.getCountReserve(uvo);
    }

    @Override
    public int getCountWish(UserVO uvo) {
        return myPageMapper.getCountWish(uvo);
    }

    @Override
    public int getCountRequest(UserVO uvo) {
        return myPageMapper.getCountRequest(uvo);
    }

    @Override
    public List<BookDto> getRecentLoans(UserVO uvo) {
        return myPageMapper.getRecentLoans(uvo);
    }
}
