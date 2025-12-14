#include "_RV_memsafe.c"
#line 1 "/workspace/examples/cve/cve_oob.c"
#include <stdio.h>

// CVE-like: Out-of-bounds array access
void vulnerable_function() {
__RV_stat_node *__RV_stack_sa = __RV_stat_node_create(__RV_stack, 1);
unsigned char _RV_ret_flag = 0;
unsigned char _RV_bc_flag_103695966534136 = 0;

    int arr[5] = {1, 2, 3, 4, 5};
    // Dangerous: accessing beyond array bounds
    for (int i = 0; i <= 10; i++) {  // Should be i < 5
        printf("arr[%d] = %d\n", i, arr[__RV_check_dpc_ss(arr, (char*)arr+sizeof(int [5]), arr, i, sizeof(int), "examples/cve/cve_oob.c", "vulnerable_function", 8, 41, "arr[i]")]);  // OOB access
    
_RV_lbl_103695966534136:
if(_RV_ret_flag) goto _RV_lbl_103695966534216;
if(_RV_bc_flag_103695966534136 == 1) {
_RV_bc_flag_103695966534136 = 0;
break;
}
if(_RV_bc_flag_103695966534136 == 2) _RV_bc_flag_103695966534136 = 0;
}

_RV_lbl_103695966534216:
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
  goto _RV_lbl_103695966534672;
  }

_RV_lbl_103695966534672:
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

