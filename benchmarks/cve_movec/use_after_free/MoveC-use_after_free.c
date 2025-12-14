#include "_RV_memsafe.c"
#line 1 "/workspace/examples/cve/cve_use_after_free.c"
#include <stdio.h>
#include <stdlib.h>

// CVE-like: Use-after-free vulnerability
void vulnerable_function() {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
__RV_pmd _RV_pmd_ptr_98006988802304 = __RV_pmd_init_val;

    int *ptr = (int*)_RV_malloc(&_RV_pmd_ptr_98006988802304, sizeof(int));
    *(int *)__RV_check_dpv(&_RV_pmd_ptr_98006988802304, ptr, sizeof(int), "examples/cve/cve_use_after_free.c", "vulnerable_function", 7, 6, "ptr") = 42;
    _RV_free(&_RV_pmd_ptr_98006988802304, ptr, "examples/cve/cve_use_after_free.c", "free", 8, 10, "ptr");
    // Dangerous: using freed memory
    printf("Value: %d\n", *(int *)__RV_check_dpv(&_RV_pmd_ptr_98006988802304, ptr, sizeof(int), "examples/cve/cve_use_after_free.c", "vulnerable_function", 10, 28, "ptr"));  // Use-after-free

_RV_lbl_98006988803528:
__RV_pmd_set_null(&_RV_pmd_ptr_98006988802304);
__RV_stack_sa->stat = __RV_invalid;
__RV_stat_node_dec(__RV_stack_sa);
return;
}

int _RV_main() {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
int _RV_ret_val;

    vulnerable_function();
    {
  _RV_ret_val = ( 0);
  _RV_ret_flag = 1;
  goto _RV_lbl_98006988804000;
  }

_RV_lbl_98006988804000:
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

