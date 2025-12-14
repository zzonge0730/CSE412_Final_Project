#include "_RV_memsafe.c"
#line 1 "/workspace/examples/lib_cves/libjpeg_cve_test.c"
#include <stdio.h>
#include <stdlib.h>
#include <jpeglib.h>
#include <setjmp.h>

// Simplified libjpeg CVE test case
// CVE-2020-14152: Buffer over-read in jpeg_read_scanlines
struct my_error_mgr {
    struct jpeg_error_mgr pub;
    jmp_buf setjmp_buffer;
};

void my_error_exit(j_common_ptr cinfo) {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
__RV_pmd _RV_pmd_myerr_96765282573952 = __RV_pmd_init_val;

    struct my_error_mgr *myerr = (struct my_error_mgr *)cinfo->err;
    _RV_longjmp(__RV_pmd_create(NULL, __RV_pmd_get_snda(&_RV_pmd_myerr_96765282573952), __RV_pmd_get_stat(&_RV_pmd_myerr_96765282573952), (void *)(__RV_max_ptr(myerr->setjmp_buffer, __RV_pmd_get_base(&_RV_pmd_myerr_96765282573952))), __RV_min_ptr((char*)myerr->setjmp_buffer+sizeof(struct __jmp_buf_tag [1]), __RV_pmd_get_bound(&_RV_pmd_myerr_96765282573952))), myerr->setjmp_buffer, 1, "examples/lib_cves/libjpeg_cve_test.c", "longjmp", 15, 13, "myerr->setjmp_buffer");

_RV_lbl_96765282574440:
__RV_pmd_set_null(&_RV_pmd_myerr_96765282573952);
__RV_stack_sa->stat = __RV_invalid;
__RV_stat_node_dec(__RV_stack_sa);
return;
}

static int _RV_printf_96765282575680(__RV_pmd *fmt_pmd, __RV_pmd *vp1_pmd, const char *fmt, char *vp1)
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
  fprintf(stderr, "examples/lib_cves/libjpeg_cve_test.c: In function 'printf':\n");
  fprintf(stderr, "examples/lib_cves/libjpeg_cve_test.c:20:16: error: the format string \"Usage: %%s <jpg_file>\\n\" takes %d format specifiers but printf has only 1 data arguments. [spatial error]\n", fmt_cnt);
}
__RV_check_dpv(fmt_pmd, fmt, p-fmt+1, "examples/lib_cves/libjpeg_cve_test.c", "printf", 20, 16, "\"Usage: %s <jpg_file>\\n\"");
if(is_string[1] == 1 && vp1)
__RV_check_dpv(vp1_pmd, vp1, __RV_sstrlen(vp1)+1, "examples/lib_cves/libjpeg_cve_test.c", "printf", 20, 42, "argv[0]");
ret = printf("Usage: %s <jpg_file>\n", vp1);
__RV_pmd_free_null_ptr(fmt_pmd);
__RV_pmd_free_null_ptr(vp1_pmd);
return ret;
}

static int _RV_fprintf_96765282578016(__RV_pmd *stm_pmd, __RV_pmd *fmt_pmd, __RV_pmd *vp2_pmd, FILE *stream, const char *fmt, char *vp2)
{
int ret;
const char *p = fmt;
unsigned char is_string[3] = {0};
unsigned char fmt_cnt = 0, i = 2;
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
  fprintf(stderr, "examples/lib_cves/libjpeg_cve_test.c: In function 'fprintf':\n");
  fprintf(stderr, "examples/lib_cves/libjpeg_cve_test.c:31:25: error: the format string \"can't open %%s\\n\" takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\n", fmt_cnt);
}
__RV_check_dpv(stm_pmd, stream, sizeof(FILE), "examples/lib_cves/libjpeg_cve_test.c", "fprintf", 149, 16, "stderr");
__RV_check_dpv(fmt_pmd, fmt, p-fmt+1, "examples/lib_cves/libjpeg_cve_test.c", "fprintf", 31, 25, "\"can't open %s\\n\"");
if(is_string[2] == 1 && vp2)
__RV_check_dpv(vp2_pmd, vp2, __RV_sstrlen(vp2)+1, "examples/lib_cves/libjpeg_cve_test.c", "fprintf", 31, 44, "argv[1]");
ret = fprintf(stream, "can't open %s\n", vp2);
__RV_pmd_free_null_ptr(stm_pmd);
__RV_pmd_free_null_ptr(fmt_pmd);
__RV_pmd_free_null_ptr(vp2_pmd);
return ret;
}

int _RV_main(int argc, char *argv[]) {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
int _RV_ret_val;
unsigned char _RV_bc_flag_96765282581496 = 0;
__RV_pmd _RV_pmd_argv_96765282574736 = __RV_pmd_init_val;
__RV_pmd _RV_pmd_infile_96765282576496 = __RV_pmd_init_val;
__RV_pmd *_RV_param_pmds = (
__RV_pmd_var_update_argv(argc, &_RV_pmd_argv_96765282574736, argv)
  );

    if (argc < 2) {
        _RV_printf_96765282575680(__RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("Usage: %s <jpg_file>\n"), "Usage: %s <jpg_file>\n"+22), __RV_pmd_tbl_lookup((__RV_ptr_addr)&argv[0]), "Usage: %s <jpg_file>\n", argv[__RV_check_dpv_ss(&_RV_pmd_argv_96765282574736, argv, 0, sizeof(char *), "examples/lib_cves/libjpeg_cve_test.c", "main", 20, 47, "argv[0]")]);
        {
  _RV_ret_val = ( 1);
  _RV_ret_flag = 1;
  goto _RV_lbl_96765282575848;
  }
    
_RV_lbl_96765282575848:
if(_RV_ret_flag) goto _RV_lbl_96765282586232;
}
    
    struct jpeg_decompress_struct cinfo;
    struct my_error_mgr jerr;
    FILE *infile;
    JSAMPARRAY buffer;
    int row_stride;
    
    if ((infile = _RV_fopen(&_RV_pmd_infile_96765282576496, __RV_pmd_tbl_lookup((__RV_ptr_addr)&argv[1]), __RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("rb"), "rb"+3), argv[__RV_check_dpv_ss(&_RV_pmd_argv_96765282574736, argv, 1, sizeof(char *), "examples/lib_cves/libjpeg_cve_test.c", "main", 30, 30, "argv[1]")], "rb", "examples/lib_cves/libjpeg_cve_test.c", "fopen", 30, 25, "argv[1]", 30, 34, "\"rb\"")) == ( ( void * ) 0 )/*NULL*/
#line 30
                                               ) {
        _RV_fprintf_96765282578016(__RV_pmd_tbl_lookup((__RV_ptr_addr)&stderr), __RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("can't open %s\n"), "can't open %s\n"+15), __RV_pmd_tbl_lookup((__RV_ptr_addr)&argv[1]), stderr/*stderr*/
#line 31
                      , "can't open %s\n", argv[__RV_check_dpv_ss(&_RV_pmd_argv_96765282574736, argv, 1, sizeof(char *), "examples/lib_cves/libjpeg_cve_test.c", "main", 31, 49, "argv[1]")]);
        {
  _RV_ret_val = ( 1);
  _RV_ret_flag = 1;
  goto _RV_lbl_96765282578528;
  }
    
_RV_lbl_96765282578528:
if(_RV_ret_flag) goto _RV_lbl_96765282586232;
}
    
    cinfo.err = jpeg_std_error(&jerr.pub);
    jerr.pub.error_exit = my_error_exit;
    
    if (_setjmp ( jerr . setjmp_buffer )/*setjmp*/
#line 38
              /*(jerr.setjmp_buffer)*/
#line 38
                                  ) {
        jpeg_destroy_decompress(&cinfo);
        _RV_fclose(&_RV_pmd_infile_96765282576496, infile, "examples/lib_cves/libjpeg_cve_test.c", "fclose", 40, 16, "infile");
        {
  _RV_ret_val = ( 1);
  _RV_ret_flag = 1;
  goto _RV_lbl_96765282580000;
  }
    
_RV_lbl_96765282580000:
if(_RV_ret_flag) goto _RV_lbl_96765282586232;
}
    
    jpeg_create_decompress(&cinfo);
    jpeg_stdio_src(&cinfo, infile);
    jpeg_read_header(&cinfo, TRUE);
    jpeg_start_decompress(&cinfo);
    
    row_stride = cinfo.output_width * cinfo.output_components;
    buffer = (*cinfo.mem->alloc_sarray)((j_common_ptr)&cinfo, JPOOL_IMAGE, row_stride, 1);
    
    // Potential buffer over-read if image is malformed
    while (cinfo.output_scanline < cinfo.output_height) {
        jpeg_read_scanlines(&cinfo, buffer, 1);
    
_RV_lbl_96765282581496:
if(_RV_ret_flag) goto _RV_lbl_96765282586232;
if(_RV_bc_flag_96765282581496 == 1) {
_RV_bc_flag_96765282581496 = 0;
break;
}
if(_RV_bc_flag_96765282581496 == 2) _RV_bc_flag_96765282581496 = 0;
}
    
    jpeg_finish_decompress(&cinfo);
    jpeg_destroy_decompress(&cinfo);
    _RV_fclose(&_RV_pmd_infile_96765282576496, infile, "examples/lib_cves/libjpeg_cve_test.c", "fclose", 59, 12, "infile");
    
    {
  _RV_ret_val = ( 0);
  _RV_ret_flag = 1;
  goto _RV_lbl_96765282586232;
  }

_RV_lbl_96765282586232:
__RV_pmd_var_remove_argv(argc, &_RV_pmd_argv_96765282574736, argv);
__RV_pmd_set_null(&_RV_pmd_infile_96765282576496);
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

