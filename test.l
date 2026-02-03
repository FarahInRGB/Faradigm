%{  #include <string.h>
    #include "new.tab.h"
	#include "fonctions.h"
    extern nb_colonne ;
    extern nb_ligne;
    int yyerror ( char* s)  
 {
    printf ("Erreur Syntaxique a ligne %d a colonne %d l'entité %s \n", nb_ligne , nb_colonne - strlen(yytext) , yytext);
  }
    
	
	
%}
car ['].[']
chaine ["](.+)["]
lettreM [A-Z]
lettre [a-zA-Z]
chiffre0 [1-9]
chiffre [0-9]
IDF {lettreM}({lettre}|{chiffre})*
cst_real [1-9]+"."{chiffre}+|"0""."{chiffre}+
cst_real_signe "+"{chiffre0}+"."{chiffre}+|"-"{chiffre0}+"."{chiffre}+ 
cst [1-9]+"0"*|"0"
cst_signe "+"{chiffre}+|"-"{chiffre}+       
Comment #.*!
%%
"Const" {nb_colonne= nb_colonne + strlen(yytext); printf("mot cle constante\n"); strcpy(yylval.ch , yytext ); return mc_const;}	   
"IDENTIFICATION DIVISION." {nb_colonne= nb_colonne + strlen(yytext); printf("division idf\n"); return mc_id_div; }
"PROGRAM-ID." {nb_colonne= nb_colonne + strlen(yytext); printf("section programme\n"); return mc_pg_id;}
"DATA DIVISION." {nb_colonne= nb_colonne + strlen(yytext);printf("division de la data\n"); return mc_data_div; }
"WORKING STORAGE SECTION." {nb_colonne= nb_colonne + strlen(yytext); printf("section de travaille\n");return mc_work_sec;}
"ACCEPT" {nb_colonne= nb_colonne + strlen(yytext); printf("mot cle de lecture\n"); return mc_acc;}
"DISPLAY" {nb_colonne= nb_colonne + strlen(yytext); printf("mot cle affichage\n"); return mc_disp;}
"@" {nb_colonne= nb_colonne + strlen(yytext); printf("indicateur variable\n"); return aero;}
"|" {nb_colonne= nb_colonne + strlen(yytext); printf("barre separatrice\n"); return barre;}
"," {nb_colonne= nb_colonne + strlen(yytext); printf("virgule tableau\n"); return vrg;}
{car} { printf("c'est un caractere mon amie ");  yylval.entier = strdup(yytext); return car;}
{chaine} { printf("c'est une chaine mon amie "); yylval.entier = strdup(yytext); return chaine;}
{cst} {if(((-32768)<= (atoi(yytext)))&&((atoi(yytext))<=32767))
                    {  
					    printf("entier reconnue\n");
						
					}
					else{
					    printf("entier hors intervalle\n");
					     }
		nb_colonne= nb_colonne + strlen(yytext); 
		yylval.entier = strdup(yytext);
		return cst;
	  }
{cst_real} {nb_colonne= nb_colonne + strlen(yytext); printf("real\n");  yylval.ch = strdup(yytext);  return cst_real; }
{cst_signe} {if(((-32768)<= (atoi(yytext)))&&((atoi(yytext))<=32767))
                    {  
					    printf("entier reconnue\n");
						
					}
					else{
					    printf("entier hors intervalle\n");
					     }
		nb_colonne= nb_colonne + strlen(yytext);
        yylval.ch = strdup(yytext);
		return cst_signe;
	  }
{cst_real_signe} {nb_colonne= nb_colonne + strlen(yytext); printf("real\n"); strcpy(yylval.ch , yytext); return cst_real_signe; } 
"+" {nb_colonne= nb_colonne + strlen(yytext); printf("plus\n"); strcpy(yylval.op , yytext); return plus;}
"-" {nb_colonne= nb_colonne + strlen(yytext); printf("moins\n"); strcpy(yylval.op , yytext);  return moins;}
"/" {nb_colonne= nb_colonne + strlen(yytext); printf("division\n"); strcpy(yylval.op , yytext);  return divis;}
"*" {nb_colonne= nb_colonne + strlen(yytext); printf("fois\n"); strcpy(yylval.op , yytext);  return mul;}
"#" {nb_colonne= nb_colonne + strlen(yytext); printf("specificateur de chaine\n"); return form_str;}
"&" {nb_colonne= nb_colonne + strlen(yytext); printf ("specificateur de caractere\n "); return form_car;}
"$" {nb_colonne= nb_colonne + strlen(yytext); printf("specificateur d'entier\n  "); return form_int;}
"%" {nb_colonne= nb_colonne + strlen(yytext); printf("specificateur de reel\n  "); return form_real;}
".AND." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur Et logique\n "); return mc_AND;}
".OR." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur Ou logique\n"); return mc_OR; }
".NOT." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur Negation\n"); return mc_NOT;}
".G." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur comparaison plus grand\n"); return mc_g;}
".GE." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur comparaison plus grand ou egal\n"); return mc_ge;}
".L." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur comparaison plus petit\n"); return mc_l;}
".LE." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur comparaison plus petit ou egal\n"); return mc_le;}
".EQ." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur egal\n"); return mc_eg;}
".DI." {nb_colonne= nb_colonne + strlen(yytext); printf("operateur different\n"); mc_diff;}
"("  {nb_colonne= nb_colonne + strlen(yytext); printf("parentheseouv\n"); return par_ouvrante;}
")"  {nb_colonne= nb_colonne + strlen(yytext); printf("parenthesferm\n"); return par_fermante;}
"=" {nb_colonne= nb_colonne + strlen(yytext); printf("EQUAL\n"); strcmp(yylval.ch ,yytext); return aff;}
"." {return point;}
"INTEGER" {nb_colonne= nb_colonne + strlen(yytext); printf("entiertype\n"); strcpy(yylval.ch ,"entier"); return mc_int;}
"FLOAT" {nb_colonne= nb_colonne + strlen(yytext); printf("floattype\n"); strcpy(yylval.ch ,"reel"); return mc_real; }
"CHAR" {nb_colonne= nb_colonne + strlen(yytext); printf("chartype\n"); strcpy(yylval.ch ,"caractere"); return mc_char;}
"STRING" {nb_colonne= nb_colonne + strlen(yytext); printf("stringtype\n"); strcpy(yylval.ch ,"chaine"); return mc_str;}
"LINE" {nb_colonne= nb_colonne + strlen(yytext);printf("line\n"); return mc_line;}
"SIZE" {nb_colonne= nb_colonne + strlen(yytext);printf("size\n"); return mc_size;}
{Comment} {nb_colonne= nb_colonne + strlen(yytext);}
[ \t] {nb_colonne= nb_colonne + strlen(yytext);}
\n {nb_ligne++;    
    nb_colonne = 1;}
";" {nb_colonne= nb_colonne + strlen(yytext); return pvg;  }
"PROCEDURE DIVISION." {nb_colonne= nb_colonne + strlen(yytext); printf("procdivision\n");return mc_pro_div;}
"STOP RUN" {nb_colonne= nb_colonne + strlen(yytext); printf("endofprogram\n"); return the_end; }
"IF" {nb_colonne= nb_colonne + strlen(yytext); printf("if reconnue\n"); return mc_if;}
"ELSE" {nb_colonne= nb_colonne + strlen(yytext); printf("else reconnue\n"); return mc_else;}
"MOVE" {nb_colonne= nb_colonne + strlen(yytext); printf("move reconnue\n"); return mc_mov; }
"TO" {nb_colonne= nb_colonne + strlen(yytext); printf("to reconnue\n"); return mc_to;}
"END" {nb_colonne= nb_colonne + strlen(yytext); printf("END reconnue\n"); return mc_end; }
":" {nb_colonne= nb_colonne + strlen(yytext); printf("deux points\n");  return deuxpoint;}
{IDF} { if(strlen(yytext) > 8){
               printf("erreur idf trop long : %s\n",yytext); }
		else{
			   printf("c'est un idf \n");} 
		
		 nb_colonne= nb_colonne + strlen(yytext);	
		  yylval.ch = strdup(yytext);
		 inserer( yytext , "idf" ); 
       	 return mc_idf;	 
	  }	

. {  
     printf("erreur lexicale à la ligne %d , la colonne %d l'entite: %s\n ", nb_ligne ,nb_colonne,yytext ); 
	 nb_colonne= nb_colonne + strlen(yytext);
	 return err;
	}
%%
