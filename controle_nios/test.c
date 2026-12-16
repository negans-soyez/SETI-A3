
#define main mesure
#include "../RENDU/Annexes/TP2/Q2b_Racine_C/mesure_avec_sans_appel.c"
#undef main
#include "../RENDU/Annexes/TP2/Q4_Instruction/sqrt.c"
int main(void){
 unsigned i,x;
 init_tableau();test_sqrt();
 for(i=0;i<65536;i++){
 x=i*i;
 if(mon_sqrt(x)!=i || my_sqrt(x)!=i) return 1;
 if(i && (mon_sqrt(x-1)!=i-1 || my_sqrt(x-1)!=i-1)) return 2;
 }
 if(mon_sqrt(UINT32_MAX)!=65535 || my_sqrt(UINT32_MAX)!=65535) return 3;
 puts("OK 131072 valeurs");
 return 0;
}