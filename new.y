%{   #include  <string.h>
     int yyval();
	 int b = 4;
	 int res = 0 ;
     int nb_colonne=1;
    int nb_ligne=1;
	int sauvRecherche ;
	char SauvType[20] ;
    char Sauvnom[20] ;
	char SauvVar[20] ;
	#define YYDEBUG 1
%}
%type<ch> VAL 
%type<entier> OPERATEUR
%type<entier> OPERANDE
%type<entier> EXPARI
%debug
%union {     char* op;
			 char* ch;
			 char* entier;
			 
		   }
%token <ch> mc_const mc_mov mc_to mc_acc aero pvg mc_disp form_str form_car form_int form_real mc_AND mc_OR mc_NOT mc_if mc_else mc_end deuxpoint mc_diff mc_g mc_l mc_ge mc_le mc_eg <entier>cst_signe <entier>cst_real_signe point <entier>car <entier>chaine <entier>cst_real par_ouvrante par_fermante  mc_id_div <EXPARI>plus <EXPARI>moins <EXPARI>divis <EXPARI>mul mc_pg_id <ch> mc_idf mc_data_div mc_work_sec mc_pro_div mc_line <entier>cst vrg mc_size <ch>aff <ch>mc_int <ch>mc_real <ch>mc_char <ch>mc_str barre the_end err
%start S
%%
S : mc_id_div mc_pg_id mc_idf mc_data_div mc_work_sec DEC mc_pro_div INST the_end {printf("reconnue");YYACCEPT;}
;
DEC : mc_const mc_idf DM DEC  {strcpy(Sauvnom , $2);insererConst($2);  } 
   | LISTVAR DEC | mc_idf mc_line cst vrg mc_size cst TYPE DEC 
   |    
;
DM : aff VAL point
						| TYPE  point 
						  { insererType(Sauvnom , SauvType );}
			      
						  
						
;

VAL : cst { insererValCh($<ch>-1 , $<ch>1, "oui"); strcpy(SauvVar , $1);} | cst_real { insererValCh($<ch>-1 , $<ch>1, "oui");strcpy(SauvVar , $1);} | cst_real_signe {insererValCh($<ch>-1 , $<ch>1, "oui"); strcpy(SauvVar , $1);} | cst_signe {strcpy(SauvVar , $1);} | car {  insererValCh($<ch>-1 , $<ch>1, "oui"); strcpy(SauvVar , $1);} | chaine {insererValCh($<ch>-1 , $<ch>1, "oui"); strcpy(SauvVar , $1);} 
;
LISTVAR: mc_idf barre LISTVAR | mc_idf TYPE
;
TYPE: mc_int {strcpy(SauvType , $1);} | mc_real {strcpy(SauvType , $1);} | mc_char {strcpy(SauvType , $1);} | mc_str {strcpy(SauvType , $1);}
;
INST :  mc_idf aff EXP point INST { if(recherche($1) != -1 ){if ( a_valeur($1)== 0 && estConst($1)==0){printf("tu essaye de redeclarer une variable constante técon ! ");}}} |
COND point INST | ES point INST | BOUCLE point INST
   | 
;
EXP : EXPARI | EXPLOG 
; 
EXPARI: OPERANDE  | EXPARI OPERATEUR OPERANDE {if(strcmp($2,"/")== 0 && strcmp($3,"/")== 0 ){printf("ERROR ZERO DIVISION");}}  | mc_idf | par_ouvrante EXPARI par_fermante
;
OPERANDE :  cst  | cst_real | cst_signe  | cst_real_signe  | chaine | car 
;
OPERATEUR : plus | moins | divis | mul 
; 
EXPLOG : 	BOOL mc_AND EXPLOG | BOOL mc_OR EXPLOG | mc_NOT BOOL | BOOL 
;
COND : mc_if par_ouvrante BOOL par_fermante deuxpoint INST mc_else deuxpoint INST mc_end
;
BOOL : EXPARI COMPAR EXPARI
;
COMPAR : mc_g | mc_l | mc_ge | mc_le | mc_eg | mc_diff
;
ES : mc_acc par_ouvrante chaine deuxpoint aero mc_idf par_fermante | mc_disp par_ouvrante chaine deuxpoint mc_idf par_fermante 
;
BOUCLE : mc_mov VAR mc_to VAR INST mc_end 
;
VAR : cst | mc_idf
;
%%
main()
{
yyparse();
}
yywrap ()
{}   