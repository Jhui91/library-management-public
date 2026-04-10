package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.LoanDto;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminLoanMapper {
    int countCurrentLoans();
    int countOverdue();
    List<Map<String, Object>> selectLoanCountByCategory();
    List<LoanDto> selectLoanList(@Param("type") String type,
                                 @Param("keyword") String keyword);

    void updateReturn(Long loanId);

    void increaseBookStock(Long loanId);

    Long findUserIdByEmail(String email);

    Long findBookIdByIsbn(String isbn);

    void decreaseBookStock(Long bookId);

    void insertLoan(@Param("userId") Long userId,
                    @Param("bookId") Long bookId);
}
