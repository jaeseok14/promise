package kr.or.ddit.pharmacist.pharmMypage.service;

import kr.or.ddit.vo.MemberVO;

public interface IPharmMyPageService {

	/** 내 정보 조회 */
    MemberVO getMyInfo(int userNo);

    /** 내 정보 수정 */
    void updateMyInfo(MemberVO vo);


    MemberVO getPharmDetailByUserNo(int userNo); // 헤더용

}
