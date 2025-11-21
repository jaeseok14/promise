package kr.or.ddit.pharmacist.pharmMypage.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.admin.adminMember.mapper.IAdminMemberMapper;
import kr.or.ddit.vo.MemberVO;

@Service
@Transactional
public class PharmMyPageServiceImpl implements IPharmMyPageService {

	@Autowired
    private IAdminMemberMapper adminMemberMapper;

    @Override
    public MemberVO getMyInfo(int userNo) {
        return adminMemberMapper.selectMemberByNo(userNo);
    }

    @Override
    public void updateMyInfo(MemberVO vo) {
        // updateMemberForPharm 이미 있음 → 그대로 재활용
        adminMemberMapper.updateMemberForPharm(vo);
    }
    
    @Override
    @Transactional(readOnly = true)
    public MemberVO getPharmDetailByUserNo(int userNo) {
        return adminMemberMapper.selectPharmDetailByUserNo(userNo);
    }
}