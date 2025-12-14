#include "_RV_memsafe.c"
#line 1 "/workspace/examples/cve/cve_buffer_overflow.c"
#include <stdio.h>
#include <string.h>

// CVE-like: Buffer overflow vulnerability
void _RV_vulnerable_function(__RV_pmd *p1_pmd, char *p1);

static int _RV_printf_96948244577552(__RV_pmd *fmt_pmd, __RV_pmd *vp1_pmd, const char *fmt, char *vp1)
{
int ret;
const char *p = fmt;
unsigned char is_string[2] = {0};
unsigned char fmt_cnt = 0, i = 1;
while(p && *p != '\0')
{
  if(*p == '%' && *(p+1) == '%')
  {
    p = p + 2;
  }
  else if(*p == '%' && *(p+1) == '*' && *(p+2) == 'd')
  {
    p = p + 3; fmt_cnt+=2;
  }
  else if(*p == '%')
  {
    do {
      p++;
      if('0' <= *p && *p <= '9') continue;
      if(*p == '.' || *p == '*') continue;
      if(*p == 's')
        { is_string[i++] = 1; break; }
      else if(*p == '[')
        { is_string[i++] = 1; break; }
      else
        { is_string[i++] = 0; break; }
    } while(1);
    p++; fmt_cnt++;
  }
  else
  {
    p++;
  }
}
if(fmt_cnt > 1)
{
  fprintf(stderr, "examples/cve/cve_buffer_overflow.c: In function 'printf':\n");
  fprintf(stderr, "examples/cve/cve_buffer_overflow.c:9:12: error: the format string \"Buffer: %%s\\n\" takes %d format specifiers but printf has only 1 data arguments. [spatial error]\n", fmt_cnt);
}
__RV_check_dpv(fmt_pmd, fmt, p-fmt+1, "examples/cve/cve_buffer_overflow.c", "printf", 9, 12, "\"Buffer: %s\\n\"");
if(is_string[1] == 1 && vp1)
__RV_check_dpv(vp1_pmd, vp1, __RV_sstrlen(vp1)+1, "examples/cve/cve_buffer_overflow.c", "printf", 9, 28, "buffer");
ret = printf("Buffer: %s\n", vp1);
__RV_pmd_free_null_ptr(fmt_pmd);
__RV_pmd_free_null_ptr(vp1_pmd);
return ret;
}

void vulnerable_function(char *input) {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
__RV_pmd _RV_pmd_input_96948244575032 = __RV_pmd_init_val;
__RV_pmd _RV_pmd_96948244577168 = __RV_pmd_init_val;
__RV_pmd *_RV_param_pmds = (
  __RV_pmd_cp_fmd_pmd(&_RV_pmd_input_96948244575032, __RV_fmd_tbl_lookup_fpmd((__RV_func_addr)vulnerable_function, 0))
  );

    char buffer[10];
    // Dangerous: no bounds checking
    _RV_strcpy(&_RV_pmd_96948244577168, __RV_pmd_create(NULL, __RV_stack_sa, __RV_stack, (void *)(buffer), (char*)buffer+sizeof(char [10])), &_RV_pmd_input_96948244575032, buffer, input, "examples/cve/cve_buffer_overflow.c", "strcpy", 8, 12, "buffer", 8, 20, "input");  // Potential buffer overflow
    _RV_printf_96948244577552(__RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("Buffer: %s\n"), "Buffer: %s\n"+12), __RV_pmd_create(NULL, __RV_stack_sa, __RV_stack, (void *)(buffer), (char*)buffer+sizeof(char [10])), "Buffer: %s\n", buffer);

_RV_lbl_96948244577672:
__RV_pmd_set_null(&_RV_pmd_input_96948244575032);
__RV_pmd_set_null(&_RV_pmd_96948244577168);
__RV_stack_sa->stat = __RV_invalid;
__RV_stat_node_dec(__RV_stack_sa);
return;
}

void _RV_vulnerable_function(__RV_pmd *p1_pmd, char *p1)
{
  __RV_fmd_tbl_create((__RV_func_addr)vulnerable_function, 1);
  __RV_fmd_tbl_update_pmd((__RV_func_addr)vulnerable_function, 0, p1_pmd);
  vulnerable_function(p1);
  __RV_fmd_tbl_remove((__RV_func_addr)vulnerable_function);
  __RV_pmd_free_null_ptr(p1_pmd);
}

static int _RV_printf_96948244578872(__RV_pmd *fmt_pmd, __RV_pmd *vp1_pmd, const char *fmt, char *vp1)
{
int ret;
const char *p = fmt;
unsigned char is_string[2] = {0};
unsigned char fmt_cnt = 0, i = 1;
while(p && *p != '\0')
{
  if(*p == '%' && *(p+1) == '%')
  {
    p = p + 2;
  }
  else if(*p == '%' && *(p+1) == '*' && *(p+2) == 'd')
  {
    p = p + 3; fmt_cnt+=2;
  }
  else if(*p == '%')
  {
    do {
      p++;
      if('0' <= *p && *p <= '9') continue;
      if(*p == '.' || *p == '*') continue;
      if(*p == 's')
        { is_string[i++] = 1; break; }
      else if(*p == '[')
        { is_string[i++] = 1; break; }
      else
        { is_string[i++] = 0; break; }
    } while(1);
    p++; fmt_cnt++;
  }
  else
  {
    p++;
  }
}
if(fmt_cnt > 1)
{
  fprintf(stderr, "examples/cve/cve_buffer_overflow.c: In function 'printf':\n");
  fprintf(stderr, "examples/cve/cve_buffer_overflow.c:14:16: error: the format string \"Usage: %%s <input_string>\\n\" takes %d format specifiers but printf has only 1 data arguments. [spatial error]\n", fmt_cnt);
}
__RV_check_dpv(fmt_pmd, fmt, p-fmt+1, "examples/cve/cve_buffer_overflow.c", "printf", 14, 16, "\"Usage: %s <input_string>\\n\"");
if(is_string[1] == 1 && vp1)
__RV_check_dpv(vp1_pmd, vp1, __RV_sstrlen(vp1)+1, "examples/cve/cve_buffer_overflow.c", "printf", 14, 46, "argv[0]");
ret = printf("Usage: %s <input_string>\n", vp1);
__RV_pmd_free_null_ptr(fmt_pmd);
__RV_pmd_free_null_ptr(vp1_pmd);
return ret;
}

int _RV_main(int argc, char *argv[]) {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
int _RV_ret_val;
__RV_pmd _RV_pmd_argv_96948244577968 = __RV_pmd_init_val;
__RV_pmd *_RV_param_pmds = (
__RV_pmd_var_update_argv(argc, &_RV_pmd_argv_96948244577968, argv)
  );

    if (argc < 2) {
        _RV_printf_96948244578872(__RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("Usage: %s <input_string>\n"), "Usage: %s <input_string>\n"+26), __RV_pmd_tbl_lookup((__RV_ptr_addr)&argv[0]), "Usage: %s <input_string>\n", argv[__RV_check_dpv_ss(&_RV_pmd_argv_96948244577968, argv, 0, sizeof(char *), "examples/cve/cve_buffer_overflow.c", "main", 14, 51, "argv[0]")]);
        {
  _RV_ret_val = ( 1);
  _RV_ret_flag = 1;
  goto _RV_lbl_96948244579040;
  }
    
_RV_lbl_96948244579040:
if(_RV_ret_flag) goto _RV_lbl_96948244579440;
}
    _RV_vulnerable_function(__RV_pmd_tbl_lookup((__RV_ptr_addr)&argv[1]), argv[__RV_check_dpv_ss(&_RV_pmd_argv_96948244577968, argv, 1, sizeof(char *), "examples/cve/cve_buffer_overflow.c", "main", 17, 30, "argv[1]")]);
    {
  _RV_ret_val = ( 0);
  _RV_ret_flag = 1;
  goto _RV_lbl_96948244579440;
  }

_RV_lbl_96948244579440:
__RV_pmd_var_remove_argv(argc, &_RV_pmd_argv_96948244577968, argv);
__RV_stack_sa->stat = __RV_invalid;
__RV_stat_node_dec(__RV_stack_sa);
return _RV_ret_val;
}

int main(int argc, char **argv)
{
  int ret_val;
  __RV_global_init_code();
  ret_val = _RV_main(argc, argv);
  __RV_print_error_count();
  return ret_val;
}

