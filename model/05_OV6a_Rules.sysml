// OV-6a 운용 규칙
package OV6a_Rules {
    private import OV1_Context::*;
    doc /* 운용 규칙. R4~R7은 이전 시나리오의 규칙이라 쓰지 않는다. 대기 시간과 확신 정도 기준값은 팀 결정 대기. */

    requirement def <R1> '운용 규칙 R1' {
        doc /* 승인 없이는 위협을 막지 않는다 */
        subject mission : '구출 운용';
    }
    requirement def <R2> '운용 규칙 R2' {
        doc /* 정해진 시간 안에 승인이 없으면 교전하지 않는다 */
        subject mission : '구출 운용';
    }
    requirement def <R3> '운용 규칙 R3' {
        doc /* 승인 뒤라도 민간인이 나타나는 등 조건이 바뀌면 멈춘다 */
        subject mission : '구출 운용';
    }
    requirement def <R8> '운용 규칙 R8' {
        doc /* 지시가 없거나 통신이 끊기면 은신 대기를 알린 뒤 최소위험기동 */
        subject mission : '구출 운용';
    }
    requirement def <R9> '운용 규칙 R9' {
        doc /* 쓰지 않은 공격 임무 시스템은 떼기 전에 안전 점검 */
        subject mission : '구출 운용';
    }
    requirement def <R10> '운용 규칙 R10' {
        doc /* 임무 계획에 맞는 임무 시스템을 장착했을 때만 출동 */
        subject mission : '구출 운용';
    }
    requirement def <R11> '운용 규칙 R11' {
        doc /* 사람에게 올리는 판단에는 근거와 확신 정도를 붙이고 모두 기록 */
        subject mission : '구출 운용';
    }
    requirement def <R12> '운용 규칙 R12' {
        doc /* 확신 정도가 기준 미만이면 사람 확인 전까지 다가가거나 교전하지 않음 */
        subject mission : '구출 운용';
    }
    requirement def <R13> '운용 규칙 R13' {
        doc /* GNSS가 끊긴 것만으로는 한계로 보지 않음. 위치 오차가 한계를 넘을 때 L05 */
        subject mission : '구출 운용';
    }
    requirement def <R14> '운용 규칙 R14' {
        doc /* 임무 중에는 모델을 바꾸지 않음. 검증과 배포 승인을 거친 모델만 다음 출동 전에 탑재 */
        subject mission : '구출 운용';
    }
    requirement def <R15> '운용 규칙 R15' {
        doc /* 다음 기체가 자리를 잡은 뒤 앞 기체를 거둔다 */
        subject mission : '구출 운용';
    }
}
