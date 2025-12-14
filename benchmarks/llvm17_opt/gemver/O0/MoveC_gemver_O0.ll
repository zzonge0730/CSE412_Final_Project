; ModuleID = '/workspace/examples/llvm17/MoveC-gemver.c'
source_filename = "/workspace/examples/llvm17/MoveC-gemver.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__RV_stat_node = type { i32, i64 }
%struct.__RV_pmd = type { ptr, ptr, ptr, i8 }
%struct.__RV_fmd_pmd = type { ptr, ptr, ptr }
%struct.__RV_fmd = type { ptr, i8, ptr, ptr }
%struct.__RV_hashtbl = type { ptr, i64, i64, i64 }
%struct._IO_FILE = type { i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i32, i32, i64, i16, i8, [1 x i8], ptr, i64, ptr, ptr, ptr, ptr, i64, i32, [20 x i8] }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }

@__RV_error_count = dso_local global i64 0, align 8
@stderr = external global ptr, align 8
@.str = private unnamed_addr constant [20 x i8] c"1 error generated.\0A\00", align 1
@.str.1 = private unnamed_addr constant [23 x i8] c"%lu errors generated.\0A\00", align 1
@.str.2 = private unnamed_addr constant [25 x i8] c"The pmd does not exist.\0A\00", align 1
@.str.3 = private unnamed_addr constant [31 x i8] c"The pmd is [%p, %p), status = \00", align 1
@.str.4 = private unnamed_addr constant [8 x i8] c"(null)\0A\00", align 1
@.str.5 = private unnamed_addr constant [11 x i8] c"(%d, %lu)\0A\00", align 1
@.str.6 = private unnamed_addr constant [43 x i8] c"error: memory leak of the block [%p, %p).\0A\00", align 1
@.str.7 = private unnamed_addr constant [85 x i8] c"error: memory leak of the block [%p, %p), the last pointer is a function parameter.\0A\00", align 1
@_RV_TRIE_PRIMARY_ENTRIES = dso_local constant i64 8388608, align 8
@_RV_TRIE_SECONDARY_ENTRIES = dso_local constant i64 4194304, align 8
@.str.8 = private unnamed_addr constant [27 x i8] c"trie_primary != (void *)-1\00", align 1
@.str.9 = private unnamed_addr constant [41 x i8] c"/workspace/examples/llvm17/_RV_memsafe.c\00", align 1
@__PRETTY_FUNCTION__.__RV_trie_create = private unnamed_addr constant [34 x i8] c"__RV_pmd **__RV_trie_create(void)\00", align 1
@.str.10 = private unnamed_addr constant [28 x i8] c"trie_secondary != (void*)-1\00", align 1
@__PRETTY_FUNCTION__.__RV_trie_create_secondary = private unnamed_addr constant [43 x i8] c"__RV_pmd *__RV_trie_create_secondary(void)\00", align 1
@__RV_trie_get_trie_ref_pmd.tbl = internal global ptr null, align 8
@__RV_hashtbl_get_hashtbl_ref_fmd.tbl = internal global ptr null, align 8
@.str.11 = private unnamed_addr constant [43 x i8] c"The pmd of %s (addr = %p) does not exist.\0A\00", align 1
@.str.12 = private unnamed_addr constant [49 x i8] c"The pmd of %s (addr = %p) is [%p, %p), status = \00", align 1
@.str.13 = private unnamed_addr constant [43 x i8] c"The fpmd of %s (param %d) does not exist.\0A\00", align 1
@.str.14 = private unnamed_addr constant [49 x i8] c"The fpmd of %s (param %d) is [%p, %p), status = \00", align 1
@.str.15 = private unnamed_addr constant [91 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' is NULL. [spatial error]\0A\00", align 1
@.str.16 = private unnamed_addr constant [150 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str.17 = private unnamed_addr constant [164 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to an invalid object (original block is [%p, %p)). [temporal error]\0A\00", align 1
@.str.18 = private unnamed_addr constant [148 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to a function %p, not a data block. [segment error]\0A\00", align 1
@.str.19 = private unnamed_addr constant [135 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) is out of the block [%p, %p). [spatial error]\0A\00", align 1
@.str.20 = private unnamed_addr constant [138 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str.21 = private unnamed_addr constant [152 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) points to an invalid object (original block is [%p, %p)). [temporal error]\0A\00", align 1
@.str.22 = private unnamed_addr constant [150 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) does not point to a function, but a data block [%p, %p). [segment error]\0A\00", align 1
@.str.23 = private unnamed_addr constant [132 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) is not the address of the function %p. [spatial error]\0A\00", align 1
@stdin = external global ptr, align 8
@_RV_tmpnam.temp_file = internal global [20 x i8] c"tmp_XXXXXX\00\00\00\00\00\00\00\00\00\00", align 16
@__RV_static_sa = dso_local global ptr null, align 8
@stdout = external global ptr, align 8
@.str.24 = private unnamed_addr constant [23 x i8] c"%s: In function '%s':\0A\00", align 1
@.str.25 = private unnamed_addr constant [109 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str.26 = private unnamed_addr constant [137 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) points to an invalid object (original block is [%p, %p)). [temporal error][illegal free]\0A\00", align 1
@.str.27 = private unnamed_addr constant [140 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) does not point to a heap object (original block is [%p, %p)). [segment error][illegal free]\0A\00", align 1
@.str.28 = private unnamed_addr constant [132 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) is not the base address (original block is [%p, %p)). [spatial error][illegal free]\0A\00", align 1
@__RV_global_sa = dso_local global ptr null, align 8
@.str.29 = private unnamed_addr constant [46 x i8] c"error: unhandled call wrapper by pointer %p.\0A\00", align 1
@__RV_function_sa = dso_local global ptr null, align 8
@__RV_library_sa = dso_local global ptr null, align 8
@.str.30 = private unnamed_addr constant [23 x i8] c"Usage: %s dump_code n\0A\00", align 1
@.str.31 = private unnamed_addr constant [12 x i8] c"../gemver.c\00", align 1
@.str.32 = private unnamed_addr constant [5 x i8] c"main\00", align 1
@.str.33 = private unnamed_addr constant [8 x i8] c"argv[0]\00", align 1
@.str.34 = private unnamed_addr constant [8 x i8] c"argv[1]\00", align 1
@.str.35 = private unnamed_addr constant [5 x i8] c"atoi\00", align 1
@.str.36 = private unnamed_addr constant [8 x i8] c"argv[2]\00", align 1
@.str.37 = private unnamed_addr constant [19 x i8] c"Allocation failed\0A\00", align 1
@.str.38 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@.str.39 = private unnamed_addr constant [2 x i8] c"A\00", align 1
@.str.40 = private unnamed_addr constant [3 x i8] c"u1\00", align 1
@.str.41 = private unnamed_addr constant [3 x i8] c"u2\00", align 1
@.str.42 = private unnamed_addr constant [3 x i8] c"v1\00", align 1
@.str.43 = private unnamed_addr constant [3 x i8] c"v2\00", align 1
@.str.44 = private unnamed_addr constant [2 x i8] c"w\00", align 1
@.str.45 = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.46 = private unnamed_addr constant [2 x i8] c"y\00", align 1
@.str.47 = private unnamed_addr constant [2 x i8] c"z\00", align 1
@.str.48 = private unnamed_addr constant [11 x i8] c"Check: %f\0A\00", align 1
@.str.49 = private unnamed_addr constant [9 x i8] c"w[n / 2]\00", align 1
@.str.50 = private unnamed_addr constant [37 x i8] c"../gemver.c: In function 'fprintf':\0A\00", align 1
@.str.51 = private unnamed_addr constant [154 x i8] c"../gemver.c:80:21: error: the format string \22Usage: %%s dump_code n\\n\22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str.52 = private unnamed_addr constant [8 x i8] c"fprintf\00", align 1
@.str.53 = private unnamed_addr constant [7 x i8] c"stderr\00", align 1
@.str.54 = private unnamed_addr constant [26 x i8] c"\22Usage: %s dump_code n\\n\22\00", align 1
@.str.55 = private unnamed_addr constant [149 x i8] c"../gemver.c:99:21: error: the format string \22Allocation failed\\n\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str.56 = private unnamed_addr constant [22 x i8] c"\22Allocation failed\\n\22\00", align 1
@.str.57 = private unnamed_addr constant [11 x i8] c"init_array\00", align 1
@.str.58 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1
@.str.59 = private unnamed_addr constant [5 x i8] c"beta\00", align 1
@.str.60 = private unnamed_addr constant [6 x i8] c"u1[i]\00", align 1
@.str.61 = private unnamed_addr constant [6 x i8] c"u2[i]\00", align 1
@.str.62 = private unnamed_addr constant [6 x i8] c"v1[i]\00", align 1
@.str.63 = private unnamed_addr constant [6 x i8] c"v2[i]\00", align 1
@.str.64 = private unnamed_addr constant [5 x i8] c"y[i]\00", align 1
@.str.65 = private unnamed_addr constant [5 x i8] c"z[i]\00", align 1
@.str.66 = private unnamed_addr constant [5 x i8] c"x[i]\00", align 1
@.str.67 = private unnamed_addr constant [5 x i8] c"w[i]\00", align 1
@.str.68 = private unnamed_addr constant [13 x i8] c"A[i * n + j]\00", align 1
@.str.69 = private unnamed_addr constant [14 x i8] c"kernel_gemver\00", align 1
@.str.70 = private unnamed_addr constant [6 x i8] c"v1[j]\00", align 1
@.str.71 = private unnamed_addr constant [6 x i8] c"v2[j]\00", align 1
@.str.72 = private unnamed_addr constant [13 x i8] c"A[j * n + i]\00", align 1
@.str.73 = private unnamed_addr constant [5 x i8] c"y[j]\00", align 1
@.str.74 = private unnamed_addr constant [5 x i8] c"x[j]\00", align 1
@.str.75 = private unnamed_addr constant [8 x i8] c"%0.6lf \00", align 1
@.str.76 = private unnamed_addr constant [12 x i8] c"print_array\00", align 1
@.str.77 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.78 = private unnamed_addr constant [138 x i8] c"../gemver.c:35:21: error: the format string \22%%0.6lf \22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str.79 = private unnamed_addr constant [10 x i8] c"\22%0.6lf \22\00", align 1
@.str.80 = private unnamed_addr constant [132 x i8] c"../gemver.c:37:23: error: the format string \22\\n\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str.81 = private unnamed_addr constant [5 x i8] c"\22\\n\22\00", align 1
@.str.82 = private unnamed_addr constant [132 x i8] c"../gemver.c:40:19: error: the format string \22\\n\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str.83 = private unnamed_addr constant [143 x i8] c"../gemver.c:111:21: error: the format string \22Check: %%f\\n\22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str.84 = private unnamed_addr constant [14 x i8] c"\22Check: %f\\n\22\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_print_error_count() #0 {
entry:
  call void @__RV_global_clear_code()
  %0 = load i64, ptr @__RV_error_count, align 8
  %cmp = icmp eq i64 %0, 1
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef @.str)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %2 = load i64, ptr @__RV_error_count, align 8
  %cmp1 = icmp ugt i64 %2, 1
  br i1 %cmp1, label %if.then2, label %if.end4

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr @stderr, align 8
  %4 = load i64, ptr @__RV_error_count, align 8
  %call3 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.1, i64 noundef %4)
  br label %if.end4

if.end4:                                          ; preds = %if.then2, %if.end
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_global_clear_code() #0 {
entry:
  call void @__RV_stdio_clear_code()
  %0 = load ptr, ptr @__RV_library_sa, align 8
  %call = call i32 @__RV_stat_node_dec(ptr noundef %0)
  %1 = load ptr, ptr @__RV_static_sa, align 8
  %call1 = call i32 @__RV_stat_node_dec(ptr noundef %1)
  %2 = load ptr, ptr @__RV_global_sa, align 8
  %call2 = call i32 @__RV_stat_node_dec(ptr noundef %2)
  %3 = load ptr, ptr @__RV_function_sa, align 8
  %call3 = call i32 @__RV_stat_node_dec(ptr noundef %3)
  ret void
}

declare i32 @fprintf(ptr noundef, ptr noundef, ...) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_stat_node_create(i32 noundef %stat, i64 noundef %count) #0 {
entry:
  %retval = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %count.addr = alloca i64, align 8
  %snda = alloca ptr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store i64 %count, ptr %count.addr, align 8
  %call = call noalias ptr @malloc(i64 noundef 16) #11
  store ptr %call, ptr %snda, align 8
  %0 = load ptr, ptr %snda, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load i32, ptr %stat.addr, align 4
  %2 = load ptr, ptr %snda, align 8
  %stat1 = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i32 0, i32 0
  store i32 %1, ptr %stat1, align 8
  %3 = load i64, ptr %count.addr, align 8
  %4 = load ptr, ptr %snda, align 8
  %count2 = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i32 0, i32 1
  store i64 %3, ptr %count2, align 8
  %5 = load ptr, ptr %snda, align 8
  store ptr %5, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %6 = load ptr, ptr %retval, align 8
  ret ptr %6
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_stat_node_get_stat(ptr noundef %snda) #0 {
entry:
  %retval = alloca i32, align 4
  %snda.addr = alloca ptr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  %0 = load ptr, ptr %snda.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %snda.addr, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i32 0, i32 0
  %2 = load i32, ptr %stat, align 8
  store i32 %2, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load i32, ptr %retval, align 4
  ret i32 %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @__RV_stat_node_get_count(ptr noundef %snda) #0 {
entry:
  %retval = alloca i64, align 8
  %snda.addr = alloca ptr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  %0 = load ptr, ptr %snda.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i64 0, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %snda.addr, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i32 0, i32 1
  %2 = load i64, ptr %count, align 8
  store i64 %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load i64, ptr %retval, align 8
  ret i64 %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_stat_node_dec(ptr noundef %snda) #0 {
entry:
  %retval = alloca i32, align 4
  %snda.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  store ptr %snda, ptr %snda.addr, align 8
  store i32 0, ptr %ret, align 4
  %0 = load ptr, ptr %snda.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %snda.addr, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i32 0, i32 1
  %2 = load i64, ptr %count, align 8
  %cmp1 = icmp eq i64 %2, 0
  br i1 %cmp1, label %if.then2, label %if.end3

if.then2:                                         ; preds = %if.end
  store i32 0, ptr %retval, align 4
  br label %return

if.end3:                                          ; preds = %if.end
  %3 = load ptr, ptr %snda.addr, align 8
  %count4 = getelementptr inbounds %struct.__RV_stat_node, ptr %3, i32 0, i32 1
  %4 = load i64, ptr %count4, align 8
  %cmp5 = icmp eq i64 %4, 1
  br i1 %cmp5, label %if.then6, label %if.else

if.then6:                                         ; preds = %if.end3
  %5 = load ptr, ptr %snda.addr, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i32 0, i32 0
  %6 = load i32, ptr %stat, align 8
  %cmp7 = icmp eq i32 %6, 4
  br i1 %cmp7, label %if.then8, label %if.end9

if.then8:                                         ; preds = %if.then6
  store i32 1, ptr %ret, align 4
  br label %if.end9

if.end9:                                          ; preds = %if.then8, %if.then6
  %7 = load ptr, ptr %snda.addr, align 8
  call void @free(ptr noundef %7) #12
  br label %if.end11

if.else:                                          ; preds = %if.end3
  %8 = load ptr, ptr %snda.addr, align 8
  %count10 = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i32 0, i32 1
  %9 = load i64, ptr %count10, align 8
  %dec = add i64 %9, -1
  store i64 %dec, ptr %count10, align 8
  br label %if.end11

if.end11:                                         ; preds = %if.else, %if.end9
  %10 = load i32, ptr %ret, align 4
  store i32 %10, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end11, %if.then2, %if.then
  %11 = load i32, ptr %retval, align 4
  ret i32 %11
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_stat_node_inc(ptr noundef %snda) #0 {
entry:
  %snda.addr = alloca ptr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  %0 = load ptr, ptr %snda.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %snda.addr, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i32 0, i32 1
  %2 = load i64, ptr %count, align 8
  %inc = add i64 %2, 1
  store i64 %inc, ptr %count, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_create(ptr noundef %ptra, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %call = call ptr @__RV_pmd_create_null(ptr noundef %0)
  store ptr %call, ptr %pmd, align 8
  %1 = load ptr, ptr %pmd, align 8
  %2 = load ptr, ptr %snda.addr, align 8
  %3 = load i32, ptr %stat.addr, align 4
  %4 = load ptr, ptr %base.addr, align 8
  %5 = load ptr, ptr %bound.addr, align 8
  %call1 = call ptr @__RV_pmd_set(ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5)
  %6 = load ptr, ptr %pmd, align 8
  ret ptr %6
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_create_null(ptr noundef %ptra) #0 {
entry:
  %retval = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %call = call noalias ptr @malloc(i64 noundef 32) #11
  store ptr %call, ptr %pmd, align 8
  %0 = load ptr, ptr %pmd, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd, align 8
  %2 = load ptr, ptr %ptra.addr, align 8
  call void @__RV_pmd_init_null(ptr noundef %1, ptr noundef %2)
  %3 = load ptr, ptr %pmd, align 8
  store ptr %3, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %4 = load ptr, ptr %retval, align 8
  ret ptr %4
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_set(ptr noundef %pmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  store ptr %1, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %2 = load ptr, ptr %snda.addr, align 8
  %cmp1 = icmp ne ptr %2, null
  br i1 %cmp1, label %if.then2, label %if.else

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr %pmd.addr, align 8
  %4 = load ptr, ptr %snda.addr, align 8
  call void @__RV_pmd_c_snda(ptr noundef %3, ptr noundef %4)
  br label %if.end7

if.else:                                          ; preds = %if.end
  %5 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_dc_snda(ptr noundef %5)
  %6 = load i32, ptr %stat.addr, align 4
  %cmp3 = icmp ne i32 %6, 0
  br i1 %cmp3, label %if.then4, label %if.end6

if.then4:                                         ; preds = %if.else
  %7 = load i32, ptr %stat.addr, align 4
  %call = call ptr @__RV_stat_node_create(i32 noundef %7, i64 noundef 1)
  %8 = load ptr, ptr %pmd.addr, align 8
  %snda5 = getelementptr inbounds %struct.__RV_pmd, ptr %8, i32 0, i32 2
  store ptr %call, ptr %snda5, align 8
  br label %if.end6

if.end6:                                          ; preds = %if.then4, %if.else
  br label %if.end7

if.end7:                                          ; preds = %if.end6, %if.then2
  %9 = load ptr, ptr %base.addr, align 8
  %10 = load ptr, ptr %pmd.addr, align 8
  %base8 = getelementptr inbounds %struct.__RV_pmd, ptr %10, i32 0, i32 0
  store ptr %9, ptr %base8, align 8
  %11 = load ptr, ptr %bound.addr, align 8
  %12 = load ptr, ptr %pmd.addr, align 8
  %bound9 = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 1
  store ptr %11, ptr %bound9, align 8
  %13 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %13, i32 0, i32 3
  %14 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %14 to i32
  %cmp10 = icmp eq i32 %conv, 0
  br i1 %cmp10, label %if.then12, label %if.end14

if.then12:                                        ; preds = %if.end7
  %15 = load ptr, ptr %pmd.addr, align 8
  %pmdflag13 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i32 0, i32 3
  store i8 1, ptr %pmdflag13, align 8
  br label %if.end14

if.end14:                                         ; preds = %if.then12, %if.end7
  %16 = load ptr, ptr %pmd.addr, align 8
  store ptr %16, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end14, %if.then
  %17 = load ptr, ptr %retval, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_init_null(ptr noundef %pmd, ptr noundef %ptra) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %tobool = icmp ne ptr %0, null
  br i1 %tobool, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  br label %if.end3

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 0
  store ptr null, ptr %base, align 8
  %2 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %2, i32 0, i32 1
  store ptr null, ptr %bound, align 8
  %3 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %3, i32 0, i32 2
  store ptr null, ptr %snda, align 8
  %4 = load ptr, ptr %ptra.addr, align 8
  %cmp = icmp eq ptr %4, null
  br i1 %cmp, label %if.then1, label %if.else

if.then1:                                         ; preds = %if.end
  %5 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 3
  store i8 2, ptr %pmdflag, align 8
  br label %if.end3

if.else:                                          ; preds = %if.end
  %6 = load ptr, ptr %pmd.addr, align 8
  %pmdflag2 = getelementptr inbounds %struct.__RV_pmd, ptr %6, i32 0, i32 3
  store i8 1, ptr %pmdflag2, align 8
  br label %if.end3

if.end3:                                          ; preds = %if.then, %if.else, %if.then1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_free(ptr noundef %pmd) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_dc_snda(ptr noundef %1)
  %2 = load ptr, ptr %pmd.addr, align 8
  call void @free(ptr noundef %2) #12
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_dc_snda(ptr noundef %pmd) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %mem_leak = alloca i8, align 1
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %call = call i32 @__RV_stat_node_dec(ptr noundef %2)
  %conv = trunc i32 %call to i8
  store i8 %conv, ptr %mem_leak, align 1
  %3 = load i8, ptr %mem_leak, align 1
  %conv1 = zext i8 %3 to i32
  %cmp2 = icmp eq i32 %conv1, 1
  br i1 %cmp2, label %if.then4, label %if.end6

if.then4:                                         ; preds = %if.end
  %4 = load ptr, ptr @stderr, align 8
  %5 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %base, align 8
  %7 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %7, i32 0, i32 1
  %8 = load ptr, ptr %bound, align 8
  %call5 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef @.str.6, ptr noundef %6, ptr noundef %8)
  %9 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %9, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  br label %if.end6

if.end6:                                          ; preds = %if.then4, %if.end
  %10 = load ptr, ptr %pmd.addr, align 8
  %snda7 = getelementptr inbounds %struct.__RV_pmd, ptr %10, i32 0, i32 2
  store ptr null, ptr %snda7, align 8
  br label %return

return:                                           ; preds = %if.end6, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_free_null_ptr(ptr noundef %pmd) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %if.end4

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 3
  %2 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %2 to i32
  %cmp1 = icmp eq i32 %conv, 2
  br i1 %cmp1, label %if.then3, label %if.end4

if.then3:                                         ; preds = %if.end
  %3 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_free(ptr noundef %3)
  br label %if.end4

if.end4:                                          ; preds = %if.then, %if.then3, %if.end
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_pmd_is_null(ptr noundef %pmd) #0 {
entry:
  %retval = alloca i32, align 4
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 1, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %land.lhs.true, label %if.end6

land.lhs.true:                                    ; preds = %if.end
  %3 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %3, i32 0, i32 0
  %4 = load ptr, ptr %base, align 8
  %cmp2 = icmp eq ptr %4, null
  br i1 %cmp2, label %land.lhs.true3, label %if.end6

land.lhs.true3:                                   ; preds = %land.lhs.true
  %5 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 1
  %6 = load ptr, ptr %bound, align 8
  %cmp4 = icmp eq ptr %6, null
  br i1 %cmp4, label %if.then5, label %if.end6

if.then5:                                         ; preds = %land.lhs.true3
  store i32 1, ptr %retval, align 4
  br label %return

if.end6:                                          ; preds = %land.lhs.true3, %land.lhs.true, %if.end
  store i32 0, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end6, %if.then5, %if.then
  %7 = load i32, ptr %retval, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_get_base(ptr noundef %pmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %base, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_get_bound(ptr noundef %pmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 1
  %2 = load ptr, ptr %bound, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_get_snda(ptr noundef %pmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_pmd_get_stat(ptr noundef %pmd) #0 {
entry:
  %retval = alloca i32, align 4
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %call = call i32 @__RV_stat_node_get_stat(ptr noundef %2)
  store i32 %call, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load i32, ptr %retval, align 4
  ret i32 %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @__RV_pmd_get_count(ptr noundef %pmd) #0 {
entry:
  %retval = alloca i64, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i64 0, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %call = call i64 @__RV_stat_node_get_count(ptr noundef %2)
  store i64 %call, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load i64, ptr %retval, align 8
  ret i64 %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_print(ptr noundef %pmd) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %tobool = icmp ne ptr %0, null
  br i1 %tobool, label %if.else, label %if.then

if.then:                                          ; preds = %entry
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  br label %if.end9

if.else:                                          ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %base, align 8
  %3 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %3, i32 0, i32 1
  %4 = load ptr, ptr %bound, align 8
  %call1 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, ptr noundef %2, ptr noundef %4)
  %5 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 2
  %6 = load ptr, ptr %snda, align 8
  %tobool2 = icmp ne ptr %6, null
  br i1 %tobool2, label %if.else5, label %if.then3

if.then3:                                         ; preds = %if.else
  %call4 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  br label %if.end

if.else5:                                         ; preds = %if.else
  %7 = load ptr, ptr %pmd.addr, align 8
  %snda6 = getelementptr inbounds %struct.__RV_pmd, ptr %7, i32 0, i32 2
  %8 = load ptr, ptr %snda6, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i32 0, i32 0
  %9 = load i32, ptr %stat, align 8
  %10 = load ptr, ptr %pmd.addr, align 8
  %snda7 = getelementptr inbounds %struct.__RV_pmd, ptr %10, i32 0, i32 2
  %11 = load ptr, ptr %snda7, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %11, i32 0, i32 1
  %12 = load i64, ptr %count, align 8
  %call8 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %9, i64 noundef %12)
  br label %if.end

if.end:                                           ; preds = %if.else5, %if.then3
  br label %if.end9

if.end9:                                          ; preds = %if.end, %if.then
  ret void
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_set_base(ptr noundef %pmd, ptr noundef %base) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %base, ptr %base.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %base.addr, align 8
  %2 = load ptr, ptr %pmd.addr, align 8
  %base1 = getelementptr inbounds %struct.__RV_pmd, ptr %2, i32 0, i32 0
  store ptr %1, ptr %base1, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_set_bound(ptr noundef %pmd, ptr noundef %bound) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %bound.addr, align 8
  %2 = load ptr, ptr %pmd.addr, align 8
  %bound1 = getelementptr inbounds %struct.__RV_pmd, ptr %2, i32 0, i32 1
  store ptr %1, ptr %bound1, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_c_snda(ptr noundef %pmd, ptr noundef %snda) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda1 = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda1, align 8
  %3 = load ptr, ptr %snda.addr, align 8
  %cmp2 = icmp eq ptr %2, %3
  br i1 %cmp2, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  %4 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_dc_snda(ptr noundef %4)
  %5 = load ptr, ptr %snda.addr, align 8
  %6 = load ptr, ptr %pmd.addr, align 8
  %snda3 = getelementptr inbounds %struct.__RV_pmd, ptr %6, i32 0, i32 2
  store ptr %5, ptr %snda3, align 8
  %7 = load ptr, ptr %snda.addr, align 8
  call void @__RV_stat_node_inc(ptr noundef %7)
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_set_stat(ptr noundef %pmd, i32 noundef %stat) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  store ptr %pmd, ptr %pmd.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i32, ptr %stat.addr, align 4
  %4 = load ptr, ptr %pmd.addr, align 8
  %snda2 = getelementptr inbounds %struct.__RV_pmd, ptr %4, i32 0, i32 2
  %5 = load ptr, ptr %snda2, align 8
  %stat3 = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i32 0, i32 0
  store i32 %3, ptr %stat3, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_set_ret(ptr noundef %pmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound, ptr noundef %ret) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %ret.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  store ptr %ret, ptr %ret.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %1 = load ptr, ptr %snda.addr, align 8
  %2 = load i32, ptr %stat.addr, align 4
  %3 = load ptr, ptr %base.addr, align 8
  %4 = load ptr, ptr %bound.addr, align 8
  %call = call ptr @__RV_pmd_set(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %4)
  %5 = load ptr, ptr %ret.addr, align 8
  ret ptr %5
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_set_null(ptr noundef %pmd) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %if.end5

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_dc_snda(ptr noundef %1)
  %2 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %2, i32 0, i32 0
  store ptr null, ptr %base, align 8
  %3 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %3, i32 0, i32 1
  store ptr null, ptr %bound, align 8
  %4 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %4, i32 0, i32 3
  %5 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %5 to i32
  %cmp1 = icmp eq i32 %conv, 0
  br i1 %cmp1, label %if.then3, label %if.end5

if.then3:                                         ; preds = %if.end
  %6 = load ptr, ptr %pmd.addr, align 8
  %pmdflag4 = getelementptr inbounds %struct.__RV_pmd, ptr %6, i32 0, i32 3
  store i8 1, ptr %pmdflag4, align 8
  br label %if.end5

if.end5:                                          ; preds = %if.then, %if.then3, %if.end
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_cp_pmd(ptr noundef %pmd, ptr noundef %pmd2) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %pmd2.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %pmd2, ptr %pmd2.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  store ptr %1, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %2 = load ptr, ptr %pmd2.addr, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then2, label %if.else

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %3)
  br label %if.end10

if.else:                                          ; preds = %if.end
  %4 = load ptr, ptr %pmd.addr, align 8
  %5 = load ptr, ptr %pmd2.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 2
  %6 = load ptr, ptr %snda, align 8
  call void @__RV_pmd_c_snda(ptr noundef %4, ptr noundef %6)
  %7 = load ptr, ptr %pmd2.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %7, i32 0, i32 0
  %8 = load ptr, ptr %base, align 8
  %9 = load ptr, ptr %pmd.addr, align 8
  %base3 = getelementptr inbounds %struct.__RV_pmd, ptr %9, i32 0, i32 0
  store ptr %8, ptr %base3, align 8
  %10 = load ptr, ptr %pmd2.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %10, i32 0, i32 1
  %11 = load ptr, ptr %bound, align 8
  %12 = load ptr, ptr %pmd.addr, align 8
  %bound4 = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 1
  store ptr %11, ptr %bound4, align 8
  %13 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %13, i32 0, i32 3
  %14 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %14 to i32
  %cmp5 = icmp eq i32 %conv, 0
  br i1 %cmp5, label %if.then7, label %if.end9

if.then7:                                         ; preds = %if.else
  %15 = load ptr, ptr %pmd.addr, align 8
  %pmdflag8 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i32 0, i32 3
  store i8 1, ptr %pmdflag8, align 8
  br label %if.end9

if.end9:                                          ; preds = %if.then7, %if.else
  br label %if.end10

if.end10:                                         ; preds = %if.end9, %if.then2
  %16 = load ptr, ptr %pmd.addr, align 8
  store ptr %16, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end10, %if.then
  %17 = load ptr, ptr %retval, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_cp_pmd_ret(ptr noundef %pmd, ptr noundef %pmd2, ptr noundef %ret) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %pmd2.addr = alloca ptr, align 8
  %ret.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %pmd2, ptr %pmd2.addr, align 8
  store ptr %ret, ptr %ret.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %1 = load ptr, ptr %pmd2.addr, align 8
  %call = call ptr @__RV_pmd_cp_pmd(ptr noundef %0, ptr noundef %1)
  %2 = load ptr, ptr %ret.addr, align 8
  ret ptr %2
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %pmd, ptr noundef %fpmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %fpmd.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  store ptr %1, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %2 = load ptr, ptr %fpmd.addr, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then2, label %if.else

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %3)
  br label %if.end10

if.else:                                          ; preds = %if.end
  %4 = load ptr, ptr %pmd.addr, align 8
  %5 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i32 0, i32 2
  %6 = load ptr, ptr %snda, align 8
  call void @__RV_pmd_c_snda(ptr noundef %4, ptr noundef %6)
  %7 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i32 0, i32 0
  %8 = load ptr, ptr %base, align 8
  %9 = load ptr, ptr %pmd.addr, align 8
  %base3 = getelementptr inbounds %struct.__RV_pmd, ptr %9, i32 0, i32 0
  store ptr %8, ptr %base3, align 8
  %10 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %10, i32 0, i32 1
  %11 = load ptr, ptr %bound, align 8
  %12 = load ptr, ptr %pmd.addr, align 8
  %bound4 = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 1
  store ptr %11, ptr %bound4, align 8
  %13 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %13, i32 0, i32 3
  %14 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %14 to i32
  %cmp5 = icmp eq i32 %conv, 0
  br i1 %cmp5, label %if.then7, label %if.end9

if.then7:                                         ; preds = %if.else
  %15 = load ptr, ptr %pmd.addr, align 8
  %pmdflag8 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i32 0, i32 3
  store i8 1, ptr %pmdflag8, align 8
  br label %if.end9

if.end9:                                          ; preds = %if.then7, %if.else
  br label %if.end10

if.end10:                                         ; preds = %if.end9, %if.then2
  %16 = load ptr, ptr %pmd.addr, align 8
  store ptr %16, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end10, %if.then
  %17 = load ptr, ptr %retval, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_fmd_pmd_is_null(ptr noundef %fpmd) #0 {
entry:
  %retval = alloca i32, align 4
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 1, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %land.lhs.true, label %if.end6

land.lhs.true:                                    ; preds = %if.end
  %3 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i32 0, i32 0
  %4 = load ptr, ptr %base, align 8
  %cmp2 = icmp eq ptr %4, null
  br i1 %cmp2, label %land.lhs.true3, label %if.end6

land.lhs.true3:                                   ; preds = %land.lhs.true
  %5 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i32 0, i32 1
  %6 = load ptr, ptr %bound, align 8
  %cmp4 = icmp eq ptr %6, null
  br i1 %cmp4, label %if.then5, label %if.end6

if.then5:                                         ; preds = %land.lhs.true3
  store i32 1, ptr %retval, align 4
  br label %return

if.end6:                                          ; preds = %land.lhs.true3, %land.lhs.true, %if.end
  store i32 0, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end6, %if.then5, %if.then
  %7 = load i32, ptr %retval, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_pmd_get_base(ptr noundef %fpmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %base, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_pmd_get_bound(ptr noundef %fpmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 1
  %2 = load ptr, ptr %bound, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_pmd_get_snda(ptr noundef %fpmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  store ptr %2, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load ptr, ptr %retval, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_fmd_pmd_get_stat(ptr noundef %fpmd) #0 {
entry:
  %retval = alloca i32, align 4
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %call = call i32 @__RV_stat_node_get_stat(ptr noundef %2)
  store i32 %call, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %3 = load i32, ptr %retval, align 4
  ret i32 %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_pmd_dc_snda(ptr noundef %fpmd) #0 {
entry:
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda, align 8
  %call = call i32 @__RV_stat_node_dec(ptr noundef %2)
  %cmp1 = icmp eq i32 %call, 1
  br i1 %cmp1, label %if.then2, label %if.end4

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr @stderr, align 8
  %4 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %4, i32 0, i32 0
  %5 = load ptr, ptr %base, align 8
  %6 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %6, i32 0, i32 1
  %7 = load ptr, ptr %bound, align 8
  %call3 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.7, ptr noundef %5, ptr noundef %7)
  %8 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %8, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  br label %if.end4

if.end4:                                          ; preds = %if.then2, %if.end
  %9 = load ptr, ptr %fpmd.addr, align 8
  %snda5 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i32 0, i32 2
  store ptr null, ptr %snda5, align 8
  br label %return

return:                                           ; preds = %if.end4, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_pmd_c_snda(ptr noundef %fpmd, ptr noundef %snda) #0 {
entry:
  %fpmd.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  %snda1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %snda1, align 8
  %3 = load ptr, ptr %snda.addr, align 8
  %cmp2 = icmp eq ptr %2, %3
  br i1 %cmp2, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  %4 = load ptr, ptr %fpmd.addr, align 8
  call void @__RV_fmd_pmd_dc_snda(ptr noundef %4)
  %5 = load ptr, ptr %snda.addr, align 8
  %6 = load ptr, ptr %fpmd.addr, align 8
  %snda3 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %6, i32 0, i32 2
  store ptr %5, ptr %snda3, align 8
  %7 = load ptr, ptr %snda.addr, align 8
  call void @__RV_stat_node_inc(ptr noundef %7)
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_pmd_set(ptr noundef %fpmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) #0 {
entry:
  %fpmd.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %snda.addr, align 8
  %cmp1 = icmp ne ptr %1, null
  br i1 %cmp1, label %if.then2, label %if.else

if.then2:                                         ; preds = %if.end
  %2 = load ptr, ptr %fpmd.addr, align 8
  %3 = load ptr, ptr %snda.addr, align 8
  call void @__RV_fmd_pmd_c_snda(ptr noundef %2, ptr noundef %3)
  br label %if.end7

if.else:                                          ; preds = %if.end
  %4 = load ptr, ptr %fpmd.addr, align 8
  call void @__RV_fmd_pmd_dc_snda(ptr noundef %4)
  %5 = load i32, ptr %stat.addr, align 4
  %cmp3 = icmp ne i32 %5, 0
  br i1 %cmp3, label %if.then4, label %if.end6

if.then4:                                         ; preds = %if.else
  %6 = load i32, ptr %stat.addr, align 4
  %call = call ptr @__RV_stat_node_create(i32 noundef %6, i64 noundef 1)
  %7 = load ptr, ptr %fpmd.addr, align 8
  %snda5 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i32 0, i32 2
  store ptr %call, ptr %snda5, align 8
  br label %if.end6

if.end6:                                          ; preds = %if.then4, %if.else
  br label %if.end7

if.end7:                                          ; preds = %if.end6, %if.then2
  %8 = load ptr, ptr %base.addr, align 8
  %9 = load ptr, ptr %fpmd.addr, align 8
  %base8 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i32 0, i32 0
  store ptr %8, ptr %base8, align 8
  %10 = load ptr, ptr %bound.addr, align 8
  %11 = load ptr, ptr %fpmd.addr, align 8
  %bound9 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %11, i32 0, i32 1
  store ptr %10, ptr %bound9, align 8
  br label %return

return:                                           ; preds = %if.end7, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_pmd_set_null(ptr noundef %fpmd) #0 {
entry:
  %fpmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fpmd.addr, align 8
  call void @__RV_fmd_pmd_dc_snda(ptr noundef %1)
  %2 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %2, i32 0, i32 0
  store ptr null, ptr %base, align 8
  %3 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i32 0, i32 1
  store ptr null, ptr %bound, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_pmd_cp_pmd(ptr noundef %fpmd, ptr noundef %pmd) #0 {
entry:
  %fpmd.addr = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %if.end5

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %pmd.addr, align 8
  %cmp1 = icmp eq ptr %1, null
  br i1 %cmp1, label %if.then2, label %if.else

if.then2:                                         ; preds = %if.end
  %2 = load ptr, ptr %fpmd.addr, align 8
  call void @__RV_fmd_pmd_set_null(ptr noundef %2)
  br label %if.end5

if.else:                                          ; preds = %if.end
  %3 = load ptr, ptr %fpmd.addr, align 8
  %4 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %4, i32 0, i32 2
  %5 = load ptr, ptr %snda, align 8
  call void @__RV_fmd_pmd_c_snda(ptr noundef %3, ptr noundef %5)
  %6 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %base, align 8
  %8 = load ptr, ptr %fpmd.addr, align 8
  %base3 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %8, i32 0, i32 0
  store ptr %7, ptr %base3, align 8
  %9 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %9, i32 0, i32 1
  %10 = load ptr, ptr %bound, align 8
  %11 = load ptr, ptr %fpmd.addr, align 8
  %bound4 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %11, i32 0, i32 1
  store ptr %10, ptr %bound4, align 8
  br label %if.end5

if.end5:                                          ; preds = %if.then, %if.else, %if.then2
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_create(ptr noundef %func, i8 noundef zeroext %capacity) #0 {
entry:
  %retval = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %capacity.addr = alloca i8, align 1
  %fmd = alloca ptr, align 8
  %i = alloca i8, align 1
  store ptr %func, ptr %func.addr, align 8
  store i8 %capacity, ptr %capacity.addr, align 1
  %call = call noalias ptr @malloc(i64 noundef 32) #11
  store ptr %call, ptr %fmd, align 8
  %0 = load ptr, ptr %fmd, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load i8, ptr %capacity.addr, align 1
  %conv = zext i8 %1 to i64
  %mul = mul i64 %conv, 24
  %call1 = call noalias ptr @malloc(i64 noundef %mul) #11
  %2 = load ptr, ptr %fmd, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %2, i32 0, i32 0
  store ptr %call1, ptr %pmds, align 8
  %3 = load ptr, ptr %fmd, align 8
  %pmds2 = getelementptr inbounds %struct.__RV_fmd, ptr %3, i32 0, i32 0
  %4 = load ptr, ptr %pmds2, align 8
  %cmp3 = icmp eq ptr %4, null
  br i1 %cmp3, label %if.then5, label %if.end6

if.then5:                                         ; preds = %if.end
  %5 = load ptr, ptr %fmd, align 8
  call void @free(ptr noundef %5) #12
  store ptr null, ptr %retval, align 8
  br label %return

if.end6:                                          ; preds = %if.end
  store i8 0, ptr %i, align 1
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end6
  %6 = load i8, ptr %i, align 1
  %conv7 = zext i8 %6 to i32
  %7 = load i8, ptr %capacity.addr, align 1
  %conv8 = zext i8 %7 to i32
  %cmp9 = icmp slt i32 %conv7, %conv8
  br i1 %cmp9, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %8 = load ptr, ptr %fmd, align 8
  %pmds11 = getelementptr inbounds %struct.__RV_fmd, ptr %8, i32 0, i32 0
  %9 = load ptr, ptr %pmds11, align 8
  %10 = load i8, ptr %i, align 1
  %idxprom = zext i8 %10 to i64
  %arrayidx = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idxprom
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx, i32 0, i32 0
  store ptr null, ptr %base, align 8
  %11 = load ptr, ptr %fmd, align 8
  %pmds12 = getelementptr inbounds %struct.__RV_fmd, ptr %11, i32 0, i32 0
  %12 = load ptr, ptr %pmds12, align 8
  %13 = load i8, ptr %i, align 1
  %idxprom13 = zext i8 %13 to i64
  %arrayidx14 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %12, i64 %idxprom13
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx14, i32 0, i32 1
  store ptr null, ptr %bound, align 8
  %14 = load ptr, ptr %fmd, align 8
  %pmds15 = getelementptr inbounds %struct.__RV_fmd, ptr %14, i32 0, i32 0
  %15 = load ptr, ptr %pmds15, align 8
  %16 = load i8, ptr %i, align 1
  %idxprom16 = zext i8 %16 to i64
  %arrayidx17 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %15, i64 %idxprom16
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx17, i32 0, i32 2
  store ptr null, ptr %snda, align 8
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %17 = load i8, ptr %i, align 1
  %inc = add i8 %17, 1
  store i8 %inc, ptr %i, align 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  %18 = load i8, ptr %capacity.addr, align 1
  %19 = load ptr, ptr %fmd, align 8
  %capacity18 = getelementptr inbounds %struct.__RV_fmd, ptr %19, i32 0, i32 1
  store i8 %18, ptr %capacity18, align 8
  %20 = load ptr, ptr %func.addr, align 8
  %21 = load ptr, ptr %fmd, align 8
  %func19 = getelementptr inbounds %struct.__RV_fmd, ptr %21, i32 0, i32 2
  store ptr %20, ptr %func19, align 8
  %22 = load ptr, ptr %fmd, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %22, i32 0, i32 3
  store ptr null, ptr %next, align 8
  %23 = load ptr, ptr %fmd, align 8
  store ptr %23, ptr %retval, align 8
  br label %return

return:                                           ; preds = %for.end, %if.then5, %if.then
  %24 = load ptr, ptr %retval, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_free_pmds(ptr noundef %fmd) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  %i = alloca i8, align 1
  store ptr %fmd, ptr %fmd.addr, align 8
  %0 = load ptr, ptr %fmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %pmds, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  store i8 0, ptr %i, align 1
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i8, ptr %i, align 1
  %conv = zext i8 %3 to i32
  %4 = load ptr, ptr %fmd.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %4, i32 0, i32 1
  %5 = load i8, ptr %capacity, align 8
  %conv2 = zext i8 %5 to i32
  %cmp3 = icmp slt i32 %conv, %conv2
  br i1 %cmp3, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %6 = load ptr, ptr %fmd.addr, align 8
  %pmds5 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %pmds5, align 8
  %8 = load i8, ptr %i, align 1
  %conv6 = zext i8 %8 to i32
  %idx.ext = sext i32 %conv6 to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i64 %idx.ext
  call void @__RV_fmd_pmd_dc_snda(ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %9 = load i8, ptr %i, align 1
  %inc = add i8 %9, 1
  store i8 %inc, ptr %i, align 1
  br label %for.cond, !llvm.loop !8

for.end:                                          ; preds = %for.cond
  %10 = load ptr, ptr %fmd.addr, align 8
  %pmds7 = getelementptr inbounds %struct.__RV_fmd, ptr %10, i32 0, i32 0
  %11 = load ptr, ptr %pmds7, align 8
  call void @free(ptr noundef %11) #12
  %12 = load ptr, ptr %fmd.addr, align 8
  %pmds8 = getelementptr inbounds %struct.__RV_fmd, ptr %12, i32 0, i32 0
  store ptr null, ptr %pmds8, align 8
  %13 = load ptr, ptr %fmd.addr, align 8
  %capacity9 = getelementptr inbounds %struct.__RV_fmd, ptr %13, i32 0, i32 1
  store i8 0, ptr %capacity9, align 8
  br label %return

return:                                           ; preds = %for.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_free(ptr noundef %fmd) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  store ptr %fmd, ptr %fmd.addr, align 8
  %0 = load ptr, ptr %fmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  call void @__RV_fmd_free_pmds(ptr noundef %1)
  %2 = load ptr, ptr %fmd.addr, align 8
  call void @free(ptr noundef %2) #12
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_get_fmd_pmd(ptr noundef %fmd, i8 noundef zeroext %i) #0 {
entry:
  %retval = alloca ptr, align 8
  %fmd.addr = alloca ptr, align 8
  %i.addr = alloca i8, align 1
  store ptr %fmd, ptr %fmd.addr, align 8
  store i8 %i, ptr %i.addr, align 1
  %0 = load ptr, ptr %fmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %pmds, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %lor.lhs.false2

lor.lhs.false2:                                   ; preds = %lor.lhs.false
  %3 = load i8, ptr %i.addr, align 1
  %conv = zext i8 %3 to i32
  %4 = load ptr, ptr %fmd.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %4, i32 0, i32 1
  %5 = load i8, ptr %capacity, align 8
  %conv3 = zext i8 %5 to i32
  %cmp4 = icmp sge i32 %conv, %conv3
  br i1 %cmp4, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false2, %lor.lhs.false, %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %lor.lhs.false2
  %6 = load ptr, ptr %fmd.addr, align 8
  %pmds6 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %pmds6, align 8
  %8 = load i8, ptr %i.addr, align 1
  %conv7 = zext i8 %8 to i32
  %idx.ext = sext i32 %conv7 to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i64 %idx.ext
  store ptr %add.ptr, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end, %if.then
  %9 = load ptr, ptr %retval, align 8
  ret ptr %9
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_dc_snda(ptr noundef %fmd) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  %i = alloca i8, align 1
  store ptr %fmd, ptr %fmd.addr, align 8
  %0 = load ptr, ptr %fmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %pmds, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %for.end

if.end:                                           ; preds = %lor.lhs.false
  store i8 0, ptr %i, align 1
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i8, ptr %i, align 1
  %conv = zext i8 %3 to i32
  %4 = load ptr, ptr %fmd.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %4, i32 0, i32 1
  %5 = load i8, ptr %capacity, align 8
  %conv2 = zext i8 %5 to i32
  %cmp3 = icmp slt i32 %conv, %conv2
  br i1 %cmp3, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %6 = load ptr, ptr %fmd.addr, align 8
  %pmds5 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %pmds5, align 8
  %8 = load i8, ptr %i, align 1
  %conv6 = zext i8 %8 to i32
  %idx.ext = sext i32 %conv6 to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i64 %idx.ext
  call void @__RV_fmd_pmd_dc_snda(ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %9 = load i8, ptr %i, align 1
  %inc = add i8 %9, 1
  store i8 %inc, ptr %i, align 1
  br label %for.cond, !llvm.loop !9

for.end:                                          ; preds = %if.then, %for.cond
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_set_null(ptr noundef %fmd) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  %i = alloca i8, align 1
  store ptr %fmd, ptr %fmd.addr, align 8
  %0 = load ptr, ptr %fmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %pmds, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %for.end

if.end:                                           ; preds = %lor.lhs.false
  store i8 0, ptr %i, align 1
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i8, ptr %i, align 1
  %conv = zext i8 %3 to i32
  %4 = load ptr, ptr %fmd.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %4, i32 0, i32 1
  %5 = load i8, ptr %capacity, align 8
  %conv2 = zext i8 %5 to i32
  %cmp3 = icmp slt i32 %conv, %conv2
  br i1 %cmp3, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %6 = load ptr, ptr %fmd.addr, align 8
  %pmds5 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %pmds5, align 8
  %8 = load i8, ptr %i, align 1
  %conv6 = zext i8 %8 to i32
  %idx.ext = sext i32 %conv6 to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i64 %idx.ext
  call void @__RV_fmd_pmd_set_null(ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %9 = load i8, ptr %i, align 1
  %inc = add i8 %9, 1
  store i8 %inc, ptr %i, align 1
  br label %for.cond, !llvm.loop !10

for.end:                                          ; preds = %if.then, %for.cond
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_cp_pmd(ptr noundef %fmd, i8 noundef zeroext %i, ptr noundef %pmd) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  %i.addr = alloca i8, align 1
  %pmd.addr = alloca ptr, align 8
  store ptr %fmd, ptr %fmd.addr, align 8
  store i8 %i, ptr %i.addr, align 1
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %fmd.addr, align 8
  %1 = load i8, ptr %i.addr, align 1
  %call = call ptr @__RV_fmd_get_fmd_pmd(ptr noundef %0, i8 noundef zeroext %1)
  %2 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_fmd_pmd_cp_pmd(ptr noundef %call, ptr noundef %2)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_resize_pmds(ptr noundef %fmd, i8 noundef zeroext %new_capacity, i8 noundef zeroext %clear) #0 {
entry:
  %fmd.addr = alloca ptr, align 8
  %new_capacity.addr = alloca i8, align 1
  %clear.addr = alloca i8, align 1
  %i = alloca i8, align 1
  %new_pmds = alloca ptr, align 8
  store ptr %fmd, ptr %fmd.addr, align 8
  store i8 %new_capacity, ptr %new_capacity.addr, align 1
  store i8 %clear, ptr %clear.addr, align 1
  %0 = load ptr, ptr %fmd.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %0, i32 0, i32 1
  %1 = load i8, ptr %capacity, align 8
  %conv = zext i8 %1 to i32
  %2 = load i8, ptr %new_capacity.addr, align 1
  %conv1 = zext i8 %2 to i32
  %cmp = icmp sge i32 %conv, %conv1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %3 = load i8, ptr %clear.addr, align 1
  %conv3 = zext i8 %3 to i32
  %cmp4 = icmp ne i32 %conv3, 0
  br i1 %cmp4, label %if.then6, label %if.end

if.then6:                                         ; preds = %if.then
  store i8 0, ptr %i, align 1
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.then6
  %4 = load i8, ptr %i, align 1
  %conv7 = zext i8 %4 to i32
  %5 = load i8, ptr %new_capacity.addr, align 1
  %conv8 = zext i8 %5 to i32
  %cmp9 = icmp slt i32 %conv7, %conv8
  br i1 %cmp9, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %6 = load ptr, ptr %fmd.addr, align 8
  %pmds = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %pmds, align 8
  %8 = load i8, ptr %i, align 1
  %conv11 = zext i8 %8 to i32
  %idx.ext = sext i32 %conv11 to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i64 %idx.ext
  call void @__RV_fmd_pmd_set_null(ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %9 = load i8, ptr %i, align 1
  %inc = add i8 %9, 1
  store i8 %inc, ptr %i, align 1
  br label %for.cond, !llvm.loop !11

for.end:                                          ; preds = %for.cond
  br label %if.end

if.end:                                           ; preds = %for.end, %if.then
  %10 = load i8, ptr %new_capacity.addr, align 1
  store i8 %10, ptr %i, align 1
  br label %for.cond12

for.cond12:                                       ; preds = %for.inc23, %if.end
  %11 = load i8, ptr %i, align 1
  %conv13 = zext i8 %11 to i32
  %12 = load ptr, ptr %fmd.addr, align 8
  %capacity14 = getelementptr inbounds %struct.__RV_fmd, ptr %12, i32 0, i32 1
  %13 = load i8, ptr %capacity14, align 8
  %conv15 = zext i8 %13 to i32
  %cmp16 = icmp slt i32 %conv13, %conv15
  br i1 %cmp16, label %for.body18, label %for.end25

for.body18:                                       ; preds = %for.cond12
  %14 = load ptr, ptr %fmd.addr, align 8
  %pmds19 = getelementptr inbounds %struct.__RV_fmd, ptr %14, i32 0, i32 0
  %15 = load ptr, ptr %pmds19, align 8
  %16 = load i8, ptr %i, align 1
  %conv20 = zext i8 %16 to i32
  %idx.ext21 = sext i32 %conv20 to i64
  %add.ptr22 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %15, i64 %idx.ext21
  call void @__RV_fmd_pmd_set_null(ptr noundef %add.ptr22)
  br label %for.inc23

for.inc23:                                        ; preds = %for.body18
  %17 = load i8, ptr %i, align 1
  %inc24 = add i8 %17, 1
  store i8 %inc24, ptr %i, align 1
  br label %for.cond12, !llvm.loop !12

for.end25:                                        ; preds = %for.cond12
  br label %if.end98

if.else:                                          ; preds = %entry
  %18 = load i8, ptr %new_capacity.addr, align 1
  %conv26 = zext i8 %18 to i64
  %mul = mul i64 %conv26, 24
  %call = call noalias ptr @malloc(i64 noundef %mul) #11
  store ptr %call, ptr %new_pmds, align 8
  %19 = load i8, ptr %clear.addr, align 1
  %conv27 = zext i8 %19 to i32
  %cmp28 = icmp ne i32 %conv27, 0
  br i1 %cmp28, label %if.then30, label %if.else44

if.then30:                                        ; preds = %if.else
  store i8 0, ptr %i, align 1
  br label %for.cond31

for.cond31:                                       ; preds = %for.inc41, %if.then30
  %20 = load i8, ptr %i, align 1
  %conv32 = zext i8 %20 to i32
  %21 = load i8, ptr %new_capacity.addr, align 1
  %conv33 = zext i8 %21 to i32
  %cmp34 = icmp slt i32 %conv32, %conv33
  br i1 %cmp34, label %for.body36, label %for.end43

for.body36:                                       ; preds = %for.cond31
  %22 = load ptr, ptr %new_pmds, align 8
  %23 = load i8, ptr %i, align 1
  %idxprom = zext i8 %23 to i64
  %arrayidx = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %22, i64 %idxprom
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx, i32 0, i32 0
  store ptr null, ptr %base, align 8
  %24 = load ptr, ptr %new_pmds, align 8
  %25 = load i8, ptr %i, align 1
  %idxprom37 = zext i8 %25 to i64
  %arrayidx38 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %24, i64 %idxprom37
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx38, i32 0, i32 1
  store ptr null, ptr %bound, align 8
  %26 = load ptr, ptr %new_pmds, align 8
  %27 = load i8, ptr %i, align 1
  %idxprom39 = zext i8 %27 to i64
  %arrayidx40 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %26, i64 %idxprom39
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx40, i32 0, i32 2
  store ptr null, ptr %snda, align 8
  br label %for.inc41

for.inc41:                                        ; preds = %for.body36
  %28 = load i8, ptr %i, align 1
  %inc42 = add i8 %28, 1
  store i8 %inc42, ptr %i, align 1
  br label %for.cond31, !llvm.loop !13

for.end43:                                        ; preds = %for.cond31
  br label %if.end94

if.else44:                                        ; preds = %if.else
  store i8 0, ptr %i, align 1
  br label %for.cond45

for.cond45:                                       ; preds = %for.inc73, %if.else44
  %29 = load i8, ptr %i, align 1
  %conv46 = zext i8 %29 to i32
  %30 = load ptr, ptr %fmd.addr, align 8
  %capacity47 = getelementptr inbounds %struct.__RV_fmd, ptr %30, i32 0, i32 1
  %31 = load i8, ptr %capacity47, align 8
  %conv48 = zext i8 %31 to i32
  %cmp49 = icmp slt i32 %conv46, %conv48
  br i1 %cmp49, label %for.body51, label %for.end75

for.body51:                                       ; preds = %for.cond45
  %32 = load ptr, ptr %fmd.addr, align 8
  %pmds52 = getelementptr inbounds %struct.__RV_fmd, ptr %32, i32 0, i32 0
  %33 = load ptr, ptr %pmds52, align 8
  %34 = load i8, ptr %i, align 1
  %idxprom53 = zext i8 %34 to i64
  %arrayidx54 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %33, i64 %idxprom53
  %base55 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx54, i32 0, i32 0
  %35 = load ptr, ptr %base55, align 8
  %36 = load ptr, ptr %new_pmds, align 8
  %37 = load i8, ptr %i, align 1
  %idxprom56 = zext i8 %37 to i64
  %arrayidx57 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %36, i64 %idxprom56
  %base58 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx57, i32 0, i32 0
  store ptr %35, ptr %base58, align 8
  %38 = load ptr, ptr %fmd.addr, align 8
  %pmds59 = getelementptr inbounds %struct.__RV_fmd, ptr %38, i32 0, i32 0
  %39 = load ptr, ptr %pmds59, align 8
  %40 = load i8, ptr %i, align 1
  %idxprom60 = zext i8 %40 to i64
  %arrayidx61 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %39, i64 %idxprom60
  %bound62 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx61, i32 0, i32 1
  %41 = load ptr, ptr %bound62, align 8
  %42 = load ptr, ptr %new_pmds, align 8
  %43 = load i8, ptr %i, align 1
  %idxprom63 = zext i8 %43 to i64
  %arrayidx64 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %42, i64 %idxprom63
  %bound65 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx64, i32 0, i32 1
  store ptr %41, ptr %bound65, align 8
  %44 = load ptr, ptr %fmd.addr, align 8
  %pmds66 = getelementptr inbounds %struct.__RV_fmd, ptr %44, i32 0, i32 0
  %45 = load ptr, ptr %pmds66, align 8
  %46 = load i8, ptr %i, align 1
  %idxprom67 = zext i8 %46 to i64
  %arrayidx68 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %45, i64 %idxprom67
  %snda69 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx68, i32 0, i32 2
  %47 = load ptr, ptr %snda69, align 8
  %48 = load ptr, ptr %new_pmds, align 8
  %49 = load i8, ptr %i, align 1
  %idxprom70 = zext i8 %49 to i64
  %arrayidx71 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %48, i64 %idxprom70
  %snda72 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx71, i32 0, i32 2
  store ptr %47, ptr %snda72, align 8
  br label %for.inc73

for.inc73:                                        ; preds = %for.body51
  %50 = load i8, ptr %i, align 1
  %inc74 = add i8 %50, 1
  store i8 %inc74, ptr %i, align 1
  br label %for.cond45, !llvm.loop !14

for.end75:                                        ; preds = %for.cond45
  br label %for.cond76

for.cond76:                                       ; preds = %for.inc91, %for.end75
  %51 = load i8, ptr %i, align 1
  %conv77 = zext i8 %51 to i32
  %52 = load i8, ptr %new_capacity.addr, align 1
  %conv78 = zext i8 %52 to i32
  %cmp79 = icmp slt i32 %conv77, %conv78
  br i1 %cmp79, label %for.body81, label %for.end93

for.body81:                                       ; preds = %for.cond76
  %53 = load ptr, ptr %new_pmds, align 8
  %54 = load i8, ptr %i, align 1
  %idxprom82 = zext i8 %54 to i64
  %arrayidx83 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %53, i64 %idxprom82
  %base84 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx83, i32 0, i32 0
  store ptr null, ptr %base84, align 8
  %55 = load ptr, ptr %new_pmds, align 8
  %56 = load i8, ptr %i, align 1
  %idxprom85 = zext i8 %56 to i64
  %arrayidx86 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %55, i64 %idxprom85
  %bound87 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx86, i32 0, i32 1
  store ptr null, ptr %bound87, align 8
  %57 = load ptr, ptr %new_pmds, align 8
  %58 = load i8, ptr %i, align 1
  %idxprom88 = zext i8 %58 to i64
  %arrayidx89 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %57, i64 %idxprom88
  %snda90 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %arrayidx89, i32 0, i32 2
  store ptr null, ptr %snda90, align 8
  br label %for.inc91

for.inc91:                                        ; preds = %for.body81
  %59 = load i8, ptr %i, align 1
  %inc92 = add i8 %59, 1
  store i8 %inc92, ptr %i, align 1
  br label %for.cond76, !llvm.loop !15

for.end93:                                        ; preds = %for.cond76
  br label %if.end94

if.end94:                                         ; preds = %for.end93, %for.end43
  %60 = load ptr, ptr %fmd.addr, align 8
  %pmds95 = getelementptr inbounds %struct.__RV_fmd, ptr %60, i32 0, i32 0
  %61 = load ptr, ptr %pmds95, align 8
  call void @free(ptr noundef %61) #12
  %62 = load ptr, ptr %new_pmds, align 8
  %63 = load ptr, ptr %fmd.addr, align 8
  %pmds96 = getelementptr inbounds %struct.__RV_fmd, ptr %63, i32 0, i32 0
  store ptr %62, ptr %pmds96, align 8
  %64 = load i8, ptr %new_capacity.addr, align 1
  %65 = load ptr, ptr %fmd.addr, align 8
  %capacity97 = getelementptr inbounds %struct.__RV_fmd, ptr %65, i32 0, i32 1
  store i8 %64, ptr %capacity97, align 8
  br label %if.end98

if.end98:                                         ; preds = %if.end94, %for.end25
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_trie_get_index(ptr noundef %ptra, ptr noundef %primary_index, ptr noundef %secondary_index) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %primary_index.addr = alloca ptr, align 8
  %secondary_index.addr = alloca ptr, align 8
  %key = alloca i64, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %primary_index, ptr %primary_index.addr, align 8
  store ptr %secondary_index, ptr %secondary_index.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %1 = ptrtoint ptr %0 to i64
  store i64 %1, ptr %key, align 8
  %2 = load i64, ptr %key, align 8
  %shr = lshr i64 %2, 25
  %and = and i64 %shr, 8388607
  %3 = load ptr, ptr %primary_index.addr, align 8
  store i64 %and, ptr %3, align 8
  %4 = load i64, ptr %key, align 8
  %shr1 = lshr i64 %4, 3
  %and2 = and i64 %shr1, 4194303
  %5 = load ptr, ptr %secondary_index.addr, align 8
  store i64 %and2, ptr %5, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_create() #0 {
entry:
  %len = alloca i64, align 8
  %trie_primary = alloca ptr, align 8
  store i64 67108864, ptr %len, align 8
  %0 = load i64, ptr %len, align 8
  %call = call ptr @mmap(ptr noundef null, i64 noundef %0, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #12
  store ptr %call, ptr %trie_primary, align 8
  %1 = load ptr, ptr %trie_primary, align 8
  %cmp = icmp ne ptr %1, inttoptr (i64 -1 to ptr)
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 872, ptr noundef @__PRETTY_FUNCTION__.__RV_trie_create) #13
  unreachable

if.end:                                           ; preds = %if.then
  %2 = load ptr, ptr %trie_primary, align 8
  ret ptr %2
}

; Function Attrs: nounwind
declare ptr @mmap(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #3

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_create_secondary() #0 {
entry:
  %len = alloca i64, align 8
  %trie_secondary = alloca ptr, align 8
  store i64 134217728, ptr %len, align 8
  %0 = load i64, ptr %len, align 8
  %call = call ptr @mmap(ptr noundef null, i64 noundef %0, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #12
  store ptr %call, ptr %trie_secondary, align 8
  %1 = load ptr, ptr %trie_secondary, align 8
  %cmp = icmp ne ptr %1, inttoptr (i64 -1 to ptr)
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 887, ptr noundef @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #13
  unreachable

if.end:                                           ; preds = %if.then
  %2 = load ptr, ptr %trie_secondary, align 8
  ret ptr %2
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_find_pmd(ptr noundef %tbl, ptr noundef %ptra) #0 {
entry:
  %retval = alloca ptr, align 8
  %tbl.addr = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %primary_index = alloca i64, align 8
  %secondary_index = alloca i64, align 8
  %secondary_table = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  call void @__RV_trie_get_index(ptr noundef %0, ptr noundef %primary_index, ptr noundef %secondary_index)
  %1 = load ptr, ptr %tbl.addr, align 8
  %2 = load i64, ptr %primary_index, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %1, i64 %2
  %3 = load ptr, ptr %arrayidx, align 8
  store ptr %3, ptr %secondary_table, align 8
  %4 = load ptr, ptr %secondary_table, align 8
  %cmp = icmp eq ptr %4, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %5 = load ptr, ptr %secondary_table, align 8
  %6 = load i64, ptr %secondary_index, align 8
  %arrayidx1 = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %6
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %arrayidx1, i32 0, i32 3
  %7 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %7 to i32
  %cmp2 = icmp eq i32 %conv, 0
  br i1 %cmp2, label %if.then4, label %if.end5

if.then4:                                         ; preds = %if.end
  store ptr null, ptr %retval, align 8
  br label %return

if.end5:                                          ; preds = %if.end
  %8 = load ptr, ptr %secondary_table, align 8
  %9 = load i64, ptr %secondary_index, align 8
  %add.ptr = getelementptr inbounds %struct.__RV_pmd, ptr %8, i64 %9
  store ptr %add.ptr, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end5, %if.then4, %if.then
  %10 = load ptr, ptr %retval, align 8
  ret ptr %10
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_insert_pmd_ptr(ptr noundef %tbl, ptr noundef %ptra) #0 {
entry:
  %tbl.addr = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %primary_index = alloca i64, align 8
  %secondary_index = alloca i64, align 8
  %secondary_table = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  call void @__RV_trie_get_index(ptr noundef %0, ptr noundef %primary_index, ptr noundef %secondary_index)
  %1 = load ptr, ptr %tbl.addr, align 8
  %2 = load i64, ptr %primary_index, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %1, i64 %2
  %3 = load ptr, ptr %arrayidx, align 8
  store ptr %3, ptr %secondary_table, align 8
  %4 = load ptr, ptr %secondary_table, align 8
  %cmp = icmp eq ptr %4, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call = call ptr @__RV_trie_create_secondary()
  store ptr %call, ptr %secondary_table, align 8
  %5 = load ptr, ptr %secondary_table, align 8
  %6 = load ptr, ptr %tbl.addr, align 8
  %7 = load i64, ptr %primary_index, align 8
  %arrayidx1 = getelementptr inbounds ptr, ptr %6, i64 %7
  store ptr %5, ptr %arrayidx1, align 8
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %8 = load ptr, ptr %secondary_table, align 8
  %9 = load i64, ptr %secondary_index, align 8
  %arrayidx2 = getelementptr inbounds %struct.__RV_pmd, ptr %8, i64 %9
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %arrayidx2, i32 0, i32 3
  store i8 1, ptr %pmdflag, align 8
  %10 = load ptr, ptr %secondary_table, align 8
  %11 = load i64, ptr %secondary_index, align 8
  %add.ptr = getelementptr inbounds %struct.__RV_pmd, ptr %10, i64 %11
  ret ptr %add.ptr
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_trie_remove_pmd(ptr noundef %tbl, ptr noundef %ptra) #0 {
entry:
  %retval = alloca i32, align 4
  %tbl.addr = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call = call ptr @__RV_trie_find_pmd(ptr noundef %0, ptr noundef %1)
  store ptr %call, ptr %pmd, align 8
  %2 = load ptr, ptr %pmd, align 8
  %cmp = icmp eq ptr null, %2
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %3 = load ptr, ptr %pmd, align 8
  call void @__RV_pmd_set_null(ptr noundef %3)
  %4 = load ptr, ptr %pmd, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %4, i32 0, i32 3
  store i8 0, ptr %pmdflag, align 8
  store i32 1, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %5 = load i32, ptr %retval, align 4
  ret i32 %5
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_get_trie_ref_pmd() #0 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8
  %cmp = icmp eq ptr null, %0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call = call ptr @__RV_trie_create()
  store ptr %call, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  ret ptr @__RV_trie_get_trie_ref_pmd.tbl
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_trie_get_trie_pmd() #0 {
entry:
  %call = call ptr @__RV_trie_get_trie_ref_pmd()
  %0 = load ptr, ptr %call, align 8
  ret ptr %0
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_list_find_fmd_ref(ptr noundef %head_ref, ptr noundef %func, ptr noundef %prev_ref) #0 {
entry:
  %retval = alloca i32, align 4
  %head_ref.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %prev_ref.addr = alloca ptr, align 8
  %cur = alloca ptr, align 8
  store ptr %head_ref, ptr %head_ref.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  store ptr %prev_ref, ptr %prev_ref.addr, align 8
  %0 = load ptr, ptr %head_ref.addr, align 8
  %1 = load ptr, ptr %prev_ref.addr, align 8
  store ptr %0, ptr %1, align 8
  %2 = load ptr, ptr %prev_ref.addr, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = load ptr, ptr %3, align 8
  store ptr %4, ptr %cur, align 8
  br label %while.body

while.body:                                       ; preds = %entry, %if.end6
  %5 = load ptr, ptr %cur, align 8
  %cmp = icmp eq ptr %5, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %while.body
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %while.body
  %6 = load ptr, ptr %cur, align 8
  %func1 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 2
  %7 = load ptr, ptr %func1, align 8
  %8 = load ptr, ptr %func.addr, align 8
  %cmp2 = icmp uge ptr %7, %8
  br i1 %cmp2, label %if.then3, label %if.end6

if.then3:                                         ; preds = %if.end
  %9 = load ptr, ptr %cur, align 8
  %func4 = getelementptr inbounds %struct.__RV_fmd, ptr %9, i32 0, i32 2
  %10 = load ptr, ptr %func4, align 8
  %11 = load ptr, ptr %func.addr, align 8
  %cmp5 = icmp eq ptr %10, %11
  %conv = zext i1 %cmp5 to i32
  store i32 %conv, ptr %retval, align 4
  br label %return

if.end6:                                          ; preds = %if.end
  %12 = load ptr, ptr %cur, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %12, i32 0, i32 3
  %13 = load ptr, ptr %prev_ref.addr, align 8
  store ptr %next, ptr %13, align 8
  %14 = load ptr, ptr %cur, align 8
  %next7 = getelementptr inbounds %struct.__RV_fmd, ptr %14, i32 0, i32 3
  %15 = load ptr, ptr %next7, align 8
  store ptr %15, ptr %cur, align 8
  br label %while.body

return:                                           ; preds = %if.then3, %if.then
  %16 = load i32, ptr %retval, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_list_insert_fmd(ptr noundef %head_ref, ptr noundef %fmd, ptr noundef %prev_ref) #0 {
entry:
  %retval = alloca i32, align 4
  %head_ref.addr = alloca ptr, align 8
  %fmd.addr = alloca ptr, align 8
  %prev_ref.addr = alloca ptr, align 8
  %cur = alloca ptr, align 8
  store ptr %head_ref, ptr %head_ref.addr, align 8
  store ptr %fmd, ptr %fmd.addr, align 8
  store ptr %prev_ref, ptr %prev_ref.addr, align 8
  %0 = load ptr, ptr %head_ref.addr, align 8
  %1 = load ptr, ptr %fmd.addr, align 8
  %func = getelementptr inbounds %struct.__RV_fmd, ptr %1, i32 0, i32 2
  %2 = load ptr, ptr %func, align 8
  %3 = load ptr, ptr %prev_ref.addr, align 8
  %call = call i32 @__RV_list_find_fmd_ref(ptr noundef %0, ptr noundef %2, ptr noundef %3)
  %tobool = icmp ne i32 %call, 0
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %4 = load ptr, ptr %prev_ref.addr, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %5, align 8
  store ptr %6, ptr %cur, align 8
  %7 = load ptr, ptr %cur, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %7, i32 0, i32 3
  %8 = load ptr, ptr %next, align 8
  %9 = load ptr, ptr %fmd.addr, align 8
  %next1 = getelementptr inbounds %struct.__RV_fmd, ptr %9, i32 0, i32 3
  store ptr %8, ptr %next1, align 8
  %10 = load ptr, ptr %fmd.addr, align 8
  %11 = load ptr, ptr %prev_ref.addr, align 8
  %12 = load ptr, ptr %11, align 8
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %cur, align 8
  call void @__RV_fmd_free(ptr noundef %13)
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %14 = load ptr, ptr %prev_ref.addr, align 8
  %15 = load ptr, ptr %14, align 8
  %16 = load ptr, ptr %15, align 8
  %17 = load ptr, ptr %fmd.addr, align 8
  %next2 = getelementptr inbounds %struct.__RV_fmd, ptr %17, i32 0, i32 3
  store ptr %16, ptr %next2, align 8
  %18 = load ptr, ptr %fmd.addr, align 8
  %19 = load ptr, ptr %prev_ref.addr, align 8
  %20 = load ptr, ptr %19, align 8
  store ptr %18, ptr %20, align 8
  store i32 1, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %21 = load i32, ptr %retval, align 4
  ret i32 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_list_insert_fmd_func(ptr noundef %head_ref, ptr noundef %func, i8 noundef zeroext %capacity, ptr noundef %prev_ref) #0 {
entry:
  %retval = alloca i32, align 4
  %head_ref.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %capacity.addr = alloca i8, align 1
  %prev_ref.addr = alloca ptr, align 8
  %fmd = alloca ptr, align 8
  store ptr %head_ref, ptr %head_ref.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %capacity, ptr %capacity.addr, align 1
  store ptr %prev_ref, ptr %prev_ref.addr, align 8
  %0 = load ptr, ptr %head_ref.addr, align 8
  %1 = load ptr, ptr %func.addr, align 8
  %2 = load ptr, ptr %prev_ref.addr, align 8
  %call = call i32 @__RV_list_find_fmd_ref(ptr noundef %0, ptr noundef %1, ptr noundef %2)
  %tobool = icmp ne i32 %call, 0
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %3 = load ptr, ptr %prev_ref.addr, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load i8, ptr %capacity.addr, align 1
  call void @__RV_fmd_resize_pmds(ptr noundef %5, i8 noundef zeroext %6, i8 noundef zeroext 0)
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %7 = load ptr, ptr %func.addr, align 8
  %8 = load i8, ptr %capacity.addr, align 1
  %call1 = call ptr @__RV_fmd_create(ptr noundef %7, i8 noundef zeroext %8)
  store ptr %call1, ptr %fmd, align 8
  %9 = load ptr, ptr %prev_ref.addr, align 8
  %10 = load ptr, ptr %9, align 8
  %11 = load ptr, ptr %10, align 8
  %12 = load ptr, ptr %fmd, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %12, i32 0, i32 3
  store ptr %11, ptr %next, align 8
  %13 = load ptr, ptr %fmd, align 8
  %14 = load ptr, ptr %prev_ref.addr, align 8
  %15 = load ptr, ptr %14, align 8
  store ptr %13, ptr %15, align 8
  store i32 1, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %16 = load i32, ptr %retval, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_list_remove_fmd(ptr noundef %head_ref, ptr noundef %func, ptr noundef %prev_ref) #0 {
entry:
  %retval = alloca i32, align 4
  %head_ref.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %prev_ref.addr = alloca ptr, align 8
  %cur = alloca ptr, align 8
  store ptr %head_ref, ptr %head_ref.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  store ptr %prev_ref, ptr %prev_ref.addr, align 8
  %0 = load ptr, ptr %head_ref.addr, align 8
  %1 = load ptr, ptr %func.addr, align 8
  %2 = load ptr, ptr %prev_ref.addr, align 8
  %call = call i32 @__RV_list_find_fmd_ref(ptr noundef %0, ptr noundef %1, ptr noundef %2)
  %tobool = icmp ne i32 %call, 0
  br i1 %tobool, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %3 = load ptr, ptr %prev_ref.addr, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = load ptr, ptr %4, align 8
  store ptr %5, ptr %cur, align 8
  %6 = load ptr, ptr %cur, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %6, i32 0, i32 3
  %7 = load ptr, ptr %next, align 8
  %8 = load ptr, ptr %prev_ref.addr, align 8
  %9 = load ptr, ptr %8, align 8
  store ptr %7, ptr %9, align 8
  %10 = load ptr, ptr %cur, align 8
  call void @__RV_fmd_free(ptr noundef %10)
  store i32 1, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %11 = load i32, ptr %retval, align 4
  ret i32 %11
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @__RV_hashtbl_hash(i64 noundef %key, i64 noundef %capacity) #0 {
entry:
  %key.addr = alloca i64, align 8
  %capacity.addr = alloca i64, align 8
  store i64 %key, ptr %key.addr, align 8
  store i64 %capacity, ptr %capacity.addr, align 8
  %0 = load i64, ptr %key.addr, align 8
  %1 = load i64, ptr %key.addr, align 8
  %shr = lshr i64 %1, 20
  %xor = xor i64 %0, %shr
  %2 = load i64, ptr %key.addr, align 8
  %shr1 = lshr i64 %2, 12
  %xor2 = xor i64 %xor, %shr1
  store i64 %xor2, ptr %key.addr, align 8
  %3 = load i64, ptr %key.addr, align 8
  %4 = load i64, ptr %key.addr, align 8
  %shr3 = lshr i64 %4, 7
  %xor4 = xor i64 %3, %shr3
  %5 = load i64, ptr %key.addr, align 8
  %shr5 = lshr i64 %5, 4
  %xor6 = xor i64 %xor4, %shr5
  store i64 %xor6, ptr %key.addr, align 8
  %6 = load i64, ptr %key.addr, align 8
  %7 = load i64, ptr %capacity.addr, align 8
  %sub = sub i64 %7, 1
  %and = and i64 %6, %sub
  ret i64 %and
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_create(i64 noundef %capacity) #0 {
entry:
  %retval = alloca ptr, align 8
  %capacity.addr = alloca i64, align 8
  %i = alloca i64, align 8
  %tbl = alloca ptr, align 8
  store i64 %capacity, ptr %capacity.addr, align 8
  %call = call noalias ptr @malloc(i64 noundef 32) #11
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %cmp = icmp eq ptr null, %0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load i64, ptr %capacity.addr, align 8
  %mul = mul i64 %1, 8
  %call1 = call noalias ptr @malloc(i64 noundef %mul) #11
  %2 = load ptr, ptr %tbl, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %2, i32 0, i32 0
  store ptr %call1, ptr %slots, align 8
  %3 = load ptr, ptr %tbl, align 8
  %slots2 = getelementptr inbounds %struct.__RV_hashtbl, ptr %3, i32 0, i32 0
  %4 = load ptr, ptr %slots2, align 8
  %cmp3 = icmp eq ptr null, %4
  br i1 %cmp3, label %if.then4, label %if.end5

if.then4:                                         ; preds = %if.end
  %5 = load ptr, ptr %tbl, align 8
  call void @free(ptr noundef %5) #12
  store ptr null, ptr %retval, align 8
  br label %return

if.end5:                                          ; preds = %if.end
  store i64 0, ptr %i, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end5
  %6 = load i64, ptr %i, align 8
  %7 = load i64, ptr %capacity.addr, align 8
  %cmp6 = icmp ult i64 %6, %7
  br i1 %cmp6, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %8 = load ptr, ptr %tbl, align 8
  %slots7 = getelementptr inbounds %struct.__RV_hashtbl, ptr %8, i32 0, i32 0
  %9 = load ptr, ptr %slots7, align 8
  %10 = load i64, ptr %i, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %9, i64 %10
  store ptr null, ptr %arrayidx, align 8
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %11 = load i64, ptr %i, align 8
  %inc = add i64 %11, 1
  store i64 %inc, ptr %i, align 8
  br label %for.cond, !llvm.loop !16

for.end:                                          ; preds = %for.cond
  %12 = load i64, ptr %capacity.addr, align 8
  %13 = load ptr, ptr %tbl, align 8
  %capacity8 = getelementptr inbounds %struct.__RV_hashtbl, ptr %13, i32 0, i32 1
  store i64 %12, ptr %capacity8, align 8
  %14 = load ptr, ptr %tbl, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %14, i32 0, i32 2
  store i64 0, ptr %size, align 8
  %15 = load ptr, ptr %tbl, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %15, i32 0, i32 3
  store i64 0, ptr %count, align 8
  %16 = load ptr, ptr %tbl, align 8
  store ptr %16, ptr %retval, align 8
  br label %return

return:                                           ; preds = %for.end, %if.then4, %if.then
  %17 = load ptr, ptr %retval, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_hashtbl_free_slots_fmd(ptr noundef %tbl) #0 {
entry:
  %tbl.addr = alloca ptr, align 8
  %i = alloca i64, align 8
  %fmd = alloca ptr, align 8
  %fmd1 = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %1, i32 0, i32 0
  %2 = load ptr, ptr %slots, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  store i64 0, ptr %i, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i64, ptr %i, align 8
  %4 = load ptr, ptr %tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %4, i32 0, i32 1
  %5 = load i64, ptr %capacity, align 8
  %cmp2 = icmp ult i64 %3, %5
  br i1 %cmp2, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %6 = load ptr, ptr %tbl.addr, align 8
  %slots3 = getelementptr inbounds %struct.__RV_hashtbl, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %slots3, align 8
  %8 = load i64, ptr %i, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %7, i64 %8
  %9 = load ptr, ptr %arrayidx, align 8
  store ptr %9, ptr %fmd, align 8
  br label %while.cond

while.cond:                                       ; preds = %while.body, %for.body
  %10 = load ptr, ptr %fmd, align 8
  %cmp4 = icmp ne ptr %10, null
  br i1 %cmp4, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %11 = load ptr, ptr %fmd, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %11, i32 0, i32 3
  %12 = load ptr, ptr %next, align 8
  store ptr %12, ptr %fmd1, align 8
  %13 = load ptr, ptr %fmd, align 8
  call void @__RV_fmd_free(ptr noundef %13)
  %14 = load ptr, ptr %fmd1, align 8
  store ptr %14, ptr %fmd, align 8
  br label %while.cond, !llvm.loop !17

while.end:                                        ; preds = %while.cond
  br label %for.inc

for.inc:                                          ; preds = %while.end
  %15 = load i64, ptr %i, align 8
  %inc = add i64 %15, 1
  store i64 %inc, ptr %i, align 8
  br label %for.cond, !llvm.loop !18

for.end:                                          ; preds = %for.cond
  %16 = load ptr, ptr %tbl.addr, align 8
  %slots5 = getelementptr inbounds %struct.__RV_hashtbl, ptr %16, i32 0, i32 0
  %17 = load ptr, ptr %slots5, align 8
  call void @free(ptr noundef %17) #12
  %18 = load ptr, ptr %tbl.addr, align 8
  %slots6 = getelementptr inbounds %struct.__RV_hashtbl, ptr %18, i32 0, i32 0
  store ptr null, ptr %slots6, align 8
  %19 = load ptr, ptr %tbl.addr, align 8
  %capacity7 = getelementptr inbounds %struct.__RV_hashtbl, ptr %19, i32 0, i32 1
  store i64 0, ptr %capacity7, align 8
  %20 = load ptr, ptr %tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %20, i32 0, i32 2
  store i64 0, ptr %size, align 8
  %21 = load ptr, ptr %tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %21, i32 0, i32 3
  store i64 0, ptr %count, align 8
  br label %return

return:                                           ; preds = %for.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_hashtbl_free_fmd(ptr noundef %tbl) #0 {
entry:
  %tbl.addr = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %tbl.addr, align 8
  call void @__RV_hashtbl_free_slots_fmd(ptr noundef %1)
  %2 = load ptr, ptr %tbl.addr, align 8
  call void @free(ptr noundef %2) #12
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_find_fmd(ptr noundef %tbl, ptr noundef %func) #0 {
entry:
  %retval = alloca ptr, align 8
  %tbl.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %index = alloca i64, align 8
  %prev = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %func.addr, align 8
  %2 = ptrtoint ptr %1 to i64
  %3 = load ptr, ptr %tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %3, i32 0, i32 1
  %4 = load i64, ptr %capacity, align 8
  %call = call i64 @__RV_hashtbl_hash(i64 noundef %2, i64 noundef %4)
  store i64 %call, ptr %index, align 8
  %5 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %slots, align 8
  %7 = load i64, ptr %index, align 8
  %add.ptr = getelementptr inbounds ptr, ptr %6, i64 %7
  %8 = load ptr, ptr %func.addr, align 8
  %call1 = call i32 @__RV_list_find_fmd_ref(ptr noundef %add.ptr, ptr noundef %8, ptr noundef %prev)
  %tobool = icmp ne i32 %call1, 0
  br i1 %tobool, label %if.then2, label %if.end3

if.then2:                                         ; preds = %if.end
  %9 = load ptr, ptr %prev, align 8
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %retval, align 8
  br label %return

if.end3:                                          ; preds = %if.end
  store ptr null, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end3, %if.then2, %if.then
  %11 = load ptr, ptr %retval, align 8
  ret ptr %11
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_insert_fmd(ptr noundef %tbl, ptr noundef %fmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %tbl.addr = alloca ptr, align 8
  %fmd.addr = alloca ptr, align 8
  %index = alloca i64, align 8
  %prev = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %fmd, ptr %fmd.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fmd.addr, align 8
  %cmp1 = icmp eq ptr %1, null
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  %2 = load ptr, ptr %fmd.addr, align 8
  %func = getelementptr inbounds %struct.__RV_fmd, ptr %2, i32 0, i32 2
  %3 = load ptr, ptr %func, align 8
  %4 = ptrtoint ptr %3 to i64
  %5 = load ptr, ptr %tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 1
  %6 = load i64, ptr %capacity, align 8
  %call = call i64 @__RV_hashtbl_hash(i64 noundef %4, i64 noundef %6)
  store i64 %call, ptr %index, align 8
  %7 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %7, i32 0, i32 0
  %8 = load ptr, ptr %slots, align 8
  %9 = load i64, ptr %index, align 8
  %add.ptr = getelementptr inbounds ptr, ptr %8, i64 %9
  %10 = load ptr, ptr %fmd.addr, align 8
  %call2 = call i32 @__RV_list_insert_fmd(ptr noundef %add.ptr, ptr noundef %10, ptr noundef %prev)
  %tobool = icmp ne i32 %call2, 0
  br i1 %tobool, label %if.then3, label %if.end11

if.then3:                                         ; preds = %if.end
  %11 = load ptr, ptr %prev, align 8
  %12 = load ptr, ptr %tbl.addr, align 8
  %slots4 = getelementptr inbounds %struct.__RV_hashtbl, ptr %12, i32 0, i32 0
  %13 = load ptr, ptr %slots4, align 8
  %14 = load i64, ptr %index, align 8
  %add.ptr5 = getelementptr inbounds ptr, ptr %13, i64 %14
  %cmp6 = icmp eq ptr %11, %add.ptr5
  br i1 %cmp6, label %land.lhs.true, label %if.end9

land.lhs.true:                                    ; preds = %if.then3
  %15 = load ptr, ptr %prev, align 8
  %16 = load ptr, ptr %15, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %16, i32 0, i32 3
  %17 = load ptr, ptr %next, align 8
  %cmp7 = icmp eq ptr %17, null
  br i1 %cmp7, label %if.then8, label %if.end9

if.then8:                                         ; preds = %land.lhs.true
  %18 = load ptr, ptr %tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %18, i32 0, i32 2
  %19 = load i64, ptr %size, align 8
  %inc = add i64 %19, 1
  store i64 %inc, ptr %size, align 8
  br label %if.end9

if.end9:                                          ; preds = %if.then8, %land.lhs.true, %if.then3
  %20 = load ptr, ptr %tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %20, i32 0, i32 3
  %21 = load i64, ptr %count, align 8
  %inc10 = add i64 %21, 1
  store i64 %inc10, ptr %count, align 8
  %22 = load ptr, ptr %tbl.addr, align 8
  call void @__RV_hashtbl_resize_fmd(ptr noundef %22)
  br label %if.end11

if.end11:                                         ; preds = %if.end9, %if.end
  %23 = load ptr, ptr %fmd.addr, align 8
  store ptr %23, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end11, %if.then
  %24 = load ptr, ptr %retval, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_hashtbl_resize_fmd(ptr noundef %tbl) #0 {
entry:
  %tbl.addr = alloca ptr, align 8
  %new_tbl = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %1, i32 0, i32 3
  %2 = load i64, ptr %count, align 8
  %3 = load ptr, ptr %tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %3, i32 0, i32 2
  %4 = load i64, ptr %size, align 8
  %mul = mul i64 3, %4
  %cmp1 = icmp ule i64 %2, %mul
  br i1 %cmp1, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return

if.end:                                           ; preds = %lor.lhs.false
  %5 = load ptr, ptr %tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 1
  %6 = load i64, ptr %capacity, align 8
  %mul2 = mul i64 2, %6
  %call = call ptr @__RV_hashtbl_create(i64 noundef %mul2)
  store ptr %call, ptr %new_tbl, align 8
  %7 = load ptr, ptr %tbl.addr, align 8
  %8 = load ptr, ptr %new_tbl, align 8
  %call3 = call ptr @__RV_hashtbl_transfer_fmds(ptr noundef %7, ptr noundef %8)
  store ptr %call3, ptr %new_tbl, align 8
  %9 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %9, i32 0, i32 0
  %10 = load ptr, ptr %slots, align 8
  call void @free(ptr noundef %10) #12
  %11 = load ptr, ptr %new_tbl, align 8
  %slots4 = getelementptr inbounds %struct.__RV_hashtbl, ptr %11, i32 0, i32 0
  %12 = load ptr, ptr %slots4, align 8
  %13 = load ptr, ptr %tbl.addr, align 8
  %slots5 = getelementptr inbounds %struct.__RV_hashtbl, ptr %13, i32 0, i32 0
  store ptr %12, ptr %slots5, align 8
  %14 = load ptr, ptr %new_tbl, align 8
  %capacity6 = getelementptr inbounds %struct.__RV_hashtbl, ptr %14, i32 0, i32 1
  %15 = load i64, ptr %capacity6, align 8
  %16 = load ptr, ptr %tbl.addr, align 8
  %capacity7 = getelementptr inbounds %struct.__RV_hashtbl, ptr %16, i32 0, i32 1
  store i64 %15, ptr %capacity7, align 8
  %17 = load ptr, ptr %new_tbl, align 8
  %size8 = getelementptr inbounds %struct.__RV_hashtbl, ptr %17, i32 0, i32 2
  %18 = load i64, ptr %size8, align 8
  %19 = load ptr, ptr %tbl.addr, align 8
  %size9 = getelementptr inbounds %struct.__RV_hashtbl, ptr %19, i32 0, i32 2
  store i64 %18, ptr %size9, align 8
  %20 = load ptr, ptr %new_tbl, align 8
  %count10 = getelementptr inbounds %struct.__RV_hashtbl, ptr %20, i32 0, i32 3
  %21 = load i64, ptr %count10, align 8
  %22 = load ptr, ptr %tbl.addr, align 8
  %count11 = getelementptr inbounds %struct.__RV_hashtbl, ptr %22, i32 0, i32 3
  store i64 %21, ptr %count11, align 8
  %23 = load ptr, ptr %new_tbl, align 8
  call void @free(ptr noundef %23) #12
  br label %return

return:                                           ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_insert_fmd_func(ptr noundef %tbl, ptr noundef %func, i8 noundef zeroext %capacity) #0 {
entry:
  %retval = alloca ptr, align 8
  %tbl.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %capacity.addr = alloca i8, align 1
  %index = alloca i64, align 8
  %prev = alloca ptr, align 8
  %cur = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %capacity, ptr %capacity.addr, align 1
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store ptr null, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %func.addr, align 8
  %2 = ptrtoint ptr %1 to i64
  %3 = load ptr, ptr %tbl.addr, align 8
  %capacity1 = getelementptr inbounds %struct.__RV_hashtbl, ptr %3, i32 0, i32 1
  %4 = load i64, ptr %capacity1, align 8
  %call = call i64 @__RV_hashtbl_hash(i64 noundef %2, i64 noundef %4)
  store i64 %call, ptr %index, align 8
  %5 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %slots, align 8
  %7 = load i64, ptr %index, align 8
  %add.ptr = getelementptr inbounds ptr, ptr %6, i64 %7
  %8 = load ptr, ptr %func.addr, align 8
  %9 = load i8, ptr %capacity.addr, align 1
  %call2 = call i32 @__RV_list_insert_fmd_func(ptr noundef %add.ptr, ptr noundef %8, i8 noundef zeroext %9, ptr noundef %prev)
  %tobool = icmp ne i32 %call2, 0
  br i1 %tobool, label %if.end4, label %if.then3

if.then3:                                         ; preds = %if.end
  %10 = load ptr, ptr %prev, align 8
  %11 = load ptr, ptr %10, align 8
  %12 = load i8, ptr %capacity.addr, align 1
  call void @__RV_fmd_resize_pmds(ptr noundef %11, i8 noundef zeroext %12, i8 noundef zeroext 0)
  %13 = load ptr, ptr %prev, align 8
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %retval, align 8
  br label %return

if.end4:                                          ; preds = %if.end
  %15 = load ptr, ptr %prev, align 8
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %cur, align 8
  %17 = load ptr, ptr %prev, align 8
  %18 = load ptr, ptr %tbl.addr, align 8
  %slots5 = getelementptr inbounds %struct.__RV_hashtbl, ptr %18, i32 0, i32 0
  %19 = load ptr, ptr %slots5, align 8
  %20 = load i64, ptr %index, align 8
  %add.ptr6 = getelementptr inbounds ptr, ptr %19, i64 %20
  %cmp7 = icmp eq ptr %17, %add.ptr6
  br i1 %cmp7, label %land.lhs.true, label %if.end10

land.lhs.true:                                    ; preds = %if.end4
  %21 = load ptr, ptr %cur, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %21, i32 0, i32 3
  %22 = load ptr, ptr %next, align 8
  %cmp8 = icmp eq ptr %22, null
  br i1 %cmp8, label %if.then9, label %if.end10

if.then9:                                         ; preds = %land.lhs.true
  %23 = load ptr, ptr %tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %23, i32 0, i32 2
  %24 = load i64, ptr %size, align 8
  %inc = add i64 %24, 1
  store i64 %inc, ptr %size, align 8
  br label %if.end10

if.end10:                                         ; preds = %if.then9, %land.lhs.true, %if.end4
  %25 = load ptr, ptr %tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %25, i32 0, i32 3
  %26 = load i64, ptr %count, align 8
  %inc11 = add i64 %26, 1
  store i64 %inc11, ptr %count, align 8
  %27 = load ptr, ptr %tbl.addr, align 8
  call void @__RV_hashtbl_resize_fmd(ptr noundef %27)
  %28 = load ptr, ptr %cur, align 8
  store ptr %28, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end10, %if.then3, %if.then
  %29 = load ptr, ptr %retval, align 8
  ret ptr %29
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_hashtbl_remove_fmd(ptr noundef %tbl, ptr noundef %func) #0 {
entry:
  %retval = alloca i32, align 4
  %tbl.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %index = alloca i64, align 8
  %prev = alloca ptr, align 8
  store ptr %tbl, ptr %tbl.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  %0 = load ptr, ptr %tbl.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  store i32 0, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %entry
  %1 = load ptr, ptr %func.addr, align 8
  %2 = ptrtoint ptr %1 to i64
  %3 = load ptr, ptr %tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %3, i32 0, i32 1
  %4 = load i64, ptr %capacity, align 8
  %call = call i64 @__RV_hashtbl_hash(i64 noundef %2, i64 noundef %4)
  store i64 %call, ptr %index, align 8
  %5 = load ptr, ptr %tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %slots, align 8
  %7 = load i64, ptr %index, align 8
  %add.ptr = getelementptr inbounds ptr, ptr %6, i64 %7
  %8 = load ptr, ptr %func.addr, align 8
  %call1 = call i32 @__RV_list_remove_fmd(ptr noundef %add.ptr, ptr noundef %8, ptr noundef %prev)
  %tobool = icmp ne i32 %call1, 0
  br i1 %tobool, label %if.end3, label %if.then2

if.then2:                                         ; preds = %if.end
  store i32 0, ptr %retval, align 4
  br label %return

if.end3:                                          ; preds = %if.end
  %9 = load ptr, ptr %prev, align 8
  %10 = load ptr, ptr %tbl.addr, align 8
  %slots4 = getelementptr inbounds %struct.__RV_hashtbl, ptr %10, i32 0, i32 0
  %11 = load ptr, ptr %slots4, align 8
  %12 = load i64, ptr %index, align 8
  %add.ptr5 = getelementptr inbounds ptr, ptr %11, i64 %12
  %cmp6 = icmp eq ptr %9, %add.ptr5
  br i1 %cmp6, label %land.lhs.true, label %if.end9

land.lhs.true:                                    ; preds = %if.end3
  %13 = load ptr, ptr %prev, align 8
  %14 = load ptr, ptr %13, align 8
  %cmp7 = icmp eq ptr %14, null
  br i1 %cmp7, label %if.then8, label %if.end9

if.then8:                                         ; preds = %land.lhs.true
  %15 = load ptr, ptr %tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %15, i32 0, i32 2
  %16 = load i64, ptr %size, align 8
  %dec = add i64 %16, -1
  store i64 %dec, ptr %size, align 8
  br label %if.end9

if.end9:                                          ; preds = %if.then8, %land.lhs.true, %if.end3
  %17 = load ptr, ptr %tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %17, i32 0, i32 3
  %18 = load i64, ptr %count, align 8
  %dec10 = add i64 %18, -1
  store i64 %dec10, ptr %count, align 8
  store i32 1, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end9, %if.then2, %if.then
  %19 = load i32, ptr %retval, align 4
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_transfer_fmds(ptr noundef %old_tbl, ptr noundef %new_tbl) #0 {
entry:
  %retval = alloca ptr, align 8
  %old_tbl.addr = alloca ptr, align 8
  %new_tbl.addr = alloca ptr, align 8
  %i = alloca i64, align 8
  %fmd = alloca ptr, align 8
  %fmd1 = alloca ptr, align 8
  store ptr %old_tbl, ptr %old_tbl.addr, align 8
  store ptr %new_tbl, ptr %new_tbl.addr, align 8
  %0 = load ptr, ptr %new_tbl.addr, align 8
  %cmp = icmp eq ptr null, %0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %old_tbl.addr, align 8
  store ptr %1, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %2 = load ptr, ptr %old_tbl.addr, align 8
  %cmp1 = icmp eq ptr null, %2
  br i1 %cmp1, label %if.then2, label %if.end3

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr %new_tbl.addr, align 8
  store ptr %3, ptr %retval, align 8
  br label %return

if.end3:                                          ; preds = %if.end
  store i64 0, ptr %i, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end3
  %4 = load i64, ptr %i, align 8
  %5 = load ptr, ptr %old_tbl.addr, align 8
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %5, i32 0, i32 1
  %6 = load i64, ptr %capacity, align 8
  %cmp4 = icmp ult i64 %4, %6
  br i1 %cmp4, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %7 = load ptr, ptr %old_tbl.addr, align 8
  %slots = getelementptr inbounds %struct.__RV_hashtbl, ptr %7, i32 0, i32 0
  %8 = load ptr, ptr %slots, align 8
  %9 = load i64, ptr %i, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %8, i64 %9
  %10 = load ptr, ptr %arrayidx, align 8
  store ptr %10, ptr %fmd, align 8
  %11 = load ptr, ptr %old_tbl.addr, align 8
  %slots5 = getelementptr inbounds %struct.__RV_hashtbl, ptr %11, i32 0, i32 0
  %12 = load ptr, ptr %slots5, align 8
  %13 = load i64, ptr %i, align 8
  %arrayidx6 = getelementptr inbounds ptr, ptr %12, i64 %13
  store ptr null, ptr %arrayidx6, align 8
  br label %while.cond

while.cond:                                       ; preds = %while.body, %for.body
  %14 = load ptr, ptr %fmd, align 8
  %cmp7 = icmp ne ptr %14, null
  br i1 %cmp7, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %15 = load ptr, ptr %fmd, align 8
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %15, i32 0, i32 3
  %16 = load ptr, ptr %next, align 8
  store ptr %16, ptr %fmd1, align 8
  %17 = load ptr, ptr %fmd, align 8
  %next8 = getelementptr inbounds %struct.__RV_fmd, ptr %17, i32 0, i32 3
  store ptr null, ptr %next8, align 8
  %18 = load ptr, ptr %new_tbl.addr, align 8
  %19 = load ptr, ptr %fmd, align 8
  %call = call ptr @__RV_hashtbl_insert_fmd(ptr noundef %18, ptr noundef %19)
  %20 = load ptr, ptr %fmd1, align 8
  store ptr %20, ptr %fmd, align 8
  br label %while.cond, !llvm.loop !19

while.end:                                        ; preds = %while.cond
  br label %for.inc

for.inc:                                          ; preds = %while.end
  %21 = load i64, ptr %i, align 8
  %inc = add i64 %21, 1
  store i64 %inc, ptr %i, align 8
  br label %for.cond, !llvm.loop !20

for.end:                                          ; preds = %for.cond
  %22 = load ptr, ptr %old_tbl.addr, align 8
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %22, i32 0, i32 2
  store i64 0, ptr %size, align 8
  %23 = load ptr, ptr %old_tbl.addr, align 8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %23, i32 0, i32 3
  store i64 0, ptr %count, align 8
  %24 = load ptr, ptr %new_tbl.addr, align 8
  store ptr %24, ptr %retval, align 8
  br label %return

return:                                           ; preds = %for.end, %if.then2, %if.then
  %25 = load ptr, ptr %retval, align 8
  ret ptr %25
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_get_hashtbl_ref_fmd() #0 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8
  %cmp = icmp eq ptr null, %0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call = call ptr @__RV_hashtbl_create(i64 noundef 1024)
  store ptr %call, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  ret ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_hashtbl_get_hashtbl_fmd() #0 {
entry:
  %call = call ptr @__RV_hashtbl_get_hashtbl_ref_fmd()
  %0 = load ptr, ptr %call, align 8
  ret ptr %0
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_sstrlen(ptr noundef %str) #0 {
entry:
  %str.addr = alloca ptr, align 8
  %length = alloca i32, align 4
  store ptr %str, ptr %str.addr, align 8
  store i32 0, ptr %length, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %0 = load ptr, ptr %str.addr, align 8
  %tobool = icmp ne ptr %0, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load i8, ptr %1, align 1
  %conv = sext i8 %2 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %3 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %3, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %4 = load i32, ptr %length, align 4
  %inc = add nsw i32 %4, 1
  store i32 %inc, ptr %length, align 4
  %5 = load ptr, ptr %str.addr, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %5, i32 1
  store ptr %incdec.ptr, ptr %str.addr, align 8
  br label %while.cond, !llvm.loop !21

while.end:                                        ; preds = %land.end
  %6 = load i32, ptr %length, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_create(ptr noundef %ptra) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call1 = call ptr @__RV_trie_insert_pmd_ptr(ptr noundef %0, ptr noundef %1)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_lookup(ptr noundef %ptra) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call1 = call ptr @__RV_trie_find_pmd(ptr noundef %0, ptr noundef %1)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_tbl_print(ptr noundef %ptra, ptr noundef %ptr_name) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %ptr_name.addr = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %call = call ptr @__RV_pmd_tbl_lookup(ptr noundef %0)
  store ptr %call, ptr %pmd, align 8
  %1 = load ptr, ptr %pmd, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %if.else, label %if.then

if.then:                                          ; preds = %entry
  %2 = load ptr, ptr %ptr_name.addr, align 8
  %3 = load ptr, ptr %ptra.addr, align 8
  %call1 = call i32 (ptr, ...) @printf(ptr noundef @.str.11, ptr noundef %2, ptr noundef %3)
  br label %if.end10

if.else:                                          ; preds = %entry
  %4 = load ptr, ptr %ptr_name.addr, align 8
  %5 = load ptr, ptr %ptra.addr, align 8
  %6 = load ptr, ptr %pmd, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %6, i32 0, i32 0
  %7 = load ptr, ptr %base, align 8
  %8 = load ptr, ptr %pmd, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %8, i32 0, i32 1
  %9 = load ptr, ptr %bound, align 8
  %call2 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, ptr noundef %4, ptr noundef %5, ptr noundef %7, ptr noundef %9)
  %10 = load ptr, ptr %pmd, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %10, i32 0, i32 2
  %11 = load ptr, ptr %snda, align 8
  %tobool3 = icmp ne ptr %11, null
  br i1 %tobool3, label %if.else6, label %if.then4

if.then4:                                         ; preds = %if.else
  %call5 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  br label %if.end

if.else6:                                         ; preds = %if.else
  %12 = load ptr, ptr %pmd, align 8
  %snda7 = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 2
  %13 = load ptr, ptr %snda7, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i32 0, i32 0
  %14 = load i32, ptr %stat, align 8
  %15 = load ptr, ptr %pmd, align 8
  %snda8 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i32 0, i32 2
  %16 = load ptr, ptr %snda8, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %16, i32 0, i32 1
  %17 = load i64, ptr %count, align 8
  %call9 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %14, i64 noundef %17)
  br label %if.end

if.end:                                           ; preds = %if.else6, %if.then4
  br label %if.end10

if.end10:                                         ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %snda, ptr noundef %base, ptr noundef %bound) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call1 = call ptr @__RV_trie_insert_pmd_ptr(ptr noundef %0, ptr noundef %1)
  store ptr %call1, ptr %pmd, align 8
  %2 = load ptr, ptr %pmd, align 8
  %3 = load ptr, ptr %snda.addr, align 8
  call void @__RV_pmd_c_snda(ptr noundef %2, ptr noundef %3)
  %4 = load ptr, ptr %base.addr, align 8
  %5 = load ptr, ptr %pmd, align 8
  %base2 = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 0
  store ptr %4, ptr %base2, align 8
  %6 = load ptr, ptr %bound.addr, align 8
  %7 = load ptr, ptr %pmd, align 8
  %bound3 = getelementptr inbounds %struct.__RV_pmd, ptr %7, i32 0, i32 1
  store ptr %6, ptr %bound3, align 8
  %8 = load ptr, ptr %pmd, align 8
  ret ptr %8
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_sa_ret(ptr noundef %ptra, ptr noundef %snda, ptr noundef %base, ptr noundef %bound, ptr noundef %ret) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %snda.addr = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %ret.addr = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %snda, ptr %snda.addr, align 8
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  store ptr %ret, ptr %ret.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %1 = load ptr, ptr %snda.addr, align 8
  %2 = load ptr, ptr %base.addr, align 8
  %3 = load ptr, ptr %bound.addr, align 8
  %call = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  %4 = load ptr, ptr %ret.addr, align 8
  ret ptr %4
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_ns(ptr noundef %ptra, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %stat.addr = alloca i32, align 4
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %snda = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store i32 %stat, ptr %stat.addr, align 4
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  %0 = load i32, ptr %stat.addr, align 4
  %call = call ptr @__RV_stat_node_create(i32 noundef %0, i64 noundef 0)
  store ptr %call, ptr %snda, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %2 = load ptr, ptr %snda, align 8
  %3 = load ptr, ptr %base.addr, align 8
  %4 = load ptr, ptr %bound.addr, align 8
  %call1 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_pmd(ptr noundef %ptra, ptr noundef %pmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %ptra.addr, align 8
  %call = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null)
  store ptr %call, ptr %retval, align 8
  br label %return

if.else:                                          ; preds = %entry
  %2 = load ptr, ptr %ptra.addr, align 8
  %3 = load ptr, ptr %pmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %3, i32 0, i32 2
  %4 = load ptr, ptr %snda, align 8
  %5 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %base, align 8
  %7 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %7, i32 0, i32 1
  %8 = load ptr, ptr %bound, align 8
  %call1 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %2, ptr noundef %4, ptr noundef %6, ptr noundef %8)
  store ptr %call1, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.else, %if.then
  %9 = load ptr, ptr %retval, align 8
  ret ptr %9
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_pmd_ret(ptr noundef %ptra, ptr noundef %pmd, ptr noundef %ret) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %ret.addr = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %ret, ptr %ret.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %1 = load ptr, ptr %pmd.addr, align 8
  %call = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %0, ptr noundef %1)
  %2 = load ptr, ptr %ret.addr, align 8
  ret ptr %2
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_fpmd(ptr noundef %ptra, ptr noundef %fpmd) #0 {
entry:
  %retval = alloca ptr, align 8
  %ptra.addr = alloca ptr, align 8
  %fpmd.addr = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %fpmd, ptr %fpmd.addr, align 8
  %0 = load ptr, ptr %fpmd.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %ptra.addr, align 8
  %call = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %1, ptr noundef null, ptr noundef null, ptr noundef null)
  store ptr %call, ptr %retval, align 8
  br label %return

if.else:                                          ; preds = %entry
  %2 = load ptr, ptr %ptra.addr, align 8
  %3 = load ptr, ptr %fpmd.addr, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i32 0, i32 2
  %4 = load ptr, ptr %snda, align 8
  %5 = load ptr, ptr %fpmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i32 0, i32 0
  %6 = load ptr, ptr %base, align 8
  %7 = load ptr, ptr %fpmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i32 0, i32 1
  %8 = load ptr, ptr %bound, align 8
  %call1 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %2, ptr noundef %4, ptr noundef %6, ptr noundef %8)
  store ptr %call1, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.else, %if.then
  %9 = load ptr, ptr %retval, align 8
  ret ptr %9
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_ptr(ptr noundef %ptra, ptr noundef %ptra1) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %ptra1.addr = alloca ptr, align 8
  %pmd1 = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %ptra1, ptr %ptra1.addr, align 8
  %0 = load ptr, ptr %ptra1.addr, align 8
  %call = call ptr @__RV_pmd_tbl_lookup(ptr noundef %0)
  store ptr %call, ptr %pmd1, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %2 = load ptr, ptr %pmd1, align 8
  %call1 = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %1, ptr noundef %2)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_ptr_ret(ptr noundef %ptra, ptr noundef %ptra1, ptr noundef %ret) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %ptra1.addr = alloca ptr, align 8
  %ret.addr = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  store ptr %ptra1, ptr %ptra1.addr, align 8
  store ptr %ret, ptr %ret.addr, align 8
  %0 = load ptr, ptr %ptra.addr, align 8
  %1 = load ptr, ptr %ptra1.addr, align 8
  %call = call ptr @__RV_pmd_tbl_update_ptr(ptr noundef %0, ptr noundef %1)
  %2 = load ptr, ptr %ret.addr, align 8
  ret ptr %2
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_null(ptr noundef %ptra) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  %pmd = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call1 = call ptr @__RV_trie_insert_pmd_ptr(ptr noundef %0, ptr noundef %1)
  store ptr %call1, ptr %pmd, align 8
  %2 = load ptr, ptr %pmd, align 8
  call void @__RV_pmd_set_null(ptr noundef %2)
  %3 = load ptr, ptr %pmd, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_tbl_remove(ptr noundef %ptra) #0 {
entry:
  %ptra.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  store ptr %ptra, ptr %ptra.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %ptra.addr, align 8
  %call1 = call i32 @__RV_trie_remove_pmd(ptr noundef %0, ptr noundef %1)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_tbl_remove_pa(ptr noundef %array, i64 noundef %size) #0 {
entry:
  %array.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %i = alloca i64, align 8
  %tbl = alloca ptr, align 8
  store ptr %array, ptr %array.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  %call = call ptr @__RV_trie_get_trie_pmd()
  store ptr %call, ptr %tbl, align 8
  store i64 0, ptr %i, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, ptr %i, align 8
  %1 = load i64, ptr %size.addr, align 8
  %cmp = icmp ult i64 %0, %1
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %tbl, align 8
  %3 = load ptr, ptr %array.addr, align 8
  %4 = load i64, ptr %i, align 8
  %add.ptr = getelementptr inbounds ptr, ptr %3, i64 %4
  %call1 = call i32 @__RV_trie_remove_pmd(ptr noundef %2, ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %5 = load i64, ptr %i, align 8
  %inc = add i64 %5, 1
  store i64 %inc, ptr %i, align 8
  br label %for.cond, !llvm.loop !22

for.end:                                          ; preds = %for.cond
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_var_remove_pa(ptr noundef %array, i64 noundef %size) #0 {
entry:
  %array.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %i = alloca i64, align 8
  store ptr %array, ptr %array.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store i64 0, ptr %i, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, ptr %i, align 8
  %1 = load i64, ptr %size.addr, align 8
  %cmp = icmp ult i64 %0, %1
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %array.addr, align 8
  %3 = load i64, ptr %i, align 8
  %add.ptr = getelementptr inbounds %struct.__RV_pmd, ptr %2, i64 %3
  call void @__RV_pmd_set_null(ptr noundef %add.ptr)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %4 = load i64, ptr %i, align 8
  %inc = add i64 %4, 1
  store i64 %inc, ptr %i, align 8
  br label %for.cond, !llvm.loop !23

for.end:                                          ; preds = %for.cond
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_argv(i32 noundef %argc, ptr noundef %argv_addr, ptr noundef %argv) #0 {
entry:
  %argc.addr = alloca i32, align 4
  %argv_addr.addr = alloca ptr, align 8
  %argv.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  %sa = alloca ptr, align 8
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv_addr, ptr %argv_addr.addr, align 8
  store ptr %argv, ptr %argv.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 0)
  store ptr %call, ptr %sa, align 8
  store i32 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4
  %1 = load i32, ptr %argc.addr, align 4
  %cmp = icmp slt i32 %0, %1
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %argv.addr, align 8
  %3 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %3 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %2, i64 %idx.ext
  %4 = load ptr, ptr %sa, align 8
  %5 = load ptr, ptr %argv.addr, align 8
  %6 = load i32, ptr %i, align 4
  %idxprom = sext i32 %6 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %5, i64 %idxprom
  %7 = load ptr, ptr %arrayidx, align 8
  %8 = load ptr, ptr %argv.addr, align 8
  %9 = load i32, ptr %i, align 4
  %idxprom1 = sext i32 %9 to i64
  %arrayidx2 = getelementptr inbounds ptr, ptr %8, i64 %idxprom1
  %10 = load ptr, ptr %arrayidx2, align 8
  %11 = load ptr, ptr %argv.addr, align 8
  %12 = load i32, ptr %i, align 4
  %idxprom3 = sext i32 %12 to i64
  %arrayidx4 = getelementptr inbounds ptr, ptr %11, i64 %idxprom3
  %13 = load ptr, ptr %arrayidx4, align 8
  %call5 = call i32 @__RV_sstrlen(ptr noundef %13)
  %idx.ext6 = sext i32 %call5 to i64
  %add.ptr7 = getelementptr inbounds i8, ptr %10, i64 %idx.ext6
  %add.ptr8 = getelementptr inbounds i8, ptr %add.ptr7, i64 1
  %call9 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr, ptr noundef %4, ptr noundef %7, ptr noundef %add.ptr8)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %14 = load i32, ptr %i, align 4
  %inc = add nsw i32 %14, 1
  store i32 %inc, ptr %i, align 4
  br label %for.cond, !llvm.loop !24

for.end:                                          ; preds = %for.cond
  %15 = load ptr, ptr %argv_addr.addr, align 8
  %16 = load ptr, ptr %sa, align 8
  %17 = load ptr, ptr %argv.addr, align 8
  %18 = load ptr, ptr %argv.addr, align 8
  %19 = load i32, ptr %argc.addr, align 4
  %idx.ext10 = sext i32 %19 to i64
  %add.ptr11 = getelementptr inbounds ptr, ptr %18, i64 %idx.ext10
  %call12 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %15, ptr noundef %16, ptr noundef %17, ptr noundef %add.ptr11)
  ret ptr %call12
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_var_update_argv(i32 noundef %argc, ptr noundef %argv_pmd, ptr noundef %argv) #0 {
entry:
  %argc.addr = alloca i32, align 4
  %argv_pmd.addr = alloca ptr, align 8
  %argv.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  %sa = alloca ptr, align 8
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv_pmd, ptr %argv_pmd.addr, align 8
  store ptr %argv, ptr %argv.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 0)
  store ptr %call, ptr %sa, align 8
  store i32 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4
  %1 = load i32, ptr %argc.addr, align 4
  %cmp = icmp slt i32 %0, %1
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %argv.addr, align 8
  %3 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %3 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %2, i64 %idx.ext
  %4 = load ptr, ptr %sa, align 8
  %5 = load ptr, ptr %argv.addr, align 8
  %6 = load i32, ptr %i, align 4
  %idxprom = sext i32 %6 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %5, i64 %idxprom
  %7 = load ptr, ptr %arrayidx, align 8
  %8 = load ptr, ptr %argv.addr, align 8
  %9 = load i32, ptr %i, align 4
  %idxprom1 = sext i32 %9 to i64
  %arrayidx2 = getelementptr inbounds ptr, ptr %8, i64 %idxprom1
  %10 = load ptr, ptr %arrayidx2, align 8
  %11 = load ptr, ptr %argv.addr, align 8
  %12 = load i32, ptr %i, align 4
  %idxprom3 = sext i32 %12 to i64
  %arrayidx4 = getelementptr inbounds ptr, ptr %11, i64 %idxprom3
  %13 = load ptr, ptr %arrayidx4, align 8
  %call5 = call i32 @__RV_sstrlen(ptr noundef %13)
  %idx.ext6 = sext i32 %call5 to i64
  %add.ptr7 = getelementptr inbounds i8, ptr %10, i64 %idx.ext6
  %add.ptr8 = getelementptr inbounds i8, ptr %add.ptr7, i64 1
  %call9 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr, ptr noundef %4, ptr noundef %7, ptr noundef %add.ptr8)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %14 = load i32, ptr %i, align 4
  %inc = add nsw i32 %14, 1
  store i32 %inc, ptr %i, align 4
  br label %for.cond, !llvm.loop !25

for.end:                                          ; preds = %for.cond
  %15 = load ptr, ptr %argv_pmd.addr, align 8
  %16 = load ptr, ptr %sa, align 8
  %17 = load ptr, ptr %argv.addr, align 8
  %18 = load ptr, ptr %argv.addr, align 8
  %19 = load i32, ptr %argc.addr, align 4
  %idx.ext10 = sext i32 %19 to i64
  %add.ptr11 = getelementptr inbounds ptr, ptr %18, i64 %idx.ext10
  %call12 = call ptr @__RV_pmd_set(ptr noundef %15, ptr noundef %16, i32 noundef 0, ptr noundef %17, ptr noundef %add.ptr11)
  ret ptr %call12
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_tbl_remove_argv(i32 noundef %argc, ptr noundef %argv_addr, ptr noundef %argv) #0 {
entry:
  %argc.addr = alloca i32, align 4
  %argv_addr.addr = alloca ptr, align 8
  %argv.addr = alloca ptr, align 8
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv_addr, ptr %argv_addr.addr, align 8
  store ptr %argv, ptr %argv.addr, align 8
  %0 = load ptr, ptr %argv.addr, align 8
  %1 = load i32, ptr %argc.addr, align 4
  %conv = sext i32 %1 to i64
  call void @__RV_pmd_tbl_remove_pa(ptr noundef %0, i64 noundef %conv)
  %2 = load ptr, ptr %argv_addr.addr, align 8
  call void @__RV_pmd_tbl_remove(ptr noundef %2)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_var_remove_argv(i32 noundef %argc, ptr noundef %argv_pmd, ptr noundef %argv) #0 {
entry:
  %argc.addr = alloca i32, align 4
  %argv_pmd.addr = alloca ptr, align 8
  %argv.addr = alloca ptr, align 8
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv_pmd, ptr %argv_pmd.addr, align 8
  store ptr %argv, ptr %argv.addr, align 8
  %0 = load ptr, ptr %argv.addr, align 8
  %1 = load i32, ptr %argc.addr, align 4
  %conv = sext i32 %1 to i64
  call void @__RV_pmd_tbl_remove_pa(ptr noundef %0, i64 noundef %conv)
  %2 = load ptr, ptr %argv_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %2)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_tbl_update_envp(ptr noundef %envp_addr, ptr noundef %envp) #0 {
entry:
  %envp_addr.addr = alloca ptr, align 8
  %envp.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  %sa = alloca ptr, align 8
  store ptr %envp_addr, ptr %envp_addr.addr, align 8
  store ptr %envp, ptr %envp.addr, align 8
  store i32 0, ptr %i, align 4
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 0)
  store ptr %call, ptr %sa, align 8
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %0 = load ptr, ptr %envp.addr, align 8
  %1 = load i32, ptr %i, align 4
  %idxprom = sext i32 %1 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %0, i64 %idxprom
  %2 = load ptr, ptr %arrayidx, align 8
  %cmp = icmp ne ptr %2, null
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %3 = load ptr, ptr %envp.addr, align 8
  %4 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %4 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %3, i64 %idx.ext
  %5 = load ptr, ptr %sa, align 8
  %6 = load ptr, ptr %envp.addr, align 8
  %7 = load i32, ptr %i, align 4
  %idxprom1 = sext i32 %7 to i64
  %arrayidx2 = getelementptr inbounds ptr, ptr %6, i64 %idxprom1
  %8 = load ptr, ptr %arrayidx2, align 8
  %9 = load ptr, ptr %envp.addr, align 8
  %10 = load i32, ptr %i, align 4
  %idxprom3 = sext i32 %10 to i64
  %arrayidx4 = getelementptr inbounds ptr, ptr %9, i64 %idxprom3
  %11 = load ptr, ptr %arrayidx4, align 8
  %12 = load ptr, ptr %envp.addr, align 8
  %13 = load i32, ptr %i, align 4
  %idxprom5 = sext i32 %13 to i64
  %arrayidx6 = getelementptr inbounds ptr, ptr %12, i64 %idxprom5
  %14 = load ptr, ptr %arrayidx6, align 8
  %call7 = call i32 @__RV_sstrlen(ptr noundef %14)
  %idx.ext8 = sext i32 %call7 to i64
  %add.ptr9 = getelementptr inbounds i8, ptr %11, i64 %idx.ext8
  %add.ptr10 = getelementptr inbounds i8, ptr %add.ptr9, i64 1
  %call11 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr, ptr noundef %5, ptr noundef %8, ptr noundef %add.ptr10)
  %15 = load i32, ptr %i, align 4
  %inc = add nsw i32 %15, 1
  store i32 %inc, ptr %i, align 4
  br label %while.cond, !llvm.loop !26

while.end:                                        ; preds = %while.cond
  %16 = load ptr, ptr %envp_addr.addr, align 8
  %17 = load ptr, ptr %sa, align 8
  %18 = load ptr, ptr %envp.addr, align 8
  %19 = load ptr, ptr %envp.addr, align 8
  %20 = load i32, ptr %i, align 4
  %idx.ext12 = sext i32 %20 to i64
  %add.ptr13 = getelementptr inbounds ptr, ptr %19, i64 %idx.ext12
  %add.ptr14 = getelementptr inbounds ptr, ptr %add.ptr13, i64 1
  %call15 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %16, ptr noundef %17, ptr noundef %18, ptr noundef %add.ptr14)
  ret ptr %call15
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_pmd_var_update_envp(ptr noundef %envp_pmd, ptr noundef %envp) #0 {
entry:
  %envp_pmd.addr = alloca ptr, align 8
  %envp.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  %sa = alloca ptr, align 8
  store ptr %envp_pmd, ptr %envp_pmd.addr, align 8
  store ptr %envp, ptr %envp.addr, align 8
  store i32 0, ptr %i, align 4
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 0)
  store ptr %call, ptr %sa, align 8
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %0 = load ptr, ptr %envp.addr, align 8
  %1 = load i32, ptr %i, align 4
  %idxprom = sext i32 %1 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %0, i64 %idxprom
  %2 = load ptr, ptr %arrayidx, align 8
  %cmp = icmp ne ptr %2, null
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %3 = load ptr, ptr %envp.addr, align 8
  %4 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %4 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %3, i64 %idx.ext
  %5 = load ptr, ptr %sa, align 8
  %6 = load ptr, ptr %envp.addr, align 8
  %7 = load i32, ptr %i, align 4
  %idxprom1 = sext i32 %7 to i64
  %arrayidx2 = getelementptr inbounds ptr, ptr %6, i64 %idxprom1
  %8 = load ptr, ptr %arrayidx2, align 8
  %9 = load ptr, ptr %envp.addr, align 8
  %10 = load i32, ptr %i, align 4
  %idxprom3 = sext i32 %10 to i64
  %arrayidx4 = getelementptr inbounds ptr, ptr %9, i64 %idxprom3
  %11 = load ptr, ptr %arrayidx4, align 8
  %12 = load ptr, ptr %envp.addr, align 8
  %13 = load i32, ptr %i, align 4
  %idxprom5 = sext i32 %13 to i64
  %arrayidx6 = getelementptr inbounds ptr, ptr %12, i64 %idxprom5
  %14 = load ptr, ptr %arrayidx6, align 8
  %call7 = call i32 @__RV_sstrlen(ptr noundef %14)
  %idx.ext8 = sext i32 %call7 to i64
  %add.ptr9 = getelementptr inbounds i8, ptr %11, i64 %idx.ext8
  %add.ptr10 = getelementptr inbounds i8, ptr %add.ptr9, i64 1
  %call11 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr, ptr noundef %5, ptr noundef %8, ptr noundef %add.ptr10)
  %15 = load i32, ptr %i, align 4
  %inc = add nsw i32 %15, 1
  store i32 %inc, ptr %i, align 4
  br label %while.cond, !llvm.loop !27

while.end:                                        ; preds = %while.cond
  %16 = load ptr, ptr %envp_pmd.addr, align 8
  %17 = load ptr, ptr %sa, align 8
  %18 = load ptr, ptr %envp.addr, align 8
  %19 = load ptr, ptr %envp.addr, align 8
  %20 = load i32, ptr %i, align 4
  %idx.ext12 = sext i32 %20 to i64
  %add.ptr13 = getelementptr inbounds ptr, ptr %19, i64 %idx.ext12
  %add.ptr14 = getelementptr inbounds ptr, ptr %add.ptr13, i64 1
  %call15 = call ptr @__RV_pmd_set(ptr noundef %16, ptr noundef %17, i32 noundef 0, ptr noundef %18, ptr noundef %add.ptr14)
  ret ptr %call15
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_tbl_remove_envp(ptr noundef %envp_addr, ptr noundef %envp) #0 {
entry:
  %envp_addr.addr = alloca ptr, align 8
  %envp.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  store ptr %envp_addr, ptr %envp_addr.addr, align 8
  store ptr %envp, ptr %envp.addr, align 8
  store i32 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %0 = load ptr, ptr %envp.addr, align 8
  %1 = load i32, ptr %i, align 4
  %idxprom = sext i32 %1 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %0, i64 %idxprom
  %2 = load ptr, ptr %arrayidx, align 8
  %cmp = icmp ne ptr %2, null
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %3 = load ptr, ptr %envp.addr, align 8
  %4 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %4 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %3, i64 %idx.ext
  call void @__RV_pmd_tbl_remove(ptr noundef %add.ptr)
  %5 = load i32, ptr %i, align 4
  %inc = add nsw i32 %5, 1
  store i32 %inc, ptr %i, align 4
  br label %while.cond, !llvm.loop !28

while.end:                                        ; preds = %while.cond
  %6 = load ptr, ptr %envp_addr.addr, align 8
  call void @__RV_pmd_tbl_remove(ptr noundef %6)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_pmd_var_remove_envp(ptr noundef %envp_pmd, ptr noundef %envp) #0 {
entry:
  %envp_pmd.addr = alloca ptr, align 8
  %envp.addr = alloca ptr, align 8
  %i = alloca i32, align 4
  store ptr %envp_pmd, ptr %envp_pmd.addr, align 8
  store ptr %envp, ptr %envp.addr, align 8
  store i32 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %0 = load ptr, ptr %envp.addr, align 8
  %1 = load i32, ptr %i, align 4
  %idxprom = sext i32 %1 to i64
  %arrayidx = getelementptr inbounds ptr, ptr %0, i64 %idxprom
  %2 = load ptr, ptr %arrayidx, align 8
  %cmp = icmp ne ptr %2, null
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %3 = load ptr, ptr %envp.addr, align 8
  %4 = load i32, ptr %i, align 4
  %idx.ext = sext i32 %4 to i64
  %add.ptr = getelementptr inbounds ptr, ptr %3, i64 %idx.ext
  call void @__RV_pmd_tbl_remove(ptr noundef %add.ptr)
  %5 = load i32, ptr %i, align 4
  %inc = add nsw i32 %5, 1
  store i32 %inc, ptr %i, align 4
  br label %while.cond, !llvm.loop !29

while.end:                                        ; preds = %while.cond
  %6 = load ptr, ptr %envp_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %6)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_tbl_create(ptr noundef %func, i8 noundef zeroext %capacity) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %capacity.addr = alloca i8, align 1
  %tbl = alloca ptr, align 8
  %fmd = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %capacity, ptr %capacity.addr, align 1
  %call = call ptr @__RV_hashtbl_get_hashtbl_fmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %func.addr, align 8
  %2 = load i8, ptr %capacity.addr, align 1
  %call1 = call ptr @__RV_hashtbl_insert_fmd_func(ptr noundef %0, ptr noundef %1, i8 noundef zeroext %2)
  store ptr %call1, ptr %fmd, align 8
  %3 = load ptr, ptr %fmd, align 8
  call void @__RV_fmd_set_null(ptr noundef %3)
  %4 = load ptr, ptr %fmd, align 8
  ret ptr %4
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_tbl_lookup(ptr noundef %func) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %tbl = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  %call = call ptr @__RV_hashtbl_get_hashtbl_fmd()
  store ptr %call, ptr %tbl, align 8
  %0 = load ptr, ptr %tbl, align 8
  %1 = load ptr, ptr %func.addr, align 8
  %call1 = call ptr @__RV_hashtbl_find_fmd(ptr noundef %0, ptr noundef %1)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef %func, i8 noundef zeroext %i) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %i.addr = alloca i8, align 1
  %fmd = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %i, ptr %i.addr, align 1
  %0 = load ptr, ptr %func.addr, align 8
  %call = call ptr @__RV_fmd_tbl_lookup(ptr noundef %0)
  store ptr %call, ptr %fmd, align 8
  %1 = load ptr, ptr %fmd, align 8
  %2 = load i8, ptr %i.addr, align 1
  %call1 = call ptr @__RV_fmd_get_fmd_pmd(ptr noundef %1, i8 noundef zeroext %2)
  ret ptr %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_tbl_print(ptr noundef %func, i8 noundef zeroext %i, ptr noundef %func_name) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %i.addr = alloca i8, align 1
  %func_name.addr = alloca ptr, align 8
  %fpmd = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %i, ptr %i.addr, align 1
  store ptr %func_name, ptr %func_name.addr, align 8
  %0 = load ptr, ptr %func.addr, align 8
  %1 = load i8, ptr %i.addr, align 1
  %call = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef %0, i8 noundef zeroext %1)
  store ptr %call, ptr %fpmd, align 8
  %2 = load ptr, ptr %fpmd, align 8
  %tobool = icmp ne ptr %2, null
  br i1 %tobool, label %if.else, label %if.then

if.then:                                          ; preds = %entry
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i8, ptr %i.addr, align 1
  %conv = zext i8 %4 to i32
  %call1 = call i32 (ptr, ...) @printf(ptr noundef @.str.13, ptr noundef %3, i32 noundef %conv)
  br label %if.end11

if.else:                                          ; preds = %entry
  %5 = load ptr, ptr %func_name.addr, align 8
  %6 = load i8, ptr %i.addr, align 1
  %conv2 = zext i8 %6 to i32
  %7 = load ptr, ptr %fpmd, align 8
  %base = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %7, i32 0, i32 0
  %8 = load ptr, ptr %base, align 8
  %9 = load ptr, ptr %fpmd, align 8
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i32 0, i32 1
  %10 = load ptr, ptr %bound, align 8
  %call3 = call i32 (ptr, ...) @printf(ptr noundef @.str.14, ptr noundef %5, i32 noundef %conv2, ptr noundef %8, ptr noundef %10)
  %11 = load ptr, ptr %fpmd, align 8
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %11, i32 0, i32 2
  %12 = load ptr, ptr %snda, align 8
  %tobool4 = icmp ne ptr %12, null
  br i1 %tobool4, label %if.else7, label %if.then5

if.then5:                                         ; preds = %if.else
  %call6 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  br label %if.end

if.else7:                                         ; preds = %if.else
  %13 = load ptr, ptr %fpmd, align 8
  %snda8 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %13, i32 0, i32 2
  %14 = load ptr, ptr %snda8, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %14, i32 0, i32 0
  %15 = load i32, ptr %stat, align 8
  %16 = load ptr, ptr %fpmd, align 8
  %snda9 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %16, i32 0, i32 2
  %17 = load ptr, ptr %snda9, align 8
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i32 0, i32 1
  %18 = load i64, ptr %count, align 8
  %call10 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %15, i64 noundef %18)
  br label %if.end

if.end:                                           ; preds = %if.else7, %if.then5
  br label %if.end11

if.end11:                                         ; preds = %if.end, %if.then
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_fmd_tbl_update_pmd(ptr noundef %func, i8 noundef zeroext %i, ptr noundef %pmd) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %i.addr = alloca i8, align 1
  %pmd.addr = alloca ptr, align 8
  %fmd = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  store i8 %i, ptr %i.addr, align 1
  store ptr %pmd, ptr %pmd.addr, align 8
  %0 = load ptr, ptr %func.addr, align 8
  %call = call ptr @__RV_fmd_tbl_lookup(ptr noundef %0)
  store ptr %call, ptr %fmd, align 8
  %1 = load ptr, ptr %fmd, align 8
  %2 = load i8, ptr %i.addr, align 1
  %3 = load ptr, ptr %pmd.addr, align 8
  call void @__RV_fmd_cp_pmd(ptr noundef %1, i8 noundef zeroext %2, ptr noundef %3)
  %4 = load ptr, ptr %fmd, align 8
  ret ptr %4
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_fmd_tbl_remove(ptr noundef %func) #0 {
entry:
  %func.addr = alloca ptr, align 8
  %fmd = alloca ptr, align 8
  store ptr %func, ptr %func.addr, align 8
  %0 = load ptr, ptr %func.addr, align 8
  %call = call ptr @__RV_fmd_tbl_lookup(ptr noundef %0)
  store ptr %call, ptr %fmd, align 8
  %1 = load ptr, ptr %fmd, align 8
  call void @__RV_fmd_set_null(ptr noundef %1)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_check_dpv(ptr noundef %pmd, ptr noundef %ptr, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  %stat = alloca i32, align 4
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %call = call i32 @__RV_pmd_get_stat(ptr noundef %0)
  store i32 %call, ptr %stat, align 4
  %1 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %2 = load ptr, ptr @stderr, align 8
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load ptr, ptr %file_name.addr, align 8
  %6 = load i32, ptr %line.addr, align 4
  %7 = load i32, ptr %column.addr, align 4
  %8 = load ptr, ptr %ptr_name.addr, align 8
  %call1 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %2, ptr noundef @.str.15, ptr noundef %3, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8)
  %9 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %9, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  %10 = load ptr, ptr %ptr.addr, align 8
  store ptr %10, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %11 = load ptr, ptr %pmd.addr, align 8
  %cmp2 = icmp eq ptr %11, null
  br i1 %cmp2, label %if.then5, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %12 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 3
  %13 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %13 to i32
  %cmp3 = icmp eq i32 %conv, 0
  br i1 %cmp3, label %if.then5, label %if.end8

if.then5:                                         ; preds = %lor.lhs.false, %if.end
  %14 = load ptr, ptr @stderr, align 8
  %15 = load ptr, ptr %file_name.addr, align 8
  %16 = load ptr, ptr %func_name.addr, align 8
  %17 = load ptr, ptr %file_name.addr, align 8
  %18 = load i32, ptr %line.addr, align 4
  %19 = load i32, ptr %column.addr, align 4
  %20 = load ptr, ptr %ptr_name.addr, align 8
  %21 = load ptr, ptr %ptr.addr, align 8
  %22 = load i64, ptr %size.addr, align 8
  %call6 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef @.str.16, ptr noundef %15, ptr noundef %16, ptr noundef %17, i32 noundef %18, i32 noundef %19, ptr noundef %20, ptr noundef %21, i64 noundef %22)
  %23 = load i64, ptr @__RV_error_count, align 8
  %inc7 = add i64 %23, 1
  store i64 %inc7, ptr @__RV_error_count, align 8
  %24 = load ptr, ptr %ptr.addr, align 8
  store ptr %24, ptr %retval, align 8
  br label %return

if.end8:                                          ; preds = %lor.lhs.false
  %25 = load i32, ptr %stat, align 4
  %cmp9 = icmp eq i32 %25, 0
  br i1 %cmp9, label %if.then11, label %if.end14

if.then11:                                        ; preds = %if.end8
  %26 = load ptr, ptr @stderr, align 8
  %27 = load ptr, ptr %file_name.addr, align 8
  %28 = load ptr, ptr %func_name.addr, align 8
  %29 = load ptr, ptr %file_name.addr, align 8
  %30 = load i32, ptr %line.addr, align 4
  %31 = load i32, ptr %column.addr, align 4
  %32 = load ptr, ptr %ptr_name.addr, align 8
  %33 = load ptr, ptr %ptr.addr, align 8
  %34 = load i64, ptr %size.addr, align 8
  %35 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %35, i32 0, i32 0
  %36 = load ptr, ptr %base, align 8
  %37 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %37, i32 0, i32 1
  %38 = load ptr, ptr %bound, align 8
  %call12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef @.str.17, ptr noundef %27, ptr noundef %28, ptr noundef %29, i32 noundef %30, i32 noundef %31, ptr noundef %32, ptr noundef %33, i64 noundef %34, ptr noundef %36, ptr noundef %38)
  %39 = load i64, ptr @__RV_error_count, align 8
  %inc13 = add i64 %39, 1
  store i64 %inc13, ptr @__RV_error_count, align 8
  %40 = load ptr, ptr %ptr.addr, align 8
  store ptr %40, ptr %retval, align 8
  br label %return

if.end14:                                         ; preds = %if.end8
  %41 = load i32, ptr %stat, align 4
  %cmp15 = icmp eq i32 %41, 1
  br i1 %cmp15, label %if.then17, label %if.end21

if.then17:                                        ; preds = %if.end14
  %42 = load ptr, ptr @stderr, align 8
  %43 = load ptr, ptr %file_name.addr, align 8
  %44 = load ptr, ptr %func_name.addr, align 8
  %45 = load ptr, ptr %file_name.addr, align 8
  %46 = load i32, ptr %line.addr, align 4
  %47 = load i32, ptr %column.addr, align 4
  %48 = load ptr, ptr %ptr_name.addr, align 8
  %49 = load ptr, ptr %ptr.addr, align 8
  %50 = load i64, ptr %size.addr, align 8
  %51 = load ptr, ptr %pmd.addr, align 8
  %base18 = getelementptr inbounds %struct.__RV_pmd, ptr %51, i32 0, i32 0
  %52 = load ptr, ptr %base18, align 8
  %call19 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %42, ptr noundef @.str.18, ptr noundef %43, ptr noundef %44, ptr noundef %45, i32 noundef %46, i32 noundef %47, ptr noundef %48, ptr noundef %49, i64 noundef %50, ptr noundef %52)
  %53 = load i64, ptr @__RV_error_count, align 8
  %inc20 = add i64 %53, 1
  store i64 %inc20, ptr @__RV_error_count, align 8
  %54 = load ptr, ptr %ptr.addr, align 8
  store ptr %54, ptr %retval, align 8
  br label %return

if.end21:                                         ; preds = %if.end14
  %55 = load ptr, ptr %ptr.addr, align 8
  %56 = load ptr, ptr %pmd.addr, align 8
  %base22 = getelementptr inbounds %struct.__RV_pmd, ptr %56, i32 0, i32 0
  %57 = load ptr, ptr %base22, align 8
  %cmp23 = icmp ult ptr %55, %57
  br i1 %cmp23, label %if.then33, label %lor.lhs.false25

lor.lhs.false25:                                  ; preds = %if.end21
  %58 = load ptr, ptr %ptr.addr, align 8
  %59 = load i64, ptr %size.addr, align 8
  %add.ptr = getelementptr inbounds i8, ptr %58, i64 %59
  %60 = load ptr, ptr %pmd.addr, align 8
  %bound26 = getelementptr inbounds %struct.__RV_pmd, ptr %60, i32 0, i32 1
  %61 = load ptr, ptr %bound26, align 8
  %cmp27 = icmp ugt ptr %add.ptr, %61
  br i1 %cmp27, label %if.then33, label %lor.lhs.false29

lor.lhs.false29:                                  ; preds = %lor.lhs.false25
  %62 = load ptr, ptr %ptr.addr, align 8
  %63 = load i64, ptr %size.addr, align 8
  %add.ptr30 = getelementptr inbounds i8, ptr %62, i64 %63
  %64 = load ptr, ptr %ptr.addr, align 8
  %cmp31 = icmp ult ptr %add.ptr30, %64
  br i1 %cmp31, label %if.then33, label %if.end38

if.then33:                                        ; preds = %lor.lhs.false29, %lor.lhs.false25, %if.end21
  %65 = load ptr, ptr @stderr, align 8
  %66 = load ptr, ptr %file_name.addr, align 8
  %67 = load ptr, ptr %func_name.addr, align 8
  %68 = load ptr, ptr %file_name.addr, align 8
  %69 = load i32, ptr %line.addr, align 4
  %70 = load i32, ptr %column.addr, align 4
  %71 = load ptr, ptr %ptr_name.addr, align 8
  %72 = load ptr, ptr %ptr.addr, align 8
  %73 = load i64, ptr %size.addr, align 8
  %74 = load ptr, ptr %pmd.addr, align 8
  %base34 = getelementptr inbounds %struct.__RV_pmd, ptr %74, i32 0, i32 0
  %75 = load ptr, ptr %base34, align 8
  %76 = load ptr, ptr %pmd.addr, align 8
  %bound35 = getelementptr inbounds %struct.__RV_pmd, ptr %76, i32 0, i32 1
  %77 = load ptr, ptr %bound35, align 8
  %call36 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %65, ptr noundef @.str.19, ptr noundef %66, ptr noundef %67, ptr noundef %68, i32 noundef %69, i32 noundef %70, ptr noundef %71, ptr noundef %72, i64 noundef %73, ptr noundef %75, ptr noundef %77)
  %78 = load i64, ptr @__RV_error_count, align 8
  %inc37 = add i64 %78, 1
  store i64 %inc37, ptr @__RV_error_count, align 8
  %79 = load ptr, ptr %ptr.addr, align 8
  store ptr %79, ptr %retval, align 8
  br label %return

if.end38:                                         ; preds = %lor.lhs.false29
  %80 = load ptr, ptr %ptr.addr, align 8
  store ptr %80, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end38, %if.then33, %if.then17, %if.then11, %if.then5, %if.then
  %81 = load ptr, ptr %retval, align 8
  ret ptr %81
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @__RV_check_dpv_ss(ptr noundef %pmd, ptr noundef %ptr, i64 noundef %subscript, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %subscript.addr = alloca i64, align 8
  %size.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %subscript, ptr %subscript.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %1 = load ptr, ptr %ptr.addr, align 8
  %2 = load i64, ptr %subscript.addr, align 8
  %3 = load i64, ptr %size.addr, align 8
  %mul = mul i64 %2, %3
  %add.ptr = getelementptr inbounds i8, ptr %1, i64 %mul
  %4 = load i64, ptr %size.addr, align 8
  %5 = load ptr, ptr %file_name.addr, align 8
  %6 = load ptr, ptr %func_name.addr, align 8
  %7 = load i32, ptr %line.addr, align 4
  %8 = load i32, ptr %column.addr, align 4
  %9 = load ptr, ptr %ptr_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %add.ptr, i64 noundef %4, ptr noundef %5, ptr noundef %6, i32 noundef %7, i32 noundef %8, ptr noundef %9)
  %10 = load i64, ptr %subscript.addr, align 8
  ret i64 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_check_dpfv(ptr noundef %pmd, ptr noundef %ptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %retval = alloca ptr, align 8
  %pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  %stat = alloca i32, align 4
  store ptr %pmd, ptr %pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %pmd.addr, align 8
  %call = call i32 @__RV_pmd_get_stat(ptr noundef %0)
  store i32 %call, ptr %stat, align 4
  %1 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %2 = load ptr, ptr @stderr, align 8
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load ptr, ptr %file_name.addr, align 8
  %6 = load i32, ptr %line.addr, align 4
  %7 = load i32, ptr %column.addr, align 4
  %8 = load ptr, ptr %ptr_name.addr, align 8
  %call1 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %2, ptr noundef @.str.15, ptr noundef %3, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8)
  %9 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %9, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  %10 = load ptr, ptr %ptr.addr, align 8
  store ptr %10, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %11 = load ptr, ptr %pmd.addr, align 8
  %cmp2 = icmp eq ptr %11, null
  br i1 %cmp2, label %if.then5, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %12 = load ptr, ptr %pmd.addr, align 8
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %12, i32 0, i32 3
  %13 = load i8, ptr %pmdflag, align 8
  %conv = zext i8 %13 to i32
  %cmp3 = icmp eq i32 %conv, 0
  br i1 %cmp3, label %if.then5, label %if.end8

if.then5:                                         ; preds = %lor.lhs.false, %if.end
  %14 = load ptr, ptr @stderr, align 8
  %15 = load ptr, ptr %file_name.addr, align 8
  %16 = load ptr, ptr %func_name.addr, align 8
  %17 = load ptr, ptr %file_name.addr, align 8
  %18 = load i32, ptr %line.addr, align 4
  %19 = load i32, ptr %column.addr, align 4
  %20 = load ptr, ptr %ptr_name.addr, align 8
  %21 = load ptr, ptr %ptr.addr, align 8
  %call6 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef @.str.20, ptr noundef %15, ptr noundef %16, ptr noundef %17, i32 noundef %18, i32 noundef %19, ptr noundef %20, ptr noundef %21)
  %22 = load i64, ptr @__RV_error_count, align 8
  %inc7 = add i64 %22, 1
  store i64 %inc7, ptr @__RV_error_count, align 8
  %23 = load ptr, ptr %ptr.addr, align 8
  store ptr %23, ptr %retval, align 8
  br label %return

if.end8:                                          ; preds = %lor.lhs.false
  %24 = load i32, ptr %stat, align 4
  %cmp9 = icmp eq i32 %24, 0
  br i1 %cmp9, label %if.then11, label %if.end14

if.then11:                                        ; preds = %if.end8
  %25 = load ptr, ptr @stderr, align 8
  %26 = load ptr, ptr %file_name.addr, align 8
  %27 = load ptr, ptr %func_name.addr, align 8
  %28 = load ptr, ptr %file_name.addr, align 8
  %29 = load i32, ptr %line.addr, align 4
  %30 = load i32, ptr %column.addr, align 4
  %31 = load ptr, ptr %ptr_name.addr, align 8
  %32 = load ptr, ptr %ptr.addr, align 8
  %33 = load ptr, ptr %pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %33, i32 0, i32 0
  %34 = load ptr, ptr %base, align 8
  %35 = load ptr, ptr %pmd.addr, align 8
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %35, i32 0, i32 1
  %36 = load ptr, ptr %bound, align 8
  %call12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %25, ptr noundef @.str.21, ptr noundef %26, ptr noundef %27, ptr noundef %28, i32 noundef %29, i32 noundef %30, ptr noundef %31, ptr noundef %32, ptr noundef %34, ptr noundef %36)
  %37 = load i64, ptr @__RV_error_count, align 8
  %inc13 = add i64 %37, 1
  store i64 %inc13, ptr @__RV_error_count, align 8
  %38 = load ptr, ptr %ptr.addr, align 8
  store ptr %38, ptr %retval, align 8
  br label %return

if.end14:                                         ; preds = %if.end8
  %39 = load i32, ptr %stat, align 4
  %cmp15 = icmp ne i32 %39, 1
  br i1 %cmp15, label %land.lhs.true, label %if.end24

land.lhs.true:                                    ; preds = %if.end14
  %40 = load i32, ptr %stat, align 4
  %cmp17 = icmp ne i32 %40, 6
  br i1 %cmp17, label %if.then19, label %if.end24

if.then19:                                        ; preds = %land.lhs.true
  %41 = load ptr, ptr @stderr, align 8
  %42 = load ptr, ptr %file_name.addr, align 8
  %43 = load ptr, ptr %func_name.addr, align 8
  %44 = load ptr, ptr %file_name.addr, align 8
  %45 = load i32, ptr %line.addr, align 4
  %46 = load i32, ptr %column.addr, align 4
  %47 = load ptr, ptr %ptr_name.addr, align 8
  %48 = load ptr, ptr %ptr.addr, align 8
  %49 = load ptr, ptr %pmd.addr, align 8
  %base20 = getelementptr inbounds %struct.__RV_pmd, ptr %49, i32 0, i32 0
  %50 = load ptr, ptr %base20, align 8
  %51 = load ptr, ptr %pmd.addr, align 8
  %bound21 = getelementptr inbounds %struct.__RV_pmd, ptr %51, i32 0, i32 1
  %52 = load ptr, ptr %bound21, align 8
  %call22 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.22, ptr noundef %42, ptr noundef %43, ptr noundef %44, i32 noundef %45, i32 noundef %46, ptr noundef %47, ptr noundef %48, ptr noundef %50, ptr noundef %52)
  %53 = load i64, ptr @__RV_error_count, align 8
  %inc23 = add i64 %53, 1
  store i64 %inc23, ptr @__RV_error_count, align 8
  %54 = load ptr, ptr %ptr.addr, align 8
  store ptr %54, ptr %retval, align 8
  br label %return

if.end24:                                         ; preds = %land.lhs.true, %if.end14
  %55 = load ptr, ptr %ptr.addr, align 8
  %56 = load ptr, ptr %pmd.addr, align 8
  %base25 = getelementptr inbounds %struct.__RV_pmd, ptr %56, i32 0, i32 0
  %57 = load ptr, ptr %base25, align 8
  %cmp26 = icmp ne ptr %55, %57
  br i1 %cmp26, label %if.then28, label %if.end32

if.then28:                                        ; preds = %if.end24
  %58 = load ptr, ptr @stderr, align 8
  %59 = load ptr, ptr %file_name.addr, align 8
  %60 = load ptr, ptr %func_name.addr, align 8
  %61 = load ptr, ptr %file_name.addr, align 8
  %62 = load i32, ptr %line.addr, align 4
  %63 = load i32, ptr %column.addr, align 4
  %64 = load ptr, ptr %ptr_name.addr, align 8
  %65 = load ptr, ptr %ptr.addr, align 8
  %66 = load ptr, ptr %pmd.addr, align 8
  %base29 = getelementptr inbounds %struct.__RV_pmd, ptr %66, i32 0, i32 0
  %67 = load ptr, ptr %base29, align 8
  %call30 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %58, ptr noundef @.str.23, ptr noundef %59, ptr noundef %60, ptr noundef %61, i32 noundef %62, i32 noundef %63, ptr noundef %64, ptr noundef %65, ptr noundef %67)
  %68 = load i64, ptr @__RV_error_count, align 8
  %inc31 = add i64 %68, 1
  store i64 %inc31, ptr @__RV_error_count, align 8
  %69 = load ptr, ptr %ptr.addr, align 8
  store ptr %69, ptr %retval, align 8
  br label %return

if.end32:                                         ; preds = %if.end24
  %70 = load ptr, ptr %ptr.addr, align 8
  store ptr %70, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end32, %if.then28, %if.then19, %if.then11, %if.then5, %if.then
  %71 = load ptr, ptr %retval, align 8
  ret ptr %71
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_check_dpc(ptr noundef %base, ptr noundef %bound, ptr noundef %ptr, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %retval = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr @stderr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load i32, ptr %line.addr, align 4
  %6 = load i32, ptr %column.addr, align 4
  %7 = load ptr, ptr %ptr_name.addr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef @.str.15, ptr noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %8, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  %9 = load ptr, ptr %ptr.addr, align 8
  store ptr %9, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %10 = load ptr, ptr %ptr.addr, align 8
  %11 = load ptr, ptr %base.addr, align 8
  %cmp1 = icmp ult ptr %10, %11
  br i1 %cmp1, label %if.then6, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %12 = load ptr, ptr %ptr.addr, align 8
  %13 = load i64, ptr %size.addr, align 8
  %add.ptr = getelementptr inbounds i8, ptr %12, i64 %13
  %14 = load ptr, ptr %bound.addr, align 8
  %cmp2 = icmp ugt ptr %add.ptr, %14
  br i1 %cmp2, label %if.then6, label %lor.lhs.false3

lor.lhs.false3:                                   ; preds = %lor.lhs.false
  %15 = load ptr, ptr %ptr.addr, align 8
  %16 = load i64, ptr %size.addr, align 8
  %add.ptr4 = getelementptr inbounds i8, ptr %15, i64 %16
  %17 = load ptr, ptr %ptr.addr, align 8
  %cmp5 = icmp ult ptr %add.ptr4, %17
  br i1 %cmp5, label %if.then6, label %if.end9

if.then6:                                         ; preds = %lor.lhs.false3, %lor.lhs.false, %if.end
  %18 = load ptr, ptr @stderr, align 8
  %19 = load ptr, ptr %file_name.addr, align 8
  %20 = load ptr, ptr %func_name.addr, align 8
  %21 = load ptr, ptr %file_name.addr, align 8
  %22 = load i32, ptr %line.addr, align 4
  %23 = load i32, ptr %column.addr, align 4
  %24 = load ptr, ptr %ptr_name.addr, align 8
  %25 = load ptr, ptr %ptr.addr, align 8
  %26 = load i64, ptr %size.addr, align 8
  %27 = load ptr, ptr %base.addr, align 8
  %28 = load ptr, ptr %bound.addr, align 8
  %call7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.19, ptr noundef %19, ptr noundef %20, ptr noundef %21, i32 noundef %22, i32 noundef %23, ptr noundef %24, ptr noundef %25, i64 noundef %26, ptr noundef %27, ptr noundef %28)
  %29 = load i64, ptr @__RV_error_count, align 8
  %inc8 = add i64 %29, 1
  store i64 %inc8, ptr @__RV_error_count, align 8
  %30 = load ptr, ptr %ptr.addr, align 8
  store ptr %30, ptr %retval, align 8
  br label %return

if.end9:                                          ; preds = %lor.lhs.false3
  %31 = load ptr, ptr %ptr.addr, align 8
  store ptr %31, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end9, %if.then6, %if.then
  %32 = load ptr, ptr %retval, align 8
  ret ptr %32
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @__RV_check_dpc_ss(ptr noundef %base, ptr noundef %bound, ptr noundef %ptr, i64 noundef %subscript, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %subscript.addr = alloca i64, align 8
  %size.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %subscript, ptr %subscript.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %base.addr, align 8
  %1 = load ptr, ptr %bound.addr, align 8
  %2 = load ptr, ptr %ptr.addr, align 8
  %3 = load i64, ptr %subscript.addr, align 8
  %4 = load i64, ptr %size.addr, align 8
  %mul = mul i64 %3, %4
  %add.ptr = getelementptr inbounds i8, ptr %2, i64 %mul
  %5 = load i64, ptr %size.addr, align 8
  %6 = load ptr, ptr %file_name.addr, align 8
  %7 = load ptr, ptr %func_name.addr, align 8
  %8 = load i32, ptr %line.addr, align 4
  %9 = load i32, ptr %column.addr, align 4
  %10 = load ptr, ptr %ptr_name.addr, align 8
  %call = call ptr @__RV_check_dpc(ptr noundef %0, ptr noundef %1, ptr noundef %add.ptr, i64 noundef %5, ptr noundef %6, ptr noundef %7, i32 noundef %8, i32 noundef %9, ptr noundef %10)
  %11 = load i64, ptr %subscript.addr, align 8
  ret i64 %11
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @__RV_check_dpfc(ptr noundef %base, ptr noundef %bound, ptr noundef %ptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #0 {
entry:
  %retval = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %bound.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %line.addr = alloca i32, align 4
  %column.addr = alloca i32, align 4
  %ptr_name.addr = alloca ptr, align 8
  store ptr %base, ptr %base.addr, align 8
  store ptr %bound, ptr %bound.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %line, ptr %line.addr, align 4
  store i32 %column, ptr %column.addr, align 4
  store ptr %ptr_name, ptr %ptr_name.addr, align 8
  %0 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr @stderr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load i32, ptr %line.addr, align 4
  %6 = load i32, ptr %column.addr, align 4
  %7 = load ptr, ptr %ptr_name.addr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef @.str.15, ptr noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %8, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  %9 = load ptr, ptr %ptr.addr, align 8
  store ptr %9, ptr %retval, align 8
  br label %return

if.end:                                           ; preds = %entry
  %10 = load ptr, ptr %ptr.addr, align 8
  %11 = load ptr, ptr %base.addr, align 8
  %cmp1 = icmp ne ptr %10, %11
  br i1 %cmp1, label %if.then2, label %if.end5

if.then2:                                         ; preds = %if.end
  %12 = load ptr, ptr @stderr, align 8
  %13 = load ptr, ptr %file_name.addr, align 8
  %14 = load ptr, ptr %func_name.addr, align 8
  %15 = load ptr, ptr %file_name.addr, align 8
  %16 = load i32, ptr %line.addr, align 4
  %17 = load i32, ptr %column.addr, align 4
  %18 = load ptr, ptr %ptr_name.addr, align 8
  %19 = load ptr, ptr %ptr.addr, align 8
  %20 = load ptr, ptr %base.addr, align 8
  %call3 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef @.str.23, ptr noundef %13, ptr noundef %14, ptr noundef %15, i32 noundef %16, i32 noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20)
  %21 = load i64, ptr @__RV_error_count, align 8
  %inc4 = add i64 %21, 1
  store i64 %inc4, ptr @__RV_error_count, align 8
  %22 = load ptr, ptr %ptr.addr, align 8
  store ptr %22, ptr %retval, align 8
  br label %return

if.end5:                                          ; preds = %if.end
  %23 = load ptr, ptr %ptr.addr, align 8
  store ptr %23, ptr %retval, align 8
  br label %return

return:                                           ; preds = %if.end5, %if.then2, %if.then
  %24 = load ptr, ptr %retval, align 8
  ret ptr %24
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV__IO_getc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @getc(ptr noundef %8)
  ret i32 %call1
}

declare i32 @getc(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV__IO_putc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %ch.addr = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store i32 %ch, ptr %ch.addr, align 4
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load i32, ptr %ch.addr, align 4
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @putc(i32 noundef %8, ptr noundef %9)
  ret i32 %call1
}

declare i32 @putc(i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_clearerr(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  call void @clearerr(ptr noundef %8) #12
  ret void
}

; Function Attrs: nounwind
declare void @clearerr(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fclose(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_set_stat(ptr noundef %7, i32 noundef 0)
  %8 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @fclose(ptr noundef %9)
  ret i32 %call1
}

declare i32 @fclose(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_fdopen(ptr noundef %ret_pmd, ptr noundef %mode_pmd, i32 noundef %fd, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %mode_pmd.addr = alloca ptr, align 8
  %fd.addr = alloca i32, align 4
  %mode.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %m_line.addr = alloca i32, align 4
  %m_col.addr = alloca i32, align 4
  %m_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %mode_pmd, ptr %mode_pmd.addr, align 8
  store i32 %fd, ptr %fd.addr, align 4
  store ptr %mode, ptr %mode.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %m_line, ptr %m_line.addr, align 4
  store i32 %m_col, ptr %m_col.addr, align 4
  store ptr %m_name, ptr %m_name.addr, align 8
  %0 = load ptr, ptr %mode_pmd.addr, align 8
  %1 = load ptr, ptr %mode.addr, align 8
  %2 = load ptr, ptr %mode.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %m_line.addr, align 4
  %6 = load i32, ptr %m_col.addr, align 4
  %7 = load ptr, ptr %m_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load i32, ptr %fd.addr, align 4
  %9 = load ptr, ptr %mode.addr, align 8
  %call2 = call noalias ptr @fdopen(i32 noundef %8, ptr noundef %9) #12
  store ptr %call2, ptr %ret, align 8
  %10 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %10, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %11 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %11)
  br label %if.end

if.else:                                          ; preds = %entry
  %12 = load ptr, ptr %ret_pmd.addr, align 8
  %13 = load ptr, ptr %ret, align 8
  %14 = load ptr, ptr %ret, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %14, i64 1
  %call4 = call ptr @__RV_pmd_set(ptr noundef %12, ptr noundef null, i32 noundef 4, ptr noundef %13, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %15 = load ptr, ptr %mode_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %ret, align 8
  ret ptr %16
}

; Function Attrs: nounwind
declare noalias ptr @fdopen(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_feof(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @feof(ptr noundef %8) #12
  ret i32 %call1
}

; Function Attrs: nounwind
declare i32 @feof(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_ferror(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @ferror(ptr noundef %8) #12
  ret i32 %call1
}

; Function Attrs: nounwind
declare i32 @ferror(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fflush(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @fflush(ptr noundef %8)
  ret i32 %call1
}

declare i32 @fflush(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fgetc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @fgetc(ptr noundef %8)
  ret i32 %call1
}

declare i32 @fgetc(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fgetpos(ptr noundef %fp_pmd, ptr noundef %pos_pmd, ptr noundef %fp, ptr noundef %pos, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %pos_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %pos.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %pos_pmd, ptr %pos_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %pos, ptr %pos.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %pos_pmd.addr, align 8
  %8 = load ptr, ptr %pos.addr, align 8
  %9 = load ptr, ptr %file_name.addr, align 8
  %10 = load ptr, ptr %func_name.addr, align 8
  %11 = load i32, ptr %p_line.addr, align 4
  %12 = load i32, ptr %p_col.addr, align 4
  %13 = load ptr, ptr %p_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef 16, ptr noundef %9, ptr noundef %10, i32 noundef %11, i32 noundef %12, ptr noundef %13)
  %14 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %14)
  %15 = load ptr, ptr %pos_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %fp.addr, align 8
  %17 = load ptr, ptr %pos.addr, align 8
  %call2 = call i32 @fgetpos(ptr noundef %16, ptr noundef %17)
  ret i32 %call2
}

declare i32 @fgetpos(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_fgets(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %fp_pmd, ptr noundef %str, i32 noundef %n, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %str_pmd.addr = alloca ptr, align 8
  %fp_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %n.addr = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store i32 %n, ptr %n.addr, align 4
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %str.addr, align 8
  %8 = load i32, ptr %n.addr, align 4
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call ptr @fgets(ptr noundef %7, i32 noundef %8, ptr noundef %9)
  store ptr %call1, ptr %ret, align 8
  %10 = load ptr, ptr %str_pmd.addr, align 8
  %11 = load ptr, ptr %str.addr, align 8
  %12 = load ptr, ptr %str.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %12)
  %add = add nsw i32 %call2, 1
  %conv = sext i32 %add to i64
  %13 = load ptr, ptr %file_name.addr, align 8
  %14 = load ptr, ptr %func_name.addr, align 8
  %15 = load i32, ptr %s_line.addr, align 4
  %16 = load i32, ptr %s_col.addr, align 4
  %17 = load ptr, ptr %s_name.addr, align 8
  %call3 = call ptr @__RV_check_dpv(ptr noundef %10, ptr noundef %11, i64 noundef %conv, ptr noundef %13, ptr noundef %14, i32 noundef %15, i32 noundef %16, ptr noundef %17)
  %18 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %18, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %19 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %19)
  br label %if.end

if.else:                                          ; preds = %entry
  %20 = load ptr, ptr %ret_pmd.addr, align 8
  %21 = load ptr, ptr %str_pmd.addr, align 8
  %call5 = call ptr @__RV_pmd_cp_pmd(ptr noundef %20, ptr noundef %21)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %22 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %ret, align 8
  ret ptr %24
}

declare ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fileno(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @fileno(ptr noundef %8) #12
  ret i32 %call1
}

; Function Attrs: nounwind
declare i32 @fileno(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_fopen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %filename_pmd.addr = alloca ptr, align 8
  %mode_pmd.addr = alloca ptr, align 8
  %filename.addr = alloca ptr, align 8
  %mode.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %m_line.addr = alloca i32, align 4
  %m_col.addr = alloca i32, align 4
  %m_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %filename_pmd, ptr %filename_pmd.addr, align 8
  store ptr %mode_pmd, ptr %mode_pmd.addr, align 8
  store ptr %filename, ptr %filename.addr, align 8
  store ptr %mode, ptr %mode.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %m_line, ptr %m_line.addr, align 4
  store i32 %m_col, ptr %m_col.addr, align 4
  store ptr %m_name, ptr %m_name.addr, align 8
  %0 = load ptr, ptr %filename_pmd.addr, align 8
  %1 = load ptr, ptr %filename.addr, align 8
  %2 = load ptr, ptr %filename.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %mode_pmd.addr, align 8
  %9 = load ptr, ptr %mode.addr, align 8
  %10 = load ptr, ptr %mode.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %10)
  %add3 = add nsw i32 %call2, 1
  %conv4 = sext i32 %add3 to i64
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %m_line.addr, align 4
  %14 = load i32, ptr %m_col.addr, align 4
  %15 = load ptr, ptr %m_name.addr, align 8
  %call5 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %conv4, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %filename.addr, align 8
  %17 = load ptr, ptr %mode.addr, align 8
  %call6 = call noalias ptr @fopen(ptr noundef %16, ptr noundef %17)
  store ptr %call6, ptr %ret, align 8
  %18 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %18, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %19 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %19)
  br label %if.end

if.else:                                          ; preds = %entry
  %20 = load ptr, ptr %ret_pmd.addr, align 8
  %21 = load ptr, ptr %ret, align 8
  %22 = load ptr, ptr %ret, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %22, i64 1
  %call8 = call ptr @__RV_pmd_set(ptr noundef %20, ptr noundef null, i32 noundef 4, ptr noundef %21, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %23 = load ptr, ptr %filename_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %mode_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %24)
  %25 = load ptr, ptr %ret, align 8
  ret ptr %25
}

declare noalias ptr @fopen(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fputc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %ch.addr = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store i32 %ch, ptr %ch.addr, align 4
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load i32, ptr %ch.addr, align 4
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @fputc(i32 noundef %8, ptr noundef %9)
  ret i32 %call1
}

declare i32 @fputc(i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fputs(ptr noundef %str_pmd, ptr noundef %fp_pmd, ptr noundef %str, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %fp_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %fp_pmd.addr, align 8
  %9 = load ptr, ptr %fp.addr, align 8
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %f_line.addr, align 4
  %13 = load i32, ptr %f_col.addr, align 4
  %14 = load ptr, ptr %f_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef 216, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %str.addr, align 8
  %18 = load ptr, ptr %fp.addr, align 8
  %call3 = call i32 @fputs(ptr noundef %17, ptr noundef %18)
  ret i32 %call3
}

declare i32 @fputs(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_fread(ptr noundef %ptr_pmd, ptr noundef %fp_pmd, ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %ptr_pmd.addr = alloca ptr, align 8
  %fp_pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %nmemb.addr = alloca i64, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %ptr_pmd, ptr %ptr_pmd.addr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store i64 %nmemb, ptr %nmemb.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %ptr_pmd.addr, align 8
  %1 = load ptr, ptr %ptr.addr, align 8
  %2 = load i64, ptr %size.addr, align 8
  %3 = load i64, ptr %nmemb.addr, align 8
  %mul = mul i64 %2, %3
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load ptr, ptr %func_name.addr, align 8
  %6 = load i32, ptr %p_line.addr, align 4
  %7 = load i32, ptr %p_col.addr, align 4
  %8 = load ptr, ptr %p_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %mul, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8)
  %9 = load ptr, ptr %fp_pmd.addr, align 8
  %10 = load ptr, ptr %fp.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %f_line.addr, align 4
  %14 = load i32, ptr %f_col.addr, align 4
  %15 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %9, ptr noundef %10, i64 noundef 216, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %17)
  %18 = load ptr, ptr %ptr.addr, align 8
  %19 = load i64, ptr %size.addr, align 8
  %20 = load i64, ptr %nmemb.addr, align 8
  %21 = load ptr, ptr %fp.addr, align 8
  %call2 = call i64 @fread(ptr noundef %18, i64 noundef %19, i64 noundef %20, ptr noundef %21)
  ret i64 %call2
}

declare i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_freopen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %fp_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %filename_pmd.addr = alloca ptr, align 8
  %mode_pmd.addr = alloca ptr, align 8
  %fp_pmd.addr = alloca ptr, align 8
  %filename.addr = alloca ptr, align 8
  %mode.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %m_line.addr = alloca i32, align 4
  %m_col.addr = alloca i32, align 4
  %m_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %filename_pmd, ptr %filename_pmd.addr, align 8
  store ptr %mode_pmd, ptr %mode_pmd.addr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %filename, ptr %filename.addr, align 8
  store ptr %mode, ptr %mode.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %m_line, ptr %m_line.addr, align 4
  store i32 %m_col, ptr %m_col.addr, align 4
  store ptr %m_name, ptr %m_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  %0 = load ptr, ptr %filename_pmd.addr, align 8
  %1 = load ptr, ptr %filename.addr, align 8
  %2 = load ptr, ptr %filename.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %mode_pmd.addr, align 8
  %9 = load ptr, ptr %mode.addr, align 8
  %10 = load ptr, ptr %mode.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %10)
  %add3 = add nsw i32 %call2, 1
  %conv4 = sext i32 %add3 to i64
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %m_line.addr, align 4
  %14 = load i32, ptr %m_col.addr, align 4
  %15 = load ptr, ptr %m_name.addr, align 8
  %call5 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %conv4, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %fp_pmd.addr, align 8
  %17 = load ptr, ptr %fp.addr, align 8
  %18 = load ptr, ptr %file_name.addr, align 8
  %19 = load ptr, ptr %func_name.addr, align 8
  %20 = load i32, ptr %p_line.addr, align 4
  %21 = load i32, ptr %p_col.addr, align 4
  %22 = load ptr, ptr %p_name.addr, align 8
  %call6 = call ptr @__RV_check_dpv(ptr noundef %16, ptr noundef %17, i64 noundef 216, ptr noundef %18, ptr noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %22)
  %23 = load ptr, ptr %filename.addr, align 8
  %24 = load ptr, ptr %mode.addr, align 8
  %25 = load ptr, ptr %fp.addr, align 8
  %call7 = call ptr @freopen(ptr noundef %23, ptr noundef %24, ptr noundef %25)
  store ptr %call7, ptr %ret, align 8
  %26 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %26, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %27 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %27)
  br label %if.end

if.else:                                          ; preds = %entry
  %28 = load ptr, ptr %ret_pmd.addr, align 8
  %29 = load ptr, ptr %ret, align 8
  %30 = load ptr, ptr %ret, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %30, i64 1
  %call9 = call ptr @__RV_pmd_set(ptr noundef %28, ptr noundef null, i32 noundef 4, ptr noundef %29, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %31 = load ptr, ptr %filename_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %31)
  %32 = load ptr, ptr %mode_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %32)
  %33 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %33)
  %34 = load ptr, ptr %ret, align 8
  ret ptr %34
}

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fseek(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef %offset, i32 noundef %whence, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %offset.addr = alloca i64, align 8
  %whence.addr = alloca i32, align 4
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store i64 %offset, ptr %offset.addr, align 8
  store i32 %whence, ptr %whence.addr, align 4
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %9 = load i64, ptr %offset.addr, align 8
  %10 = load i32, ptr %whence.addr, align 4
  %call1 = call i32 @fseek(ptr noundef %8, i64 noundef %9, i32 noundef %10)
  ret i32 %call1
}

declare i32 @fseek(ptr noundef, i64 noundef, i32 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_fsetpos(ptr noundef %fp_pmd, ptr noundef %pos_pmd, ptr noundef %fp, ptr noundef %pos, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %pos_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %pos.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %pos_pmd, ptr %pos_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %pos, ptr %pos.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %pos_pmd.addr, align 8
  %8 = load ptr, ptr %pos.addr, align 8
  %9 = load ptr, ptr %file_name.addr, align 8
  %10 = load ptr, ptr %func_name.addr, align 8
  %11 = load i32, ptr %p_line.addr, align 4
  %12 = load i32, ptr %p_col.addr, align 4
  %13 = load ptr, ptr %p_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef 16, ptr noundef %9, ptr noundef %10, i32 noundef %11, i32 noundef %12, ptr noundef %13)
  %14 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %14)
  %15 = load ptr, ptr %pos_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %fp.addr, align 8
  %17 = load ptr, ptr %pos.addr, align 8
  %call2 = call i32 @fsetpos(ptr noundef %16, ptr noundef %17)
  ret i32 %call2
}

declare i32 @fsetpos(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_ftell(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i64 @ftell(ptr noundef %8)
  ret i64 %call1
}

declare i64 @ftell(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_fwrite(ptr noundef %ptr_pmd, ptr noundef %fp_pmd, ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %ptr_pmd.addr = alloca ptr, align 8
  %fp_pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %nmemb.addr = alloca i64, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %ptr_pmd, ptr %ptr_pmd.addr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store i64 %nmemb, ptr %nmemb.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %ptr_pmd.addr, align 8
  %1 = load ptr, ptr %ptr.addr, align 8
  %2 = load i64, ptr %size.addr, align 8
  %3 = load i64, ptr %nmemb.addr, align 8
  %mul = mul i64 %2, %3
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load ptr, ptr %func_name.addr, align 8
  %6 = load i32, ptr %p_line.addr, align 4
  %7 = load i32, ptr %p_col.addr, align 4
  %8 = load ptr, ptr %p_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %mul, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8)
  %9 = load ptr, ptr %fp_pmd.addr, align 8
  %10 = load ptr, ptr %fp.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %f_line.addr, align 4
  %14 = load i32, ptr %f_col.addr, align 4
  %15 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %9, ptr noundef %10, i64 noundef 216, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %17)
  %18 = load ptr, ptr %ptr.addr, align 8
  %19 = load i64, ptr %size.addr, align 8
  %20 = load i64, ptr %nmemb.addr, align 8
  %21 = load ptr, ptr %fp.addr, align 8
  %call2 = call i64 @fwrite(ptr noundef %18, i64 noundef %19, i64 noundef %20, ptr noundef %21)
  ret i64 %call2
}

declare i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_getc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @getc(ptr noundef %8)
  ret i32 %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_gets(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str.addr, align 8
  %1 = load ptr, ptr @stdin, align 8
  %call = call ptr @fgets(ptr noundef %0, i32 noundef 1024, ptr noundef %1)
  store ptr %call, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %tobool = icmp ne ptr %2, null
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %3 = load ptr, ptr %str.addr, align 8
  %call1 = call i32 @__RV_sstrlen(ptr noundef %3)
  store i32 %call1, ptr %ret, align 4
  br label %if.end

if.else:                                          ; preds = %entry
  store i32 0, ptr %ret, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %4 = load ptr, ptr %str_pmd.addr, align 8
  %5 = load ptr, ptr %str.addr, align 8
  %6 = load ptr, ptr %str.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %6)
  %add = add nsw i32 %call2, 1
  %conv = sext i32 %add to i64
  %7 = load ptr, ptr %file_name.addr, align 8
  %8 = load ptr, ptr %func_name.addr, align 8
  %9 = load i32, ptr %s_line.addr, align 4
  %10 = load i32, ptr %s_col.addr, align 4
  %11 = load ptr, ptr %s_name.addr, align 8
  %call3 = call ptr @__RV_check_dpv(ptr noundef %4, ptr noundef %5, i64 noundef %conv, ptr noundef %7, ptr noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11)
  %12 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %12)
  %13 = load i32, ptr %ret, align 4
  ret i32 %13
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_pclose(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_set_stat(ptr noundef %7, i32 noundef 0)
  %8 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @pclose(ptr noundef %9)
  ret i32 %call1
}

declare i32 @pclose(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_perror(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  call void @perror(ptr noundef %9)
  ret void
}

declare void @perror(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_popen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %filename_pmd.addr = alloca ptr, align 8
  %mode_pmd.addr = alloca ptr, align 8
  %filename.addr = alloca ptr, align 8
  %mode.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %m_line.addr = alloca i32, align 4
  %m_col.addr = alloca i32, align 4
  %m_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %filename_pmd, ptr %filename_pmd.addr, align 8
  store ptr %mode_pmd, ptr %mode_pmd.addr, align 8
  store ptr %filename, ptr %filename.addr, align 8
  store ptr %mode, ptr %mode.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %m_line, ptr %m_line.addr, align 4
  store i32 %m_col, ptr %m_col.addr, align 4
  store ptr %m_name, ptr %m_name.addr, align 8
  %0 = load ptr, ptr %filename_pmd.addr, align 8
  %1 = load ptr, ptr %filename.addr, align 8
  %2 = load ptr, ptr %filename.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %mode_pmd.addr, align 8
  %9 = load ptr, ptr %mode.addr, align 8
  %10 = load ptr, ptr %mode.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %10)
  %add3 = add nsw i32 %call2, 1
  %conv4 = sext i32 %add3 to i64
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %m_line.addr, align 4
  %14 = load i32, ptr %m_col.addr, align 4
  %15 = load ptr, ptr %m_name.addr, align 8
  %call5 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %conv4, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %filename.addr, align 8
  %17 = load ptr, ptr %mode.addr, align 8
  %call6 = call noalias ptr @popen(ptr noundef %16, ptr noundef %17)
  store ptr %call6, ptr %ret, align 8
  %18 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %18, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %19 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %19)
  br label %if.end

if.else:                                          ; preds = %entry
  %20 = load ptr, ptr %ret_pmd.addr, align 8
  %21 = load ptr, ptr %ret, align 8
  %22 = load ptr, ptr %ret, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %22, i64 1
  %call8 = call ptr @__RV_pmd_set(ptr noundef %20, ptr noundef null, i32 noundef 4, ptr noundef %21, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %23 = load ptr, ptr %filename_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %mode_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %24)
  %25 = load ptr, ptr %ret, align 8
  ret ptr %25
}

declare noalias ptr @popen(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_putc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %ch.addr = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store i32 %ch, ptr %ch.addr, align 4
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load i32, ptr %ch.addr, align 4
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @putc(i32 noundef %8, ptr noundef %9)
  ret i32 %call1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_puts(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %call2 = call i32 @puts(ptr noundef %9)
  ret i32 %call2
}

declare i32 @puts(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_remove(ptr noundef %filename_pmd, ptr noundef %filename, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %filename_pmd.addr = alloca ptr, align 8
  %filename.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %filename_pmd, ptr %filename_pmd.addr, align 8
  store ptr %filename, ptr %filename.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %filename_pmd.addr, align 8
  %1 = load ptr, ptr %filename.addr, align 8
  %2 = load ptr, ptr %filename.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %filename_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %filename.addr, align 8
  %call2 = call i32 @remove(ptr noundef %9) #12
  ret i32 %call2
}

; Function Attrs: nounwind
declare i32 @remove(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_rename(ptr noundef %old_pmd, ptr noundef %new_pmd, ptr noundef %old_filename, ptr noundef %new_filename, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name) #0 {
entry:
  %old_pmd.addr = alloca ptr, align 8
  %new_pmd.addr = alloca ptr, align 8
  %old_filename.addr = alloca ptr, align 8
  %new_filename.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %n_line.addr = alloca i32, align 4
  %n_col.addr = alloca i32, align 4
  %n_name.addr = alloca ptr, align 8
  store ptr %old_pmd, ptr %old_pmd.addr, align 8
  store ptr %new_pmd, ptr %new_pmd.addr, align 8
  store ptr %old_filename, ptr %old_filename.addr, align 8
  store ptr %new_filename, ptr %new_filename.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %n_line, ptr %n_line.addr, align 4
  store i32 %n_col, ptr %n_col.addr, align 4
  store ptr %n_name, ptr %n_name.addr, align 8
  %0 = load ptr, ptr %old_pmd.addr, align 8
  %1 = load ptr, ptr %old_filename.addr, align 8
  %2 = load ptr, ptr %old_filename.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %new_pmd.addr, align 8
  %9 = load ptr, ptr %new_filename.addr, align 8
  %10 = load ptr, ptr %new_filename.addr, align 8
  %call2 = call i32 @__RV_sstrlen(ptr noundef %10)
  %add3 = add nsw i32 %call2, 1
  %conv4 = sext i32 %add3 to i64
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %n_line.addr, align 4
  %14 = load i32, ptr %n_col.addr, align 4
  %15 = load ptr, ptr %n_name.addr, align 8
  %call5 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %conv4, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %old_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %new_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %17)
  %18 = load ptr, ptr %old_filename.addr, align 8
  %19 = load ptr, ptr %new_filename.addr, align 8
  %call6 = call i32 @rename(ptr noundef %18, ptr noundef %19) #12
  ret i32 %call6
}

; Function Attrs: nounwind
declare i32 @rename(ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_rewind(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %fp.addr, align 8
  call void @rewind(ptr noundef %8)
  ret void
}

declare void @rewind(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_setbuf(ptr noundef %fp_pmd, ptr noundef %buffer_pmd, ptr noundef %fp, ptr noundef %buffer, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %buffer_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %buffer.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %b_line.addr = alloca i32, align 4
  %b_col.addr = alloca i32, align 4
  %b_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %buffer_pmd, ptr %buffer_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %buffer, ptr %buffer.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %b_line, ptr %b_line.addr, align 4
  store i32 %b_col, ptr %b_col.addr, align 4
  store ptr %b_name, ptr %b_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %buffer.addr, align 8
  %tobool = icmp ne ptr %7, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %8 = load ptr, ptr %buffer_pmd.addr, align 8
  %9 = load ptr, ptr %buffer.addr, align 8
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %b_line.addr, align 4
  %13 = load i32, ptr %b_col.addr, align 4
  %14 = load ptr, ptr %b_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef 1, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %15 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %buffer_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %fp.addr, align 8
  %18 = load ptr, ptr %buffer.addr, align 8
  call void @setbuf(ptr noundef %17, ptr noundef %18) #12
  ret void
}

; Function Attrs: nounwind
declare void @setbuf(ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_setvbuf(ptr noundef %fp_pmd, ptr noundef %buffer_pmd, ptr noundef %fp, ptr noundef %buffer, i32 noundef %mode, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %buffer_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %buffer.addr = alloca ptr, align 8
  %mode.addr = alloca i32, align 4
  %size.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %b_line.addr = alloca i32, align 4
  %b_col.addr = alloca i32, align 4
  %b_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %buffer_pmd, ptr %buffer_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %buffer, ptr %buffer.addr, align 8
  store i32 %mode, ptr %mode.addr, align 4
  store i64 %size, ptr %size.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %b_line, ptr %b_line.addr, align 4
  store i32 %b_col, ptr %b_col.addr, align 4
  store ptr %b_name, ptr %b_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %buffer.addr, align 8
  %tobool = icmp ne ptr %7, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %8 = load ptr, ptr %buffer_pmd.addr, align 8
  %9 = load ptr, ptr %buffer.addr, align 8
  %10 = load i64, ptr %size.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %b_line.addr, align 4
  %14 = load i32, ptr %b_col.addr, align 4
  %15 = load ptr, ptr %b_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %10, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %16 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %buffer_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %17)
  %18 = load ptr, ptr %fp.addr, align 8
  %19 = load ptr, ptr %buffer.addr, align 8
  %20 = load i32, ptr %mode.addr, align 4
  %21 = load i64, ptr %size.addr, align 8
  %call2 = call i32 @setvbuf(ptr noundef %18, ptr noundef %19, i32 noundef %20, i64 noundef %21) #12
  ret i32 %call2
}

; Function Attrs: nounwind
declare i32 @setvbuf(ptr noundef, ptr noundef, i32 noundef, i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_tmpfile(ptr noundef %ret_pmd) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  %call = call noalias ptr @tmpfile()
  store ptr %call, ptr %ret, align 8
  %0 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %1)
  br label %if.end

if.else:                                          ; preds = %entry
  %2 = load ptr, ptr %ret_pmd.addr, align 8
  %3 = load ptr, ptr %ret, align 8
  %4 = load ptr, ptr %ret, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %4, i64 1
  %call1 = call ptr @__RV_pmd_set(ptr noundef %2, ptr noundef null, i32 noundef 4, ptr noundef %3, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %5 = load ptr, ptr %ret, align 8
  ret ptr %5
}

declare noalias ptr @tmpfile() #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_tmpnam(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  %fd = alloca i32, align 4
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %call2 = call i32 @mkstemp(ptr noundef @_RV_tmpnam.temp_file)
  store i32 %call2, ptr %fd, align 4
  %call3 = call i32 @unlink(ptr noundef @_RV_tmpnam.temp_file) #12
  %8 = load i32, ptr %fd, align 4
  %call4 = call i32 @close(i32 noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %cmp = icmp eq ptr %9, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  store ptr @_RV_tmpnam.temp_file, ptr %ret, align 8
  br label %if.end

if.else:                                          ; preds = %entry
  %10 = load ptr, ptr %str.addr, align 8
  %call6 = call ptr @strcpy(ptr noundef %10, ptr noundef @_RV_tmpnam.temp_file) #12
  %11 = load ptr, ptr %str.addr, align 8
  store ptr %11, ptr %ret, align 8
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %12 = load ptr, ptr %ret, align 8
  %cmp7 = icmp eq ptr %12, null
  br i1 %cmp7, label %if.then9, label %if.else10

if.then9:                                         ; preds = %if.end
  %13 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %13)
  br label %if.end14

if.else10:                                        ; preds = %if.end
  %14 = load ptr, ptr %ret_pmd.addr, align 8
  %15 = load ptr, ptr @__RV_static_sa, align 8
  %16 = load ptr, ptr %ret, align 8
  %17 = load ptr, ptr %ret, align 8
  %18 = load ptr, ptr %ret, align 8
  %call11 = call i32 @__RV_sstrlen(ptr noundef %18)
  %idx.ext = sext i32 %call11 to i64
  %add.ptr = getelementptr inbounds i8, ptr %17, i64 %idx.ext
  %add.ptr12 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call13 = call ptr @__RV_pmd_set(ptr noundef %14, ptr noundef %15, i32 noundef 0, ptr noundef %16, ptr noundef %add.ptr12)
  br label %if.end14

if.end14:                                         ; preds = %if.else10, %if.then9
  %19 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %19)
  %20 = load ptr, ptr %ret, align 8
  ret ptr %20
}

declare i32 @mkstemp(ptr noundef) #1

; Function Attrs: nounwind
declare i32 @unlink(ptr noundef) #3

declare i32 @close(i32 noundef) #1

; Function Attrs: nounwind
declare ptr @strcpy(ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_ungetc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %ch.addr = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store i32 %ch, ptr %ch.addr, align 4
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load i32, ptr %ch.addr, align 4
  %9 = load ptr, ptr %fp.addr, align 8
  %call1 = call i32 @ungetc(i32 noundef %8, ptr noundef %9)
  ret i32 %call1
}

declare i32 @ungetc(i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_vasprintf(ptr noundef %strp_pmd, ptr noundef %fmt_pmd, ptr noundef %ap_pmd, ptr noundef %strp, ptr noundef %fmt, ptr noundef %ap, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) #0 {
entry:
  %strp_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %ap_pmd.addr = alloca ptr, align 8
  %strp.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %ap.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %a_line.addr = alloca i32, align 4
  %a_col.addr = alloca i32, align 4
  %a_name.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  store ptr %strp_pmd, ptr %strp_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %ap_pmd, ptr %ap_pmd.addr, align 8
  store ptr %strp, ptr %strp.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  store ptr %ap, ptr %ap.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %a_line, ptr %a_line.addr, align 4
  store i32 %a_col, ptr %a_col.addr, align 4
  store ptr %a_name, ptr %a_name.addr, align 8
  %0 = load ptr, ptr %strp_pmd.addr, align 8
  %1 = load ptr, ptr %strp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %s_line.addr, align 4
  %5 = load i32, ptr %s_col.addr, align 4
  %6 = load ptr, ptr %s_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 8, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %fmt_pmd.addr, align 8
  %8 = load ptr, ptr %fmt.addr, align 8
  %9 = load ptr, ptr %fmt.addr, align 8
  %call1 = call i32 @__RV_sstrlen(ptr noundef %9)
  %add = add nsw i32 %call1, 1
  %conv = sext i32 %add to i64
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %f_line.addr, align 4
  %13 = load i32, ptr %f_col.addr, align 4
  %14 = load ptr, ptr %f_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef %conv, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %ap_pmd.addr, align 8
  %16 = load ptr, ptr %ap.addr, align 8
  %17 = load ptr, ptr %file_name.addr, align 8
  %18 = load ptr, ptr %func_name.addr, align 8
  %19 = load i32, ptr %a_line.addr, align 4
  %20 = load i32, ptr %a_col.addr, align 4
  %21 = load ptr, ptr %a_name.addr, align 8
  %call3 = call ptr @__RV_check_dpv(ptr noundef %15, ptr noundef %16, i64 noundef 24, ptr noundef %17, ptr noundef %18, i32 noundef %19, i32 noundef %20, ptr noundef %21)
  %22 = load ptr, ptr %strp.addr, align 8
  %23 = load ptr, ptr %fmt.addr, align 8
  %24 = load ptr, ptr %ap.addr, align 8
  %call4 = call i32 @vasprintf(ptr noundef %22, ptr noundef %23, ptr noundef %24)
  store i32 %call4, ptr %ret, align 4
  %25 = load ptr, ptr %strp.addr, align 8
  %26 = load ptr, ptr %strp.addr, align 8
  %27 = load ptr, ptr %26, align 8
  %28 = load ptr, ptr %strp.addr, align 8
  %29 = load ptr, ptr %28, align 8
  %30 = load ptr, ptr %strp.addr, align 8
  %31 = load ptr, ptr %30, align 8
  %call5 = call i32 @__RV_sstrlen(ptr noundef %31)
  %idx.ext = sext i32 %call5 to i64
  %add.ptr = getelementptr inbounds i8, ptr %29, i64 %idx.ext
  %add.ptr6 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call7 = call ptr @__RV_pmd_tbl_update_ns(ptr noundef %25, i32 noundef 4, ptr noundef %27, ptr noundef %add.ptr6)
  %32 = load ptr, ptr %strp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %32)
  %33 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %33)
  %34 = load ptr, ptr %ap_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %34)
  %35 = load i32, ptr %ret, align 4
  ret i32 %35
}

declare i32 @vasprintf(ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_vfprintf(ptr noundef %fp_pmd, ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %fp, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %r_line, i32 noundef %r_col, ptr noundef %r_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) #0 {
entry:
  %fp_pmd.addr = alloca ptr, align 8
  %format_pmd.addr = alloca ptr, align 8
  %arg_pmd.addr = alloca ptr, align 8
  %fp.addr = alloca ptr, align 8
  %format.addr = alloca ptr, align 8
  %arg.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %r_line.addr = alloca i32, align 4
  %r_col.addr = alloca i32, align 4
  %r_name.addr = alloca ptr, align 8
  %a_line.addr = alloca i32, align 4
  %a_col.addr = alloca i32, align 4
  %a_name.addr = alloca ptr, align 8
  store ptr %fp_pmd, ptr %fp_pmd.addr, align 8
  store ptr %format_pmd, ptr %format_pmd.addr, align 8
  store ptr %arg_pmd, ptr %arg_pmd.addr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  store ptr %format, ptr %format.addr, align 8
  store ptr %arg, ptr %arg.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %r_line, ptr %r_line.addr, align 4
  store i32 %r_col, ptr %r_col.addr, align 4
  store ptr %r_name, ptr %r_name.addr, align 8
  store i32 %a_line, ptr %a_line.addr, align 4
  store i32 %a_col, ptr %a_col.addr, align 4
  store ptr %a_name, ptr %a_name.addr, align 8
  %0 = load ptr, ptr %fp_pmd.addr, align 8
  %1 = load ptr, ptr %fp.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 216, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %format_pmd.addr, align 8
  %8 = load ptr, ptr %format.addr, align 8
  %9 = load ptr, ptr %format.addr, align 8
  %call1 = call i32 @__RV_sstrlen(ptr noundef %9)
  %add = add nsw i32 %call1, 1
  %conv = sext i32 %add to i64
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %r_line.addr, align 4
  %13 = load i32, ptr %r_col.addr, align 4
  %14 = load ptr, ptr %r_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef %conv, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %arg_pmd.addr, align 8
  %16 = load ptr, ptr %arg.addr, align 8
  %17 = load ptr, ptr %file_name.addr, align 8
  %18 = load ptr, ptr %func_name.addr, align 8
  %19 = load i32, ptr %a_line.addr, align 4
  %20 = load i32, ptr %a_col.addr, align 4
  %21 = load ptr, ptr %a_name.addr, align 8
  %call3 = call ptr @__RV_check_dpv(ptr noundef %15, ptr noundef %16, i64 noundef 24, ptr noundef %17, ptr noundef %18, i32 noundef %19, i32 noundef %20, ptr noundef %21)
  %22 = load ptr, ptr %fp_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load ptr, ptr %format_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %arg_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %24)
  %25 = load ptr, ptr %fp.addr, align 8
  %26 = load ptr, ptr %format.addr, align 8
  %27 = load ptr, ptr %arg.addr, align 8
  %call4 = call i32 @vfprintf(ptr noundef %25, ptr noundef %26, ptr noundef %27)
  ret i32 %call4
}

declare i32 @vfprintf(ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_vprintf(ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) #0 {
entry:
  %format_pmd.addr = alloca ptr, align 8
  %arg_pmd.addr = alloca ptr, align 8
  %format.addr = alloca ptr, align 8
  %arg.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %a_line.addr = alloca i32, align 4
  %a_col.addr = alloca i32, align 4
  %a_name.addr = alloca ptr, align 8
  store ptr %format_pmd, ptr %format_pmd.addr, align 8
  store ptr %arg_pmd, ptr %arg_pmd.addr, align 8
  store ptr %format, ptr %format.addr, align 8
  store ptr %arg, ptr %arg.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %a_line, ptr %a_line.addr, align 4
  store i32 %a_col, ptr %a_col.addr, align 4
  store ptr %a_name, ptr %a_name.addr, align 8
  %0 = load ptr, ptr %format_pmd.addr, align 8
  %1 = load ptr, ptr %format.addr, align 8
  %2 = load ptr, ptr %format.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %arg_pmd.addr, align 8
  %9 = load ptr, ptr %arg.addr, align 8
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %a_line.addr, align 4
  %13 = load i32, ptr %a_col.addr, align 4
  %14 = load ptr, ptr %a_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef 24, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %format_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %arg_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %format.addr, align 8
  %18 = load ptr, ptr %arg.addr, align 8
  %call3 = call i32 @vprintf(ptr noundef %17, ptr noundef %18)
  ret i32 %call3
}

declare i32 @vprintf(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_vsprintf(ptr noundef %str_pmd, ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %str, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %format_pmd.addr = alloca ptr, align 8
  %arg_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %format.addr = alloca ptr, align 8
  %arg.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  %a_line.addr = alloca i32, align 4
  %a_col.addr = alloca i32, align 4
  %a_name.addr = alloca ptr, align 8
  %buffer = alloca [8192 x i8], align 16
  %ret = alloca i32, align 4
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %format_pmd, ptr %format_pmd.addr, align 8
  store ptr %arg_pmd, ptr %arg_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %format, ptr %format.addr, align 8
  store ptr %arg, ptr %arg.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  store i32 %a_line, ptr %a_line.addr, align 4
  store i32 %a_col, ptr %a_col.addr, align 4
  store ptr %a_name, ptr %a_name.addr, align 8
  %0 = load ptr, ptr %format_pmd.addr, align 8
  %1 = load ptr, ptr %format.addr, align 8
  %2 = load ptr, ptr %format.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %f_line.addr, align 4
  %6 = load i32, ptr %f_col.addr, align 4
  %7 = load ptr, ptr %f_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %arg_pmd.addr, align 8
  %9 = load ptr, ptr %arg.addr, align 8
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %a_line.addr, align 4
  %13 = load i32, ptr %a_col.addr, align 4
  %14 = load ptr, ptr %a_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef 24, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %arraydecay = getelementptr inbounds [8192 x i8], ptr %buffer, i64 0, i64 0
  %15 = load ptr, ptr %format.addr, align 8
  %16 = load ptr, ptr %arg.addr, align 8
  %call3 = call i32 @vsprintf(ptr noundef %arraydecay, ptr noundef %15, ptr noundef %16) #12
  store i32 %call3, ptr %ret, align 4
  %17 = load ptr, ptr %str_pmd.addr, align 8
  %18 = load ptr, ptr %str.addr, align 8
  %arraydecay4 = getelementptr inbounds [8192 x i8], ptr %buffer, i64 0, i64 0
  %call5 = call i32 @__RV_sstrlen(ptr noundef %arraydecay4)
  %add6 = add nsw i32 %call5, 1
  %conv7 = sext i32 %add6 to i64
  %19 = load ptr, ptr %file_name.addr, align 8
  %20 = load ptr, ptr %func_name.addr, align 8
  %21 = load i32, ptr %s_line.addr, align 4
  %22 = load i32, ptr %s_col.addr, align 4
  %23 = load ptr, ptr %s_name.addr, align 8
  %call8 = call ptr @__RV_check_dpv(ptr noundef %17, ptr noundef %18, i64 noundef %conv7, ptr noundef %19, ptr noundef %20, i32 noundef %21, i32 noundef %22, ptr noundef %23)
  %24 = load ptr, ptr %str.addr, align 8
  %arraydecay9 = getelementptr inbounds [8192 x i8], ptr %buffer, i64 0, i64 0
  %call10 = call ptr @strcpy(ptr noundef %24, ptr noundef %arraydecay9) #12
  %25 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %25)
  %26 = load ptr, ptr %format_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %26)
  %27 = load ptr, ptr %arg_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %27)
  %28 = load i32, ptr %ret, align 4
  ret i32 %28
}

; Function Attrs: nounwind
declare i32 @vsprintf(ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_stdio_init_code() #0 {
entry:
  %0 = load ptr, ptr @__RV_static_sa, align 8
  %1 = load ptr, ptr @stdin, align 8
  %2 = load ptr, ptr @stdin, align 8
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %2, i64 1
  %call = call ptr @__RV_pmd_tbl_update_sa(ptr noundef @stdin, ptr noundef %0, ptr noundef %1, ptr noundef %add.ptr)
  %3 = load ptr, ptr @__RV_static_sa, align 8
  %4 = load ptr, ptr @stdout, align 8
  %5 = load ptr, ptr @stdout, align 8
  %add.ptr1 = getelementptr inbounds %struct._IO_FILE, ptr %5, i64 1
  %call2 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef @stdout, ptr noundef %3, ptr noundef %4, ptr noundef %add.ptr1)
  %6 = load ptr, ptr @__RV_static_sa, align 8
  %7 = load ptr, ptr @stderr, align 8
  %8 = load ptr, ptr @stderr, align 8
  %add.ptr3 = getelementptr inbounds %struct._IO_FILE, ptr %8, i64 1
  %call4 = call ptr @__RV_pmd_tbl_update_sa(ptr noundef @stderr, ptr noundef %6, ptr noundef %7, ptr noundef %add.ptr3)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_stdio_clear_code() #0 {
entry:
  call void @__RV_pmd_tbl_remove(ptr noundef @stdin)
  call void @__RV_pmd_tbl_remove(ptr noundef @stdout)
  call void @__RV_pmd_tbl_remove(ptr noundef @stderr)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_atexit(ptr noundef %func_pmd, ptr noundef %func, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) #0 {
entry:
  %func_pmd.addr = alloca ptr, align 8
  %func.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %f_line.addr = alloca i32, align 4
  %f_col.addr = alloca i32, align 4
  %f_name.addr = alloca ptr, align 8
  store ptr %func_pmd, ptr %func_pmd.addr, align 8
  store ptr %func, ptr %func.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %f_line, ptr %f_line.addr, align 4
  store i32 %f_col, ptr %f_col.addr, align 4
  store ptr %f_name, ptr %f_name.addr, align 8
  %0 = load ptr, ptr %func_pmd.addr, align 8
  %1 = load ptr, ptr %func.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %f_line.addr, align 4
  %5 = load i32, ptr %f_col.addr, align 4
  %6 = load ptr, ptr %f_name.addr, align 8
  %call = call ptr @__RV_check_dpfv(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %func_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %7)
  %8 = load ptr, ptr %func.addr, align 8
  %call1 = call i32 @atexit(ptr noundef %8) #12
  ret i32 %call1
}

; Function Attrs: nounwind
declare i32 @atexit(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local double @_RV_atof(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %call2 = call double @atof(ptr noundef %9) #14
  ret double %call2
}

; Function Attrs: nounwind willreturn memory(read)
declare double @atof(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_atoi(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %call2 = call i32 @atoi(ptr noundef %9) #14
  ret i32 %call2
}

; Function Attrs: nounwind willreturn memory(read)
declare i32 @atoi(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_atol(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %call2 = call i64 @atol(ptr noundef %9) #14
  ret i64 %call2
}

; Function Attrs: nounwind willreturn memory(read)
declare i64 @atol(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_bsearch(ptr noundef %ret_pmd, ptr noundef %key_pmd, ptr noundef %base_pmd, ptr noundef %compar_pmd, ptr noundef %key, ptr noundef %base, i64 noundef %num, i64 noundef %size, ptr noundef %compar, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %k_line, i32 noundef %k_col, ptr noundef %k_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name, i32 noundef %c_line, i32 noundef %c_col, ptr noundef %c_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %key_pmd.addr = alloca ptr, align 8
  %base_pmd.addr = alloca ptr, align 8
  %compar_pmd.addr = alloca ptr, align 8
  %key.addr = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %num.addr = alloca i64, align 8
  %size.addr = alloca i64, align 8
  %compar.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %k_line.addr = alloca i32, align 4
  %k_col.addr = alloca i32, align 4
  %k_name.addr = alloca ptr, align 8
  %b_line.addr = alloca i32, align 4
  %b_col.addr = alloca i32, align 4
  %b_name.addr = alloca ptr, align 8
  %c_line.addr = alloca i32, align 4
  %c_col.addr = alloca i32, align 4
  %c_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %key_pmd, ptr %key_pmd.addr, align 8
  store ptr %base_pmd, ptr %base_pmd.addr, align 8
  store ptr %compar_pmd, ptr %compar_pmd.addr, align 8
  store ptr %key, ptr %key.addr, align 8
  store ptr %base, ptr %base.addr, align 8
  store i64 %num, ptr %num.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %compar, ptr %compar.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %k_line, ptr %k_line.addr, align 4
  store i32 %k_col, ptr %k_col.addr, align 4
  store ptr %k_name, ptr %k_name.addr, align 8
  store i32 %b_line, ptr %b_line.addr, align 4
  store i32 %b_col, ptr %b_col.addr, align 4
  store ptr %b_name, ptr %b_name.addr, align 8
  store i32 %c_line, ptr %c_line.addr, align 4
  store i32 %c_col, ptr %c_col.addr, align 4
  store ptr %c_name, ptr %c_name.addr, align 8
  %0 = load ptr, ptr %key_pmd.addr, align 8
  %1 = load ptr, ptr %key.addr, align 8
  %2 = load i64, ptr %size.addr, align 8
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %k_line.addr, align 4
  %6 = load i32, ptr %k_col.addr, align 4
  %7 = load ptr, ptr %k_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %base_pmd.addr, align 8
  %9 = load ptr, ptr %base.addr, align 8
  %10 = load i64, ptr %num.addr, align 8
  %11 = load i64, ptr %size.addr, align 8
  %mul = mul i64 %10, %11
  %12 = load ptr, ptr %file_name.addr, align 8
  %13 = load ptr, ptr %func_name.addr, align 8
  %14 = load i32, ptr %b_line.addr, align 4
  %15 = load i32, ptr %b_col.addr, align 4
  %16 = load ptr, ptr %b_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef %mul, ptr noundef %12, ptr noundef %13, i32 noundef %14, i32 noundef %15, ptr noundef %16)
  %17 = load ptr, ptr %compar_pmd.addr, align 8
  %18 = load ptr, ptr %compar.addr, align 8
  %19 = load ptr, ptr %file_name.addr, align 8
  %20 = load ptr, ptr %func_name.addr, align 8
  %21 = load i32, ptr %c_line.addr, align 4
  %22 = load i32, ptr %c_col.addr, align 4
  %23 = load ptr, ptr %c_name.addr, align 8
  %call2 = call ptr @__RV_check_dpfv(ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20, i32 noundef %21, i32 noundef %22, ptr noundef %23)
  %24 = load ptr, ptr %compar.addr, align 8
  %call3 = call ptr @__RV_fmd_tbl_create(ptr noundef %24, i8 noundef zeroext 2)
  %25 = load ptr, ptr %compar.addr, align 8
  %26 = load ptr, ptr %key_pmd.addr, align 8
  %call4 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef %25, i8 noundef zeroext 0, ptr noundef %26)
  %27 = load ptr, ptr %compar.addr, align 8
  %28 = load ptr, ptr %base_pmd.addr, align 8
  %call5 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef %27, i8 noundef zeroext 1, ptr noundef %28)
  %29 = load ptr, ptr %key.addr, align 8
  %30 = load ptr, ptr %base.addr, align 8
  %31 = load i64, ptr %num.addr, align 8
  %32 = load i64, ptr %size.addr, align 8
  %33 = load ptr, ptr %compar.addr, align 8
  %call6 = call ptr @bsearch(ptr noundef %29, ptr noundef %30, i64 noundef %31, i64 noundef %32, ptr noundef %33)
  store ptr %call6, ptr %ret, align 8
  %34 = load ptr, ptr %compar.addr, align 8
  call void @__RV_fmd_tbl_remove(ptr noundef %34)
  %35 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %35, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %36 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %36)
  br label %if.end

if.else:                                          ; preds = %entry
  %37 = load ptr, ptr %ret_pmd.addr, align 8
  %38 = load ptr, ptr %base_pmd.addr, align 8
  %call7 = call ptr @__RV_pmd_cp_pmd(ptr noundef %37, ptr noundef %38)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %39 = load ptr, ptr %key_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %39)
  %40 = load ptr, ptr %base_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %40)
  %41 = load ptr, ptr %compar_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %41)
  %42 = load ptr, ptr %ret, align 8
  ret ptr %42
}

declare ptr @bsearch(ptr noundef, ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_calloc(ptr noundef %ret_pmd, i64 noundef %n, i64 noundef %size) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %n.addr = alloca i64, align 8
  %size.addr = alloca i64, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store i64 %n, ptr %n.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  %0 = load i64, ptr %n.addr, align 8
  %1 = load i64, ptr %size.addr, align 8
  %call = call noalias ptr @calloc(i64 noundef %0, i64 noundef %1) #15
  store ptr %call, ptr %ret, align 8
  %2 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %2, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %3 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %3)
  br label %if.end

if.else:                                          ; preds = %entry
  %4 = load ptr, ptr %ret_pmd.addr, align 8
  %5 = load ptr, ptr %ret, align 8
  %6 = load ptr, ptr %ret, align 8
  %7 = load i64, ptr %n.addr, align 8
  %8 = load i64, ptr %size.addr, align 8
  %mul = mul i64 %7, %8
  %add.ptr = getelementptr inbounds i8, ptr %6, i64 %mul
  %call1 = call ptr @__RV_pmd_set(ptr noundef %4, ptr noundef null, i32 noundef 4, ptr noundef %5, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %9 = load ptr, ptr %ret, align 8
  ret ptr %9
}

; Function Attrs: nounwind allocsize(0,1)
declare noalias ptr @calloc(i64 noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_free(ptr noundef %ptr_pmd, ptr noundef %ptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %ptr_pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %stat = alloca i32, align 4
  %bound = alloca ptr, align 8
  %p = alloca ptr, align 8
  %ptr_pmd_freed = alloca i8, align 1
  store ptr %ptr_pmd, ptr %ptr_pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  %0 = load ptr, ptr %ptr_pmd.addr, align 8
  %call = call i32 @__RV_pmd_get_stat(ptr noundef %0)
  store i32 %call, ptr %stat, align 4
  store i8 0, ptr %ptr_pmd_freed, align 1
  %1 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  br label %if.end47

if.end:                                           ; preds = %entry
  %2 = load ptr, ptr %ptr_pmd.addr, align 8
  %cmp1 = icmp eq ptr %2, null
  br i1 %cmp1, label %if.then2, label %if.end5

if.then2:                                         ; preds = %if.end
  %3 = load ptr, ptr @stderr, align 8
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load ptr, ptr %func_name.addr, align 8
  %call3 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.24, ptr noundef %4, ptr noundef %5)
  %6 = load ptr, ptr @stderr, align 8
  %7 = load ptr, ptr %file_name.addr, align 8
  %8 = load i32, ptr %p_line.addr, align 4
  %9 = load i32, ptr %p_col.addr, align 4
  %10 = load ptr, ptr %p_name.addr, align 8
  %11 = load ptr, ptr %ptr.addr, align 8
  %call4 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef @.str.25, ptr noundef %7, i32 noundef %8, i32 noundef %9, ptr noundef %10, ptr noundef %11)
  %12 = load i64, ptr @__RV_error_count, align 8
  %inc = add i64 %12, 1
  store i64 %inc, ptr @__RV_error_count, align 8
  br label %if.end5

if.end5:                                          ; preds = %if.then2, %if.end
  %13 = load ptr, ptr %ptr_pmd.addr, align 8
  %tobool = icmp ne ptr %13, null
  br i1 %tobool, label %land.lhs.true, label %if.end12

land.lhs.true:                                    ; preds = %if.end5
  %14 = load i32, ptr %stat, align 4
  %cmp6 = icmp eq i32 %14, 0
  br i1 %cmp6, label %if.then7, label %if.end12

if.then7:                                         ; preds = %land.lhs.true
  %15 = load ptr, ptr @stderr, align 8
  %16 = load ptr, ptr %file_name.addr, align 8
  %17 = load ptr, ptr %func_name.addr, align 8
  %call8 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef @.str.24, ptr noundef %16, ptr noundef %17)
  %18 = load ptr, ptr @stderr, align 8
  %19 = load ptr, ptr %file_name.addr, align 8
  %20 = load i32, ptr %p_line.addr, align 4
  %21 = load i32, ptr %p_col.addr, align 4
  %22 = load ptr, ptr %p_name.addr, align 8
  %23 = load ptr, ptr %ptr.addr, align 8
  %24 = load ptr, ptr %ptr_pmd.addr, align 8
  %base = getelementptr inbounds %struct.__RV_pmd, ptr %24, i32 0, i32 0
  %25 = load ptr, ptr %base, align 8
  %26 = load ptr, ptr %ptr_pmd.addr, align 8
  %bound9 = getelementptr inbounds %struct.__RV_pmd, ptr %26, i32 0, i32 1
  %27 = load ptr, ptr %bound9, align 8
  %call10 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.26, ptr noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %25, ptr noundef %27)
  %28 = load i64, ptr @__RV_error_count, align 8
  %inc11 = add i64 %28, 1
  store i64 %inc11, ptr @__RV_error_count, align 8
  br label %if.end12

if.end12:                                         ; preds = %if.then7, %land.lhs.true, %if.end5
  %29 = load ptr, ptr %ptr_pmd.addr, align 8
  %tobool13 = icmp ne ptr %29, null
  br i1 %tobool13, label %land.lhs.true14, label %if.end24

land.lhs.true14:                                  ; preds = %if.end12
  %30 = load i32, ptr %stat, align 4
  %cmp15 = icmp ne i32 %30, 4
  br i1 %cmp15, label %land.lhs.true16, label %if.end24

land.lhs.true16:                                  ; preds = %land.lhs.true14
  %31 = load i32, ptr %stat, align 4
  %cmp17 = icmp ne i32 %31, 6
  br i1 %cmp17, label %if.then18, label %if.end24

if.then18:                                        ; preds = %land.lhs.true16
  %32 = load ptr, ptr @stderr, align 8
  %33 = load ptr, ptr %file_name.addr, align 8
  %34 = load ptr, ptr %func_name.addr, align 8
  %call19 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %32, ptr noundef @.str.24, ptr noundef %33, ptr noundef %34)
  %35 = load ptr, ptr @stderr, align 8
  %36 = load ptr, ptr %file_name.addr, align 8
  %37 = load i32, ptr %p_line.addr, align 4
  %38 = load i32, ptr %p_col.addr, align 4
  %39 = load ptr, ptr %p_name.addr, align 8
  %40 = load ptr, ptr %ptr.addr, align 8
  %41 = load ptr, ptr %ptr_pmd.addr, align 8
  %base20 = getelementptr inbounds %struct.__RV_pmd, ptr %41, i32 0, i32 0
  %42 = load ptr, ptr %base20, align 8
  %43 = load ptr, ptr %ptr_pmd.addr, align 8
  %bound21 = getelementptr inbounds %struct.__RV_pmd, ptr %43, i32 0, i32 1
  %44 = load ptr, ptr %bound21, align 8
  %call22 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %35, ptr noundef @.str.27, ptr noundef %36, i32 noundef %37, i32 noundef %38, ptr noundef %39, ptr noundef %40, ptr noundef %42, ptr noundef %44)
  %45 = load i64, ptr @__RV_error_count, align 8
  %inc23 = add i64 %45, 1
  store i64 %inc23, ptr @__RV_error_count, align 8
  br label %if.end24

if.end24:                                         ; preds = %if.then18, %land.lhs.true16, %land.lhs.true14, %if.end12
  %46 = load ptr, ptr %ptr_pmd.addr, align 8
  %tobool25 = icmp ne ptr %46, null
  br i1 %tobool25, label %land.lhs.true26, label %if.end35

land.lhs.true26:                                  ; preds = %if.end24
  %47 = load ptr, ptr %ptr.addr, align 8
  %48 = load ptr, ptr %ptr_pmd.addr, align 8
  %base27 = getelementptr inbounds %struct.__RV_pmd, ptr %48, i32 0, i32 0
  %49 = load ptr, ptr %base27, align 8
  %cmp28 = icmp ne ptr %47, %49
  br i1 %cmp28, label %if.then29, label %if.end35

if.then29:                                        ; preds = %land.lhs.true26
  %50 = load ptr, ptr @stderr, align 8
  %51 = load ptr, ptr %file_name.addr, align 8
  %52 = load ptr, ptr %func_name.addr, align 8
  %call30 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef @.str.24, ptr noundef %51, ptr noundef %52)
  %53 = load ptr, ptr @stderr, align 8
  %54 = load ptr, ptr %file_name.addr, align 8
  %55 = load i32, ptr %p_line.addr, align 4
  %56 = load i32, ptr %p_col.addr, align 4
  %57 = load ptr, ptr %p_name.addr, align 8
  %58 = load ptr, ptr %ptr.addr, align 8
  %59 = load ptr, ptr %ptr_pmd.addr, align 8
  %base31 = getelementptr inbounds %struct.__RV_pmd, ptr %59, i32 0, i32 0
  %60 = load ptr, ptr %base31, align 8
  %61 = load ptr, ptr %ptr_pmd.addr, align 8
  %bound32 = getelementptr inbounds %struct.__RV_pmd, ptr %61, i32 0, i32 1
  %62 = load ptr, ptr %bound32, align 8
  %call33 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %53, ptr noundef @.str.28, ptr noundef %54, i32 noundef %55, i32 noundef %56, ptr noundef %57, ptr noundef %58, ptr noundef %60, ptr noundef %62)
  %63 = load i64, ptr @__RV_error_count, align 8
  %inc34 = add i64 %63, 1
  store i64 %inc34, ptr @__RV_error_count, align 8
  br label %if.end35

if.end35:                                         ; preds = %if.then29, %land.lhs.true26, %if.end24
  %64 = load ptr, ptr %ptr.addr, align 8
  call void @free(ptr noundef %64) #12
  %65 = load ptr, ptr %ptr_pmd.addr, align 8
  %tobool36 = icmp ne ptr %65, null
  br i1 %tobool36, label %if.then37, label %if.end42

if.then37:                                        ; preds = %if.end35
  %66 = load ptr, ptr %ptr_pmd.addr, align 8
  %call38 = call i32 @__RV_pmd_get_stat(ptr noundef %66)
  %cmp39 = icmp eq i32 %call38, 4
  br i1 %cmp39, label %if.then40, label %if.end41

if.then40:                                        ; preds = %if.then37
  %67 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_set_stat(ptr noundef %67, i32 noundef 0)
  br label %if.end41

if.end41:                                         ; preds = %if.then40, %if.then37
  br label %if.end42

if.end42:                                         ; preds = %if.end41, %if.end35
  %68 = load ptr, ptr %ptr_pmd.addr, align 8
  %call43 = call ptr @__RV_pmd_get_bound(ptr noundef %68)
  store ptr %call43, ptr %bound, align 8
  %69 = load ptr, ptr %ptr.addr, align 8
  store ptr %69, ptr %p, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end42
  %70 = load ptr, ptr %p, align 8
  %71 = load ptr, ptr %bound, align 8
  %cmp44 = icmp ult ptr %70, %71
  br i1 %cmp44, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  store i8 0, ptr %ptr_pmd_freed, align 1
  %72 = load ptr, ptr %p, align 8
  call void @__RV_pmd_tbl_remove(ptr noundef %72)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %73 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %73, i64 8
  store ptr %add.ptr, ptr %p, align 8
  br label %for.cond, !llvm.loop !30

for.end:                                          ; preds = %for.cond
  %74 = load i8, ptr %ptr_pmd_freed, align 1
  %tobool45 = icmp ne i8 %74, 0
  br i1 %tobool45, label %if.end47, label %if.then46

if.then46:                                        ; preds = %for.end
  %75 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %75)
  br label %if.end47

if.end47:                                         ; preds = %if.then, %if.then46, %for.end
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_getenv(ptr noundef %ret_pmd, ptr noundef %name_pmd, ptr noundef %name, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %name_pmd.addr = alloca ptr, align 8
  %name.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %n_line.addr = alloca i32, align 4
  %n_col.addr = alloca i32, align 4
  %n_name.addr = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %name_pmd, ptr %name_pmd.addr, align 8
  store ptr %name, ptr %name.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %n_line, ptr %n_line.addr, align 4
  store i32 %n_col, ptr %n_col.addr, align 4
  store ptr %n_name, ptr %n_name.addr, align 8
  %0 = load ptr, ptr %name_pmd.addr, align 8
  %1 = load ptr, ptr %name.addr, align 8
  %2 = load ptr, ptr %name.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %n_line.addr, align 4
  %6 = load i32, ptr %n_col.addr, align 4
  %7 = load ptr, ptr %n_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %name.addr, align 8
  %call2 = call ptr @getenv(ptr noundef %8) #12
  store ptr %call2, ptr %ret, align 8
  %9 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %9, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %10 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %10)
  br label %if.end

if.else:                                          ; preds = %entry
  %11 = load ptr, ptr %ret_pmd.addr, align 8
  %12 = load ptr, ptr @__RV_global_sa, align 8
  %13 = load ptr, ptr %ret, align 8
  %14 = load ptr, ptr %ret, align 8
  %15 = load ptr, ptr %ret, align 8
  %call4 = call i32 @__RV_sstrlen(ptr noundef %15)
  %idx.ext = sext i32 %call4 to i64
  %add.ptr = getelementptr inbounds i8, ptr %14, i64 %idx.ext
  %add.ptr5 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call6 = call ptr @__RV_pmd_set(ptr noundef %11, ptr noundef %12, i32 noundef 0, ptr noundef %13, ptr noundef %add.ptr5)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %16 = load ptr, ptr %name_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %ret, align 8
  ret ptr %17
}

; Function Attrs: nounwind
declare ptr @getenv(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_malloc(ptr noundef %ret_pmd, i64 noundef %size) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %size.addr = alloca i64, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  %0 = load i64, ptr %size.addr, align 8
  %call = call noalias ptr @malloc(i64 noundef %0) #11
  store ptr %call, ptr %ret, align 8
  %1 = load ptr, ptr %ret, align 8
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %2 = load ptr, ptr %ret_pmd.addr, align 8
  call void @__RV_pmd_set_null(ptr noundef %2)
  br label %if.end

if.else:                                          ; preds = %entry
  %3 = load ptr, ptr %ret_pmd.addr, align 8
  %4 = load ptr, ptr %ret, align 8
  %5 = load ptr, ptr %ret, align 8
  %6 = load i64, ptr %size.addr, align 8
  %add.ptr = getelementptr inbounds i8, ptr %5, i64 %6
  %call1 = call ptr @__RV_pmd_set(ptr noundef %3, ptr noundef null, i32 noundef 4, ptr noundef %4, ptr noundef %add.ptr)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %7 = load ptr, ptr %ret, align 8
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_mblen(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %n.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store i64 %n, ptr %n.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %10 = load i64, ptr %n.addr, align 8
  %call2 = call i32 @mblen(ptr noundef %9, i64 noundef %10) #12
  ret i32 %call2
}

; Function Attrs: nounwind
declare i32 @mblen(ptr noundef, i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_mbstowcs(ptr noundef %pwcs_pmd, ptr noundef %str_pmd, ptr noundef %pwcs, ptr noundef %str, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %pwcs_pmd.addr = alloca ptr, align 8
  %str_pmd.addr = alloca ptr, align 8
  %pwcs.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %n.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %pwcs_pmd, ptr %pwcs_pmd.addr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %pwcs, ptr %pwcs.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store i64 %n, ptr %n.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %pwcs_pmd.addr, align 8
  %1 = load ptr, ptr %pwcs.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %p_line.addr, align 4
  %5 = load i32, ptr %p_col.addr, align 4
  %6 = load ptr, ptr %p_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 4, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %str_pmd.addr, align 8
  %8 = load ptr, ptr %str.addr, align 8
  %9 = load ptr, ptr %str.addr, align 8
  %call1 = call i32 @__RV_sstrlen(ptr noundef %9)
  %add = add nsw i32 %call1, 1
  %conv = sext i32 %add to i64
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %s_line.addr, align 4
  %13 = load i32, ptr %s_col.addr, align 4
  %14 = load ptr, ptr %s_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef %conv, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %pwcs_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %pwcs.addr, align 8
  %18 = load ptr, ptr %str.addr, align 8
  %19 = load i64, ptr %n.addr, align 8
  %call3 = call i64 @mbstowcs(ptr noundef %17, ptr noundef %18, i64 noundef %19) #12
  ret i64 %call3
}

; Function Attrs: nounwind
declare i64 @mbstowcs(ptr noundef, ptr noundef, i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_mbtowc(ptr noundef %pwc_pmd, ptr noundef %str_pmd, ptr noundef %pwc, ptr noundef %str, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %pwc_pmd.addr = alloca ptr, align 8
  %str_pmd.addr = alloca ptr, align 8
  %pwc.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %n.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %pwc_pmd, ptr %pwc_pmd.addr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %pwc, ptr %pwc.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store i64 %n, ptr %n.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %pwc_pmd.addr, align 8
  %1 = load ptr, ptr %pwc.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %p_line.addr, align 4
  %5 = load i32, ptr %p_col.addr, align 4
  %6 = load ptr, ptr %p_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 4, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %str_pmd.addr, align 8
  %8 = load ptr, ptr %str.addr, align 8
  %9 = load ptr, ptr %str.addr, align 8
  %call1 = call i32 @__RV_sstrlen(ptr noundef %9)
  %add = add nsw i32 %call1, 1
  %conv = sext i32 %add to i64
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %s_line.addr, align 4
  %13 = load i32, ptr %s_col.addr, align 4
  %14 = load ptr, ptr %s_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef %conv, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %pwc_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %pwc.addr, align 8
  %18 = load ptr, ptr %str.addr, align 8
  %19 = load i64, ptr %n.addr, align 8
  %call3 = call i32 @mbtowc(ptr noundef %17, ptr noundef %18, i64 noundef %19) #12
  ret i32 %call3
}

; Function Attrs: nounwind
declare i32 @mbtowc(ptr noundef, ptr noundef, i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_putenv(ptr noundef %str_pmd, ptr noundef %__string, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %__string.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %__string, ptr %__string.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %__string.addr, align 8
  %2 = load ptr, ptr %__string.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %__string.addr, align 8
  %call2 = call i32 @putenv(ptr noundef %9) #12
  ret i32 %call2
}

; Function Attrs: nounwind
declare i32 @putenv(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_RV_qsort(ptr noundef %base_pmd, ptr noundef %compar_pmd, ptr noundef %base, i64 noundef %num, i64 noundef %size, ptr noundef %compar, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name, i32 noundef %c_line, i32 noundef %c_col, ptr noundef %c_name) #0 {
entry:
  %base_pmd.addr = alloca ptr, align 8
  %compar_pmd.addr = alloca ptr, align 8
  %base.addr = alloca ptr, align 8
  %num.addr = alloca i64, align 8
  %size.addr = alloca i64, align 8
  %compar.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %b_line.addr = alloca i32, align 4
  %b_col.addr = alloca i32, align 4
  %b_name.addr = alloca ptr, align 8
  %c_line.addr = alloca i32, align 4
  %c_col.addr = alloca i32, align 4
  %c_name.addr = alloca ptr, align 8
  store ptr %base_pmd, ptr %base_pmd.addr, align 8
  store ptr %compar_pmd, ptr %compar_pmd.addr, align 8
  store ptr %base, ptr %base.addr, align 8
  store i64 %num, ptr %num.addr, align 8
  store i64 %size, ptr %size.addr, align 8
  store ptr %compar, ptr %compar.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %b_line, ptr %b_line.addr, align 4
  store i32 %b_col, ptr %b_col.addr, align 4
  store ptr %b_name, ptr %b_name.addr, align 8
  store i32 %c_line, ptr %c_line.addr, align 4
  store i32 %c_col, ptr %c_col.addr, align 4
  store ptr %c_name, ptr %c_name.addr, align 8
  %0 = load ptr, ptr %base_pmd.addr, align 8
  %1 = load ptr, ptr %base.addr, align 8
  %2 = load i64, ptr %num.addr, align 8
  %3 = load i64, ptr %size.addr, align 8
  %mul = mul i64 %2, %3
  %4 = load ptr, ptr %file_name.addr, align 8
  %5 = load ptr, ptr %func_name.addr, align 8
  %6 = load i32, ptr %b_line.addr, align 4
  %7 = load i32, ptr %b_col.addr, align 4
  %8 = load ptr, ptr %b_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %mul, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8)
  %9 = load ptr, ptr %compar_pmd.addr, align 8
  %10 = load ptr, ptr %compar.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %c_line.addr, align 4
  %14 = load i32, ptr %c_col.addr, align 4
  %15 = load ptr, ptr %c_name.addr, align 8
  %call1 = call ptr @__RV_check_dpfv(ptr noundef %9, ptr noundef %10, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  %16 = load ptr, ptr %compar.addr, align 8
  %call2 = call ptr @__RV_fmd_tbl_create(ptr noundef %16, i8 noundef zeroext 2)
  %17 = load ptr, ptr %compar.addr, align 8
  %18 = load ptr, ptr %base_pmd.addr, align 8
  %call3 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef %17, i8 noundef zeroext 0, ptr noundef %18)
  %19 = load ptr, ptr %compar.addr, align 8
  %20 = load ptr, ptr %base_pmd.addr, align 8
  %call4 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef %19, i8 noundef zeroext 1, ptr noundef %20)
  %21 = load ptr, ptr %base.addr, align 8
  %22 = load i64, ptr %num.addr, align 8
  %23 = load i64, ptr %size.addr, align 8
  %24 = load ptr, ptr %compar.addr, align 8
  call void @qsort(ptr noundef %21, i64 noundef %22, i64 noundef %23, ptr noundef %24)
  %25 = load ptr, ptr %compar.addr, align 8
  call void @__RV_fmd_tbl_remove(ptr noundef %25)
  %26 = load ptr, ptr %base_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %26)
  %27 = load ptr, ptr %compar_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %27)
  ret void
}

declare void @qsort(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @_RV_realloc(ptr noundef %ret_pmd, ptr noundef %ptr_pmd, ptr noundef %ptr, i64 noundef %newsize, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %ret_pmd.addr = alloca ptr, align 8
  %ptr_pmd.addr = alloca ptr, align 8
  %ptr.addr = alloca ptr, align 8
  %newsize.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  %ptr_pmd_freed = alloca i8, align 1
  %bound = alloca ptr, align 8
  %p = alloca ptr, align 8
  %p_pmd = alloca ptr, align 8
  %ret = alloca ptr, align 8
  store ptr %ret_pmd, ptr %ret_pmd.addr, align 8
  store ptr %ptr_pmd, ptr %ptr_pmd.addr, align 8
  store ptr %ptr, ptr %ptr.addr, align 8
  store i64 %newsize, ptr %newsize.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  store i8 0, ptr %ptr_pmd_freed, align 1
  %0 = load ptr, ptr %ptr.addr, align 8
  %1 = load i64, ptr %newsize.addr, align 8
  %call = call ptr @realloc(ptr noundef %0, i64 noundef %1) #16
  store ptr %call, ptr %ret, align 8
  %2 = load ptr, ptr %ret, align 8
  %3 = load ptr, ptr %ptr.addr, align 8
  %cmp = icmp eq ptr %2, %3
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %4 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_set_stat(ptr noundef %4, i32 noundef 4)
  %5 = load ptr, ptr %ptr_pmd.addr, align 8
  %6 = load ptr, ptr %ret, align 8
  call void @__RV_pmd_set_base(ptr noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %ptr_pmd.addr, align 8
  %8 = load ptr, ptr %ret, align 8
  %9 = load i64, ptr %newsize.addr, align 8
  %add.ptr = getelementptr inbounds i8, ptr %8, i64 %9
  call void @__RV_pmd_set_bound(ptr noundef %7, ptr noundef %add.ptr)
  %10 = load ptr, ptr %ret_pmd.addr, align 8
  %11 = load ptr, ptr %ptr_pmd.addr, align 8
  %call1 = call ptr @__RV_pmd_cp_pmd(ptr noundef %10, ptr noundef %11)
  br label %if.end18

if.else:                                          ; preds = %entry
  %12 = load ptr, ptr %ptr_pmd.addr, align 8
  %tobool = icmp ne ptr %12, null
  br i1 %tobool, label %if.then2, label %if.end6

if.then2:                                         ; preds = %if.else
  %13 = load ptr, ptr %ptr_pmd.addr, align 8
  %call3 = call i32 @__RV_pmd_get_stat(ptr noundef %13)
  %cmp4 = icmp eq i32 %call3, 4
  br i1 %cmp4, label %if.then5, label %if.end

if.then5:                                         ; preds = %if.then2
  %14 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_set_stat(ptr noundef %14, i32 noundef 0)
  br label %if.end

if.end:                                           ; preds = %if.then5, %if.then2
  br label %if.end6

if.end6:                                          ; preds = %if.end, %if.else
  %15 = load ptr, ptr %ptr_pmd.addr, align 8
  %call7 = call ptr @__RV_pmd_get_bound(ptr noundef %15)
  store ptr %call7, ptr %bound, align 8
  %16 = load ptr, ptr %ptr.addr, align 8
  store ptr %16, ptr %p, align 8
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %if.end6
  %17 = load ptr, ptr %p, align 8
  %18 = load ptr, ptr %bound, align 8
  %cmp8 = icmp ult ptr %17, %18
  br i1 %cmp8, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %19 = load ptr, ptr %p, align 8
  %call9 = call ptr @__RV_pmd_tbl_lookup(ptr noundef %19)
  store ptr %call9, ptr %p_pmd, align 8
  %20 = load ptr, ptr %p_pmd, align 8
  %tobool10 = icmp ne ptr %20, null
  br i1 %tobool10, label %if.then11, label %if.end14

if.then11:                                        ; preds = %for.body
  %21 = load ptr, ptr %ret, align 8
  %22 = load ptr, ptr %p, align 8
  %23 = load ptr, ptr %ptr.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %22 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %23 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add.ptr12 = getelementptr inbounds i8, ptr %21, i64 %sub.ptr.sub
  %24 = load ptr, ptr %p_pmd, align 8
  %call13 = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %add.ptr12, ptr noundef %24)
  store i8 0, ptr %ptr_pmd_freed, align 1
  %25 = load ptr, ptr %p, align 8
  call void @__RV_pmd_tbl_remove(ptr noundef %25)
  br label %if.end14

if.end14:                                         ; preds = %if.then11, %for.body
  br label %for.inc

for.inc:                                          ; preds = %if.end14
  %26 = load ptr, ptr %p, align 8
  %add.ptr15 = getelementptr inbounds i8, ptr %26, i64 8
  store ptr %add.ptr15, ptr %p, align 8
  br label %for.cond, !llvm.loop !31

for.end:                                          ; preds = %for.cond
  %27 = load ptr, ptr %ret_pmd.addr, align 8
  %28 = load ptr, ptr %ret, align 8
  %29 = load ptr, ptr %ret, align 8
  %30 = load i64, ptr %newsize.addr, align 8
  %add.ptr16 = getelementptr inbounds i8, ptr %29, i64 %30
  %call17 = call ptr @__RV_pmd_set(ptr noundef %27, ptr noundef null, i32 noundef 4, ptr noundef %28, ptr noundef %add.ptr16)
  br label %if.end18

if.end18:                                         ; preds = %for.end, %if.then
  %31 = load i8, ptr %ptr_pmd_freed, align 1
  %tobool19 = icmp ne i8 %31, 0
  br i1 %tobool19, label %if.end21, label %if.then20

if.then20:                                        ; preds = %if.end18
  %32 = load ptr, ptr %ptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %32)
  br label %if.end21

if.end21:                                         ; preds = %if.then20, %if.end18
  %33 = load ptr, ptr %ret, align 8
  ret ptr %33
}

; Function Attrs: nounwind allocsize(1)
declare ptr @realloc(ptr noundef, i64 noundef) #7

; Function Attrs: noinline nounwind optnone uwtable
define dso_local double @_RV_strtod(ptr noundef %str_pmd, ptr noundef %endptr_pmd, ptr noundef %str, ptr noundef %endptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %e_line, i32 noundef %e_col, ptr noundef %e_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %endptr_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %endptr.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %e_line.addr = alloca i32, align 4
  %e_col.addr = alloca i32, align 4
  %e_name.addr = alloca ptr, align 8
  %tmp = alloca double, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %endptr_pmd, ptr %endptr_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %endptr, ptr %endptr.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %e_line, ptr %e_line.addr, align 4
  store i32 %e_col, ptr %e_col.addr, align 4
  store ptr %e_name, ptr %e_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %endptr.addr, align 8
  %tobool = icmp ne ptr %8, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %9 = load ptr, ptr %endptr_pmd.addr, align 8
  %10 = load ptr, ptr %endptr.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %e_line.addr, align 4
  %14 = load i32, ptr %e_col.addr, align 4
  %15 = load ptr, ptr %e_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %9, ptr noundef %10, i64 noundef 8, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %16 = load ptr, ptr %str.addr, align 8
  %17 = load ptr, ptr %endptr.addr, align 8
  %call3 = call double @strtod(ptr noundef %16, ptr noundef %17) #12
  store double %call3, ptr %tmp, align 8
  %18 = load ptr, ptr %endptr.addr, align 8
  %tobool4 = icmp ne ptr %18, null
  br i1 %tobool4, label %if.then5, label %if.end7

if.then5:                                         ; preds = %if.end
  %19 = load ptr, ptr %endptr.addr, align 8
  %20 = load ptr, ptr %str_pmd.addr, align 8
  %call6 = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %19, ptr noundef %20)
  br label %if.end7

if.end7:                                          ; preds = %if.then5, %if.end
  %21 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %21)
  %22 = load ptr, ptr %endptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load double, ptr %tmp, align 8
  ret double %23
}

; Function Attrs: nounwind
declare double @strtod(ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_strtol(ptr noundef %str_pmd, ptr noundef %endptr_pmd, ptr noundef %str, ptr noundef %endptr, i32 noundef %base, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %e_line, i32 noundef %e_col, ptr noundef %e_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %endptr_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %endptr.addr = alloca ptr, align 8
  %base.addr = alloca i32, align 4
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %e_line.addr = alloca i32, align 4
  %e_col.addr = alloca i32, align 4
  %e_name.addr = alloca ptr, align 8
  %tmp = alloca i64, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %endptr_pmd, ptr %endptr_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %endptr, ptr %endptr.addr, align 8
  store i32 %base, ptr %base.addr, align 4
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %e_line, ptr %e_line.addr, align 4
  store i32 %e_col, ptr %e_col.addr, align 4
  store ptr %e_name, ptr %e_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %endptr.addr, align 8
  %tobool = icmp ne ptr %8, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %9 = load ptr, ptr %endptr_pmd.addr, align 8
  %10 = load ptr, ptr %endptr.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %e_line.addr, align 4
  %14 = load i32, ptr %e_col.addr, align 4
  %15 = load ptr, ptr %e_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %9, ptr noundef %10, i64 noundef 8, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %16 = load ptr, ptr %str.addr, align 8
  %17 = load ptr, ptr %endptr.addr, align 8
  %18 = load i32, ptr %base.addr, align 4
  %call3 = call i64 @strtol(ptr noundef %16, ptr noundef %17, i32 noundef %18) #12
  store i64 %call3, ptr %tmp, align 8
  %19 = load ptr, ptr %endptr.addr, align 8
  %tobool4 = icmp ne ptr %19, null
  br i1 %tobool4, label %if.then5, label %if.end7

if.then5:                                         ; preds = %if.end
  %20 = load ptr, ptr %endptr.addr, align 8
  %21 = load ptr, ptr %str_pmd.addr, align 8
  %call6 = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %20, ptr noundef %21)
  br label %if.end7

if.end7:                                          ; preds = %if.then5, %if.end
  %22 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load ptr, ptr %endptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load i64, ptr %tmp, align 8
  ret i64 %24
}

; Function Attrs: nounwind
declare i64 @strtol(ptr noundef, ptr noundef, i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_strtoul(ptr noundef %str_pmd, ptr noundef %endptr_pmd, ptr noundef %str, ptr noundef %endptr, i32 noundef %base, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %e_line, i32 noundef %e_col, ptr noundef %e_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %endptr_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %endptr.addr = alloca ptr, align 8
  %base.addr = alloca i32, align 4
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %e_line.addr = alloca i32, align 4
  %e_col.addr = alloca i32, align 4
  %e_name.addr = alloca ptr, align 8
  %tmp = alloca i64, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %endptr_pmd, ptr %endptr_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %endptr, ptr %endptr.addr, align 8
  store i32 %base, ptr %base.addr, align 4
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %e_line, ptr %e_line.addr, align 4
  store i32 %e_col, ptr %e_col.addr, align 4
  store ptr %e_name, ptr %e_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %endptr.addr, align 8
  %tobool = icmp ne ptr %8, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %9 = load ptr, ptr %endptr_pmd.addr, align 8
  %10 = load ptr, ptr %endptr.addr, align 8
  %11 = load ptr, ptr %file_name.addr, align 8
  %12 = load ptr, ptr %func_name.addr, align 8
  %13 = load i32, ptr %e_line.addr, align 4
  %14 = load i32, ptr %e_col.addr, align 4
  %15 = load ptr, ptr %e_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %9, ptr noundef %10, i64 noundef 8, ptr noundef %11, ptr noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %16 = load ptr, ptr %str.addr, align 8
  %17 = load ptr, ptr %endptr.addr, align 8
  %18 = load i32, ptr %base.addr, align 4
  %call3 = call i64 @strtoul(ptr noundef %16, ptr noundef %17, i32 noundef %18) #12
  store i64 %call3, ptr %tmp, align 8
  %19 = load ptr, ptr %endptr.addr, align 8
  %tobool4 = icmp ne ptr %19, null
  br i1 %tobool4, label %if.then5, label %if.end7

if.then5:                                         ; preds = %if.end
  %20 = load ptr, ptr %endptr.addr, align 8
  %21 = load ptr, ptr %str_pmd.addr, align 8
  %call6 = call ptr @__RV_pmd_tbl_update_pmd(ptr noundef %20, ptr noundef %21)
  br label %if.end7

if.end7:                                          ; preds = %if.then5, %if.end
  %22 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load ptr, ptr %endptr_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load i64, ptr %tmp, align 8
  ret i64 %24
}

; Function Attrs: nounwind
declare i64 @strtoul(ptr noundef, ptr noundef, i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_system(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %call2 = call i32 @system(ptr noundef %9)
  ret i32 %call2
}

declare i32 @system(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @_RV_wcstombs(ptr noundef %str_pmd, ptr noundef %pwcs_pmd, ptr noundef %str, ptr noundef %pwcs, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %pwcs_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %pwcs.addr = alloca ptr, align 8
  %n.addr = alloca i64, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  %p_line.addr = alloca i32, align 4
  %p_col.addr = alloca i32, align 4
  %p_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %pwcs_pmd, ptr %pwcs_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store ptr %pwcs, ptr %pwcs.addr, align 8
  store i64 %n, ptr %n.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  store i32 %p_line, ptr %p_line.addr, align 4
  store i32 %p_col, ptr %p_col.addr, align 4
  store ptr %p_name, ptr %p_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %pwcs_pmd.addr, align 8
  %9 = load ptr, ptr %pwcs.addr, align 8
  %10 = load ptr, ptr %file_name.addr, align 8
  %11 = load ptr, ptr %func_name.addr, align 8
  %12 = load i32, ptr %p_line.addr, align 4
  %13 = load i32, ptr %p_col.addr, align 4
  %14 = load ptr, ptr %p_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %8, ptr noundef %9, i64 noundef 4, ptr noundef %10, ptr noundef %11, i32 noundef %12, i32 noundef %13, ptr noundef %14)
  %15 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %15)
  %16 = load ptr, ptr %pwcs_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %16)
  %17 = load ptr, ptr %str.addr, align 8
  %18 = load ptr, ptr %pwcs.addr, align 8
  %19 = load i64, ptr %n.addr, align 8
  %call3 = call i64 @wcstombs(ptr noundef %17, ptr noundef %18, i64 noundef %19) #12
  ret i64 %call3
}

; Function Attrs: nounwind
declare i64 @wcstombs(ptr noundef, ptr noundef, i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_wctomb(ptr noundef %str_pmd, ptr noundef %str, i32 noundef %wchar, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #0 {
entry:
  %str_pmd.addr = alloca ptr, align 8
  %str.addr = alloca ptr, align 8
  %wchar.addr = alloca i32, align 4
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %s_line.addr = alloca i32, align 4
  %s_col.addr = alloca i32, align 4
  %s_name.addr = alloca ptr, align 8
  store ptr %str_pmd, ptr %str_pmd.addr, align 8
  store ptr %str, ptr %str.addr, align 8
  store i32 %wchar, ptr %wchar.addr, align 4
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %s_line, ptr %s_line.addr, align 4
  store i32 %s_col, ptr %s_col.addr, align 4
  store ptr %s_name, ptr %s_name.addr, align 8
  %0 = load ptr, ptr %str_pmd.addr, align 8
  %1 = load ptr, ptr %str.addr, align 8
  %2 = load ptr, ptr %str.addr, align 8
  %call = call i32 @__RV_sstrlen(ptr noundef %2)
  %add = add nsw i32 %call, 1
  %conv = sext i32 %add to i64
  %3 = load ptr, ptr %file_name.addr, align 8
  %4 = load ptr, ptr %func_name.addr, align 8
  %5 = load i32, ptr %s_line.addr, align 4
  %6 = load i32, ptr %s_col.addr, align 4
  %7 = load ptr, ptr %s_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef %conv, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7)
  %8 = load ptr, ptr %str_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %8)
  %9 = load ptr, ptr %str.addr, align 8
  %10 = load i32, ptr %wchar.addr, align 4
  %call2 = call i32 @wctomb(ptr noundef %9, i32 noundef %10) #12
  ret i32 %call2
}

; Function Attrs: nounwind
declare i32 @wctomb(ptr noundef, i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_select(ptr noundef %readfds_pmd, ptr noundef %writefds_pmd, ptr noundef %exceptfds_pmd, ptr noundef %timeout_pmd, i32 noundef %__nfds, ptr noalias noundef %__readfds, ptr noalias noundef %__writefds, ptr noalias noundef %__exceptfds, ptr noalias noundef %__timeout, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %r_line, i32 noundef %r_col, ptr noundef %r_name, i32 noundef %w_line, i32 noundef %w_col, ptr noundef %w_name, i32 noundef %e_line, i32 noundef %e_col, ptr noundef %e_name, i32 noundef %t_line, i32 noundef %t_col, ptr noundef %t_name) #0 {
entry:
  %readfds_pmd.addr = alloca ptr, align 8
  %writefds_pmd.addr = alloca ptr, align 8
  %exceptfds_pmd.addr = alloca ptr, align 8
  %timeout_pmd.addr = alloca ptr, align 8
  %__nfds.addr = alloca i32, align 4
  %__readfds.addr = alloca ptr, align 8
  %__writefds.addr = alloca ptr, align 8
  %__exceptfds.addr = alloca ptr, align 8
  %__timeout.addr = alloca ptr, align 8
  %file_name.addr = alloca ptr, align 8
  %func_name.addr = alloca ptr, align 8
  %r_line.addr = alloca i32, align 4
  %r_col.addr = alloca i32, align 4
  %r_name.addr = alloca ptr, align 8
  %w_line.addr = alloca i32, align 4
  %w_col.addr = alloca i32, align 4
  %w_name.addr = alloca ptr, align 8
  %e_line.addr = alloca i32, align 4
  %e_col.addr = alloca i32, align 4
  %e_name.addr = alloca ptr, align 8
  %t_line.addr = alloca i32, align 4
  %t_col.addr = alloca i32, align 4
  %t_name.addr = alloca ptr, align 8
  store ptr %readfds_pmd, ptr %readfds_pmd.addr, align 8
  store ptr %writefds_pmd, ptr %writefds_pmd.addr, align 8
  store ptr %exceptfds_pmd, ptr %exceptfds_pmd.addr, align 8
  store ptr %timeout_pmd, ptr %timeout_pmd.addr, align 8
  store i32 %__nfds, ptr %__nfds.addr, align 4
  store ptr %__readfds, ptr %__readfds.addr, align 8
  store ptr %__writefds, ptr %__writefds.addr, align 8
  store ptr %__exceptfds, ptr %__exceptfds.addr, align 8
  store ptr %__timeout, ptr %__timeout.addr, align 8
  store ptr %file_name, ptr %file_name.addr, align 8
  store ptr %func_name, ptr %func_name.addr, align 8
  store i32 %r_line, ptr %r_line.addr, align 4
  store i32 %r_col, ptr %r_col.addr, align 4
  store ptr %r_name, ptr %r_name.addr, align 8
  store i32 %w_line, ptr %w_line.addr, align 4
  store i32 %w_col, ptr %w_col.addr, align 4
  store ptr %w_name, ptr %w_name.addr, align 8
  store i32 %e_line, ptr %e_line.addr, align 4
  store i32 %e_col, ptr %e_col.addr, align 4
  store ptr %e_name, ptr %e_name.addr, align 8
  store i32 %t_line, ptr %t_line.addr, align 4
  store i32 %t_col, ptr %t_col.addr, align 4
  store ptr %t_name, ptr %t_name.addr, align 8
  %0 = load ptr, ptr %readfds_pmd.addr, align 8
  %1 = load ptr, ptr %__readfds.addr, align 8
  %2 = load ptr, ptr %file_name.addr, align 8
  %3 = load ptr, ptr %func_name.addr, align 8
  %4 = load i32, ptr %r_line.addr, align 4
  %5 = load i32, ptr %r_col.addr, align 4
  %6 = load ptr, ptr %r_name.addr, align 8
  %call = call ptr @__RV_check_dpv(ptr noundef %0, ptr noundef %1, i64 noundef 128, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6)
  %7 = load ptr, ptr %writefds_pmd.addr, align 8
  %8 = load ptr, ptr %__writefds.addr, align 8
  %9 = load ptr, ptr %file_name.addr, align 8
  %10 = load ptr, ptr %func_name.addr, align 8
  %11 = load i32, ptr %w_line.addr, align 4
  %12 = load i32, ptr %w_col.addr, align 4
  %13 = load ptr, ptr %w_name.addr, align 8
  %call1 = call ptr @__RV_check_dpv(ptr noundef %7, ptr noundef %8, i64 noundef 128, ptr noundef %9, ptr noundef %10, i32 noundef %11, i32 noundef %12, ptr noundef %13)
  %14 = load ptr, ptr %exceptfds_pmd.addr, align 8
  %15 = load ptr, ptr %__exceptfds.addr, align 8
  %16 = load ptr, ptr %file_name.addr, align 8
  %17 = load ptr, ptr %func_name.addr, align 8
  %18 = load i32, ptr %e_line.addr, align 4
  %19 = load i32, ptr %e_col.addr, align 4
  %20 = load ptr, ptr %e_name.addr, align 8
  %call2 = call ptr @__RV_check_dpv(ptr noundef %14, ptr noundef %15, i64 noundef 128, ptr noundef %16, ptr noundef %17, i32 noundef %18, i32 noundef %19, ptr noundef %20)
  %21 = load ptr, ptr %__timeout.addr, align 8
  %tobool = icmp ne ptr %21, null
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %22 = load ptr, ptr %timeout_pmd.addr, align 8
  %23 = load ptr, ptr %__timeout.addr, align 8
  %24 = load ptr, ptr %file_name.addr, align 8
  %25 = load ptr, ptr %func_name.addr, align 8
  %26 = load i32, ptr %t_line.addr, align 4
  %27 = load i32, ptr %t_col.addr, align 4
  %28 = load ptr, ptr %t_name.addr, align 8
  %call3 = call ptr @__RV_check_dpv(ptr noundef %22, ptr noundef %23, i64 noundef 16, ptr noundef %24, ptr noundef %25, i32 noundef %26, i32 noundef %27, ptr noundef %28)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %29 = load ptr, ptr %readfds_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %29)
  %30 = load ptr, ptr %writefds_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %30)
  %31 = load ptr, ptr %exceptfds_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %31)
  %32 = load ptr, ptr %timeout_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %32)
  %33 = load i32, ptr %__nfds.addr, align 4
  %34 = load ptr, ptr %__readfds.addr, align 8
  %35 = load ptr, ptr %__writefds.addr, align 8
  %36 = load ptr, ptr %__exceptfds.addr, align 8
  %37 = load ptr, ptr %__timeout.addr, align 8
  %call4 = call i32 @select(i32 noundef %33, ptr noundef %34, ptr noundef %35, ptr noundef %36, ptr noundef %37)
  ret i32 %call4
}

declare i32 @select(i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_call_wrapper_by_ptr(ptr noundef %fp, ...) #0 {
entry:
  %fp.addr = alloca ptr, align 8
  %vl = alloca [1 x %struct.__va_list_tag], align 16
  %ret_addr = alloca ptr, align 8
  %ret_pmd = alloca ptr, align 8
  %size = alloca i64, align 8
  %ret_addr29 = alloca ptr, align 8
  %ret_pmd42 = alloca ptr, align 8
  %ptr_pmd = alloca ptr, align 8
  %ptr = alloca ptr, align 8
  %newsize = alloca i32, align 4
  %file_name = alloca ptr, align 8
  %func_name = alloca ptr, align 8
  %p_line = alloca i32, align 4
  %p_col = alloca i32, align 4
  %p_name = alloca ptr, align 8
  %ptr_pmd157 = alloca ptr, align 8
  %ptr170 = alloca ptr, align 8
  %file_name183 = alloca ptr, align 8
  %func_name196 = alloca ptr, align 8
  %p_line209 = alloca i32, align 4
  %p_col222 = alloca i32, align 4
  %p_name235 = alloca ptr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  %arraydecay = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  call void @llvm.va_start(ptr %arraydecay)
  %0 = load ptr, ptr %fp.addr, align 8
  %cmp = icmp eq ptr %0, @malloc
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %arraydecay1 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay1, i32 0, i32 0
  %gp_offset = load i32, ptr %gp_offset_p, align 16
  %fits_in_gp = icmp ule i32 %gp_offset, 40
  br i1 %fits_in_gp, label %vaarg.in_reg, label %vaarg.in_mem

vaarg.in_reg:                                     ; preds = %if.then
  %1 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay1, i32 0, i32 3
  %reg_save_area = load ptr, ptr %1, align 16
  %2 = getelementptr i8, ptr %reg_save_area, i32 %gp_offset
  %3 = add i32 %gp_offset, 8
  store i32 %3, ptr %gp_offset_p, align 16
  br label %vaarg.end

vaarg.in_mem:                                     ; preds = %if.then
  %overflow_arg_area_p = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay1, i32 0, i32 2
  %overflow_arg_area = load ptr, ptr %overflow_arg_area_p, align 8
  %overflow_arg_area.next = getelementptr i8, ptr %overflow_arg_area, i32 8
  store ptr %overflow_arg_area.next, ptr %overflow_arg_area_p, align 8
  br label %vaarg.end

vaarg.end:                                        ; preds = %vaarg.in_mem, %vaarg.in_reg
  %vaarg.addr = phi ptr [ %2, %vaarg.in_reg ], [ %overflow_arg_area, %vaarg.in_mem ]
  %4 = load ptr, ptr %vaarg.addr, align 8
  store ptr %4, ptr %ret_addr, align 8
  %arraydecay2 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p3 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay2, i32 0, i32 0
  %gp_offset4 = load i32, ptr %gp_offset_p3, align 16
  %fits_in_gp5 = icmp ule i32 %gp_offset4, 40
  br i1 %fits_in_gp5, label %vaarg.in_reg6, label %vaarg.in_mem8

vaarg.in_reg6:                                    ; preds = %vaarg.end
  %5 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay2, i32 0, i32 3
  %reg_save_area7 = load ptr, ptr %5, align 16
  %6 = getelementptr i8, ptr %reg_save_area7, i32 %gp_offset4
  %7 = add i32 %gp_offset4, 8
  store i32 %7, ptr %gp_offset_p3, align 16
  br label %vaarg.end12

vaarg.in_mem8:                                    ; preds = %vaarg.end
  %overflow_arg_area_p9 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay2, i32 0, i32 2
  %overflow_arg_area10 = load ptr, ptr %overflow_arg_area_p9, align 8
  %overflow_arg_area.next11 = getelementptr i8, ptr %overflow_arg_area10, i32 8
  store ptr %overflow_arg_area.next11, ptr %overflow_arg_area_p9, align 8
  br label %vaarg.end12

vaarg.end12:                                      ; preds = %vaarg.in_mem8, %vaarg.in_reg6
  %vaarg.addr13 = phi ptr [ %6, %vaarg.in_reg6 ], [ %overflow_arg_area10, %vaarg.in_mem8 ]
  %8 = load ptr, ptr %vaarg.addr13, align 8
  store ptr %8, ptr %ret_pmd, align 8
  %arraydecay14 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p15 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay14, i32 0, i32 0
  %gp_offset16 = load i32, ptr %gp_offset_p15, align 16
  %fits_in_gp17 = icmp ule i32 %gp_offset16, 40
  br i1 %fits_in_gp17, label %vaarg.in_reg18, label %vaarg.in_mem20

vaarg.in_reg18:                                   ; preds = %vaarg.end12
  %9 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay14, i32 0, i32 3
  %reg_save_area19 = load ptr, ptr %9, align 16
  %10 = getelementptr i8, ptr %reg_save_area19, i32 %gp_offset16
  %11 = add i32 %gp_offset16, 8
  store i32 %11, ptr %gp_offset_p15, align 16
  br label %vaarg.end24

vaarg.in_mem20:                                   ; preds = %vaarg.end12
  %overflow_arg_area_p21 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay14, i32 0, i32 2
  %overflow_arg_area22 = load ptr, ptr %overflow_arg_area_p21, align 8
  %overflow_arg_area.next23 = getelementptr i8, ptr %overflow_arg_area22, i32 8
  store ptr %overflow_arg_area.next23, ptr %overflow_arg_area_p21, align 8
  br label %vaarg.end24

vaarg.end24:                                      ; preds = %vaarg.in_mem20, %vaarg.in_reg18
  %vaarg.addr25 = phi ptr [ %10, %vaarg.in_reg18 ], [ %overflow_arg_area22, %vaarg.in_mem20 ]
  %12 = load i64, ptr %vaarg.addr25, align 8
  store i64 %12, ptr %size, align 8
  %arraydecay26 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  call void @llvm.va_end(ptr %arraydecay26)
  %13 = load ptr, ptr %ret_pmd, align 8
  %14 = load i64, ptr %size, align 8
  %call = call ptr @_RV_malloc(ptr noundef %13, i64 noundef %14)
  %15 = load ptr, ptr %ret_addr, align 8
  store ptr %call, ptr %15, align 8
  br label %return

if.end:                                           ; preds = %entry
  %16 = load ptr, ptr %fp.addr, align 8
  %cmp27 = icmp eq ptr %16, @realloc
  br i1 %cmp27, label %if.then28, label %if.end153

if.then28:                                        ; preds = %if.end
  %arraydecay30 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p31 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay30, i32 0, i32 0
  %gp_offset32 = load i32, ptr %gp_offset_p31, align 16
  %fits_in_gp33 = icmp ule i32 %gp_offset32, 40
  br i1 %fits_in_gp33, label %vaarg.in_reg34, label %vaarg.in_mem36

vaarg.in_reg34:                                   ; preds = %if.then28
  %17 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay30, i32 0, i32 3
  %reg_save_area35 = load ptr, ptr %17, align 16
  %18 = getelementptr i8, ptr %reg_save_area35, i32 %gp_offset32
  %19 = add i32 %gp_offset32, 8
  store i32 %19, ptr %gp_offset_p31, align 16
  br label %vaarg.end40

vaarg.in_mem36:                                   ; preds = %if.then28
  %overflow_arg_area_p37 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay30, i32 0, i32 2
  %overflow_arg_area38 = load ptr, ptr %overflow_arg_area_p37, align 8
  %overflow_arg_area.next39 = getelementptr i8, ptr %overflow_arg_area38, i32 8
  store ptr %overflow_arg_area.next39, ptr %overflow_arg_area_p37, align 8
  br label %vaarg.end40

vaarg.end40:                                      ; preds = %vaarg.in_mem36, %vaarg.in_reg34
  %vaarg.addr41 = phi ptr [ %18, %vaarg.in_reg34 ], [ %overflow_arg_area38, %vaarg.in_mem36 ]
  %20 = load ptr, ptr %vaarg.addr41, align 8
  store ptr %20, ptr %ret_addr29, align 8
  %arraydecay43 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p44 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay43, i32 0, i32 0
  %gp_offset45 = load i32, ptr %gp_offset_p44, align 16
  %fits_in_gp46 = icmp ule i32 %gp_offset45, 40
  br i1 %fits_in_gp46, label %vaarg.in_reg47, label %vaarg.in_mem49

vaarg.in_reg47:                                   ; preds = %vaarg.end40
  %21 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay43, i32 0, i32 3
  %reg_save_area48 = load ptr, ptr %21, align 16
  %22 = getelementptr i8, ptr %reg_save_area48, i32 %gp_offset45
  %23 = add i32 %gp_offset45, 8
  store i32 %23, ptr %gp_offset_p44, align 16
  br label %vaarg.end53

vaarg.in_mem49:                                   ; preds = %vaarg.end40
  %overflow_arg_area_p50 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay43, i32 0, i32 2
  %overflow_arg_area51 = load ptr, ptr %overflow_arg_area_p50, align 8
  %overflow_arg_area.next52 = getelementptr i8, ptr %overflow_arg_area51, i32 8
  store ptr %overflow_arg_area.next52, ptr %overflow_arg_area_p50, align 8
  br label %vaarg.end53

vaarg.end53:                                      ; preds = %vaarg.in_mem49, %vaarg.in_reg47
  %vaarg.addr54 = phi ptr [ %22, %vaarg.in_reg47 ], [ %overflow_arg_area51, %vaarg.in_mem49 ]
  %24 = load ptr, ptr %vaarg.addr54, align 8
  store ptr %24, ptr %ret_pmd42, align 8
  %arraydecay55 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p56 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay55, i32 0, i32 0
  %gp_offset57 = load i32, ptr %gp_offset_p56, align 16
  %fits_in_gp58 = icmp ule i32 %gp_offset57, 40
  br i1 %fits_in_gp58, label %vaarg.in_reg59, label %vaarg.in_mem61

vaarg.in_reg59:                                   ; preds = %vaarg.end53
  %25 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay55, i32 0, i32 3
  %reg_save_area60 = load ptr, ptr %25, align 16
  %26 = getelementptr i8, ptr %reg_save_area60, i32 %gp_offset57
  %27 = add i32 %gp_offset57, 8
  store i32 %27, ptr %gp_offset_p56, align 16
  br label %vaarg.end65

vaarg.in_mem61:                                   ; preds = %vaarg.end53
  %overflow_arg_area_p62 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay55, i32 0, i32 2
  %overflow_arg_area63 = load ptr, ptr %overflow_arg_area_p62, align 8
  %overflow_arg_area.next64 = getelementptr i8, ptr %overflow_arg_area63, i32 8
  store ptr %overflow_arg_area.next64, ptr %overflow_arg_area_p62, align 8
  br label %vaarg.end65

vaarg.end65:                                      ; preds = %vaarg.in_mem61, %vaarg.in_reg59
  %vaarg.addr66 = phi ptr [ %26, %vaarg.in_reg59 ], [ %overflow_arg_area63, %vaarg.in_mem61 ]
  %28 = load ptr, ptr %vaarg.addr66, align 8
  store ptr %28, ptr %ptr_pmd, align 8
  %arraydecay67 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p68 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay67, i32 0, i32 0
  %gp_offset69 = load i32, ptr %gp_offset_p68, align 16
  %fits_in_gp70 = icmp ule i32 %gp_offset69, 40
  br i1 %fits_in_gp70, label %vaarg.in_reg71, label %vaarg.in_mem73

vaarg.in_reg71:                                   ; preds = %vaarg.end65
  %29 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay67, i32 0, i32 3
  %reg_save_area72 = load ptr, ptr %29, align 16
  %30 = getelementptr i8, ptr %reg_save_area72, i32 %gp_offset69
  %31 = add i32 %gp_offset69, 8
  store i32 %31, ptr %gp_offset_p68, align 16
  br label %vaarg.end77

vaarg.in_mem73:                                   ; preds = %vaarg.end65
  %overflow_arg_area_p74 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay67, i32 0, i32 2
  %overflow_arg_area75 = load ptr, ptr %overflow_arg_area_p74, align 8
  %overflow_arg_area.next76 = getelementptr i8, ptr %overflow_arg_area75, i32 8
  store ptr %overflow_arg_area.next76, ptr %overflow_arg_area_p74, align 8
  br label %vaarg.end77

vaarg.end77:                                      ; preds = %vaarg.in_mem73, %vaarg.in_reg71
  %vaarg.addr78 = phi ptr [ %30, %vaarg.in_reg71 ], [ %overflow_arg_area75, %vaarg.in_mem73 ]
  %32 = load ptr, ptr %vaarg.addr78, align 8
  store ptr %32, ptr %ptr, align 8
  %arraydecay79 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p80 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay79, i32 0, i32 0
  %gp_offset81 = load i32, ptr %gp_offset_p80, align 16
  %fits_in_gp82 = icmp ule i32 %gp_offset81, 40
  br i1 %fits_in_gp82, label %vaarg.in_reg83, label %vaarg.in_mem85

vaarg.in_reg83:                                   ; preds = %vaarg.end77
  %33 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay79, i32 0, i32 3
  %reg_save_area84 = load ptr, ptr %33, align 16
  %34 = getelementptr i8, ptr %reg_save_area84, i32 %gp_offset81
  %35 = add i32 %gp_offset81, 8
  store i32 %35, ptr %gp_offset_p80, align 16
  br label %vaarg.end89

vaarg.in_mem85:                                   ; preds = %vaarg.end77
  %overflow_arg_area_p86 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay79, i32 0, i32 2
  %overflow_arg_area87 = load ptr, ptr %overflow_arg_area_p86, align 8
  %overflow_arg_area.next88 = getelementptr i8, ptr %overflow_arg_area87, i32 8
  store ptr %overflow_arg_area.next88, ptr %overflow_arg_area_p86, align 8
  br label %vaarg.end89

vaarg.end89:                                      ; preds = %vaarg.in_mem85, %vaarg.in_reg83
  %vaarg.addr90 = phi ptr [ %34, %vaarg.in_reg83 ], [ %overflow_arg_area87, %vaarg.in_mem85 ]
  %36 = load i32, ptr %vaarg.addr90, align 4
  store i32 %36, ptr %newsize, align 4
  %arraydecay91 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p92 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay91, i32 0, i32 0
  %gp_offset93 = load i32, ptr %gp_offset_p92, align 16
  %fits_in_gp94 = icmp ule i32 %gp_offset93, 40
  br i1 %fits_in_gp94, label %vaarg.in_reg95, label %vaarg.in_mem97

vaarg.in_reg95:                                   ; preds = %vaarg.end89
  %37 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay91, i32 0, i32 3
  %reg_save_area96 = load ptr, ptr %37, align 16
  %38 = getelementptr i8, ptr %reg_save_area96, i32 %gp_offset93
  %39 = add i32 %gp_offset93, 8
  store i32 %39, ptr %gp_offset_p92, align 16
  br label %vaarg.end101

vaarg.in_mem97:                                   ; preds = %vaarg.end89
  %overflow_arg_area_p98 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay91, i32 0, i32 2
  %overflow_arg_area99 = load ptr, ptr %overflow_arg_area_p98, align 8
  %overflow_arg_area.next100 = getelementptr i8, ptr %overflow_arg_area99, i32 8
  store ptr %overflow_arg_area.next100, ptr %overflow_arg_area_p98, align 8
  br label %vaarg.end101

vaarg.end101:                                     ; preds = %vaarg.in_mem97, %vaarg.in_reg95
  %vaarg.addr102 = phi ptr [ %38, %vaarg.in_reg95 ], [ %overflow_arg_area99, %vaarg.in_mem97 ]
  %40 = load ptr, ptr %vaarg.addr102, align 8
  store ptr %40, ptr %file_name, align 8
  %arraydecay103 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p104 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay103, i32 0, i32 0
  %gp_offset105 = load i32, ptr %gp_offset_p104, align 16
  %fits_in_gp106 = icmp ule i32 %gp_offset105, 40
  br i1 %fits_in_gp106, label %vaarg.in_reg107, label %vaarg.in_mem109

vaarg.in_reg107:                                  ; preds = %vaarg.end101
  %41 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay103, i32 0, i32 3
  %reg_save_area108 = load ptr, ptr %41, align 16
  %42 = getelementptr i8, ptr %reg_save_area108, i32 %gp_offset105
  %43 = add i32 %gp_offset105, 8
  store i32 %43, ptr %gp_offset_p104, align 16
  br label %vaarg.end113

vaarg.in_mem109:                                  ; preds = %vaarg.end101
  %overflow_arg_area_p110 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay103, i32 0, i32 2
  %overflow_arg_area111 = load ptr, ptr %overflow_arg_area_p110, align 8
  %overflow_arg_area.next112 = getelementptr i8, ptr %overflow_arg_area111, i32 8
  store ptr %overflow_arg_area.next112, ptr %overflow_arg_area_p110, align 8
  br label %vaarg.end113

vaarg.end113:                                     ; preds = %vaarg.in_mem109, %vaarg.in_reg107
  %vaarg.addr114 = phi ptr [ %42, %vaarg.in_reg107 ], [ %overflow_arg_area111, %vaarg.in_mem109 ]
  %44 = load ptr, ptr %vaarg.addr114, align 8
  store ptr %44, ptr %func_name, align 8
  %arraydecay115 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p116 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay115, i32 0, i32 0
  %gp_offset117 = load i32, ptr %gp_offset_p116, align 16
  %fits_in_gp118 = icmp ule i32 %gp_offset117, 40
  br i1 %fits_in_gp118, label %vaarg.in_reg119, label %vaarg.in_mem121

vaarg.in_reg119:                                  ; preds = %vaarg.end113
  %45 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay115, i32 0, i32 3
  %reg_save_area120 = load ptr, ptr %45, align 16
  %46 = getelementptr i8, ptr %reg_save_area120, i32 %gp_offset117
  %47 = add i32 %gp_offset117, 8
  store i32 %47, ptr %gp_offset_p116, align 16
  br label %vaarg.end125

vaarg.in_mem121:                                  ; preds = %vaarg.end113
  %overflow_arg_area_p122 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay115, i32 0, i32 2
  %overflow_arg_area123 = load ptr, ptr %overflow_arg_area_p122, align 8
  %overflow_arg_area.next124 = getelementptr i8, ptr %overflow_arg_area123, i32 8
  store ptr %overflow_arg_area.next124, ptr %overflow_arg_area_p122, align 8
  br label %vaarg.end125

vaarg.end125:                                     ; preds = %vaarg.in_mem121, %vaarg.in_reg119
  %vaarg.addr126 = phi ptr [ %46, %vaarg.in_reg119 ], [ %overflow_arg_area123, %vaarg.in_mem121 ]
  %48 = load i32, ptr %vaarg.addr126, align 4
  store i32 %48, ptr %p_line, align 4
  %arraydecay127 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p128 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay127, i32 0, i32 0
  %gp_offset129 = load i32, ptr %gp_offset_p128, align 16
  %fits_in_gp130 = icmp ule i32 %gp_offset129, 40
  br i1 %fits_in_gp130, label %vaarg.in_reg131, label %vaarg.in_mem133

vaarg.in_reg131:                                  ; preds = %vaarg.end125
  %49 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay127, i32 0, i32 3
  %reg_save_area132 = load ptr, ptr %49, align 16
  %50 = getelementptr i8, ptr %reg_save_area132, i32 %gp_offset129
  %51 = add i32 %gp_offset129, 8
  store i32 %51, ptr %gp_offset_p128, align 16
  br label %vaarg.end137

vaarg.in_mem133:                                  ; preds = %vaarg.end125
  %overflow_arg_area_p134 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay127, i32 0, i32 2
  %overflow_arg_area135 = load ptr, ptr %overflow_arg_area_p134, align 8
  %overflow_arg_area.next136 = getelementptr i8, ptr %overflow_arg_area135, i32 8
  store ptr %overflow_arg_area.next136, ptr %overflow_arg_area_p134, align 8
  br label %vaarg.end137

vaarg.end137:                                     ; preds = %vaarg.in_mem133, %vaarg.in_reg131
  %vaarg.addr138 = phi ptr [ %50, %vaarg.in_reg131 ], [ %overflow_arg_area135, %vaarg.in_mem133 ]
  %52 = load i32, ptr %vaarg.addr138, align 4
  store i32 %52, ptr %p_col, align 4
  %arraydecay139 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p140 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay139, i32 0, i32 0
  %gp_offset141 = load i32, ptr %gp_offset_p140, align 16
  %fits_in_gp142 = icmp ule i32 %gp_offset141, 40
  br i1 %fits_in_gp142, label %vaarg.in_reg143, label %vaarg.in_mem145

vaarg.in_reg143:                                  ; preds = %vaarg.end137
  %53 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay139, i32 0, i32 3
  %reg_save_area144 = load ptr, ptr %53, align 16
  %54 = getelementptr i8, ptr %reg_save_area144, i32 %gp_offset141
  %55 = add i32 %gp_offset141, 8
  store i32 %55, ptr %gp_offset_p140, align 16
  br label %vaarg.end149

vaarg.in_mem145:                                  ; preds = %vaarg.end137
  %overflow_arg_area_p146 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay139, i32 0, i32 2
  %overflow_arg_area147 = load ptr, ptr %overflow_arg_area_p146, align 8
  %overflow_arg_area.next148 = getelementptr i8, ptr %overflow_arg_area147, i32 8
  store ptr %overflow_arg_area.next148, ptr %overflow_arg_area_p146, align 8
  br label %vaarg.end149

vaarg.end149:                                     ; preds = %vaarg.in_mem145, %vaarg.in_reg143
  %vaarg.addr150 = phi ptr [ %54, %vaarg.in_reg143 ], [ %overflow_arg_area147, %vaarg.in_mem145 ]
  %56 = load ptr, ptr %vaarg.addr150, align 8
  store ptr %56, ptr %p_name, align 8
  %arraydecay151 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  call void @llvm.va_end(ptr %arraydecay151)
  %57 = load ptr, ptr %ret_pmd42, align 8
  %58 = load ptr, ptr %ptr_pmd, align 8
  %59 = load ptr, ptr %ptr, align 8
  %60 = load i32, ptr %newsize, align 4
  %conv = zext i32 %60 to i64
  %61 = load ptr, ptr %file_name, align 8
  %62 = load ptr, ptr %func_name, align 8
  %63 = load i32, ptr %p_line, align 4
  %64 = load i32, ptr %p_col, align 4
  %65 = load ptr, ptr %p_name, align 8
  %call152 = call ptr @_RV_realloc(ptr noundef %57, ptr noundef %58, ptr noundef %59, i64 noundef %conv, ptr noundef %61, ptr noundef %62, i32 noundef %63, i32 noundef %64, ptr noundef %65)
  %66 = load ptr, ptr %ret_addr29, align 8
  store ptr %call152, ptr %66, align 8
  br label %return

if.end153:                                        ; preds = %if.end
  %67 = load ptr, ptr %fp.addr, align 8
  %cmp154 = icmp eq ptr %67, @free
  br i1 %cmp154, label %if.then156, label %if.end249

if.then156:                                       ; preds = %if.end153
  %arraydecay158 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p159 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay158, i32 0, i32 0
  %gp_offset160 = load i32, ptr %gp_offset_p159, align 16
  %fits_in_gp161 = icmp ule i32 %gp_offset160, 40
  br i1 %fits_in_gp161, label %vaarg.in_reg162, label %vaarg.in_mem164

vaarg.in_reg162:                                  ; preds = %if.then156
  %68 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay158, i32 0, i32 3
  %reg_save_area163 = load ptr, ptr %68, align 16
  %69 = getelementptr i8, ptr %reg_save_area163, i32 %gp_offset160
  %70 = add i32 %gp_offset160, 8
  store i32 %70, ptr %gp_offset_p159, align 16
  br label %vaarg.end168

vaarg.in_mem164:                                  ; preds = %if.then156
  %overflow_arg_area_p165 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay158, i32 0, i32 2
  %overflow_arg_area166 = load ptr, ptr %overflow_arg_area_p165, align 8
  %overflow_arg_area.next167 = getelementptr i8, ptr %overflow_arg_area166, i32 8
  store ptr %overflow_arg_area.next167, ptr %overflow_arg_area_p165, align 8
  br label %vaarg.end168

vaarg.end168:                                     ; preds = %vaarg.in_mem164, %vaarg.in_reg162
  %vaarg.addr169 = phi ptr [ %69, %vaarg.in_reg162 ], [ %overflow_arg_area166, %vaarg.in_mem164 ]
  %71 = load ptr, ptr %vaarg.addr169, align 8
  store ptr %71, ptr %ptr_pmd157, align 8
  %arraydecay171 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p172 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay171, i32 0, i32 0
  %gp_offset173 = load i32, ptr %gp_offset_p172, align 16
  %fits_in_gp174 = icmp ule i32 %gp_offset173, 40
  br i1 %fits_in_gp174, label %vaarg.in_reg175, label %vaarg.in_mem177

vaarg.in_reg175:                                  ; preds = %vaarg.end168
  %72 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay171, i32 0, i32 3
  %reg_save_area176 = load ptr, ptr %72, align 16
  %73 = getelementptr i8, ptr %reg_save_area176, i32 %gp_offset173
  %74 = add i32 %gp_offset173, 8
  store i32 %74, ptr %gp_offset_p172, align 16
  br label %vaarg.end181

vaarg.in_mem177:                                  ; preds = %vaarg.end168
  %overflow_arg_area_p178 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay171, i32 0, i32 2
  %overflow_arg_area179 = load ptr, ptr %overflow_arg_area_p178, align 8
  %overflow_arg_area.next180 = getelementptr i8, ptr %overflow_arg_area179, i32 8
  store ptr %overflow_arg_area.next180, ptr %overflow_arg_area_p178, align 8
  br label %vaarg.end181

vaarg.end181:                                     ; preds = %vaarg.in_mem177, %vaarg.in_reg175
  %vaarg.addr182 = phi ptr [ %73, %vaarg.in_reg175 ], [ %overflow_arg_area179, %vaarg.in_mem177 ]
  %75 = load ptr, ptr %vaarg.addr182, align 8
  store ptr %75, ptr %ptr170, align 8
  %arraydecay184 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p185 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay184, i32 0, i32 0
  %gp_offset186 = load i32, ptr %gp_offset_p185, align 16
  %fits_in_gp187 = icmp ule i32 %gp_offset186, 40
  br i1 %fits_in_gp187, label %vaarg.in_reg188, label %vaarg.in_mem190

vaarg.in_reg188:                                  ; preds = %vaarg.end181
  %76 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay184, i32 0, i32 3
  %reg_save_area189 = load ptr, ptr %76, align 16
  %77 = getelementptr i8, ptr %reg_save_area189, i32 %gp_offset186
  %78 = add i32 %gp_offset186, 8
  store i32 %78, ptr %gp_offset_p185, align 16
  br label %vaarg.end194

vaarg.in_mem190:                                  ; preds = %vaarg.end181
  %overflow_arg_area_p191 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay184, i32 0, i32 2
  %overflow_arg_area192 = load ptr, ptr %overflow_arg_area_p191, align 8
  %overflow_arg_area.next193 = getelementptr i8, ptr %overflow_arg_area192, i32 8
  store ptr %overflow_arg_area.next193, ptr %overflow_arg_area_p191, align 8
  br label %vaarg.end194

vaarg.end194:                                     ; preds = %vaarg.in_mem190, %vaarg.in_reg188
  %vaarg.addr195 = phi ptr [ %77, %vaarg.in_reg188 ], [ %overflow_arg_area192, %vaarg.in_mem190 ]
  %79 = load ptr, ptr %vaarg.addr195, align 8
  store ptr %79, ptr %file_name183, align 8
  %arraydecay197 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p198 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay197, i32 0, i32 0
  %gp_offset199 = load i32, ptr %gp_offset_p198, align 16
  %fits_in_gp200 = icmp ule i32 %gp_offset199, 40
  br i1 %fits_in_gp200, label %vaarg.in_reg201, label %vaarg.in_mem203

vaarg.in_reg201:                                  ; preds = %vaarg.end194
  %80 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay197, i32 0, i32 3
  %reg_save_area202 = load ptr, ptr %80, align 16
  %81 = getelementptr i8, ptr %reg_save_area202, i32 %gp_offset199
  %82 = add i32 %gp_offset199, 8
  store i32 %82, ptr %gp_offset_p198, align 16
  br label %vaarg.end207

vaarg.in_mem203:                                  ; preds = %vaarg.end194
  %overflow_arg_area_p204 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay197, i32 0, i32 2
  %overflow_arg_area205 = load ptr, ptr %overflow_arg_area_p204, align 8
  %overflow_arg_area.next206 = getelementptr i8, ptr %overflow_arg_area205, i32 8
  store ptr %overflow_arg_area.next206, ptr %overflow_arg_area_p204, align 8
  br label %vaarg.end207

vaarg.end207:                                     ; preds = %vaarg.in_mem203, %vaarg.in_reg201
  %vaarg.addr208 = phi ptr [ %81, %vaarg.in_reg201 ], [ %overflow_arg_area205, %vaarg.in_mem203 ]
  %83 = load ptr, ptr %vaarg.addr208, align 8
  store ptr %83, ptr %func_name196, align 8
  %arraydecay210 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p211 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay210, i32 0, i32 0
  %gp_offset212 = load i32, ptr %gp_offset_p211, align 16
  %fits_in_gp213 = icmp ule i32 %gp_offset212, 40
  br i1 %fits_in_gp213, label %vaarg.in_reg214, label %vaarg.in_mem216

vaarg.in_reg214:                                  ; preds = %vaarg.end207
  %84 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay210, i32 0, i32 3
  %reg_save_area215 = load ptr, ptr %84, align 16
  %85 = getelementptr i8, ptr %reg_save_area215, i32 %gp_offset212
  %86 = add i32 %gp_offset212, 8
  store i32 %86, ptr %gp_offset_p211, align 16
  br label %vaarg.end220

vaarg.in_mem216:                                  ; preds = %vaarg.end207
  %overflow_arg_area_p217 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay210, i32 0, i32 2
  %overflow_arg_area218 = load ptr, ptr %overflow_arg_area_p217, align 8
  %overflow_arg_area.next219 = getelementptr i8, ptr %overflow_arg_area218, i32 8
  store ptr %overflow_arg_area.next219, ptr %overflow_arg_area_p217, align 8
  br label %vaarg.end220

vaarg.end220:                                     ; preds = %vaarg.in_mem216, %vaarg.in_reg214
  %vaarg.addr221 = phi ptr [ %85, %vaarg.in_reg214 ], [ %overflow_arg_area218, %vaarg.in_mem216 ]
  %87 = load i32, ptr %vaarg.addr221, align 4
  store i32 %87, ptr %p_line209, align 4
  %arraydecay223 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p224 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay223, i32 0, i32 0
  %gp_offset225 = load i32, ptr %gp_offset_p224, align 16
  %fits_in_gp226 = icmp ule i32 %gp_offset225, 40
  br i1 %fits_in_gp226, label %vaarg.in_reg227, label %vaarg.in_mem229

vaarg.in_reg227:                                  ; preds = %vaarg.end220
  %88 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay223, i32 0, i32 3
  %reg_save_area228 = load ptr, ptr %88, align 16
  %89 = getelementptr i8, ptr %reg_save_area228, i32 %gp_offset225
  %90 = add i32 %gp_offset225, 8
  store i32 %90, ptr %gp_offset_p224, align 16
  br label %vaarg.end233

vaarg.in_mem229:                                  ; preds = %vaarg.end220
  %overflow_arg_area_p230 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay223, i32 0, i32 2
  %overflow_arg_area231 = load ptr, ptr %overflow_arg_area_p230, align 8
  %overflow_arg_area.next232 = getelementptr i8, ptr %overflow_arg_area231, i32 8
  store ptr %overflow_arg_area.next232, ptr %overflow_arg_area_p230, align 8
  br label %vaarg.end233

vaarg.end233:                                     ; preds = %vaarg.in_mem229, %vaarg.in_reg227
  %vaarg.addr234 = phi ptr [ %89, %vaarg.in_reg227 ], [ %overflow_arg_area231, %vaarg.in_mem229 ]
  %91 = load i32, ptr %vaarg.addr234, align 4
  store i32 %91, ptr %p_col222, align 4
  %arraydecay236 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  %gp_offset_p237 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay236, i32 0, i32 0
  %gp_offset238 = load i32, ptr %gp_offset_p237, align 16
  %fits_in_gp239 = icmp ule i32 %gp_offset238, 40
  br i1 %fits_in_gp239, label %vaarg.in_reg240, label %vaarg.in_mem242

vaarg.in_reg240:                                  ; preds = %vaarg.end233
  %92 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay236, i32 0, i32 3
  %reg_save_area241 = load ptr, ptr %92, align 16
  %93 = getelementptr i8, ptr %reg_save_area241, i32 %gp_offset238
  %94 = add i32 %gp_offset238, 8
  store i32 %94, ptr %gp_offset_p237, align 16
  br label %vaarg.end246

vaarg.in_mem242:                                  ; preds = %vaarg.end233
  %overflow_arg_area_p243 = getelementptr inbounds %struct.__va_list_tag, ptr %arraydecay236, i32 0, i32 2
  %overflow_arg_area244 = load ptr, ptr %overflow_arg_area_p243, align 8
  %overflow_arg_area.next245 = getelementptr i8, ptr %overflow_arg_area244, i32 8
  store ptr %overflow_arg_area.next245, ptr %overflow_arg_area_p243, align 8
  br label %vaarg.end246

vaarg.end246:                                     ; preds = %vaarg.in_mem242, %vaarg.in_reg240
  %vaarg.addr247 = phi ptr [ %93, %vaarg.in_reg240 ], [ %overflow_arg_area244, %vaarg.in_mem242 ]
  %95 = load ptr, ptr %vaarg.addr247, align 8
  store ptr %95, ptr %p_name235, align 8
  %arraydecay248 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %vl, i64 0, i64 0
  call void @llvm.va_end(ptr %arraydecay248)
  %96 = load ptr, ptr %ptr_pmd157, align 8
  %97 = load ptr, ptr %ptr170, align 8
  %98 = load ptr, ptr %file_name183, align 8
  %99 = load ptr, ptr %func_name196, align 8
  %100 = load i32, ptr %p_line209, align 4
  %101 = load i32, ptr %p_col222, align 4
  %102 = load ptr, ptr %p_name235, align 8
  call void @_RV_free(ptr noundef %96, ptr noundef %97, ptr noundef %98, ptr noundef %99, i32 noundef %100, i32 noundef %101, ptr noundef %102)
  br label %return

if.end249:                                        ; preds = %if.end153
  %103 = load ptr, ptr @stderr, align 8
  %104 = load ptr, ptr %fp.addr, align 8
  %call250 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %103, ptr noundef @.str.29, ptr noundef %104)
  call void @abort() #13
  unreachable

return:                                           ; preds = %vaarg.end246, %vaarg.end149, %vaarg.end24
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #8

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #8

; Function Attrs: noreturn nounwind
declare void @abort() #4

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @__RV_has_wrapper(ptr noundef %fp) #0 {
entry:
  %retval = alloca i32, align 4
  %fp.addr = alloca ptr, align 8
  store ptr %fp, ptr %fp.addr, align 8
  %0 = load ptr, ptr %fp.addr, align 8
  %cmp = icmp eq ptr %0, @atexit
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %1 = load ptr, ptr %fp.addr, align 8
  %cmp1 = icmp eq ptr %1, @atof
  br i1 %cmp1, label %if.then, label %lor.lhs.false2

lor.lhs.false2:                                   ; preds = %lor.lhs.false
  %2 = load ptr, ptr %fp.addr, align 8
  %cmp3 = icmp eq ptr %2, @atoi
  br i1 %cmp3, label %if.then, label %lor.lhs.false4

lor.lhs.false4:                                   ; preds = %lor.lhs.false2
  %3 = load ptr, ptr %fp.addr, align 8
  %cmp5 = icmp eq ptr %3, @atol
  br i1 %cmp5, label %if.then, label %lor.lhs.false6

lor.lhs.false6:                                   ; preds = %lor.lhs.false4
  %4 = load ptr, ptr %fp.addr, align 8
  %cmp7 = icmp eq ptr %4, @bsearch
  br i1 %cmp7, label %if.then, label %lor.lhs.false8

lor.lhs.false8:                                   ; preds = %lor.lhs.false6
  %5 = load ptr, ptr %fp.addr, align 8
  %cmp9 = icmp eq ptr %5, @calloc
  br i1 %cmp9, label %if.then, label %lor.lhs.false10

lor.lhs.false10:                                  ; preds = %lor.lhs.false8
  %6 = load ptr, ptr %fp.addr, align 8
  %cmp11 = icmp eq ptr %6, @clearerr
  br i1 %cmp11, label %if.then, label %lor.lhs.false12

lor.lhs.false12:                                  ; preds = %lor.lhs.false10
  %7 = load ptr, ptr %fp.addr, align 8
  %cmp13 = icmp eq ptr %7, @fclose
  br i1 %cmp13, label %if.then, label %lor.lhs.false14

lor.lhs.false14:                                  ; preds = %lor.lhs.false12
  %8 = load ptr, ptr %fp.addr, align 8
  %cmp15 = icmp eq ptr %8, @feof
  br i1 %cmp15, label %if.then, label %lor.lhs.false16

lor.lhs.false16:                                  ; preds = %lor.lhs.false14
  %9 = load ptr, ptr %fp.addr, align 8
  %cmp17 = icmp eq ptr %9, @ferror
  br i1 %cmp17, label %if.then, label %lor.lhs.false18

lor.lhs.false18:                                  ; preds = %lor.lhs.false16
  %10 = load ptr, ptr %fp.addr, align 8
  %cmp19 = icmp eq ptr %10, @fflush
  br i1 %cmp19, label %if.then, label %lor.lhs.false20

lor.lhs.false20:                                  ; preds = %lor.lhs.false18
  %11 = load ptr, ptr %fp.addr, align 8
  %cmp21 = icmp eq ptr %11, @fgetc
  br i1 %cmp21, label %if.then, label %lor.lhs.false22

lor.lhs.false22:                                  ; preds = %lor.lhs.false20
  %12 = load ptr, ptr %fp.addr, align 8
  %cmp23 = icmp eq ptr %12, @fgetpos
  br i1 %cmp23, label %if.then, label %lor.lhs.false24

lor.lhs.false24:                                  ; preds = %lor.lhs.false22
  %13 = load ptr, ptr %fp.addr, align 8
  %cmp25 = icmp eq ptr %13, @fgets
  br i1 %cmp25, label %if.then, label %lor.lhs.false26

lor.lhs.false26:                                  ; preds = %lor.lhs.false24
  %14 = load ptr, ptr %fp.addr, align 8
  %cmp27 = icmp eq ptr %14, @fopen
  br i1 %cmp27, label %if.then, label %lor.lhs.false28

lor.lhs.false28:                                  ; preds = %lor.lhs.false26
  %15 = load ptr, ptr %fp.addr, align 8
  %cmp29 = icmp eq ptr %15, @fprintf
  br i1 %cmp29, label %if.then, label %lor.lhs.false30

lor.lhs.false30:                                  ; preds = %lor.lhs.false28
  %16 = load ptr, ptr %fp.addr, align 8
  %cmp31 = icmp eq ptr %16, @fputc
  br i1 %cmp31, label %if.then, label %lor.lhs.false32

lor.lhs.false32:                                  ; preds = %lor.lhs.false30
  %17 = load ptr, ptr %fp.addr, align 8
  %cmp33 = icmp eq ptr %17, @fputs
  br i1 %cmp33, label %if.then, label %lor.lhs.false34

lor.lhs.false34:                                  ; preds = %lor.lhs.false32
  %18 = load ptr, ptr %fp.addr, align 8
  %cmp35 = icmp eq ptr %18, @fread
  br i1 %cmp35, label %if.then, label %lor.lhs.false36

lor.lhs.false36:                                  ; preds = %lor.lhs.false34
  %19 = load ptr, ptr %fp.addr, align 8
  %cmp37 = icmp eq ptr %19, @free
  br i1 %cmp37, label %if.then, label %lor.lhs.false38

lor.lhs.false38:                                  ; preds = %lor.lhs.false36
  %20 = load ptr, ptr %fp.addr, align 8
  %cmp39 = icmp eq ptr %20, @freopen
  br i1 %cmp39, label %if.then, label %lor.lhs.false40

lor.lhs.false40:                                  ; preds = %lor.lhs.false38
  %21 = load ptr, ptr %fp.addr, align 8
  %cmp41 = icmp eq ptr %21, @__isoc99_fscanf
  br i1 %cmp41, label %if.then, label %lor.lhs.false42

lor.lhs.false42:                                  ; preds = %lor.lhs.false40
  %22 = load ptr, ptr %fp.addr, align 8
  %cmp43 = icmp eq ptr %22, @fseek
  br i1 %cmp43, label %if.then, label %lor.lhs.false44

lor.lhs.false44:                                  ; preds = %lor.lhs.false42
  %23 = load ptr, ptr %fp.addr, align 8
  %cmp45 = icmp eq ptr %23, @fsetpos
  br i1 %cmp45, label %if.then, label %lor.lhs.false46

lor.lhs.false46:                                  ; preds = %lor.lhs.false44
  %24 = load ptr, ptr %fp.addr, align 8
  %cmp47 = icmp eq ptr %24, @ftell
  br i1 %cmp47, label %if.then, label %lor.lhs.false48

lor.lhs.false48:                                  ; preds = %lor.lhs.false46
  %25 = load ptr, ptr %fp.addr, align 8
  %cmp49 = icmp eq ptr %25, @fwrite
  br i1 %cmp49, label %if.then, label %lor.lhs.false50

lor.lhs.false50:                                  ; preds = %lor.lhs.false48
  %26 = load ptr, ptr %fp.addr, align 8
  %cmp51 = icmp eq ptr %26, @getc
  br i1 %cmp51, label %if.then, label %lor.lhs.false52

lor.lhs.false52:                                  ; preds = %lor.lhs.false50
  %27 = load ptr, ptr %fp.addr, align 8
  %cmp53 = icmp eq ptr %27, @getenv
  br i1 %cmp53, label %if.then, label %lor.lhs.false54

lor.lhs.false54:                                  ; preds = %lor.lhs.false52
  %28 = load ptr, ptr %fp.addr, align 8
  %cmp55 = icmp eq ptr %28, @malloc
  br i1 %cmp55, label %if.then, label %lor.lhs.false56

lor.lhs.false56:                                  ; preds = %lor.lhs.false54
  %29 = load ptr, ptr %fp.addr, align 8
  %cmp57 = icmp eq ptr %29, @mblen
  br i1 %cmp57, label %if.then, label %lor.lhs.false58

lor.lhs.false58:                                  ; preds = %lor.lhs.false56
  %30 = load ptr, ptr %fp.addr, align 8
  %cmp59 = icmp eq ptr %30, @mbstowcs
  br i1 %cmp59, label %if.then, label %lor.lhs.false60

lor.lhs.false60:                                  ; preds = %lor.lhs.false58
  %31 = load ptr, ptr %fp.addr, align 8
  %cmp61 = icmp eq ptr %31, @mbtowc
  br i1 %cmp61, label %if.then, label %lor.lhs.false62

lor.lhs.false62:                                  ; preds = %lor.lhs.false60
  %32 = load ptr, ptr %fp.addr, align 8
  %cmp63 = icmp eq ptr %32, @perror
  br i1 %cmp63, label %if.then, label %lor.lhs.false64

lor.lhs.false64:                                  ; preds = %lor.lhs.false62
  %33 = load ptr, ptr %fp.addr, align 8
  %cmp65 = icmp eq ptr %33, @printf
  br i1 %cmp65, label %if.then, label %lor.lhs.false66

lor.lhs.false66:                                  ; preds = %lor.lhs.false64
  %34 = load ptr, ptr %fp.addr, align 8
  %cmp67 = icmp eq ptr %34, @putc
  br i1 %cmp67, label %if.then, label %lor.lhs.false68

lor.lhs.false68:                                  ; preds = %lor.lhs.false66
  %35 = load ptr, ptr %fp.addr, align 8
  %cmp69 = icmp eq ptr %35, @puts
  br i1 %cmp69, label %if.then, label %lor.lhs.false70

lor.lhs.false70:                                  ; preds = %lor.lhs.false68
  %36 = load ptr, ptr %fp.addr, align 8
  %cmp71 = icmp eq ptr %36, @qsort
  br i1 %cmp71, label %if.then, label %lor.lhs.false72

lor.lhs.false72:                                  ; preds = %lor.lhs.false70
  %37 = load ptr, ptr %fp.addr, align 8
  %cmp73 = icmp eq ptr %37, @realloc
  br i1 %cmp73, label %if.then, label %lor.lhs.false74

lor.lhs.false74:                                  ; preds = %lor.lhs.false72
  %38 = load ptr, ptr %fp.addr, align 8
  %cmp75 = icmp eq ptr %38, @remove
  br i1 %cmp75, label %if.then, label %lor.lhs.false76

lor.lhs.false76:                                  ; preds = %lor.lhs.false74
  %39 = load ptr, ptr %fp.addr, align 8
  %cmp77 = icmp eq ptr %39, @rename
  br i1 %cmp77, label %if.then, label %lor.lhs.false78

lor.lhs.false78:                                  ; preds = %lor.lhs.false76
  %40 = load ptr, ptr %fp.addr, align 8
  %cmp79 = icmp eq ptr %40, @rewind
  br i1 %cmp79, label %if.then, label %lor.lhs.false80

lor.lhs.false80:                                  ; preds = %lor.lhs.false78
  %41 = load ptr, ptr %fp.addr, align 8
  %cmp81 = icmp eq ptr %41, @__isoc99_scanf
  br i1 %cmp81, label %if.then, label %lor.lhs.false82

lor.lhs.false82:                                  ; preds = %lor.lhs.false80
  %42 = load ptr, ptr %fp.addr, align 8
  %cmp83 = icmp eq ptr %42, @select
  br i1 %cmp83, label %if.then, label %lor.lhs.false84

lor.lhs.false84:                                  ; preds = %lor.lhs.false82
  %43 = load ptr, ptr %fp.addr, align 8
  %cmp85 = icmp eq ptr %43, @setbuf
  br i1 %cmp85, label %if.then, label %lor.lhs.false86

lor.lhs.false86:                                  ; preds = %lor.lhs.false84
  %44 = load ptr, ptr %fp.addr, align 8
  %cmp87 = icmp eq ptr %44, @setvbuf
  br i1 %cmp87, label %if.then, label %lor.lhs.false88

lor.lhs.false88:                                  ; preds = %lor.lhs.false86
  %45 = load ptr, ptr %fp.addr, align 8
  %cmp89 = icmp eq ptr %45, @sprintf
  br i1 %cmp89, label %if.then, label %lor.lhs.false90

lor.lhs.false90:                                  ; preds = %lor.lhs.false88
  %46 = load ptr, ptr %fp.addr, align 8
  %cmp91 = icmp eq ptr %46, @__isoc99_sscanf
  br i1 %cmp91, label %if.then, label %lor.lhs.false92

lor.lhs.false92:                                  ; preds = %lor.lhs.false90
  %47 = load ptr, ptr %fp.addr, align 8
  %cmp93 = icmp eq ptr %47, @strtod
  br i1 %cmp93, label %if.then, label %lor.lhs.false94

lor.lhs.false94:                                  ; preds = %lor.lhs.false92
  %48 = load ptr, ptr %fp.addr, align 8
  %cmp95 = icmp eq ptr %48, @strtol
  br i1 %cmp95, label %if.then, label %lor.lhs.false96

lor.lhs.false96:                                  ; preds = %lor.lhs.false94
  %49 = load ptr, ptr %fp.addr, align 8
  %cmp97 = icmp eq ptr %49, @strtoul
  br i1 %cmp97, label %if.then, label %lor.lhs.false98

lor.lhs.false98:                                  ; preds = %lor.lhs.false96
  %50 = load ptr, ptr %fp.addr, align 8
  %cmp99 = icmp eq ptr %50, @system
  br i1 %cmp99, label %if.then, label %lor.lhs.false100

lor.lhs.false100:                                 ; preds = %lor.lhs.false98
  %51 = load ptr, ptr %fp.addr, align 8
  %cmp101 = icmp eq ptr %51, @tmpfile
  br i1 %cmp101, label %if.then, label %lor.lhs.false102

lor.lhs.false102:                                 ; preds = %lor.lhs.false100
  %52 = load ptr, ptr %fp.addr, align 8
  %cmp103 = icmp eq ptr %52, @ungetc
  br i1 %cmp103, label %if.then, label %lor.lhs.false104

lor.lhs.false104:                                 ; preds = %lor.lhs.false102
  %53 = load ptr, ptr %fp.addr, align 8
  %cmp105 = icmp eq ptr %53, @vasprintf
  br i1 %cmp105, label %if.then, label %lor.lhs.false106

lor.lhs.false106:                                 ; preds = %lor.lhs.false104
  %54 = load ptr, ptr %fp.addr, align 8
  %cmp107 = icmp eq ptr %54, @vfprintf
  br i1 %cmp107, label %if.then, label %lor.lhs.false108

lor.lhs.false108:                                 ; preds = %lor.lhs.false106
  %55 = load ptr, ptr %fp.addr, align 8
  %cmp109 = icmp eq ptr %55, @vprintf
  br i1 %cmp109, label %if.then, label %lor.lhs.false110

lor.lhs.false110:                                 ; preds = %lor.lhs.false108
  %56 = load ptr, ptr %fp.addr, align 8
  %cmp111 = icmp eq ptr %56, @vsprintf
  br i1 %cmp111, label %if.then, label %lor.lhs.false112

lor.lhs.false112:                                 ; preds = %lor.lhs.false110
  %57 = load ptr, ptr %fp.addr, align 8
  %cmp113 = icmp eq ptr %57, @wcstombs
  br i1 %cmp113, label %if.then, label %lor.lhs.false114

lor.lhs.false114:                                 ; preds = %lor.lhs.false112
  %58 = load ptr, ptr %fp.addr, align 8
  %cmp115 = icmp eq ptr %58, @wctomb
  br i1 %cmp115, label %if.then, label %if.end

if.then:                                          ; preds = %lor.lhs.false114, %lor.lhs.false112, %lor.lhs.false110, %lor.lhs.false108, %lor.lhs.false106, %lor.lhs.false104, %lor.lhs.false102, %lor.lhs.false100, %lor.lhs.false98, %lor.lhs.false96, %lor.lhs.false94, %lor.lhs.false92, %lor.lhs.false90, %lor.lhs.false88, %lor.lhs.false86, %lor.lhs.false84, %lor.lhs.false82, %lor.lhs.false80, %lor.lhs.false78, %lor.lhs.false76, %lor.lhs.false74, %lor.lhs.false72, %lor.lhs.false70, %lor.lhs.false68, %lor.lhs.false66, %lor.lhs.false64, %lor.lhs.false62, %lor.lhs.false60, %lor.lhs.false58, %lor.lhs.false56, %lor.lhs.false54, %lor.lhs.false52, %lor.lhs.false50, %lor.lhs.false48, %lor.lhs.false46, %lor.lhs.false44, %lor.lhs.false42, %lor.lhs.false40, %lor.lhs.false38, %lor.lhs.false36, %lor.lhs.false34, %lor.lhs.false32, %lor.lhs.false30, %lor.lhs.false28, %lor.lhs.false26, %lor.lhs.false24, %lor.lhs.false22, %lor.lhs.false20, %lor.lhs.false18, %lor.lhs.false16, %lor.lhs.false14, %lor.lhs.false12, %lor.lhs.false10, %lor.lhs.false8, %lor.lhs.false6, %lor.lhs.false4, %lor.lhs.false2, %lor.lhs.false, %entry
  store i32 1, ptr %retval, align 4
  br label %return

if.end:                                           ; preds = %lor.lhs.false114
  store i32 0, ptr %retval, align 4
  br label %return

return:                                           ; preds = %if.end, %if.then
  %59 = load i32, ptr %retval, align 4
  ret i32 %59
}

declare i32 @__isoc99_fscanf(ptr noundef, ptr noundef, ...) #1

declare i32 @__isoc99_scanf(ptr noundef, ...) #1

; Function Attrs: nounwind
declare i32 @sprintf(ptr noundef, ptr noundef, ...) #3

; Function Attrs: nounwind
declare i32 @__isoc99_sscanf(ptr noundef, ptr noundef, ...) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @__RV_global_init_code() #0 {
entry:
  %call = call ptr @__RV_stat_node_create(i32 noundef 1, i64 noundef 1)
  store ptr %call, ptr @__RV_function_sa, align 8
  %call1 = call ptr @__RV_stat_node_create(i32 noundef 2, i64 noundef 1)
  store ptr %call1, ptr @__RV_global_sa, align 8
  %call2 = call ptr @__RV_stat_node_create(i32 noundef 3, i64 noundef 1)
  store ptr %call2, ptr @__RV_static_sa, align 8
  %call3 = call ptr @__RV_stat_node_create(i32 noundef 6, i64 noundef 1)
  store ptr %call3, ptr @__RV_library_sa, align 8
  call void @__RV_stdio_init_code()
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @_RV_main(i32 noundef %argc, ptr noundef %argv) #0 {
entry:
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca ptr, align 8
  %__RV_stack_sa = alloca ptr, align 8
  %_RV_ret_flag = alloca i8, align 1
  %_RV_ret_val = alloca i32, align 4
  %_RV_pmd_argv_105103839038544 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_A_105103839040904 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u1_105103839041592 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u2_105103839042072 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v1_105103839042552 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v2_105103839043032 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_w_105103839043512 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_x_105103839043992 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_y_105103839044472 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_z_105103839044952 = alloca %struct.__RV_pmd, align 8
  %_RV_param_pmds = alloca ptr, align 8
  %dump_code = alloca i32, align 4
  %n = alloca i32, align 4
  %alpha = alloca double, align 8
  %beta = alloca double, align 8
  %A = alloca ptr, align 8
  %u1 = alloca ptr, align 8
  %u2 = alloca ptr, align 8
  %v1 = alloca ptr, align 8
  %v2 = alloca ptr, align 8
  %w = alloca ptr, align 8
  %x = alloca ptr, align 8
  %y = alloca ptr, align 8
  %z = alloca ptr, align 8
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv, ptr %argv.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 1)
  store ptr %call, ptr %__RV_stack_sa, align 8
  store i8 0, ptr %_RV_ret_flag, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_argv_105103839038544, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_A_105103839040904, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u1_105103839041592, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u2_105103839042072, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v1_105103839042552, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v2_105103839043032, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_w_105103839043512, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_x_105103839043992, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_y_105103839044472, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_z_105103839044952, i8 0, i64 32, i1 false)
  %0 = load i32, ptr %argc.addr, align 4
  %1 = load ptr, ptr %argv.addr, align 8
  %call1 = call ptr @__RV_pmd_var_update_argv(i32 noundef %0, ptr noundef %_RV_pmd_argv_105103839038544, ptr noundef %1)
  store ptr %call1, ptr %_RV_param_pmds, align 8
  %2 = load i32, ptr %argc.addr, align 4
  %cmp = icmp slt i32 %2, 3
  br i1 %cmp, label %if.then, label %if.end9

if.then:                                          ; preds = %entry
  %call2 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %3 = load ptr, ptr @__RV_global_sa, align 8
  %call3 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %3, i32 noundef 2, ptr noundef @.str.30, ptr noundef getelementptr inbounds (i8, ptr @.str.30, i64 23))
  %4 = load ptr, ptr %argv.addr, align 8
  %arrayidx = getelementptr inbounds ptr, ptr %4, i64 0
  %call4 = call ptr @__RV_pmd_tbl_lookup(ptr noundef %arrayidx)
  %5 = load ptr, ptr @stderr, align 8
  %6 = load ptr, ptr %argv.addr, align 8
  %7 = load ptr, ptr %argv.addr, align 8
  %call5 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_argv_105103839038544, ptr noundef %7, i64 noundef 0, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.32, i32 noundef 80, i32 noundef 53, ptr noundef @.str.33)
  %arrayidx6 = getelementptr inbounds ptr, ptr %6, i64 %call5
  %8 = load ptr, ptr %arrayidx6, align 8
  %call7 = call i32 @_RV_fprintf_105103839039432(ptr noundef %call2, ptr noundef %call3, ptr noundef %call4, ptr noundef %5, ptr noundef @.str.30, ptr noundef %8)
  store i32 1, ptr %_RV_ret_val, align 4
  store i8 1, ptr %_RV_ret_flag, align 1
  br label %_RV_lbl_105103839039632

_RV_lbl_105103839039632:                          ; preds = %if.then
  %9 = load i8, ptr %_RV_ret_flag, align 1
  %tobool = icmp ne i8 %9, 0
  br i1 %tobool, label %if.then8, label %if.end

if.then8:                                         ; preds = %_RV_lbl_105103839039632
  br label %_RV_lbl_105103839053840

if.end:                                           ; preds = %_RV_lbl_105103839039632
  br label %if.end9

if.end9:                                          ; preds = %if.end, %entry
  %10 = load ptr, ptr %argv.addr, align 8
  %arrayidx10 = getelementptr inbounds ptr, ptr %10, i64 1
  %call11 = call ptr @__RV_pmd_tbl_lookup(ptr noundef %arrayidx10)
  %11 = load ptr, ptr %argv.addr, align 8
  %12 = load ptr, ptr %argv.addr, align 8
  %call12 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_argv_105103839038544, ptr noundef %12, i64 noundef 1, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.32, i32 noundef 84, i32 noundef 29, ptr noundef @.str.34)
  %arrayidx13 = getelementptr inbounds ptr, ptr %11, i64 %call12
  %13 = load ptr, ptr %arrayidx13, align 8
  %call14 = call i32 @_RV_atoi(ptr noundef %call11, ptr noundef %13, ptr noundef @.str.31, ptr noundef @.str.35, i32 noundef 84, i32 noundef 24, ptr noundef @.str.34)
  store i32 %call14, ptr %dump_code, align 4
  %14 = load ptr, ptr %argv.addr, align 8
  %arrayidx15 = getelementptr inbounds ptr, ptr %14, i64 2
  %call16 = call ptr @__RV_pmd_tbl_lookup(ptr noundef %arrayidx15)
  %15 = load ptr, ptr %argv.addr, align 8
  %16 = load ptr, ptr %argv.addr, align 8
  %call17 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_argv_105103839038544, ptr noundef %16, i64 noundef 2, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.32, i32 noundef 85, i32 noundef 21, ptr noundef @.str.36)
  %arrayidx18 = getelementptr inbounds ptr, ptr %15, i64 %call17
  %17 = load ptr, ptr %arrayidx18, align 8
  %call19 = call i32 @_RV_atoi(ptr noundef %call16, ptr noundef %17, ptr noundef @.str.31, ptr noundef @.str.35, i32 noundef 85, i32 noundef 16, ptr noundef @.str.36)
  store i32 %call19, ptr %n, align 4
  %18 = load i32, ptr %n, align 4
  %conv = sext i32 %18 to i64
  %mul = mul i64 8, %conv
  %19 = load i32, ptr %n, align 4
  %conv20 = sext i32 %19 to i64
  %mul21 = mul i64 %mul, %conv20
  %call22 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_A_105103839040904, i64 noundef %mul21)
  store ptr %call22, ptr %A, align 8
  %20 = load i32, ptr %n, align 4
  %conv23 = sext i32 %20 to i64
  %mul24 = mul i64 8, %conv23
  %call25 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_u1_105103839041592, i64 noundef %mul24)
  store ptr %call25, ptr %u1, align 8
  %21 = load i32, ptr %n, align 4
  %conv26 = sext i32 %21 to i64
  %mul27 = mul i64 8, %conv26
  %call28 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_u2_105103839042072, i64 noundef %mul27)
  store ptr %call28, ptr %u2, align 8
  %22 = load i32, ptr %n, align 4
  %conv29 = sext i32 %22 to i64
  %mul30 = mul i64 8, %conv29
  %call31 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_v1_105103839042552, i64 noundef %mul30)
  store ptr %call31, ptr %v1, align 8
  %23 = load i32, ptr %n, align 4
  %conv32 = sext i32 %23 to i64
  %mul33 = mul i64 8, %conv32
  %call34 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_v2_105103839043032, i64 noundef %mul33)
  store ptr %call34, ptr %v2, align 8
  %24 = load i32, ptr %n, align 4
  %conv35 = sext i32 %24 to i64
  %mul36 = mul i64 8, %conv35
  %call37 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_w_105103839043512, i64 noundef %mul36)
  store ptr %call37, ptr %w, align 8
  %25 = load i32, ptr %n, align 4
  %conv38 = sext i32 %25 to i64
  %mul39 = mul i64 8, %conv38
  %call40 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_x_105103839043992, i64 noundef %mul39)
  store ptr %call40, ptr %x, align 8
  %26 = load i32, ptr %n, align 4
  %conv41 = sext i32 %26 to i64
  %mul42 = mul i64 8, %conv41
  %call43 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_y_105103839044472, i64 noundef %mul42)
  store ptr %call43, ptr %y, align 8
  %27 = load i32, ptr %n, align 4
  %conv44 = sext i32 %27 to i64
  %mul45 = mul i64 8, %conv44
  %call46 = call ptr @_RV_malloc(ptr noundef %_RV_pmd_z_105103839044952, i64 noundef %mul45)
  store ptr %call46, ptr %z, align 8
  %28 = load ptr, ptr %A, align 8
  %tobool47 = icmp ne ptr %28, null
  br i1 %tobool47, label %lor.lhs.false, label %if.then63

lor.lhs.false:                                    ; preds = %if.end9
  %29 = load ptr, ptr %u1, align 8
  %tobool48 = icmp ne ptr %29, null
  br i1 %tobool48, label %lor.lhs.false49, label %if.then63

lor.lhs.false49:                                  ; preds = %lor.lhs.false
  %30 = load ptr, ptr %u2, align 8
  %tobool50 = icmp ne ptr %30, null
  br i1 %tobool50, label %lor.lhs.false51, label %if.then63

lor.lhs.false51:                                  ; preds = %lor.lhs.false49
  %31 = load ptr, ptr %v1, align 8
  %tobool52 = icmp ne ptr %31, null
  br i1 %tobool52, label %lor.lhs.false53, label %if.then63

lor.lhs.false53:                                  ; preds = %lor.lhs.false51
  %32 = load ptr, ptr %v2, align 8
  %tobool54 = icmp ne ptr %32, null
  br i1 %tobool54, label %lor.lhs.false55, label %if.then63

lor.lhs.false55:                                  ; preds = %lor.lhs.false53
  %33 = load ptr, ptr %w, align 8
  %tobool56 = icmp ne ptr %33, null
  br i1 %tobool56, label %lor.lhs.false57, label %if.then63

lor.lhs.false57:                                  ; preds = %lor.lhs.false55
  %34 = load ptr, ptr %x, align 8
  %tobool58 = icmp ne ptr %34, null
  br i1 %tobool58, label %lor.lhs.false59, label %if.then63

lor.lhs.false59:                                  ; preds = %lor.lhs.false57
  %35 = load ptr, ptr %y, align 8
  %tobool60 = icmp ne ptr %35, null
  br i1 %tobool60, label %lor.lhs.false61, label %if.then63

lor.lhs.false61:                                  ; preds = %lor.lhs.false59
  %36 = load ptr, ptr %z, align 8
  %tobool62 = icmp ne ptr %36, null
  br i1 %tobool62, label %if.end70, label %if.then63

if.then63:                                        ; preds = %lor.lhs.false61, %lor.lhs.false59, %lor.lhs.false57, %lor.lhs.false55, %lor.lhs.false53, %lor.lhs.false51, %lor.lhs.false49, %lor.lhs.false, %if.end9
  %call64 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %37 = load ptr, ptr @__RV_global_sa, align 8
  %call65 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %37, i32 noundef 2, ptr noundef @.str.37, ptr noundef getelementptr inbounds (i8, ptr @.str.37, i64 19))
  %38 = load ptr, ptr @stderr, align 8
  %call66 = call i32 @_RV_fprintf_105103839046640(ptr noundef %call64, ptr noundef %call65, ptr noundef %38, ptr noundef @.str.37)
  %39 = load ptr, ptr %A, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_A_105103839040904, ptr noundef %39, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 100, i32 noundef 10, ptr noundef @.str.39)
  %40 = load ptr, ptr %u1, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_u1_105103839041592, ptr noundef %40, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 100, i32 noundef 19, ptr noundef @.str.40)
  %41 = load ptr, ptr %u2, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_u2_105103839042072, ptr noundef %41, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 100, i32 noundef 29, ptr noundef @.str.41)
  %42 = load ptr, ptr %v1, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_v1_105103839042552, ptr noundef %42, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 100, i32 noundef 39, ptr noundef @.str.42)
  %43 = load ptr, ptr %v2, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_v2_105103839043032, ptr noundef %43, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 100, i32 noundef 49, ptr noundef @.str.43)
  %44 = load ptr, ptr %w, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_w_105103839043512, ptr noundef %44, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 101, i32 noundef 10, ptr noundef @.str.44)
  %45 = load ptr, ptr %x, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_x_105103839043992, ptr noundef %45, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 101, i32 noundef 19, ptr noundef @.str.45)
  %46 = load ptr, ptr %y, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_y_105103839044472, ptr noundef %46, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 101, i32 noundef 28, ptr noundef @.str.46)
  %47 = load ptr, ptr %z, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_z_105103839044952, ptr noundef %47, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 101, i32 noundef 37, ptr noundef @.str.47)
  store i32 1, ptr %_RV_ret_val, align 4
  store i8 1, ptr %_RV_ret_flag, align 1
  br label %_RV_lbl_105103839048648

_RV_lbl_105103839048648:                          ; preds = %if.then63
  %48 = load i8, ptr %_RV_ret_flag, align 1
  %tobool67 = icmp ne i8 %48, 0
  br i1 %tobool67, label %if.then68, label %if.end69

if.then68:                                        ; preds = %_RV_lbl_105103839048648
  br label %_RV_lbl_105103839053840

if.end69:                                         ; preds = %_RV_lbl_105103839048648
  br label %if.end70

if.end70:                                         ; preds = %if.end69, %lor.lhs.false61
  %49 = load ptr, ptr %__RV_stack_sa, align 8
  %add.ptr = getelementptr inbounds double, ptr %alpha, i64 1
  %call71 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %49, i32 noundef 5, ptr noundef %alpha, ptr noundef %add.ptr)
  %50 = load ptr, ptr %__RV_stack_sa, align 8
  %add.ptr72 = getelementptr inbounds double, ptr %beta, i64 1
  %call73 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %50, i32 noundef 5, ptr noundef %beta, ptr noundef %add.ptr72)
  %51 = load i32, ptr %n, align 4
  %52 = load ptr, ptr %A, align 8
  %53 = load ptr, ptr %u1, align 8
  %54 = load ptr, ptr %u2, align 8
  %55 = load ptr, ptr %v1, align 8
  %56 = load ptr, ptr %v2, align 8
  %57 = load ptr, ptr %w, align 8
  %58 = load ptr, ptr %x, align 8
  %59 = load ptr, ptr %y, align 8
  %60 = load ptr, ptr %z, align 8
  call void @_RV_init_array(ptr noundef %call71, ptr noundef %call73, ptr noundef %_RV_pmd_A_105103839040904, ptr noundef %_RV_pmd_u1_105103839041592, ptr noundef %_RV_pmd_u2_105103839042072, ptr noundef %_RV_pmd_v1_105103839042552, ptr noundef %_RV_pmd_v2_105103839043032, ptr noundef %_RV_pmd_w_105103839043512, ptr noundef %_RV_pmd_x_105103839043992, ptr noundef %_RV_pmd_y_105103839044472, ptr noundef %_RV_pmd_z_105103839044952, i32 noundef %51, ptr noundef %alpha, ptr noundef %beta, ptr noundef %52, ptr noundef %53, ptr noundef %54, ptr noundef %55, ptr noundef %56, ptr noundef %57, ptr noundef %58, ptr noundef %59, ptr noundef %60)
  %61 = load i32, ptr %n, align 4
  %62 = load double, ptr %alpha, align 8
  %63 = load double, ptr %beta, align 8
  %64 = load ptr, ptr %A, align 8
  %65 = load ptr, ptr %u1, align 8
  %66 = load ptr, ptr %u2, align 8
  %67 = load ptr, ptr %v1, align 8
  %68 = load ptr, ptr %v2, align 8
  %69 = load ptr, ptr %w, align 8
  %70 = load ptr, ptr %x, align 8
  %71 = load ptr, ptr %y, align 8
  %72 = load ptr, ptr %z, align 8
  call void @_RV_kernel_gemver(ptr noundef %_RV_pmd_A_105103839040904, ptr noundef %_RV_pmd_u1_105103839041592, ptr noundef %_RV_pmd_u2_105103839042072, ptr noundef %_RV_pmd_v1_105103839042552, ptr noundef %_RV_pmd_v2_105103839043032, ptr noundef %_RV_pmd_w_105103839043512, ptr noundef %_RV_pmd_x_105103839043992, ptr noundef %_RV_pmd_y_105103839044472, ptr noundef %_RV_pmd_z_105103839044952, i32 noundef %61, double noundef %62, double noundef %63, ptr noundef %64, ptr noundef %65, ptr noundef %66, ptr noundef %67, ptr noundef %68, ptr noundef %69, ptr noundef %70, ptr noundef %71, ptr noundef %72)
  %73 = load i32, ptr %dump_code, align 4
  %cmp74 = icmp eq i32 %73, 1
  br i1 %cmp74, label %if.then76, label %if.else

if.then76:                                        ; preds = %if.end70
  %74 = load i32, ptr %n, align 4
  %75 = load ptr, ptr %w, align 8
  call void @_RV_print_array(ptr noundef %_RV_pmd_w_105103839043512, i32 noundef %74, ptr noundef %75)
  br label %_RV_lbl_105103839050976

_RV_lbl_105103839050976:                          ; preds = %if.then76
  %76 = load i8, ptr %_RV_ret_flag, align 1
  %tobool77 = icmp ne i8 %76, 0
  br i1 %tobool77, label %if.then78, label %if.end79

if.then78:                                        ; preds = %_RV_lbl_105103839050976
  br label %_RV_lbl_105103839053840

if.end79:                                         ; preds = %_RV_lbl_105103839050976
  br label %if.end96

if.else:                                          ; preds = %if.end70
  %77 = load i32, ptr %n, align 4
  %cmp80 = icmp sgt i32 %77, 0
  br i1 %cmp80, label %if.then82, label %if.end92

if.then82:                                        ; preds = %if.else
  %call83 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %78 = load ptr, ptr @__RV_global_sa, align 8
  %call84 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %78, i32 noundef 2, ptr noundef @.str.48, ptr noundef getelementptr inbounds (i8, ptr @.str.48, i64 11))
  %79 = load ptr, ptr @stderr, align 8
  %80 = load ptr, ptr %w, align 8
  %81 = load ptr, ptr %w, align 8
  %82 = load i32, ptr %n, align 4
  %div = sdiv i32 %82, 2
  %conv85 = sext i32 %div to i64
  %call86 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_w_105103839043512, ptr noundef %81, i64 noundef %conv85, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.32, i32 noundef 111, i32 noundef 38, ptr noundef @.str.49)
  %arrayidx87 = getelementptr inbounds double, ptr %80, i64 %call86
  %83 = load double, ptr %arrayidx87, align 8
  %call88 = call i32 @_RV_fprintf_105103839051560(ptr noundef %call83, ptr noundef %call84, ptr noundef %79, ptr noundef @.str.48, double noundef %83)
  br label %_RV_lbl_105103839051712

_RV_lbl_105103839051712:                          ; preds = %if.then82
  %84 = load i8, ptr %_RV_ret_flag, align 1
  %tobool89 = icmp ne i8 %84, 0
  br i1 %tobool89, label %if.then90, label %if.end91

if.then90:                                        ; preds = %_RV_lbl_105103839051712
  br label %_RV_lbl_105103839051736

if.end91:                                         ; preds = %_RV_lbl_105103839051712
  br label %if.end92

if.end92:                                         ; preds = %if.end91, %if.else
  br label %_RV_lbl_105103839051736

_RV_lbl_105103839051736:                          ; preds = %if.end92, %if.then90
  %85 = load i8, ptr %_RV_ret_flag, align 1
  %tobool93 = icmp ne i8 %85, 0
  br i1 %tobool93, label %if.then94, label %if.end95

if.then94:                                        ; preds = %_RV_lbl_105103839051736
  br label %_RV_lbl_105103839053840

if.end95:                                         ; preds = %_RV_lbl_105103839051736
  br label %if.end96

if.end96:                                         ; preds = %if.end95, %if.end79
  %86 = load ptr, ptr %A, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_A_105103839040904, ptr noundef %86, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 114, i32 noundef 8, ptr noundef @.str.39)
  %87 = load ptr, ptr %u1, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_u1_105103839041592, ptr noundef %87, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 114, i32 noundef 17, ptr noundef @.str.40)
  %88 = load ptr, ptr %u2, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_u2_105103839042072, ptr noundef %88, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 114, i32 noundef 27, ptr noundef @.str.41)
  %89 = load ptr, ptr %v1, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_v1_105103839042552, ptr noundef %89, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 114, i32 noundef 37, ptr noundef @.str.42)
  %90 = load ptr, ptr %v2, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_v2_105103839043032, ptr noundef %90, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 114, i32 noundef 47, ptr noundef @.str.43)
  %91 = load ptr, ptr %w, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_w_105103839043512, ptr noundef %91, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 115, i32 noundef 8, ptr noundef @.str.44)
  %92 = load ptr, ptr %x, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_x_105103839043992, ptr noundef %92, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 115, i32 noundef 17, ptr noundef @.str.45)
  %93 = load ptr, ptr %y, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_y_105103839044472, ptr noundef %93, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 115, i32 noundef 26, ptr noundef @.str.46)
  %94 = load ptr, ptr %z, align 8
  call void @_RV_free(ptr noundef %_RV_pmd_z_105103839044952, ptr noundef %94, ptr noundef @.str.31, ptr noundef @.str.38, i32 noundef 115, i32 noundef 35, ptr noundef @.str.47)
  store i32 0, ptr %_RV_ret_val, align 4
  store i8 1, ptr %_RV_ret_flag, align 1
  br label %_RV_lbl_105103839053840

_RV_lbl_105103839053840:                          ; preds = %if.end96, %if.then94, %if.then78, %if.then68, %if.then8
  %95 = load i32, ptr %argc.addr, align 4
  %96 = load ptr, ptr %argv.addr, align 8
  call void @__RV_pmd_var_remove_argv(i32 noundef %95, ptr noundef %_RV_pmd_argv_105103839038544, ptr noundef %96)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_A_105103839040904)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u1_105103839041592)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u2_105103839042072)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v1_105103839042552)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v2_105103839043032)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_w_105103839043512)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_x_105103839043992)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_y_105103839044472)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_z_105103839044952)
  %97 = load ptr, ptr %__RV_stack_sa, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %97, i32 0, i32 0
  store i32 0, ptr %stat, align 8
  %98 = load ptr, ptr %__RV_stack_sa, align 8
  %call97 = call i32 @__RV_stat_node_dec(ptr noundef %98)
  %99 = load i32, ptr %_RV_ret_val, align 4
  ret i32 %99
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #9

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839039432(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %vp2_pmd, ptr noundef %stream, ptr noundef %fmt, ptr noundef %vp2) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %vp2_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %vp2.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [3 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %vp2_pmd, ptr %vp2_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  store ptr %vp2, ptr %vp2.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 3, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !32

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 1
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.51, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 80, i32 noundef 21, ptr noundef @.str.54)
  %arrayidx80 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 2
  %49 = load i8, ptr %arrayidx80, align 1
  %conv81 = zext i8 %49 to i32
  %cmp82 = icmp eq i32 %conv81, 1
  br i1 %cmp82, label %land.lhs.true84, label %if.end91

land.lhs.true84:                                  ; preds = %if.end76
  %50 = load ptr, ptr %vp2.addr, align 8
  %tobool85 = icmp ne ptr %50, null
  br i1 %tobool85, label %if.then86, label %if.end91

if.then86:                                        ; preds = %land.lhs.true84
  %51 = load ptr, ptr %vp2_pmd.addr, align 8
  %52 = load ptr, ptr %vp2.addr, align 8
  %53 = load ptr, ptr %vp2.addr, align 8
  %call87 = call i32 @__RV_sstrlen(ptr noundef %53)
  %add88 = add nsw i32 %call87, 1
  %conv89 = sext i32 %add88 to i64
  %call90 = call ptr @__RV_check_dpv(ptr noundef %51, ptr noundef %52, i64 noundef %conv89, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 80, i32 noundef 48, ptr noundef @.str.33)
  br label %if.end91

if.end91:                                         ; preds = %if.then86, %land.lhs.true84, %if.end76
  %54 = load ptr, ptr %stream.addr, align 8
  %55 = load ptr, ptr %vp2.addr, align 8
  %call92 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %54, ptr noundef @.str.30, ptr noundef %55)
  store i32 %call92, ptr %ret, align 4
  %56 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %56)
  %57 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %57)
  %58 = load ptr, ptr %vp2_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %58)
  %59 = load i32, ptr %ret, align 4
  ret i32 %59
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839046640(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %stream, ptr noundef %fmt) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [2 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 2, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !33

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 0
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.55, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 99, i32 noundef 21, ptr noundef @.str.56)
  %49 = load ptr, ptr %stream.addr, align 8
  %call80 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.37)
  store i32 %call80, ptr %ret, align 4
  %50 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %50)
  %51 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %51)
  %52 = load i32, ptr %ret, align 4
  ret i32 %52
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @_RV_init_array(ptr noundef %p2_pmd, ptr noundef %p3_pmd, ptr noundef %p4_pmd, ptr noundef %p5_pmd, ptr noundef %p6_pmd, ptr noundef %p7_pmd, ptr noundef %p8_pmd, ptr noundef %p9_pmd, ptr noundef %p10_pmd, ptr noundef %p11_pmd, ptr noundef %p12_pmd, i32 noundef %p1, ptr noundef %p2, ptr noundef %p3, ptr noundef %p4, ptr noundef %p5, ptr noundef %p6, ptr noundef %p7, ptr noundef %p8, ptr noundef %p9, ptr noundef %p10, ptr noundef %p11, ptr noundef %p12) #0 {
entry:
  %p2_pmd.addr = alloca ptr, align 8
  %p3_pmd.addr = alloca ptr, align 8
  %p4_pmd.addr = alloca ptr, align 8
  %p5_pmd.addr = alloca ptr, align 8
  %p6_pmd.addr = alloca ptr, align 8
  %p7_pmd.addr = alloca ptr, align 8
  %p8_pmd.addr = alloca ptr, align 8
  %p9_pmd.addr = alloca ptr, align 8
  %p10_pmd.addr = alloca ptr, align 8
  %p11_pmd.addr = alloca ptr, align 8
  %p12_pmd.addr = alloca ptr, align 8
  %p1.addr = alloca i32, align 4
  %p2.addr = alloca ptr, align 8
  %p3.addr = alloca ptr, align 8
  %p4.addr = alloca ptr, align 8
  %p5.addr = alloca ptr, align 8
  %p6.addr = alloca ptr, align 8
  %p7.addr = alloca ptr, align 8
  %p8.addr = alloca ptr, align 8
  %p9.addr = alloca ptr, align 8
  %p10.addr = alloca ptr, align 8
  %p11.addr = alloca ptr, align 8
  %p12.addr = alloca ptr, align 8
  store ptr %p2_pmd, ptr %p2_pmd.addr, align 8
  store ptr %p3_pmd, ptr %p3_pmd.addr, align 8
  store ptr %p4_pmd, ptr %p4_pmd.addr, align 8
  store ptr %p5_pmd, ptr %p5_pmd.addr, align 8
  store ptr %p6_pmd, ptr %p6_pmd.addr, align 8
  store ptr %p7_pmd, ptr %p7_pmd.addr, align 8
  store ptr %p8_pmd, ptr %p8_pmd.addr, align 8
  store ptr %p9_pmd, ptr %p9_pmd.addr, align 8
  store ptr %p10_pmd, ptr %p10_pmd.addr, align 8
  store ptr %p11_pmd, ptr %p11_pmd.addr, align 8
  store ptr %p12_pmd, ptr %p12_pmd.addr, align 8
  store i32 %p1, ptr %p1.addr, align 4
  store ptr %p2, ptr %p2.addr, align 8
  store ptr %p3, ptr %p3.addr, align 8
  store ptr %p4, ptr %p4.addr, align 8
  store ptr %p5, ptr %p5.addr, align 8
  store ptr %p6, ptr %p6.addr, align 8
  store ptr %p7, ptr %p7.addr, align 8
  store ptr %p8, ptr %p8.addr, align 8
  store ptr %p9, ptr %p9.addr, align 8
  store ptr %p10, ptr %p10.addr, align 8
  store ptr %p11, ptr %p11.addr, align 8
  store ptr %p12, ptr %p12.addr, align 8
  %call = call ptr @__RV_fmd_tbl_create(ptr noundef @init_array, i8 noundef zeroext 11)
  %0 = load ptr, ptr %p2_pmd.addr, align 8
  %call1 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 0, ptr noundef %0)
  %1 = load ptr, ptr %p3_pmd.addr, align 8
  %call2 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 1, ptr noundef %1)
  %2 = load ptr, ptr %p4_pmd.addr, align 8
  %call3 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 2, ptr noundef %2)
  %3 = load ptr, ptr %p5_pmd.addr, align 8
  %call4 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 3, ptr noundef %3)
  %4 = load ptr, ptr %p6_pmd.addr, align 8
  %call5 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 4, ptr noundef %4)
  %5 = load ptr, ptr %p7_pmd.addr, align 8
  %call6 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 5, ptr noundef %5)
  %6 = load ptr, ptr %p8_pmd.addr, align 8
  %call7 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 6, ptr noundef %6)
  %7 = load ptr, ptr %p9_pmd.addr, align 8
  %call8 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 7, ptr noundef %7)
  %8 = load ptr, ptr %p10_pmd.addr, align 8
  %call9 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 8, ptr noundef %8)
  %9 = load ptr, ptr %p11_pmd.addr, align 8
  %call10 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 9, ptr noundef %9)
  %10 = load ptr, ptr %p12_pmd.addr, align 8
  %call11 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @init_array, i8 noundef zeroext 10, ptr noundef %10)
  %11 = load i32, ptr %p1.addr, align 4
  %12 = load ptr, ptr %p2.addr, align 8
  %13 = load ptr, ptr %p3.addr, align 8
  %14 = load ptr, ptr %p4.addr, align 8
  %15 = load ptr, ptr %p5.addr, align 8
  %16 = load ptr, ptr %p6.addr, align 8
  %17 = load ptr, ptr %p7.addr, align 8
  %18 = load ptr, ptr %p8.addr, align 8
  %19 = load ptr, ptr %p9.addr, align 8
  %20 = load ptr, ptr %p10.addr, align 8
  %21 = load ptr, ptr %p11.addr, align 8
  %22 = load ptr, ptr %p12.addr, align 8
  call void @init_array(i32 noundef %11, ptr noundef %12, ptr noundef %13, ptr noundef %14, ptr noundef %15, ptr noundef %16, ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20, ptr noundef %21, ptr noundef %22)
  call void @__RV_fmd_tbl_remove(ptr noundef @init_array)
  %23 = load ptr, ptr %p2_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %p3_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %24)
  %25 = load ptr, ptr %p4_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %25)
  %26 = load ptr, ptr %p5_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %26)
  %27 = load ptr, ptr %p6_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %27)
  %28 = load ptr, ptr %p7_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %28)
  %29 = load ptr, ptr %p8_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %29)
  %30 = load ptr, ptr %p9_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %30)
  %31 = load ptr, ptr %p10_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %31)
  %32 = load ptr, ptr %p11_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %32)
  %33 = load ptr, ptr %p12_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %33)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @_RV_kernel_gemver(ptr noundef %p4_pmd, ptr noundef %p5_pmd, ptr noundef %p6_pmd, ptr noundef %p7_pmd, ptr noundef %p8_pmd, ptr noundef %p9_pmd, ptr noundef %p10_pmd, ptr noundef %p11_pmd, ptr noundef %p12_pmd, i32 noundef %p1, double noundef %p2, double noundef %p3, ptr noundef %p4, ptr noundef %p5, ptr noundef %p6, ptr noundef %p7, ptr noundef %p8, ptr noundef %p9, ptr noundef %p10, ptr noundef %p11, ptr noundef %p12) #0 {
entry:
  %p4_pmd.addr = alloca ptr, align 8
  %p5_pmd.addr = alloca ptr, align 8
  %p6_pmd.addr = alloca ptr, align 8
  %p7_pmd.addr = alloca ptr, align 8
  %p8_pmd.addr = alloca ptr, align 8
  %p9_pmd.addr = alloca ptr, align 8
  %p10_pmd.addr = alloca ptr, align 8
  %p11_pmd.addr = alloca ptr, align 8
  %p12_pmd.addr = alloca ptr, align 8
  %p1.addr = alloca i32, align 4
  %p2.addr = alloca double, align 8
  %p3.addr = alloca double, align 8
  %p4.addr = alloca ptr, align 8
  %p5.addr = alloca ptr, align 8
  %p6.addr = alloca ptr, align 8
  %p7.addr = alloca ptr, align 8
  %p8.addr = alloca ptr, align 8
  %p9.addr = alloca ptr, align 8
  %p10.addr = alloca ptr, align 8
  %p11.addr = alloca ptr, align 8
  %p12.addr = alloca ptr, align 8
  store ptr %p4_pmd, ptr %p4_pmd.addr, align 8
  store ptr %p5_pmd, ptr %p5_pmd.addr, align 8
  store ptr %p6_pmd, ptr %p6_pmd.addr, align 8
  store ptr %p7_pmd, ptr %p7_pmd.addr, align 8
  store ptr %p8_pmd, ptr %p8_pmd.addr, align 8
  store ptr %p9_pmd, ptr %p9_pmd.addr, align 8
  store ptr %p10_pmd, ptr %p10_pmd.addr, align 8
  store ptr %p11_pmd, ptr %p11_pmd.addr, align 8
  store ptr %p12_pmd, ptr %p12_pmd.addr, align 8
  store i32 %p1, ptr %p1.addr, align 4
  store double %p2, ptr %p2.addr, align 8
  store double %p3, ptr %p3.addr, align 8
  store ptr %p4, ptr %p4.addr, align 8
  store ptr %p5, ptr %p5.addr, align 8
  store ptr %p6, ptr %p6.addr, align 8
  store ptr %p7, ptr %p7.addr, align 8
  store ptr %p8, ptr %p8.addr, align 8
  store ptr %p9, ptr %p9.addr, align 8
  store ptr %p10, ptr %p10.addr, align 8
  store ptr %p11, ptr %p11.addr, align 8
  store ptr %p12, ptr %p12.addr, align 8
  %call = call ptr @__RV_fmd_tbl_create(ptr noundef @kernel_gemver, i8 noundef zeroext 9)
  %0 = load ptr, ptr %p4_pmd.addr, align 8
  %call1 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 0, ptr noundef %0)
  %1 = load ptr, ptr %p5_pmd.addr, align 8
  %call2 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 1, ptr noundef %1)
  %2 = load ptr, ptr %p6_pmd.addr, align 8
  %call3 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 2, ptr noundef %2)
  %3 = load ptr, ptr %p7_pmd.addr, align 8
  %call4 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 3, ptr noundef %3)
  %4 = load ptr, ptr %p8_pmd.addr, align 8
  %call5 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 4, ptr noundef %4)
  %5 = load ptr, ptr %p9_pmd.addr, align 8
  %call6 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 5, ptr noundef %5)
  %6 = load ptr, ptr %p10_pmd.addr, align 8
  %call7 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 6, ptr noundef %6)
  %7 = load ptr, ptr %p11_pmd.addr, align 8
  %call8 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 7, ptr noundef %7)
  %8 = load ptr, ptr %p12_pmd.addr, align 8
  %call9 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @kernel_gemver, i8 noundef zeroext 8, ptr noundef %8)
  %9 = load i32, ptr %p1.addr, align 4
  %10 = load double, ptr %p2.addr, align 8
  %11 = load double, ptr %p3.addr, align 8
  %12 = load ptr, ptr %p4.addr, align 8
  %13 = load ptr, ptr %p5.addr, align 8
  %14 = load ptr, ptr %p6.addr, align 8
  %15 = load ptr, ptr %p7.addr, align 8
  %16 = load ptr, ptr %p8.addr, align 8
  %17 = load ptr, ptr %p9.addr, align 8
  %18 = load ptr, ptr %p10.addr, align 8
  %19 = load ptr, ptr %p11.addr, align 8
  %20 = load ptr, ptr %p12.addr, align 8
  call void @kernel_gemver(i32 noundef %9, double noundef %10, double noundef %11, ptr noundef %12, ptr noundef %13, ptr noundef %14, ptr noundef %15, ptr noundef %16, ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20)
  call void @__RV_fmd_tbl_remove(ptr noundef @kernel_gemver)
  %21 = load ptr, ptr %p4_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %21)
  %22 = load ptr, ptr %p5_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %22)
  %23 = load ptr, ptr %p6_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %23)
  %24 = load ptr, ptr %p7_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %24)
  %25 = load ptr, ptr %p8_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %25)
  %26 = load ptr, ptr %p9_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %26)
  %27 = load ptr, ptr %p10_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %27)
  %28 = load ptr, ptr %p11_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %28)
  %29 = load ptr, ptr %p12_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %29)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @_RV_print_array(ptr noundef %p2_pmd, i32 noundef %p1, ptr noundef %p2) #0 {
entry:
  %p2_pmd.addr = alloca ptr, align 8
  %p1.addr = alloca i32, align 4
  %p2.addr = alloca ptr, align 8
  store ptr %p2_pmd, ptr %p2_pmd.addr, align 8
  store i32 %p1, ptr %p1.addr, align 4
  store ptr %p2, ptr %p2.addr, align 8
  %call = call ptr @__RV_fmd_tbl_create(ptr noundef @print_array, i8 noundef zeroext 1)
  %0 = load ptr, ptr %p2_pmd.addr, align 8
  %call1 = call ptr @__RV_fmd_tbl_update_pmd(ptr noundef @print_array, i8 noundef zeroext 0, ptr noundef %0)
  %1 = load i32, ptr %p1.addr, align 4
  %2 = load ptr, ptr %p2.addr, align 8
  call void @print_array(i32 noundef %1, ptr noundef %2)
  call void @__RV_fmd_tbl_remove(ptr noundef @print_array)
  %3 = load ptr, ptr %p2_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %3)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839051560(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %stream, ptr noundef %fmt, double noundef %vp2) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %vp2.addr = alloca double, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [3 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  store double %vp2, ptr %vp2.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 3, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !34

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 1
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.83, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 111, i32 noundef 21, ptr noundef @.str.84)
  %49 = load ptr, ptr %stream.addr, align 8
  %50 = load double, ptr %vp2.addr, align 8
  %call80 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.48, double noundef %50)
  store i32 %call80, ptr %ret, align 4
  %51 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %51)
  %52 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %52)
  %53 = load i32, ptr %ret, align 4
  ret i32 %53
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main(i32 noundef %argc, ptr noundef %argv) #0 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca ptr, align 8
  %ret_val = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  store i32 %argc, ptr %argc.addr, align 4
  store ptr %argv, ptr %argv.addr, align 8
  call void @__RV_global_init_code()
  %0 = load i32, ptr %argc.addr, align 4
  %1 = load ptr, ptr %argv.addr, align 8
  %call = call i32 @_RV_main(i32 noundef %0, ptr noundef %1)
  store i32 %call, ptr %ret_val, align 4
  call void @__RV_print_error_count()
  %2 = load i32, ptr %ret_val, align 4
  ret i32 %2
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @init_array(i32 noundef %n, ptr noundef %alpha, ptr noundef %beta, ptr noundef %A, ptr noundef %u1, ptr noundef %u2, ptr noundef %v1, ptr noundef %v2, ptr noundef %w, ptr noundef %x, ptr noundef %y, ptr noundef %z) #0 {
entry:
  %n.addr = alloca i32, align 4
  %alpha.addr = alloca ptr, align 8
  %beta.addr = alloca ptr, align 8
  %A.addr = alloca ptr, align 8
  %u1.addr = alloca ptr, align 8
  %u2.addr = alloca ptr, align 8
  %v1.addr = alloca ptr, align 8
  %v2.addr = alloca ptr, align 8
  %w.addr = alloca ptr, align 8
  %x.addr = alloca ptr, align 8
  %y.addr = alloca ptr, align 8
  %z.addr = alloca ptr, align 8
  %__RV_stack_sa = alloca ptr, align 8
  %_RV_ret_flag = alloca i8, align 1
  %_RV_bc_flag_105103839026816 = alloca i8, align 1
  %_RV_bc_flag_105103839026736 = alloca i8, align 1
  %_RV_pmd_alpha_105103839019872 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_beta_105103839020000 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_A_105103839020128 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u1_105103839020256 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u2_105103839020384 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v1_105103839020512 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v2_105103839020640 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_w_105103839020768 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_x_105103839020944 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_y_105103839021072 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_z_105103839021200 = alloca %struct.__RV_pmd, align 8
  %_RV_param_pmds = alloca ptr, align 8
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 %n, ptr %n.addr, align 4
  store ptr %alpha, ptr %alpha.addr, align 8
  store ptr %beta, ptr %beta.addr, align 8
  store ptr %A, ptr %A.addr, align 8
  store ptr %u1, ptr %u1.addr, align 8
  store ptr %u2, ptr %u2.addr, align 8
  store ptr %v1, ptr %v1.addr, align 8
  store ptr %v2, ptr %v2.addr, align 8
  store ptr %w, ptr %w.addr, align 8
  store ptr %x, ptr %x.addr, align 8
  store ptr %y, ptr %y.addr, align 8
  store ptr %z, ptr %z.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 1)
  store ptr %call, ptr %__RV_stack_sa, align 8
  store i8 0, ptr %_RV_ret_flag, align 1
  store i8 0, ptr %_RV_bc_flag_105103839026816, align 1
  store i8 0, ptr %_RV_bc_flag_105103839026736, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_alpha_105103839019872, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_beta_105103839020000, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_A_105103839020128, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u1_105103839020256, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u2_105103839020384, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v1_105103839020512, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v2_105103839020640, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_w_105103839020768, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_x_105103839020944, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_y_105103839021072, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_z_105103839021200, i8 0, i64 32, i1 false)
  %call1 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 0)
  %call2 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_alpha_105103839019872, ptr noundef %call1)
  %call3 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 1)
  %call4 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_beta_105103839020000, ptr noundef %call3)
  %call5 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 2)
  %call6 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_A_105103839020128, ptr noundef %call5)
  %call7 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 3)
  %call8 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_u1_105103839020256, ptr noundef %call7)
  %call9 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 4)
  %call10 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_u2_105103839020384, ptr noundef %call9)
  %call11 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 5)
  %call12 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_v1_105103839020512, ptr noundef %call11)
  %call13 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 6)
  %call14 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_v2_105103839020640, ptr noundef %call13)
  %call15 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 7)
  %call16 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_w_105103839020768, ptr noundef %call15)
  %call17 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 8)
  %call18 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_x_105103839020944, ptr noundef %call17)
  %call19 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 9)
  %call20 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_y_105103839021072, ptr noundef %call19)
  %call21 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @init_array, i8 noundef zeroext 10)
  %call22 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_z_105103839021200, ptr noundef %call21)
  store ptr %call22, ptr %_RV_param_pmds, align 8
  %0 = load ptr, ptr %alpha.addr, align 8
  %call23 = call ptr @__RV_check_dpv(ptr noundef %_RV_pmd_alpha_105103839019872, ptr noundef %0, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 16, i32 noundef 4, ptr noundef @.str.58)
  store double 4.353200e+04, ptr %call23, align 8
  %1 = load ptr, ptr %beta.addr, align 8
  %call24 = call ptr @__RV_check_dpv(ptr noundef %_RV_pmd_beta_105103839020000, ptr noundef %1, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 17, i32 noundef 4, ptr noundef @.str.59)
  store double 1.231300e+04, ptr %call24, align 8
  store i32 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc100, %entry
  %2 = load i32, ptr %i, align 4
  %3 = load i32, ptr %n.addr, align 4
  %cmp = icmp slt i32 %2, %3
  br i1 %cmp, label %for.body, label %for.end102

for.body:                                         ; preds = %for.cond
  %4 = load i32, ptr %i, align 4
  %conv = sitofp i32 %4 to double
  %5 = load ptr, ptr %u1.addr, align 8
  %6 = load ptr, ptr %u1.addr, align 8
  %7 = load i32, ptr %i, align 4
  %conv25 = sext i32 %7 to i64
  %call26 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_u1_105103839020256, ptr noundef %6, i64 noundef %conv25, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 19, i32 noundef 8, ptr noundef @.str.60)
  %arrayidx = getelementptr inbounds double, ptr %5, i64 %call26
  store double %conv, ptr %arrayidx, align 8
  %8 = load i32, ptr %i, align 4
  %add = add nsw i32 %8, 1
  %9 = load i32, ptr %n.addr, align 4
  %div = sdiv i32 %add, %9
  %conv27 = sitofp i32 %div to double
  %10 = load ptr, ptr %u2.addr, align 8
  %11 = load ptr, ptr %u2.addr, align 8
  %12 = load i32, ptr %i, align 4
  %conv28 = sext i32 %12 to i64
  %call29 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_u2_105103839020384, ptr noundef %11, i64 noundef %conv28, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 20, i32 noundef 8, ptr noundef @.str.61)
  %arrayidx30 = getelementptr inbounds double, ptr %10, i64 %call29
  store double %conv27, ptr %arrayidx30, align 8
  %13 = load i32, ptr %i, align 4
  %add31 = add nsw i32 %13, 1
  %conv32 = sitofp i32 %add31 to double
  %14 = load i32, ptr %n.addr, align 4
  %conv33 = sitofp i32 %14 to double
  %div34 = fdiv double %conv32, %conv33
  %15 = load ptr, ptr %v1.addr, align 8
  %16 = load ptr, ptr %v1.addr, align 8
  %17 = load i32, ptr %i, align 4
  %conv35 = sext i32 %17 to i64
  %call36 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_v1_105103839020512, ptr noundef %16, i64 noundef %conv35, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 21, i32 noundef 8, ptr noundef @.str.62)
  %arrayidx37 = getelementptr inbounds double, ptr %15, i64 %call36
  store double %div34, ptr %arrayidx37, align 8
  %18 = load i32, ptr %i, align 4
  %add38 = add nsw i32 %18, 1
  %conv39 = sitofp i32 %add38 to double
  %19 = load i32, ptr %n.addr, align 4
  %conv40 = sitofp i32 %19 to double
  %div41 = fdiv double %conv39, %conv40
  %20 = load ptr, ptr %v2.addr, align 8
  %21 = load ptr, ptr %v2.addr, align 8
  %22 = load i32, ptr %i, align 4
  %conv42 = sext i32 %22 to i64
  %call43 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_v2_105103839020640, ptr noundef %21, i64 noundef %conv42, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 22, i32 noundef 8, ptr noundef @.str.63)
  %arrayidx44 = getelementptr inbounds double, ptr %20, i64 %call43
  store double %div41, ptr %arrayidx44, align 8
  %23 = load i32, ptr %i, align 4
  %add45 = add nsw i32 %23, 3
  %conv46 = sitofp i32 %add45 to double
  %24 = load i32, ptr %n.addr, align 4
  %conv47 = sitofp i32 %24 to double
  %div48 = fdiv double %conv46, %conv47
  %25 = load ptr, ptr %y.addr, align 8
  %26 = load ptr, ptr %y.addr, align 8
  %27 = load i32, ptr %i, align 4
  %conv49 = sext i32 %27 to i64
  %call50 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_y_105103839021072, ptr noundef %26, i64 noundef %conv49, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 23, i32 noundef 7, ptr noundef @.str.64)
  %arrayidx51 = getelementptr inbounds double, ptr %25, i64 %call50
  store double %div48, ptr %arrayidx51, align 8
  %28 = load i32, ptr %i, align 4
  %add52 = add nsw i32 %28, 4
  %conv53 = sitofp i32 %add52 to double
  %29 = load i32, ptr %n.addr, align 4
  %conv54 = sitofp i32 %29 to double
  %div55 = fdiv double %conv53, %conv54
  %30 = load ptr, ptr %z.addr, align 8
  %31 = load ptr, ptr %z.addr, align 8
  %32 = load i32, ptr %i, align 4
  %conv56 = sext i32 %32 to i64
  %call57 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_z_105103839021200, ptr noundef %31, i64 noundef %conv56, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 24, i32 noundef 7, ptr noundef @.str.65)
  %arrayidx58 = getelementptr inbounds double, ptr %30, i64 %call57
  store double %div55, ptr %arrayidx58, align 8
  %33 = load ptr, ptr %x.addr, align 8
  %34 = load ptr, ptr %x.addr, align 8
  %35 = load i32, ptr %i, align 4
  %conv59 = sext i32 %35 to i64
  %call60 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_x_105103839020944, ptr noundef %34, i64 noundef %conv59, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 25, i32 noundef 7, ptr noundef @.str.66)
  %arrayidx61 = getelementptr inbounds double, ptr %33, i64 %call60
  store double 0.000000e+00, ptr %arrayidx61, align 8
  %36 = load ptr, ptr %w.addr, align 8
  %37 = load ptr, ptr %w.addr, align 8
  %38 = load i32, ptr %i, align 4
  %conv62 = sext i32 %38 to i64
  %call63 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_w_105103839020768, ptr noundef %37, i64 noundef %conv62, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 26, i32 noundef 7, ptr noundef @.str.67)
  %arrayidx64 = getelementptr inbounds double, ptr %36, i64 %call63
  store double 0.000000e+00, ptr %arrayidx64, align 8
  store i32 0, ptr %j, align 4
  br label %for.cond65

for.cond65:                                       ; preds = %for.inc, %for.body
  %39 = load i32, ptr %j, align 4
  %40 = load i32, ptr %n.addr, align 4
  %cmp66 = icmp slt i32 %39, %40
  br i1 %cmp66, label %for.body68, label %for.end

for.body68:                                       ; preds = %for.cond65
  %41 = load i32, ptr %i, align 4
  %42 = load i32, ptr %j, align 4
  %mul = mul nsw i32 %41, %42
  %conv69 = sitofp i32 %mul to double
  %43 = load i32, ptr %n.addr, align 4
  %conv70 = sitofp i32 %43 to double
  %div71 = fdiv double %conv69, %conv70
  %44 = load ptr, ptr %A.addr, align 8
  %45 = load ptr, ptr %A.addr, align 8
  %46 = load i32, ptr %i, align 4
  %47 = load i32, ptr %n.addr, align 4
  %mul72 = mul nsw i32 %46, %47
  %48 = load i32, ptr %j, align 4
  %add73 = add nsw i32 %mul72, %48
  %conv74 = sext i32 %add73 to i64
  %call75 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_A_105103839020128, ptr noundef %45, i64 noundef %conv74, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.57, i32 noundef 28, i32 noundef 9, ptr noundef @.str.68)
  %arrayidx76 = getelementptr inbounds double, ptr %44, i64 %call75
  store double %div71, ptr %arrayidx76, align 8
  br label %_RV_lbl_105103839026736

_RV_lbl_105103839026736:                          ; preds = %for.body68
  %49 = load i8, ptr %_RV_ret_flag, align 1
  %tobool = icmp ne i8 %49, 0
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %_RV_lbl_105103839026736
  br label %_RV_lbl_105103839026816

if.end:                                           ; preds = %_RV_lbl_105103839026736
  %50 = load i8, ptr %_RV_bc_flag_105103839026736, align 1
  %conv77 = zext i8 %50 to i32
  %cmp78 = icmp eq i32 %conv77, 1
  br i1 %cmp78, label %if.then80, label %if.end81

if.then80:                                        ; preds = %if.end
  store i8 0, ptr %_RV_bc_flag_105103839026736, align 1
  br label %for.end

if.end81:                                         ; preds = %if.end
  %51 = load i8, ptr %_RV_bc_flag_105103839026736, align 1
  %conv82 = zext i8 %51 to i32
  %cmp83 = icmp eq i32 %conv82, 2
  br i1 %cmp83, label %if.then85, label %if.end86

if.then85:                                        ; preds = %if.end81
  store i8 0, ptr %_RV_bc_flag_105103839026736, align 1
  br label %if.end86

if.end86:                                         ; preds = %if.then85, %if.end81
  br label %for.inc

for.inc:                                          ; preds = %if.end86
  %52 = load i32, ptr %j, align 4
  %inc = add nsw i32 %52, 1
  store i32 %inc, ptr %j, align 4
  br label %for.cond65, !llvm.loop !35

for.end:                                          ; preds = %if.then80, %for.cond65
  br label %_RV_lbl_105103839026816

_RV_lbl_105103839026816:                          ; preds = %for.end, %if.then
  %53 = load i8, ptr %_RV_ret_flag, align 1
  %tobool87 = icmp ne i8 %53, 0
  br i1 %tobool87, label %if.then88, label %if.end89

if.then88:                                        ; preds = %_RV_lbl_105103839026816
  br label %_RV_lbl_105103839026960

if.end89:                                         ; preds = %_RV_lbl_105103839026816
  %54 = load i8, ptr %_RV_bc_flag_105103839026816, align 1
  %conv90 = zext i8 %54 to i32
  %cmp91 = icmp eq i32 %conv90, 1
  br i1 %cmp91, label %if.then93, label %if.end94

if.then93:                                        ; preds = %if.end89
  store i8 0, ptr %_RV_bc_flag_105103839026816, align 1
  br label %for.end102

if.end94:                                         ; preds = %if.end89
  %55 = load i8, ptr %_RV_bc_flag_105103839026816, align 1
  %conv95 = zext i8 %55 to i32
  %cmp96 = icmp eq i32 %conv95, 2
  br i1 %cmp96, label %if.then98, label %if.end99

if.then98:                                        ; preds = %if.end94
  store i8 0, ptr %_RV_bc_flag_105103839026816, align 1
  br label %if.end99

if.end99:                                         ; preds = %if.then98, %if.end94
  br label %for.inc100

for.inc100:                                       ; preds = %if.end99
  %56 = load i32, ptr %i, align 4
  %inc101 = add nsw i32 %56, 1
  store i32 %inc101, ptr %i, align 4
  br label %for.cond, !llvm.loop !36

for.end102:                                       ; preds = %if.then93, %for.cond
  br label %_RV_lbl_105103839026960

_RV_lbl_105103839026960:                          ; preds = %for.end102, %if.then88
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_alpha_105103839019872)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_beta_105103839020000)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_A_105103839020128)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u1_105103839020256)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u2_105103839020384)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v1_105103839020512)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v2_105103839020640)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_w_105103839020768)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_x_105103839020944)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_y_105103839021072)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_z_105103839021200)
  %57 = load ptr, ptr %__RV_stack_sa, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %57, i32 0, i32 0
  store i32 0, ptr %stat, align 8
  %58 = load ptr, ptr %__RV_stack_sa, align 8
  %call103 = call i32 @__RV_stat_node_dec(ptr noundef %58)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @kernel_gemver(i32 noundef %n, double noundef %alpha, double noundef %beta, ptr noundef %A, ptr noundef %u1, ptr noundef %u2, ptr noundef %v1, ptr noundef %v2, ptr noundef %w, ptr noundef %x, ptr noundef %y, ptr noundef %z) #0 {
entry:
  %n.addr = alloca i32, align 4
  %alpha.addr = alloca double, align 8
  %beta.addr = alloca double, align 8
  %A.addr = alloca ptr, align 8
  %u1.addr = alloca ptr, align 8
  %u2.addr = alloca ptr, align 8
  %v1.addr = alloca ptr, align 8
  %v2.addr = alloca ptr, align 8
  %w.addr = alloca ptr, align 8
  %x.addr = alloca ptr, align 8
  %y.addr = alloca ptr, align 8
  %z.addr = alloca ptr, align 8
  %__RV_stack_sa = alloca ptr, align 8
  %_RV_ret_flag = alloca i8, align 1
  %_RV_bc_flag_105103839033920 = alloca i8, align 1
  %_RV_bc_flag_105103839033840 = alloca i8, align 1
  %_RV_bc_flag_105103839035672 = alloca i8, align 1
  %_RV_bc_flag_105103839035592 = alloca i8, align 1
  %_RV_bc_flag_105103839036496 = alloca i8, align 1
  %_RV_bc_flag_105103839038264 = alloca i8, align 1
  %_RV_bc_flag_105103839038184 = alloca i8, align 1
  %_RV_pmd_A_105103839030264 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u1_105103839030392 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_u2_105103839030520 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v1_105103839030648 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_v2_105103839030776 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_w_105103839030904 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_x_105103839031032 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_y_105103839031160 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_z_105103839031288 = alloca %struct.__RV_pmd, align 8
  %_RV_param_pmds = alloca ptr, align 8
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %i63 = alloca i32, align 4
  %j68 = alloca i32, align 4
  %i118 = alloca i32, align 4
  %i146 = alloca i32, align 4
  %j151 = alloca i32, align 4
  store i32 %n, ptr %n.addr, align 4
  store double %alpha, ptr %alpha.addr, align 8
  store double %beta, ptr %beta.addr, align 8
  store ptr %A, ptr %A.addr, align 8
  store ptr %u1, ptr %u1.addr, align 8
  store ptr %u2, ptr %u2.addr, align 8
  store ptr %v1, ptr %v1.addr, align 8
  store ptr %v2, ptr %v2.addr, align 8
  store ptr %w, ptr %w.addr, align 8
  store ptr %x, ptr %x.addr, align 8
  store ptr %y, ptr %y.addr, align 8
  store ptr %z, ptr %z.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 1)
  store ptr %call, ptr %__RV_stack_sa, align 8
  store i8 0, ptr %_RV_ret_flag, align 1
  store i8 0, ptr %_RV_bc_flag_105103839033920, align 1
  store i8 0, ptr %_RV_bc_flag_105103839033840, align 1
  store i8 0, ptr %_RV_bc_flag_105103839035672, align 1
  store i8 0, ptr %_RV_bc_flag_105103839035592, align 1
  store i8 0, ptr %_RV_bc_flag_105103839036496, align 1
  store i8 0, ptr %_RV_bc_flag_105103839038264, align 1
  store i8 0, ptr %_RV_bc_flag_105103839038184, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_A_105103839030264, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u1_105103839030392, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_u2_105103839030520, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v1_105103839030648, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_v2_105103839030776, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_w_105103839030904, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_x_105103839031032, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_y_105103839031160, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_z_105103839031288, i8 0, i64 32, i1 false)
  %call1 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 0)
  %call2 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_A_105103839030264, ptr noundef %call1)
  %call3 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 1)
  %call4 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_u1_105103839030392, ptr noundef %call3)
  %call5 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 2)
  %call6 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_u2_105103839030520, ptr noundef %call5)
  %call7 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 3)
  %call8 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_v1_105103839030648, ptr noundef %call7)
  %call9 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 4)
  %call10 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_v2_105103839030776, ptr noundef %call9)
  %call11 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 5)
  %call12 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_w_105103839030904, ptr noundef %call11)
  %call13 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 6)
  %call14 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_x_105103839031032, ptr noundef %call13)
  %call15 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 7)
  %call16 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_y_105103839031160, ptr noundef %call15)
  %call17 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @kernel_gemver, i8 noundef zeroext 8)
  %call18 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_z_105103839031288, ptr noundef %call17)
  store ptr %call18, ptr %_RV_param_pmds, align 8
  store i32 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc60, %entry
  %0 = load i32, ptr %i, align 4
  %1 = load i32, ptr %n.addr, align 4
  %cmp = icmp slt i32 %0, %1
  br i1 %cmp, label %for.body, label %for.end62

for.body:                                         ; preds = %for.cond
  store i32 0, ptr %j, align 4
  br label %for.cond19

for.cond19:                                       ; preds = %for.inc, %for.body
  %2 = load i32, ptr %j, align 4
  %3 = load i32, ptr %n.addr, align 4
  %cmp20 = icmp slt i32 %2, %3
  br i1 %cmp20, label %for.body21, label %for.end

for.body21:                                       ; preds = %for.cond19
  %4 = load ptr, ptr %u1.addr, align 8
  %5 = load ptr, ptr %u1.addr, align 8
  %6 = load i32, ptr %i, align 4
  %conv = sext i32 %6 to i64
  %call22 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_u1_105103839030392, ptr noundef %5, i64 noundef %conv, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 57, i32 noundef 26, ptr noundef @.str.60)
  %arrayidx = getelementptr inbounds double, ptr %4, i64 %call22
  %7 = load double, ptr %arrayidx, align 8
  %8 = load ptr, ptr %v1.addr, align 8
  %9 = load ptr, ptr %v1.addr, align 8
  %10 = load i32, ptr %j, align 4
  %conv23 = sext i32 %10 to i64
  %call24 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_v1_105103839030648, ptr noundef %9, i64 noundef %conv23, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 57, i32 noundef 34, ptr noundef @.str.70)
  %arrayidx25 = getelementptr inbounds double, ptr %8, i64 %call24
  %11 = load double, ptr %arrayidx25, align 8
  %12 = load ptr, ptr %u2.addr, align 8
  %13 = load ptr, ptr %u2.addr, align 8
  %14 = load i32, ptr %i, align 4
  %conv26 = sext i32 %14 to i64
  %call27 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_u2_105103839030520, ptr noundef %13, i64 noundef %conv26, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 57, i32 noundef 42, ptr noundef @.str.61)
  %arrayidx28 = getelementptr inbounds double, ptr %12, i64 %call27
  %15 = load double, ptr %arrayidx28, align 8
  %16 = load ptr, ptr %v2.addr, align 8
  %17 = load ptr, ptr %v2.addr, align 8
  %18 = load i32, ptr %j, align 4
  %conv29 = sext i32 %18 to i64
  %call30 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_v2_105103839030776, ptr noundef %17, i64 noundef %conv29, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 57, i32 noundef 50, ptr noundef @.str.71)
  %arrayidx31 = getelementptr inbounds double, ptr %16, i64 %call30
  %19 = load double, ptr %arrayidx31, align 8
  %mul32 = fmul double %15, %19
  %20 = call double @llvm.fmuladd.f64(double %7, double %11, double %mul32)
  %21 = load ptr, ptr %A.addr, align 8
  %22 = load ptr, ptr %A.addr, align 8
  %23 = load i32, ptr %i, align 4
  %24 = load i32, ptr %n.addr, align 4
  %mul = mul nsw i32 %23, %24
  %25 = load i32, ptr %j, align 4
  %add = add nsw i32 %mul, %25
  %conv33 = sext i32 %add to i64
  %call34 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_A_105103839030264, ptr noundef %22, i64 noundef %conv33, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 57, i32 noundef 9, ptr noundef @.str.68)
  %arrayidx35 = getelementptr inbounds double, ptr %21, i64 %call34
  %26 = load double, ptr %arrayidx35, align 8
  %add36 = fadd double %26, %20
  store double %add36, ptr %arrayidx35, align 8
  br label %_RV_lbl_105103839033840

_RV_lbl_105103839033840:                          ; preds = %for.body21
  %27 = load i8, ptr %_RV_ret_flag, align 1
  %tobool = icmp ne i8 %27, 0
  br i1 %tobool, label %if.then, label %if.end

if.then:                                          ; preds = %_RV_lbl_105103839033840
  br label %_RV_lbl_105103839033920

if.end:                                           ; preds = %_RV_lbl_105103839033840
  %28 = load i8, ptr %_RV_bc_flag_105103839033840, align 1
  %conv37 = zext i8 %28 to i32
  %cmp38 = icmp eq i32 %conv37, 1
  br i1 %cmp38, label %if.then40, label %if.end41

if.then40:                                        ; preds = %if.end
  store i8 0, ptr %_RV_bc_flag_105103839033840, align 1
  br label %for.end

if.end41:                                         ; preds = %if.end
  %29 = load i8, ptr %_RV_bc_flag_105103839033840, align 1
  %conv42 = zext i8 %29 to i32
  %cmp43 = icmp eq i32 %conv42, 2
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %if.end41
  store i8 0, ptr %_RV_bc_flag_105103839033840, align 1
  br label %if.end46

if.end46:                                         ; preds = %if.then45, %if.end41
  br label %for.inc

for.inc:                                          ; preds = %if.end46
  %30 = load i32, ptr %j, align 4
  %inc = add nsw i32 %30, 1
  store i32 %inc, ptr %j, align 4
  br label %for.cond19, !llvm.loop !37

for.end:                                          ; preds = %if.then40, %for.cond19
  br label %_RV_lbl_105103839033920

_RV_lbl_105103839033920:                          ; preds = %for.end, %if.then
  %31 = load i8, ptr %_RV_ret_flag, align 1
  %tobool47 = icmp ne i8 %31, 0
  br i1 %tobool47, label %if.then48, label %if.end49

if.then48:                                        ; preds = %_RV_lbl_105103839033920
  br label %_RV_lbl_105103839038344

if.end49:                                         ; preds = %_RV_lbl_105103839033920
  %32 = load i8, ptr %_RV_bc_flag_105103839033920, align 1
  %conv50 = zext i8 %32 to i32
  %cmp51 = icmp eq i32 %conv50, 1
  br i1 %cmp51, label %if.then53, label %if.end54

if.then53:                                        ; preds = %if.end49
  store i8 0, ptr %_RV_bc_flag_105103839033920, align 1
  br label %for.end62

if.end54:                                         ; preds = %if.end49
  %33 = load i8, ptr %_RV_bc_flag_105103839033920, align 1
  %conv55 = zext i8 %33 to i32
  %cmp56 = icmp eq i32 %conv55, 2
  br i1 %cmp56, label %if.then58, label %if.end59

if.then58:                                        ; preds = %if.end54
  store i8 0, ptr %_RV_bc_flag_105103839033920, align 1
  br label %if.end59

if.end59:                                         ; preds = %if.then58, %if.end54
  br label %for.inc60

for.inc60:                                        ; preds = %if.end59
  %34 = load i32, ptr %i, align 4
  %inc61 = add nsw i32 %34, 1
  store i32 %inc61, ptr %i, align 4
  br label %for.cond, !llvm.loop !38

for.end62:                                        ; preds = %if.then53, %for.cond
  store i32 0, ptr %i63, align 4
  br label %for.cond64

for.cond64:                                       ; preds = %for.inc115, %for.end62
  %35 = load i32, ptr %i63, align 4
  %36 = load i32, ptr %n.addr, align 4
  %cmp65 = icmp slt i32 %35, %36
  br i1 %cmp65, label %for.body67, label %for.end117

for.body67:                                       ; preds = %for.cond64
  store i32 0, ptr %j68, align 4
  br label %for.cond69

for.cond69:                                       ; preds = %for.inc99, %for.body67
  %37 = load i32, ptr %j68, align 4
  %38 = load i32, ptr %n.addr, align 4
  %cmp70 = icmp slt i32 %37, %38
  br i1 %cmp70, label %for.body72, label %for.end101

for.body72:                                       ; preds = %for.cond69
  %39 = load double, ptr %beta.addr, align 8
  %40 = load ptr, ptr %A.addr, align 8
  %41 = load ptr, ptr %A.addr, align 8
  %42 = load i32, ptr %j68, align 4
  %43 = load i32, ptr %n.addr, align 4
  %mul73 = mul nsw i32 %42, %43
  %44 = load i32, ptr %i63, align 4
  %add74 = add nsw i32 %mul73, %44
  %conv75 = sext i32 %add74 to i64
  %call76 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_A_105103839030264, ptr noundef %41, i64 noundef %conv75, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 63, i32 noundef 24, ptr noundef @.str.72)
  %arrayidx77 = getelementptr inbounds double, ptr %40, i64 %call76
  %45 = load double, ptr %arrayidx77, align 8
  %mul78 = fmul double %39, %45
  %46 = load ptr, ptr %y.addr, align 8
  %47 = load ptr, ptr %y.addr, align 8
  %48 = load i32, ptr %j68, align 4
  %conv79 = sext i32 %48 to i64
  %call80 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_y_105103839031160, ptr noundef %47, i64 noundef %conv79, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 63, i32 noundef 39, ptr noundef @.str.73)
  %arrayidx81 = getelementptr inbounds double, ptr %46, i64 %call80
  %49 = load double, ptr %arrayidx81, align 8
  %50 = load ptr, ptr %x.addr, align 8
  %51 = load ptr, ptr %x.addr, align 8
  %52 = load i32, ptr %i63, align 4
  %conv83 = sext i32 %52 to i64
  %call84 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_x_105103839031032, ptr noundef %51, i64 noundef %conv83, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 63, i32 noundef 9, ptr noundef @.str.66)
  %arrayidx85 = getelementptr inbounds double, ptr %50, i64 %call84
  %53 = load double, ptr %arrayidx85, align 8
  %54 = call double @llvm.fmuladd.f64(double %mul78, double %49, double %53)
  store double %54, ptr %arrayidx85, align 8
  br label %_RV_lbl_105103839035592

_RV_lbl_105103839035592:                          ; preds = %for.body72
  %55 = load i8, ptr %_RV_ret_flag, align 1
  %tobool86 = icmp ne i8 %55, 0
  br i1 %tobool86, label %if.then87, label %if.end88

if.then87:                                        ; preds = %_RV_lbl_105103839035592
  br label %_RV_lbl_105103839035672

if.end88:                                         ; preds = %_RV_lbl_105103839035592
  %56 = load i8, ptr %_RV_bc_flag_105103839035592, align 1
  %conv89 = zext i8 %56 to i32
  %cmp90 = icmp eq i32 %conv89, 1
  br i1 %cmp90, label %if.then92, label %if.end93

if.then92:                                        ; preds = %if.end88
  store i8 0, ptr %_RV_bc_flag_105103839035592, align 1
  br label %for.end101

if.end93:                                         ; preds = %if.end88
  %57 = load i8, ptr %_RV_bc_flag_105103839035592, align 1
  %conv94 = zext i8 %57 to i32
  %cmp95 = icmp eq i32 %conv94, 2
  br i1 %cmp95, label %if.then97, label %if.end98

if.then97:                                        ; preds = %if.end93
  store i8 0, ptr %_RV_bc_flag_105103839035592, align 1
  br label %if.end98

if.end98:                                         ; preds = %if.then97, %if.end93
  br label %for.inc99

for.inc99:                                        ; preds = %if.end98
  %58 = load i32, ptr %j68, align 4
  %inc100 = add nsw i32 %58, 1
  store i32 %inc100, ptr %j68, align 4
  br label %for.cond69, !llvm.loop !39

for.end101:                                       ; preds = %if.then92, %for.cond69
  br label %_RV_lbl_105103839035672

_RV_lbl_105103839035672:                          ; preds = %for.end101, %if.then87
  %59 = load i8, ptr %_RV_ret_flag, align 1
  %tobool102 = icmp ne i8 %59, 0
  br i1 %tobool102, label %if.then103, label %if.end104

if.then103:                                       ; preds = %_RV_lbl_105103839035672
  br label %_RV_lbl_105103839038344

if.end104:                                        ; preds = %_RV_lbl_105103839035672
  %60 = load i8, ptr %_RV_bc_flag_105103839035672, align 1
  %conv105 = zext i8 %60 to i32
  %cmp106 = icmp eq i32 %conv105, 1
  br i1 %cmp106, label %if.then108, label %if.end109

if.then108:                                       ; preds = %if.end104
  store i8 0, ptr %_RV_bc_flag_105103839035672, align 1
  br label %for.end117

if.end109:                                        ; preds = %if.end104
  %61 = load i8, ptr %_RV_bc_flag_105103839035672, align 1
  %conv110 = zext i8 %61 to i32
  %cmp111 = icmp eq i32 %conv110, 2
  br i1 %cmp111, label %if.then113, label %if.end114

if.then113:                                       ; preds = %if.end109
  store i8 0, ptr %_RV_bc_flag_105103839035672, align 1
  br label %if.end114

if.end114:                                        ; preds = %if.then113, %if.end109
  br label %for.inc115

for.inc115:                                       ; preds = %if.end114
  %62 = load i32, ptr %i63, align 4
  %inc116 = add nsw i32 %62, 1
  store i32 %inc116, ptr %i63, align 4
  br label %for.cond64, !llvm.loop !40

for.end117:                                       ; preds = %if.then108, %for.cond64
  store i32 0, ptr %i118, align 4
  br label %for.cond119

for.cond119:                                      ; preds = %for.inc143, %for.end117
  %63 = load i32, ptr %i118, align 4
  %64 = load i32, ptr %n.addr, align 4
  %cmp120 = icmp slt i32 %63, %64
  br i1 %cmp120, label %for.body122, label %for.end145

for.body122:                                      ; preds = %for.cond119
  %65 = load ptr, ptr %z.addr, align 8
  %66 = load ptr, ptr %z.addr, align 8
  %67 = load i32, ptr %i118, align 4
  %conv123 = sext i32 %67 to i64
  %call124 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_z_105103839031288, ptr noundef %66, i64 noundef %conv123, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 68, i32 noundef 15, ptr noundef @.str.65)
  %arrayidx125 = getelementptr inbounds double, ptr %65, i64 %call124
  %68 = load double, ptr %arrayidx125, align 8
  %69 = load ptr, ptr %x.addr, align 8
  %70 = load ptr, ptr %x.addr, align 8
  %71 = load i32, ptr %i118, align 4
  %conv126 = sext i32 %71 to i64
  %call127 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_x_105103839031032, ptr noundef %70, i64 noundef %conv126, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 68, i32 noundef 7, ptr noundef @.str.66)
  %arrayidx128 = getelementptr inbounds double, ptr %69, i64 %call127
  %72 = load double, ptr %arrayidx128, align 8
  %add129 = fadd double %72, %68
  store double %add129, ptr %arrayidx128, align 8
  br label %_RV_lbl_105103839036496

_RV_lbl_105103839036496:                          ; preds = %for.body122
  %73 = load i8, ptr %_RV_ret_flag, align 1
  %tobool130 = icmp ne i8 %73, 0
  br i1 %tobool130, label %if.then131, label %if.end132

if.then131:                                       ; preds = %_RV_lbl_105103839036496
  br label %_RV_lbl_105103839038344

if.end132:                                        ; preds = %_RV_lbl_105103839036496
  %74 = load i8, ptr %_RV_bc_flag_105103839036496, align 1
  %conv133 = zext i8 %74 to i32
  %cmp134 = icmp eq i32 %conv133, 1
  br i1 %cmp134, label %if.then136, label %if.end137

if.then136:                                       ; preds = %if.end132
  store i8 0, ptr %_RV_bc_flag_105103839036496, align 1
  br label %for.end145

if.end137:                                        ; preds = %if.end132
  %75 = load i8, ptr %_RV_bc_flag_105103839036496, align 1
  %conv138 = zext i8 %75 to i32
  %cmp139 = icmp eq i32 %conv138, 2
  br i1 %cmp139, label %if.then141, label %if.end142

if.then141:                                       ; preds = %if.end137
  store i8 0, ptr %_RV_bc_flag_105103839036496, align 1
  br label %if.end142

if.end142:                                        ; preds = %if.then141, %if.end137
  br label %for.inc143

for.inc143:                                       ; preds = %if.end142
  %76 = load i32, ptr %i118, align 4
  %inc144 = add nsw i32 %76, 1
  store i32 %inc144, ptr %i118, align 4
  br label %for.cond119, !llvm.loop !41

for.end145:                                       ; preds = %if.then136, %for.cond119
  store i32 0, ptr %i146, align 4
  br label %for.cond147

for.cond147:                                      ; preds = %for.inc198, %for.end145
  %77 = load i32, ptr %i146, align 4
  %78 = load i32, ptr %n.addr, align 4
  %cmp148 = icmp slt i32 %77, %78
  br i1 %cmp148, label %for.body150, label %for.end200

for.body150:                                      ; preds = %for.cond147
  store i32 0, ptr %j151, align 4
  br label %for.cond152

for.cond152:                                      ; preds = %for.inc182, %for.body150
  %79 = load i32, ptr %j151, align 4
  %80 = load i32, ptr %n.addr, align 4
  %cmp153 = icmp slt i32 %79, %80
  br i1 %cmp153, label %for.body155, label %for.end184

for.body155:                                      ; preds = %for.cond152
  %81 = load double, ptr %alpha.addr, align 8
  %82 = load ptr, ptr %A.addr, align 8
  %83 = load ptr, ptr %A.addr, align 8
  %84 = load i32, ptr %i146, align 4
  %85 = load i32, ptr %n.addr, align 4
  %mul156 = mul nsw i32 %84, %85
  %86 = load i32, ptr %j151, align 4
  %add157 = add nsw i32 %mul156, %86
  %conv158 = sext i32 %add157 to i64
  %call159 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_A_105103839030264, ptr noundef %83, i64 noundef %conv158, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 73, i32 noundef 25, ptr noundef @.str.68)
  %arrayidx160 = getelementptr inbounds double, ptr %82, i64 %call159
  %87 = load double, ptr %arrayidx160, align 8
  %mul161 = fmul double %81, %87
  %88 = load ptr, ptr %x.addr, align 8
  %89 = load ptr, ptr %x.addr, align 8
  %90 = load i32, ptr %j151, align 4
  %conv162 = sext i32 %90 to i64
  %call163 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_x_105103839031032, ptr noundef %89, i64 noundef %conv162, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 73, i32 noundef 40, ptr noundef @.str.74)
  %arrayidx164 = getelementptr inbounds double, ptr %88, i64 %call163
  %91 = load double, ptr %arrayidx164, align 8
  %92 = load ptr, ptr %w.addr, align 8
  %93 = load ptr, ptr %w.addr, align 8
  %94 = load i32, ptr %i146, align 4
  %conv166 = sext i32 %94 to i64
  %call167 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_w_105103839030904, ptr noundef %93, i64 noundef %conv166, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.69, i32 noundef 73, i32 noundef 9, ptr noundef @.str.67)
  %arrayidx168 = getelementptr inbounds double, ptr %92, i64 %call167
  %95 = load double, ptr %arrayidx168, align 8
  %96 = call double @llvm.fmuladd.f64(double %mul161, double %91, double %95)
  store double %96, ptr %arrayidx168, align 8
  br label %_RV_lbl_105103839038184

_RV_lbl_105103839038184:                          ; preds = %for.body155
  %97 = load i8, ptr %_RV_ret_flag, align 1
  %tobool169 = icmp ne i8 %97, 0
  br i1 %tobool169, label %if.then170, label %if.end171

if.then170:                                       ; preds = %_RV_lbl_105103839038184
  br label %_RV_lbl_105103839038264

if.end171:                                        ; preds = %_RV_lbl_105103839038184
  %98 = load i8, ptr %_RV_bc_flag_105103839038184, align 1
  %conv172 = zext i8 %98 to i32
  %cmp173 = icmp eq i32 %conv172, 1
  br i1 %cmp173, label %if.then175, label %if.end176

if.then175:                                       ; preds = %if.end171
  store i8 0, ptr %_RV_bc_flag_105103839038184, align 1
  br label %for.end184

if.end176:                                        ; preds = %if.end171
  %99 = load i8, ptr %_RV_bc_flag_105103839038184, align 1
  %conv177 = zext i8 %99 to i32
  %cmp178 = icmp eq i32 %conv177, 2
  br i1 %cmp178, label %if.then180, label %if.end181

if.then180:                                       ; preds = %if.end176
  store i8 0, ptr %_RV_bc_flag_105103839038184, align 1
  br label %if.end181

if.end181:                                        ; preds = %if.then180, %if.end176
  br label %for.inc182

for.inc182:                                       ; preds = %if.end181
  %100 = load i32, ptr %j151, align 4
  %inc183 = add nsw i32 %100, 1
  store i32 %inc183, ptr %j151, align 4
  br label %for.cond152, !llvm.loop !42

for.end184:                                       ; preds = %if.then175, %for.cond152
  br label %_RV_lbl_105103839038264

_RV_lbl_105103839038264:                          ; preds = %for.end184, %if.then170
  %101 = load i8, ptr %_RV_ret_flag, align 1
  %tobool185 = icmp ne i8 %101, 0
  br i1 %tobool185, label %if.then186, label %if.end187

if.then186:                                       ; preds = %_RV_lbl_105103839038264
  br label %_RV_lbl_105103839038344

if.end187:                                        ; preds = %_RV_lbl_105103839038264
  %102 = load i8, ptr %_RV_bc_flag_105103839038264, align 1
  %conv188 = zext i8 %102 to i32
  %cmp189 = icmp eq i32 %conv188, 1
  br i1 %cmp189, label %if.then191, label %if.end192

if.then191:                                       ; preds = %if.end187
  store i8 0, ptr %_RV_bc_flag_105103839038264, align 1
  br label %for.end200

if.end192:                                        ; preds = %if.end187
  %103 = load i8, ptr %_RV_bc_flag_105103839038264, align 1
  %conv193 = zext i8 %103 to i32
  %cmp194 = icmp eq i32 %conv193, 2
  br i1 %cmp194, label %if.then196, label %if.end197

if.then196:                                       ; preds = %if.end192
  store i8 0, ptr %_RV_bc_flag_105103839038264, align 1
  br label %if.end197

if.end197:                                        ; preds = %if.then196, %if.end192
  br label %for.inc198

for.inc198:                                       ; preds = %if.end197
  %104 = load i32, ptr %i146, align 4
  %inc199 = add nsw i32 %104, 1
  store i32 %inc199, ptr %i146, align 4
  br label %for.cond147, !llvm.loop !43

for.end200:                                       ; preds = %if.then191, %for.cond147
  br label %_RV_lbl_105103839038344

_RV_lbl_105103839038344:                          ; preds = %for.end200, %if.then186, %if.then131, %if.then103, %if.then48
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_A_105103839030264)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u1_105103839030392)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_u2_105103839030520)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v1_105103839030648)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_v2_105103839030776)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_w_105103839030904)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_x_105103839031032)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_y_105103839031160)
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_z_105103839031288)
  %105 = load ptr, ptr %__RV_stack_sa, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %105, i32 0, i32 0
  store i32 0, ptr %stat, align 8
  %106 = load ptr, ptr %__RV_stack_sa, align 8
  %call201 = call i32 @__RV_stat_node_dec(ptr noundef %106)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #10

; Function Attrs: noinline nounwind optnone uwtable
define internal void @print_array(i32 noundef %n, ptr noundef %w) #0 {
entry:
  %n.addr = alloca i32, align 4
  %w.addr = alloca ptr, align 8
  %__RV_stack_sa = alloca ptr, align 8
  %_RV_ret_flag = alloca i8, align 1
  %_RV_bc_flag_105103839029448 = alloca i8, align 1
  %_RV_pmd_w_105103839027152 = alloca %struct.__RV_pmd, align 8
  %_RV_param_pmds = alloca ptr, align 8
  %i = alloca i32, align 4
  store i32 %n, ptr %n.addr, align 4
  store ptr %w, ptr %w.addr, align 8
  %call = call ptr @__RV_stat_node_create(i32 noundef 5, i64 noundef 1)
  store ptr %call, ptr %__RV_stack_sa, align 8
  store i8 0, ptr %_RV_ret_flag, align 1
  store i8 0, ptr %_RV_bc_flag_105103839029448, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %_RV_pmd_w_105103839027152, i8 0, i64 32, i1 false)
  %call1 = call ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef @print_array, i8 noundef zeroext 0)
  %call2 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef %_RV_pmd_w_105103839027152, ptr noundef %call1)
  store ptr %call2, ptr %_RV_param_pmds, align 8
  store i32 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4
  %1 = load i32, ptr %n.addr, align 4
  %cmp = icmp slt i32 %0, %1
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %call3 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %2 = load ptr, ptr @__RV_global_sa, align 8
  %call4 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %2, i32 noundef 2, ptr noundef @.str.75, ptr noundef getelementptr inbounds (i8, ptr @.str.75, i64 8))
  %3 = load ptr, ptr @stderr, align 8
  %4 = load ptr, ptr %w.addr, align 8
  %5 = load ptr, ptr %w.addr, align 8
  %6 = load i32, ptr %i, align 4
  %conv = sext i32 %6 to i64
  %call5 = call i64 @__RV_check_dpv_ss(ptr noundef %_RV_pmd_w_105103839027152, ptr noundef %5, i64 noundef %conv, i64 noundef 8, ptr noundef @.str.31, ptr noundef @.str.76, i32 noundef 35, i32 noundef 34, ptr noundef @.str.67)
  %arrayidx = getelementptr inbounds double, ptr %4, i64 %call5
  %7 = load double, ptr %arrayidx, align 8
  %call6 = call i32 @_RV_fprintf_105103839028336(ptr noundef %call3, ptr noundef %call4, ptr noundef %3, ptr noundef @.str.75, double noundef %7)
  %8 = load i32, ptr %i, align 4
  %rem = srem i32 %8, 20
  %cmp7 = icmp eq i32 %rem, 0
  br i1 %cmp7, label %if.then, label %if.end21

if.then:                                          ; preds = %for.body
  %call9 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %9 = load ptr, ptr @__RV_global_sa, align 8
  %call10 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %9, i32 noundef 2, ptr noundef @.str.77, ptr noundef getelementptr inbounds (i8, ptr @.str.77, i64 2))
  %10 = load ptr, ptr @stderr, align 8
  %call11 = call i32 @_RV_fprintf_105103839029272(ptr noundef %call9, ptr noundef %call10, ptr noundef %10, ptr noundef @.str.77)
  br label %_RV_lbl_105103839029392

_RV_lbl_105103839029392:                          ; preds = %if.then
  %11 = load i8, ptr %_RV_ret_flag, align 1
  %tobool = icmp ne i8 %11, 0
  br i1 %tobool, label %if.then12, label %if.end

if.then12:                                        ; preds = %_RV_lbl_105103839029392
  br label %_RV_lbl_105103839029448

if.end:                                           ; preds = %_RV_lbl_105103839029392
  %12 = load i8, ptr %_RV_bc_flag_105103839029448, align 1
  %conv13 = zext i8 %12 to i32
  %cmp14 = icmp eq i32 %conv13, 1
  br i1 %cmp14, label %if.then19, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %13 = load i8, ptr %_RV_bc_flag_105103839029448, align 1
  %conv16 = zext i8 %13 to i32
  %cmp17 = icmp eq i32 %conv16, 2
  br i1 %cmp17, label %if.then19, label %if.end20

if.then19:                                        ; preds = %lor.lhs.false, %if.end
  br label %_RV_lbl_105103839029448

if.end20:                                         ; preds = %lor.lhs.false
  br label %if.end21

if.end21:                                         ; preds = %if.end20, %for.body
  br label %_RV_lbl_105103839029448

_RV_lbl_105103839029448:                          ; preds = %if.end21, %if.then19, %if.then12
  %14 = load i8, ptr %_RV_ret_flag, align 1
  %tobool22 = icmp ne i8 %14, 0
  br i1 %tobool22, label %if.then23, label %if.end24

if.then23:                                        ; preds = %_RV_lbl_105103839029448
  br label %_RV_lbl_105103839029824

if.end24:                                         ; preds = %_RV_lbl_105103839029448
  %15 = load i8, ptr %_RV_bc_flag_105103839029448, align 1
  %conv25 = zext i8 %15 to i32
  %cmp26 = icmp eq i32 %conv25, 1
  br i1 %cmp26, label %if.then28, label %if.end29

if.then28:                                        ; preds = %if.end24
  store i8 0, ptr %_RV_bc_flag_105103839029448, align 1
  br label %for.end

if.end29:                                         ; preds = %if.end24
  %16 = load i8, ptr %_RV_bc_flag_105103839029448, align 1
  %conv30 = zext i8 %16 to i32
  %cmp31 = icmp eq i32 %conv30, 2
  br i1 %cmp31, label %if.then33, label %if.end34

if.then33:                                        ; preds = %if.end29
  store i8 0, ptr %_RV_bc_flag_105103839029448, align 1
  br label %if.end34

if.end34:                                         ; preds = %if.then33, %if.end29
  br label %for.inc

for.inc:                                          ; preds = %if.end34
  %17 = load i32, ptr %i, align 4
  %inc = add nsw i32 %17, 1
  store i32 %inc, ptr %i, align 4
  br label %for.cond, !llvm.loop !44

for.end:                                          ; preds = %if.then28, %for.cond
  %call35 = call ptr @__RV_pmd_tbl_lookup(ptr noundef @stderr)
  %18 = load ptr, ptr @__RV_global_sa, align 8
  %call36 = call ptr @__RV_pmd_create(ptr noundef null, ptr noundef %18, i32 noundef 2, ptr noundef @.str.77, ptr noundef getelementptr inbounds (i8, ptr @.str.77, i64 2))
  %19 = load ptr, ptr @stderr, align 8
  %call37 = call i32 @_RV_fprintf_105103839029704(ptr noundef %call35, ptr noundef %call36, ptr noundef %19, ptr noundef @.str.77)
  br label %_RV_lbl_105103839029824

_RV_lbl_105103839029824:                          ; preds = %for.end, %if.then23
  call void @__RV_pmd_set_null(ptr noundef %_RV_pmd_w_105103839027152)
  %20 = load ptr, ptr %__RV_stack_sa, align 8
  %stat = getelementptr inbounds %struct.__RV_stat_node, ptr %20, i32 0, i32 0
  store i32 0, ptr %stat, align 8
  %21 = load ptr, ptr %__RV_stack_sa, align 8
  %call38 = call i32 @__RV_stat_node_dec(ptr noundef %21)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839028336(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %stream, ptr noundef %fmt, double noundef %vp2) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %vp2.addr = alloca double, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [3 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  store double %vp2, ptr %vp2.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 3, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [3 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !45

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 1
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.78, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 35, i32 noundef 21, ptr noundef @.str.79)
  %49 = load ptr, ptr %stream.addr, align 8
  %50 = load double, ptr %vp2.addr, align 8
  %call80 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.75, double noundef %50)
  store i32 %call80, ptr %ret, align 4
  %51 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %51)
  %52 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %52)
  %53 = load i32, ptr %ret, align 4
  ret i32 %53
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839029272(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %stream, ptr noundef %fmt) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [2 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 2, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !46

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 0
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.80, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 37, i32 noundef 23, ptr noundef @.str.81)
  %49 = load ptr, ptr %stream.addr, align 8
  %call80 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.77)
  store i32 %call80, ptr %ret, align 4
  %50 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %50)
  %51 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %51)
  %52 = load i32, ptr %ret, align 4
  ret i32 %52
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_RV_fprintf_105103839029704(ptr noundef %stm_pmd, ptr noundef %fmt_pmd, ptr noundef %stream, ptr noundef %fmt) #0 {
entry:
  %stm_pmd.addr = alloca ptr, align 8
  %fmt_pmd.addr = alloca ptr, align 8
  %stream.addr = alloca ptr, align 8
  %fmt.addr = alloca ptr, align 8
  %ret = alloca i32, align 4
  %p = alloca ptr, align 8
  %is_string = alloca [2 x i8], align 1
  %fmt_cnt = alloca i8, align 1
  %i = alloca i8, align 1
  store ptr %stm_pmd, ptr %stm_pmd.addr, align 8
  store ptr %fmt_pmd, ptr %fmt_pmd.addr, align 8
  store ptr %stream, ptr %stream.addr, align 8
  store ptr %fmt, ptr %fmt.addr, align 8
  %0 = load ptr, ptr %fmt.addr, align 8
  store ptr %0, ptr %p, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %is_string, i8 0, i64 2, i1 false)
  store i8 0, ptr %fmt_cnt, align 1
  store i8 2, ptr %i, align 1
  br label %while.cond

while.cond:                                       ; preds = %if.end69, %entry
  %1 = load ptr, ptr %p, align 8
  %tobool = icmp ne ptr %1, null
  br i1 %tobool, label %land.rhs, label %land.end

land.rhs:                                         ; preds = %while.cond
  %2 = load ptr, ptr %p, align 8
  %3 = load i8, ptr %2, align 1
  %conv = sext i8 %3 to i32
  %cmp = icmp ne i32 %conv, 0
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp, %land.rhs ]
  br i1 %4, label %while.body, label %while.end

while.body:                                       ; preds = %land.end
  %5 = load ptr, ptr %p, align 8
  %6 = load i8, ptr %5, align 1
  %conv2 = sext i8 %6 to i32
  %cmp3 = icmp eq i32 %conv2, 37
  br i1 %cmp3, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %while.body
  %7 = load ptr, ptr %p, align 8
  %add.ptr = getelementptr inbounds i8, ptr %7, i64 1
  %8 = load i8, ptr %add.ptr, align 1
  %conv5 = sext i8 %8 to i32
  %cmp6 = icmp eq i32 %conv5, 37
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %9 = load ptr, ptr %p, align 8
  %add.ptr8 = getelementptr inbounds i8, ptr %9, i64 2
  store ptr %add.ptr8, ptr %p, align 8
  br label %if.end69

if.else:                                          ; preds = %land.lhs.true, %while.body
  %10 = load ptr, ptr %p, align 8
  %11 = load i8, ptr %10, align 1
  %conv9 = sext i8 %11 to i32
  %cmp10 = icmp eq i32 %conv9, 37
  br i1 %cmp10, label %land.lhs.true12, label %if.else26

land.lhs.true12:                                  ; preds = %if.else
  %12 = load ptr, ptr %p, align 8
  %add.ptr13 = getelementptr inbounds i8, ptr %12, i64 1
  %13 = load i8, ptr %add.ptr13, align 1
  %conv14 = sext i8 %13 to i32
  %cmp15 = icmp eq i32 %conv14, 42
  br i1 %cmp15, label %land.lhs.true17, label %if.else26

land.lhs.true17:                                  ; preds = %land.lhs.true12
  %14 = load ptr, ptr %p, align 8
  %add.ptr18 = getelementptr inbounds i8, ptr %14, i64 2
  %15 = load i8, ptr %add.ptr18, align 1
  %conv19 = sext i8 %15 to i32
  %cmp20 = icmp eq i32 %conv19, 100
  br i1 %cmp20, label %if.then22, label %if.else26

if.then22:                                        ; preds = %land.lhs.true17
  %16 = load ptr, ptr %p, align 8
  %add.ptr23 = getelementptr inbounds i8, ptr %16, i64 3
  store ptr %add.ptr23, ptr %p, align 8
  %17 = load i8, ptr %fmt_cnt, align 1
  %conv24 = zext i8 %17 to i32
  %add = add nsw i32 %conv24, 2
  %conv25 = trunc i32 %add to i8
  store i8 %conv25, ptr %fmt_cnt, align 1
  br label %if.end68

if.else26:                                        ; preds = %land.lhs.true17, %land.lhs.true12, %if.else
  %18 = load ptr, ptr %p, align 8
  %19 = load i8, ptr %18, align 1
  %conv27 = sext i8 %19 to i32
  %cmp28 = icmp eq i32 %conv27, 37
  br i1 %cmp28, label %if.then30, label %if.else65

if.then30:                                        ; preds = %if.else26
  br label %do.body

do.body:                                          ; preds = %do.cond, %if.then30
  %20 = load ptr, ptr %p, align 8
  %incdec.ptr = getelementptr inbounds i8, ptr %20, i32 1
  store ptr %incdec.ptr, ptr %p, align 8
  %21 = load ptr, ptr %p, align 8
  %22 = load i8, ptr %21, align 1
  %conv31 = sext i8 %22 to i32
  %cmp32 = icmp sle i32 48, %conv31
  br i1 %cmp32, label %land.lhs.true34, label %if.end

land.lhs.true34:                                  ; preds = %do.body
  %23 = load ptr, ptr %p, align 8
  %24 = load i8, ptr %23, align 1
  %conv35 = sext i8 %24 to i32
  %cmp36 = icmp sle i32 %conv35, 57
  br i1 %cmp36, label %if.then38, label %if.end

if.then38:                                        ; preds = %land.lhs.true34
  br label %do.cond

if.end:                                           ; preds = %land.lhs.true34, %do.body
  %25 = load ptr, ptr %p, align 8
  %26 = load i8, ptr %25, align 1
  %conv39 = sext i8 %26 to i32
  %cmp40 = icmp eq i32 %conv39, 46
  br i1 %cmp40, label %if.then45, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %if.end
  %27 = load ptr, ptr %p, align 8
  %28 = load i8, ptr %27, align 1
  %conv42 = sext i8 %28 to i32
  %cmp43 = icmp eq i32 %conv42, 42
  br i1 %cmp43, label %if.then45, label %if.end46

if.then45:                                        ; preds = %lor.lhs.false, %if.end
  br label %do.cond

if.end46:                                         ; preds = %lor.lhs.false
  %29 = load ptr, ptr %p, align 8
  %30 = load i8, ptr %29, align 1
  %conv47 = sext i8 %30 to i32
  %cmp48 = icmp eq i32 %conv47, 115
  br i1 %cmp48, label %if.then50, label %if.else51

if.then50:                                        ; preds = %if.end46
  %31 = load i8, ptr %i, align 1
  %inc = add i8 %31, 1
  store i8 %inc, ptr %i, align 1
  %idxprom = zext i8 %31 to i64
  %arrayidx = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom
  store i8 1, ptr %arrayidx, align 1
  br label %do.end

if.else51:                                        ; preds = %if.end46
  %32 = load ptr, ptr %p, align 8
  %33 = load i8, ptr %32, align 1
  %conv52 = sext i8 %33 to i32
  %cmp53 = icmp eq i32 %conv52, 91
  br i1 %cmp53, label %if.then55, label %if.else59

if.then55:                                        ; preds = %if.else51
  %34 = load i8, ptr %i, align 1
  %inc56 = add i8 %34, 1
  store i8 %inc56, ptr %i, align 1
  %idxprom57 = zext i8 %34 to i64
  %arrayidx58 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom57
  store i8 1, ptr %arrayidx58, align 1
  br label %do.end

if.else59:                                        ; preds = %if.else51
  %35 = load i8, ptr %i, align 1
  %inc60 = add i8 %35, 1
  store i8 %inc60, ptr %i, align 1
  %idxprom61 = zext i8 %35 to i64
  %arrayidx62 = getelementptr inbounds [2 x i8], ptr %is_string, i64 0, i64 %idxprom61
  store i8 0, ptr %arrayidx62, align 1
  br label %do.end

do.cond:                                          ; preds = %if.then45, %if.then38
  br i1 true, label %do.body, label %do.end

do.end:                                           ; preds = %do.cond, %if.else59, %if.then55, %if.then50
  %36 = load ptr, ptr %p, align 8
  %incdec.ptr63 = getelementptr inbounds i8, ptr %36, i32 1
  store ptr %incdec.ptr63, ptr %p, align 8
  %37 = load i8, ptr %fmt_cnt, align 1
  %inc64 = add i8 %37, 1
  store i8 %inc64, ptr %fmt_cnt, align 1
  br label %if.end67

if.else65:                                        ; preds = %if.else26
  %38 = load ptr, ptr %p, align 8
  %incdec.ptr66 = getelementptr inbounds i8, ptr %38, i32 1
  store ptr %incdec.ptr66, ptr %p, align 8
  br label %if.end67

if.end67:                                         ; preds = %if.else65, %do.end
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then22
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then
  br label %while.cond, !llvm.loop !47

while.end:                                        ; preds = %land.end
  %39 = load i8, ptr %fmt_cnt, align 1
  %conv70 = zext i8 %39 to i32
  %cmp71 = icmp sgt i32 %conv70, 0
  br i1 %cmp71, label %if.then73, label %if.end76

if.then73:                                        ; preds = %while.end
  %40 = load ptr, ptr @stderr, align 8
  %call = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.50)
  %41 = load ptr, ptr @stderr, align 8
  %42 = load i8, ptr %fmt_cnt, align 1
  %conv74 = zext i8 %42 to i32
  %call75 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef @.str.82, i32 noundef %conv74)
  br label %if.end76

if.end76:                                         ; preds = %if.then73, %while.end
  %43 = load ptr, ptr %stm_pmd.addr, align 8
  %44 = load ptr, ptr %stream.addr, align 8
  %call77 = call ptr @__RV_check_dpv(ptr noundef %43, ptr noundef %44, i64 noundef 216, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 149, i32 noundef 16, ptr noundef @.str.53)
  %45 = load ptr, ptr %fmt_pmd.addr, align 8
  %46 = load ptr, ptr %fmt.addr, align 8
  %47 = load ptr, ptr %p, align 8
  %48 = load ptr, ptr %fmt.addr, align 8
  %sub.ptr.lhs.cast = ptrtoint ptr %47 to i64
  %sub.ptr.rhs.cast = ptrtoint ptr %48 to i64
  %sub.ptr.sub = sub i64 %sub.ptr.lhs.cast, %sub.ptr.rhs.cast
  %add78 = add nsw i64 %sub.ptr.sub, 1
  %call79 = call ptr @__RV_check_dpv(ptr noundef %45, ptr noundef %46, i64 noundef %add78, ptr noundef @.str.31, ptr noundef @.str.52, i32 noundef 40, i32 noundef 19, ptr noundef @.str.81)
  %49 = load ptr, ptr %stream.addr, align 8
  %call80 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.77)
  store i32 %call80, ptr %ret, align 4
  %50 = load ptr, ptr %stm_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %50)
  %51 = load ptr, ptr %fmt_pmd.addr, align 8
  call void @__RV_pmd_free_null_ptr(ptr noundef %51)
  %52 = load i32, ptr %ret, align 4
  ret i32 %52
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind allocsize(0,1) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind allocsize(1) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nosync nounwind willreturn }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #10 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind allocsize(0) }
attributes #12 = { nounwind }
attributes #13 = { noreturn nounwind }
attributes #14 = { nounwind willreturn memory(read) }
attributes #15 = { nounwind allocsize(0,1) }
attributes #16 = { nounwind allocsize(1) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 17.0.6"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = distinct !{!12, !7}
!13 = distinct !{!13, !7}
!14 = distinct !{!14, !7}
!15 = distinct !{!15, !7}
!16 = distinct !{!16, !7}
!17 = distinct !{!17, !7}
!18 = distinct !{!18, !7}
!19 = distinct !{!19, !7}
!20 = distinct !{!20, !7}
!21 = distinct !{!21, !7}
!22 = distinct !{!22, !7}
!23 = distinct !{!23, !7}
!24 = distinct !{!24, !7}
!25 = distinct !{!25, !7}
!26 = distinct !{!26, !7}
!27 = distinct !{!27, !7}
!28 = distinct !{!28, !7}
!29 = distinct !{!29, !7}
!30 = distinct !{!30, !7}
!31 = distinct !{!31, !7}
!32 = distinct !{!32, !7}
!33 = distinct !{!33, !7}
!34 = distinct !{!34, !7}
!35 = distinct !{!35, !7}
!36 = distinct !{!36, !7}
!37 = distinct !{!37, !7}
!38 = distinct !{!38, !7}
!39 = distinct !{!39, !7}
!40 = distinct !{!40, !7}
!41 = distinct !{!41, !7}
!42 = distinct !{!42, !7}
!43 = distinct !{!43, !7}
!44 = distinct !{!44, !7}
!45 = distinct !{!45, !7}
!46 = distinct !{!46, !7}
!47 = distinct !{!47, !7}
