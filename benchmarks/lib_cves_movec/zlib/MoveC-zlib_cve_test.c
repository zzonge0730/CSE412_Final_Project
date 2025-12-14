#include "_RV_memsafe.c"
#line 1 "/workspace/examples/lib_cves/zlib_cve_test.c"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <zlib.h>

// Simplified zlib CVE test case
// CVE-2022-37434: Buffer overflow in inflate
int _RV_main() {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
int _RV_ret_val;

    unsigned char compressed[100];
    unsigned char decompressed[1000];
    z_stream strm;
    
    // Initialize zlib stream
    strm.zalloc = (void *(*)(void *p1, unsigned int p2, unsigned int p3))__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.zalloc, __RV_global_sa, (void*)0, (void*)0, (void *)(0))/*Z_NULL*/
#line 14
                        ;
    strm.zfree = (void (*)(void *p1, void *p2))__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.zfree, __RV_global_sa, (void*)0, (void*)0, (void *)(0))/*Z_NULL*/
#line 15
                       ;
    strm.opaque = (void *)__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.opaque, __RV_global_sa, (void*)0, (void*)0, (void *)(0))/*Z_NULL*/
#line 16
                        ;
    strm.avail_in = 0;
    strm.next_in = (unsigned char *)__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.next_in, __RV_global_sa, (void*)0, (void*)0, (void *)(0))/*Z_NULL*/
#line 18
                         ;
    
    if (_RV_inflateInit_ ( __RV_pmd_create(NULL, __RV_stack_sa, __RV_stack, (void *)(&strm), &strm+1), __RV_pmd_create(NULL, __RV_global_sa, __RV_global, (void *)("1.2.11"), "1.2.11"+7), ( & strm ) , "1.2.11" , ( int ) sizeof ( z_stream ) )/*inflateInit*/
#line 20
                   /*(&strm)*/
#line 20
                           != 0/*Z_OK*/
#line 20
                                  ) {
        {
  _RV_ret_val = ( 1);
  _RV_ret_flag = 1;
  goto _RV_lbl_97559869526504;
  }
    
_RV_lbl_97559869526504:
if(_RV_ret_flag) goto _RV_lbl_97559869531064;
}
    
    // Potential buffer overflow if input is malformed
    strm.avail_in = sizeof(compressed);
    strm.next_in = (unsigned char *)__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.next_in, __RV_stack_sa, compressed, (char*)compressed+sizeof(unsigned char [100]), (void *)(compressed));
    strm.avail_out = sizeof(decompressed);
    strm.next_out = (unsigned char *)__RV_pmd_tbl_update_sa_ret((__RV_ptr_addr)&strm.next_out, __RV_stack_sa, decompressed, (char*)decompressed+sizeof(unsigned char [1000]), (void *)(decompressed));
    
    _RV_inflate(__RV_pmd_create(NULL, __RV_stack_sa, __RV_stack, (void *)(&strm), &strm+1), &strm, 0/*Z_NO_FLUSH*/
#line 30
                             );
    _RV_inflateEnd(__RV_pmd_create(NULL, __RV_stack_sa, __RV_stack, (void *)(&strm), &strm+1), &strm);
    
    {
  _RV_ret_val = ( 0);
  _RV_ret_flag = 1;
  goto _RV_lbl_97559869531064;
  }

_RV_lbl_97559869531064:
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.next_in);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.next_out);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.msg);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.state);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.zalloc);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.zfree);
__RV_pmd_tbl_remove((__RV_ptr_addr)&strm.opaque);
__RV_stack_sa->stat = __RV_invalid;
__RV_stat_node_dec(__RV_stack_sa);
return _RV_ret_val;
}

int main()
{
  int ret_val;
  __RV_global_init_code();
  ret_val = _RV_main();
  __RV_print_error_count();
  return ret_val;
}

