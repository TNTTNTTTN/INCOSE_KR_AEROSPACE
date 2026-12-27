// 척도의 상하 관계
package MOE_Derivation {
    private import RequirementDerivation::*;
    doc /* original이 상위, derive가 하위 척도다. L3, L4 척도와 L2 사이의 관계는 원본에 없어 적지 않았다. */

    #derivation connection {
        end #original ::> MOE::L0;
        end #derive ::> MOE::L1;
    }
    #derivation connection {
        end #original ::> MOE::L0;
        end #derive ::> MOE::'MoE-8';
    }
    #derivation connection {
        end #original ::> MOE::L0;
        end #derive ::> MOE::'MoE-9';
    }
    #derivation connection {
        end #original ::> MOE::L0;
        end #derive ::> MOE::'MoE-5';
    }
    #derivation connection {
        end #original ::> MOE::L0;
        end #derive ::> MOE::'MoE-10';
    }
    #derivation connection {
        end #original ::> MOE::L1;
        end #derive ::> MOE::'L2.1';
    }
    #derivation connection {
        end #original ::> MOE::L1;
        end #derive ::> MOE::'L2.3';
    }
    #derivation connection {
        end #original ::> MOE::L1;
        end #derive ::> MOE::'L2.5';
    }
    #derivation connection {
        end #original ::> MOE::L1;
        end #derive ::> MOE::'L2.6';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-1.1';
        end #derive ::> MOE_L01_L02::'M1-01';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-1.1';
        end #derive ::> MOE_L01_L02::'M1-02';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L01_L02::'M1-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-1.2';
        end #derive ::> MOE_L01_L02::'M1-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.1';
        end #derive ::> MOE_L01_L02::'M1-05';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-1.2';
        end #derive ::> MOE_L01_L02::'M1-06';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-1';
        end #derive ::> MOE_L01_L02::'M1-07';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-1';
        end #derive ::> MOE_L01_L02::'M1-08';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-1.1';
        end #derive ::> MOE_L01_L02::'M1-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-1.2';
        end #derive ::> MOE_L01_L02::'M1-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-1.3';
        end #derive ::> MOE_L01_L02::'M1-11';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-2.1';
        end #derive ::> MOE_L01_L02::'M1-12';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-2.1';
        end #derive ::> MOE_L01_L02::'M1-13';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-2.4';
        end #derive ::> MOE_L01_L02::'M1-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5';
        end #derive ::> MOE_L01_L02::'M1-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5';
        end #derive ::> MOE_L01_L02::'M1-16';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3';
        end #derive ::> MOE_L01_L02::'M1-17';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3';
        end #derive ::> MOE_L01_L02::'M1-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-4.2';
        end #derive ::> MOE_L01_L02::'M1-19';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.3';
        end #derive ::> MOE_L01_L02::'M1-20';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.1';
        end #derive ::> MOE_L01_L02::'M1-21';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.2';
        end #derive ::> MOE_L01_L02::'M1-22';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.2';
        end #derive ::> MOE_L01_L02::'M1-23';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-2';
        end #derive ::> MOE_L01_L02::'M1-24';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.4';
        end #derive ::> MOE_L01_L02::'M1-25';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-5.1';
        end #derive ::> MOE_L01_L02::'M1-26';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-4.1';
        end #derive ::> MOE_L01_L02::'M1-27';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.1';
        end #derive ::> MOE_L01_L02::'M1-28';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.2';
        end #derive ::> MOE_L01_L02::'M1-29';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.2';
        end #derive ::> MOE_L01_L02::'M1-30';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L06-1.4';
        end #derive ::> MOE_L01_L02::'M1-31';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5.3';
        end #derive ::> MOE_L01_L02::'M1-32';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5.3';
        end #derive ::> MOE_L01_L02::'M1-33';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5.3';
        end #derive ::> MOE_L01_L02::'M1-34';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-8.4';
        end #derive ::> MOE_L01_L02::'M1-35';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-8.7';
        end #derive ::> MOE_L01_L02::'M1-36';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-8';
        end #derive ::> MOE_L03_L04a::'M3-01';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-8';
        end #derive ::> MOE_L03_L04a::'M3-02';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.3';
        end #derive ::> MOE_L03_L04a::'M3-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.3';
        end #derive ::> MOE_L03_L04a::'M3-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-4.1';
        end #derive ::> MOE_L03_L04a::'M3-05';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-4.3';
        end #derive ::> MOE_L03_L04a::'M3-06';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-9';
        end #derive ::> MOE_L03_L04a::'M3-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-2.2';
        end #derive ::> MOE_L03_L04a::'M3-08';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.6';
        end #derive ::> MOE_L03_L04a::'M3-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-2';
        end #derive ::> MOE_L03_L04a::'M3-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1';
        end #derive ::> MOE_L03_L04a::'M3-11';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.1';
        end #derive ::> MOE_L03_L04a::'M3-12';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.6';
        end #derive ::> MOE_L03_L04a::'M3-13';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L03_L04a::'M3-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.6';
        end #derive ::> MOE_L03_L04a::'M3-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.8';
        end #derive ::> MOE_L03_L04a::'M3-16';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-4.3';
        end #derive ::> MOE_L03_L04a::'M3-17';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-4';
        end #derive ::> MOE_L03_L04a::'M3-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.3';
        end #derive ::> MOE_L03_L04a::'M3-19';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.3';
        end #derive ::> MOE_L03_L04a::'M3-20';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L01-3.3';
        end #derive ::> MOE_L03_L04a::'M3-21';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-6.3';
        end #derive ::> MOE_L03_L04a::'M3-22';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-1.1';
        end #derive ::> MOE_L04b::'M4b-01';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-1.1';
        end #derive ::> MOE_L04b::'M4b-02';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-1.1';
        end #derive ::> MOE_L04b::'M4b-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-1.2';
        end #derive ::> MOE_L04b::'M4b-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-4';
        end #derive ::> MOE_L04b::'M4b-05';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-1.3';
        end #derive ::> MOE_L04b::'M4b-06';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-2.2';
        end #derive ::> MOE_L04b::'M4b-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-2';
        end #derive ::> MOE_L04b::'M4b-08';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.1';
        end #derive ::> MOE_L04b::'M4b-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.1';
        end #derive ::> MOE_L04b::'M4b-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.2';
        end #derive ::> MOE_L04b::'M4b-11';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.2';
        end #derive ::> MOE_L04b::'M4b-12';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-2';
        end #derive ::> MOE_L04b::'M4b-13';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-4';
        end #derive ::> MOE_L04b::'M4b-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2';
        end #derive ::> MOE_L04b::'M4b-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.1';
        end #derive ::> MOE_L04b::'M4b-16';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-5.1';
        end #derive ::> MOE_L04b::'M4b-17';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-2.3';
        end #derive ::> MOE_L04b::'M4b-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5.2';
        end #derive ::> MOE_L04d::'M4d-01';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-4';
        end #derive ::> MOE_L04d::'M4d-02';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5';
        end #derive ::> MOE_L04d::'M4d-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-6.1';
        end #derive ::> MOE_L04d::'M4d-04';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-2';
        end #derive ::> MOE_L04d::'M4d-05';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-6';
        end #derive ::> MOE_L04d::'M4d-06';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3';
        end #derive ::> MOE_L04d::'M4d-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3.3';
        end #derive ::> MOE_L04d::'M4d-08';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-7';
        end #derive ::> MOE_L04d::'M4d-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3';
        end #derive ::> MOE_L04d::'M4d-10';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-1';
        end #derive ::> MOE_L04d::'M4d-11';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L04d::'M4d-12';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-1';
        end #derive ::> MOE_L04d::'M4d-13';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2';
        end #derive ::> MOE_L04d::'M4d-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.6';
        end #derive ::> MOE_L04d::'M4d-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2';
        end #derive ::> MOE_L04d::'M4d-16';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-4.2';
        end #derive ::> MOE_L04d::'M4d-17';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3.4';
        end #derive ::> MOE_L04d::'M4d-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3.4';
        end #derive ::> MOE_L04d::'M4d-19';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3.5';
        end #derive ::> MOE_L04d::'M4d-20';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-3.4';
        end #derive ::> MOE_L04d::'M4d-21';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-5.3';
        end #derive ::> MOE_L04d::'M4d-22';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-5.3';
        end #derive ::> MOE_L04d::'M4d-23';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-6.2';
        end #derive ::> MOE_L04d::'M4d-24';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-6.3';
        end #derive ::> MOE_L04d::'M4d-25';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L04d::'M4d-26';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-5.6';
        end #derive ::> MOE_L04d::'M4d-27';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-8.7';
        end #derive ::> MOE_L04d::'M4d-28';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-8.3';
        end #derive ::> MOE_L04d::'M4d-29';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-9.6';
        end #derive ::> MOE_L04d::'M4d-30';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-9.3';
        end #derive ::> MOE_L04d::'M4d-31';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L04d::'M4d-32';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-2';
        end #derive ::> MOE_L04e::'M4e-01';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-2.2';
        end #derive ::> MOE_L04e::'M4e-02';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-1';
        end #derive ::> MOE_L04e::'M4e-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-3';
        end #derive ::> MOE_L04e::'M4e-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-1.3';
        end #derive ::> MOE_L04e::'M4e-05';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L04e::'M4e-06';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L04e::'M4e-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-6';
        end #derive ::> MOE_L04e::'M4e-08';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L04e::'M4e-09';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-5';
        end #derive ::> MOE_L04e::'M4e-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-5.2';
        end #derive ::> MOE_L04e::'M4e-11';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-5.2';
        end #derive ::> MOE_L04e::'M4e-12';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04b-6.1';
        end #derive ::> MOE_L04e::'M4e-13';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-3';
        end #derive ::> MOE_L04e::'M4e-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-3';
        end #derive ::> MOE_L04e::'M4e-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04e-3';
        end #derive ::> MOE_L04e::'M4e-16';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-4';
        end #derive ::> MOE_L05::'M5-01';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.2';
        end #derive ::> MOE_L05::'M5-02';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.1';
        end #derive ::> MOE_L05::'M5-03';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L05::'M5-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.2';
        end #derive ::> MOE_L05::'M5-05';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-10';
        end #derive ::> MOE_L05::'M5-06';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.7';
        end #derive ::> MOE_L05::'M5-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.3';
        end #derive ::> MOE_L05::'M5-08';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-4';
        end #derive ::> MOE_L05::'M5-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L04d-2.9';
        end #derive ::> MOE_L05::'M5-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-1';
        end #derive ::> MOE_L05::'M5-11';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-4.1';
        end #derive ::> MOE_L05::'M5-12';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-4.1';
        end #derive ::> MOE_L05::'M5-13';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-4';
        end #derive ::> MOE_L05::'M5-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-5.1';
        end #derive ::> MOE_L05::'M5-15';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-5.1';
        end #derive ::> MOE_L05::'M5-16';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-5';
        end #derive ::> MOE_L05::'M5-17';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.1';
        end #derive ::> MOE_L05::'M5-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3';
        end #derive ::> MOE_L05::'M5-19';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.3';
        end #derive ::> MOE_L05::'M5-20';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.2';
        end #derive ::> MOE_L05::'M5-21';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.2';
        end #derive ::> MOE_L05::'M5-22';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.2';
        end #derive ::> MOE_L05::'M5-23';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3.2';
        end #derive ::> MOE_L05::'M5-24';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-3';
        end #derive ::> MOE_L05::'M5-25';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L05-4';
        end #derive ::> MOE_L05::'M5-26';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-6.1';
        end #derive ::> MOE_L05::'M5-27';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-6.3';
        end #derive ::> MOE_L05::'M5-28';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-7.1';
        end #derive ::> MOE_L05::'M5-29';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-7.1';
        end #derive ::> MOE_L05::'M5-30';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-7';
        end #derive ::> MOE_L05::'M5-31';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-7';
        end #derive ::> MOE_L05::'M5-32';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-01';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-10';
        end #derive ::> MOE_L06::'M6-02';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-4';
        end #derive ::> MOE_L06::'M6-03';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-4.6';
        end #derive ::> MOE_L06::'M6-04';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3.2';
        end #derive ::> MOE_L06::'M6-05';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3.2';
        end #derive ::> MOE_L06::'M6-06';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3.1';
        end #derive ::> MOE_L06::'M6-07';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-08';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-09';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-10';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-11';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L06::'M6-12';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L03-1.3';
        end #derive ::> MOE_L06::'M6-13';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-10';
        end #derive ::> MOE_L06::'M6-14';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3';
        end #derive ::> MOE_L06::'M6-15';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-10';
        end #derive ::> MOE_L06::'M6-16';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L06::'M6-17';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-7';
        end #derive ::> MOE_L06::'M6-18';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L06-1.3';
        end #derive ::> MOE_L06::'M6-19';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L06-1';
        end #derive ::> MOE_L06::'M6-20';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L06-1.1';
        end #derive ::> MOE_L06::'M6-21';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L06-1.2';
        end #derive ::> MOE_L06::'M6-22';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3.4';
        end #derive ::> MOE_L06::'M6-23';
    }
    #derivation connection {
        end #original ::> MOE_Budget::'L02-3.3';
        end #derive ::> MOE_L06::'M6-24';
    }
    #derivation connection {
        end #original ::> MOE::'MoE-8';
        end #derive ::> MOE_L06::'M6-25';
    }
}
