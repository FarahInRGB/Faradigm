extern YYSTYPE yylval;
// declaration de la table des symboles
	typedef struct 
	{ 
	   char NomEntite[30];
	   char Code[30];
	   char type[30];
	   int constante ;
	   char val[20];
	   char a_val[10];
	}TYPE_T_SYMBOLE;
	
	TYPE_T_SYMBOLE ts[200];
	
	int cpt =0 ;
    	
	int recherche(char* entite) {
        int i = 0;
     while(i<cpt){
            if(strcmp(ts[i].NomEntite,entite) == 0 ) {
      		  return i;}  
			else{
            i++;}
        }
        return -1;
    }
    	
	void inserer ( char entite[] , char code[] ){
	     if (recherche(entite) == -1 ) 
		{ 
		   strcpy(ts[cpt].NomEntite , entite ) ;
		   
		   strcpy(ts[cpt].Code , code ) ;
           cpt++;
	
		}
    }
	
	int a_valeur(char entite[]){
	    if (recherche(entite) != -1 ) {
		    int j = recherche(entite) ;
			if ( strcmp(ts[j].a_val , "oui") == 0  ) { printf("oui");return 0 ;}
     
            	 
		}
		return -1;
    }	
    
    int  insererType(char entite[] , char x[] ) {
        int j = recherche ( entite ) ;
        if ( j != -1 ) {
		
			  strcpy(ts[j].type , x ) ; 
			 
        }
		return 0;
    }
	
	int insererValCh(char entite[], char x[] , char rep[] ) {
	    int j ;int i ; int b = 0 ; char ah[20]; char val [20]; char temp[20] ;
	    strcpy( ah , x) ;
        j 	 =  recherche ( entite ) ;	
	    i = 1 ;
		if ( ah[0] == '\'' )
		{while(  ah[i] != '\'' ){
		    val[i-1] = ah[i] ;
			i++;
		}
		  val[i-1] = '\0';
		 insererType(entite, "caractere");
		  strcpy(  ts[j].val , val ) ;
		  strcpy(  ts[j].a_val, rep ) ; 
		}
		else{if ( ah[0] == '"')
		{for( i = 1 ; i< strlen(ah) - 1 ; i ++ ){
		    val[i-1] = ah[i] ;
		}
		 
		  insererType(entite, "chaine");
		 strcpy(  ts[j].val, x ) ;
		strcpy(  ts[j].a_val, "oui" ) ;   } 
		else {
			i = 0 ;
		while(i<strlen(x) && b == 0 ) {
		    if(x[i]== '.'){ b = 1 ; }
			i++;
		}	
		if(b==1){insererType(entite, "reel");
		          strcpy(  ts[j].val , x ) ;
		strcpy(  ts[j].a_val, rep ) ; }    
          else{   insererType(entite, "entier");
		          strcpy(  ts[j].val , x ) ;
		strcpy(  ts[j].a_val, rep ) ;}     }    		}
			
			 return 0;
	}

    void insererConst(char entite[]){
	    int j = recherche(entite);
		ts[j].constante = 0 ;
		}

    int estConst ( char entite[] ) { 
	    int  i = recherche(entite ) ;
		if ( i != -1 ) { if (ts[i].constante == 0 ) {return 0;} }
		return -1;
    }
	