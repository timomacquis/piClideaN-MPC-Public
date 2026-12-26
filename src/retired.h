/* Handles kept only so that the 4096 published parameter indices never move.
 * They hold no value, start nothing and are never shown. Original, MIT. */
static int retired_in(const char *key,const char *const *keys,int n){for(int i=0;i<n;i++)if(!strcmp(key,keys[i]))return 1;return 0;}
static int retired_number(const char *key){
 static const char *const keys[]={"mapping_label","port_label","mod_trace1_23"};int i;
 return parse_suffix(key,"name",16,&i)||retired_in(key,keys,3);
}
static int retired_text(const char *key){
 static const char *const keys[]={"line_label","target_label","step_scope","line_scope"};
 return retired_in(key,keys,4);
}
static int retired_set(const char *key){return retired_number(key)||retired_text(key)||!strcmp(key,"step_label");}
static int retired_get(Engine *e,const char *key,char *b,int size){
 char bare[32];size_t n=strlen(key);if(n>=sizeof bare)return -1;memcpy(bare,key,n+1);
 const int display=n>8&&!strcmp(key+n-8,"_display");if(display)bare[n-8]=0;
 if(!strcmp(bare,"step_label"))return snprintf(b,size,"%s",e->bank_notice);
 if(retired_text(bare))return snprintf(b,size,"%s","");
 return retired_number(bare)?snprintf(b,size,"%s",display?"":"0"):-1;
}
