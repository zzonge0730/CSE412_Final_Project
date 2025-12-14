; ModuleID = 'examples/llvm17/MoveC-jacobi-2d.c'
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v64:64:64-v128:128:128-a0:0:64-s0:64:64-f80:128:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct._IO_FILE = type { i32, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, %struct._IO_marker*, %struct._IO_FILE*, i32, i32, i64, i16, i8, [1 x i8], i8*, i64, %struct._IO_codecvt*, %struct._IO_wide_data*, %struct._IO_FILE*, i8*, i64, i32, [20 x i8] }
%struct._IO_marker = type opaque
%struct._IO_codecvt = type opaque
%struct._IO_wide_data = type opaque
%struct.__RV_pmd = type { i8*, i8*, %struct.__RV_stat_node*, i8 }
%struct.__RV_stat_node = type { i32, i64 }
%struct.__RV_hashtbl = type { i8**, i64, i64, i64 }
%struct.__RV_fmd_pmd = type { i8*, i8*, %struct.__RV_stat_node* }
%struct.__RV_fmd = type { %struct.__RV_fmd_pmd*, i8, void ()*, %struct.__RV_fmd* }
%struct._G_fpos_t = type { i64, %struct.__mbstate_t }
%struct.__mbstate_t = type { i32, %union.anon }
%union.anon = type { i32 }
%struct.__va_list_tag = type { i32, i32, i8*, i8* }
%struct.fd_set = type { [16 x i64] }
%struct.timeval = type { i64, i64 }

@__RV_error_count = global i64 0, align 8
@stderr = external global %struct._IO_FILE*
@.str = private unnamed_addr constant [20 x i8] c"1 error generated.\0A\00", align 1
@.str1 = private unnamed_addr constant [23 x i8] c"%lu errors generated.\0A\00", align 1
@.str3 = private unnamed_addr constant [31 x i8] c"The pmd is [%p, %p), status = \00", align 1
@.str5 = private unnamed_addr constant [11 x i8] c"(%d, %lu)\0A\00", align 1
@.str6 = private unnamed_addr constant [43 x i8] c"error: memory leak of the block [%p, %p).\0A\00", align 1
@.str7 = private unnamed_addr constant [85 x i8] c"error: memory leak of the block [%p, %p), the last pointer is a function parameter.\0A\00", align 1
@_RV_TRIE_PRIMARY_ENTRIES = constant i64 8388608, align 8
@_RV_TRIE_SECONDARY_ENTRIES = constant i64 4194304, align 8
@.str8 = private unnamed_addr constant [27 x i8] c"trie_primary != (void *)-1\00", align 1
@.str9 = private unnamed_addr constant [30 x i8] c"examples/llvm17/_RV_memsafe.c\00", align 1
@__PRETTY_FUNCTION__.__RV_trie_create = private unnamed_addr constant [30 x i8] c"__RV_pmd **__RV_trie_create()\00", align 1
@.str10 = private unnamed_addr constant [28 x i8] c"trie_secondary != (void*)-1\00", align 1
@__PRETTY_FUNCTION__.__RV_trie_create_secondary = private unnamed_addr constant [39 x i8] c"__RV_pmd *__RV_trie_create_secondary()\00", align 1
@__RV_trie_get_trie_ref_pmd.tbl = internal global %struct.__RV_pmd** null, align 8
@__RV_hashtbl_get_hashtbl_ref_fmd.tbl = internal global %struct.__RV_hashtbl* null, align 8
@.str11 = private unnamed_addr constant [43 x i8] c"The pmd of %s (addr = %p) does not exist.\0A\00", align 1
@.str12 = private unnamed_addr constant [49 x i8] c"The pmd of %s (addr = %p) is [%p, %p), status = \00", align 1
@.str13 = private unnamed_addr constant [43 x i8] c"The fpmd of %s (param %d) does not exist.\0A\00", align 1
@.str14 = private unnamed_addr constant [49 x i8] c"The fpmd of %s (param %d) is [%p, %p), status = \00", align 1
@.str15 = private unnamed_addr constant [91 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' is NULL. [spatial error]\0A\00", align 1
@.str16 = private unnamed_addr constant [150 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str17 = private unnamed_addr constant [164 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to an invalid object (original block is [%p, %p)). [temporal error]\0A\00", align 1
@.str18 = private unnamed_addr constant [148 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) points to a function %p, not a data block. [segment error]\0A\00", align 1
@.str19 = private unnamed_addr constant [135 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p, size = %lu) is out of the block [%p, %p). [spatial error]\0A\00", align 1
@.str20 = private unnamed_addr constant [138 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str21 = private unnamed_addr constant [152 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) points to an invalid object (original block is [%p, %p)). [temporal error]\0A\00", align 1
@.str22 = private unnamed_addr constant [150 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) does not point to a function, but a data block [%p, %p). [segment error]\0A\00", align 1
@.str23 = private unnamed_addr constant [132 x i8] c"%s: In function '%s':\0A%s:%d:%d: error: dereferenced pointer '%s' (val = %p) is not the address of the function %p. [spatial error]\0A\00", align 1
@stdin = external global %struct._IO_FILE*
@_RV_tmpnam.temp_file = internal global [20 x i8] c"tmp_XXXXXX\00\00\00\00\00\00\00\00\00\00", align 16
@__RV_static_sa = common global %struct.__RV_stat_node* null, align 8
@stdout = external global %struct._IO_FILE*
@.str24 = private unnamed_addr constant [23 x i8] c"%s: In function '%s':\0A\00", align 1
@.str25 = private unnamed_addr constant [109 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) points to an invalid object (uninitialized). [spatial error]\0A\00", align 1
@.str26 = private unnamed_addr constant [137 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) points to an invalid object (original block is [%p, %p)). [temporal error][illegal free]\0A\00", align 1
@.str27 = private unnamed_addr constant [140 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) does not point to a heap object (original block is [%p, %p)). [segment error][illegal free]\0A\00", align 1
@.str28 = private unnamed_addr constant [132 x i8] c"%s:%d:%d: error: freed pointer '%s' (val = %p) is not the base address (original block is [%p, %p)). [spatial error][illegal free]\0A\00", align 1
@__RV_global_sa = common global %struct.__RV_stat_node* null, align 8
@.str29 = private unnamed_addr constant [46 x i8] c"error: unhandled call wrapper by pointer %p.\0A\00", align 1
@__RV_function_sa = common global %struct.__RV_stat_node* null, align 8
@__RV_library_sa = common global %struct.__RV_stat_node* null, align 8
@.str30 = private unnamed_addr constant [30 x i8] c"Usage: %s dump_code tsteps n\0A\00", align 1
@.str31 = private unnamed_addr constant [15 x i8] c"../jacobi-2d.c\00", align 1
@.str32 = private unnamed_addr constant [5 x i8] c"main\00", align 1
@.str33 = private unnamed_addr constant [8 x i8] c"argv[0]\00", align 1
@.str34 = private unnamed_addr constant [8 x i8] c"argv[1]\00", align 1
@.str35 = private unnamed_addr constant [5 x i8] c"atoi\00", align 1
@.str36 = private unnamed_addr constant [8 x i8] c"argv[2]\00", align 1
@.str37 = private unnamed_addr constant [8 x i8] c"argv[3]\00", align 1
@.str38 = private unnamed_addr constant [19 x i8] c"Allocation failed\0A\00", align 1
@.str39 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@.str40 = private unnamed_addr constant [2 x i8] c"A\00", align 1
@.str41 = private unnamed_addr constant [2 x i8] c"B\00", align 1
@.str42 = private unnamed_addr constant [11 x i8] c"Check: %f\0A\00", align 1
@.str43 = private unnamed_addr constant [17 x i8] c"A[mid * n + mid]\00", align 1
@.str44 = private unnamed_addr constant [40 x i8] c"../jacobi-2d.c: In function 'fprintf':\0A\00", align 1
@.str45 = private unnamed_addr constant [145 x i8] c"../jacobi-2d.c:81:21: error: the format string \22Check: %%f\5Cn\22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str46 = private unnamed_addr constant [8 x i8] c"fprintf\00", align 1
@.str47 = private unnamed_addr constant [7 x i8] c"stderr\00", align 1
@.str48 = private unnamed_addr constant [14 x i8] c"\22Check: %f\5Cn\22\00", align 1
@.str49 = private unnamed_addr constant [8 x i8] c"%0.6lf \00", align 1
@.str50 = private unnamed_addr constant [12 x i8] c"print_array\00", align 1
@.str51 = private unnamed_addr constant [13 x i8] c"A[i * n + j]\00", align 1
@.str52 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str53 = private unnamed_addr constant [135 x i8] c"../jacobi-2d.c:29:19: error: the format string \22\5Cn\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str54 = private unnamed_addr constant [5 x i8] c"\22\5Cn\22\00", align 1
@.str55 = private unnamed_addr constant [135 x i8] c"../jacobi-2d.c:25:25: error: the format string \22\5Cn\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str56 = private unnamed_addr constant [141 x i8] c"../jacobi-2d.c:23:23: error: the format string \22%%0.6lf \22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str57 = private unnamed_addr constant [10 x i8] c"\22%0.6lf \22\00", align 1
@.str58 = private unnamed_addr constant [23 x i8] c"kernel_jacobi_2d_imper\00", align 1
@.str59 = private unnamed_addr constant [19 x i8] c"A[i * n + (j - 1)]\00", align 1
@.str60 = private unnamed_addr constant [19 x i8] c"A[i * n + (j + 1)]\00", align 1
@.str61 = private unnamed_addr constant [19 x i8] c"A[(i + 1) * n + j]\00", align 1
@.str62 = private unnamed_addr constant [19 x i8] c"A[(i - 1) * n + j]\00", align 1
@.str63 = private unnamed_addr constant [13 x i8] c"B[i * n + j]\00", align 1
@init_array._RV_pmd_B_103147866636096 = private unnamed_addr constant { i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] } { i8* null, i8* null, %struct.__RV_stat_node* null, i8 0, [7 x i8] undef }, align 8
@.str64 = private unnamed_addr constant [11 x i8] c"init_array\00", align 1
@.str65 = private unnamed_addr constant [152 x i8] c"../jacobi-2d.c:67:21: error: the format string \22Allocation failed\5Cn\22 takes %d format specifiers but fprintf has only 0 data arguments. [spatial error]\0A\00", align 1
@.str66 = private unnamed_addr constant [22 x i8] c"\22Allocation failed\5Cn\22\00", align 1
@.str67 = private unnamed_addr constant [164 x i8] c"../jacobi-2d.c:55:21: error: the format string \22Usage: %%s dump_code tsteps n\5Cn\22 takes %d format specifiers but fprintf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str68 = private unnamed_addr constant [33 x i8] c"\22Usage: %s dump_code tsteps n\5Cn\22\00", align 1
@str = private unnamed_addr constant [24 x i8] c"The pmd does not exist.\00"
@str71 = private unnamed_addr constant [7 x i8] c"(null)\00"

; Function Attrs: nounwind uwtable
define void @__RV_print_error_count() #0 {
  tail call void @__RV_global_clear_code()
  %1 = load i64* @__RV_error_count, align 8, !tbaa !1
  %2 = icmp eq i64 %1, 1
  br i1 %2, label %3, label %6

; <label>:3                                       ; preds = %0
  %4 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %5 = tail call i64 @fwrite(i8* getelementptr inbounds ([20 x i8]* @.str, i64 0, i64 0), i64 19, i64 1, %struct._IO_FILE* %4) #11
  %.pr = load i64* @__RV_error_count, align 8, !tbaa !1
  br label %6

; <label>:6                                       ; preds = %3, %0
  %7 = phi i64 [ %.pr, %3 ], [ %1, %0 ]
  %8 = icmp ugt i64 %7, 1
  br i1 %8, label %9, label %12

; <label>:9                                       ; preds = %6
  %10 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %11 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %10, i8* getelementptr inbounds ([23 x i8]* @.str1, i64 0, i64 0), i64 %7) #11
  br label %12

; <label>:12                                      ; preds = %9, %6
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_global_clear_code() #0 {
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stdin to i8**)) #9
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stdout to i8**)) #9
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stderr to i8**)) #9
  %1 = load %struct.__RV_stat_node** @__RV_library_sa, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_stat_node* %1, null
  br i1 %2, label %__RV_stat_node_dec.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = getelementptr inbounds %struct.__RV_stat_node* %1, i64 0, i32 1
  %5 = load i64* %4, align 8, !tbaa !7
  switch i64 %5, label %8 [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %6
  ]

; <label>:6                                       ; preds = %3
  %7 = bitcast %struct.__RV_stat_node* %1 to i8*
  tail call void @free(i8* %7) #9
  br label %__RV_stat_node_dec.exit

; <label>:8                                       ; preds = %3
  %9 = add i64 %5, -1
  store i64 %9, i64* %4, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %0, %3, %6, %8
  %10 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_stat_node_dec.exit3, label %12

; <label>:12                                      ; preds = %__RV_stat_node_dec.exit
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %17 [
    i64 0, label %__RV_stat_node_dec.exit3
    i64 1, label %15
  ]

; <label>:15                                      ; preds = %12
  %16 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %16) #9
  br label %__RV_stat_node_dec.exit3

; <label>:17                                      ; preds = %12
  %18 = add i64 %14, -1
  store i64 %18, i64* %13, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit3

__RV_stat_node_dec.exit3:                         ; preds = %__RV_stat_node_dec.exit, %12, %15, %17
  %19 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %20 = icmp eq %struct.__RV_stat_node* %19, null
  br i1 %20, label %__RV_stat_node_dec.exit6, label %21

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit3
  %22 = getelementptr inbounds %struct.__RV_stat_node* %19, i64 0, i32 1
  %23 = load i64* %22, align 8, !tbaa !7
  switch i64 %23, label %26 [
    i64 0, label %__RV_stat_node_dec.exit6
    i64 1, label %24
  ]

; <label>:24                                      ; preds = %21
  %25 = bitcast %struct.__RV_stat_node* %19 to i8*
  tail call void @free(i8* %25) #9
  br label %__RV_stat_node_dec.exit6

; <label>:26                                      ; preds = %21
  %27 = add i64 %23, -1
  store i64 %27, i64* %22, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit6

__RV_stat_node_dec.exit6:                         ; preds = %__RV_stat_node_dec.exit3, %21, %24, %26
  %28 = load %struct.__RV_stat_node** @__RV_function_sa, align 8, !tbaa !5
  %29 = icmp eq %struct.__RV_stat_node* %28, null
  br i1 %29, label %__RV_stat_node_dec.exit9, label %30

; <label>:30                                      ; preds = %__RV_stat_node_dec.exit6
  %31 = getelementptr inbounds %struct.__RV_stat_node* %28, i64 0, i32 1
  %32 = load i64* %31, align 8, !tbaa !7
  switch i64 %32, label %35 [
    i64 0, label %__RV_stat_node_dec.exit9
    i64 1, label %33
  ]

; <label>:33                                      ; preds = %30
  %34 = bitcast %struct.__RV_stat_node* %28 to i8*
  tail call void @free(i8* %34) #9
  br label %__RV_stat_node_dec.exit9

; <label>:35                                      ; preds = %30
  %36 = add i64 %32, -1
  store i64 %36, i64* %31, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit9

__RV_stat_node_dec.exit9:                         ; preds = %__RV_stat_node_dec.exit6, %30, %33, %35
  ret void
}

; Function Attrs: nounwind
declare i32 @fprintf(%struct._IO_FILE* nocapture, i8* nocapture readonly, ...) #1

; Function Attrs: inlinehint nounwind uwtable
define noalias %struct.__RV_stat_node* @__RV_stat_node_create(i32 %stat, i64 %count) #2 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %8, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 %stat, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 %count, i64* %7, align 8, !tbaa !7
  br label %8

; <label>:8                                       ; preds = %0, %3
  %.0 = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  ret %struct.__RV_stat_node* %.0
}

; Function Attrs: nounwind
declare noalias i8* @malloc(i64) #1

; Function Attrs: inlinehint nounwind readonly uwtable
define i32 @__RV_stat_node_get_stat(%struct.__RV_stat_node* readonly %snda) #3 {
  %1 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 0
  %4 = load i32* %3, align 4, !tbaa !9
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i32 [ %4, %2 ], [ 0, %0 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i64 @__RV_stat_node_get_count(%struct.__RV_stat_node* readonly %snda) #3 {
  %1 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %4 = load i64* %3, align 8, !tbaa !7
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i64 [ %4, %2 ], [ 0, %0 ]
  ret i64 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_stat_node_dec(%struct.__RV_stat_node* %snda) #2 {
  %1 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %1, label %12, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %4 = load i64* %3, align 8, !tbaa !7
  switch i64 %4, label %10 [
    i64 0, label %12
    i64 1, label %5
  ]

; <label>:5                                       ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 0
  %7 = load i32* %6, align 4, !tbaa !9
  %8 = icmp eq i32 %7, 4
  %. = zext i1 %8 to i32
  %9 = bitcast %struct.__RV_stat_node* %snda to i8*
  tail call void @free(i8* %9) #9
  br label %12

; <label>:10                                      ; preds = %2
  %11 = add i64 %4, -1
  store i64 %11, i64* %3, align 8, !tbaa !7
  br label %12

; <label>:12                                      ; preds = %5, %10, %2, %0
  %.0 = phi i32 [ 0, %0 ], [ 0, %2 ], [ %., %5 ], [ 0, %10 ]
  ret i32 %.0
}

; Function Attrs: nounwind
declare void @free(i8* nocapture) #1

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_stat_node_inc(%struct.__RV_stat_node* %snda) #2 {
  %1 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %1, label %6, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %4 = load i64* %3, align 8, !tbaa !7
  %5 = add i64 %4, 1
  store i64 %5, i64* %3, align 8, !tbaa !7
  br label %6

; <label>:6                                       ; preds = %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_create(i8** readnone %ptra, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound) #2 {
  %1 = tail call noalias i8* @malloc(i64 32) #9
  %2 = bitcast i8* %1 to %struct.__RV_pmd*
  %3 = icmp eq i8* %1, null
  br i1 %3, label %__RV_pmd_create_null.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = icmp eq i8** %ptra, null
  %6 = getelementptr inbounds i8* %1, i64 24
  tail call void @llvm.memset.p0i8.i64(i8* %1, i8 0, i64 24, i32 8, i1 false) #9
  br i1 %5, label %7, label %8

; <label>:7                                       ; preds = %4
  store i8 2, i8* %6, align 1, !tbaa !10
  br label %__RV_pmd_create_null.exit

; <label>:8                                       ; preds = %4
  store i8 1, i8* %6, align 1, !tbaa !10
  br label %__RV_pmd_create_null.exit

__RV_pmd_create_null.exit:                        ; preds = %0, %7, %8
  %.0.i = phi %struct.__RV_pmd* [ null, %0 ], [ %2, %7 ], [ %2, %8 ]
  %9 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound)
  ret %struct.__RV_pmd* %.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define noalias %struct.__RV_pmd* @__RV_pmd_create_null(i8** readnone %ptra) #2 {
  %1 = tail call noalias i8* @malloc(i64 32) #9
  %2 = bitcast i8* %1 to %struct.__RV_pmd*
  %3 = icmp eq i8* %1, null
  br i1 %3, label %__RV_pmd_init_null.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = icmp eq i8** %ptra, null
  %6 = getelementptr inbounds i8* %1, i64 24
  tail call void @llvm.memset.p0i8.i64(i8* %1, i8 0, i64 24, i32 8, i1 false) #9
  br i1 %5, label %7, label %8

; <label>:7                                       ; preds = %4
  store i8 2, i8* %6, align 1, !tbaa !10
  br label %__RV_pmd_init_null.exit

; <label>:8                                       ; preds = %4
  store i8 1, i8* %6, align 1, !tbaa !10
  br label %__RV_pmd_init_null.exit

__RV_pmd_init_null.exit:                          ; preds = %8, %7, %0
  %.0 = phi %struct.__RV_pmd* [ null, %0 ], [ %2, %7 ], [ %2, %8 ]
  ret %struct.__RV_pmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %pmd, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %67, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_stat_node* %snda, null
  %4 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %5 = load %struct.__RV_stat_node** %4, align 8, !tbaa !12
  br i1 %3, label %32, label %6

; <label>:6                                       ; preds = %2
  %7 = icmp eq %struct.__RV_stat_node* %5, %snda
  br i1 %7, label %__RV_pmd_c_snda.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = icmp eq %struct.__RV_stat_node* %5, null
  br i1 %9, label %28, label %10

; <label>:10                                      ; preds = %8
  %11 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 1
  %12 = load i64* %11, align 8, !tbaa !7
  switch i64 %12, label %13 [
    i64 0, label %28
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:13                                      ; preds = %10
  %14 = add i64 %12, -1
  store i64 %14, i64* %11, align 8, !tbaa !7
  br label %28

__RV_stat_node_dec.exit.i.i:                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 0
  %16 = load i32* %15, align 4, !tbaa !9
  %17 = icmp eq i32 %16, 4
  %18 = bitcast %struct.__RV_stat_node* %5 to i8*
  tail call void @free(i8* %18) #9
  br i1 %17, label %19, label %28

; <label>:19                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %20 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %21 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %22 = load i8** %21, align 8, !tbaa !13
  %23 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %24 = load i8** %23, align 8, !tbaa !14
  %25 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %20, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %22, i8* %24) #11
  %26 = load i64* @__RV_error_count, align 8, !tbaa !1
  %27 = add i64 %26, 1
  store i64 %27, i64* @__RV_error_count, align 8, !tbaa !1
  br label %28

; <label>:28                                      ; preds = %8, %10, %13, %__RV_stat_node_dec.exit.i.i, %19
  store %struct.__RV_stat_node* %snda, %struct.__RV_stat_node** %4, align 8, !tbaa !12
  %29 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %30 = load i64* %29, align 8, !tbaa !7
  %31 = add i64 %30, 1
  store i64 %31, i64* %29, align 8, !tbaa !7
  br label %__RV_pmd_c_snda.exit

; <label>:32                                      ; preds = %2
  %33 = icmp eq %struct.__RV_stat_node* %5, null
  br i1 %33, label %__RV_pmd_dc_snda.exit, label %34

; <label>:34                                      ; preds = %32
  %35 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 1
  %36 = load i64* %35, align 8, !tbaa !7
  switch i64 %36, label %37 [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:37                                      ; preds = %34
  %38 = add i64 %36, -1
  store i64 %38, i64* %35, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 0
  %40 = load i32* %39, align 4, !tbaa !9
  %41 = icmp eq i32 %40, 4
  %42 = bitcast %struct.__RV_stat_node* %5 to i8*
  tail call void @free(i8* %42) #9
  br i1 %41, label %43, label %__RV_pmd_dc_snda.exit

; <label>:43                                      ; preds = %__RV_stat_node_dec.exit.i
  %44 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %45 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !13
  %47 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %48 = load i8** %47, align 8, !tbaa !14
  %49 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %44, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %46, i8* %48) #11
  %50 = load i64* @__RV_error_count, align 8, !tbaa !1
  %51 = add i64 %50, 1
  store i64 %51, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %32, %34, %37, %__RV_stat_node_dec.exit.i, %43
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %4, align 8, !tbaa !12
  %52 = icmp eq i32 %stat, 0
  br i1 %52, label %__RV_pmd_c_snda.exit, label %53

; <label>:53                                      ; preds = %__RV_pmd_dc_snda.exit
  %54 = tail call noalias i8* @malloc(i64 16) #9
  %55 = icmp eq i8* %54, null
  br i1 %55, label %__RV_stat_node_create.exit, label %56

; <label>:56                                      ; preds = %53
  %57 = bitcast i8* %54 to %struct.__RV_stat_node*
  %58 = bitcast i8* %54 to i32*
  store i32 %stat, i32* %58, align 4, !tbaa !9
  %59 = getelementptr inbounds i8* %54, i64 8
  %60 = bitcast i8* %59 to i64*
  store i64 1, i64* %60, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %53, %56
  %.0.i = phi %struct.__RV_stat_node* [ %57, %56 ], [ null, %53 ]
  store %struct.__RV_stat_node* %.0.i, %struct.__RV_stat_node** %4, align 8, !tbaa !12
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %28, %6, %__RV_pmd_dc_snda.exit, %__RV_stat_node_create.exit
  %61 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  store i8* %base, i8** %61, align 8, !tbaa !13
  %62 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  store i8* %bound, i8** %62, align 8, !tbaa !14
  %63 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %64 = load i8* %63, align 1, !tbaa !10
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %66, label %67

; <label>:66                                      ; preds = %__RV_pmd_c_snda.exit
  store i8 1, i8* %63, align 1, !tbaa !10
  br label %67

; <label>:67                                      ; preds = %__RV_pmd_c_snda.exit, %66, %0
  ret %struct.__RV_pmd* %pmd
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_init_null(%struct.__RV_pmd* %pmd, i8** readnone %ptra) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %8, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq i8** %ptra, null
  %4 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %5 = bitcast %struct.__RV_pmd* %pmd to i8*
  call void @llvm.memset.p0i8.i64(i8* %5, i8 0, i64 24, i32 8, i1 false)
  br i1 %3, label %6, label %7

; <label>:6                                       ; preds = %2
  store i8 2, i8* %4, align 1, !tbaa !10
  br label %8

; <label>:7                                       ; preds = %2
  store i8 1, i8* %4, align 1, !tbaa !10
  br label %8

; <label>:8                                       ; preds = %0, %7, %6
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_free(%struct.__RV_pmd* %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %25, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_pmd_dc_snda.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  switch i64 %8, label %9 [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:9                                       ; preds = %6
  %10 = add i64 %8, -1
  store i64 %10, i64* %7, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %12 = load i32* %11, align 4, !tbaa !9
  %13 = icmp eq i32 %12, 4
  %14 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %14) #9
  br i1 %13, label %15, label %__RV_pmd_dc_snda.exit

; <label>:15                                      ; preds = %__RV_stat_node_dec.exit.i
  %16 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %17 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %18 = load i8** %17, align 8, !tbaa !13
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %20 = load i8** %19, align 8, !tbaa !14
  %21 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %16, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %18, i8* %20) #11
  %22 = load i64* @__RV_error_count, align 8, !tbaa !1
  %23 = add i64 %22, 1
  store i64 %23, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %2, %6, %9, %__RV_stat_node_dec.exit.i, %15
  %24 = bitcast %struct.__RV_pmd* %pmd to i8*
  tail call void @free(i8* %24) #9
  br label %25

; <label>:25                                      ; preds = %0, %__RV_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_dc_snda(%struct.__RV_pmd* %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %24, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_stat_node_dec.exit.thread, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  switch i64 %8, label %9 [
    i64 0, label %__RV_stat_node_dec.exit.thread
    i64 1, label %__RV_stat_node_dec.exit
  ]

; <label>:9                                       ; preds = %6
  %10 = add i64 %8, -1
  store i64 %10, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit.thread

__RV_stat_node_dec.exit:                          ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %12 = load i32* %11, align 4, !tbaa !9
  %13 = icmp eq i32 %12, 4
  %14 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %14) #9
  br i1 %13, label %15, label %__RV_stat_node_dec.exit.thread

; <label>:15                                      ; preds = %__RV_stat_node_dec.exit
  %16 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %17 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %18 = load i8** %17, align 8, !tbaa !13
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %20 = load i8** %19, align 8, !tbaa !14
  %21 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %16, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %18, i8* %20) #11
  %22 = load i64* @__RV_error_count, align 8, !tbaa !1
  %23 = add i64 %22, 1
  store i64 %23, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_stat_node_dec.exit.thread

__RV_stat_node_dec.exit.thread:                   ; preds = %9, %6, %2, %15, %__RV_stat_node_dec.exit
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %3, align 8, !tbaa !12
  br label %24

; <label>:24                                      ; preds = %0, %__RV_stat_node_dec.exit.thread
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_free_null_ptr(%struct.__RV_pmd* %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %29, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %4 = load i8* %3, align 1, !tbaa !10
  %5 = icmp eq i8 %4, 2
  br i1 %5, label %6, label %29

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %8 = load %struct.__RV_stat_node** %7, align 8, !tbaa !12
  %9 = icmp eq %struct.__RV_stat_node* %8, null
  br i1 %9, label %__RV_pmd_free.exit, label %10

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %8, i64 0, i32 1
  %12 = load i64* %11, align 8, !tbaa !7
  switch i64 %12, label %13 [
    i64 0, label %__RV_pmd_free.exit
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:13                                      ; preds = %10
  %14 = add i64 %12, -1
  store i64 %14, i64* %11, align 8, !tbaa !7
  br label %__RV_pmd_free.exit

__RV_stat_node_dec.exit.i.i:                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %8, i64 0, i32 0
  %16 = load i32* %15, align 4, !tbaa !9
  %17 = icmp eq i32 %16, 4
  %18 = bitcast %struct.__RV_stat_node* %8 to i8*
  tail call void @free(i8* %18) #9
  br i1 %17, label %19, label %__RV_pmd_free.exit

; <label>:19                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %20 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %21 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %22 = load i8** %21, align 8, !tbaa !13
  %23 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %24 = load i8** %23, align 8, !tbaa !14
  %25 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %20, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %22, i8* %24) #11
  %26 = load i64* @__RV_error_count, align 8, !tbaa !1
  %27 = add i64 %26, 1
  store i64 %27, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit

__RV_pmd_free.exit:                               ; preds = %6, %10, %13, %__RV_stat_node_dec.exit.i.i, %19
  %28 = bitcast %struct.__RV_pmd* %pmd to i8*
  tail call void @free(i8* %28) #9
  br label %29

; <label>:29                                      ; preds = %0, %__RV_pmd_free.exit, %2
  ret void
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i32 @__RV_pmd_is_null(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %15, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %6, label %14

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !13
  %9 = icmp eq i8* %8, null
  br i1 %9, label %10, label %14

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %12 = load i8** %11, align 8, !tbaa !14
  %13 = icmp eq i8* %12, null
  br i1 %13, label %15, label %14

; <label>:14                                      ; preds = %10, %6, %2
  br label %15

; <label>:15                                      ; preds = %10, %0, %14
  %.0 = phi i32 [ 0, %14 ], [ 1, %0 ], [ 1, %10 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i8* @__RV_pmd_get_base(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %4 = load i8** %3, align 8, !tbaa !13
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i8* [ %4, %2 ], [ null, %0 ]
  ret i8* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i8* @__RV_pmd_get_bound(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %4 = load i8** %3, align 8, !tbaa !14
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i8* [ %4, %2 ], [ null, %0 ]
  ret i8* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define %struct.__RV_stat_node* @__RV_pmd_get_snda(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi %struct.__RV_stat_node* [ %4, %2 ], [ null, %0 ]
  ret %struct.__RV_stat_node* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i32 @__RV_pmd_get_stat(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_stat_node_get_stat.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_stat_node_get_stat.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %8 = load i32* %7, align 4, !tbaa !9
  br label %__RV_stat_node_get_stat.exit

__RV_stat_node_get_stat.exit:                     ; preds = %6, %2, %0
  %.0 = phi i32 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i64 @__RV_pmd_get_count(%struct.__RV_pmd* readonly %pmd) #3 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_stat_node_get_count.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_stat_node_get_count.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_get_count.exit

__RV_stat_node_get_count.exit:                    ; preds = %6, %2, %0
  %.0 = phi i64 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  ret i64 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_print(%struct.__RV_pmd* readonly %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %2, label %3

; <label>:2                                       ; preds = %0
  %puts = tail call i32 @puts(i8* getelementptr inbounds ([24 x i8]* @str, i64 0, i64 0)) #9
  br label %19

; <label>:3                                       ; preds = %0
  %4 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %5 = load i8** %4, align 8, !tbaa !13
  %6 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %7 = load i8** %6, align 8, !tbaa !14
  %8 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([31 x i8]* @.str3, i64 0, i64 0), i8* %5, i8* %7) #9
  %9 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %12, label %13

; <label>:12                                      ; preds = %3
  %puts1 = tail call i32 @puts(i8* getelementptr inbounds ([7 x i8]* @str71, i64 0, i64 0)) #9
  br label %19

; <label>:13                                      ; preds = %3
  %14 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %15 = load i32* %14, align 4, !tbaa !9
  %16 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %17 = load i64* %16, align 8, !tbaa !7
  %18 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str5, i64 0, i64 0), i32 %15, i64 %17) #9
  br label %19

; <label>:19                                      ; preds = %12, %13, %2
  ret void
}

; Function Attrs: nounwind
declare i32 @printf(i8* nocapture readonly, ...) #1

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_set_base(%struct.__RV_pmd* %pmd, i8* %base) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %4, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  store i8* %base, i8** %3, align 8, !tbaa !13
  br label %4

; <label>:4                                       ; preds = %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_set_bound(%struct.__RV_pmd* %pmd, i8* %bound) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %4, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  store i8* %bound, i8** %3, align 8, !tbaa !14
  br label %4

; <label>:4                                       ; preds = %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_c_snda(%struct.__RV_pmd* %pmd, %struct.__RV_stat_node* %snda) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_stat_node_inc.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, %snda
  br i1 %5, label %__RV_stat_node_inc.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %7, label %__RV_pmd_dc_snda.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_pmd_dc_snda.exit

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !13
  %21 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %22 = load i8** %21, align 8, !tbaa !14
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %6, %8, %11, %__RV_stat_node_dec.exit.i, %17
  store %struct.__RV_stat_node* %snda, %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %26 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %26, label %__RV_stat_node_inc.exit, label %27

; <label>:27                                      ; preds = %__RV_pmd_dc_snda.exit
  %28 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %29 = load i64* %28, align 8, !tbaa !7
  %30 = add i64 %29, 1
  store i64 %30, i64* %28, align 8, !tbaa !7
  br label %__RV_stat_node_inc.exit

__RV_stat_node_inc.exit:                          ; preds = %27, %__RV_pmd_dc_snda.exit, %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_set_stat(%struct.__RV_pmd* readonly %pmd, i32 %stat) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %8, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %8, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  store i32 %stat, i32* %7, align 4, !tbaa !9
  br label %8

; <label>:8                                       ; preds = %0, %2, %6
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_pmd_set_ret(%struct.__RV_pmd* %pmd, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound, i8* readnone %ret) #2 {
  %1 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %pmd, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound)
  ret i8* %ret
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_set_null(%struct.__RV_pmd* %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %29, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_pmd_dc_snda.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  switch i64 %8, label %9 [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:9                                       ; preds = %6
  %10 = add i64 %8, -1
  store i64 %10, i64* %7, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %12 = load i32* %11, align 4, !tbaa !9
  %13 = icmp eq i32 %12, 4
  %14 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %14) #9
  br i1 %13, label %15, label %__RV_pmd_dc_snda.exit

; <label>:15                                      ; preds = %__RV_stat_node_dec.exit.i
  %16 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %17 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %18 = load i8** %17, align 8, !tbaa !13
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %20 = load i8** %19, align 8, !tbaa !14
  %21 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %16, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %18, i8* %20) #11
  %22 = load i64* @__RV_error_count, align 8, !tbaa !1
  %23 = add i64 %22, 1
  store i64 %23, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %2, %6, %9, %__RV_stat_node_dec.exit.i, %15
  %24 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %25 = bitcast %struct.__RV_pmd* %pmd to i8*
  call void @llvm.memset.p0i8.i64(i8* %25, i8 0, i64 24, i32 8, i1 false)
  %26 = load i8* %24, align 1, !tbaa !10
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %28, label %29

; <label>:28                                      ; preds = %__RV_pmd_dc_snda.exit
  store i8 1, i8* %24, align 1, !tbaa !10
  br label %29

; <label>:29                                      ; preds = %0, %28, %__RV_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %pmd, %struct.__RV_pmd* readonly %pmd2) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_pmd_set_null.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_pmd* %pmd2, null
  br i1 %3, label %4, label %31

; <label>:4                                       ; preds = %2
  %5 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %__RV_pmd_dc_snda.exit.i, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_pmd_dc_snda.exit.i

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !13
  %21 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %22 = load i8** %21, align 8, !tbaa !14
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %17, %__RV_stat_node_dec.exit.i.i, %11, %8, %4
  %26 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %27 = bitcast %struct.__RV_pmd* %pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %27, i8 0, i64 24, i32 8, i1 false) #9
  %28 = load i8* %26, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 0
  br i1 %29, label %30, label %__RV_pmd_set_null.exit

; <label>:30                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %26, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:31                                      ; preds = %2
  %32 = getelementptr inbounds %struct.__RV_pmd* %pmd2, i64 0, i32 2
  %33 = load %struct.__RV_stat_node** %32, align 8, !tbaa !12
  %34 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %35 = load %struct.__RV_stat_node** %34, align 8, !tbaa !12
  %36 = icmp eq %struct.__RV_stat_node* %35, %33
  br i1 %36, label %__RV_pmd_c_snda.exit, label %37

; <label>:37                                      ; preds = %31
  %38 = icmp eq %struct.__RV_stat_node* %35, null
  br i1 %38, label %__RV_pmd_dc_snda.exit.i2, label %39

; <label>:39                                      ; preds = %37
  %40 = getelementptr inbounds %struct.__RV_stat_node* %35, i64 0, i32 1
  %41 = load i64* %40, align 8, !tbaa !7
  switch i64 %41, label %42 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:42                                      ; preds = %39
  %43 = add i64 %41, -1
  store i64 %43, i64* %40, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %39
  %44 = getelementptr inbounds %struct.__RV_stat_node* %35, i64 0, i32 0
  %45 = load i32* %44, align 4, !tbaa !9
  %46 = icmp eq i32 %45, 4
  %47 = bitcast %struct.__RV_stat_node* %35 to i8*
  tail call void @free(i8* %47) #9
  br i1 %46, label %48, label %__RV_pmd_dc_snda.exit.i2

; <label>:48                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %49 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %50 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %51 = load i8** %50, align 8, !tbaa !13
  %52 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %53 = load i8** %52, align 8, !tbaa !14
  %54 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %49, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %51, i8* %53) #11
  %55 = load i64* @__RV_error_count, align 8, !tbaa !1
  %56 = add i64 %55, 1
  store i64 %56, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %48, %__RV_stat_node_dec.exit.i.i1, %42, %39, %37
  store %struct.__RV_stat_node* %33, %struct.__RV_stat_node** %34, align 8, !tbaa !12
  %57 = icmp eq %struct.__RV_stat_node* %33, null
  br i1 %57, label %__RV_pmd_c_snda.exit, label %58

; <label>:58                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %59 = getelementptr inbounds %struct.__RV_stat_node* %33, i64 0, i32 1
  %60 = load i64* %59, align 8, !tbaa !7
  %61 = add i64 %60, 1
  store i64 %61, i64* %59, align 8, !tbaa !7
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %31, %__RV_pmd_dc_snda.exit.i2, %58
  %62 = bitcast %struct.__RV_pmd* %pmd2 to <2 x i8*>*
  %63 = load <2 x i8*>* %62, align 8, !tbaa !5
  %64 = bitcast %struct.__RV_pmd* %pmd to <2 x i8*>*
  store <2 x i8*> %63, <2 x i8*>* %64, align 8, !tbaa !5
  %65 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %66 = load i8* %65, align 1, !tbaa !10
  %67 = icmp eq i8 %66, 0
  br i1 %67, label %68, label %__RV_pmd_set_null.exit

; <label>:68                                      ; preds = %__RV_pmd_c_snda.exit
  store i8 1, i8* %65, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %30, %__RV_pmd_dc_snda.exit.i, %68, %__RV_pmd_c_snda.exit, %0
  ret %struct.__RV_pmd* %pmd
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_pmd_cp_pmd_ret(%struct.__RV_pmd* %pmd, %struct.__RV_pmd* readonly %pmd2, i8* readnone %ret) #2 {
  %1 = tail call %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %pmd, %struct.__RV_pmd* %pmd2)
  ret i8* %ret
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %pmd, %struct.__RV_fmd_pmd* readonly %fpmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_pmd_set_null.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %3, label %4, label %31

; <label>:4                                       ; preds = %2
  %5 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %__RV_pmd_dc_snda.exit.i, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_pmd_dc_snda.exit.i

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !13
  %21 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %22 = load i8** %21, align 8, !tbaa !14
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %17, %__RV_stat_node_dec.exit.i.i, %11, %8, %4
  %26 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %27 = bitcast %struct.__RV_pmd* %pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %27, i8 0, i64 24, i32 8, i1 false) #9
  %28 = load i8* %26, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 0
  br i1 %29, label %30, label %__RV_pmd_set_null.exit

; <label>:30                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %26, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:31                                      ; preds = %2
  %32 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %33 = load %struct.__RV_stat_node** %32, align 8, !tbaa !15
  %34 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %35 = load %struct.__RV_stat_node** %34, align 8, !tbaa !12
  %36 = icmp eq %struct.__RV_stat_node* %35, %33
  br i1 %36, label %__RV_pmd_c_snda.exit, label %37

; <label>:37                                      ; preds = %31
  %38 = icmp eq %struct.__RV_stat_node* %35, null
  br i1 %38, label %__RV_pmd_dc_snda.exit.i2, label %39

; <label>:39                                      ; preds = %37
  %40 = getelementptr inbounds %struct.__RV_stat_node* %35, i64 0, i32 1
  %41 = load i64* %40, align 8, !tbaa !7
  switch i64 %41, label %42 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:42                                      ; preds = %39
  %43 = add i64 %41, -1
  store i64 %43, i64* %40, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %39
  %44 = getelementptr inbounds %struct.__RV_stat_node* %35, i64 0, i32 0
  %45 = load i32* %44, align 4, !tbaa !9
  %46 = icmp eq i32 %45, 4
  %47 = bitcast %struct.__RV_stat_node* %35 to i8*
  tail call void @free(i8* %47) #9
  br i1 %46, label %48, label %__RV_pmd_dc_snda.exit.i2

; <label>:48                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %49 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %50 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %51 = load i8** %50, align 8, !tbaa !13
  %52 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %53 = load i8** %52, align 8, !tbaa !14
  %54 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %49, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %51, i8* %53) #11
  %55 = load i64* @__RV_error_count, align 8, !tbaa !1
  %56 = add i64 %55, 1
  store i64 %56, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %48, %__RV_stat_node_dec.exit.i.i1, %42, %39, %37
  store %struct.__RV_stat_node* %33, %struct.__RV_stat_node** %34, align 8, !tbaa !12
  %57 = icmp eq %struct.__RV_stat_node* %33, null
  br i1 %57, label %__RV_pmd_c_snda.exit, label %58

; <label>:58                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %59 = getelementptr inbounds %struct.__RV_stat_node* %33, i64 0, i32 1
  %60 = load i64* %59, align 8, !tbaa !7
  %61 = add i64 %60, 1
  store i64 %61, i64* %59, align 8, !tbaa !7
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %31, %__RV_pmd_dc_snda.exit.i2, %58
  %62 = bitcast %struct.__RV_fmd_pmd* %fpmd to <2 x i8*>*
  %63 = load <2 x i8*>* %62, align 8, !tbaa !5
  %64 = bitcast %struct.__RV_pmd* %pmd to <2 x i8*>*
  store <2 x i8*> %63, <2 x i8*>* %64, align 8, !tbaa !5
  %65 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %66 = load i8* %65, align 1, !tbaa !10
  %67 = icmp eq i8 %66, 0
  br i1 %67, label %68, label %__RV_pmd_set_null.exit

; <label>:68                                      ; preds = %__RV_pmd_c_snda.exit
  store i8 1, i8* %65, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %30, %__RV_pmd_dc_snda.exit.i, %68, %__RV_pmd_c_snda.exit, %0
  ret %struct.__RV_pmd* %pmd
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i32 @__RV_fmd_pmd_is_null(%struct.__RV_fmd_pmd* readonly %fpmd) #3 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %15, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %6, label %14

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !17
  %9 = icmp eq i8* %8, null
  br i1 %9, label %10, label %14

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %12 = load i8** %11, align 8, !tbaa !18
  %13 = icmp eq i8* %12, null
  br i1 %13, label %15, label %14

; <label>:14                                      ; preds = %10, %6, %2
  br label %15

; <label>:15                                      ; preds = %10, %0, %14
  %.0 = phi i32 [ 0, %14 ], [ 1, %0 ], [ 1, %10 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i8* @__RV_fmd_pmd_get_base(%struct.__RV_fmd_pmd* readonly %fpmd) #3 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %4 = load i8** %3, align 8, !tbaa !17
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i8* [ %4, %2 ], [ null, %0 ]
  ret i8* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i8* @__RV_fmd_pmd_get_bound(%struct.__RV_fmd_pmd* readonly %fpmd) #3 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %4 = load i8** %3, align 8, !tbaa !18
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi i8* [ %4, %2 ], [ null, %0 ]
  ret i8* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define %struct.__RV_stat_node* @__RV_fmd_pmd_get_snda(%struct.__RV_fmd_pmd* readonly %fpmd) #3 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %5, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  br label %5

; <label>:5                                       ; preds = %0, %2
  %.0 = phi %struct.__RV_stat_node* [ %4, %2 ], [ null, %0 ]
  ret %struct.__RV_stat_node* %.0
}

; Function Attrs: inlinehint nounwind readonly uwtable
define i32 @__RV_fmd_pmd_get_stat(%struct.__RV_fmd_pmd* readonly %fpmd) #3 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %__RV_stat_node_get_stat.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_stat_node_get_stat.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %8 = load i32* %7, align 4, !tbaa !9
  br label %__RV_stat_node_get_stat.exit

__RV_stat_node_get_stat.exit:                     ; preds = %6, %2, %0
  %.0 = phi i32 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_pmd_dc_snda(%struct.__RV_fmd_pmd* %fpmd) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %24, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_stat_node_dec.exit.thread, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  switch i64 %8, label %9 [
    i64 0, label %__RV_stat_node_dec.exit.thread
    i64 1, label %__RV_stat_node_dec.exit
  ]

; <label>:9                                       ; preds = %6
  %10 = add i64 %8, -1
  store i64 %10, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit.thread

__RV_stat_node_dec.exit:                          ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %12 = load i32* %11, align 4, !tbaa !9
  %13 = icmp eq i32 %12, 4
  %14 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %14) #9
  br i1 %13, label %15, label %__RV_stat_node_dec.exit.thread

; <label>:15                                      ; preds = %__RV_stat_node_dec.exit
  %16 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %17 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %18 = load i8** %17, align 8, !tbaa !17
  %19 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %20 = load i8** %19, align 8, !tbaa !18
  %21 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %16, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %18, i8* %20) #11
  %22 = load i64* @__RV_error_count, align 8, !tbaa !1
  %23 = add i64 %22, 1
  store i64 %23, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_stat_node_dec.exit.thread

__RV_stat_node_dec.exit.thread:                   ; preds = %9, %6, %2, %15, %__RV_stat_node_dec.exit
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %3, align 8, !tbaa !15
  br label %24

; <label>:24                                      ; preds = %0, %__RV_stat_node_dec.exit.thread
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_pmd_c_snda(%struct.__RV_fmd_pmd* %fpmd, %struct.__RV_stat_node* %snda) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %__RV_stat_node_inc.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %5 = icmp eq %struct.__RV_stat_node* %4, %snda
  br i1 %5, label %__RV_stat_node_inc.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %7, label %__RV_fmd_pmd_dc_snda.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_fmd_pmd_dc_snda.exit

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !17
  %21 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %22 = load i8** %21, align 8, !tbaa !18
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %6, %8, %11, %__RV_stat_node_dec.exit.i, %17
  store %struct.__RV_stat_node* %snda, %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %26 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %26, label %__RV_stat_node_inc.exit, label %27

; <label>:27                                      ; preds = %__RV_fmd_pmd_dc_snda.exit
  %28 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %29 = load i64* %28, align 8, !tbaa !7
  %30 = add i64 %29, 1
  store i64 %30, i64* %28, align 8, !tbaa !7
  br label %__RV_stat_node_inc.exit

__RV_stat_node_inc.exit:                          ; preds = %27, %__RV_fmd_pmd_dc_snda.exit, %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_pmd_set(%struct.__RV_fmd_pmd* %fpmd, %struct.__RV_stat_node* %snda, i32 %stat, i8* %base, i8* %bound) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %63, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_stat_node* %snda, null
  %4 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %5 = load %struct.__RV_stat_node** %4, align 8, !tbaa !15
  br i1 %3, label %32, label %6

; <label>:6                                       ; preds = %2
  %7 = icmp eq %struct.__RV_stat_node* %5, %snda
  br i1 %7, label %__RV_fmd_pmd_c_snda.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = icmp eq %struct.__RV_stat_node* %5, null
  br i1 %9, label %28, label %10

; <label>:10                                      ; preds = %8
  %11 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 1
  %12 = load i64* %11, align 8, !tbaa !7
  switch i64 %12, label %13 [
    i64 0, label %28
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:13                                      ; preds = %10
  %14 = add i64 %12, -1
  store i64 %14, i64* %11, align 8, !tbaa !7
  br label %28

__RV_stat_node_dec.exit.i.i:                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 0
  %16 = load i32* %15, align 4, !tbaa !9
  %17 = icmp eq i32 %16, 4
  %18 = bitcast %struct.__RV_stat_node* %5 to i8*
  tail call void @free(i8* %18) #9
  br i1 %17, label %19, label %28

; <label>:19                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %20 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %21 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %22 = load i8** %21, align 8, !tbaa !17
  %23 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %24 = load i8** %23, align 8, !tbaa !18
  %25 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %20, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %22, i8* %24) #11
  %26 = load i64* @__RV_error_count, align 8, !tbaa !1
  %27 = add i64 %26, 1
  store i64 %27, i64* @__RV_error_count, align 8, !tbaa !1
  br label %28

; <label>:28                                      ; preds = %8, %10, %13, %__RV_stat_node_dec.exit.i.i, %19
  store %struct.__RV_stat_node* %snda, %struct.__RV_stat_node** %4, align 8, !tbaa !15
  %29 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %30 = load i64* %29, align 8, !tbaa !7
  %31 = add i64 %30, 1
  store i64 %31, i64* %29, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit

; <label>:32                                      ; preds = %2
  %33 = icmp eq %struct.__RV_stat_node* %5, null
  br i1 %33, label %__RV_fmd_pmd_dc_snda.exit, label %34

; <label>:34                                      ; preds = %32
  %35 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 1
  %36 = load i64* %35, align 8, !tbaa !7
  switch i64 %36, label %37 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:37                                      ; preds = %34
  %38 = add i64 %36, -1
  store i64 %38, i64* %35, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 0
  %40 = load i32* %39, align 4, !tbaa !9
  %41 = icmp eq i32 %40, 4
  %42 = bitcast %struct.__RV_stat_node* %5 to i8*
  tail call void @free(i8* %42) #9
  br i1 %41, label %43, label %__RV_fmd_pmd_dc_snda.exit

; <label>:43                                      ; preds = %__RV_stat_node_dec.exit.i
  %44 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %45 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !17
  %47 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %48 = load i8** %47, align 8, !tbaa !18
  %49 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %44, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %46, i8* %48) #11
  %50 = load i64* @__RV_error_count, align 8, !tbaa !1
  %51 = add i64 %50, 1
  store i64 %51, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %32, %34, %37, %__RV_stat_node_dec.exit.i, %43
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %4, align 8, !tbaa !15
  %52 = icmp eq i32 %stat, 0
  br i1 %52, label %__RV_fmd_pmd_c_snda.exit, label %53

; <label>:53                                      ; preds = %__RV_fmd_pmd_dc_snda.exit
  %54 = tail call noalias i8* @malloc(i64 16) #9
  %55 = icmp eq i8* %54, null
  br i1 %55, label %__RV_stat_node_create.exit, label %56

; <label>:56                                      ; preds = %53
  %57 = bitcast i8* %54 to %struct.__RV_stat_node*
  %58 = bitcast i8* %54 to i32*
  store i32 %stat, i32* %58, align 4, !tbaa !9
  %59 = getelementptr inbounds i8* %54, i64 8
  %60 = bitcast i8* %59 to i64*
  store i64 1, i64* %60, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %53, %56
  %.0.i = phi %struct.__RV_stat_node* [ %57, %56 ], [ null, %53 ]
  store %struct.__RV_stat_node* %.0.i, %struct.__RV_stat_node** %4, align 8, !tbaa !15
  br label %__RV_fmd_pmd_c_snda.exit

__RV_fmd_pmd_c_snda.exit:                         ; preds = %28, %6, %__RV_fmd_pmd_dc_snda.exit, %__RV_stat_node_create.exit
  %61 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  store i8* %base, i8** %61, align 8, !tbaa !17
  %62 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  store i8* %bound, i8** %62, align 8, !tbaa !18
  br label %63

; <label>:63                                      ; preds = %0, %__RV_fmd_pmd_c_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_pmd_set_null(%struct.__RV_fmd_pmd* %fpmd) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %25, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !15
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_fmd_pmd_dc_snda.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !7
  switch i64 %8, label %9 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:9                                       ; preds = %6
  %10 = add i64 %8, -1
  store i64 %10, i64* %7, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %12 = load i32* %11, align 4, !tbaa !9
  %13 = icmp eq i32 %12, 4
  %14 = bitcast %struct.__RV_stat_node* %4 to i8*
  tail call void @free(i8* %14) #9
  br i1 %13, label %15, label %__RV_fmd_pmd_dc_snda.exit

; <label>:15                                      ; preds = %__RV_stat_node_dec.exit.i
  %16 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %17 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %18 = load i8** %17, align 8, !tbaa !17
  %19 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %20 = load i8** %19, align 8, !tbaa !18
  %21 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %16, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %18, i8* %20) #11
  %22 = load i64* @__RV_error_count, align 8, !tbaa !1
  %23 = add i64 %22, 1
  store i64 %23, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %2, %6, %9, %__RV_stat_node_dec.exit.i, %15
  %24 = bitcast %struct.__RV_fmd_pmd* %fpmd to i8*
  call void @llvm.memset.p0i8.i64(i8* %24, i8 0, i64 24, i32 8, i1 false)
  br label %25

; <label>:25                                      ; preds = %0, %__RV_fmd_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_pmd_cp_pmd(%struct.__RV_fmd_pmd* %fpmd, %struct.__RV_pmd* readonly %pmd) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %61, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %3, label %4, label %27

; <label>:4                                       ; preds = %2
  %5 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !15
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %__RV_fmd_pmd_set_null.exit, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_fmd_pmd_set_null.exit
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_fmd_pmd_set_null.exit

__RV_stat_node_dec.exit.i.i:                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_fmd_pmd_set_null.exit

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !17
  %21 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %22 = load i8** %21, align 8, !tbaa !18
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %4, %8, %11, %__RV_stat_node_dec.exit.i.i, %17
  %26 = bitcast %struct.__RV_fmd_pmd* %fpmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %26, i8 0, i64 24, i32 8, i1 false) #9
  br label %61

; <label>:27                                      ; preds = %2
  %28 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %29 = load %struct.__RV_stat_node** %28, align 8, !tbaa !12
  %30 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %31 = load %struct.__RV_stat_node** %30, align 8, !tbaa !15
  %32 = icmp eq %struct.__RV_stat_node* %31, %29
  br i1 %32, label %__RV_fmd_pmd_c_snda.exit, label %33

; <label>:33                                      ; preds = %27
  %34 = icmp eq %struct.__RV_stat_node* %31, null
  br i1 %34, label %__RV_fmd_pmd_dc_snda.exit.i2, label %35

; <label>:35                                      ; preds = %33
  %36 = getelementptr inbounds %struct.__RV_stat_node* %31, i64 0, i32 1
  %37 = load i64* %36, align 8, !tbaa !7
  switch i64 %37, label %38 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:38                                      ; preds = %35
  %39 = add i64 %37, -1
  store i64 %39, i64* %36, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %35
  %40 = getelementptr inbounds %struct.__RV_stat_node* %31, i64 0, i32 0
  %41 = load i32* %40, align 4, !tbaa !9
  %42 = icmp eq i32 %41, 4
  %43 = bitcast %struct.__RV_stat_node* %31 to i8*
  tail call void @free(i8* %43) #9
  br i1 %42, label %44, label %__RV_fmd_pmd_dc_snda.exit.i2

; <label>:44                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %45 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %46 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %47 = load i8** %46, align 8, !tbaa !17
  %48 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %49 = load i8** %48, align 8, !tbaa !18
  %50 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %45, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %47, i8* %49) #11
  %51 = load i64* @__RV_error_count, align 8, !tbaa !1
  %52 = add i64 %51, 1
  store i64 %52, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2

__RV_fmd_pmd_dc_snda.exit.i2:                     ; preds = %44, %__RV_stat_node_dec.exit.i.i1, %38, %35, %33
  store %struct.__RV_stat_node* %29, %struct.__RV_stat_node** %30, align 8, !tbaa !15
  %53 = icmp eq %struct.__RV_stat_node* %29, null
  br i1 %53, label %__RV_fmd_pmd_c_snda.exit, label %54

; <label>:54                                      ; preds = %__RV_fmd_pmd_dc_snda.exit.i2
  %55 = getelementptr inbounds %struct.__RV_stat_node* %29, i64 0, i32 1
  %56 = load i64* %55, align 8, !tbaa !7
  %57 = add i64 %56, 1
  store i64 %57, i64* %55, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit

__RV_fmd_pmd_c_snda.exit:                         ; preds = %27, %__RV_fmd_pmd_dc_snda.exit.i2, %54
  %58 = bitcast %struct.__RV_pmd* %pmd to <2 x i8*>*
  %59 = load <2 x i8*>* %58, align 8, !tbaa !5
  %60 = bitcast %struct.__RV_fmd_pmd* %fpmd to <2 x i8*>*
  store <2 x i8*> %59, <2 x i8*>* %60, align 8, !tbaa !5
  br label %61

; <label>:61                                      ; preds = %0, %__RV_fmd_pmd_c_snda.exit, %__RV_fmd_pmd_set_null.exit
  ret void
}

; Function Attrs: nounwind uwtable
define noalias %struct.__RV_fmd* @__RV_fmd_create(void ()* %func, i8 zeroext %capacity) #0 {
  %1 = tail call noalias i8* @malloc(i64 32) #9
  %2 = bitcast i8* %1 to %struct.__RV_fmd*
  %3 = icmp eq i8* %1, null
  br i1 %3, label %20, label %4

; <label>:4                                       ; preds = %0
  %5 = zext i8 %capacity to i64
  %6 = mul i64 %5, 24
  %7 = tail call noalias i8* @malloc(i64 %6) #9
  %8 = bitcast i8* %7 to %struct.__RV_fmd_pmd*
  %9 = bitcast i8* %1 to %struct.__RV_fmd_pmd**
  store %struct.__RV_fmd_pmd* %8, %struct.__RV_fmd_pmd** %9, align 8, !tbaa !19
  %10 = icmp eq i8* %7, null
  br i1 %10, label %12, label %.preheader

.preheader:                                       ; preds = %4
  %11 = icmp eq i8 %capacity, 0
  br i1 %11, label %._crit_edge, label %.lr.ph

; <label>:12                                      ; preds = %4
  tail call void @free(i8* %1) #9
  br label %20

.lr.ph:                                           ; preds = %.preheader, %.lr.ph
  %indvars.iv = phi i64 [ %indvars.iv.next, %.lr.ph ], [ 0, %.preheader ]
  %13 = getelementptr inbounds %struct.__RV_fmd_pmd* %8, i64 %indvars.iv, i32 0
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next to i8
  %exitcond = icmp eq i8 %lftr.wideiv, %capacity
  %14 = bitcast i8** %13 to i8*
  call void @llvm.memset.p0i8.i64(i8* %14, i8 0, i64 24, i32 8, i1 false)
  br i1 %exitcond, label %._crit_edge, label %.lr.ph

._crit_edge:                                      ; preds = %.lr.ph, %.preheader
  %15 = getelementptr inbounds i8* %1, i64 8
  store i8 %capacity, i8* %15, align 1, !tbaa !21
  %16 = getelementptr inbounds i8* %1, i64 16
  %17 = bitcast i8* %16 to void ()**
  store void ()* %func, void ()** %17, align 8, !tbaa !22
  %18 = getelementptr inbounds i8* %1, i64 24
  %19 = bitcast i8* %18 to %struct.__RV_fmd**
  store %struct.__RV_fmd* null, %struct.__RV_fmd** %19, align 8, !tbaa !23
  br label %20

; <label>:20                                      ; preds = %0, %._crit_edge, %12
  %.0 = phi %struct.__RV_fmd* [ null, %12 ], [ %2, %._crit_edge ], [ null, %0 ]
  ret %struct.__RV_fmd* %.0
}

; Function Attrs: nounwind uwtable
define void @__RV_fmd_free_pmds(%struct.__RV_fmd* %fmd) #0 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %41, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  %5 = icmp eq %struct.__RV_fmd_pmd* %4, null
  br i1 %5, label %41, label %.preheader

.preheader:                                       ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %7 = load i8* %6, align 1, !tbaa !21
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %__RV_fmd_pmd_dc_snda.exit
  %9 = phi i8 [ %37, %__RV_fmd_pmd_dc_snda.exit ], [ %7, %.preheader ]
  %10 = phi %struct.__RV_fmd_pmd* [ %36, %__RV_fmd_pmd_dc_snda.exit ], [ %4, %.preheader ]
  %i.02 = phi i8 [ %38, %__RV_fmd_pmd_dc_snda.exit ], [ 0, %.preheader ]
  %11 = zext i8 %i.02 to i64
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11
  %13 = icmp eq %struct.__RV_fmd_pmd* %12, null
  br i1 %13, label %__RV_fmd_pmd_dc_snda.exit, label %14

; <label>:14                                      ; preds = %.lr.ph
  %15 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !15
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_stat_node_dec.exit.thread.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_stat_node_dec.exit.thread.i
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit.thread.i

__RV_stat_node_dec.exit.i:                        ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_stat_node_dec.exit.thread.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !17
  %31 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 1
  %32 = load i8** %31, align 8, !tbaa !18
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_stat_node_dec.exit.thread.i

__RV_stat_node_dec.exit.thread.i:                 ; preds = %27, %__RV_stat_node_dec.exit.i, %21, %18, %14
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %15, align 8, !tbaa !15
  %.pre = load i8* %6, align 1, !tbaa !21
  %.pre4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %.lr.ph, %__RV_stat_node_dec.exit.thread.i
  %36 = phi %struct.__RV_fmd_pmd* [ %10, %.lr.ph ], [ %.pre4, %__RV_stat_node_dec.exit.thread.i ]
  %37 = phi i8 [ %9, %.lr.ph ], [ %.pre, %__RV_stat_node_dec.exit.thread.i ]
  %38 = add i8 %i.02, 1
  %39 = icmp ult i8 %38, %37
  br i1 %39, label %.lr.ph, label %._crit_edge

._crit_edge:                                      ; preds = %__RV_fmd_pmd_dc_snda.exit, %.preheader
  %.lcssa1 = phi %struct.__RV_fmd_pmd* [ %4, %.preheader ], [ %36, %__RV_fmd_pmd_dc_snda.exit ]
  %40 = bitcast %struct.__RV_fmd_pmd* %.lcssa1 to i8*
  tail call void @free(i8* %40) #9
  store %struct.__RV_fmd_pmd* null, %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  store i8 0, i8* %6, align 1, !tbaa !21
  br label %41

; <label>:41                                      ; preds = %0, %2, %._crit_edge
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_free(%struct.__RV_fmd* %fmd) #2 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %4, label %2

; <label>:2                                       ; preds = %0
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %fmd)
  %3 = bitcast %struct.__RV_fmd* %fmd to i8*
  tail call void @free(i8* %3) #9
  br label %4

; <label>:4                                       ; preds = %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind readonly uwtable
define %struct.__RV_fmd_pmd* @__RV_fmd_get_fmd_pmd(%struct.__RV_fmd* readonly %fmd, i8 zeroext %i) #3 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %13, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  %5 = icmp eq %struct.__RV_fmd_pmd* %4, null
  br i1 %5, label %13, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %8 = load i8* %7, align 1, !tbaa !21
  %9 = icmp ugt i8 %8, %i
  br i1 %9, label %10, label %13

; <label>:10                                      ; preds = %6
  %11 = zext i8 %i to i64
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %4, i64 %11
  br label %13

; <label>:13                                      ; preds = %0, %2, %6, %10
  %.0 = phi %struct.__RV_fmd_pmd* [ %12, %10 ], [ null, %6 ], [ null, %2 ], [ null, %0 ]
  ret %struct.__RV_fmd_pmd* %.0
}

; Function Attrs: nounwind uwtable
define void @__RV_fmd_dc_snda(%struct.__RV_fmd* readonly %fmd) #0 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %.loopexit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  %5 = icmp eq %struct.__RV_fmd_pmd* %4, null
  br i1 %5, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %7 = load i8* %6, align 1, !tbaa !21
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %.loopexit, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %__RV_fmd_pmd_dc_snda.exit._crit_edge
  %9 = phi i8 [ %36, %__RV_fmd_pmd_dc_snda.exit._crit_edge ], [ %7, %.preheader ]
  %10 = phi %struct.__RV_fmd_pmd* [ %.pre, %__RV_fmd_pmd_dc_snda.exit._crit_edge ], [ %4, %.preheader ]
  %i.01 = phi i8 [ %37, %__RV_fmd_pmd_dc_snda.exit._crit_edge ], [ 0, %.preheader ]
  %11 = zext i8 %i.01 to i64
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11
  %13 = icmp eq %struct.__RV_fmd_pmd* %12, null
  br i1 %13, label %__RV_fmd_pmd_dc_snda.exit, label %14

; <label>:14                                      ; preds = %.lr.ph
  %15 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !15
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_stat_node_dec.exit.thread.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_stat_node_dec.exit.thread.i
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit.thread.i

__RV_stat_node_dec.exit.i:                        ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_stat_node_dec.exit.thread.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !17
  %31 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 1
  %32 = load i8** %31, align 8, !tbaa !18
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_stat_node_dec.exit.thread.i

__RV_stat_node_dec.exit.thread.i:                 ; preds = %27, %__RV_stat_node_dec.exit.i, %21, %18, %14
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %15, align 8, !tbaa !15
  %.pre2 = load i8* %6, align 1, !tbaa !21
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %.lr.ph, %__RV_stat_node_dec.exit.thread.i
  %36 = phi i8 [ %9, %.lr.ph ], [ %.pre2, %__RV_stat_node_dec.exit.thread.i ]
  %37 = add i8 %i.01, 1
  %38 = icmp ult i8 %37, %36
  br i1 %38, label %__RV_fmd_pmd_dc_snda.exit._crit_edge, label %.loopexit

__RV_fmd_pmd_dc_snda.exit._crit_edge:             ; preds = %__RV_fmd_pmd_dc_snda.exit
  %.pre = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  br label %.lr.ph

.loopexit:                                        ; preds = %__RV_fmd_pmd_dc_snda.exit, %.preheader, %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_set_null(%struct.__RV_fmd* readonly %fmd) #2 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %.loopexit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  %5 = icmp eq %struct.__RV_fmd_pmd* %4, null
  br i1 %5, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %7 = load i8* %6, align 1, !tbaa !21
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %.loopexit, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %__RV_fmd_pmd_set_null.exit._crit_edge
  %9 = phi i8 [ %37, %__RV_fmd_pmd_set_null.exit._crit_edge ], [ %7, %.preheader ]
  %10 = phi %struct.__RV_fmd_pmd* [ %.pre, %__RV_fmd_pmd_set_null.exit._crit_edge ], [ %4, %.preheader ]
  %i.01 = phi i8 [ %38, %__RV_fmd_pmd_set_null.exit._crit_edge ], [ 0, %.preheader ]
  %11 = zext i8 %i.01 to i64
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11
  %13 = icmp eq %struct.__RV_fmd_pmd* %12, null
  br i1 %13, label %__RV_fmd_pmd_set_null.exit, label %14

; <label>:14                                      ; preds = %.lr.ph
  %15 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !15
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_fmd_pmd_dc_snda.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_fmd_pmd_dc_snda.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !17
  %31 = getelementptr inbounds %struct.__RV_fmd_pmd* %10, i64 %11, i32 1
  %32 = load i8** %31, align 8, !tbaa !18
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_fmd_pmd_dc_snda.exit.i:                      ; preds = %27, %__RV_stat_node_dec.exit.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_fmd_pmd* %12 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %36, i8 0, i64 24, i32 8, i1 false) #9
  %.pre2 = load i8* %6, align 1, !tbaa !21
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %.lr.ph, %__RV_fmd_pmd_dc_snda.exit.i
  %37 = phi i8 [ %9, %.lr.ph ], [ %.pre2, %__RV_fmd_pmd_dc_snda.exit.i ]
  %38 = add i8 %i.01, 1
  %39 = icmp ult i8 %38, %37
  br i1 %39, label %__RV_fmd_pmd_set_null.exit._crit_edge, label %.loopexit

__RV_fmd_pmd_set_null.exit._crit_edge:            ; preds = %__RV_fmd_pmd_set_null.exit
  %.pre = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  br label %.lr.ph

.loopexit:                                        ; preds = %__RV_fmd_pmd_set_null.exit, %.preheader, %0, %2
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_cp_pmd(%struct.__RV_fmd* readonly %fmd, i8 zeroext %i, %struct.__RV_pmd* readonly %pmd) #2 {
  %1 = icmp eq %struct.__RV_fmd* %fmd, null
  br i1 %1, label %__RV_fmd_get_fmd_pmd.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %4 = load %struct.__RV_fmd_pmd** %3, align 8, !tbaa !19
  %5 = icmp eq %struct.__RV_fmd_pmd* %4, null
  br i1 %5, label %__RV_fmd_get_fmd_pmd.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %8 = load i8* %7, align 1, !tbaa !21
  %9 = icmp ugt i8 %8, %i
  br i1 %9, label %10, label %__RV_fmd_get_fmd_pmd.exit

; <label>:10                                      ; preds = %6
  %11 = zext i8 %i to i64
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %4, i64 %11
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_fmd_get_fmd_pmd.exit:                        ; preds = %0, %2, %6, %10
  %.0.i = phi %struct.__RV_fmd_pmd* [ %12, %10 ], [ null, %6 ], [ null, %2 ], [ null, %0 ]
  tail call void @__RV_fmd_pmd_cp_pmd(%struct.__RV_fmd_pmd* %.0.i, %struct.__RV_pmd* %pmd)
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_fmd_resize_pmds(%struct.__RV_fmd* nocapture %fmd, i8 zeroext %new_capacity, i8 zeroext %clear) #0 {
  %1 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 1
  %2 = load i8* %1, align 1, !tbaa !21
  %3 = icmp ult i8 %2, %new_capacity
  br i1 %3, label %70, label %4

; <label>:4                                       ; preds = %0
  %5 = icmp eq i8 %clear, 0
  %6 = icmp eq i8 %new_capacity, 0
  %or.cond = or i1 %5, %6
  br i1 %or.cond, label %.preheader12, label %.lr.ph18

.lr.ph18:                                         ; preds = %4
  %7 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  br label %11

..preheader12.loopexit_crit_edge:                 ; preds = %__RV_fmd_pmd_set_null.exit
  %.pre.pre = load i8* %1, align 1, !tbaa !21
  br label %.preheader12

.preheader12:                                     ; preds = %..preheader12.loopexit_crit_edge, %4
  %8 = phi i8 [ %2, %4 ], [ %.pre.pre, %..preheader12.loopexit_crit_edge ]
  %9 = icmp ugt i8 %8, %new_capacity
  br i1 %9, label %.lr.ph15, label %.loopexit13

.lr.ph15:                                         ; preds = %.preheader12
  %10 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  br label %38

; <label>:11                                      ; preds = %__RV_fmd_pmd_set_null.exit, %.lr.ph18
  %indvars.iv25 = phi i64 [ 0, %.lr.ph18 ], [ %indvars.iv.next26, %__RV_fmd_pmd_set_null.exit ]
  %12 = load %struct.__RV_fmd_pmd** %7, align 8, !tbaa !19
  %13 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 %indvars.iv25
  %14 = icmp eq %struct.__RV_fmd_pmd* %13, null
  br i1 %14, label %__RV_fmd_pmd_set_null.exit, label %15

; <label>:15                                      ; preds = %11
  %16 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 %indvars.iv25, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !15
  %18 = icmp eq %struct.__RV_stat_node* %17, null
  br i1 %18, label %__RV_fmd_pmd_dc_snda.exit.i, label %19

; <label>:19                                      ; preds = %15
  %20 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 1
  %21 = load i64* %20, align 8, !tbaa !7
  switch i64 %21, label %22 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:22                                      ; preds = %19
  %23 = add i64 %21, -1
  store i64 %23, i64* %20, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %19
  %24 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 0
  %25 = load i32* %24, align 4, !tbaa !9
  %26 = icmp eq i32 %25, 4
  %27 = bitcast %struct.__RV_stat_node* %17 to i8*
  tail call void @free(i8* %27) #9
  br i1 %26, label %28, label %__RV_fmd_pmd_dc_snda.exit.i

; <label>:28                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %29 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %30 = getelementptr inbounds %struct.__RV_fmd_pmd* %13, i64 0, i32 0
  %31 = load i8** %30, align 8, !tbaa !17
  %32 = getelementptr inbounds %struct.__RV_fmd_pmd* %12, i64 %indvars.iv25, i32 1
  %33 = load i8** %32, align 8, !tbaa !18
  %34 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %29, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %31, i8* %33) #11
  %35 = load i64* @__RV_error_count, align 8, !tbaa !1
  %36 = add i64 %35, 1
  store i64 %36, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_fmd_pmd_dc_snda.exit.i:                      ; preds = %28, %__RV_stat_node_dec.exit.i.i, %22, %19, %15
  %37 = bitcast %struct.__RV_fmd_pmd* %13 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %37, i8 0, i64 24, i32 8, i1 false) #9
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %11, %__RV_fmd_pmd_dc_snda.exit.i
  %indvars.iv.next26 = add nuw nsw i64 %indvars.iv25, 1
  %lftr.wideiv27 = trunc i64 %indvars.iv.next26 to i8
  %exitcond28 = icmp eq i8 %lftr.wideiv27, %new_capacity
  br i1 %exitcond28, label %..preheader12.loopexit_crit_edge, label %11

; <label>:38                                      ; preds = %.lr.ph15, %__RV_fmd_pmd_set_null.exit3
  %39 = phi i8 [ %8, %.lr.ph15 ], [ %67, %__RV_fmd_pmd_set_null.exit3 ]
  %i.114 = phi i8 [ %new_capacity, %.lr.ph15 ], [ %68, %__RV_fmd_pmd_set_null.exit3 ]
  %40 = load %struct.__RV_fmd_pmd** %10, align 8, !tbaa !19
  %41 = zext i8 %i.114 to i64
  %42 = getelementptr inbounds %struct.__RV_fmd_pmd* %40, i64 %41
  %43 = icmp eq %struct.__RV_fmd_pmd* %42, null
  br i1 %43, label %__RV_fmd_pmd_set_null.exit3, label %44

; <label>:44                                      ; preds = %38
  %45 = getelementptr inbounds %struct.__RV_fmd_pmd* %40, i64 %41, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !15
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_fmd_pmd_dc_snda.exit.i2, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_fmd_pmd_dc_snda.exit.i2

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_fmd_pmd* %42, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !17
  %61 = getelementptr inbounds %struct.__RV_fmd_pmd* %40, i64 %41, i32 1
  %62 = load i8** %61, align 8, !tbaa !18
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2

__RV_fmd_pmd_dc_snda.exit.i2:                     ; preds = %57, %__RV_stat_node_dec.exit.i.i1, %51, %48, %44
  %66 = bitcast %struct.__RV_fmd_pmd* %42 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %66, i8 0, i64 24, i32 8, i1 false) #9
  %.pre29 = load i8* %1, align 1, !tbaa !21
  br label %__RV_fmd_pmd_set_null.exit3

__RV_fmd_pmd_set_null.exit3:                      ; preds = %38, %__RV_fmd_pmd_dc_snda.exit.i2
  %67 = phi i8 [ %39, %38 ], [ %.pre29, %__RV_fmd_pmd_dc_snda.exit.i2 ]
  %68 = add i8 %i.114, 1
  %69 = icmp ult i8 %68, %67
  br i1 %69, label %38, label %.loopexit13

; <label>:70                                      ; preds = %0
  %71 = zext i8 %new_capacity to i64
  %72 = mul i64 %71, 24
  %73 = tail call noalias i8* @malloc(i64 %72) #9
  %74 = bitcast i8* %73 to %struct.__RV_fmd_pmd*
  %75 = icmp eq i8 %clear, 0
  br i1 %75, label %.preheader5, label %.preheader8

.preheader8:                                      ; preds = %70
  %76 = icmp eq i8 %new_capacity, 0
  br i1 %76, label %.loopexit, label %.lr.ph11

.preheader5:                                      ; preds = %70
  %77 = icmp eq i8 %2, 0
  br i1 %77, label %.preheader, label %.lr.ph7

.lr.ph7:                                          ; preds = %.preheader5
  %78 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %79 = load %struct.__RV_fmd_pmd** %78, align 8, !tbaa !19
  %80 = icmp ugt i8 %2, 1
  br label %85

.lr.ph11:                                         ; preds = %.preheader8, %.lr.ph11
  %indvars.iv21 = phi i64 [ %indvars.iv.next22, %.lr.ph11 ], [ 0, %.preheader8 ]
  %81 = getelementptr inbounds %struct.__RV_fmd_pmd* %74, i64 %indvars.iv21, i32 0
  %indvars.iv.next22 = add nuw nsw i64 %indvars.iv21, 1
  %lftr.wideiv23 = trunc i64 %indvars.iv.next22 to i8
  %exitcond24 = icmp eq i8 %lftr.wideiv23, %new_capacity
  %82 = bitcast i8** %81 to i8*
  call void @llvm.memset.p0i8.i64(i8* %82, i8 0, i64 24, i32 8, i1 false)
  br i1 %exitcond24, label %.loopexit, label %.lr.ph11

..preheader_crit_edge:                            ; preds = %85
  %umax = select i1 %80, i8 %2, i8 1
  br label %.preheader

.preheader:                                       ; preds = %.preheader5, %..preheader_crit_edge
  %i.3.lcssa = phi i8 [ %umax, %..preheader_crit_edge ], [ 0, %.preheader5 ]
  %83 = icmp ult i8 %i.3.lcssa, %new_capacity
  br i1 %83, label %.lr.ph, label %.loopexit

.lr.ph:                                           ; preds = %.preheader
  %84 = zext i8 %i.3.lcssa to i64
  br label %96

; <label>:85                                      ; preds = %.lr.ph7, %85
  %indvars.iv19 = phi i64 [ 0, %.lr.ph7 ], [ %indvars.iv.next20, %85 ]
  %86 = getelementptr inbounds %struct.__RV_fmd_pmd* %79, i64 %indvars.iv19, i32 0
  %87 = getelementptr inbounds %struct.__RV_fmd_pmd* %74, i64 %indvars.iv19, i32 0
  %88 = bitcast i8** %86 to <2 x i8*>*
  %89 = load <2 x i8*>* %88, align 8, !tbaa !5
  %90 = bitcast i8** %87 to <2 x i8*>*
  store <2 x i8*> %89, <2 x i8*>* %90, align 8, !tbaa !5
  %91 = getelementptr inbounds %struct.__RV_fmd_pmd* %79, i64 %indvars.iv19, i32 2
  %92 = load %struct.__RV_stat_node** %91, align 8, !tbaa !15
  %93 = getelementptr inbounds %struct.__RV_fmd_pmd* %74, i64 %indvars.iv19, i32 2
  store %struct.__RV_stat_node* %92, %struct.__RV_stat_node** %93, align 8, !tbaa !15
  %indvars.iv.next20 = add nuw nsw i64 %indvars.iv19, 1
  %94 = trunc i64 %indvars.iv.next20 to i8
  %95 = icmp ult i8 %94, %2
  br i1 %95, label %85, label %..preheader_crit_edge

; <label>:96                                      ; preds = %96, %.lr.ph
  %indvars.iv = phi i64 [ %84, %.lr.ph ], [ %indvars.iv.next, %96 ]
  %97 = getelementptr inbounds %struct.__RV_fmd_pmd* %74, i64 %indvars.iv, i32 0
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next to i8
  %exitcond = icmp eq i8 %lftr.wideiv, %new_capacity
  %98 = bitcast i8** %97 to i8*
  call void @llvm.memset.p0i8.i64(i8* %98, i8 0, i64 24, i32 8, i1 false)
  br i1 %exitcond, label %.loopexit, label %96

.loopexit:                                        ; preds = %.lr.ph11, %96, %.preheader8, %.preheader
  %99 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 0
  %100 = load %struct.__RV_fmd_pmd** %99, align 8, !tbaa !19
  %101 = bitcast %struct.__RV_fmd_pmd* %100 to i8*
  tail call void @free(i8* %101) #9
  store %struct.__RV_fmd_pmd* %74, %struct.__RV_fmd_pmd** %99, align 8, !tbaa !19
  store i8 %new_capacity, i8* %1, align 1, !tbaa !21
  br label %.loopexit13

.loopexit13:                                      ; preds = %__RV_fmd_pmd_set_null.exit3, %.preheader12, %.loopexit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_trie_get_index(i8** %ptra, i64* nocapture %primary_index, i64* nocapture %secondary_index) #2 {
  %1 = ptrtoint i8** %ptra to i64
  %2 = lshr i64 %1, 25
  %3 = and i64 %2, 8388607
  store i64 %3, i64* %primary_index, align 8, !tbaa !1
  %4 = lshr i64 %1, 3
  %5 = and i64 %4, 4194303
  store i64 %5, i64* %secondary_index, align 8, !tbaa !1
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd** @__RV_trie_create() #2 {
  %1 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %2 = icmp eq i8* %1, inttoptr (i64 -1 to i8*)
  br i1 %2, label %3, label %4

; <label>:3                                       ; preds = %0
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

; <label>:4                                       ; preds = %0
  %5 = bitcast i8* %1 to %struct.__RV_pmd**
  ret %struct.__RV_pmd** %5
}

; Function Attrs: nounwind
declare i8* @mmap(i8*, i64, i32, i32, i32, i64) #1

; Function Attrs: noreturn nounwind
declare void @__assert_fail(i8*, i8*, i32, i8*) #4

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_trie_create_secondary() #2 {
  %1 = tail call i8* @mmap(i8* null, i64 134217728, i32 3, i32 16418, i32 -1, i64 0) #9
  %2 = icmp eq i8* %1, inttoptr (i64 -1 to i8*)
  br i1 %2, label %3, label %4

; <label>:3                                       ; preds = %0
  tail call void @__assert_fail(i8* getelementptr inbounds ([28 x i8]* @.str10, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 887, i8* getelementptr inbounds ([39 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create_secondary, i64 0, i64 0)) #12
  unreachable

; <label>:4                                       ; preds = %0
  %5 = bitcast i8* %1 to %struct.__RV_pmd*
  ret %struct.__RV_pmd* %5
}

; Function Attrs: inlinehint nounwind readonly uwtable
define %struct.__RV_pmd* @__RV_trie_find_pmd(%struct.__RV_pmd** nocapture readonly %tbl, i8** %ptra) #3 {
  %1 = ptrtoint i8** %ptra to i64
  %2 = lshr i64 %1, 25
  %3 = and i64 %2, 8388607
  %4 = lshr i64 %1, 3
  %5 = and i64 %4, 4194303
  %6 = getelementptr inbounds %struct.__RV_pmd** %tbl, i64 %3
  %7 = load %struct.__RV_pmd** %6, align 8, !tbaa !5
  %8 = icmp eq %struct.__RV_pmd* %7, null
  br i1 %8, label %15, label %9

; <label>:9                                       ; preds = %0
  %10 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5, i32 3
  %11 = load i8* %10, align 1, !tbaa !10
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %15, label %13

; <label>:13                                      ; preds = %9
  %14 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5
  br label %15

; <label>:15                                      ; preds = %9, %0, %13
  %.0 = phi %struct.__RV_pmd* [ %14, %13 ], [ null, %0 ], [ null, %9 ]
  ret %struct.__RV_pmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_trie_insert_pmd_ptr(%struct.__RV_pmd** nocapture %tbl, i8** %ptra) #2 {
  %1 = ptrtoint i8** %ptra to i64
  %2 = lshr i64 %1, 25
  %3 = and i64 %2, 8388607
  %4 = lshr i64 %1, 3
  %5 = and i64 %4, 4194303
  %6 = getelementptr inbounds %struct.__RV_pmd** %tbl, i64 %3
  %7 = load %struct.__RV_pmd** %6, align 8, !tbaa !5
  %8 = icmp eq %struct.__RV_pmd* %7, null
  br i1 %8, label %9, label %14

; <label>:9                                       ; preds = %0
  %10 = tail call i8* @mmap(i8* null, i64 134217728, i32 3, i32 16418, i32 -1, i64 0) #9
  %11 = icmp eq i8* %10, inttoptr (i64 -1 to i8*)
  br i1 %11, label %12, label %__RV_trie_create_secondary.exit

; <label>:12                                      ; preds = %9
  tail call void @__assert_fail(i8* getelementptr inbounds ([28 x i8]* @.str10, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 887, i8* getelementptr inbounds ([39 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create_secondary, i64 0, i64 0)) #12
  unreachable

__RV_trie_create_secondary.exit:                  ; preds = %9
  %13 = bitcast i8* %10 to %struct.__RV_pmd*
  store %struct.__RV_pmd* %13, %struct.__RV_pmd** %6, align 8, !tbaa !5
  br label %14

; <label>:14                                      ; preds = %__RV_trie_create_secondary.exit, %0
  %secondary_table.0 = phi %struct.__RV_pmd* [ %13, %__RV_trie_create_secondary.exit ], [ %7, %0 ]
  %15 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0, i64 %5, i32 3
  store i8 1, i8* %15, align 1, !tbaa !10
  %16 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0, i64 %5
  ret %struct.__RV_pmd* %16
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_trie_remove_pmd(%struct.__RV_pmd** nocapture readonly %tbl, i8** %ptra) #2 {
  %1 = ptrtoint i8** %ptra to i64
  %2 = lshr i64 %1, 25
  %3 = and i64 %2, 8388607
  %4 = lshr i64 %1, 3
  %5 = and i64 %4, 4194303
  %6 = getelementptr inbounds %struct.__RV_pmd** %tbl, i64 %3
  %7 = load %struct.__RV_pmd** %6, align 8, !tbaa !5
  %8 = icmp eq %struct.__RV_pmd* %7, null
  br i1 %8, label %__RV_trie_find_pmd.exit.thread, label %9

; <label>:9                                       ; preds = %0
  %10 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5, i32 3
  %11 = load i8* %10, align 1, !tbaa !10
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %__RV_trie_find_pmd.exit.thread, label %__RV_trie_find_pmd.exit

__RV_trie_find_pmd.exit:                          ; preds = %9
  %13 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5
  %14 = icmp eq %struct.__RV_pmd* %13, null
  br i1 %14, label %__RV_trie_find_pmd.exit.thread, label %15

; <label>:15                                      ; preds = %__RV_trie_find_pmd.exit
  %16 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !12
  %18 = icmp eq %struct.__RV_stat_node* %17, null
  br i1 %18, label %__RV_pmd_dc_snda.exit.i, label %19

; <label>:19                                      ; preds = %15
  %20 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 1
  %21 = load i64* %20, align 8, !tbaa !7
  switch i64 %21, label %22 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:22                                      ; preds = %19
  %23 = add i64 %21, -1
  store i64 %23, i64* %20, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %19
  %24 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 0
  %25 = load i32* %24, align 4, !tbaa !9
  %26 = icmp eq i32 %25, 4
  %27 = bitcast %struct.__RV_stat_node* %17 to i8*
  tail call void @free(i8* %27) #9
  br i1 %26, label %28, label %__RV_pmd_dc_snda.exit.i

; <label>:28                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %29 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %30 = getelementptr inbounds %struct.__RV_pmd* %13, i64 0, i32 0
  %31 = load i8** %30, align 8, !tbaa !13
  %32 = getelementptr inbounds %struct.__RV_pmd* %7, i64 %5, i32 1
  %33 = load i8** %32, align 8, !tbaa !14
  %34 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %29, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %31, i8* %33) #11
  %35 = load i64* @__RV_error_count, align 8, !tbaa !1
  %36 = add i64 %35, 1
  store i64 %36, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %28, %__RV_stat_node_dec.exit.i.i, %22, %19, %15
  %37 = bitcast %struct.__RV_pmd* %13 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %37, i8 0, i64 24, i32 8, i1 false) #9
  %38 = load i8* %10, align 1, !tbaa !10
  %39 = icmp eq i8 %38, 0
  br i1 %39, label %40, label %__RV_pmd_set_null.exit

; <label>:40                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %10, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %40
  store i8 0, i8* %10, align 1, !tbaa !10
  br label %__RV_trie_find_pmd.exit.thread

__RV_trie_find_pmd.exit.thread:                   ; preds = %9, %0, %__RV_trie_find_pmd.exit, %__RV_pmd_set_null.exit
  %.0 = phi i32 [ 1, %__RV_pmd_set_null.exit ], [ 0, %__RV_trie_find_pmd.exit ], [ 0, %0 ], [ 0, %9 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd() #0 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %8

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit:                            ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %8

; <label>:8                                       ; preds = %__RV_trie_create.exit, %0
  ret %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd** @__RV_trie_get_trie_pmd() #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_ref_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i:                          ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_ref_pmd.exit

__RV_trie_get_trie_ref_pmd.exit:                  ; preds = %0, %__RV_trie_create.exit.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i ]
  ret %struct.__RV_pmd** %8
}

; Function Attrs: nounwind uwtable
define i32 @__RV_list_find_fmd_ref(%struct.__RV_fmd** %head_ref, void ()* readnone %func, %struct.__RV_fmd*** nocapture %prev_ref) #0 {
  store %struct.__RV_fmd** %head_ref, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.01 = load %struct.__RV_fmd** %head_ref, align 8
  %1 = icmp eq %struct.__RV_fmd* %cur.01, null
  br i1 %1, label %.loopexit, label %.lr.ph

; <label>:2                                       ; preds = %.lr.ph
  store %struct.__RV_fmd** %7, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.0 = load %struct.__RV_fmd** %7, align 8
  %3 = icmp eq %struct.__RV_fmd* %cur.0, null
  br i1 %3, label %.loopexit, label %.lr.ph

.lr.ph:                                           ; preds = %0, %2
  %cur.02 = phi %struct.__RV_fmd* [ %cur.0, %2 ], [ %cur.01, %0 ]
  %4 = getelementptr inbounds %struct.__RV_fmd* %cur.02, i64 0, i32 2
  %5 = load void ()** %4, align 8, !tbaa !22
  %6 = icmp ult void ()* %5, %func
  %7 = getelementptr inbounds %struct.__RV_fmd* %cur.02, i64 0, i32 3
  br i1 %6, label %2, label %8

; <label>:8                                       ; preds = %.lr.ph
  %9 = icmp eq void ()* %5, %func
  %10 = zext i1 %9 to i32
  br label %.loopexit

.loopexit:                                        ; preds = %2, %0, %8
  %.0 = phi i32 [ %10, %8 ], [ 0, %0 ], [ 0, %2 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_list_insert_fmd(%struct.__RV_fmd** %head_ref, %struct.__RV_fmd* %fmd, %struct.__RV_fmd*** nocapture %prev_ref) #2 {
  %1 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 2
  %2 = load void ()** %1, align 8, !tbaa !22
  store %struct.__RV_fmd** %head_ref, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.01.i = load %struct.__RV_fmd** %head_ref, align 8
  %3 = icmp eq %struct.__RV_fmd* %cur.01.i, null
  br i1 %3, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i

; <label>:4                                       ; preds = %.lr.ph.i
  store %struct.__RV_fmd** %10, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.0.i = load %struct.__RV_fmd** %10, align 8
  %5 = icmp eq %struct.__RV_fmd* %cur.0.i, null
  br i1 %5, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %0, %4
  %6 = phi %struct.__RV_fmd* [ %cur.0.i, %4 ], [ %cur.01.i, %0 ]
  %7 = getelementptr inbounds %struct.__RV_fmd* %6, i64 0, i32 2
  %8 = load void ()** %7, align 8, !tbaa !22
  %9 = icmp ult void ()* %8, %2
  %10 = getelementptr inbounds %struct.__RV_fmd* %6, i64 0, i32 3
  br i1 %9, label %4, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %.lr.ph.i
  %11 = icmp eq void ()* %8, %2
  br i1 %11, label %12, label %__RV_list_find_fmd_ref.exit.thread

; <label>:12                                      ; preds = %__RV_list_find_fmd_ref.exit
  %13 = load %struct.__RV_fmd** %10, align 8, !tbaa !23
  %14 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 3
  store %struct.__RV_fmd* %13, %struct.__RV_fmd** %14, align 8, !tbaa !23
  %15 = load %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  store %struct.__RV_fmd* %fmd, %struct.__RV_fmd** %15, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_fmd* %6, null
  br i1 %16, label %__RV_fmd_free.exit, label %17

; <label>:17                                      ; preds = %12
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %6) #9
  %18 = bitcast %struct.__RV_fmd* %6 to i8*
  tail call void @free(i8* %18) #9
  br label %__RV_fmd_free.exit

__RV_list_find_fmd_ref.exit.thread:               ; preds = %4, %0, %__RV_list_find_fmd_ref.exit
  %19 = phi %struct.__RV_fmd* [ %6, %__RV_list_find_fmd_ref.exit ], [ null, %0 ], [ null, %4 ]
  %20 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 3
  store %struct.__RV_fmd* %19, %struct.__RV_fmd** %20, align 8, !tbaa !23
  %21 = load %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  store %struct.__RV_fmd* %fmd, %struct.__RV_fmd** %21, align 8, !tbaa !5
  br label %__RV_fmd_free.exit

__RV_fmd_free.exit:                               ; preds = %17, %12, %__RV_list_find_fmd_ref.exit.thread
  %.0 = phi i32 [ 1, %__RV_list_find_fmd_ref.exit.thread ], [ 0, %12 ], [ 0, %17 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_list_insert_fmd_func(%struct.__RV_fmd** %head_ref, void ()* %func, i8 zeroext %capacity, %struct.__RV_fmd*** nocapture %prev_ref) #2 {
  store %struct.__RV_fmd** %head_ref, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.01.i = load %struct.__RV_fmd** %head_ref, align 8
  %1 = icmp eq %struct.__RV_fmd* %cur.01.i, null
  br i1 %1, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i

; <label>:2                                       ; preds = %.lr.ph.i
  store %struct.__RV_fmd** %9, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.0.i = load %struct.__RV_fmd** %9, align 8
  %3 = icmp eq %struct.__RV_fmd* %cur.0.i, null
  br i1 %3, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %0, %2
  %4 = phi %struct.__RV_fmd** [ %9, %2 ], [ %head_ref, %0 ]
  %5 = phi %struct.__RV_fmd* [ %cur.0.i, %2 ], [ %cur.01.i, %0 ]
  %6 = getelementptr inbounds %struct.__RV_fmd* %5, i64 0, i32 2
  %7 = load void ()** %6, align 8, !tbaa !22
  %8 = icmp ult void ()* %7, %func
  %9 = getelementptr inbounds %struct.__RV_fmd* %5, i64 0, i32 3
  br i1 %8, label %2, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %.lr.ph.i
  %10 = icmp eq void ()* %7, %func
  br i1 %10, label %11, label %__RV_list_find_fmd_ref.exit.thread

; <label>:11                                      ; preds = %__RV_list_find_fmd_ref.exit
  tail call void @__RV_fmd_resize_pmds(%struct.__RV_fmd* %5, i8 zeroext %capacity, i8 zeroext 0)
  br label %37

__RV_list_find_fmd_ref.exit.thread:               ; preds = %2, %__RV_list_find_fmd_ref.exit, %0
  %12 = phi %struct.__RV_fmd** [ %4, %__RV_list_find_fmd_ref.exit ], [ %head_ref, %0 ], [ %9, %2 ]
  %13 = tail call noalias i8* @malloc(i64 32) #9
  %14 = bitcast i8* %13 to %struct.__RV_fmd*
  %15 = icmp eq i8* %13, null
  br i1 %15, label %__RV_fmd_create.exit, label %16

; <label>:16                                      ; preds = %__RV_list_find_fmd_ref.exit.thread
  %17 = zext i8 %capacity to i64
  %18 = mul i64 %17, 24
  %19 = tail call noalias i8* @malloc(i64 %18) #9
  %20 = bitcast i8* %19 to %struct.__RV_fmd_pmd*
  %21 = bitcast i8* %13 to %struct.__RV_fmd_pmd**
  store %struct.__RV_fmd_pmd* %20, %struct.__RV_fmd_pmd** %21, align 8, !tbaa !19
  %22 = icmp eq i8* %19, null
  br i1 %22, label %28, label %.preheader.i

.preheader.i:                                     ; preds = %16
  %23 = icmp eq i8 %capacity, 0
  br i1 %23, label %._crit_edge.i, label %.lr.ph.i1.preheader

.lr.ph.i1.preheader:                              ; preds = %.preheader.i
  %24 = add i8 %capacity, -1
  %25 = zext i8 %24 to i64
  %26 = mul i64 %25, 24
  %27 = add i64 %26, 24
  call void @llvm.memset.p0i8.i64(i8* %19, i8 0, i64 %27, i32 8, i1 false)
  br label %._crit_edge.i

; <label>:28                                      ; preds = %16
  tail call void @free(i8* %13) #9
  %.pre = load %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  br label %__RV_fmd_create.exit

._crit_edge.i:                                    ; preds = %.lr.ph.i1.preheader, %.preheader.i
  %29 = getelementptr inbounds i8* %13, i64 8
  store i8 %capacity, i8* %29, align 1, !tbaa !21
  %30 = getelementptr inbounds i8* %13, i64 16
  %31 = bitcast i8* %30 to void ()**
  store void ()* %func, void ()** %31, align 8, !tbaa !22
  %32 = getelementptr inbounds i8* %13, i64 24
  %33 = bitcast i8* %32 to %struct.__RV_fmd**
  store %struct.__RV_fmd* null, %struct.__RV_fmd** %33, align 8, !tbaa !23
  br label %__RV_fmd_create.exit

__RV_fmd_create.exit:                             ; preds = %__RV_list_find_fmd_ref.exit.thread, %28, %._crit_edge.i
  %34 = phi %struct.__RV_fmd** [ %.pre, %28 ], [ %12, %._crit_edge.i ], [ %12, %__RV_list_find_fmd_ref.exit.thread ]
  %.0.i2 = phi %struct.__RV_fmd* [ null, %28 ], [ %14, %._crit_edge.i ], [ null, %__RV_list_find_fmd_ref.exit.thread ]
  %35 = load %struct.__RV_fmd** %34, align 8, !tbaa !5
  %36 = getelementptr inbounds %struct.__RV_fmd* %.0.i2, i64 0, i32 3
  store %struct.__RV_fmd* %35, %struct.__RV_fmd** %36, align 8, !tbaa !23
  store %struct.__RV_fmd* %.0.i2, %struct.__RV_fmd** %34, align 8, !tbaa !5
  br label %37

; <label>:37                                      ; preds = %__RV_fmd_create.exit, %11
  %.0 = phi i32 [ 0, %11 ], [ 1, %__RV_fmd_create.exit ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_list_remove_fmd(%struct.__RV_fmd** %head_ref, void ()* readnone %func, %struct.__RV_fmd*** nocapture %prev_ref) #2 {
  store %struct.__RV_fmd** %head_ref, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.01.i = load %struct.__RV_fmd** %head_ref, align 8
  %1 = icmp eq %struct.__RV_fmd* %cur.01.i, null
  br i1 %1, label %__RV_fmd_free.exit, label %.lr.ph.i

; <label>:2                                       ; preds = %.lr.ph.i
  store %struct.__RV_fmd** %9, %struct.__RV_fmd*** %prev_ref, align 8, !tbaa !5
  %cur.0.i = load %struct.__RV_fmd** %9, align 8
  %3 = icmp eq %struct.__RV_fmd* %cur.0.i, null
  br i1 %3, label %__RV_fmd_free.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %0, %2
  %4 = phi %struct.__RV_fmd** [ %9, %2 ], [ %head_ref, %0 ]
  %5 = phi %struct.__RV_fmd* [ %cur.0.i, %2 ], [ %cur.01.i, %0 ]
  %6 = getelementptr inbounds %struct.__RV_fmd* %5, i64 0, i32 2
  %7 = load void ()** %6, align 8, !tbaa !22
  %8 = icmp ult void ()* %7, %func
  %9 = getelementptr inbounds %struct.__RV_fmd* %5, i64 0, i32 3
  br i1 %8, label %2, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %.lr.ph.i
  %10 = icmp eq void ()* %7, %func
  br i1 %10, label %11, label %__RV_fmd_free.exit

; <label>:11                                      ; preds = %__RV_list_find_fmd_ref.exit
  %12 = load %struct.__RV_fmd** %9, align 8, !tbaa !23
  store %struct.__RV_fmd* %12, %struct.__RV_fmd** %4, align 8, !tbaa !5
  %13 = icmp eq %struct.__RV_fmd* %5, null
  br i1 %13, label %__RV_fmd_free.exit, label %14

; <label>:14                                      ; preds = %11
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %5) #9
  %15 = bitcast %struct.__RV_fmd* %5 to i8*
  tail call void @free(i8* %15) #9
  br label %__RV_fmd_free.exit

__RV_fmd_free.exit:                               ; preds = %2, %__RV_list_find_fmd_ref.exit, %0, %14, %11
  %.0 = phi i32 [ 0, %__RV_list_find_fmd_ref.exit ], [ 1, %11 ], [ 1, %14 ], [ 0, %0 ], [ 0, %2 ]
  ret i32 %.0
}

; Function Attrs: inlinehint nounwind readnone uwtable
define i64 @__RV_hashtbl_hash(i64 %key, i64 %capacity) #5 {
  %1 = lshr i64 %key, 20
  %2 = xor i64 %1, %key
  %3 = lshr i64 %key, 12
  %4 = xor i64 %2, %3
  %5 = lshr i64 %4, 7
  %6 = xor i64 %5, %4
  %7 = lshr i64 %4, 4
  %8 = xor i64 %6, %7
  %9 = add i64 %capacity, -1
  %10 = and i64 %8, %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define noalias %struct.__RV_hashtbl* @__RV_hashtbl_create(i64 %capacity) #0 {
  %1 = tail call noalias i8* @malloc(i64 32) #9
  %2 = bitcast i8* %1 to %struct.__RV_hashtbl*
  %3 = icmp eq i8* %1, null
  br i1 %3, label %17, label %4

; <label>:4                                       ; preds = %0
  %5 = shl i64 %capacity, 3
  %6 = tail call noalias i8* @malloc(i64 %5) #9
  %7 = bitcast i8* %6 to i8**
  %8 = bitcast i8* %1 to i8***
  store i8** %7, i8*** %8, align 8, !tbaa !24
  %9 = icmp eq i8* %6, null
  br i1 %9, label %12, label %.preheader

.preheader:                                       ; preds = %4
  %10 = icmp eq i64 %capacity, 0
  br i1 %10, label %13, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader
  %11 = shl i64 %capacity, 3
  call void @llvm.memset.p0i8.i64(i8* %6, i8 0, i64 %11, i32 8, i1 false)
  br label %13

; <label>:12                                      ; preds = %4
  tail call void @free(i8* %1) #9
  br label %17

; <label>:13                                      ; preds = %.preheader, %.lr.ph
  %14 = getelementptr inbounds i8* %1, i64 8
  %15 = bitcast i8* %14 to i64*
  store i64 %capacity, i64* %15, align 8, !tbaa !26
  %16 = getelementptr inbounds i8* %1, i64 16
  call void @llvm.memset.p0i8.i64(i8* %16, i8 0, i64 16, i32 8, i1 false)
  br label %17

; <label>:17                                      ; preds = %0, %13, %12
  %.0 = phi %struct.__RV_hashtbl* [ null, %12 ], [ %2, %13 ], [ null, %0 ]
  ret %struct.__RV_hashtbl* %.0
}

; Function Attrs: nounwind uwtable
define void @__RV_hashtbl_free_slots_fmd(%struct.__RV_hashtbl* %tbl) #0 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %26, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %4 = load i8*** %3, align 8, !tbaa !24
  %5 = icmp eq i8** %4, null
  br i1 %5, label %26, label %.preheader

.preheader:                                       ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %7 = load i64* %6, align 8, !tbaa !26
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %._crit_edge4, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %19
  %9 = phi i64 [ %21, %19 ], [ %7, %.preheader ]
  %10 = phi i8** [ %20, %19 ], [ %4, %.preheader ]
  %i.03 = phi i64 [ %22, %19 ], [ 0, %.preheader ]
  %11 = getelementptr inbounds i8** %10, i64 %i.03
  %12 = load i8** %11, align 8, !tbaa !5
  %13 = icmp eq i8* %12, null
  br i1 %13, label %19, label %__RV_fmd_free.exit.lr.ph

__RV_fmd_free.exit.lr.ph:                         ; preds = %.lr.ph
  %14 = bitcast i8* %12 to %struct.__RV_fmd*
  br label %__RV_fmd_free.exit

__RV_fmd_free.exit:                               ; preds = %__RV_fmd_free.exit.lr.ph, %__RV_fmd_free.exit
  %fmd.01 = phi %struct.__RV_fmd* [ %14, %__RV_fmd_free.exit.lr.ph ], [ %16, %__RV_fmd_free.exit ]
  %15 = getelementptr inbounds %struct.__RV_fmd* %fmd.01, i64 0, i32 3
  %16 = load %struct.__RV_fmd** %15, align 8, !tbaa !23
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %fmd.01) #9
  %17 = bitcast %struct.__RV_fmd* %fmd.01 to i8*
  tail call void @free(i8* %17) #9
  %18 = icmp eq %struct.__RV_fmd* %16, null
  br i1 %18, label %._crit_edge, label %__RV_fmd_free.exit

._crit_edge:                                      ; preds = %__RV_fmd_free.exit
  %.pre = load i64* %6, align 8, !tbaa !26
  %.pre6 = load i8*** %3, align 8, !tbaa !24
  br label %19

; <label>:19                                      ; preds = %._crit_edge, %.lr.ph
  %20 = phi i8** [ %.pre6, %._crit_edge ], [ %10, %.lr.ph ]
  %21 = phi i64 [ %.pre, %._crit_edge ], [ %9, %.lr.ph ]
  %22 = add i64 %i.03, 1
  %23 = icmp ult i64 %22, %21
  br i1 %23, label %.lr.ph, label %._crit_edge4

._crit_edge4:                                     ; preds = %19, %.preheader
  %.lcssa2 = phi i8** [ %4, %.preheader ], [ %20, %19 ]
  %24 = bitcast i8** %.lcssa2 to i8*
  tail call void @free(i8* %24) #9
  %25 = bitcast %struct.__RV_hashtbl* %tbl to i8*
  call void @llvm.memset.p0i8.i64(i8* %25, i8 0, i64 32, i32 8, i1 false)
  br label %26

; <label>:26                                      ; preds = %0, %2, %._crit_edge4
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_hashtbl_free_fmd(%struct.__RV_hashtbl* %tbl) #2 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %25, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %4 = load i8*** %3, align 8, !tbaa !24
  %5 = icmp eq i8** %4, null
  br i1 %5, label %__RV_hashtbl_free_slots_fmd.exit, label %.preheader.i

.preheader.i:                                     ; preds = %2
  %6 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %7 = load i64* %6, align 8, !tbaa !26
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %._crit_edge4.i, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i, %19
  %9 = phi i64 [ %21, %19 ], [ %7, %.preheader.i ]
  %10 = phi i8** [ %20, %19 ], [ %4, %.preheader.i ]
  %i.03.i = phi i64 [ %22, %19 ], [ 0, %.preheader.i ]
  %11 = getelementptr inbounds i8** %10, i64 %i.03.i
  %12 = load i8** %11, align 8, !tbaa !5
  %13 = icmp eq i8* %12, null
  br i1 %13, label %19, label %__RV_fmd_free.exit.lr.ph.i

__RV_fmd_free.exit.lr.ph.i:                       ; preds = %.lr.ph.i
  %14 = bitcast i8* %12 to %struct.__RV_fmd*
  br label %__RV_fmd_free.exit.i

__RV_fmd_free.exit.i:                             ; preds = %__RV_fmd_free.exit.i, %__RV_fmd_free.exit.lr.ph.i
  %fmd.01.i = phi %struct.__RV_fmd* [ %14, %__RV_fmd_free.exit.lr.ph.i ], [ %16, %__RV_fmd_free.exit.i ]
  %15 = getelementptr inbounds %struct.__RV_fmd* %fmd.01.i, i64 0, i32 3
  %16 = load %struct.__RV_fmd** %15, align 8, !tbaa !23
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %fmd.01.i) #9
  %17 = bitcast %struct.__RV_fmd* %fmd.01.i to i8*
  tail call void @free(i8* %17) #9
  %18 = icmp eq %struct.__RV_fmd* %16, null
  br i1 %18, label %._crit_edge.i, label %__RV_fmd_free.exit.i

._crit_edge.i:                                    ; preds = %__RV_fmd_free.exit.i
  %.pre.i = load i64* %6, align 8, !tbaa !26
  %.pre6.i = load i8*** %3, align 8, !tbaa !24
  br label %19

; <label>:19                                      ; preds = %._crit_edge.i, %.lr.ph.i
  %20 = phi i8** [ %.pre6.i, %._crit_edge.i ], [ %10, %.lr.ph.i ]
  %21 = phi i64 [ %.pre.i, %._crit_edge.i ], [ %9, %.lr.ph.i ]
  %22 = add i64 %i.03.i, 1
  %23 = icmp ult i64 %22, %21
  br i1 %23, label %.lr.ph.i, label %._crit_edge4.i

._crit_edge4.i:                                   ; preds = %19, %.preheader.i
  %.lcssa2.i = phi i8** [ %4, %.preheader.i ], [ %20, %19 ]
  %24 = bitcast i8** %.lcssa2.i to i8*
  tail call void @free(i8* %24) #9
  br label %__RV_hashtbl_free_slots_fmd.exit

__RV_hashtbl_free_slots_fmd.exit:                 ; preds = %2, %._crit_edge4.i
  %.pre = bitcast %struct.__RV_hashtbl* %tbl to i8*
  tail call void @free(i8* %.pre) #9
  br label %25

; <label>:25                                      ; preds = %0, %__RV_hashtbl_free_slots_fmd.exit
  ret void
}

; Function Attrs: inlinehint nounwind readonly uwtable
define %struct.__RV_fmd* @__RV_hashtbl_find_fmd(%struct.__RV_hashtbl* readonly %tbl, void ()* %func) #3 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %__RV_list_find_fmd_ref.exit.thread, label %2

; <label>:2                                       ; preds = %0
  %3 = ptrtoint void ()* %func to i64
  %4 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %5 = load i64* %4, align 8, !tbaa !26
  %6 = lshr i64 %3, 20
  %7 = xor i64 %6, %3
  %8 = lshr i64 %3, 12
  %9 = xor i64 %7, %8
  %10 = lshr i64 %9, 7
  %11 = xor i64 %10, %9
  %12 = lshr i64 %9, 4
  %13 = xor i64 %11, %12
  %14 = add i64 %5, -1
  %15 = and i64 %14, %13
  %16 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %17 = load i8*** %16, align 8, !tbaa !24
  %18 = getelementptr inbounds i8** %17, i64 %15
  %19 = load i8** %18, align 8
  %20 = icmp eq i8* %19, null
  br i1 %20, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %2
  %21 = bitcast i8* %19 to %struct.__RV_fmd*
  %cur.01.i = bitcast i8* %19 to %struct.__RV_fmd*
  br label %.lr.ph.i

; <label>:22                                      ; preds = %.lr.ph.i
  %23 = getelementptr inbounds %struct.__RV_fmd* %cur.02.i, i64 0, i32 3
  %cur.0.i = load %struct.__RV_fmd** %23, align 8
  %24 = icmp eq %struct.__RV_fmd* %cur.0.i, null
  br i1 %24, label %__RV_list_find_fmd_ref.exit.thread, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %22
  %25 = phi %struct.__RV_fmd* [ %cur.0.i, %22 ], [ %21, %.lr.ph.i.preheader ]
  %cur.02.i = phi %struct.__RV_fmd* [ %cur.0.i, %22 ], [ %cur.01.i, %.lr.ph.i.preheader ]
  %26 = getelementptr inbounds %struct.__RV_fmd* %cur.02.i, i64 0, i32 2
  %27 = load void ()** %26, align 8, !tbaa !22
  %28 = icmp ult void ()* %27, %func
  br i1 %28, label %22, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %.lr.ph.i
  %29 = icmp eq void ()* %27, %func
  %. = select i1 %29, %struct.__RV_fmd* %25, %struct.__RV_fmd* null
  ret %struct.__RV_fmd* %.

__RV_list_find_fmd_ref.exit.thread:               ; preds = %22, %2, %0
  ret %struct.__RV_fmd* null
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd* @__RV_hashtbl_insert_fmd(%struct.__RV_hashtbl* %tbl, %struct.__RV_fmd* %fmd) #2 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  %2 = icmp eq %struct.__RV_fmd* %fmd, null
  %or.cond = or i1 %1, %2
  br i1 %or.cond, label %__RV_list_insert_fmd.exit.thread, label %3

; <label>:3                                       ; preds = %0
  %4 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 2
  %5 = load void ()** %4, align 8, !tbaa !22
  %6 = ptrtoint void ()* %5 to i64
  %7 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %8 = load i64* %7, align 8, !tbaa !26
  %9 = lshr i64 %6, 20
  %10 = xor i64 %9, %6
  %11 = lshr i64 %6, 12
  %12 = xor i64 %10, %11
  %13 = lshr i64 %12, 7
  %14 = xor i64 %13, %12
  %15 = lshr i64 %12, 4
  %16 = xor i64 %14, %15
  %17 = add i64 %8, -1
  %18 = and i64 %16, %17
  %19 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %20 = load i8*** %19, align 8, !tbaa !24
  %21 = getelementptr inbounds i8** %20, i64 %18
  %22 = bitcast i8** %21 to %struct.__RV_fmd**
  %23 = load i8** %21, align 8
  %24 = icmp eq i8* %23, null
  br i1 %24, label %.loopexit, label %.lr.ph.i.i.preheader

.lr.ph.i.i.preheader:                             ; preds = %3
  %cur.01.i.i = bitcast i8* %23 to %struct.__RV_fmd*
  br label %.lr.ph.i.i

; <label>:25                                      ; preds = %.lr.ph.i.i
  %cur.0.i.i = load %struct.__RV_fmd** %32, align 8
  %26 = icmp eq %struct.__RV_fmd* %cur.0.i.i, null
  br i1 %26, label %.loopexit, label %.lr.ph.i.i

.lr.ph.i.i:                                       ; preds = %.lr.ph.i.i.preheader, %25
  %27 = phi %struct.__RV_fmd** [ %32, %25 ], [ %22, %.lr.ph.i.i.preheader ]
  %28 = phi %struct.__RV_fmd* [ %cur.0.i.i, %25 ], [ %cur.01.i.i, %.lr.ph.i.i.preheader ]
  %29 = getelementptr inbounds %struct.__RV_fmd* %28, i64 0, i32 2
  %30 = load void ()** %29, align 8, !tbaa !22
  %31 = icmp ult void ()* %30, %5
  %32 = getelementptr inbounds %struct.__RV_fmd* %28, i64 0, i32 3
  br i1 %31, label %25, label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %.lr.ph.i.i
  %33 = icmp eq void ()* %30, %5
  br i1 %33, label %34, label %.loopexit

; <label>:34                                      ; preds = %__RV_list_find_fmd_ref.exit.i
  %35 = load %struct.__RV_fmd** %32, align 8, !tbaa !23
  %36 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 3
  store %struct.__RV_fmd* %35, %struct.__RV_fmd** %36, align 8, !tbaa !23
  store %struct.__RV_fmd* %fmd, %struct.__RV_fmd** %27, align 8, !tbaa !5
  %37 = icmp eq %struct.__RV_fmd* %28, null
  br i1 %37, label %__RV_list_insert_fmd.exit.thread, label %38

; <label>:38                                      ; preds = %34
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %28) #9
  %39 = bitcast %struct.__RV_fmd* %28 to i8*
  tail call void @free(i8* %39) #9
  br label %__RV_list_insert_fmd.exit.thread

.loopexit:                                        ; preds = %25, %__RV_list_find_fmd_ref.exit.i, %3
  %40 = phi %struct.__RV_fmd** [ %27, %__RV_list_find_fmd_ref.exit.i ], [ %22, %3 ], [ %32, %25 ]
  %41 = phi %struct.__RV_fmd* [ %28, %__RV_list_find_fmd_ref.exit.i ], [ null, %3 ], [ null, %25 ]
  %42 = getelementptr inbounds %struct.__RV_fmd* %fmd, i64 0, i32 3
  store %struct.__RV_fmd* %41, %struct.__RV_fmd** %42, align 8, !tbaa !23
  store %struct.__RV_fmd* %fmd, %struct.__RV_fmd** %40, align 8, !tbaa !5
  %43 = load i8*** %19, align 8, !tbaa !24
  %44 = getelementptr inbounds i8** %43, i64 %18
  %45 = bitcast i8** %44 to %struct.__RV_fmd**
  %46 = icmp eq %struct.__RV_fmd** %40, %45
  br i1 %46, label %47, label %54

; <label>:47                                      ; preds = %.loopexit
  %48 = load %struct.__RV_fmd** %42, align 8, !tbaa !23
  %49 = icmp eq %struct.__RV_fmd* %48, null
  br i1 %49, label %50, label %54

; <label>:50                                      ; preds = %47
  %51 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 2
  %52 = load i64* %51, align 8, !tbaa !27
  %53 = add i64 %52, 1
  store i64 %53, i64* %51, align 8, !tbaa !27
  br label %54

; <label>:54                                      ; preds = %50, %47, %.loopexit
  %55 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 3
  %56 = load i64* %55, align 8, !tbaa !28
  %57 = add i64 %56, 1
  store i64 %57, i64* %55, align 8, !tbaa !28
  tail call void @__RV_hashtbl_resize_fmd(%struct.__RV_hashtbl* %tbl)
  br label %__RV_list_insert_fmd.exit.thread

__RV_list_insert_fmd.exit.thread:                 ; preds = %38, %34, %54, %0
  %.0 = phi %struct.__RV_fmd* [ null, %0 ], [ %fmd, %54 ], [ %fmd, %34 ], [ %fmd, %38 ]
  ret %struct.__RV_fmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_hashtbl_resize_fmd(%struct.__RV_hashtbl* %tbl) #2 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %58, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 3
  %4 = load i64* %3, align 8, !tbaa !28
  %5 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 2
  %6 = load i64* %5, align 8, !tbaa !27
  %7 = mul i64 %6, 3
  %8 = icmp ugt i64 %4, %7
  br i1 %8, label %9, label %58

; <label>:9                                       ; preds = %2
  %10 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %11 = load i64* %10, align 8, !tbaa !26
  %12 = shl i64 %11, 1
  %13 = tail call noalias i8* @malloc(i64 32) #9
  %14 = bitcast i8* %13 to %struct.__RV_hashtbl*
  %15 = icmp eq i8* %13, null
  br i1 %15, label %__RV_hashtbl_transfer_fmds.exit, label %16

; <label>:16                                      ; preds = %9
  %17 = shl i64 %11, 4
  %18 = tail call noalias i8* @malloc(i64 %17) #9
  %19 = bitcast i8* %18 to i8**
  %20 = bitcast i8* %13 to i8***
  store i8** %19, i8*** %20, align 8, !tbaa !24
  %21 = icmp eq i8* %18, null
  br i1 %21, label %23, label %.preheader.i

.preheader.i:                                     ; preds = %16
  %22 = icmp eq i64 %12, 0
  br i1 %22, label %.preheader, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i
  tail call void @llvm.memset.p0i8.i64(i8* %18, i8 0, i64 %17, i32 8, i1 false) #9
  br label %.preheader

; <label>:23                                      ; preds = %16
  tail call void @free(i8* %13) #9
  br label %__RV_hashtbl_transfer_fmds.exit

.preheader:                                       ; preds = %.lr.ph.i, %.preheader.i
  %24 = getelementptr inbounds i8* %13, i64 8
  %25 = bitcast i8* %24 to i64*
  store i64 %12, i64* %25, align 8, !tbaa !26
  %26 = getelementptr inbounds i8* %13, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %26, i8 0, i64 16, i32 8, i1 false) #9
  %27 = icmp eq i64 %11, 0
  br i1 %27, label %._crit_edge5, label %.lr.ph4

.lr.ph4:                                          ; preds = %.preheader
  %28 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  br label %29

; <label>:29                                      ; preds = %.lr.ph4, %41
  %30 = phi i64 [ %11, %.lr.ph4 ], [ %42, %41 ]
  %i.0.i3 = phi i64 [ 0, %.lr.ph4 ], [ %43, %41 ]
  %31 = load i8*** %28, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %i.0.i3
  %33 = load i8** %32, align 8, !tbaa !5
  store i8* null, i8** %32, align 8, !tbaa !5
  %34 = icmp eq i8* %33, null
  br i1 %34, label %41, label %.lr.ph

.lr.ph:                                           ; preds = %29
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %36

; <label>:36                                      ; preds = %.lr.ph, %36
  %fmd.0.i2 = phi %struct.__RV_fmd* [ %35, %.lr.ph ], [ %38, %36 ]
  %37 = getelementptr inbounds %struct.__RV_fmd* %fmd.0.i2, i64 0, i32 3
  %38 = load %struct.__RV_fmd** %37, align 8, !tbaa !23
  store %struct.__RV_fmd* null, %struct.__RV_fmd** %37, align 8, !tbaa !23
  %39 = tail call %struct.__RV_fmd* @__RV_hashtbl_insert_fmd(%struct.__RV_hashtbl* %14, %struct.__RV_fmd* %fmd.0.i2) #9
  %40 = icmp eq %struct.__RV_fmd* %38, null
  br i1 %40, label %._crit_edge, label %36

._crit_edge:                                      ; preds = %36
  %.pre = load i64* %10, align 8, !tbaa !26
  br label %41

; <label>:41                                      ; preds = %._crit_edge, %29
  %42 = phi i64 [ %.pre, %._crit_edge ], [ %30, %29 ]
  %43 = add i64 %i.0.i3, 1
  %44 = icmp ult i64 %43, %42
  br i1 %44, label %29, label %._crit_edge5

._crit_edge5:                                     ; preds = %41, %.preheader
  %45 = bitcast i64* %5 to i8*
  call void @llvm.memset.p0i8.i64(i8* %45, i8 0, i64 16, i32 8, i1 false)
  br label %__RV_hashtbl_transfer_fmds.exit

__RV_hashtbl_transfer_fmds.exit:                  ; preds = %9, %23, %._crit_edge5
  %.0.i1 = phi %struct.__RV_hashtbl* [ %14, %._crit_edge5 ], [ %tbl, %23 ], [ %tbl, %9 ]
  %46 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %47 = load i8*** %46, align 8, !tbaa !24
  %48 = bitcast i8** %47 to i8*
  tail call void @free(i8* %48) #9
  %49 = getelementptr inbounds %struct.__RV_hashtbl* %.0.i1, i64 0, i32 0
  %50 = load i8*** %49, align 8, !tbaa !24
  store i8** %50, i8*** %46, align 8, !tbaa !24
  %51 = getelementptr inbounds %struct.__RV_hashtbl* %.0.i1, i64 0, i32 1
  %52 = bitcast i64* %51 to <2 x i64>*
  %53 = load <2 x i64>* %52, align 8, !tbaa !1
  %54 = bitcast i64* %10 to <2 x i64>*
  store <2 x i64> %53, <2 x i64>* %54, align 8, !tbaa !1
  %55 = getelementptr inbounds %struct.__RV_hashtbl* %.0.i1, i64 0, i32 3
  %56 = load i64* %55, align 8, !tbaa !28
  store i64 %56, i64* %3, align 8, !tbaa !28
  %57 = bitcast %struct.__RV_hashtbl* %.0.i1 to i8*
  tail call void @free(i8* %57) #9
  br label %58

; <label>:58                                      ; preds = %2, %0, %__RV_hashtbl_transfer_fmds.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd* @__RV_hashtbl_insert_fmd_func(%struct.__RV_hashtbl* %tbl, void ()* %func, i8 zeroext %capacity) #2 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %74, label %2

; <label>:2                                       ; preds = %0
  %3 = ptrtoint void ()* %func to i64
  %4 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %5 = load i64* %4, align 8, !tbaa !26
  %6 = lshr i64 %3, 20
  %7 = xor i64 %6, %3
  %8 = lshr i64 %3, 12
  %9 = xor i64 %7, %8
  %10 = lshr i64 %9, 7
  %11 = xor i64 %10, %9
  %12 = lshr i64 %9, 4
  %13 = xor i64 %11, %12
  %14 = add i64 %5, -1
  %15 = and i64 %14, %13
  %16 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %17 = load i8*** %16, align 8, !tbaa !24
  %18 = getelementptr inbounds i8** %17, i64 %15
  %19 = bitcast i8** %18 to %struct.__RV_fmd**
  %20 = load i8** %18, align 8
  %21 = icmp eq i8* %20, null
  br i1 %21, label %__RV_list_find_fmd_ref.exit.thread.i, label %.lr.ph.i.i.preheader

.lr.ph.i.i.preheader:                             ; preds = %2
  %cur.01.i.i = bitcast i8* %20 to %struct.__RV_fmd*
  br label %.lr.ph.i.i

; <label>:22                                      ; preds = %.lr.ph.i.i
  %cur.0.i.i = load %struct.__RV_fmd** %29, align 8
  %23 = icmp eq %struct.__RV_fmd* %cur.0.i.i, null
  br i1 %23, label %__RV_list_find_fmd_ref.exit.thread.i, label %.lr.ph.i.i

.lr.ph.i.i:                                       ; preds = %.lr.ph.i.i.preheader, %22
  %24 = phi %struct.__RV_fmd** [ %29, %22 ], [ %19, %.lr.ph.i.i.preheader ]
  %25 = phi %struct.__RV_fmd* [ %cur.0.i.i, %22 ], [ %cur.01.i.i, %.lr.ph.i.i.preheader ]
  %26 = getelementptr inbounds %struct.__RV_fmd* %25, i64 0, i32 2
  %27 = load void ()** %26, align 8, !tbaa !22
  %28 = icmp ult void ()* %27, %func
  %29 = getelementptr inbounds %struct.__RV_fmd* %25, i64 0, i32 3
  br i1 %28, label %22, label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %.lr.ph.i.i
  %30 = icmp eq void ()* %27, %func
  br i1 %30, label %53, label %__RV_list_find_fmd_ref.exit.thread.i

__RV_list_find_fmd_ref.exit.thread.i:             ; preds = %22, %__RV_list_find_fmd_ref.exit.i, %2
  %31 = phi %struct.__RV_fmd** [ %24, %__RV_list_find_fmd_ref.exit.i ], [ %19, %2 ], [ %29, %22 ]
  %32 = tail call noalias i8* @malloc(i64 32) #9
  %33 = bitcast i8* %32 to %struct.__RV_fmd*
  %34 = icmp eq i8* %32, null
  br i1 %34, label %56, label %35

; <label>:35                                      ; preds = %__RV_list_find_fmd_ref.exit.thread.i
  %36 = zext i8 %capacity to i64
  %37 = mul i64 %36, 24
  %38 = tail call noalias i8* @malloc(i64 %37) #9
  %39 = bitcast i8* %38 to %struct.__RV_fmd_pmd*
  %40 = bitcast i8* %32 to %struct.__RV_fmd_pmd**
  store %struct.__RV_fmd_pmd* %39, %struct.__RV_fmd_pmd** %40, align 8, !tbaa !19
  %41 = icmp eq i8* %38, null
  br i1 %41, label %47, label %.preheader.i.i

.preheader.i.i:                                   ; preds = %35
  %42 = icmp eq i8 %capacity, 0
  br i1 %42, label %._crit_edge.i.i, label %.lr.ph.i1.preheader.i

.lr.ph.i1.preheader.i:                            ; preds = %.preheader.i.i
  %43 = add i8 %capacity, -1
  %44 = zext i8 %43 to i64
  %45 = mul i64 %44, 24
  %46 = add i64 %45, 24
  tail call void @llvm.memset.p0i8.i64(i8* %38, i8 0, i64 %46, i32 8, i1 false) #9
  br label %._crit_edge.i.i

; <label>:47                                      ; preds = %35
  tail call void @free(i8* %32) #9
  br label %56

._crit_edge.i.i:                                  ; preds = %.lr.ph.i1.preheader.i, %.preheader.i.i
  %48 = getelementptr inbounds i8* %32, i64 8
  store i8 %capacity, i8* %48, align 1, !tbaa !21
  %49 = getelementptr inbounds i8* %32, i64 16
  %50 = bitcast i8* %49 to void ()**
  store void ()* %func, void ()** %50, align 8, !tbaa !22
  %51 = getelementptr inbounds i8* %32, i64 24
  %52 = bitcast i8* %51 to %struct.__RV_fmd**
  store %struct.__RV_fmd* null, %struct.__RV_fmd** %52, align 8, !tbaa !23
  br label %56

; <label>:53                                      ; preds = %__RV_list_find_fmd_ref.exit.i
  tail call void @__RV_fmd_resize_pmds(%struct.__RV_fmd* %25, i8 zeroext %capacity, i8 zeroext 0) #9
  %54 = load %struct.__RV_fmd** %24, align 8, !tbaa !5
  tail call void @__RV_fmd_resize_pmds(%struct.__RV_fmd* %54, i8 zeroext %capacity, i8 zeroext 0)
  %55 = load %struct.__RV_fmd** %24, align 8, !tbaa !5
  br label %74

; <label>:56                                      ; preds = %._crit_edge.i.i, %47, %__RV_list_find_fmd_ref.exit.thread.i
  %.0.i2.i = phi %struct.__RV_fmd* [ null, %47 ], [ %33, %._crit_edge.i.i ], [ null, %__RV_list_find_fmd_ref.exit.thread.i ]
  %57 = load %struct.__RV_fmd** %31, align 8, !tbaa !5
  %58 = getelementptr inbounds %struct.__RV_fmd* %.0.i2.i, i64 0, i32 3
  store %struct.__RV_fmd* %57, %struct.__RV_fmd** %58, align 8, !tbaa !23
  store %struct.__RV_fmd* %.0.i2.i, %struct.__RV_fmd** %31, align 8, !tbaa !5
  %59 = load i8*** %16, align 8, !tbaa !24
  %60 = getelementptr inbounds i8** %59, i64 %15
  %61 = bitcast i8** %60 to %struct.__RV_fmd**
  %62 = icmp eq %struct.__RV_fmd** %31, %61
  br i1 %62, label %63, label %70

; <label>:63                                      ; preds = %56
  %64 = load %struct.__RV_fmd** %58, align 8, !tbaa !23
  %65 = icmp eq %struct.__RV_fmd* %64, null
  br i1 %65, label %66, label %70

; <label>:66                                      ; preds = %63
  %67 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 2
  %68 = load i64* %67, align 8, !tbaa !27
  %69 = add i64 %68, 1
  store i64 %69, i64* %67, align 8, !tbaa !27
  br label %70

; <label>:70                                      ; preds = %66, %63, %56
  %71 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 3
  %72 = load i64* %71, align 8, !tbaa !28
  %73 = add i64 %72, 1
  store i64 %73, i64* %71, align 8, !tbaa !28
  tail call void @__RV_hashtbl_resize_fmd(%struct.__RV_hashtbl* %tbl)
  br label %74

; <label>:74                                      ; preds = %0, %70, %53
  %.0 = phi %struct.__RV_fmd* [ %.0.i2.i, %70 ], [ %55, %53 ], [ null, %0 ]
  ret %struct.__RV_fmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i32 @__RV_hashtbl_remove_fmd(%struct.__RV_hashtbl* %tbl, void ()* %func) #2 {
  %1 = icmp eq %struct.__RV_hashtbl* %tbl, null
  br i1 %1, label %__RV_list_remove_fmd.exit.thread, label %2

; <label>:2                                       ; preds = %0
  %3 = ptrtoint void ()* %func to i64
  %4 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 1
  %5 = load i64* %4, align 8, !tbaa !26
  %6 = lshr i64 %3, 20
  %7 = xor i64 %6, %3
  %8 = lshr i64 %3, 12
  %9 = xor i64 %7, %8
  %10 = lshr i64 %9, 7
  %11 = xor i64 %10, %9
  %12 = lshr i64 %9, 4
  %13 = xor i64 %11, %12
  %14 = add i64 %5, -1
  %15 = and i64 %14, %13
  %16 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 0
  %17 = load i8*** %16, align 8, !tbaa !24
  %18 = getelementptr inbounds i8** %17, i64 %15
  %19 = load i8** %18, align 8
  %20 = icmp eq i8* %19, null
  br i1 %20, label %__RV_list_remove_fmd.exit.thread, label %.lr.ph.i.i.preheader

.lr.ph.i.i.preheader:                             ; preds = %2
  %cur.01.i.i = bitcast i8* %19 to %struct.__RV_fmd*
  %21 = bitcast i8** %18 to %struct.__RV_fmd**
  br label %.lr.ph.i.i

; <label>:22                                      ; preds = %.lr.ph.i.i
  %cur.0.i.i = load %struct.__RV_fmd** %29, align 8
  %23 = icmp eq %struct.__RV_fmd* %cur.0.i.i, null
  br i1 %23, label %__RV_list_remove_fmd.exit.thread, label %.lr.ph.i.i

.lr.ph.i.i:                                       ; preds = %.lr.ph.i.i.preheader, %22
  %24 = phi %struct.__RV_fmd** [ %29, %22 ], [ %21, %.lr.ph.i.i.preheader ]
  %25 = phi %struct.__RV_fmd* [ %cur.0.i.i, %22 ], [ %cur.01.i.i, %.lr.ph.i.i.preheader ]
  %26 = getelementptr inbounds %struct.__RV_fmd* %25, i64 0, i32 2
  %27 = load void ()** %26, align 8, !tbaa !22
  %28 = icmp ult void ()* %27, %func
  %29 = getelementptr inbounds %struct.__RV_fmd* %25, i64 0, i32 3
  br i1 %28, label %22, label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %.lr.ph.i.i
  %30 = icmp eq void ()* %27, %func
  br i1 %30, label %31, label %__RV_list_remove_fmd.exit.thread

; <label>:31                                      ; preds = %__RV_list_find_fmd_ref.exit.i
  %32 = load %struct.__RV_fmd** %29, align 8, !tbaa !23
  store %struct.__RV_fmd* %32, %struct.__RV_fmd** %24, align 8, !tbaa !5
  %33 = icmp eq %struct.__RV_fmd* %25, null
  br i1 %33, label %36, label %34

; <label>:34                                      ; preds = %31
  tail call void @__RV_fmd_free_pmds(%struct.__RV_fmd* %25) #9
  %35 = bitcast %struct.__RV_fmd* %25 to i8*
  tail call void @free(i8* %35) #9
  br label %36

; <label>:36                                      ; preds = %31, %34
  %37 = load i8*** %16, align 8, !tbaa !24
  %38 = getelementptr inbounds i8** %37, i64 %15
  %39 = bitcast i8** %38 to %struct.__RV_fmd**
  %40 = icmp eq %struct.__RV_fmd** %24, %39
  br i1 %40, label %41, label %48

; <label>:41                                      ; preds = %36
  %42 = load %struct.__RV_fmd** %24, align 8, !tbaa !5
  %43 = icmp eq %struct.__RV_fmd* %42, null
  br i1 %43, label %44, label %48

; <label>:44                                      ; preds = %41
  %45 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 2
  %46 = load i64* %45, align 8, !tbaa !27
  %47 = add i64 %46, -1
  store i64 %47, i64* %45, align 8, !tbaa !27
  br label %48

; <label>:48                                      ; preds = %44, %41, %36
  %49 = getelementptr inbounds %struct.__RV_hashtbl* %tbl, i64 0, i32 3
  %50 = load i64* %49, align 8, !tbaa !28
  %51 = add i64 %50, -1
  store i64 %51, i64* %49, align 8, !tbaa !28
  br label %__RV_list_remove_fmd.exit.thread

__RV_list_remove_fmd.exit.thread:                 ; preds = %22, %2, %__RV_list_find_fmd_ref.exit.i, %0, %48
  %.0 = phi i32 [ 1, %48 ], [ 0, %0 ], [ 0, %__RV_list_find_fmd_ref.exit.i ], [ 0, %2 ], [ 0, %22 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define %struct.__RV_hashtbl* @__RV_hashtbl_transfer_fmds(%struct.__RV_hashtbl* %old_tbl, %struct.__RV_hashtbl* %new_tbl) #0 {
  %1 = icmp eq %struct.__RV_hashtbl* %new_tbl, null
  br i1 %1, label %26, label %2

; <label>:2                                       ; preds = %0
  %3 = icmp eq %struct.__RV_hashtbl* %old_tbl, null
  br i1 %3, label %26, label %.preheader

.preheader:                                       ; preds = %2
  %4 = getelementptr inbounds %struct.__RV_hashtbl* %old_tbl, i64 0, i32 1
  %5 = load i64* %4, align 8, !tbaa !26
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %._crit_edge4, label %.lr.ph3

.lr.ph3:                                          ; preds = %.preheader
  %7 = getelementptr inbounds %struct.__RV_hashtbl* %old_tbl, i64 0, i32 0
  br label %8

; <label>:8                                       ; preds = %.lr.ph3, %20
  %9 = phi i64 [ %5, %.lr.ph3 ], [ %21, %20 ]
  %i.02 = phi i64 [ 0, %.lr.ph3 ], [ %22, %20 ]
  %10 = load i8*** %7, align 8, !tbaa !24
  %11 = getelementptr inbounds i8** %10, i64 %i.02
  %12 = load i8** %11, align 8, !tbaa !5
  store i8* null, i8** %11, align 8, !tbaa !5
  %13 = icmp eq i8* %12, null
  br i1 %13, label %20, label %.lr.ph

.lr.ph:                                           ; preds = %8
  %14 = bitcast i8* %12 to %struct.__RV_fmd*
  br label %15

; <label>:15                                      ; preds = %.lr.ph, %15
  %fmd.01 = phi %struct.__RV_fmd* [ %14, %.lr.ph ], [ %17, %15 ]
  %16 = getelementptr inbounds %struct.__RV_fmd* %fmd.01, i64 0, i32 3
  %17 = load %struct.__RV_fmd** %16, align 8, !tbaa !23
  store %struct.__RV_fmd* null, %struct.__RV_fmd** %16, align 8, !tbaa !23
  %18 = tail call %struct.__RV_fmd* @__RV_hashtbl_insert_fmd(%struct.__RV_hashtbl* %new_tbl, %struct.__RV_fmd* %fmd.01)
  %19 = icmp eq %struct.__RV_fmd* %17, null
  br i1 %19, label %._crit_edge, label %15

._crit_edge:                                      ; preds = %15
  %.pre = load i64* %4, align 8, !tbaa !26
  br label %20

; <label>:20                                      ; preds = %._crit_edge, %8
  %21 = phi i64 [ %.pre, %._crit_edge ], [ %9, %8 ]
  %22 = add i64 %i.02, 1
  %23 = icmp ult i64 %22, %21
  br i1 %23, label %8, label %._crit_edge4

._crit_edge4:                                     ; preds = %20, %.preheader
  %24 = getelementptr inbounds %struct.__RV_hashtbl* %old_tbl, i64 0, i32 2
  %25 = bitcast i64* %24 to i8*
  call void @llvm.memset.p0i8.i64(i8* %25, i8 0, i64 16, i32 8, i1 false)
  br label %26

; <label>:26                                      ; preds = %2, %0, %._crit_edge4
  %.0 = phi %struct.__RV_hashtbl* [ %new_tbl, %._crit_edge4 ], [ %old_tbl, %0 ], [ %new_tbl, %2 ]
  ret %struct.__RV_hashtbl* %.0
}

; Function Attrs: nounwind uwtable
define %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd() #0 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %16

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_create.exit, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %15, label %.preheader.i

.preheader.i:                                     ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %12 = getelementptr inbounds i8* %4, i64 8
  %13 = bitcast i8* %12 to i64*
  store i64 1024, i64* %13, align 8, !tbaa !26
  %14 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %14, i8 0, i64 16, i32 8, i1 false) #9
  br label %__RV_hashtbl_create.exit

; <label>:15                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_create.exit

__RV_hashtbl_create.exit:                         ; preds = %3, %15, %.preheader.i
  %.0.i = phi %struct.__RV_hashtbl* [ null, %15 ], [ %5, %.preheader.i ], [ null, %3 ]
  store %struct.__RV_hashtbl* %.0.i, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %16

; <label>:16                                      ; preds = %__RV_hashtbl_create.exit, %0
  ret %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_hashtbl* @__RV_hashtbl_get_hashtbl_fmd() #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_ref_fmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_create.exit.i, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %15, label %.preheader.i.i

.preheader.i.i:                                   ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %12 = getelementptr inbounds i8* %4, i64 8
  %13 = bitcast i8* %12 to i64*
  store i64 1024, i64* %13, align 8, !tbaa !26
  %14 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %14, i8 0, i64 16, i32 8, i1 false) #9
  br label %__RV_hashtbl_create.exit.i

; <label>:15                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_create.exit.i

__RV_hashtbl_create.exit.i:                       ; preds = %15, %.preheader.i.i, %3
  %.0.i.i = phi %struct.__RV_hashtbl* [ null, %15 ], [ %5, %.preheader.i.i ], [ null, %3 ]
  store %struct.__RV_hashtbl* %.0.i.i, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_ref_fmd.exit

__RV_hashtbl_get_hashtbl_ref_fmd.exit:            ; preds = %0, %__RV_hashtbl_create.exit.i
  %16 = phi %struct.__RV_hashtbl* [ %1, %0 ], [ %.0.i.i, %__RV_hashtbl_create.exit.i ]
  ret %struct.__RV_hashtbl* %16
}

; Function Attrs: nounwind readonly uwtable
define i32 @__RV_sstrlen(i8* readonly %str) #6 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %.critedge, label %.lr.ph

.lr.ph:                                           ; preds = %0, %4
  %length.02 = phi i32 [ %5, %4 ], [ 0, %0 ]
  %.01 = phi i8* [ %6, %4 ], [ %str, %0 ]
  %2 = load i8* %.01, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %.critedge, label %4

; <label>:4                                       ; preds = %.lr.ph
  %5 = add nsw i32 %length.02, 1
  %6 = getelementptr inbounds i8* %.01, i64 1
  br label %.lr.ph

.critedge:                                        ; preds = %.lr.ph, %0
  %length.0.lcssa = phi i32 [ 0, %0 ], [ %length.02, %.lr.ph ]
  ret i32 %length.0.lcssa
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_create(i8** %ptra) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %17, label %__RV_trie_insert_pmd_ptr.exit

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit
  %18 = tail call i8* @mmap(i8* null, i64 134217728, i32 3, i32 16418, i32 -1, i64 0) #9
  %19 = icmp eq i8* %18, inttoptr (i64 -1 to i8*)
  br i1 %19, label %20, label %__RV_trie_create_secondary.exit.i

; <label>:20                                      ; preds = %17
  tail call void @__assert_fail(i8* getelementptr inbounds ([28 x i8]* @.str10, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 887, i8* getelementptr inbounds ([39 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create_secondary, i64 0, i64 0)) #12
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %17
  %21 = bitcast i8* %18 to %struct.__RV_pmd*
  store %struct.__RV_pmd* %21, %struct.__RV_pmd** %14, align 8, !tbaa !5
  br label %__RV_trie_insert_pmd_ptr.exit

__RV_trie_insert_pmd_ptr.exit:                    ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_create_secondary.exit.i
  %secondary_table.0.i = phi %struct.__RV_pmd* [ %21, %__RV_trie_create_secondary.exit.i ], [ %15, %__RV_trie_get_trie_pmd.exit ]
  %22 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 3
  store i8 1, i8* %22, align 1, !tbaa !10
  %23 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13
  ret %struct.__RV_pmd* %23
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_lookup(i8** %ptra) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %__RV_trie_find_pmd.exit, label %17

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit
  %18 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 3
  %19 = load i8* %18, align 1, !tbaa !10
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %__RV_trie_find_pmd.exit, label %21

; <label>:21                                      ; preds = %17
  %22 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13
  br label %__RV_trie_find_pmd.exit

__RV_trie_find_pmd.exit:                          ; preds = %__RV_trie_get_trie_pmd.exit, %17, %21
  %.0.i = phi %struct.__RV_pmd* [ %22, %21 ], [ null, %__RV_trie_get_trie_pmd.exit ], [ null, %17 ]
  ret %struct.__RV_pmd* %.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_tbl_print(i8** %ptra, i8* %ptr_name) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit.i

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %0
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %__RV_pmd_tbl_lookup.exit.thread, label %17

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit.i
  %18 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 3
  %19 = load i8* %18, align 1, !tbaa !10
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %__RV_pmd_tbl_lookup.exit.thread, label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %17
  %21 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13
  %22 = icmp eq %struct.__RV_pmd* %21, null
  br i1 %22, label %__RV_pmd_tbl_lookup.exit.thread, label %24

__RV_pmd_tbl_lookup.exit.thread:                  ; preds = %17, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_lookup.exit
  %23 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([43 x i8]* @.str11, i64 0, i64 0), i8* %ptr_name, i8** %ptra) #9
  br label %40

; <label>:24                                      ; preds = %__RV_pmd_tbl_lookup.exit
  %25 = getelementptr inbounds %struct.__RV_pmd* %21, i64 0, i32 0
  %26 = load i8** %25, align 8, !tbaa !13
  %27 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 1
  %28 = load i8** %27, align 8, !tbaa !14
  %29 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([49 x i8]* @.str12, i64 0, i64 0), i8* %ptr_name, i8** %ptra, i8* %26, i8* %28) #9
  %30 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 2
  %31 = load %struct.__RV_stat_node** %30, align 8, !tbaa !12
  %32 = icmp eq %struct.__RV_stat_node* %31, null
  br i1 %32, label %33, label %34

; <label>:33                                      ; preds = %24
  %puts = tail call i32 @puts(i8* getelementptr inbounds ([7 x i8]* @str71, i64 0, i64 0)) #9
  br label %40

; <label>:34                                      ; preds = %24
  %35 = getelementptr inbounds %struct.__RV_stat_node* %31, i64 0, i32 0
  %36 = load i32* %35, align 4, !tbaa !9
  %37 = getelementptr inbounds %struct.__RV_stat_node* %31, i64 0, i32 1
  %38 = load i64* %37, align 8, !tbaa !7
  %39 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str5, i64 0, i64 0), i32 %36, i64 %38) #9
  br label %40

; <label>:40                                      ; preds = %33, %34, %__RV_pmd_tbl_lookup.exit.thread
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %snda, i8* %base, i8* %bound) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %17, label %__RV_trie_insert_pmd_ptr.exit

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit
  %18 = tail call i8* @mmap(i8* null, i64 134217728, i32 3, i32 16418, i32 -1, i64 0) #9
  %19 = icmp eq i8* %18, inttoptr (i64 -1 to i8*)
  br i1 %19, label %20, label %__RV_trie_create_secondary.exit.i

; <label>:20                                      ; preds = %17
  tail call void @__assert_fail(i8* getelementptr inbounds ([28 x i8]* @.str10, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 887, i8* getelementptr inbounds ([39 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create_secondary, i64 0, i64 0)) #12
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %17
  %21 = bitcast i8* %18 to %struct.__RV_pmd*
  store %struct.__RV_pmd* %21, %struct.__RV_pmd** %14, align 8, !tbaa !5
  br label %__RV_trie_insert_pmd_ptr.exit

__RV_trie_insert_pmd_ptr.exit:                    ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_create_secondary.exit.i
  %secondary_table.0.i = phi %struct.__RV_pmd* [ %21, %__RV_trie_create_secondary.exit.i ], [ %15, %__RV_trie_get_trie_pmd.exit ]
  %22 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 3
  store i8 1, i8* %22, align 1, !tbaa !10
  %23 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13
  %24 = icmp eq %struct.__RV_pmd* %23, null
  br i1 %24, label %__RV_pmd_c_snda.exit, label %25

; <label>:25                                      ; preds = %__RV_trie_insert_pmd_ptr.exit
  %26 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 2
  %27 = load %struct.__RV_stat_node** %26, align 8, !tbaa !12
  %28 = icmp eq %struct.__RV_stat_node* %27, %snda
  br i1 %28, label %__RV_pmd_c_snda.exit, label %29

; <label>:29                                      ; preds = %25
  %30 = icmp eq %struct.__RV_stat_node* %27, null
  br i1 %30, label %__RV_pmd_dc_snda.exit.i, label %31

; <label>:31                                      ; preds = %29
  %32 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 1
  %33 = load i64* %32, align 8, !tbaa !7
  switch i64 %33, label %34 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:34                                      ; preds = %31
  %35 = add i64 %33, -1
  store i64 %35, i64* %32, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %31
  %36 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 0
  %37 = load i32* %36, align 4, !tbaa !9
  %38 = icmp eq i32 %37, 4
  %39 = bitcast %struct.__RV_stat_node* %27 to i8*
  tail call void @free(i8* %39) #9
  br i1 %38, label %40, label %__RV_pmd_dc_snda.exit.i

; <label>:40                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %41 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %42 = getelementptr inbounds %struct.__RV_pmd* %23, i64 0, i32 0
  %43 = load i8** %42, align 8, !tbaa !13
  %44 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 1
  %45 = load i8** %44, align 8, !tbaa !14
  %46 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %41, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %43, i8* %45) #11
  %47 = load i64* @__RV_error_count, align 8, !tbaa !1
  %48 = add i64 %47, 1
  store i64 %48, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %40, %__RV_stat_node_dec.exit.i.i, %34, %31, %29
  store %struct.__RV_stat_node* %snda, %struct.__RV_stat_node** %26, align 8, !tbaa !12
  %49 = icmp eq %struct.__RV_stat_node* %snda, null
  br i1 %49, label %__RV_pmd_c_snda.exit, label %50

; <label>:50                                      ; preds = %__RV_pmd_dc_snda.exit.i
  %51 = getelementptr inbounds %struct.__RV_stat_node* %snda, i64 0, i32 1
  %52 = load i64* %51, align 8, !tbaa !7
  %53 = add i64 %52, 1
  store i64 %53, i64* %51, align 8, !tbaa !7
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %__RV_trie_insert_pmd_ptr.exit, %25, %__RV_pmd_dc_snda.exit.i, %50
  %54 = getelementptr inbounds %struct.__RV_pmd* %23, i64 0, i32 0
  store i8* %base, i8** %54, align 8, !tbaa !13
  %55 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 1
  store i8* %bound, i8** %55, align 8, !tbaa !14
  ret %struct.__RV_pmd* %23
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_pmd_tbl_update_sa_ret(i8** %ptra, %struct.__RV_stat_node* %snda, i8* %base, i8* %bound, i8* readnone %ret) #2 {
  %1 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %snda, i8* %base, i8* %bound)
  ret i8* %ret
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_ns(i8** %ptra, i32 %stat, i8* %base, i8* %bound) #2 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 %stat, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 0, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %.0.i, i8* %base, i8* %bound)
  ret %struct.__RV_pmd* %8
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_pmd(i8** %ptra, %struct.__RV_pmd* readonly %pmd) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %2, label %4

; <label>:2                                       ; preds = %0
  %3 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* null, i8* null, i8* null)
  br label %12

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !13
  %9 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %10 = load i8** %9, align 8, !tbaa !14
  %11 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %6, i8* %8, i8* %10)
  br label %12

; <label>:12                                      ; preds = %4, %2
  %.0 = phi %struct.__RV_pmd* [ %3, %2 ], [ %11, %4 ]
  ret %struct.__RV_pmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_pmd_tbl_update_pmd_ret(i8** %ptra, %struct.__RV_pmd* readonly %pmd, i8* readnone %ret) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %2, label %4

; <label>:2                                       ; preds = %0
  %3 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* null, i8* null, i8* null) #9
  br label %__RV_pmd_tbl_update_pmd.exit

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !13
  %9 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %10 = load i8** %9, align 8, !tbaa !14
  %11 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %6, i8* %8, i8* %10) #9
  br label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %2, %4
  ret i8* %ret
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_fpmd(i8** %ptra, %struct.__RV_fmd_pmd* readonly %fpmd) #2 {
  %1 = icmp eq %struct.__RV_fmd_pmd* %fpmd, null
  br i1 %1, label %2, label %4

; <label>:2                                       ; preds = %0
  %3 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* null, i8* null, i8* null)
  br label %12

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !15
  %7 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !17
  %9 = getelementptr inbounds %struct.__RV_fmd_pmd* %fpmd, i64 0, i32 1
  %10 = load i8** %9, align 8, !tbaa !18
  %11 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %6, i8* %8, i8* %10)
  br label %12

; <label>:12                                      ; preds = %4, %2
  %.0 = phi %struct.__RV_pmd* [ %3, %2 ], [ %11, %4 ]
  ret %struct.__RV_pmd* %.0
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_ptr(i8** %ptra, i8** %ptra1) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit.i

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %0
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i.i ]
  %9 = ptrtoint i8** %ptra1 to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %__RV_pmd_tbl_lookup.exit.thread, label %17

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit.i
  %18 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 3
  %19 = load i8* %18, align 1, !tbaa !10
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %__RV_pmd_tbl_lookup.exit.thread, label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %17
  %21 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13
  %22 = icmp eq %struct.__RV_pmd* %21, null
  br i1 %22, label %__RV_pmd_tbl_lookup.exit.thread, label %24

__RV_pmd_tbl_lookup.exit.thread:                  ; preds = %17, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_lookup.exit
  %23 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* null, i8* null, i8* null) #9
  br label %__RV_pmd_tbl_update_pmd.exit

; <label>:24                                      ; preds = %__RV_pmd_tbl_lookup.exit
  %25 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 2
  %26 = load %struct.__RV_stat_node** %25, align 8, !tbaa !12
  %27 = getelementptr inbounds %struct.__RV_pmd* %21, i64 0, i32 0
  %28 = load i8** %27, align 8, !tbaa !13
  %29 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 1
  %30 = load i8** %29, align 8, !tbaa !14
  %31 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %ptra, %struct.__RV_stat_node* %26, i8* %28, i8* %30) #9
  br label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %__RV_pmd_tbl_lookup.exit.thread, %24
  %.0.i = phi %struct.__RV_pmd* [ %23, %__RV_pmd_tbl_lookup.exit.thread ], [ %31, %24 ]
  ret %struct.__RV_pmd* %.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_pmd_tbl_update_ptr_ret(i8** %ptra, i8** %ptra1, i8* readnone %ret) #2 {
  %1 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_ptr(i8** %ptra, i8** %ptra1)
  ret i8* %ret
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_null(i8** %ptra) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %17, label %__RV_trie_insert_pmd_ptr.exit

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit
  %18 = tail call i8* @mmap(i8* null, i64 134217728, i32 3, i32 16418, i32 -1, i64 0) #9
  %19 = icmp eq i8* %18, inttoptr (i64 -1 to i8*)
  br i1 %19, label %20, label %__RV_trie_create_secondary.exit.i

; <label>:20                                      ; preds = %17
  tail call void @__assert_fail(i8* getelementptr inbounds ([28 x i8]* @.str10, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 887, i8* getelementptr inbounds ([39 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create_secondary, i64 0, i64 0)) #12
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %17
  %21 = bitcast i8* %18 to %struct.__RV_pmd*
  store %struct.__RV_pmd* %21, %struct.__RV_pmd** %14, align 8, !tbaa !5
  br label %__RV_trie_insert_pmd_ptr.exit

__RV_trie_insert_pmd_ptr.exit:                    ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_create_secondary.exit.i
  %secondary_table.0.i = phi %struct.__RV_pmd* [ %21, %__RV_trie_create_secondary.exit.i ], [ %15, %__RV_trie_get_trie_pmd.exit ]
  %22 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 3
  store i8 1, i8* %22, align 1, !tbaa !10
  %23 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13
  %24 = icmp eq %struct.__RV_pmd* %23, null
  br i1 %24, label %__RV_pmd_set_null.exit, label %25

; <label>:25                                      ; preds = %__RV_trie_insert_pmd_ptr.exit
  %26 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 2
  %27 = load %struct.__RV_stat_node** %26, align 8, !tbaa !12
  %28 = icmp eq %struct.__RV_stat_node* %27, null
  br i1 %28, label %__RV_pmd_dc_snda.exit.i, label %29

; <label>:29                                      ; preds = %25
  %30 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 1
  %31 = load i64* %30, align 8, !tbaa !7
  switch i64 %31, label %32 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:32                                      ; preds = %29
  %33 = add i64 %31, -1
  store i64 %33, i64* %30, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %29
  %34 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 0
  %35 = load i32* %34, align 4, !tbaa !9
  %36 = icmp eq i32 %35, 4
  %37 = bitcast %struct.__RV_stat_node* %27 to i8*
  tail call void @free(i8* %37) #9
  br i1 %36, label %38, label %__RV_pmd_dc_snda.exit.i

; <label>:38                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %39 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %40 = getelementptr inbounds %struct.__RV_pmd* %23, i64 0, i32 0
  %41 = load i8** %40, align 8, !tbaa !13
  %42 = getelementptr inbounds %struct.__RV_pmd* %secondary_table.0.i, i64 %13, i32 1
  %43 = load i8** %42, align 8, !tbaa !14
  %44 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %39, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %41, i8* %43) #11
  %45 = load i64* @__RV_error_count, align 8, !tbaa !1
  %46 = add i64 %45, 1
  store i64 %46, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %38, %__RV_stat_node_dec.exit.i.i, %32, %29, %25
  %47 = bitcast %struct.__RV_pmd* %23 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %47, i8 0, i64 24, i32 8, i1 false) #9
  %48 = load i8* %22, align 1, !tbaa !10
  %49 = icmp eq i8 %48, 0
  br i1 %49, label %50, label %__RV_pmd_set_null.exit

; <label>:50                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %22, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_trie_insert_pmd_ptr.exit, %__RV_pmd_dc_snda.exit.i, %50
  ret %struct.__RV_pmd* %23
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_tbl_remove(i8** %ptra) #2 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = ptrtoint i8** %ptra to i64
  %10 = lshr i64 %9, 25
  %11 = and i64 %10, 8388607
  %12 = lshr i64 %9, 3
  %13 = and i64 %12, 4194303
  %14 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %11
  %15 = load %struct.__RV_pmd** %14, align 8, !tbaa !5
  %16 = icmp eq %struct.__RV_pmd* %15, null
  br i1 %16, label %__RV_trie_remove_pmd.exit, label %17

; <label>:17                                      ; preds = %__RV_trie_get_trie_pmd.exit
  %18 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 3
  %19 = load i8* %18, align 1, !tbaa !10
  %20 = icmp eq i8 %19, 0
  br i1 %20, label %__RV_trie_remove_pmd.exit, label %__RV_trie_find_pmd.exit.i

__RV_trie_find_pmd.exit.i:                        ; preds = %17
  %21 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13
  %22 = icmp eq %struct.__RV_pmd* %21, null
  br i1 %22, label %__RV_trie_remove_pmd.exit, label %23

; <label>:23                                      ; preds = %__RV_trie_find_pmd.exit.i
  %24 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 2
  %25 = load %struct.__RV_stat_node** %24, align 8, !tbaa !12
  %26 = icmp eq %struct.__RV_stat_node* %25, null
  br i1 %26, label %__RV_pmd_dc_snda.exit.i.i, label %27

; <label>:27                                      ; preds = %23
  %28 = getelementptr inbounds %struct.__RV_stat_node* %25, i64 0, i32 1
  %29 = load i64* %28, align 8, !tbaa !7
  switch i64 %29, label %30 [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:30                                      ; preds = %27
  %31 = add i64 %29, -1
  store i64 %31, i64* %28, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %27
  %32 = getelementptr inbounds %struct.__RV_stat_node* %25, i64 0, i32 0
  %33 = load i32* %32, align 4, !tbaa !9
  %34 = icmp eq i32 %33, 4
  %35 = bitcast %struct.__RV_stat_node* %25 to i8*
  tail call void @free(i8* %35) #9
  br i1 %34, label %36, label %__RV_pmd_dc_snda.exit.i.i

; <label>:36                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %37 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %38 = getelementptr inbounds %struct.__RV_pmd* %21, i64 0, i32 0
  %39 = load i8** %38, align 8, !tbaa !13
  %40 = getelementptr inbounds %struct.__RV_pmd* %15, i64 %13, i32 1
  %41 = load i8** %40, align 8, !tbaa !14
  %42 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %37, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %39, i8* %41) #11
  %43 = load i64* @__RV_error_count, align 8, !tbaa !1
  %44 = add i64 %43, 1
  store i64 %44, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %36, %__RV_stat_node_dec.exit.i.i.i, %30, %27, %23
  %45 = bitcast %struct.__RV_pmd* %21 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %45, i8 0, i64 24, i32 8, i1 false) #9
  %46 = load i8* %18, align 1, !tbaa !10
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %48, label %__RV_pmd_set_null.exit.i

; <label>:48                                      ; preds = %__RV_pmd_dc_snda.exit.i.i
  store i8 1, i8* %18, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit.i

__RV_pmd_set_null.exit.i:                         ; preds = %48, %__RV_pmd_dc_snda.exit.i.i
  store i8 0, i8* %18, align 1, !tbaa !10
  br label %__RV_trie_remove_pmd.exit

__RV_trie_remove_pmd.exit:                        ; preds = %__RV_trie_get_trie_pmd.exit, %17, %__RV_trie_find_pmd.exit.i, %__RV_pmd_set_null.exit.i
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_pmd_tbl_remove_pa(i8** %array, i64 %size) #0 {
  %1 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_pmd** %1, null
  br i1 %2, label %3, label %__RV_trie_get_trie_pmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*)
  br i1 %5, label %6, label %__RV_trie_create.exit.i.i

; <label>:6                                       ; preds = %3
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %3
  %7 = bitcast i8* %4 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %7, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %0, %__RV_trie_create.exit.i.i
  %8 = phi %struct.__RV_pmd** [ %1, %0 ], [ %7, %__RV_trie_create.exit.i.i ]
  %9 = icmp eq i64 %size, 0
  br i1 %9, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_remove_pmd.exit
  %i.01 = phi i64 [ %51, %__RV_trie_remove_pmd.exit ], [ 0, %__RV_trie_get_trie_pmd.exit ]
  %10 = getelementptr inbounds i8** %array, i64 %i.01
  %11 = ptrtoint i8** %10 to i64
  %12 = lshr i64 %11, 25
  %13 = and i64 %12, 8388607
  %14 = lshr i64 %11, 3
  %15 = and i64 %14, 4194303
  %16 = getelementptr inbounds %struct.__RV_pmd** %8, i64 %13
  %17 = load %struct.__RV_pmd** %16, align 8, !tbaa !5
  %18 = icmp eq %struct.__RV_pmd* %17, null
  br i1 %18, label %__RV_trie_remove_pmd.exit, label %19

; <label>:19                                      ; preds = %.lr.ph
  %20 = getelementptr inbounds %struct.__RV_pmd* %17, i64 %15, i32 3
  %21 = load i8* %20, align 1, !tbaa !10
  %22 = icmp eq i8 %21, 0
  br i1 %22, label %__RV_trie_remove_pmd.exit, label %__RV_trie_find_pmd.exit.i

__RV_trie_find_pmd.exit.i:                        ; preds = %19
  %23 = getelementptr inbounds %struct.__RV_pmd* %17, i64 %15
  %24 = icmp eq %struct.__RV_pmd* %23, null
  br i1 %24, label %__RV_trie_remove_pmd.exit, label %25

; <label>:25                                      ; preds = %__RV_trie_find_pmd.exit.i
  %26 = getelementptr inbounds %struct.__RV_pmd* %17, i64 %15, i32 2
  %27 = load %struct.__RV_stat_node** %26, align 8, !tbaa !12
  %28 = icmp eq %struct.__RV_stat_node* %27, null
  br i1 %28, label %__RV_pmd_dc_snda.exit.i.i, label %29

; <label>:29                                      ; preds = %25
  %30 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 1
  %31 = load i64* %30, align 8, !tbaa !7
  switch i64 %31, label %32 [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:32                                      ; preds = %29
  %33 = add i64 %31, -1
  store i64 %33, i64* %30, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %29
  %34 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 0
  %35 = load i32* %34, align 4, !tbaa !9
  %36 = icmp eq i32 %35, 4
  %37 = bitcast %struct.__RV_stat_node* %27 to i8*
  tail call void @free(i8* %37) #9
  br i1 %36, label %38, label %__RV_pmd_dc_snda.exit.i.i

; <label>:38                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %39 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %40 = getelementptr inbounds %struct.__RV_pmd* %23, i64 0, i32 0
  %41 = load i8** %40, align 8, !tbaa !13
  %42 = getelementptr inbounds %struct.__RV_pmd* %17, i64 %15, i32 1
  %43 = load i8** %42, align 8, !tbaa !14
  %44 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %39, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %41, i8* %43) #11
  %45 = load i64* @__RV_error_count, align 8, !tbaa !1
  %46 = add i64 %45, 1
  store i64 %46, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %38, %__RV_stat_node_dec.exit.i.i.i, %32, %29, %25
  %47 = bitcast %struct.__RV_pmd* %23 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %47, i8 0, i64 24, i32 8, i1 false) #9
  %48 = load i8* %20, align 1, !tbaa !10
  %49 = icmp eq i8 %48, 0
  br i1 %49, label %50, label %__RV_pmd_set_null.exit.i

; <label>:50                                      ; preds = %__RV_pmd_dc_snda.exit.i.i
  store i8 1, i8* %20, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit.i

__RV_pmd_set_null.exit.i:                         ; preds = %50, %__RV_pmd_dc_snda.exit.i.i
  store i8 0, i8* %20, align 1, !tbaa !10
  br label %__RV_trie_remove_pmd.exit

__RV_trie_remove_pmd.exit:                        ; preds = %.lr.ph, %19, %__RV_trie_find_pmd.exit.i, %__RV_pmd_set_null.exit.i
  %51 = add i64 %i.01, 1
  %exitcond = icmp eq i64 %51, %size
  br i1 %exitcond, label %._crit_edge, label %.lr.ph

._crit_edge:                                      ; preds = %__RV_trie_remove_pmd.exit, %__RV_trie_get_trie_pmd.exit
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_pmd_var_remove_pa(%struct.__RV_pmd* %array, i64 %size) #0 {
  %1 = icmp eq i64 %size, 0
  br i1 %1, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %0, %__RV_pmd_set_null.exit
  %i.01 = phi i64 [ %31, %__RV_pmd_set_null.exit ], [ 0, %0 ]
  %2 = getelementptr inbounds %struct.__RV_pmd* %array, i64 %i.01
  %3 = icmp eq %struct.__RV_pmd* %2, null
  br i1 %3, label %__RV_pmd_set_null.exit, label %4

; <label>:4                                       ; preds = %.lr.ph
  %5 = getelementptr inbounds %struct.__RV_pmd* %array, i64 %i.01, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %__RV_pmd_dc_snda.exit.i, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %10 = load i64* %9, align 8, !tbaa !7
  switch i64 %10, label %11 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:11                                      ; preds = %8
  %12 = add i64 %10, -1
  store i64 %12, i64* %9, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %14 = load i32* %13, align 4, !tbaa !9
  %15 = icmp eq i32 %14, 4
  %16 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %16) #9
  br i1 %15, label %17, label %__RV_pmd_dc_snda.exit.i

; <label>:17                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %18 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %19 = getelementptr inbounds %struct.__RV_pmd* %2, i64 0, i32 0
  %20 = load i8** %19, align 8, !tbaa !13
  %21 = getelementptr inbounds %struct.__RV_pmd* %array, i64 %i.01, i32 1
  %22 = load i8** %21, align 8, !tbaa !14
  %23 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %18, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %20, i8* %22) #11
  %24 = load i64* @__RV_error_count, align 8, !tbaa !1
  %25 = add i64 %24, 1
  store i64 %25, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %17, %__RV_stat_node_dec.exit.i.i, %11, %8, %4
  %26 = getelementptr inbounds %struct.__RV_pmd* %array, i64 %i.01, i32 3
  %27 = bitcast %struct.__RV_pmd* %2 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %27, i8 0, i64 24, i32 8, i1 false) #9
  %28 = load i8* %26, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 0
  br i1 %29, label %30, label %__RV_pmd_set_null.exit

; <label>:30                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %26, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %.lr.ph, %__RV_pmd_dc_snda.exit.i, %30
  %31 = add i64 %i.01, 1
  %exitcond = icmp eq i64 %31, %size
  br i1 %exitcond, label %._crit_edge, label %.lr.ph

._crit_edge:                                      ; preds = %__RV_pmd_set_null.exit, %0
  ret void
}

; Function Attrs: nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_argv(i32 %argc, i8*** %argv_addr, i8** %argv) #0 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 0, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = icmp sgt i32 %argc, 0
  br i1 %8, label %.lr.ph4, label %._crit_edge

.lr.ph4:                                          ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %9 = getelementptr inbounds i8** %argv, i64 %indvars.iv
  %10 = load i8** %9, align 8, !tbaa !5
  %11 = icmp eq i8* %10, null
  br i1 %11, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %.lr.ph4
  %12 = load i8* %10, align 1, !tbaa !29
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %15, %.lr.ph.i ], [ %10, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %14, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %14 = add nsw i32 %length.02.i1, 1
  %15 = getelementptr inbounds i8* %.01.i2, i64 1
  %16 = load i8* %15, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = sext i32 %14 to i64
  %phitmp6 = add i64 %phitmp, 1
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %.lr.ph4
  %length.0.lcssa.i = phi i64 [ 1, %.lr.ph4 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp6, %__RV_sstrlen.exit.loopexit ]
  %18 = getelementptr inbounds i8* %10, i64 %length.0.lcssa.i
  %19 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %9, %struct.__RV_stat_node* %.0.i, i8* %10, i8* %18)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32
  %exitcond = icmp eq i32 %lftr.wideiv, %argc
  br i1 %exitcond, label %._crit_edge, label %.lr.ph4

._crit_edge:                                      ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %20 = bitcast i8*** %argv_addr to i8**
  %21 = bitcast i8** %argv to i8*
  %22 = sext i32 %argc to i64
  %23 = getelementptr inbounds i8** %argv, i64 %22
  %24 = bitcast i8** %23 to i8*
  %25 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %20, %struct.__RV_stat_node* %.0.i, i8* %21, i8* %24)
  ret %struct.__RV_pmd* %25
}

; Function Attrs: nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_var_update_argv(i32 %argc, %struct.__RV_pmd* %argv_pmd, i8** %argv) #0 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 0, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = icmp sgt i32 %argc, 0
  br i1 %8, label %.lr.ph4, label %._crit_edge

.lr.ph4:                                          ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %9 = getelementptr inbounds i8** %argv, i64 %indvars.iv
  %10 = load i8** %9, align 8, !tbaa !5
  %11 = icmp eq i8* %10, null
  br i1 %11, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %.lr.ph4
  %12 = load i8* %10, align 1, !tbaa !29
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %15, %.lr.ph.i ], [ %10, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %14, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %14 = add nsw i32 %length.02.i1, 1
  %15 = getelementptr inbounds i8* %.01.i2, i64 1
  %16 = load i8* %15, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = sext i32 %14 to i64
  %phitmp6 = add i64 %phitmp, 1
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %.lr.ph4
  %length.0.lcssa.i = phi i64 [ 1, %.lr.ph4 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp6, %__RV_sstrlen.exit.loopexit ]
  %18 = getelementptr inbounds i8* %10, i64 %length.0.lcssa.i
  %19 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %9, %struct.__RV_stat_node* %.0.i, i8* %10, i8* %18)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32
  %exitcond = icmp eq i32 %lftr.wideiv, %argc
  br i1 %exitcond, label %._crit_edge, label %.lr.ph4

._crit_edge:                                      ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %20 = bitcast i8** %argv to i8*
  %21 = sext i32 %argc to i64
  %22 = getelementptr inbounds i8** %argv, i64 %21
  %23 = bitcast i8** %22 to i8*
  %24 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %argv_pmd, %struct.__RV_stat_node* %.0.i, i32 0, i8* %20, i8* %23)
  ret %struct.__RV_pmd* %24
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_tbl_remove_argv(i32 %argc, i8*** %argv_addr, i8** %argv) #2 {
  %1 = sext i32 %argc to i64
  tail call void @__RV_pmd_tbl_remove_pa(i8** %argv, i64 %1)
  %2 = bitcast i8*** %argv_addr to i8**
  tail call void @__RV_pmd_tbl_remove(i8** %2)
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_pmd_var_remove_argv(i32 %argc, %struct.__RV_pmd* %argv_pmd, i8** %argv) #2 {
  %1 = sext i32 %argc to i64
  tail call void @__RV_pmd_tbl_remove_pa(i8** %argv, i64 %1)
  %2 = icmp eq %struct.__RV_pmd* %argv_pmd, null
  br i1 %2, label %__RV_pmd_set_null.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = getelementptr inbounds %struct.__RV_pmd* %argv_pmd, i64 0, i32 2
  %5 = load %struct.__RV_stat_node** %4, align 8, !tbaa !12
  %6 = icmp eq %struct.__RV_stat_node* %5, null
  br i1 %6, label %__RV_pmd_dc_snda.exit.i, label %7

; <label>:7                                       ; preds = %3
  %8 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 1
  %9 = load i64* %8, align 8, !tbaa !7
  switch i64 %9, label %10 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:10                                      ; preds = %7
  %11 = add i64 %9, -1
  store i64 %11, i64* %8, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %7
  %12 = getelementptr inbounds %struct.__RV_stat_node* %5, i64 0, i32 0
  %13 = load i32* %12, align 4, !tbaa !9
  %14 = icmp eq i32 %13, 4
  %15 = bitcast %struct.__RV_stat_node* %5 to i8*
  tail call void @free(i8* %15) #9
  br i1 %14, label %16, label %__RV_pmd_dc_snda.exit.i

; <label>:16                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %17 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %18 = getelementptr inbounds %struct.__RV_pmd* %argv_pmd, i64 0, i32 0
  %19 = load i8** %18, align 8, !tbaa !13
  %20 = getelementptr inbounds %struct.__RV_pmd* %argv_pmd, i64 0, i32 1
  %21 = load i8** %20, align 8, !tbaa !14
  %22 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %17, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %19, i8* %21) #11
  %23 = load i64* @__RV_error_count, align 8, !tbaa !1
  %24 = add i64 %23, 1
  store i64 %24, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %16, %__RV_stat_node_dec.exit.i.i, %10, %7, %3
  %25 = getelementptr inbounds %struct.__RV_pmd* %argv_pmd, i64 0, i32 3
  %26 = bitcast %struct.__RV_pmd* %argv_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %26, i8 0, i64 24, i32 8, i1 false) #9
  %27 = load i8* %25, align 1, !tbaa !10
  %28 = icmp eq i8 %27, 0
  br i1 %28, label %29, label %__RV_pmd_set_null.exit

; <label>:29                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %25, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %0, %__RV_pmd_dc_snda.exit.i, %29
  ret void
}

; Function Attrs: nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_tbl_update_envp(i8*** %envp_addr, i8** %envp) #0 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 0, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = load i8** %envp, align 8, !tbaa !5
  %9 = icmp eq i8* %8, null
  br i1 %9, label %23, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %10 = phi i8* [ %21, %__RV_sstrlen.exit ], [ %8, %__RV_stat_node_create.exit ]
  %11 = phi i8** [ %20, %__RV_sstrlen.exit ], [ %envp, %__RV_stat_node_create.exit ]
  %12 = load i8* %10, align 1, !tbaa !29
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i3 = phi i8* [ %15, %.lr.ph.i ], [ %10, %.lr.ph.i.preheader ]
  %length.02.i2 = phi i32 [ %14, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %14 = add nsw i32 %length.02.i2, 1
  %15 = getelementptr inbounds i8* %.01.i3, i64 1
  %16 = load i8* %15, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %.lr.ph.i.__RV_sstrlen.exit_crit_edge, label %.lr.ph.i

.lr.ph.i.__RV_sstrlen.exit_crit_edge:             ; preds = %.lr.ph.i
  %phitmp = sext i32 %14 to i64
  %phitmp6 = add i64 %phitmp, 1
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %.lr.ph.i.__RV_sstrlen.exit_crit_edge, %.lr.ph.i.preheader
  %length.02.i.lcssa = phi i64 [ %phitmp6, %.lr.ph.i.__RV_sstrlen.exit_crit_edge ], [ 1, %.lr.ph.i.preheader ]
  %18 = getelementptr inbounds i8* %10, i64 %length.02.i.lcssa
  %19 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %11, %struct.__RV_stat_node* %.0.i, i8* %10, i8* %18)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %20 = getelementptr inbounds i8** %envp, i64 %indvars.iv.next
  %21 = load i8** %20, align 8, !tbaa !5
  %22 = icmp eq i8* %21, null
  br i1 %22, label %._crit_edge, label %.lr.ph.i.preheader

._crit_edge:                                      ; preds = %__RV_sstrlen.exit
  %phitmp7 = add i64 %indvars.iv, 2
  br label %23

; <label>:23                                      ; preds = %._crit_edge, %__RV_stat_node_create.exit
  %.lcssa = phi i64 [ %phitmp7, %._crit_edge ], [ 1, %__RV_stat_node_create.exit ]
  %24 = bitcast i8*** %envp_addr to i8**
  %25 = bitcast i8** %envp to i8*
  %26 = getelementptr inbounds i8** %envp, i64 %.lcssa
  %27 = bitcast i8** %26 to i8*
  %28 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %24, %struct.__RV_stat_node* %.0.i, i8* %25, i8* %27)
  ret %struct.__RV_pmd* %28
}

; Function Attrs: nounwind uwtable
define %struct.__RV_pmd* @__RV_pmd_var_update_envp(%struct.__RV_pmd* %envp_pmd, i8** %envp) #0 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 0, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = load i8** %envp, align 8, !tbaa !5
  %9 = icmp eq i8* %8, null
  br i1 %9, label %23, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %10 = phi i8* [ %21, %__RV_sstrlen.exit ], [ %8, %__RV_stat_node_create.exit ]
  %11 = phi i8** [ %20, %__RV_sstrlen.exit ], [ %envp, %__RV_stat_node_create.exit ]
  %12 = load i8* %10, align 1, !tbaa !29
  %13 = icmp eq i8 %12, 0
  br i1 %13, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i3 = phi i8* [ %15, %.lr.ph.i ], [ %10, %.lr.ph.i.preheader ]
  %length.02.i2 = phi i32 [ %14, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %14 = add nsw i32 %length.02.i2, 1
  %15 = getelementptr inbounds i8* %.01.i3, i64 1
  %16 = load i8* %15, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %.lr.ph.i.__RV_sstrlen.exit_crit_edge, label %.lr.ph.i

.lr.ph.i.__RV_sstrlen.exit_crit_edge:             ; preds = %.lr.ph.i
  %phitmp = sext i32 %14 to i64
  %phitmp6 = add i64 %phitmp, 1
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %.lr.ph.i.__RV_sstrlen.exit_crit_edge, %.lr.ph.i.preheader
  %length.02.i.lcssa = phi i64 [ %phitmp6, %.lr.ph.i.__RV_sstrlen.exit_crit_edge ], [ 1, %.lr.ph.i.preheader ]
  %18 = getelementptr inbounds i8* %10, i64 %length.02.i.lcssa
  %19 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %11, %struct.__RV_stat_node* %.0.i, i8* %10, i8* %18)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %20 = getelementptr inbounds i8** %envp, i64 %indvars.iv.next
  %21 = load i8** %20, align 8, !tbaa !5
  %22 = icmp eq i8* %21, null
  br i1 %22, label %._crit_edge, label %.lr.ph.i.preheader

._crit_edge:                                      ; preds = %__RV_sstrlen.exit
  %phitmp7 = add i64 %indvars.iv, 2
  br label %23

; <label>:23                                      ; preds = %._crit_edge, %__RV_stat_node_create.exit
  %.lcssa = phi i64 [ %phitmp7, %._crit_edge ], [ 1, %__RV_stat_node_create.exit ]
  %24 = bitcast i8** %envp to i8*
  %25 = getelementptr inbounds i8** %envp, i64 %.lcssa
  %26 = bitcast i8** %25 to i8*
  %27 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %envp_pmd, %struct.__RV_stat_node* %.0.i, i32 0, i8* %24, i8* %26)
  ret %struct.__RV_pmd* %27
}

; Function Attrs: nounwind uwtable
define void @__RV_pmd_tbl_remove_envp(i8*** %envp_addr, i8** %envp) #0 {
  %1 = load i8** %envp, align 8, !tbaa !5
  %2 = icmp eq i8* %1, null
  br i1 %2, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %0, %.lr.ph
  %indvars.iv = phi i64 [ %indvars.iv.next, %.lr.ph ], [ 0, %0 ]
  %3 = phi i8** [ %4, %.lr.ph ], [ %envp, %0 ]
  tail call void @__RV_pmd_tbl_remove(i8** %3)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %4 = getelementptr inbounds i8** %envp, i64 %indvars.iv.next
  %5 = load i8** %4, align 8, !tbaa !5
  %6 = icmp eq i8* %5, null
  br i1 %6, label %._crit_edge, label %.lr.ph

._crit_edge:                                      ; preds = %.lr.ph, %0
  %7 = bitcast i8*** %envp_addr to i8**
  tail call void @__RV_pmd_tbl_remove(i8** %7)
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_pmd_var_remove_envp(%struct.__RV_pmd* %envp_pmd, i8** %envp) #0 {
  %1 = load i8** %envp, align 8, !tbaa !5
  %2 = icmp eq i8* %1, null
  br i1 %2, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %0, %.lr.ph
  %indvars.iv = phi i64 [ %indvars.iv.next, %.lr.ph ], [ 0, %0 ]
  %3 = phi i8** [ %4, %.lr.ph ], [ %envp, %0 ]
  tail call void @__RV_pmd_tbl_remove(i8** %3)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %4 = getelementptr inbounds i8** %envp, i64 %indvars.iv.next
  %5 = load i8** %4, align 8, !tbaa !5
  %6 = icmp eq i8* %5, null
  br i1 %6, label %._crit_edge, label %.lr.ph

._crit_edge:                                      ; preds = %.lr.ph, %0
  %7 = icmp eq %struct.__RV_pmd* %envp_pmd, null
  br i1 %7, label %__RV_pmd_set_null.exit, label %8

; <label>:8                                       ; preds = %._crit_edge
  %9 = getelementptr inbounds %struct.__RV_pmd* %envp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_dc_snda.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_dc_snda.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %envp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %envp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %21, %__RV_stat_node_dec.exit.i.i, %15, %12, %8
  %30 = getelementptr inbounds %struct.__RV_pmd* %envp_pmd, i64 0, i32 3
  %31 = bitcast %struct.__RV_pmd* %envp_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %31, i8 0, i64 24, i32 8, i1 false) #9
  %32 = load i8* %30, align 1, !tbaa !10
  %33 = icmp eq i8 %32, 0
  br i1 %33, label %34, label %__RV_pmd_set_null.exit

; <label>:34                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %30, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %._crit_edge, %__RV_pmd_dc_snda.exit.i, %34
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* %func, i8 zeroext %capacity) #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_fmd.exit

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_create.exit.i.i, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %15, label %.preheader.i.i.i

.preheader.i.i.i:                                 ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %12 = getelementptr inbounds i8* %4, i64 8
  %13 = bitcast i8* %12 to i64*
  store i64 1024, i64* %13, align 8, !tbaa !26
  %14 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %14, i8 0, i64 16, i32 8, i1 false) #9
  br label %__RV_hashtbl_create.exit.i.i

; <label>:15                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_create.exit.i.i

__RV_hashtbl_create.exit.i.i:                     ; preds = %15, %.preheader.i.i.i, %3
  %.0.i.i.i = phi %struct.__RV_hashtbl* [ null, %15 ], [ %5, %.preheader.i.i.i ], [ null, %3 ]
  store %struct.__RV_hashtbl* %.0.i.i.i, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit:                ; preds = %0, %__RV_hashtbl_create.exit.i.i
  %16 = phi %struct.__RV_hashtbl* [ %1, %0 ], [ %.0.i.i.i, %__RV_hashtbl_create.exit.i.i ]
  %17 = tail call %struct.__RV_fmd* @__RV_hashtbl_insert_fmd_func(%struct.__RV_hashtbl* %16, void ()* %func, i8 zeroext %capacity)
  %18 = icmp eq %struct.__RV_fmd* %17, null
  br i1 %18, label %__RV_fmd_set_null.exit, label %19

; <label>:19                                      ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit
  %20 = getelementptr inbounds %struct.__RV_fmd* %17, i64 0, i32 0
  %21 = load %struct.__RV_fmd_pmd** %20, align 8, !tbaa !19
  %22 = icmp eq %struct.__RV_fmd_pmd* %21, null
  br i1 %22, label %__RV_fmd_set_null.exit, label %.preheader.i

.preheader.i:                                     ; preds = %19
  %23 = getelementptr inbounds %struct.__RV_fmd* %17, i64 0, i32 1
  %24 = load i8* %23, align 1, !tbaa !21
  %25 = icmp eq i8 %24, 0
  br i1 %25, label %__RV_fmd_set_null.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i, %__RV_fmd_pmd_set_null.exit._crit_edge.i
  %26 = phi i8 [ %54, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ %24, %.preheader.i ]
  %27 = phi %struct.__RV_fmd_pmd* [ %.pre.i, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ %21, %.preheader.i ]
  %i.01.i = phi i8 [ %55, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ 0, %.preheader.i ]
  %28 = zext i8 %i.01.i to i64
  %29 = getelementptr inbounds %struct.__RV_fmd_pmd* %27, i64 %28
  %30 = icmp eq %struct.__RV_fmd_pmd* %29, null
  br i1 %30, label %__RV_fmd_pmd_set_null.exit.i, label %31

; <label>:31                                      ; preds = %.lr.ph.i
  %32 = getelementptr inbounds %struct.__RV_fmd_pmd* %27, i64 %28, i32 2
  %33 = load %struct.__RV_stat_node** %32, align 8, !tbaa !15
  %34 = icmp eq %struct.__RV_stat_node* %33, null
  br i1 %34, label %__RV_fmd_pmd_dc_snda.exit.i.i, label %35

; <label>:35                                      ; preds = %31
  %36 = getelementptr inbounds %struct.__RV_stat_node* %33, i64 0, i32 1
  %37 = load i64* %36, align 8, !tbaa !7
  switch i64 %37, label %38 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:38                                      ; preds = %35
  %39 = add i64 %37, -1
  store i64 %39, i64* %36, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %35
  %40 = getelementptr inbounds %struct.__RV_stat_node* %33, i64 0, i32 0
  %41 = load i32* %40, align 4, !tbaa !9
  %42 = icmp eq i32 %41, 4
  %43 = bitcast %struct.__RV_stat_node* %33 to i8*
  tail call void @free(i8* %43) #9
  br i1 %42, label %44, label %__RV_fmd_pmd_dc_snda.exit.i.i

; <label>:44                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %45 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %46 = getelementptr inbounds %struct.__RV_fmd_pmd* %29, i64 0, i32 0
  %47 = load i8** %46, align 8, !tbaa !17
  %48 = getelementptr inbounds %struct.__RV_fmd_pmd* %27, i64 %28, i32 1
  %49 = load i8** %48, align 8, !tbaa !18
  %50 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %45, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %47, i8* %49) #11
  %51 = load i64* @__RV_error_count, align 8, !tbaa !1
  %52 = add i64 %51, 1
  store i64 %52, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_fmd_pmd_dc_snda.exit.i.i:                    ; preds = %44, %__RV_stat_node_dec.exit.i.i.i, %38, %35, %31
  %53 = bitcast %struct.__RV_fmd_pmd* %29 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %53, i8 0, i64 24, i32 8, i1 false) #9
  %.pre2.i = load i8* %23, align 1, !tbaa !21
  br label %__RV_fmd_pmd_set_null.exit.i

__RV_fmd_pmd_set_null.exit.i:                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i.i, %.lr.ph.i
  %54 = phi i8 [ %26, %.lr.ph.i ], [ %.pre2.i, %__RV_fmd_pmd_dc_snda.exit.i.i ]
  %55 = add i8 %i.01.i, 1
  %56 = icmp ult i8 %55, %54
  br i1 %56, label %__RV_fmd_pmd_set_null.exit._crit_edge.i, label %__RV_fmd_set_null.exit

__RV_fmd_pmd_set_null.exit._crit_edge.i:          ; preds = %__RV_fmd_pmd_set_null.exit.i
  %.pre.i = load %struct.__RV_fmd_pmd** %20, align 8, !tbaa !19
  br label %.lr.ph.i

__RV_fmd_set_null.exit:                           ; preds = %__RV_fmd_pmd_set_null.exit.i, %__RV_hashtbl_get_hashtbl_fmd.exit, %19, %.preheader.i
  ret %struct.__RV_fmd* %17
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd* @__RV_fmd_tbl_lookup(void ()* %func) #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit

; <label>:12                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1

__RV_hashtbl_get_hashtbl_fmd.exit.thread1:        ; preds = %12, %3
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_find_fmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit:                ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %13 = getelementptr inbounds i8* %4, i64 8
  %14 = bitcast i8* %13 to i64*
  store i64 1024, i64* %14, align 8, !tbaa !26
  %15 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %15, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %5, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread

__RV_hashtbl_get_hashtbl_fmd.exit.thread:         ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit, %0
  %16 = phi %struct.__RV_hashtbl* [ %5, %__RV_hashtbl_get_hashtbl_fmd.exit ], [ %1, %0 ]
  %17 = ptrtoint void ()* %func to i64
  %18 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !26
  %20 = lshr i64 %17, 20
  %21 = xor i64 %20, %17
  %22 = lshr i64 %17, 12
  %23 = xor i64 %21, %22
  %24 = lshr i64 %23, 7
  %25 = xor i64 %24, %23
  %26 = lshr i64 %23, 4
  %27 = xor i64 %25, %26
  %28 = add i64 %19, -1
  %29 = and i64 %28, %27
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_hashtbl_find_fmd.exit, label %.lr.ph.i.preheader.i

.lr.ph.i.preheader.i:                             ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i, null
  br i1 %38, label %__RV_hashtbl_find_fmd.exit, label %.lr.ph.i.i

.lr.ph.i.i:                                       ; preds = %36, %.lr.ph.i.preheader.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, %func
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %.lr.ph.i.i
  %43 = icmp eq void ()* %41, %func
  %..i = select i1 %43, %struct.__RV_fmd* %39, %struct.__RV_fmd* null
  br label %__RV_hashtbl_find_fmd.exit

__RV_hashtbl_find_fmd.exit:                       ; preds = %36, %__RV_hashtbl_get_hashtbl_fmd.exit.thread, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1, %__RV_list_find_fmd_ref.exit.i
  %44 = phi %struct.__RV_fmd* [ %..i, %__RV_list_find_fmd_ref.exit.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1 ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread ], [ null, %36 ]
  ret %struct.__RV_fmd* %44
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd_pmd* @__RV_fmd_tbl_lookup_fpmd(void ()* %func, i8 zeroext %i) #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

; <label>:12                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i:      ; preds = %12, %3
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %13 = getelementptr inbounds i8* %4, i64 8
  %14 = bitcast i8* %13 to i64*
  store i64 1024, i64* %14, align 8, !tbaa !26
  %15 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %15, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %5, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i:       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %0
  %16 = phi %struct.__RV_hashtbl* [ %5, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %0 ]
  %17 = ptrtoint void ()* %func to i64
  %18 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !26
  %20 = lshr i64 %17, 20
  %21 = xor i64 %20, %17
  %22 = lshr i64 %17, 12
  %23 = xor i64 %21, %22
  %24 = lshr i64 %23, 7
  %25 = xor i64 %24, %23
  %26 = lshr i64 %23, 4
  %27 = xor i64 %25, %26
  %28 = add i64 %19, -1
  %29 = and i64 %28, %27
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_fmd_get_fmd_pmd.exit, label %.lr.ph.i.preheader.i.i

.lr.ph.i.preheader.i.i:                           ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i, null
  br i1 %38, label %__RV_fmd_get_fmd_pmd.exit, label %.lr.ph.i.i.i

.lr.ph.i.i.i:                                     ; preds = %36, %.lr.ph.i.preheader.i.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, %func
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %.lr.ph.i.i.i
  %43 = icmp ne void ()* %41, %func
  %44 = icmp eq %struct.__RV_fmd* %39, null
  %or.cond = or i1 %43, %44
  br i1 %or.cond, label %__RV_fmd_get_fmd_pmd.exit, label %45

; <label>:45                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %46 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 0
  %47 = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  %48 = icmp eq %struct.__RV_fmd_pmd* %47, null
  br i1 %48, label %__RV_fmd_get_fmd_pmd.exit, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 1
  %51 = load i8* %50, align 1, !tbaa !21
  %52 = icmp ugt i8 %51, %i
  br i1 %52, label %53, label %__RV_fmd_get_fmd_pmd.exit

; <label>:53                                      ; preds = %49
  %54 = zext i8 %i to i64
  %55 = getelementptr inbounds %struct.__RV_fmd_pmd* %47, i64 %54
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_fmd_get_fmd_pmd.exit:                        ; preds = %36, %__RV_list_find_fmd_ref.exit.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, %45, %49, %53
  %.0.i = phi %struct.__RV_fmd_pmd* [ %55, %53 ], [ null, %49 ], [ null, %45 ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i ], [ null, %36 ]
  ret %struct.__RV_fmd_pmd* %.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_tbl_print(void ()* %func, i8 zeroext %i, i8* %func_name) #2 {
  %1 = tail call %struct.__RV_fmd_pmd* @__RV_fmd_tbl_lookup_fpmd(void ()* %func, i8 zeroext %i)
  %2 = icmp eq %struct.__RV_fmd_pmd* %1, null
  %3 = zext i8 %i to i32
  br i1 %2, label %4, label %6

; <label>:4                                       ; preds = %0
  %5 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([43 x i8]* @.str13, i64 0, i64 0), i8* %func_name, i32 %3) #9
  br label %22

; <label>:6                                       ; preds = %0
  %7 = getelementptr inbounds %struct.__RV_fmd_pmd* %1, i64 0, i32 0
  %8 = load i8** %7, align 8, !tbaa !17
  %9 = getelementptr inbounds %struct.__RV_fmd_pmd* %1, i64 0, i32 1
  %10 = load i8** %9, align 8, !tbaa !18
  %11 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([49 x i8]* @.str14, i64 0, i64 0), i8* %func_name, i32 %3, i8* %8, i8* %10) #9
  %12 = getelementptr inbounds %struct.__RV_fmd_pmd* %1, i64 0, i32 2
  %13 = load %struct.__RV_stat_node** %12, align 8, !tbaa !15
  %14 = icmp eq %struct.__RV_stat_node* %13, null
  br i1 %14, label %15, label %16

; <label>:15                                      ; preds = %6
  %puts = tail call i32 @puts(i8* getelementptr inbounds ([7 x i8]* @str71, i64 0, i64 0)) #9
  br label %22

; <label>:16                                      ; preds = %6
  %17 = getelementptr inbounds %struct.__RV_stat_node* %13, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = getelementptr inbounds %struct.__RV_stat_node* %13, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  %21 = tail call i32 (i8*, ...)* @printf(i8* getelementptr inbounds ([11 x i8]* @.str5, i64 0, i64 0), i32 %18, i64 %20) #9
  br label %22

; <label>:22                                      ; preds = %15, %16, %4
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define %struct.__RV_fmd* @__RV_fmd_tbl_update_pmd(void ()* %func, i8 zeroext %i, %struct.__RV_pmd* readonly %pmd) #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

; <label>:12                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i:      ; preds = %12, %3
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_cp_pmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %13 = getelementptr inbounds i8* %4, i64 8
  %14 = bitcast i8* %13 to i64*
  store i64 1024, i64* %14, align 8, !tbaa !26
  %15 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %15, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %5, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i:       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %0
  %16 = phi %struct.__RV_hashtbl* [ %5, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %0 ]
  %17 = ptrtoint void ()* %func to i64
  %18 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !26
  %20 = lshr i64 %17, 20
  %21 = xor i64 %20, %17
  %22 = lshr i64 %17, 12
  %23 = xor i64 %21, %22
  %24 = lshr i64 %23, 7
  %25 = xor i64 %24, %23
  %26 = lshr i64 %23, 4
  %27 = xor i64 %25, %26
  %28 = add i64 %19, -1
  %29 = and i64 %28, %27
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_fmd_cp_pmd.exit, label %.lr.ph.i.preheader.i.i

.lr.ph.i.preheader.i.i:                           ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i, null
  br i1 %38, label %__RV_fmd_cp_pmd.exit, label %.lr.ph.i.i.i

.lr.ph.i.i.i:                                     ; preds = %36, %.lr.ph.i.preheader.i.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, %func
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %.lr.ph.i.i.i
  %43 = icmp ne void ()* %41, %func
  %44 = icmp eq %struct.__RV_fmd* %39, null
  %or.cond = or i1 %43, %44
  br i1 %or.cond, label %__RV_fmd_cp_pmd.exit, label %45

; <label>:45                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %46 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 0
  %47 = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  %48 = icmp eq %struct.__RV_fmd_pmd* %47, null
  br i1 %48, label %__RV_fmd_cp_pmd.exit, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 1
  %51 = load i8* %50, align 1, !tbaa !21
  %52 = icmp ugt i8 %51, %i
  br i1 %52, label %53, label %__RV_fmd_cp_pmd.exit

; <label>:53                                      ; preds = %49
  %54 = zext i8 %i to i64
  %55 = getelementptr inbounds %struct.__RV_fmd_pmd* %47, i64 %54
  br label %__RV_fmd_cp_pmd.exit

__RV_fmd_cp_pmd.exit:                             ; preds = %36, %__RV_list_find_fmd_ref.exit.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, %45, %49, %53
  %56 = phi %struct.__RV_fmd* [ %39, %53 ], [ %39, %49 ], [ %39, %45 ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i ], [ null, %36 ]
  %.0.i.i = phi %struct.__RV_fmd_pmd* [ %55, %53 ], [ null, %49 ], [ null, %45 ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i ], [ null, %36 ]
  tail call void @__RV_fmd_pmd_cp_pmd(%struct.__RV_fmd_pmd* %.0.i.i, %struct.__RV_pmd* %pmd) #9
  ret %struct.__RV_fmd* %56
}

; Function Attrs: inlinehint nounwind uwtable
define void @__RV_fmd_tbl_remove(void ()* %func) #2 {
  %1 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %2 = icmp eq %struct.__RV_hashtbl* %1, null
  br i1 %2, label %3, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

; <label>:3                                       ; preds = %0
  %4 = tail call noalias i8* @malloc(i64 32) #9
  %5 = bitcast i8* %4 to %struct.__RV_hashtbl*
  %6 = icmp eq i8* %4, null
  br i1 %6, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, label %7

; <label>:7                                       ; preds = %3
  %8 = tail call noalias i8* @malloc(i64 8192) #9
  %9 = bitcast i8* %8 to i8**
  %10 = bitcast i8* %4 to i8***
  store i8** %9, i8*** %10, align 8, !tbaa !24
  %11 = icmp eq i8* %8, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

; <label>:12                                      ; preds = %7
  tail call void @free(i8* %4) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i:      ; preds = %12, %3
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_set_null.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %7
  tail call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 8192, i32 8, i1 false) #9
  %13 = getelementptr inbounds i8* %4, i64 8
  %14 = bitcast i8* %13 to i64*
  store i64 1024, i64* %14, align 8, !tbaa !26
  %15 = getelementptr inbounds i8* %4, i64 16
  tail call void @llvm.memset.p0i8.i64(i8* %15, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %5, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i:       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %0
  %16 = phi %struct.__RV_hashtbl* [ %5, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %0 ]
  %17 = ptrtoint void ()* %func to i64
  %18 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !26
  %20 = lshr i64 %17, 20
  %21 = xor i64 %20, %17
  %22 = lshr i64 %17, 12
  %23 = xor i64 %21, %22
  %24 = lshr i64 %23, 7
  %25 = xor i64 %24, %23
  %26 = lshr i64 %23, 4
  %27 = xor i64 %25, %26
  %28 = add i64 %19, -1
  %29 = and i64 %28, %27
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %16, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_fmd_set_null.exit, label %.lr.ph.i.preheader.i.i

.lr.ph.i.preheader.i.i:                           ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i, null
  br i1 %38, label %__RV_fmd_set_null.exit, label %.lr.ph.i.i.i

.lr.ph.i.i.i:                                     ; preds = %36, %.lr.ph.i.preheader.i.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, %func
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %.lr.ph.i.i.i
  %43 = icmp ne void ()* %41, %func
  %44 = icmp eq %struct.__RV_fmd* %39, null
  %or.cond = or i1 %43, %44
  br i1 %or.cond, label %__RV_fmd_set_null.exit, label %45

; <label>:45                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %46 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 0
  %47 = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  %48 = icmp eq %struct.__RV_fmd_pmd* %47, null
  br i1 %48, label %__RV_fmd_set_null.exit, label %.preheader.i

.preheader.i:                                     ; preds = %45
  %49 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 1
  %50 = load i8* %49, align 1, !tbaa !21
  %51 = icmp eq i8 %50, 0
  br i1 %51, label %__RV_fmd_set_null.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i, %__RV_fmd_pmd_set_null.exit._crit_edge.i
  %52 = phi i8 [ %80, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ %50, %.preheader.i ]
  %53 = phi %struct.__RV_fmd_pmd* [ %.pre.i, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ %47, %.preheader.i ]
  %i.01.i = phi i8 [ %81, %__RV_fmd_pmd_set_null.exit._crit_edge.i ], [ 0, %.preheader.i ]
  %54 = zext i8 %i.01.i to i64
  %55 = getelementptr inbounds %struct.__RV_fmd_pmd* %53, i64 %54
  %56 = icmp eq %struct.__RV_fmd_pmd* %55, null
  br i1 %56, label %__RV_fmd_pmd_set_null.exit.i, label %57

; <label>:57                                      ; preds = %.lr.ph.i
  %58 = getelementptr inbounds %struct.__RV_fmd_pmd* %53, i64 %54, i32 2
  %59 = load %struct.__RV_stat_node** %58, align 8, !tbaa !15
  %60 = icmp eq %struct.__RV_stat_node* %59, null
  br i1 %60, label %__RV_fmd_pmd_dc_snda.exit.i.i, label %61

; <label>:61                                      ; preds = %57
  %62 = getelementptr inbounds %struct.__RV_stat_node* %59, i64 0, i32 1
  %63 = load i64* %62, align 8, !tbaa !7
  switch i64 %63, label %64 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:64                                      ; preds = %61
  %65 = add i64 %63, -1
  store i64 %65, i64* %62, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %61
  %66 = getelementptr inbounds %struct.__RV_stat_node* %59, i64 0, i32 0
  %67 = load i32* %66, align 4, !tbaa !9
  %68 = icmp eq i32 %67, 4
  %69 = bitcast %struct.__RV_stat_node* %59 to i8*
  tail call void @free(i8* %69) #9
  br i1 %68, label %70, label %__RV_fmd_pmd_dc_snda.exit.i.i

; <label>:70                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %71 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %72 = getelementptr inbounds %struct.__RV_fmd_pmd* %55, i64 0, i32 0
  %73 = load i8** %72, align 8, !tbaa !17
  %74 = getelementptr inbounds %struct.__RV_fmd_pmd* %53, i64 %54, i32 1
  %75 = load i8** %74, align 8, !tbaa !18
  %76 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %71, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %73, i8* %75) #11
  %77 = load i64* @__RV_error_count, align 8, !tbaa !1
  %78 = add i64 %77, 1
  store i64 %78, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_fmd_pmd_dc_snda.exit.i.i:                    ; preds = %70, %__RV_stat_node_dec.exit.i.i.i, %64, %61, %57
  %79 = bitcast %struct.__RV_fmd_pmd* %55 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %79, i8 0, i64 24, i32 8, i1 false) #9
  %.pre2.i = load i8* %49, align 1, !tbaa !21
  br label %__RV_fmd_pmd_set_null.exit.i

__RV_fmd_pmd_set_null.exit.i:                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i.i, %.lr.ph.i
  %80 = phi i8 [ %52, %.lr.ph.i ], [ %.pre2.i, %__RV_fmd_pmd_dc_snda.exit.i.i ]
  %81 = add i8 %i.01.i, 1
  %82 = icmp ult i8 %81, %80
  br i1 %82, label %__RV_fmd_pmd_set_null.exit._crit_edge.i, label %__RV_fmd_set_null.exit

__RV_fmd_pmd_set_null.exit._crit_edge.i:          ; preds = %__RV_fmd_pmd_set_null.exit.i
  %.pre.i = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  br label %.lr.ph.i

__RV_fmd_set_null.exit:                           ; preds = %36, %__RV_fmd_pmd_set_null.exit.i, %__RV_list_find_fmd_ref.exit.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i, %45, %.preheader.i
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_check_dpv(%struct.__RV_pmd* readonly %pmd, i8* %ptr, i64 %size, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_pmd_get_stat.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_pmd_get_stat.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %8 = load i32* %7, align 4, !tbaa !9
  br label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %0, %2, %6
  %.0.i = phi i32 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  %9 = icmp eq i8* %ptr, null
  br i1 %9, label %10, label %15

; <label>:10                                      ; preds = %__RV_pmd_get_stat.exit
  %11 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %12 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %11, i8* getelementptr inbounds ([91 x i8]* @.str15, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name) #11
  %13 = load i64* @__RV_error_count, align 8, !tbaa !1
  %14 = add i64 %13, 1
  store i64 %14, i64* @__RV_error_count, align 8, !tbaa !1
  br label %58

; <label>:15                                      ; preds = %__RV_pmd_get_stat.exit
  br i1 %1, label %20, label %16

; <label>:16                                      ; preds = %15
  %17 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %18 = load i8* %17, align 1, !tbaa !10
  %19 = icmp eq i8 %18, 0
  br i1 %19, label %20, label %25

; <label>:20                                      ; preds = %16, %15
  %21 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %22 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %21, i8* getelementptr inbounds ([150 x i8]* @.str16, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i64 %size) #11
  %23 = load i64* @__RV_error_count, align 8, !tbaa !1
  %24 = add i64 %23, 1
  store i64 %24, i64* @__RV_error_count, align 8, !tbaa !1
  br label %58

; <label>:25                                      ; preds = %16
  switch i32 %.0.i, label %42 [
    i32 0, label %26
    i32 1, label %35
  ]

; <label>:26                                      ; preds = %25
  %27 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %28 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %29 = load i8** %28, align 8, !tbaa !13
  %30 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %31 = load i8** %30, align 8, !tbaa !14
  %32 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %27, i8* getelementptr inbounds ([164 x i8]* @.str17, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i64 %size, i8* %29, i8* %31) #11
  %33 = load i64* @__RV_error_count, align 8, !tbaa !1
  %34 = add i64 %33, 1
  store i64 %34, i64* @__RV_error_count, align 8, !tbaa !1
  br label %58

; <label>:35                                      ; preds = %25
  %36 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %37 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %38 = load i8** %37, align 8, !tbaa !13
  %39 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %36, i8* getelementptr inbounds ([148 x i8]* @.str18, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i64 %size, i8* %38) #11
  %40 = load i64* @__RV_error_count, align 8, !tbaa !1
  %41 = add i64 %40, 1
  store i64 %41, i64* @__RV_error_count, align 8, !tbaa !1
  br label %58

; <label>:42                                      ; preds = %25
  %43 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %44 = load i8** %43, align 8, !tbaa !13
  %45 = icmp ugt i8* %44, %ptr
  br i1 %45, label %._crit_edge, label %46

._crit_edge:                                      ; preds = %42
  %.phi.trans.insert = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %.pre = load i8** %.phi.trans.insert, align 8, !tbaa !14
  br label %52

; <label>:46                                      ; preds = %42
  %47 = getelementptr inbounds i8* %ptr, i64 %size
  %48 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %49 = load i8** %48, align 8, !tbaa !14
  %50 = icmp ugt i8* %47, %49
  %51 = icmp slt i64 %size, 0
  %or.cond = or i1 %50, %51
  br i1 %or.cond, label %52, label %58

; <label>:52                                      ; preds = %._crit_edge, %46
  %53 = phi i8* [ %.pre, %._crit_edge ], [ %49, %46 ]
  %54 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %55 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %54, i8* getelementptr inbounds ([135 x i8]* @.str19, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i64 %size, i8* %44, i8* %53) #11
  %56 = load i64* @__RV_error_count, align 8, !tbaa !1
  %57 = add i64 %56, 1
  store i64 %57, i64* @__RV_error_count, align 8, !tbaa !1
  br label %58

; <label>:58                                      ; preds = %46, %52, %35, %26, %20, %10
  ret i8* %ptr
}

; Function Attrs: inlinehint nounwind uwtable
define i64 @__RV_check_dpv_ss(%struct.__RV_pmd* readonly %pmd, i8* %ptr, i64 %subscript, i64 %size, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = mul i64 %size, %subscript
  %2 = getelementptr inbounds i8* %ptr, i64 %1
  %3 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pmd, i8* %2, i64 %size, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name)
  ret i64 %subscript
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_check_dpfv(%struct.__RV_pmd* readonly %pmd, i8* %ptr, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = icmp eq %struct.__RV_pmd* %pmd, null
  br i1 %1, label %__RV_pmd_get_stat.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_pmd_get_stat.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %8 = load i32* %7, align 4, !tbaa !9
  br label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %0, %2, %6
  %.0.i = phi i32 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  %9 = icmp eq i8* %ptr, null
  br i1 %9, label %10, label %15

; <label>:10                                      ; preds = %__RV_pmd_get_stat.exit
  %11 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %12 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %11, i8* getelementptr inbounds ([91 x i8]* @.str15, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name) #11
  %13 = load i64* @__RV_error_count, align 8, !tbaa !1
  %14 = add i64 %13, 1
  store i64 %14, i64* @__RV_error_count, align 8, !tbaa !1
  br label %53

; <label>:15                                      ; preds = %__RV_pmd_get_stat.exit
  br i1 %1, label %20, label %16

; <label>:16                                      ; preds = %15
  %17 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 3
  %18 = load i8* %17, align 1, !tbaa !10
  %19 = icmp eq i8 %18, 0
  br i1 %19, label %20, label %25

; <label>:20                                      ; preds = %16, %15
  %21 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %22 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %21, i8* getelementptr inbounds ([138 x i8]* @.str20, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr) #11
  %23 = load i64* @__RV_error_count, align 8, !tbaa !1
  %24 = add i64 %23, 1
  store i64 %24, i64* @__RV_error_count, align 8, !tbaa !1
  br label %53

; <label>:25                                      ; preds = %16
  switch i32 %.0.i, label %35 [
    i32 0, label %26
    i32 6, label %44
    i32 1, label %44
  ]

; <label>:26                                      ; preds = %25
  %27 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %28 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %29 = load i8** %28, align 8, !tbaa !13
  %30 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %31 = load i8** %30, align 8, !tbaa !14
  %32 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %27, i8* getelementptr inbounds ([152 x i8]* @.str21, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i8* %29, i8* %31) #11
  %33 = load i64* @__RV_error_count, align 8, !tbaa !1
  %34 = add i64 %33, 1
  store i64 %34, i64* @__RV_error_count, align 8, !tbaa !1
  br label %53

; <label>:35                                      ; preds = %25
  %36 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %37 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %38 = load i8** %37, align 8, !tbaa !13
  %39 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 1
  %40 = load i8** %39, align 8, !tbaa !14
  %41 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %36, i8* getelementptr inbounds ([150 x i8]* @.str22, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i8* %38, i8* %40) #11
  %42 = load i64* @__RV_error_count, align 8, !tbaa !1
  %43 = add i64 %42, 1
  store i64 %43, i64* @__RV_error_count, align 8, !tbaa !1
  br label %53

; <label>:44                                      ; preds = %25, %25
  %45 = getelementptr inbounds %struct.__RV_pmd* %pmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !13
  %47 = icmp eq i8* %46, %ptr
  br i1 %47, label %53, label %48

; <label>:48                                      ; preds = %44
  %49 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %50 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %49, i8* getelementptr inbounds ([132 x i8]* @.str23, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i8* %46) #11
  %51 = load i64* @__RV_error_count, align 8, !tbaa !1
  %52 = add i64 %51, 1
  store i64 %52, i64* @__RV_error_count, align 8, !tbaa !1
  br label %53

; <label>:53                                      ; preds = %44, %48, %35, %26, %20, %10
  ret i8* %ptr
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_check_dpc(i8* %base, i8* %bound, i8* %ptr, i64 %size, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = icmp eq i8* %ptr, null
  br i1 %1, label %2, label %7

; <label>:2                                       ; preds = %0
  %3 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %4 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %3, i8* getelementptr inbounds ([91 x i8]* @.str15, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name) #11
  %5 = load i64* @__RV_error_count, align 8, !tbaa !1
  %6 = add i64 %5, 1
  store i64 %6, i64* @__RV_error_count, align 8, !tbaa !1
  br label %17

; <label>:7                                       ; preds = %0
  %8 = icmp ult i8* %ptr, %base
  %9 = getelementptr inbounds i8* %ptr, i64 %size
  %10 = icmp ugt i8* %9, %bound
  %or.cond = or i1 %8, %10
  %11 = icmp slt i64 %size, 0
  %or.cond2 = or i1 %or.cond, %11
  br i1 %or.cond2, label %12, label %17

; <label>:12                                      ; preds = %7
  %13 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %14 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %13, i8* getelementptr inbounds ([135 x i8]* @.str19, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i64 %size, i8* %base, i8* %bound) #11
  %15 = load i64* @__RV_error_count, align 8, !tbaa !1
  %16 = add i64 %15, 1
  store i64 %16, i64* @__RV_error_count, align 8, !tbaa !1
  br label %17

; <label>:17                                      ; preds = %7, %12, %2
  ret i8* %ptr
}

; Function Attrs: inlinehint nounwind uwtable
define i64 @__RV_check_dpc_ss(i8* %base, i8* %bound, i8* %ptr, i64 %subscript, i64 %size, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = mul i64 %size, %subscript
  %2 = getelementptr inbounds i8* %ptr, i64 %1
  %3 = icmp eq i8* %2, null
  br i1 %3, label %4, label %9

; <label>:4                                       ; preds = %0
  %5 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %6 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %5, i8* getelementptr inbounds ([91 x i8]* @.str15, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name) #11
  %7 = load i64* @__RV_error_count, align 8, !tbaa !1
  %8 = add i64 %7, 1
  store i64 %8, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_check_dpc.exit

; <label>:9                                       ; preds = %0
  %10 = icmp ult i8* %2, %base
  %.sum = add i64 %1, %size
  %11 = getelementptr inbounds i8* %ptr, i64 %.sum
  %12 = icmp ugt i8* %11, %bound
  %or.cond.i = or i1 %10, %12
  %13 = icmp slt i64 %size, 0
  %or.cond2.i = or i1 %or.cond.i, %13
  br i1 %or.cond2.i, label %14, label %__RV_check_dpc.exit

; <label>:14                                      ; preds = %9
  %15 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %16 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %15, i8* getelementptr inbounds ([135 x i8]* @.str19, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %2, i64 %size, i8* %base, i8* %bound) #11
  %17 = load i64* @__RV_error_count, align 8, !tbaa !1
  %18 = add i64 %17, 1
  store i64 %18, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_check_dpc.exit

__RV_check_dpc.exit:                              ; preds = %4, %9, %14
  ret i64 %subscript
}

; Function Attrs: inlinehint nounwind uwtable
define i8* @__RV_check_dpfc(i8* %base, i8* nocapture readnone %bound, i8* %ptr, i8* %file_name, i8* %func_name, i32 %line, i32 %column, i8* %ptr_name) #2 {
  %1 = icmp eq i8* %ptr, null
  br i1 %1, label %2, label %7

; <label>:2                                       ; preds = %0
  %3 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %4 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %3, i8* getelementptr inbounds ([91 x i8]* @.str15, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name) #11
  %5 = load i64* @__RV_error_count, align 8, !tbaa !1
  %6 = add i64 %5, 1
  store i64 %6, i64* @__RV_error_count, align 8, !tbaa !1
  br label %14

; <label>:7                                       ; preds = %0
  %8 = icmp eq i8* %ptr, %base
  br i1 %8, label %14, label %9

; <label>:9                                       ; preds = %7
  %10 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %11 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %10, i8* getelementptr inbounds ([132 x i8]* @.str23, i64 0, i64 0), i8* %file_name, i8* %func_name, i8* %file_name, i32 %line, i32 %column, i8* %ptr_name, i8* %ptr, i8* %base) #11
  %12 = load i64* @__RV_error_count, align 8, !tbaa !1
  %13 = add i64 %12, 1
  store i64 %13, i64* @__RV_error_count, align 8, !tbaa !1
  br label %14

; <label>:14                                      ; preds = %7, %9, %2
  ret i8* %ptr
}

; Function Attrs: nounwind uwtable
define i32 @_RV__IO_getc(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @getc(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @getc(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV__IO_putc(%struct.__RV_pmd* %fp_pmd, i32 %ch, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @putc(i32 %ch, %struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @putc(i32, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define void @_RV_clearerr(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  tail call void @clearerr(%struct._IO_FILE* %fp) #9
  ret void
}

; Function Attrs: nounwind
declare void @clearerr(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fclose(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %10, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  store i32 0, i32* %9, align 4, !tbaa !9
  br label %10

; <label>:10                                      ; preds = %4, %8
  %11 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  br i1 %7, label %__RV_pmd_free.exit.i, label %15

; <label>:15                                      ; preds = %14
  %16 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %17 = load i64* %16, align 8, !tbaa !7
  switch i64 %17, label %18 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:18                                      ; preds = %15
  %19 = add i64 %17, -1
  store i64 %19, i64* %16, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %15
  %20 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %21 = load i32* %20, align 4, !tbaa !9
  %22 = icmp eq i32 %21, 4
  %23 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %23) #9
  br i1 %22, label %24, label %__RV_pmd_free.exit.i

; <label>:24                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %25 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %26 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %27 = load i8** %26, align 8, !tbaa !13
  %28 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %29 = load i8** %28, align 8, !tbaa !14
  %30 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %25, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %27, i8* %29) #11
  %31 = load i64* @__RV_error_count, align 8, !tbaa !1
  %32 = add i64 %31, 1
  store i64 %32, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %24, %__RV_stat_node_dec.exit.i.i.i, %18, %15, %14
  %33 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %33) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %10, %__RV_pmd_free.exit.i
  %34 = tail call i32 @fclose(%struct._IO_FILE* %fp) #9
  ret i32 %34
}

; Function Attrs: nounwind
declare i32 @fclose(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define %struct._IO_FILE* @_RV_fdopen(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %mode_pmd, i32 %fd, i8* %mode, i8* %file_name, i8* %func_name, i32 %m_line, i32 %m_col, i8* %m_name) #0 {
  %1 = icmp eq i8* %mode, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %mode, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i4 = phi i8* [ %5, %.lr.ph.i ], [ %mode, %.lr.ph.i.preheader ]
  %length.02.i3 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i3, 1
  %5 = getelementptr inbounds i8* %.01.i4, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i3, 2
  %phitmp6 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp6, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %mode_pmd, i8* %mode, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %m_line, i32 %m_col, i8* %m_name)
  %9 = tail call %struct._IO_FILE* @fdopen(i32 %fd, i8* %mode) #9
  %10 = icmp eq %struct._IO_FILE* %9, null
  br i1 %10, label %11, label %40

; <label>:11                                      ; preds = %__RV_sstrlen.exit
  %12 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %12, label %__RV_pmd_set_null.exit, label %13

; <label>:13                                      ; preds = %11
  %14 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %15 = load %struct.__RV_stat_node** %14, align 8, !tbaa !12
  %16 = icmp eq %struct.__RV_stat_node* %15, null
  br i1 %16, label %__RV_pmd_dc_snda.exit.i, label %17

; <label>:17                                      ; preds = %13
  %18 = getelementptr inbounds %struct.__RV_stat_node* %15, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !7
  switch i64 %19, label %20 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:20                                      ; preds = %17
  %21 = add i64 %19, -1
  store i64 %21, i64* %18, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %17
  %22 = getelementptr inbounds %struct.__RV_stat_node* %15, i64 0, i32 0
  %23 = load i32* %22, align 4, !tbaa !9
  %24 = icmp eq i32 %23, 4
  %25 = bitcast %struct.__RV_stat_node* %15 to i8*
  tail call void @free(i8* %25) #9
  br i1 %24, label %26, label %__RV_pmd_dc_snda.exit.i

; <label>:26                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %27 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %28 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %29 = load i8** %28, align 8, !tbaa !13
  %30 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %31 = load i8** %30, align 8, !tbaa !14
  %32 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %27, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %29, i8* %31) #11
  %33 = load i64* @__RV_error_count, align 8, !tbaa !1
  %34 = add i64 %33, 1
  store i64 %34, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %26, %__RV_stat_node_dec.exit.i.i, %20, %17, %13
  %35 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %36 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %36, i8 0, i64 24, i32 8, i1 false) #9
  %37 = load i8* %35, align 1, !tbaa !10
  %38 = icmp eq i8 %37, 0
  br i1 %38, label %39, label %__RV_pmd_set_null.exit

; <label>:39                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %35, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:40                                      ; preds = %__RV_sstrlen.exit
  %41 = bitcast %struct._IO_FILE* %9 to i8*
  %42 = getelementptr inbounds %struct._IO_FILE* %9, i64 1
  %43 = bitcast %struct._IO_FILE* %42 to i8*
  %44 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %44, label %__RV_pmd_set_null.exit, label %45

; <label>:45                                      ; preds = %40
  %46 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %47 = load %struct.__RV_stat_node** %46, align 8, !tbaa !12
  %48 = icmp eq %struct.__RV_stat_node* %47, null
  br i1 %48, label %__RV_pmd_dc_snda.exit.i2, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_stat_node* %47, i64 0, i32 1
  %51 = load i64* %50, align 8, !tbaa !7
  switch i64 %51, label %52 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:52                                      ; preds = %49
  %53 = add i64 %51, -1
  store i64 %53, i64* %50, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %49
  %54 = getelementptr inbounds %struct.__RV_stat_node* %47, i64 0, i32 0
  %55 = load i32* %54, align 4, !tbaa !9
  %56 = icmp eq i32 %55, 4
  %57 = bitcast %struct.__RV_stat_node* %47 to i8*
  tail call void @free(i8* %57) #9
  br i1 %56, label %58, label %__RV_pmd_dc_snda.exit.i2

; <label>:58                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %59 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %60 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %61 = load i8** %60, align 8, !tbaa !13
  %62 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %63 = load i8** %62, align 8, !tbaa !14
  %64 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %59, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %61, i8* %63) #11
  %65 = load i64* @__RV_error_count, align 8, !tbaa !1
  %66 = add i64 %65, 1
  store i64 %66, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %58, %__RV_stat_node_dec.exit.i.i1, %52, %49, %45
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %46, align 8, !tbaa !12
  %67 = tail call noalias i8* @malloc(i64 16) #9
  %68 = icmp eq i8* %67, null
  br i1 %68, label %__RV_stat_node_create.exit.i, label %69

; <label>:69                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %70 = bitcast i8* %67 to %struct.__RV_stat_node*
  %71 = bitcast i8* %67 to i32*
  store i32 4, i32* %71, align 4, !tbaa !9
  %72 = getelementptr inbounds i8* %67, i64 8
  %73 = bitcast i8* %72 to i64*
  store i64 1, i64* %73, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %69, %__RV_pmd_dc_snda.exit.i2
  %.0.i.i = phi %struct.__RV_stat_node* [ %70, %69 ], [ null, %__RV_pmd_dc_snda.exit.i2 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %46, align 8, !tbaa !12
  %74 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %41, i8** %74, align 8, !tbaa !13
  %75 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %43, i8** %75, align 8, !tbaa !14
  %76 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %77 = load i8* %76, align 1, !tbaa !10
  %78 = icmp eq i8 %77, 0
  br i1 %78, label %79, label %__RV_pmd_set_null.exit

; <label>:79                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %76, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %79, %__RV_stat_node_create.exit.i, %40, %39, %__RV_pmd_dc_snda.exit.i, %11
  %80 = icmp eq %struct.__RV_pmd* %mode_pmd, null
  br i1 %80, label %__RV_pmd_free_null_ptr.exit, label %81

; <label>:81                                      ; preds = %__RV_pmd_set_null.exit
  %82 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 3
  %83 = load i8* %82, align 1, !tbaa !10
  %84 = icmp eq i8 %83, 2
  br i1 %84, label %85, label %__RV_pmd_free_null_ptr.exit

; <label>:85                                      ; preds = %81
  %86 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 2
  %87 = load %struct.__RV_stat_node** %86, align 8, !tbaa !12
  %88 = icmp eq %struct.__RV_stat_node* %87, null
  br i1 %88, label %__RV_pmd_free.exit.i, label %89

; <label>:89                                      ; preds = %85
  %90 = getelementptr inbounds %struct.__RV_stat_node* %87, i64 0, i32 1
  %91 = load i64* %90, align 8, !tbaa !7
  switch i64 %91, label %92 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:92                                      ; preds = %89
  %93 = add i64 %91, -1
  store i64 %93, i64* %90, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_stat_node* %87, i64 0, i32 0
  %95 = load i32* %94, align 4, !tbaa !9
  %96 = icmp eq i32 %95, 4
  %97 = bitcast %struct.__RV_stat_node* %87 to i8*
  tail call void @free(i8* %97) #9
  br i1 %96, label %98, label %__RV_pmd_free.exit.i

; <label>:98                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %99 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %100 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 0
  %101 = load i8** %100, align 8, !tbaa !13
  %102 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 1
  %103 = load i8** %102, align 8, !tbaa !14
  %104 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %99, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %101, i8* %103) #11
  %105 = load i64* @__RV_error_count, align 8, !tbaa !1
  %106 = add i64 %105, 1
  store i64 %106, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %98, %__RV_stat_node_dec.exit.i.i.i, %92, %89, %85
  %107 = bitcast %struct.__RV_pmd* %mode_pmd to i8*
  tail call void @free(i8* %107) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set_null.exit, %81, %__RV_pmd_free.exit.i
  ret %struct._IO_FILE* %9
}

; Function Attrs: nounwind
declare noalias %struct._IO_FILE* @fdopen(i32, i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_feof(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @feof(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @feof(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_ferror(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @ferror(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind readonly
declare i32 @ferror(%struct._IO_FILE* nocapture) #7

; Function Attrs: nounwind uwtable
define i32 @_RV_fflush(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @fflush(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @fflush(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fgetc(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @fgetc(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @fgetc(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fgetpos(%struct.__RV_pmd* %fp_pmd, %struct.__RV_pmd* %pos_pmd, %struct._IO_FILE* %fp, %struct._G_fpos_t* %pos, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %p_line, i32 %p_col, i8* %p_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = bitcast %struct._G_fpos_t* %pos to i8*
  %4 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pos_pmd, i8* %3, i64 16, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %5 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %5, label %__RV_pmd_free_null_ptr.exit, label %6

; <label>:6                                       ; preds = %0
  %7 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %8 = load i8* %7, align 1, !tbaa !10
  %9 = icmp eq i8 %8, 2
  br i1 %9, label %10, label %__RV_pmd_free_null_ptr.exit

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %12 = load %struct.__RV_stat_node** %11, align 8, !tbaa !12
  %13 = icmp eq %struct.__RV_stat_node* %12, null
  br i1 %13, label %__RV_pmd_free.exit.i, label %14

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 1
  %16 = load i64* %15, align 8, !tbaa !7
  switch i64 %16, label %17 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:17                                      ; preds = %14
  %18 = add i64 %16, -1
  store i64 %18, i64* %15, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 0
  %20 = load i32* %19, align 4, !tbaa !9
  %21 = icmp eq i32 %20, 4
  %22 = bitcast %struct.__RV_stat_node* %12 to i8*
  tail call void @free(i8* %22) #9
  br i1 %21, label %23, label %__RV_pmd_free.exit.i

; <label>:23                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %26 = load i8** %25, align 8, !tbaa !13
  %27 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %28 = load i8** %27, align 8, !tbaa !14
  %29 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %24, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %26, i8* %28) #11
  %30 = load i64* @__RV_error_count, align 8, !tbaa !1
  %31 = add i64 %30, 1
  store i64 %31, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %23, %__RV_stat_node_dec.exit.i.i.i, %17, %14, %10
  %32 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %32) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %6, %__RV_pmd_free.exit.i
  %33 = icmp eq %struct.__RV_pmd* %pos_pmd, null
  br i1 %33, label %__RV_pmd_free_null_ptr.exit3, label %34

; <label>:34                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %35 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 3
  %36 = load i8* %35, align 1, !tbaa !10
  %37 = icmp eq i8 %36, 2
  br i1 %37, label %38, label %__RV_pmd_free_null_ptr.exit3

; <label>:38                                      ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 2
  %40 = load %struct.__RV_stat_node** %39, align 8, !tbaa !12
  %41 = icmp eq %struct.__RV_stat_node* %40, null
  br i1 %41, label %__RV_pmd_free.exit.i2, label %42

; <label>:42                                      ; preds = %38
  %43 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 1
  %44 = load i64* %43, align 8, !tbaa !7
  switch i64 %44, label %45 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:45                                      ; preds = %42
  %46 = add i64 %44, -1
  store i64 %46, i64* %43, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 0
  %48 = load i32* %47, align 4, !tbaa !9
  %49 = icmp eq i32 %48, 4
  %50 = bitcast %struct.__RV_stat_node* %40 to i8*
  tail call void @free(i8* %50) #9
  br i1 %49, label %51, label %__RV_pmd_free.exit.i2

; <label>:51                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %52 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %53 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 0
  %54 = load i8** %53, align 8, !tbaa !13
  %55 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 1
  %56 = load i8** %55, align 8, !tbaa !14
  %57 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %52, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %54, i8* %56) #11
  %58 = load i64* @__RV_error_count, align 8, !tbaa !1
  %59 = add i64 %58, 1
  store i64 %59, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %51, %__RV_stat_node_dec.exit.i.i.i1, %45, %42, %38
  %60 = bitcast %struct.__RV_pmd* %pos_pmd to i8*
  tail call void @free(i8* %60) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %34, %__RV_pmd_free.exit.i2
  %61 = tail call i32 @fgetpos(%struct._IO_FILE* %fp, %struct._G_fpos_t* %pos) #9
  ret i32 %61
}

; Function Attrs: nounwind
declare i32 @fgetpos(%struct._IO_FILE* nocapture, %struct._G_fpos_t* nocapture) #1

; Function Attrs: nounwind uwtable
define i8* @_RV_fgets(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %fp_pmd, i8* %str, i32 %n, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = tail call i8* @fgets(i8* %str, i32 %n, %struct._IO_FILE* %fp) #9
  %4 = icmp eq i8* %str, null
  br i1 %4, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %5 = load i8* %str, align 1, !tbaa !29
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %8, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %7, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %7 = add nsw i32 %length.02.i4, 1
  %8 = getelementptr inbounds i8* %.01.i5, i64 1
  %9 = load i8* %8, align 1, !tbaa !29
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %11 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %12 = icmp eq i8* %3, null
  br i1 %12, label %13, label %42

; <label>:13                                      ; preds = %__RV_sstrlen.exit
  %14 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %14, label %__RV_pmd_set_null.exit, label %15

; <label>:15                                      ; preds = %13
  %16 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !12
  %18 = icmp eq %struct.__RV_stat_node* %17, null
  br i1 %18, label %__RV_pmd_dc_snda.exit.i, label %19

; <label>:19                                      ; preds = %15
  %20 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 1
  %21 = load i64* %20, align 8, !tbaa !7
  switch i64 %21, label %22 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:22                                      ; preds = %19
  %23 = add i64 %21, -1
  store i64 %23, i64* %20, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %19
  %24 = getelementptr inbounds %struct.__RV_stat_node* %17, i64 0, i32 0
  %25 = load i32* %24, align 4, !tbaa !9
  %26 = icmp eq i32 %25, 4
  %27 = bitcast %struct.__RV_stat_node* %17 to i8*
  tail call void @free(i8* %27) #9
  br i1 %26, label %28, label %__RV_pmd_dc_snda.exit.i

; <label>:28                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %29 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %30 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %31 = load i8** %30, align 8, !tbaa !13
  %32 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %33 = load i8** %32, align 8, !tbaa !14
  %34 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %29, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %31, i8* %33) #11
  %35 = load i64* @__RV_error_count, align 8, !tbaa !1
  %36 = add i64 %35, 1
  store i64 %36, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %28, %__RV_stat_node_dec.exit.i.i, %22, %19, %15
  %37 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %38 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %38, i8 0, i64 24, i32 8, i1 false) #9
  %39 = load i8* %37, align 1, !tbaa !10
  %40 = icmp eq i8 %39, 0
  br i1 %40, label %41, label %__RV_pmd_set_null.exit

; <label>:41                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %37, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:42                                      ; preds = %__RV_sstrlen.exit
  %43 = tail call %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %str_pmd)
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %41, %__RV_pmd_dc_snda.exit.i, %13, %42
  %44 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %44, label %__RV_pmd_free_null_ptr.exit3, label %45

; <label>:45                                      ; preds = %__RV_pmd_set_null.exit
  %46 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %47 = load i8* %46, align 1, !tbaa !10
  %48 = icmp eq i8 %47, 2
  br i1 %48, label %49, label %__RV_pmd_free_null_ptr.exit3

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %51 = load %struct.__RV_stat_node** %50, align 8, !tbaa !12
  %52 = icmp eq %struct.__RV_stat_node* %51, null
  br i1 %52, label %__RV_pmd_free.exit.i2, label %53

; <label>:53                                      ; preds = %49
  %54 = getelementptr inbounds %struct.__RV_stat_node* %51, i64 0, i32 1
  %55 = load i64* %54, align 8, !tbaa !7
  switch i64 %55, label %56 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:56                                      ; preds = %53
  %57 = add i64 %55, -1
  store i64 %57, i64* %54, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %53
  %58 = getelementptr inbounds %struct.__RV_stat_node* %51, i64 0, i32 0
  %59 = load i32* %58, align 4, !tbaa !9
  %60 = icmp eq i32 %59, 4
  %61 = bitcast %struct.__RV_stat_node* %51 to i8*
  tail call void @free(i8* %61) #9
  br i1 %60, label %62, label %__RV_pmd_free.exit.i2

; <label>:62                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %63 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %64 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %65 = load i8** %64, align 8, !tbaa !13
  %66 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %67 = load i8** %66, align 8, !tbaa !14
  %68 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %63, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %65, i8* %67) #11
  %69 = load i64* @__RV_error_count, align 8, !tbaa !1
  %70 = add i64 %69, 1
  store i64 %70, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %62, %__RV_stat_node_dec.exit.i.i.i1, %56, %53, %49
  %71 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %71) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_set_null.exit, %45, %__RV_pmd_free.exit.i2
  %72 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %72, label %__RV_pmd_free_null_ptr.exit, label %73

; <label>:73                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %74 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %75 = load i8* %74, align 1, !tbaa !10
  %76 = icmp eq i8 %75, 2
  br i1 %76, label %77, label %__RV_pmd_free_null_ptr.exit

; <label>:77                                      ; preds = %73
  %78 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %79 = load %struct.__RV_stat_node** %78, align 8, !tbaa !12
  %80 = icmp eq %struct.__RV_stat_node* %79, null
  br i1 %80, label %__RV_pmd_free.exit.i, label %81

; <label>:81                                      ; preds = %77
  %82 = getelementptr inbounds %struct.__RV_stat_node* %79, i64 0, i32 1
  %83 = load i64* %82, align 8, !tbaa !7
  switch i64 %83, label %84 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:84                                      ; preds = %81
  %85 = add i64 %83, -1
  store i64 %85, i64* %82, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %81
  %86 = getelementptr inbounds %struct.__RV_stat_node* %79, i64 0, i32 0
  %87 = load i32* %86, align 4, !tbaa !9
  %88 = icmp eq i32 %87, 4
  %89 = bitcast %struct.__RV_stat_node* %79 to i8*
  tail call void @free(i8* %89) #9
  br i1 %88, label %90, label %__RV_pmd_free.exit.i

; <label>:90                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %91 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %92 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %93 = load i8** %92, align 8, !tbaa !13
  %94 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %95 = load i8** %94, align 8, !tbaa !14
  %96 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %91, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %93, i8* %95) #11
  %97 = load i64* @__RV_error_count, align 8, !tbaa !1
  %98 = add i64 %97, 1
  store i64 %98, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %90, %__RV_stat_node_dec.exit.i.i.i, %84, %81, %77
  %99 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %99) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %73, %__RV_pmd_free.exit.i
  ret i8* %3
}

; Function Attrs: nounwind
declare i8* @fgets(i8*, i32, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fileno(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @fileno(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @fileno(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define %struct._IO_FILE* @_RV_fopen(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %filename_pmd, %struct.__RV_pmd* %mode_pmd, i8* %filename, i8* %mode, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %m_line, i32 %m_col, i8* %m_name) #0 {
  %1 = icmp eq i8* %filename, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %filename, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i14 = phi i8* [ %5, %.lr.ph.i ], [ %filename, %.lr.ph.i.preheader ]
  %length.02.i13 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i13, 1
  %5 = getelementptr inbounds i8* %.01.i14, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i13, 2
  %phitmp21 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp21, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %filename_pmd, i8* %filename, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = icmp eq i8* %mode, null
  br i1 %9, label %__RV_sstrlen.exit5, label %.lr.ph.i3.preheader

.lr.ph.i3.preheader:                              ; preds = %__RV_sstrlen.exit
  %10 = load i8* %mode, align 1, !tbaa !29
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.lr.ph.i3.preheader, %.lr.ph.i3
  %.01.i212 = phi i8* [ %13, %.lr.ph.i3 ], [ %mode, %.lr.ph.i3.preheader ]
  %length.02.i111 = phi i32 [ %12, %.lr.ph.i3 ], [ 0, %.lr.ph.i3.preheader ]
  %12 = add nsw i32 %length.02.i111, 1
  %13 = getelementptr inbounds i8* %.01.i212, i64 1
  %14 = load i8* %13, align 1, !tbaa !29
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %__RV_sstrlen.exit5.loopexit, label %.lr.ph.i3

__RV_sstrlen.exit5.loopexit:                      ; preds = %.lr.ph.i3
  %phitmp22 = add i32 %length.02.i111, 2
  %phitmp23 = sext i32 %phitmp22 to i64
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %__RV_sstrlen.exit5.loopexit, %.lr.ph.i3.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i4 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %.lr.ph.i3.preheader ], [ %phitmp23, %__RV_sstrlen.exit5.loopexit ]
  %16 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %mode_pmd, i8* %mode, i64 %length.0.lcssa.i4, i8* %file_name, i8* %func_name, i32 %m_line, i32 %m_col, i8* %m_name)
  %17 = tail call %struct._IO_FILE* @fopen(i8* %filename, i8* %mode) #9
  %18 = icmp eq %struct._IO_FILE* %17, null
  br i1 %18, label %19, label %48

; <label>:19                                      ; preds = %__RV_sstrlen.exit5
  %20 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %20, label %__RV_pmd_set_null.exit, label %21

; <label>:21                                      ; preds = %19
  %22 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %23 = load %struct.__RV_stat_node** %22, align 8, !tbaa !12
  %24 = icmp eq %struct.__RV_stat_node* %23, null
  br i1 %24, label %__RV_pmd_dc_snda.exit.i, label %25

; <label>:25                                      ; preds = %21
  %26 = getelementptr inbounds %struct.__RV_stat_node* %23, i64 0, i32 1
  %27 = load i64* %26, align 8, !tbaa !7
  switch i64 %27, label %28 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:28                                      ; preds = %25
  %29 = add i64 %27, -1
  store i64 %29, i64* %26, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %25
  %30 = getelementptr inbounds %struct.__RV_stat_node* %23, i64 0, i32 0
  %31 = load i32* %30, align 4, !tbaa !9
  %32 = icmp eq i32 %31, 4
  %33 = bitcast %struct.__RV_stat_node* %23 to i8*
  tail call void @free(i8* %33) #9
  br i1 %32, label %34, label %__RV_pmd_dc_snda.exit.i

; <label>:34                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %35 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %36 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %37 = load i8** %36, align 8, !tbaa !13
  %38 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %39 = load i8** %38, align 8, !tbaa !14
  %40 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %35, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %37, i8* %39) #11
  %41 = load i64* @__RV_error_count, align 8, !tbaa !1
  %42 = add i64 %41, 1
  store i64 %42, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %34, %__RV_stat_node_dec.exit.i.i, %28, %25, %21
  %43 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %44 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %44, i8 0, i64 24, i32 8, i1 false) #9
  %45 = load i8* %43, align 1, !tbaa !10
  %46 = icmp eq i8 %45, 0
  br i1 %46, label %47, label %__RV_pmd_set_null.exit

; <label>:47                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %43, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:48                                      ; preds = %__RV_sstrlen.exit5
  %49 = bitcast %struct._IO_FILE* %17 to i8*
  %50 = getelementptr inbounds %struct._IO_FILE* %17, i64 1
  %51 = bitcast %struct._IO_FILE* %50 to i8*
  %52 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %52, label %__RV_pmd_set_null.exit, label %53

; <label>:53                                      ; preds = %48
  %54 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %55 = load %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %56 = icmp eq %struct.__RV_stat_node* %55, null
  br i1 %56, label %__RV_pmd_dc_snda.exit.i7, label %57

; <label>:57                                      ; preds = %53
  %58 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 1
  %59 = load i64* %58, align 8, !tbaa !7
  switch i64 %59, label %60 [
    i64 0, label %__RV_pmd_dc_snda.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i6
  ]

; <label>:60                                      ; preds = %57
  %61 = add i64 %59, -1
  store i64 %61, i64* %58, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i7

__RV_stat_node_dec.exit.i.i6:                     ; preds = %57
  %62 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 0
  %63 = load i32* %62, align 4, !tbaa !9
  %64 = icmp eq i32 %63, 4
  %65 = bitcast %struct.__RV_stat_node* %55 to i8*
  tail call void @free(i8* %65) #9
  br i1 %64, label %66, label %__RV_pmd_dc_snda.exit.i7

; <label>:66                                      ; preds = %__RV_stat_node_dec.exit.i.i6
  %67 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %68 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %69 = load i8** %68, align 8, !tbaa !13
  %70 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %71 = load i8** %70, align 8, !tbaa !14
  %72 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %67, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %69, i8* %71) #11
  %73 = load i64* @__RV_error_count, align 8, !tbaa !1
  %74 = add i64 %73, 1
  store i64 %74, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i7

__RV_pmd_dc_snda.exit.i7:                         ; preds = %66, %__RV_stat_node_dec.exit.i.i6, %60, %57, %53
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %75 = tail call noalias i8* @malloc(i64 16) #9
  %76 = icmp eq i8* %75, null
  br i1 %76, label %__RV_stat_node_create.exit.i, label %77

; <label>:77                                      ; preds = %__RV_pmd_dc_snda.exit.i7
  %78 = bitcast i8* %75 to %struct.__RV_stat_node*
  %79 = bitcast i8* %75 to i32*
  store i32 4, i32* %79, align 4, !tbaa !9
  %80 = getelementptr inbounds i8* %75, i64 8
  %81 = bitcast i8* %80 to i64*
  store i64 1, i64* %81, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %77, %__RV_pmd_dc_snda.exit.i7
  %.0.i.i = phi %struct.__RV_stat_node* [ %78, %77 ], [ null, %__RV_pmd_dc_snda.exit.i7 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %82 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %49, i8** %82, align 8, !tbaa !13
  %83 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %51, i8** %83, align 8, !tbaa !14
  %84 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %85 = load i8* %84, align 1, !tbaa !10
  %86 = icmp eq i8 %85, 0
  br i1 %86, label %87, label %__RV_pmd_set_null.exit

; <label>:87                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %84, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %87, %__RV_stat_node_create.exit.i, %48, %47, %__RV_pmd_dc_snda.exit.i, %19
  %88 = icmp eq %struct.__RV_pmd* %filename_pmd, null
  br i1 %88, label %__RV_pmd_free_null_ptr.exit10, label %89

; <label>:89                                      ; preds = %__RV_pmd_set_null.exit
  %90 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 3
  %91 = load i8* %90, align 1, !tbaa !10
  %92 = icmp eq i8 %91, 2
  br i1 %92, label %93, label %__RV_pmd_free_null_ptr.exit10

; <label>:93                                      ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 2
  %95 = load %struct.__RV_stat_node** %94, align 8, !tbaa !12
  %96 = icmp eq %struct.__RV_stat_node* %95, null
  br i1 %96, label %__RV_pmd_free.exit.i9, label %97

; <label>:97                                      ; preds = %93
  %98 = getelementptr inbounds %struct.__RV_stat_node* %95, i64 0, i32 1
  %99 = load i64* %98, align 8, !tbaa !7
  switch i64 %99, label %100 [
    i64 0, label %__RV_pmd_free.exit.i9
    i64 1, label %__RV_stat_node_dec.exit.i.i.i8
  ]

; <label>:100                                     ; preds = %97
  %101 = add i64 %99, -1
  store i64 %101, i64* %98, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i9

__RV_stat_node_dec.exit.i.i.i8:                   ; preds = %97
  %102 = getelementptr inbounds %struct.__RV_stat_node* %95, i64 0, i32 0
  %103 = load i32* %102, align 4, !tbaa !9
  %104 = icmp eq i32 %103, 4
  %105 = bitcast %struct.__RV_stat_node* %95 to i8*
  tail call void @free(i8* %105) #9
  br i1 %104, label %106, label %__RV_pmd_free.exit.i9

; <label>:106                                     ; preds = %__RV_stat_node_dec.exit.i.i.i8
  %107 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %108 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 0
  %109 = load i8** %108, align 8, !tbaa !13
  %110 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 1
  %111 = load i8** %110, align 8, !tbaa !14
  %112 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %107, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %109, i8* %111) #11
  %113 = load i64* @__RV_error_count, align 8, !tbaa !1
  %114 = add i64 %113, 1
  store i64 %114, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i9

__RV_pmd_free.exit.i9:                            ; preds = %106, %__RV_stat_node_dec.exit.i.i.i8, %100, %97, %93
  %115 = bitcast %struct.__RV_pmd* %filename_pmd to i8*
  tail call void @free(i8* %115) #9
  br label %__RV_pmd_free_null_ptr.exit10

__RV_pmd_free_null_ptr.exit10:                    ; preds = %__RV_pmd_set_null.exit, %89, %__RV_pmd_free.exit.i9
  %116 = icmp eq %struct.__RV_pmd* %mode_pmd, null
  br i1 %116, label %__RV_pmd_free_null_ptr.exit, label %117

; <label>:117                                     ; preds = %__RV_pmd_free_null_ptr.exit10
  %118 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 3
  %119 = load i8* %118, align 1, !tbaa !10
  %120 = icmp eq i8 %119, 2
  br i1 %120, label %121, label %__RV_pmd_free_null_ptr.exit

; <label>:121                                     ; preds = %117
  %122 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 2
  %123 = load %struct.__RV_stat_node** %122, align 8, !tbaa !12
  %124 = icmp eq %struct.__RV_stat_node* %123, null
  br i1 %124, label %__RV_pmd_free.exit.i, label %125

; <label>:125                                     ; preds = %121
  %126 = getelementptr inbounds %struct.__RV_stat_node* %123, i64 0, i32 1
  %127 = load i64* %126, align 8, !tbaa !7
  switch i64 %127, label %128 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:128                                     ; preds = %125
  %129 = add i64 %127, -1
  store i64 %129, i64* %126, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %125
  %130 = getelementptr inbounds %struct.__RV_stat_node* %123, i64 0, i32 0
  %131 = load i32* %130, align 4, !tbaa !9
  %132 = icmp eq i32 %131, 4
  %133 = bitcast %struct.__RV_stat_node* %123 to i8*
  tail call void @free(i8* %133) #9
  br i1 %132, label %134, label %__RV_pmd_free.exit.i

; <label>:134                                     ; preds = %__RV_stat_node_dec.exit.i.i.i
  %135 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %136 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 0
  %137 = load i8** %136, align 8, !tbaa !13
  %138 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 1
  %139 = load i8** %138, align 8, !tbaa !14
  %140 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %135, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %137, i8* %139) #11
  %141 = load i64* @__RV_error_count, align 8, !tbaa !1
  %142 = add i64 %141, 1
  store i64 %142, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %134, %__RV_stat_node_dec.exit.i.i.i, %128, %125, %121
  %143 = bitcast %struct.__RV_pmd* %mode_pmd to i8*
  tail call void @free(i8* %143) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit10, %117, %__RV_pmd_free.exit.i
  ret %struct._IO_FILE* %17
}

; Function Attrs: nounwind
declare noalias %struct._IO_FILE* @fopen(i8* nocapture readonly, i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fputc(%struct.__RV_pmd* %fp_pmd, i32 %ch, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @fputc(i32 %ch, %struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @fputc(i32, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fputs(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %fp_pmd, i8* %str, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i4, 1
  %5 = getelementptr inbounds i8* %.01.i5, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = bitcast %struct._IO_FILE* %fp to i8*
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %9, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %11 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %11, label %__RV_pmd_free_null_ptr.exit3, label %12

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %14 = load i8* %13, align 1, !tbaa !10
  %15 = icmp eq i8 %14, 2
  br i1 %15, label %16, label %__RV_pmd_free_null_ptr.exit3

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %18 = load %struct.__RV_stat_node** %17, align 8, !tbaa !12
  %19 = icmp eq %struct.__RV_stat_node* %18, null
  br i1 %19, label %__RV_pmd_free.exit.i2, label %20

; <label>:20                                      ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 1
  %22 = load i64* %21, align 8, !tbaa !7
  switch i64 %22, label %23 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:23                                      ; preds = %20
  %24 = add i64 %22, -1
  store i64 %24, i64* %21, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %20
  %25 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 0
  %26 = load i32* %25, align 4, !tbaa !9
  %27 = icmp eq i32 %26, 4
  %28 = bitcast %struct.__RV_stat_node* %18 to i8*
  tail call void @free(i8* %28) #9
  br i1 %27, label %29, label %__RV_pmd_free.exit.i2

; <label>:29                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %30 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %32 = load i8** %31, align 8, !tbaa !13
  %33 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %34 = load i8** %33, align 8, !tbaa !14
  %35 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %30, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %32, i8* %34) #11
  %36 = load i64* @__RV_error_count, align 8, !tbaa !1
  %37 = add i64 %36, 1
  store i64 %37, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %29, %__RV_stat_node_dec.exit.i.i.i1, %23, %20, %16
  %38 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %38) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_sstrlen.exit, %12, %__RV_pmd_free.exit.i2
  %39 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %39, label %__RV_pmd_free_null_ptr.exit, label %40

; <label>:40                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %41 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %42 = load i8* %41, align 1, !tbaa !10
  %43 = icmp eq i8 %42, 2
  br i1 %43, label %44, label %__RV_pmd_free_null_ptr.exit

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !12
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_pmd_free.exit.i, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_pmd_free.exit.i

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !13
  %61 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %62 = load i8** %61, align 8, !tbaa !14
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %57, %__RV_stat_node_dec.exit.i.i.i, %51, %48, %44
  %66 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %66) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %40, %__RV_pmd_free.exit.i
  %67 = tail call i32 @fputs(i8* %str, %struct._IO_FILE* %fp) #9
  ret i32 %67
}

; Function Attrs: nounwind
declare i32 @fputs(i8* nocapture readonly, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_fread(%struct.__RV_pmd* %ptr_pmd, %struct.__RV_pmd* %fp_pmd, i8* %ptr, i64 %size, i64 %nmemb, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = mul i64 %nmemb, %size
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %ptr_pmd, i8* %ptr, i64 %1, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %3 = bitcast %struct._IO_FILE* %fp to i8*
  %4 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %3, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %5 = icmp eq %struct.__RV_pmd* %ptr_pmd, null
  br i1 %5, label %__RV_pmd_free_null_ptr.exit, label %6

; <label>:6                                       ; preds = %0
  %7 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 3
  %8 = load i8* %7, align 1, !tbaa !10
  %9 = icmp eq i8 %8, 2
  br i1 %9, label %10, label %__RV_pmd_free_null_ptr.exit

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %12 = load %struct.__RV_stat_node** %11, align 8, !tbaa !12
  %13 = icmp eq %struct.__RV_stat_node* %12, null
  br i1 %13, label %__RV_pmd_free.exit.i, label %14

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 1
  %16 = load i64* %15, align 8, !tbaa !7
  switch i64 %16, label %17 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:17                                      ; preds = %14
  %18 = add i64 %16, -1
  store i64 %18, i64* %15, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 0
  %20 = load i32* %19, align 4, !tbaa !9
  %21 = icmp eq i32 %20, 4
  %22 = bitcast %struct.__RV_stat_node* %12 to i8*
  tail call void @free(i8* %22) #9
  br i1 %21, label %23, label %__RV_pmd_free.exit.i

; <label>:23                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %25 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %26 = load i8** %25, align 8, !tbaa !13
  %27 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %28 = load i8** %27, align 8, !tbaa !14
  %29 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %24, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %26, i8* %28) #11
  %30 = load i64* @__RV_error_count, align 8, !tbaa !1
  %31 = add i64 %30, 1
  store i64 %31, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %23, %__RV_stat_node_dec.exit.i.i.i, %17, %14, %10
  %32 = bitcast %struct.__RV_pmd* %ptr_pmd to i8*
  tail call void @free(i8* %32) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %6, %__RV_pmd_free.exit.i
  %33 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %33, label %__RV_pmd_free_null_ptr.exit3, label %34

; <label>:34                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %35 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %36 = load i8* %35, align 1, !tbaa !10
  %37 = icmp eq i8 %36, 2
  br i1 %37, label %38, label %__RV_pmd_free_null_ptr.exit3

; <label>:38                                      ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %40 = load %struct.__RV_stat_node** %39, align 8, !tbaa !12
  %41 = icmp eq %struct.__RV_stat_node* %40, null
  br i1 %41, label %__RV_pmd_free.exit.i2, label %42

; <label>:42                                      ; preds = %38
  %43 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 1
  %44 = load i64* %43, align 8, !tbaa !7
  switch i64 %44, label %45 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:45                                      ; preds = %42
  %46 = add i64 %44, -1
  store i64 %46, i64* %43, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 0
  %48 = load i32* %47, align 4, !tbaa !9
  %49 = icmp eq i32 %48, 4
  %50 = bitcast %struct.__RV_stat_node* %40 to i8*
  tail call void @free(i8* %50) #9
  br i1 %49, label %51, label %__RV_pmd_free.exit.i2

; <label>:51                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %52 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %53 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %54 = load i8** %53, align 8, !tbaa !13
  %55 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %56 = load i8** %55, align 8, !tbaa !14
  %57 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %52, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %54, i8* %56) #11
  %58 = load i64* @__RV_error_count, align 8, !tbaa !1
  %59 = add i64 %58, 1
  store i64 %59, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %51, %__RV_stat_node_dec.exit.i.i.i1, %45, %42, %38
  %60 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %60) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %34, %__RV_pmd_free.exit.i2
  %61 = tail call i64 @fread(i8* %ptr, i64 %size, i64 %nmemb, %struct._IO_FILE* %fp) #9
  ret i64 %61
}

; Function Attrs: nounwind
declare i64 @fread(i8* nocapture, i64, i64, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define %struct._IO_FILE* @_RV_freopen(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %filename_pmd, %struct.__RV_pmd* %mode_pmd, %struct.__RV_pmd* %fp_pmd, i8* %filename, i8* %mode, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %m_line, i32 %m_col, i8* %m_name, i32 %p_line, i32 %p_col, i8* %p_name) #0 {
  %1 = icmp eq i8* %filename, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %filename, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i17 = phi i8* [ %5, %.lr.ph.i ], [ %filename, %.lr.ph.i.preheader ]
  %length.02.i16 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i16, 1
  %5 = getelementptr inbounds i8* %.01.i17, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i16, 2
  %phitmp24 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp24, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %filename_pmd, i8* %filename, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = icmp eq i8* %mode, null
  br i1 %9, label %__RV_sstrlen.exit5, label %.lr.ph.i3.preheader

.lr.ph.i3.preheader:                              ; preds = %__RV_sstrlen.exit
  %10 = load i8* %mode, align 1, !tbaa !29
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.lr.ph.i3.preheader, %.lr.ph.i3
  %.01.i215 = phi i8* [ %13, %.lr.ph.i3 ], [ %mode, %.lr.ph.i3.preheader ]
  %length.02.i114 = phi i32 [ %12, %.lr.ph.i3 ], [ 0, %.lr.ph.i3.preheader ]
  %12 = add nsw i32 %length.02.i114, 1
  %13 = getelementptr inbounds i8* %.01.i215, i64 1
  %14 = load i8* %13, align 1, !tbaa !29
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %__RV_sstrlen.exit5.loopexit, label %.lr.ph.i3

__RV_sstrlen.exit5.loopexit:                      ; preds = %.lr.ph.i3
  %phitmp25 = add i32 %length.02.i114, 2
  %phitmp26 = sext i32 %phitmp25 to i64
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %__RV_sstrlen.exit5.loopexit, %.lr.ph.i3.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i4 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %.lr.ph.i3.preheader ], [ %phitmp26, %__RV_sstrlen.exit5.loopexit ]
  %16 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %mode_pmd, i8* %mode, i64 %length.0.lcssa.i4, i8* %file_name, i8* %func_name, i32 %m_line, i32 %m_col, i8* %m_name)
  %17 = bitcast %struct._IO_FILE* %fp to i8*
  %18 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %17, i64 216, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %19 = tail call %struct._IO_FILE* @freopen(i8* %filename, i8* %mode, %struct._IO_FILE* %fp) #9
  %20 = icmp eq %struct._IO_FILE* %19, null
  br i1 %20, label %21, label %50

; <label>:21                                      ; preds = %__RV_sstrlen.exit5
  %22 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %22, label %__RV_pmd_set_null.exit, label %23

; <label>:23                                      ; preds = %21
  %24 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %25 = load %struct.__RV_stat_node** %24, align 8, !tbaa !12
  %26 = icmp eq %struct.__RV_stat_node* %25, null
  br i1 %26, label %__RV_pmd_dc_snda.exit.i, label %27

; <label>:27                                      ; preds = %23
  %28 = getelementptr inbounds %struct.__RV_stat_node* %25, i64 0, i32 1
  %29 = load i64* %28, align 8, !tbaa !7
  switch i64 %29, label %30 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:30                                      ; preds = %27
  %31 = add i64 %29, -1
  store i64 %31, i64* %28, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %27
  %32 = getelementptr inbounds %struct.__RV_stat_node* %25, i64 0, i32 0
  %33 = load i32* %32, align 4, !tbaa !9
  %34 = icmp eq i32 %33, 4
  %35 = bitcast %struct.__RV_stat_node* %25 to i8*
  tail call void @free(i8* %35) #9
  br i1 %34, label %36, label %__RV_pmd_dc_snda.exit.i

; <label>:36                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %37 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %38 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %39 = load i8** %38, align 8, !tbaa !13
  %40 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %41 = load i8** %40, align 8, !tbaa !14
  %42 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %37, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %39, i8* %41) #11
  %43 = load i64* @__RV_error_count, align 8, !tbaa !1
  %44 = add i64 %43, 1
  store i64 %44, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %36, %__RV_stat_node_dec.exit.i.i, %30, %27, %23
  %45 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %46 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %46, i8 0, i64 24, i32 8, i1 false) #9
  %47 = load i8* %45, align 1, !tbaa !10
  %48 = icmp eq i8 %47, 0
  br i1 %48, label %49, label %__RV_pmd_set_null.exit

; <label>:49                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %45, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:50                                      ; preds = %__RV_sstrlen.exit5
  %51 = bitcast %struct._IO_FILE* %19 to i8*
  %52 = getelementptr inbounds %struct._IO_FILE* %19, i64 1
  %53 = bitcast %struct._IO_FILE* %52 to i8*
  %54 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %54, label %__RV_pmd_set_null.exit, label %55

; <label>:55                                      ; preds = %50
  %56 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %57 = load %struct.__RV_stat_node** %56, align 8, !tbaa !12
  %58 = icmp eq %struct.__RV_stat_node* %57, null
  br i1 %58, label %__RV_pmd_dc_snda.exit.i7, label %59

; <label>:59                                      ; preds = %55
  %60 = getelementptr inbounds %struct.__RV_stat_node* %57, i64 0, i32 1
  %61 = load i64* %60, align 8, !tbaa !7
  switch i64 %61, label %62 [
    i64 0, label %__RV_pmd_dc_snda.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i6
  ]

; <label>:62                                      ; preds = %59
  %63 = add i64 %61, -1
  store i64 %63, i64* %60, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i7

__RV_stat_node_dec.exit.i.i6:                     ; preds = %59
  %64 = getelementptr inbounds %struct.__RV_stat_node* %57, i64 0, i32 0
  %65 = load i32* %64, align 4, !tbaa !9
  %66 = icmp eq i32 %65, 4
  %67 = bitcast %struct.__RV_stat_node* %57 to i8*
  tail call void @free(i8* %67) #9
  br i1 %66, label %68, label %__RV_pmd_dc_snda.exit.i7

; <label>:68                                      ; preds = %__RV_stat_node_dec.exit.i.i6
  %69 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %70 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %71 = load i8** %70, align 8, !tbaa !13
  %72 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %73 = load i8** %72, align 8, !tbaa !14
  %74 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %69, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %71, i8* %73) #11
  %75 = load i64* @__RV_error_count, align 8, !tbaa !1
  %76 = add i64 %75, 1
  store i64 %76, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i7

__RV_pmd_dc_snda.exit.i7:                         ; preds = %68, %__RV_stat_node_dec.exit.i.i6, %62, %59, %55
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %56, align 8, !tbaa !12
  %77 = tail call noalias i8* @malloc(i64 16) #9
  %78 = icmp eq i8* %77, null
  br i1 %78, label %__RV_stat_node_create.exit.i, label %79

; <label>:79                                      ; preds = %__RV_pmd_dc_snda.exit.i7
  %80 = bitcast i8* %77 to %struct.__RV_stat_node*
  %81 = bitcast i8* %77 to i32*
  store i32 4, i32* %81, align 4, !tbaa !9
  %82 = getelementptr inbounds i8* %77, i64 8
  %83 = bitcast i8* %82 to i64*
  store i64 1, i64* %83, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %79, %__RV_pmd_dc_snda.exit.i7
  %.0.i.i = phi %struct.__RV_stat_node* [ %80, %79 ], [ null, %__RV_pmd_dc_snda.exit.i7 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %56, align 8, !tbaa !12
  %84 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %51, i8** %84, align 8, !tbaa !13
  %85 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %53, i8** %85, align 8, !tbaa !14
  %86 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %87 = load i8* %86, align 1, !tbaa !10
  %88 = icmp eq i8 %87, 0
  br i1 %88, label %89, label %__RV_pmd_set_null.exit

; <label>:89                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %86, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %89, %__RV_stat_node_create.exit.i, %50, %49, %__RV_pmd_dc_snda.exit.i, %21
  %90 = icmp eq %struct.__RV_pmd* %filename_pmd, null
  br i1 %90, label %__RV_pmd_free_null_ptr.exit10, label %91

; <label>:91                                      ; preds = %__RV_pmd_set_null.exit
  %92 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 3
  %93 = load i8* %92, align 1, !tbaa !10
  %94 = icmp eq i8 %93, 2
  br i1 %94, label %95, label %__RV_pmd_free_null_ptr.exit10

; <label>:95                                      ; preds = %91
  %96 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 2
  %97 = load %struct.__RV_stat_node** %96, align 8, !tbaa !12
  %98 = icmp eq %struct.__RV_stat_node* %97, null
  br i1 %98, label %__RV_pmd_free.exit.i9, label %99

; <label>:99                                      ; preds = %95
  %100 = getelementptr inbounds %struct.__RV_stat_node* %97, i64 0, i32 1
  %101 = load i64* %100, align 8, !tbaa !7
  switch i64 %101, label %102 [
    i64 0, label %__RV_pmd_free.exit.i9
    i64 1, label %__RV_stat_node_dec.exit.i.i.i8
  ]

; <label>:102                                     ; preds = %99
  %103 = add i64 %101, -1
  store i64 %103, i64* %100, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i9

__RV_stat_node_dec.exit.i.i.i8:                   ; preds = %99
  %104 = getelementptr inbounds %struct.__RV_stat_node* %97, i64 0, i32 0
  %105 = load i32* %104, align 4, !tbaa !9
  %106 = icmp eq i32 %105, 4
  %107 = bitcast %struct.__RV_stat_node* %97 to i8*
  tail call void @free(i8* %107) #9
  br i1 %106, label %108, label %__RV_pmd_free.exit.i9

; <label>:108                                     ; preds = %__RV_stat_node_dec.exit.i.i.i8
  %109 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %110 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 0
  %111 = load i8** %110, align 8, !tbaa !13
  %112 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 1
  %113 = load i8** %112, align 8, !tbaa !14
  %114 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %109, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %111, i8* %113) #11
  %115 = load i64* @__RV_error_count, align 8, !tbaa !1
  %116 = add i64 %115, 1
  store i64 %116, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i9

__RV_pmd_free.exit.i9:                            ; preds = %108, %__RV_stat_node_dec.exit.i.i.i8, %102, %99, %95
  %117 = bitcast %struct.__RV_pmd* %filename_pmd to i8*
  tail call void @free(i8* %117) #9
  br label %__RV_pmd_free_null_ptr.exit10

__RV_pmd_free_null_ptr.exit10:                    ; preds = %__RV_pmd_set_null.exit, %91, %__RV_pmd_free.exit.i9
  %118 = icmp eq %struct.__RV_pmd* %mode_pmd, null
  br i1 %118, label %__RV_pmd_free_null_ptr.exit13, label %119

; <label>:119                                     ; preds = %__RV_pmd_free_null_ptr.exit10
  %120 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 3
  %121 = load i8* %120, align 1, !tbaa !10
  %122 = icmp eq i8 %121, 2
  br i1 %122, label %123, label %__RV_pmd_free_null_ptr.exit13

; <label>:123                                     ; preds = %119
  %124 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 2
  %125 = load %struct.__RV_stat_node** %124, align 8, !tbaa !12
  %126 = icmp eq %struct.__RV_stat_node* %125, null
  br i1 %126, label %__RV_pmd_free.exit.i12, label %127

; <label>:127                                     ; preds = %123
  %128 = getelementptr inbounds %struct.__RV_stat_node* %125, i64 0, i32 1
  %129 = load i64* %128, align 8, !tbaa !7
  switch i64 %129, label %130 [
    i64 0, label %__RV_pmd_free.exit.i12
    i64 1, label %__RV_stat_node_dec.exit.i.i.i11
  ]

; <label>:130                                     ; preds = %127
  %131 = add i64 %129, -1
  store i64 %131, i64* %128, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i12

__RV_stat_node_dec.exit.i.i.i11:                  ; preds = %127
  %132 = getelementptr inbounds %struct.__RV_stat_node* %125, i64 0, i32 0
  %133 = load i32* %132, align 4, !tbaa !9
  %134 = icmp eq i32 %133, 4
  %135 = bitcast %struct.__RV_stat_node* %125 to i8*
  tail call void @free(i8* %135) #9
  br i1 %134, label %136, label %__RV_pmd_free.exit.i12

; <label>:136                                     ; preds = %__RV_stat_node_dec.exit.i.i.i11
  %137 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %138 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 0
  %139 = load i8** %138, align 8, !tbaa !13
  %140 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 1
  %141 = load i8** %140, align 8, !tbaa !14
  %142 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %137, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %139, i8* %141) #11
  %143 = load i64* @__RV_error_count, align 8, !tbaa !1
  %144 = add i64 %143, 1
  store i64 %144, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i12

__RV_pmd_free.exit.i12:                           ; preds = %136, %__RV_stat_node_dec.exit.i.i.i11, %130, %127, %123
  %145 = bitcast %struct.__RV_pmd* %mode_pmd to i8*
  tail call void @free(i8* %145) #9
  br label %__RV_pmd_free_null_ptr.exit13

__RV_pmd_free_null_ptr.exit13:                    ; preds = %__RV_pmd_free_null_ptr.exit10, %119, %__RV_pmd_free.exit.i12
  %146 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %146, label %__RV_pmd_free_null_ptr.exit, label %147

; <label>:147                                     ; preds = %__RV_pmd_free_null_ptr.exit13
  %148 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %149 = load i8* %148, align 1, !tbaa !10
  %150 = icmp eq i8 %149, 2
  br i1 %150, label %151, label %__RV_pmd_free_null_ptr.exit

; <label>:151                                     ; preds = %147
  %152 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %153 = load %struct.__RV_stat_node** %152, align 8, !tbaa !12
  %154 = icmp eq %struct.__RV_stat_node* %153, null
  br i1 %154, label %__RV_pmd_free.exit.i, label %155

; <label>:155                                     ; preds = %151
  %156 = getelementptr inbounds %struct.__RV_stat_node* %153, i64 0, i32 1
  %157 = load i64* %156, align 8, !tbaa !7
  switch i64 %157, label %158 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:158                                     ; preds = %155
  %159 = add i64 %157, -1
  store i64 %159, i64* %156, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %155
  %160 = getelementptr inbounds %struct.__RV_stat_node* %153, i64 0, i32 0
  %161 = load i32* %160, align 4, !tbaa !9
  %162 = icmp eq i32 %161, 4
  %163 = bitcast %struct.__RV_stat_node* %153 to i8*
  tail call void @free(i8* %163) #9
  br i1 %162, label %164, label %__RV_pmd_free.exit.i

; <label>:164                                     ; preds = %__RV_stat_node_dec.exit.i.i.i
  %165 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %166 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %167 = load i8** %166, align 8, !tbaa !13
  %168 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %169 = load i8** %168, align 8, !tbaa !14
  %170 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %165, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %167, i8* %169) #11
  %171 = load i64* @__RV_error_count, align 8, !tbaa !1
  %172 = add i64 %171, 1
  store i64 %172, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %164, %__RV_stat_node_dec.exit.i.i.i, %158, %155, %151
  %173 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %173) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit13, %147, %__RV_pmd_free.exit.i
  ret %struct._IO_FILE* %19
}

declare %struct._IO_FILE* @freopen(i8*, i8*, %struct._IO_FILE*) #8

; Function Attrs: nounwind uwtable
define i32 @_RV_fseek(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i64 %offset, i32 %whence, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @fseek(%struct._IO_FILE* %fp, i64 %offset, i32 %whence) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @fseek(%struct._IO_FILE* nocapture, i64, i32) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_fsetpos(%struct.__RV_pmd* %fp_pmd, %struct.__RV_pmd* %pos_pmd, %struct._IO_FILE* %fp, %struct._G_fpos_t* %pos, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %p_line, i32 %p_col, i8* %p_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = bitcast %struct._G_fpos_t* %pos to i8*
  %4 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pos_pmd, i8* %3, i64 16, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %5 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %5, label %__RV_pmd_free_null_ptr.exit, label %6

; <label>:6                                       ; preds = %0
  %7 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %8 = load i8* %7, align 1, !tbaa !10
  %9 = icmp eq i8 %8, 2
  br i1 %9, label %10, label %__RV_pmd_free_null_ptr.exit

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %12 = load %struct.__RV_stat_node** %11, align 8, !tbaa !12
  %13 = icmp eq %struct.__RV_stat_node* %12, null
  br i1 %13, label %__RV_pmd_free.exit.i, label %14

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 1
  %16 = load i64* %15, align 8, !tbaa !7
  switch i64 %16, label %17 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:17                                      ; preds = %14
  %18 = add i64 %16, -1
  store i64 %18, i64* %15, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 0
  %20 = load i32* %19, align 4, !tbaa !9
  %21 = icmp eq i32 %20, 4
  %22 = bitcast %struct.__RV_stat_node* %12 to i8*
  tail call void @free(i8* %22) #9
  br i1 %21, label %23, label %__RV_pmd_free.exit.i

; <label>:23                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %26 = load i8** %25, align 8, !tbaa !13
  %27 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %28 = load i8** %27, align 8, !tbaa !14
  %29 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %24, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %26, i8* %28) #11
  %30 = load i64* @__RV_error_count, align 8, !tbaa !1
  %31 = add i64 %30, 1
  store i64 %31, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %23, %__RV_stat_node_dec.exit.i.i.i, %17, %14, %10
  %32 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %32) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %6, %__RV_pmd_free.exit.i
  %33 = icmp eq %struct.__RV_pmd* %pos_pmd, null
  br i1 %33, label %__RV_pmd_free_null_ptr.exit3, label %34

; <label>:34                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %35 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 3
  %36 = load i8* %35, align 1, !tbaa !10
  %37 = icmp eq i8 %36, 2
  br i1 %37, label %38, label %__RV_pmd_free_null_ptr.exit3

; <label>:38                                      ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 2
  %40 = load %struct.__RV_stat_node** %39, align 8, !tbaa !12
  %41 = icmp eq %struct.__RV_stat_node* %40, null
  br i1 %41, label %__RV_pmd_free.exit.i2, label %42

; <label>:42                                      ; preds = %38
  %43 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 1
  %44 = load i64* %43, align 8, !tbaa !7
  switch i64 %44, label %45 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:45                                      ; preds = %42
  %46 = add i64 %44, -1
  store i64 %46, i64* %43, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 0
  %48 = load i32* %47, align 4, !tbaa !9
  %49 = icmp eq i32 %48, 4
  %50 = bitcast %struct.__RV_stat_node* %40 to i8*
  tail call void @free(i8* %50) #9
  br i1 %49, label %51, label %__RV_pmd_free.exit.i2

; <label>:51                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %52 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %53 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 0
  %54 = load i8** %53, align 8, !tbaa !13
  %55 = getelementptr inbounds %struct.__RV_pmd* %pos_pmd, i64 0, i32 1
  %56 = load i8** %55, align 8, !tbaa !14
  %57 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %52, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %54, i8* %56) #11
  %58 = load i64* @__RV_error_count, align 8, !tbaa !1
  %59 = add i64 %58, 1
  store i64 %59, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %51, %__RV_stat_node_dec.exit.i.i.i1, %45, %42, %38
  %60 = bitcast %struct.__RV_pmd* %pos_pmd to i8*
  tail call void @free(i8* %60) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %34, %__RV_pmd_free.exit.i2
  %61 = tail call i32 @fsetpos(%struct._IO_FILE* %fp, %struct._G_fpos_t* %pos) #9
  ret i32 %61
}

; Function Attrs: nounwind
declare i32 @fsetpos(%struct._IO_FILE* nocapture, %struct._G_fpos_t*) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_ftell(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i64 @ftell(%struct._IO_FILE* %fp) #9
  ret i64 %31
}

; Function Attrs: nounwind
declare i64 @ftell(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_fwrite(%struct.__RV_pmd* %ptr_pmd, %struct.__RV_pmd* %fp_pmd, i8* %ptr, i64 %size, i64 %nmemb, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = mul i64 %nmemb, %size
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %ptr_pmd, i8* %ptr, i64 %1, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %3 = bitcast %struct._IO_FILE* %fp to i8*
  %4 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %3, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %5 = icmp eq %struct.__RV_pmd* %ptr_pmd, null
  br i1 %5, label %__RV_pmd_free_null_ptr.exit, label %6

; <label>:6                                       ; preds = %0
  %7 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 3
  %8 = load i8* %7, align 1, !tbaa !10
  %9 = icmp eq i8 %8, 2
  br i1 %9, label %10, label %__RV_pmd_free_null_ptr.exit

; <label>:10                                      ; preds = %6
  %11 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %12 = load %struct.__RV_stat_node** %11, align 8, !tbaa !12
  %13 = icmp eq %struct.__RV_stat_node* %12, null
  br i1 %13, label %__RV_pmd_free.exit.i, label %14

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 1
  %16 = load i64* %15, align 8, !tbaa !7
  switch i64 %16, label %17 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:17                                      ; preds = %14
  %18 = add i64 %16, -1
  store i64 %18, i64* %15, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %12, i64 0, i32 0
  %20 = load i32* %19, align 4, !tbaa !9
  %21 = icmp eq i32 %20, 4
  %22 = bitcast %struct.__RV_stat_node* %12 to i8*
  tail call void @free(i8* %22) #9
  br i1 %21, label %23, label %__RV_pmd_free.exit.i

; <label>:23                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %25 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %26 = load i8** %25, align 8, !tbaa !13
  %27 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %28 = load i8** %27, align 8, !tbaa !14
  %29 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %24, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %26, i8* %28) #11
  %30 = load i64* @__RV_error_count, align 8, !tbaa !1
  %31 = add i64 %30, 1
  store i64 %31, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %23, %__RV_stat_node_dec.exit.i.i.i, %17, %14, %10
  %32 = bitcast %struct.__RV_pmd* %ptr_pmd to i8*
  tail call void @free(i8* %32) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %6, %__RV_pmd_free.exit.i
  %33 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %33, label %__RV_pmd_free_null_ptr.exit3, label %34

; <label>:34                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %35 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %36 = load i8* %35, align 1, !tbaa !10
  %37 = icmp eq i8 %36, 2
  br i1 %37, label %38, label %__RV_pmd_free_null_ptr.exit3

; <label>:38                                      ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %40 = load %struct.__RV_stat_node** %39, align 8, !tbaa !12
  %41 = icmp eq %struct.__RV_stat_node* %40, null
  br i1 %41, label %__RV_pmd_free.exit.i2, label %42

; <label>:42                                      ; preds = %38
  %43 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 1
  %44 = load i64* %43, align 8, !tbaa !7
  switch i64 %44, label %45 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:45                                      ; preds = %42
  %46 = add i64 %44, -1
  store i64 %46, i64* %43, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_stat_node* %40, i64 0, i32 0
  %48 = load i32* %47, align 4, !tbaa !9
  %49 = icmp eq i32 %48, 4
  %50 = bitcast %struct.__RV_stat_node* %40 to i8*
  tail call void @free(i8* %50) #9
  br i1 %49, label %51, label %__RV_pmd_free.exit.i2

; <label>:51                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %52 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %53 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %54 = load i8** %53, align 8, !tbaa !13
  %55 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %56 = load i8** %55, align 8, !tbaa !14
  %57 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %52, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %54, i8* %56) #11
  %58 = load i64* @__RV_error_count, align 8, !tbaa !1
  %59 = add i64 %58, 1
  store i64 %59, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %51, %__RV_stat_node_dec.exit.i.i.i1, %45, %42, %38
  %60 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %60) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %34, %__RV_pmd_free.exit.i2
  %61 = tail call i64 @fwrite(i8* %ptr, i64 %size, i64 %nmemb, %struct._IO_FILE* %fp) #9
  ret i64 %61
}

; Function Attrs: nounwind
declare i64 @fwrite(i8* nocapture, i64, i64, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_getc(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @getc(%struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind uwtable
define i8* @_RV_gets(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = load %struct._IO_FILE** @stdin, align 8, !tbaa !5
  %2 = tail call i8* @fgets(i8* %str, i32 1024, %struct._IO_FILE* %1) #9
  %3 = icmp eq i8* %str, null
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %4 = load i8* %str, align 1, !tbaa !29
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %7, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %6, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %6 = add nsw i32 %length.02.i1, 1
  %7 = getelementptr inbounds i8* %.01.i2, i64 1
  %8 = load i8* %7, align 1, !tbaa !29
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %11 = icmp eq i8* %2, null
  br i1 %11, label %12, label %41

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %13, label %__RV_pmd_set_null.exit, label %14

; <label>:14                                      ; preds = %12
  %15 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_dc_snda.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_dc_snda.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %27, %__RV_stat_node_dec.exit.i.i, %21, %18, %14
  %36 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %37 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %37, i8 0, i64 24, i32 8, i1 false) #9
  %38 = load i8* %36, align 1, !tbaa !10
  %39 = icmp eq i8 %38, 0
  br i1 %39, label %40, label %__RV_pmd_set_null.exit

; <label>:40                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %36, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:41                                      ; preds = %__RV_sstrlen.exit
  %42 = tail call %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %str_pmd)
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %40, %__RV_pmd_dc_snda.exit.i, %12, %41
  %43 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %43, label %__RV_pmd_free_null_ptr.exit, label %44

; <label>:44                                      ; preds = %__RV_pmd_set_null.exit
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %46 = load i8* %45, align 1, !tbaa !10
  %47 = icmp eq i8 %46, 2
  br i1 %47, label %48, label %__RV_pmd_free_null_ptr.exit

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %50 = load %struct.__RV_stat_node** %49, align 8, !tbaa !12
  %51 = icmp eq %struct.__RV_stat_node* %50, null
  br i1 %51, label %__RV_pmd_free.exit.i, label %52

; <label>:52                                      ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %50, i64 0, i32 1
  %54 = load i64* %53, align 8, !tbaa !7
  switch i64 %54, label %55 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:55                                      ; preds = %52
  %56 = add i64 %54, -1
  store i64 %56, i64* %53, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %52
  %57 = getelementptr inbounds %struct.__RV_stat_node* %50, i64 0, i32 0
  %58 = load i32* %57, align 4, !tbaa !9
  %59 = icmp eq i32 %58, 4
  %60 = bitcast %struct.__RV_stat_node* %50 to i8*
  tail call void @free(i8* %60) #9
  br i1 %59, label %61, label %__RV_pmd_free.exit.i

; <label>:61                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %62 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %63 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %64 = load i8** %63, align 8, !tbaa !13
  %65 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %66 = load i8** %65, align 8, !tbaa !14
  %67 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %62, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %64, i8* %66) #11
  %68 = load i64* @__RV_error_count, align 8, !tbaa !1
  %69 = add i64 %68, 1
  store i64 %69, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %61, %__RV_stat_node_dec.exit.i.i.i, %55, %52, %48
  %70 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %70) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set_null.exit, %44, %__RV_pmd_free.exit.i
  ret i8* %str
}

; Function Attrs: nounwind uwtable
define i32 @_RV_pclose(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %6 = load %struct.__RV_stat_node** %5, align 8, !tbaa !12
  %7 = icmp eq %struct.__RV_stat_node* %6, null
  br i1 %7, label %10, label %8

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  store i32 0, i32* %9, align 4, !tbaa !9
  br label %10

; <label>:10                                      ; preds = %4, %8
  %11 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  br i1 %7, label %__RV_pmd_free.exit.i, label %15

; <label>:15                                      ; preds = %14
  %16 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 1
  %17 = load i64* %16, align 8, !tbaa !7
  switch i64 %17, label %18 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:18                                      ; preds = %15
  %19 = add i64 %17, -1
  store i64 %19, i64* %16, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %15
  %20 = getelementptr inbounds %struct.__RV_stat_node* %6, i64 0, i32 0
  %21 = load i32* %20, align 4, !tbaa !9
  %22 = icmp eq i32 %21, 4
  %23 = bitcast %struct.__RV_stat_node* %6 to i8*
  tail call void @free(i8* %23) #9
  br i1 %22, label %24, label %__RV_pmd_free.exit.i

; <label>:24                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %25 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %26 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %27 = load i8** %26, align 8, !tbaa !13
  %28 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %29 = load i8** %28, align 8, !tbaa !14
  %30 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %25, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %27, i8* %29) #11
  %31 = load i64* @__RV_error_count, align 8, !tbaa !1
  %32 = add i64 %31, 1
  store i64 %32, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %24, %__RV_stat_node_dec.exit.i.i.i, %18, %15, %14
  %33 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %33) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %10, %__RV_pmd_free.exit.i
  %34 = tail call i32 @pclose(%struct._IO_FILE* %fp) #9
  ret i32 %34
}

; Function Attrs: nounwind
declare i32 @pclose(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define void @_RV_perror(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  tail call void @perror(i8* %str) #11
  ret void
}

; Function Attrs: nounwind
declare void @perror(i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define %struct._IO_FILE* @_RV_popen(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %filename_pmd, %struct.__RV_pmd* %mode_pmd, i8* %filename, i8* %mode, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %m_line, i32 %m_col, i8* %m_name) #0 {
  %1 = icmp eq i8* %filename, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %filename, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i14 = phi i8* [ %5, %.lr.ph.i ], [ %filename, %.lr.ph.i.preheader ]
  %length.02.i13 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i13, 1
  %5 = getelementptr inbounds i8* %.01.i14, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i13, 2
  %phitmp21 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp21, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %filename_pmd, i8* %filename, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = icmp eq i8* %mode, null
  br i1 %9, label %__RV_sstrlen.exit5, label %.lr.ph.i3.preheader

.lr.ph.i3.preheader:                              ; preds = %__RV_sstrlen.exit
  %10 = load i8* %mode, align 1, !tbaa !29
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.lr.ph.i3.preheader, %.lr.ph.i3
  %.01.i212 = phi i8* [ %13, %.lr.ph.i3 ], [ %mode, %.lr.ph.i3.preheader ]
  %length.02.i111 = phi i32 [ %12, %.lr.ph.i3 ], [ 0, %.lr.ph.i3.preheader ]
  %12 = add nsw i32 %length.02.i111, 1
  %13 = getelementptr inbounds i8* %.01.i212, i64 1
  %14 = load i8* %13, align 1, !tbaa !29
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %__RV_sstrlen.exit5.loopexit, label %.lr.ph.i3

__RV_sstrlen.exit5.loopexit:                      ; preds = %.lr.ph.i3
  %phitmp22 = add i32 %length.02.i111, 2
  %phitmp23 = sext i32 %phitmp22 to i64
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %__RV_sstrlen.exit5.loopexit, %.lr.ph.i3.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i4 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %.lr.ph.i3.preheader ], [ %phitmp23, %__RV_sstrlen.exit5.loopexit ]
  %16 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %mode_pmd, i8* %mode, i64 %length.0.lcssa.i4, i8* %file_name, i8* %func_name, i32 %m_line, i32 %m_col, i8* %m_name)
  %17 = tail call %struct._IO_FILE* @popen(i8* %filename, i8* %mode) #9
  %18 = icmp eq %struct._IO_FILE* %17, null
  br i1 %18, label %19, label %48

; <label>:19                                      ; preds = %__RV_sstrlen.exit5
  %20 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %20, label %__RV_pmd_set_null.exit, label %21

; <label>:21                                      ; preds = %19
  %22 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %23 = load %struct.__RV_stat_node** %22, align 8, !tbaa !12
  %24 = icmp eq %struct.__RV_stat_node* %23, null
  br i1 %24, label %__RV_pmd_dc_snda.exit.i, label %25

; <label>:25                                      ; preds = %21
  %26 = getelementptr inbounds %struct.__RV_stat_node* %23, i64 0, i32 1
  %27 = load i64* %26, align 8, !tbaa !7
  switch i64 %27, label %28 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:28                                      ; preds = %25
  %29 = add i64 %27, -1
  store i64 %29, i64* %26, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %25
  %30 = getelementptr inbounds %struct.__RV_stat_node* %23, i64 0, i32 0
  %31 = load i32* %30, align 4, !tbaa !9
  %32 = icmp eq i32 %31, 4
  %33 = bitcast %struct.__RV_stat_node* %23 to i8*
  tail call void @free(i8* %33) #9
  br i1 %32, label %34, label %__RV_pmd_dc_snda.exit.i

; <label>:34                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %35 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %36 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %37 = load i8** %36, align 8, !tbaa !13
  %38 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %39 = load i8** %38, align 8, !tbaa !14
  %40 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %35, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %37, i8* %39) #11
  %41 = load i64* @__RV_error_count, align 8, !tbaa !1
  %42 = add i64 %41, 1
  store i64 %42, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %34, %__RV_stat_node_dec.exit.i.i, %28, %25, %21
  %43 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %44 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %44, i8 0, i64 24, i32 8, i1 false) #9
  %45 = load i8* %43, align 1, !tbaa !10
  %46 = icmp eq i8 %45, 0
  br i1 %46, label %47, label %__RV_pmd_set_null.exit

; <label>:47                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %43, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:48                                      ; preds = %__RV_sstrlen.exit5
  %49 = bitcast %struct._IO_FILE* %17 to i8*
  %50 = getelementptr inbounds %struct._IO_FILE* %17, i64 1
  %51 = bitcast %struct._IO_FILE* %50 to i8*
  %52 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %52, label %__RV_pmd_set_null.exit, label %53

; <label>:53                                      ; preds = %48
  %54 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %55 = load %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %56 = icmp eq %struct.__RV_stat_node* %55, null
  br i1 %56, label %__RV_pmd_dc_snda.exit.i7, label %57

; <label>:57                                      ; preds = %53
  %58 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 1
  %59 = load i64* %58, align 8, !tbaa !7
  switch i64 %59, label %60 [
    i64 0, label %__RV_pmd_dc_snda.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i6
  ]

; <label>:60                                      ; preds = %57
  %61 = add i64 %59, -1
  store i64 %61, i64* %58, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i7

__RV_stat_node_dec.exit.i.i6:                     ; preds = %57
  %62 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 0
  %63 = load i32* %62, align 4, !tbaa !9
  %64 = icmp eq i32 %63, 4
  %65 = bitcast %struct.__RV_stat_node* %55 to i8*
  tail call void @free(i8* %65) #9
  br i1 %64, label %66, label %__RV_pmd_dc_snda.exit.i7

; <label>:66                                      ; preds = %__RV_stat_node_dec.exit.i.i6
  %67 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %68 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %69 = load i8** %68, align 8, !tbaa !13
  %70 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %71 = load i8** %70, align 8, !tbaa !14
  %72 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %67, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %69, i8* %71) #11
  %73 = load i64* @__RV_error_count, align 8, !tbaa !1
  %74 = add i64 %73, 1
  store i64 %74, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i7

__RV_pmd_dc_snda.exit.i7:                         ; preds = %66, %__RV_stat_node_dec.exit.i.i6, %60, %57, %53
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %75 = tail call noalias i8* @malloc(i64 16) #9
  %76 = icmp eq i8* %75, null
  br i1 %76, label %__RV_stat_node_create.exit.i, label %77

; <label>:77                                      ; preds = %__RV_pmd_dc_snda.exit.i7
  %78 = bitcast i8* %75 to %struct.__RV_stat_node*
  %79 = bitcast i8* %75 to i32*
  store i32 4, i32* %79, align 4, !tbaa !9
  %80 = getelementptr inbounds i8* %75, i64 8
  %81 = bitcast i8* %80 to i64*
  store i64 1, i64* %81, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %77, %__RV_pmd_dc_snda.exit.i7
  %.0.i.i = phi %struct.__RV_stat_node* [ %78, %77 ], [ null, %__RV_pmd_dc_snda.exit.i7 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %82 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %49, i8** %82, align 8, !tbaa !13
  %83 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %51, i8** %83, align 8, !tbaa !14
  %84 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %85 = load i8* %84, align 1, !tbaa !10
  %86 = icmp eq i8 %85, 0
  br i1 %86, label %87, label %__RV_pmd_set_null.exit

; <label>:87                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %84, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %87, %__RV_stat_node_create.exit.i, %48, %47, %__RV_pmd_dc_snda.exit.i, %19
  %88 = icmp eq %struct.__RV_pmd* %filename_pmd, null
  br i1 %88, label %__RV_pmd_free_null_ptr.exit10, label %89

; <label>:89                                      ; preds = %__RV_pmd_set_null.exit
  %90 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 3
  %91 = load i8* %90, align 1, !tbaa !10
  %92 = icmp eq i8 %91, 2
  br i1 %92, label %93, label %__RV_pmd_free_null_ptr.exit10

; <label>:93                                      ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 2
  %95 = load %struct.__RV_stat_node** %94, align 8, !tbaa !12
  %96 = icmp eq %struct.__RV_stat_node* %95, null
  br i1 %96, label %__RV_pmd_free.exit.i9, label %97

; <label>:97                                      ; preds = %93
  %98 = getelementptr inbounds %struct.__RV_stat_node* %95, i64 0, i32 1
  %99 = load i64* %98, align 8, !tbaa !7
  switch i64 %99, label %100 [
    i64 0, label %__RV_pmd_free.exit.i9
    i64 1, label %__RV_stat_node_dec.exit.i.i.i8
  ]

; <label>:100                                     ; preds = %97
  %101 = add i64 %99, -1
  store i64 %101, i64* %98, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i9

__RV_stat_node_dec.exit.i.i.i8:                   ; preds = %97
  %102 = getelementptr inbounds %struct.__RV_stat_node* %95, i64 0, i32 0
  %103 = load i32* %102, align 4, !tbaa !9
  %104 = icmp eq i32 %103, 4
  %105 = bitcast %struct.__RV_stat_node* %95 to i8*
  tail call void @free(i8* %105) #9
  br i1 %104, label %106, label %__RV_pmd_free.exit.i9

; <label>:106                                     ; preds = %__RV_stat_node_dec.exit.i.i.i8
  %107 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %108 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 0
  %109 = load i8** %108, align 8, !tbaa !13
  %110 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 1
  %111 = load i8** %110, align 8, !tbaa !14
  %112 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %107, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %109, i8* %111) #11
  %113 = load i64* @__RV_error_count, align 8, !tbaa !1
  %114 = add i64 %113, 1
  store i64 %114, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i9

__RV_pmd_free.exit.i9:                            ; preds = %106, %__RV_stat_node_dec.exit.i.i.i8, %100, %97, %93
  %115 = bitcast %struct.__RV_pmd* %filename_pmd to i8*
  tail call void @free(i8* %115) #9
  br label %__RV_pmd_free_null_ptr.exit10

__RV_pmd_free_null_ptr.exit10:                    ; preds = %__RV_pmd_set_null.exit, %89, %__RV_pmd_free.exit.i9
  %116 = icmp eq %struct.__RV_pmd* %mode_pmd, null
  br i1 %116, label %__RV_pmd_free_null_ptr.exit, label %117

; <label>:117                                     ; preds = %__RV_pmd_free_null_ptr.exit10
  %118 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 3
  %119 = load i8* %118, align 1, !tbaa !10
  %120 = icmp eq i8 %119, 2
  br i1 %120, label %121, label %__RV_pmd_free_null_ptr.exit

; <label>:121                                     ; preds = %117
  %122 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 2
  %123 = load %struct.__RV_stat_node** %122, align 8, !tbaa !12
  %124 = icmp eq %struct.__RV_stat_node* %123, null
  br i1 %124, label %__RV_pmd_free.exit.i, label %125

; <label>:125                                     ; preds = %121
  %126 = getelementptr inbounds %struct.__RV_stat_node* %123, i64 0, i32 1
  %127 = load i64* %126, align 8, !tbaa !7
  switch i64 %127, label %128 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:128                                     ; preds = %125
  %129 = add i64 %127, -1
  store i64 %129, i64* %126, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %125
  %130 = getelementptr inbounds %struct.__RV_stat_node* %123, i64 0, i32 0
  %131 = load i32* %130, align 4, !tbaa !9
  %132 = icmp eq i32 %131, 4
  %133 = bitcast %struct.__RV_stat_node* %123 to i8*
  tail call void @free(i8* %133) #9
  br i1 %132, label %134, label %__RV_pmd_free.exit.i

; <label>:134                                     ; preds = %__RV_stat_node_dec.exit.i.i.i
  %135 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %136 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 0
  %137 = load i8** %136, align 8, !tbaa !13
  %138 = getelementptr inbounds %struct.__RV_pmd* %mode_pmd, i64 0, i32 1
  %139 = load i8** %138, align 8, !tbaa !14
  %140 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %135, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %137, i8* %139) #11
  %141 = load i64* @__RV_error_count, align 8, !tbaa !1
  %142 = add i64 %141, 1
  store i64 %142, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %134, %__RV_stat_node_dec.exit.i.i.i, %128, %125, %121
  %143 = bitcast %struct.__RV_pmd* %mode_pmd to i8*
  tail call void @free(i8* %143) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit10, %117, %__RV_pmd_free.exit.i
  ret %struct._IO_FILE* %17
}

; Function Attrs: nounwind
declare noalias %struct._IO_FILE* @popen(i8* nocapture readonly, i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_putc(%struct.__RV_pmd* %fp_pmd, i32 %ch, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @putc(i32 %ch, %struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind uwtable
define i32 @_RV_puts(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @puts(i8* %str) #9
  ret i32 %37
}

; Function Attrs: nounwind
declare i32 @puts(i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_remove(%struct.__RV_pmd* %filename_pmd, i8* %filename, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = icmp eq i8* %filename, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %filename, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %filename, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %filename_pmd, i8* %filename, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = icmp eq %struct.__RV_pmd* %filename_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %filename_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %filename_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @remove(i8* %filename) #9
  ret i32 %37
}

; Function Attrs: nounwind
declare i32 @remove(i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_rename(%struct.__RV_pmd* %old_pmd, %struct.__RV_pmd* %new_pmd, i8* %old_filename, i8* %new_filename, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %n_line, i32 %n_col, i8* %n_name) #0 {
  %1 = icmp eq i8* %old_filename, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %old_filename, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i12 = phi i8* [ %5, %.lr.ph.i ], [ %old_filename, %.lr.ph.i.preheader ]
  %length.02.i11 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i11, 1
  %5 = getelementptr inbounds i8* %.01.i12, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i11, 2
  %phitmp19 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp19, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %old_pmd, i8* %old_filename, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = icmp eq i8* %new_filename, null
  br i1 %9, label %__RV_sstrlen.exit5, label %.lr.ph.i3.preheader

.lr.ph.i3.preheader:                              ; preds = %__RV_sstrlen.exit
  %10 = load i8* %new_filename, align 1, !tbaa !29
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.lr.ph.i3.preheader, %.lr.ph.i3
  %.01.i210 = phi i8* [ %13, %.lr.ph.i3 ], [ %new_filename, %.lr.ph.i3.preheader ]
  %length.02.i19 = phi i32 [ %12, %.lr.ph.i3 ], [ 0, %.lr.ph.i3.preheader ]
  %12 = add nsw i32 %length.02.i19, 1
  %13 = getelementptr inbounds i8* %.01.i210, i64 1
  %14 = load i8* %13, align 1, !tbaa !29
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %__RV_sstrlen.exit5.loopexit, label %.lr.ph.i3

__RV_sstrlen.exit5.loopexit:                      ; preds = %.lr.ph.i3
  %phitmp20 = add i32 %length.02.i19, 2
  %phitmp21 = sext i32 %phitmp20 to i64
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %__RV_sstrlen.exit5.loopexit, %.lr.ph.i3.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i4 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %.lr.ph.i3.preheader ], [ %phitmp21, %__RV_sstrlen.exit5.loopexit ]
  %16 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %new_pmd, i8* %new_filename, i64 %length.0.lcssa.i4, i8* %file_name, i8* %func_name, i32 %n_line, i32 %n_col, i8* %n_name)
  %17 = icmp eq %struct.__RV_pmd* %old_pmd, null
  br i1 %17, label %__RV_pmd_free_null_ptr.exit8, label %18

; <label>:18                                      ; preds = %__RV_sstrlen.exit5
  %19 = getelementptr inbounds %struct.__RV_pmd* %old_pmd, i64 0, i32 3
  %20 = load i8* %19, align 1, !tbaa !10
  %21 = icmp eq i8 %20, 2
  br i1 %21, label %22, label %__RV_pmd_free_null_ptr.exit8

; <label>:22                                      ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_pmd* %old_pmd, i64 0, i32 2
  %24 = load %struct.__RV_stat_node** %23, align 8, !tbaa !12
  %25 = icmp eq %struct.__RV_stat_node* %24, null
  br i1 %25, label %__RV_pmd_free.exit.i7, label %26

; <label>:26                                      ; preds = %22
  %27 = getelementptr inbounds %struct.__RV_stat_node* %24, i64 0, i32 1
  %28 = load i64* %27, align 8, !tbaa !7
  switch i64 %28, label %29 [
    i64 0, label %__RV_pmd_free.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i.i6
  ]

; <label>:29                                      ; preds = %26
  %30 = add i64 %28, -1
  store i64 %30, i64* %27, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i7

__RV_stat_node_dec.exit.i.i.i6:                   ; preds = %26
  %31 = getelementptr inbounds %struct.__RV_stat_node* %24, i64 0, i32 0
  %32 = load i32* %31, align 4, !tbaa !9
  %33 = icmp eq i32 %32, 4
  %34 = bitcast %struct.__RV_stat_node* %24 to i8*
  tail call void @free(i8* %34) #9
  br i1 %33, label %35, label %__RV_pmd_free.exit.i7

; <label>:35                                      ; preds = %__RV_stat_node_dec.exit.i.i.i6
  %36 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %37 = getelementptr inbounds %struct.__RV_pmd* %old_pmd, i64 0, i32 0
  %38 = load i8** %37, align 8, !tbaa !13
  %39 = getelementptr inbounds %struct.__RV_pmd* %old_pmd, i64 0, i32 1
  %40 = load i8** %39, align 8, !tbaa !14
  %41 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %36, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %38, i8* %40) #11
  %42 = load i64* @__RV_error_count, align 8, !tbaa !1
  %43 = add i64 %42, 1
  store i64 %43, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i7

__RV_pmd_free.exit.i7:                            ; preds = %35, %__RV_stat_node_dec.exit.i.i.i6, %29, %26, %22
  %44 = bitcast %struct.__RV_pmd* %old_pmd to i8*
  tail call void @free(i8* %44) #9
  br label %__RV_pmd_free_null_ptr.exit8

__RV_pmd_free_null_ptr.exit8:                     ; preds = %__RV_sstrlen.exit5, %18, %__RV_pmd_free.exit.i7
  %45 = icmp eq %struct.__RV_pmd* %new_pmd, null
  br i1 %45, label %__RV_pmd_free_null_ptr.exit, label %46

; <label>:46                                      ; preds = %__RV_pmd_free_null_ptr.exit8
  %47 = getelementptr inbounds %struct.__RV_pmd* %new_pmd, i64 0, i32 3
  %48 = load i8* %47, align 1, !tbaa !10
  %49 = icmp eq i8 %48, 2
  br i1 %49, label %50, label %__RV_pmd_free_null_ptr.exit

; <label>:50                                      ; preds = %46
  %51 = getelementptr inbounds %struct.__RV_pmd* %new_pmd, i64 0, i32 2
  %52 = load %struct.__RV_stat_node** %51, align 8, !tbaa !12
  %53 = icmp eq %struct.__RV_stat_node* %52, null
  br i1 %53, label %__RV_pmd_free.exit.i, label %54

; <label>:54                                      ; preds = %50
  %55 = getelementptr inbounds %struct.__RV_stat_node* %52, i64 0, i32 1
  %56 = load i64* %55, align 8, !tbaa !7
  switch i64 %56, label %57 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:57                                      ; preds = %54
  %58 = add i64 %56, -1
  store i64 %58, i64* %55, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %54
  %59 = getelementptr inbounds %struct.__RV_stat_node* %52, i64 0, i32 0
  %60 = load i32* %59, align 4, !tbaa !9
  %61 = icmp eq i32 %60, 4
  %62 = bitcast %struct.__RV_stat_node* %52 to i8*
  tail call void @free(i8* %62) #9
  br i1 %61, label %63, label %__RV_pmd_free.exit.i

; <label>:63                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %64 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %65 = getelementptr inbounds %struct.__RV_pmd* %new_pmd, i64 0, i32 0
  %66 = load i8** %65, align 8, !tbaa !13
  %67 = getelementptr inbounds %struct.__RV_pmd* %new_pmd, i64 0, i32 1
  %68 = load i8** %67, align 8, !tbaa !14
  %69 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %64, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %66, i8* %68) #11
  %70 = load i64* @__RV_error_count, align 8, !tbaa !1
  %71 = add i64 %70, 1
  store i64 %71, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %63, %__RV_stat_node_dec.exit.i.i.i, %57, %54, %50
  %72 = bitcast %struct.__RV_pmd* %new_pmd to i8*
  tail call void @free(i8* %72) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit8, %46, %__RV_pmd_free.exit.i
  %73 = tail call i32 @rename(i8* %old_filename, i8* %new_filename) #9
  ret i32 %73
}

; Function Attrs: nounwind
declare i32 @rename(i8* nocapture readonly, i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define void @_RV_rewind(%struct.__RV_pmd* %fp_pmd, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  tail call void @rewind(%struct._IO_FILE* %fp) #9
  ret void
}

; Function Attrs: nounwind
declare void @rewind(%struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define void @_RV_setbuf(%struct.__RV_pmd* %fp_pmd, %struct.__RV_pmd* %buffer_pmd, %struct._IO_FILE* %fp, i8* %buffer, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %b_line, i32 %b_col, i8* %b_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq i8* %buffer, null
  br i1 %3, label %6, label %4

; <label>:4                                       ; preds = %0
  %5 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %buffer_pmd, i8* %buffer, i64 1, i8* %file_name, i8* %func_name, i32 %b_line, i32 %b_col, i8* %b_name)
  br label %6

; <label>:6                                       ; preds = %0, %4
  %7 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %7, label %__RV_pmd_free_null_ptr.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %10 = load i8* %9, align 1, !tbaa !10
  %11 = icmp eq i8 %10, 2
  br i1 %11, label %12, label %__RV_pmd_free_null_ptr.exit

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %14 = load %struct.__RV_stat_node** %13, align 8, !tbaa !12
  %15 = icmp eq %struct.__RV_stat_node* %14, null
  br i1 %15, label %__RV_pmd_free.exit.i, label %16

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %14, i64 0, i32 1
  %18 = load i64* %17, align 8, !tbaa !7
  switch i64 %18, label %19 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:19                                      ; preds = %16
  %20 = add i64 %18, -1
  store i64 %20, i64* %17, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %14, i64 0, i32 0
  %22 = load i32* %21, align 4, !tbaa !9
  %23 = icmp eq i32 %22, 4
  %24 = bitcast %struct.__RV_stat_node* %14 to i8*
  tail call void @free(i8* %24) #9
  br i1 %23, label %25, label %__RV_pmd_free.exit.i

; <label>:25                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %26 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %27 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %28 = load i8** %27, align 8, !tbaa !13
  %29 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %30 = load i8** %29, align 8, !tbaa !14
  %31 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %26, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %28, i8* %30) #11
  %32 = load i64* @__RV_error_count, align 8, !tbaa !1
  %33 = add i64 %32, 1
  store i64 %33, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %25, %__RV_stat_node_dec.exit.i.i.i, %19, %16, %12
  %34 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %34) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %6, %8, %__RV_pmd_free.exit.i
  %35 = icmp eq %struct.__RV_pmd* %buffer_pmd, null
  br i1 %35, label %__RV_pmd_free_null_ptr.exit3, label %36

; <label>:36                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %37 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 3
  %38 = load i8* %37, align 1, !tbaa !10
  %39 = icmp eq i8 %38, 2
  br i1 %39, label %40, label %__RV_pmd_free_null_ptr.exit3

; <label>:40                                      ; preds = %36
  %41 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 2
  %42 = load %struct.__RV_stat_node** %41, align 8, !tbaa !12
  %43 = icmp eq %struct.__RV_stat_node* %42, null
  br i1 %43, label %__RV_pmd_free.exit.i2, label %44

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_stat_node* %42, i64 0, i32 1
  %46 = load i64* %45, align 8, !tbaa !7
  switch i64 %46, label %47 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:47                                      ; preds = %44
  %48 = add i64 %46, -1
  store i64 %48, i64* %45, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %42, i64 0, i32 0
  %50 = load i32* %49, align 4, !tbaa !9
  %51 = icmp eq i32 %50, 4
  %52 = bitcast %struct.__RV_stat_node* %42 to i8*
  tail call void @free(i8* %52) #9
  br i1 %51, label %53, label %__RV_pmd_free.exit.i2

; <label>:53                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %54 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %55 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 0
  %56 = load i8** %55, align 8, !tbaa !13
  %57 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 1
  %58 = load i8** %57, align 8, !tbaa !14
  %59 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %54, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %56, i8* %58) #11
  %60 = load i64* @__RV_error_count, align 8, !tbaa !1
  %61 = add i64 %60, 1
  store i64 %61, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %53, %__RV_stat_node_dec.exit.i.i.i1, %47, %44, %40
  %62 = bitcast %struct.__RV_pmd* %buffer_pmd to i8*
  tail call void @free(i8* %62) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %36, %__RV_pmd_free.exit.i2
  tail call void @setbuf(%struct._IO_FILE* %fp, i8* %buffer) #9
  ret void
}

; Function Attrs: nounwind
declare void @setbuf(%struct._IO_FILE* nocapture, i8*) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_setvbuf(%struct.__RV_pmd* %fp_pmd, %struct.__RV_pmd* %buffer_pmd, %struct._IO_FILE* %fp, i8* %buffer, i32 %mode, i64 %size, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %b_line, i32 %b_col, i8* %b_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq i8* %buffer, null
  br i1 %3, label %6, label %4

; <label>:4                                       ; preds = %0
  %5 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %buffer_pmd, i8* %buffer, i64 %size, i8* %file_name, i8* %func_name, i32 %b_line, i32 %b_col, i8* %b_name)
  br label %6

; <label>:6                                       ; preds = %0, %4
  %7 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %7, label %__RV_pmd_free_null_ptr.exit, label %8

; <label>:8                                       ; preds = %6
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %10 = load i8* %9, align 1, !tbaa !10
  %11 = icmp eq i8 %10, 2
  br i1 %11, label %12, label %__RV_pmd_free_null_ptr.exit

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %14 = load %struct.__RV_stat_node** %13, align 8, !tbaa !12
  %15 = icmp eq %struct.__RV_stat_node* %14, null
  br i1 %15, label %__RV_pmd_free.exit.i, label %16

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %14, i64 0, i32 1
  %18 = load i64* %17, align 8, !tbaa !7
  switch i64 %18, label %19 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:19                                      ; preds = %16
  %20 = add i64 %18, -1
  store i64 %20, i64* %17, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %14, i64 0, i32 0
  %22 = load i32* %21, align 4, !tbaa !9
  %23 = icmp eq i32 %22, 4
  %24 = bitcast %struct.__RV_stat_node* %14 to i8*
  tail call void @free(i8* %24) #9
  br i1 %23, label %25, label %__RV_pmd_free.exit.i

; <label>:25                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %26 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %27 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %28 = load i8** %27, align 8, !tbaa !13
  %29 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %30 = load i8** %29, align 8, !tbaa !14
  %31 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %26, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %28, i8* %30) #11
  %32 = load i64* @__RV_error_count, align 8, !tbaa !1
  %33 = add i64 %32, 1
  store i64 %33, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %25, %__RV_stat_node_dec.exit.i.i.i, %19, %16, %12
  %34 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %34) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %6, %8, %__RV_pmd_free.exit.i
  %35 = icmp eq %struct.__RV_pmd* %buffer_pmd, null
  br i1 %35, label %__RV_pmd_free_null_ptr.exit3, label %36

; <label>:36                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %37 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 3
  %38 = load i8* %37, align 1, !tbaa !10
  %39 = icmp eq i8 %38, 2
  br i1 %39, label %40, label %__RV_pmd_free_null_ptr.exit3

; <label>:40                                      ; preds = %36
  %41 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 2
  %42 = load %struct.__RV_stat_node** %41, align 8, !tbaa !12
  %43 = icmp eq %struct.__RV_stat_node* %42, null
  br i1 %43, label %__RV_pmd_free.exit.i2, label %44

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_stat_node* %42, i64 0, i32 1
  %46 = load i64* %45, align 8, !tbaa !7
  switch i64 %46, label %47 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:47                                      ; preds = %44
  %48 = add i64 %46, -1
  store i64 %48, i64* %45, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %42, i64 0, i32 0
  %50 = load i32* %49, align 4, !tbaa !9
  %51 = icmp eq i32 %50, 4
  %52 = bitcast %struct.__RV_stat_node* %42 to i8*
  tail call void @free(i8* %52) #9
  br i1 %51, label %53, label %__RV_pmd_free.exit.i2

; <label>:53                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %54 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %55 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 0
  %56 = load i8** %55, align 8, !tbaa !13
  %57 = getelementptr inbounds %struct.__RV_pmd* %buffer_pmd, i64 0, i32 1
  %58 = load i8** %57, align 8, !tbaa !14
  %59 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %54, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %56, i8* %58) #11
  %60 = load i64* @__RV_error_count, align 8, !tbaa !1
  %61 = add i64 %60, 1
  store i64 %61, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %53, %__RV_stat_node_dec.exit.i.i.i1, %47, %44, %40
  %62 = bitcast %struct.__RV_pmd* %buffer_pmd to i8*
  tail call void @free(i8* %62) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %36, %__RV_pmd_free.exit.i2
  %63 = tail call i32 @setvbuf(%struct._IO_FILE* %fp, i8* %buffer, i32 %mode, i64 %size) #9
  ret i32 %63
}

; Function Attrs: nounwind
declare i32 @setvbuf(%struct._IO_FILE* nocapture, i8*, i32, i64) #1

; Function Attrs: nounwind uwtable
define %struct._IO_FILE* @_RV_tmpfile(%struct.__RV_pmd* %ret_pmd) #0 {
  %1 = tail call %struct._IO_FILE* @tmpfile() #9
  %2 = icmp eq %struct._IO_FILE* %1, null
  br i1 %2, label %3, label %32

; <label>:3                                       ; preds = %0
  %4 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %4, label %__RV_pmd_set_null.exit, label %5

; <label>:5                                       ; preds = %3
  %6 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %7 = load %struct.__RV_stat_node** %6, align 8, !tbaa !12
  %8 = icmp eq %struct.__RV_stat_node* %7, null
  br i1 %8, label %__RV_pmd_dc_snda.exit.i, label %9

; <label>:9                                       ; preds = %5
  %10 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 1
  %11 = load i64* %10, align 8, !tbaa !7
  switch i64 %11, label %12 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:12                                      ; preds = %9
  %13 = add i64 %11, -1
  store i64 %13, i64* %10, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %9
  %14 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 0
  %15 = load i32* %14, align 4, !tbaa !9
  %16 = icmp eq i32 %15, 4
  %17 = bitcast %struct.__RV_stat_node* %7 to i8*
  tail call void @free(i8* %17) #9
  br i1 %16, label %18, label %__RV_pmd_dc_snda.exit.i

; <label>:18                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %19 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %20 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %21 = load i8** %20, align 8, !tbaa !13
  %22 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %23 = load i8** %22, align 8, !tbaa !14
  %24 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %19, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %21, i8* %23) #11
  %25 = load i64* @__RV_error_count, align 8, !tbaa !1
  %26 = add i64 %25, 1
  store i64 %26, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %18, %__RV_stat_node_dec.exit.i.i, %12, %9, %5
  %27 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %28 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %28, i8 0, i64 24, i32 8, i1 false) #9
  %29 = load i8* %27, align 1, !tbaa !10
  %30 = icmp eq i8 %29, 0
  br i1 %30, label %31, label %__RV_pmd_set_null.exit

; <label>:31                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %27, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:32                                      ; preds = %0
  %33 = bitcast %struct._IO_FILE* %1 to i8*
  %34 = getelementptr inbounds %struct._IO_FILE* %1, i64 1
  %35 = bitcast %struct._IO_FILE* %34 to i8*
  %36 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %36, label %__RV_pmd_set_null.exit, label %37

; <label>:37                                      ; preds = %32
  %38 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %39 = load %struct.__RV_stat_node** %38, align 8, !tbaa !12
  %40 = icmp eq %struct.__RV_stat_node* %39, null
  br i1 %40, label %__RV_pmd_dc_snda.exit.i2, label %41

; <label>:41                                      ; preds = %37
  %42 = getelementptr inbounds %struct.__RV_stat_node* %39, i64 0, i32 1
  %43 = load i64* %42, align 8, !tbaa !7
  switch i64 %43, label %44 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:44                                      ; preds = %41
  %45 = add i64 %43, -1
  store i64 %45, i64* %42, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %41
  %46 = getelementptr inbounds %struct.__RV_stat_node* %39, i64 0, i32 0
  %47 = load i32* %46, align 4, !tbaa !9
  %48 = icmp eq i32 %47, 4
  %49 = bitcast %struct.__RV_stat_node* %39 to i8*
  tail call void @free(i8* %49) #9
  br i1 %48, label %50, label %__RV_pmd_dc_snda.exit.i2

; <label>:50                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %51 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %52 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %53 = load i8** %52, align 8, !tbaa !13
  %54 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %55 = load i8** %54, align 8, !tbaa !14
  %56 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %51, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %53, i8* %55) #11
  %57 = load i64* @__RV_error_count, align 8, !tbaa !1
  %58 = add i64 %57, 1
  store i64 %58, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %50, %__RV_stat_node_dec.exit.i.i1, %44, %41, %37
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %38, align 8, !tbaa !12
  %59 = tail call noalias i8* @malloc(i64 16) #9
  %60 = icmp eq i8* %59, null
  br i1 %60, label %__RV_stat_node_create.exit.i, label %61

; <label>:61                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %62 = bitcast i8* %59 to %struct.__RV_stat_node*
  %63 = bitcast i8* %59 to i32*
  store i32 4, i32* %63, align 4, !tbaa !9
  %64 = getelementptr inbounds i8* %59, i64 8
  %65 = bitcast i8* %64 to i64*
  store i64 1, i64* %65, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %61, %__RV_pmd_dc_snda.exit.i2
  %.0.i.i = phi %struct.__RV_stat_node* [ %62, %61 ], [ null, %__RV_pmd_dc_snda.exit.i2 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %38, align 8, !tbaa !12
  %66 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %33, i8** %66, align 8, !tbaa !13
  %67 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %35, i8** %67, align 8, !tbaa !14
  %68 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %69 = load i8* %68, align 1, !tbaa !10
  %70 = icmp eq i8 %69, 0
  br i1 %70, label %71, label %__RV_pmd_set_null.exit

; <label>:71                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %68, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %71, %__RV_stat_node_create.exit.i, %32, %31, %__RV_pmd_dc_snda.exit.i, %3
  ret %struct._IO_FILE* %1
}

; Function Attrs: nounwind
declare noalias %struct._IO_FILE* @tmpfile() #1

; Function Attrs: nounwind uwtable
define i8* @_RV_tmpnam(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %.thread.critedge, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %7, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i13 = phi i8* [ %4, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i12 = phi i32 [ %phitmp, %.lr.ph.i ], [ 1, %.lr.ph.i.preheader ]
  %4 = getelementptr inbounds i8* %.01.i13, i64 1
  %phitmp = add i32 %length.02.i12, 1
  %5 = load i8* %4, align 1, !tbaa !29
  %6 = icmp eq i8 %5, 0
  br i1 %6, label %.lr.ph.i.__RV_sstrlen.exit_crit_edge, label %.lr.ph.i

.lr.ph.i.__RV_sstrlen.exit_crit_edge:             ; preds = %.lr.ph.i
  %phitmp16 = sext i32 %phitmp to i64
  br label %7

; <label>:7                                       ; preds = %.lr.ph.i.preheader, %.lr.ph.i.__RV_sstrlen.exit_crit_edge
  %length.02.i.lcssa = phi i64 [ %phitmp16, %.lr.ph.i.__RV_sstrlen.exit_crit_edge ], [ 1, %.lr.ph.i.preheader ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.02.i.lcssa, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = tail call i32 @mkstemp(i8* getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0)) #9
  %10 = tail call i32 @unlink(i8* getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0)) #9
  %11 = tail call i32 @close(i32 %9) #9
  %12 = tail call i8* @strcpy(i8* %str, i8* getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0)) #9
  br label %.thread

.thread.critedge:                                 ; preds = %0
  %13 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* null, i64 1, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %14 = tail call i32 @mkstemp(i8* getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0)) #9
  %15 = tail call i32 @unlink(i8* getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0)) #9
  %16 = tail call i32 @close(i32 %14) #9
  br label %.thread

.thread:                                          ; preds = %.thread.critedge, %7
  %ret.0.ph.ph = phi i8* [ %str, %7 ], [ getelementptr inbounds ([20 x i8]* @_RV_tmpnam.temp_file, i64 0, i64 0), %.thread.critedge ]
  %17 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %18 = load i8* %ret.0.ph.ph, align 1, !tbaa !29
  %19 = icmp eq i8 %18, 0
  br i1 %19, label %24, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.thread, %.lr.ph.i3
  %.01.i211 = phi i8* [ %21, %.lr.ph.i3 ], [ %ret.0.ph.ph, %.thread ]
  %length.02.i110 = phi i32 [ %20, %.lr.ph.i3 ], [ 0, %.thread ]
  %20 = add nsw i32 %length.02.i110, 1
  %21 = getelementptr inbounds i8* %.01.i211, i64 1
  %22 = load i8* %21, align 1, !tbaa !29
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %.lr.ph.i3._crit_edge, label %.lr.ph.i3

.lr.ph.i3._crit_edge:                             ; preds = %.lr.ph.i3
  %phitmp17 = sext i32 %20 to i64
  %phitmp18 = add i64 %phitmp17, 1
  br label %24

; <label>:24                                      ; preds = %.lr.ph.i3._crit_edge, %.thread
  %length.02.i1.lcssa = phi i64 [ %phitmp18, %.lr.ph.i3._crit_edge ], [ 1, %.thread ]
  %25 = getelementptr inbounds i8* %ret.0.ph.ph, i64 %length.02.i1.lcssa
  %26 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %ret_pmd, %struct.__RV_stat_node* %17, i32 0, i8* %ret.0.ph.ph, i8* %25)
  %27 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %27, label %__RV_pmd_free_null_ptr.exit, label %28

; <label>:28                                      ; preds = %24
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %30 = load i8* %29, align 1, !tbaa !10
  %31 = icmp eq i8 %30, 2
  br i1 %31, label %32, label %__RV_pmd_free_null_ptr.exit

; <label>:32                                      ; preds = %28
  %33 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %34 = load %struct.__RV_stat_node** %33, align 8, !tbaa !12
  %35 = icmp eq %struct.__RV_stat_node* %34, null
  br i1 %35, label %__RV_pmd_free.exit.i, label %36

; <label>:36                                      ; preds = %32
  %37 = getelementptr inbounds %struct.__RV_stat_node* %34, i64 0, i32 1
  %38 = load i64* %37, align 8, !tbaa !7
  switch i64 %38, label %39 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:39                                      ; preds = %36
  %40 = add i64 %38, -1
  store i64 %40, i64* %37, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %36
  %41 = getelementptr inbounds %struct.__RV_stat_node* %34, i64 0, i32 0
  %42 = load i32* %41, align 4, !tbaa !9
  %43 = icmp eq i32 %42, 4
  %44 = bitcast %struct.__RV_stat_node* %34 to i8*
  tail call void @free(i8* %44) #9
  br i1 %43, label %45, label %__RV_pmd_free.exit.i

; <label>:45                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %46 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %47 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %48 = load i8** %47, align 8, !tbaa !13
  %49 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %50 = load i8** %49, align 8, !tbaa !14
  %51 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %46, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %48, i8* %50) #11
  %52 = load i64* @__RV_error_count, align 8, !tbaa !1
  %53 = add i64 %52, 1
  store i64 %53, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %45, %__RV_stat_node_dec.exit.i.i.i, %39, %36, %32
  %54 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %54) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %24, %28, %__RV_pmd_free.exit.i
  ret i8* %ret.0.ph.ph
}

declare i32 @mkstemp(i8*) #8

; Function Attrs: nounwind
declare i32 @unlink(i8* nocapture readonly) #1

declare i32 @close(i32) #8

; Function Attrs: nounwind
declare i8* @strcpy(i8*, i8* nocapture readonly) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_ungetc(%struct.__RV_pmd* %fp_pmd, i32 %ch, %struct._IO_FILE* %fp, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @ungetc(i32 %ch, %struct._IO_FILE* %fp) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @ungetc(i32, %struct._IO_FILE* nocapture) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_vasprintf(%struct.__RV_pmd* %strp_pmd, %struct.__RV_pmd* %fmt_pmd, %struct.__RV_pmd* %ap_pmd, i8** %strp, i8* %fmt, %struct.__va_list_tag* %ap, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %a_line, i32 %a_col, i8* %a_name) #0 {
  %1 = bitcast i8** %strp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %strp_pmd, i8* %1, i64 8, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %3 = icmp eq i8* %fmt, null
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %4 = load i8* %fmt, align 1, !tbaa !29
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i15 = phi i8* [ %7, %.lr.ph.i ], [ %fmt, %.lr.ph.i.preheader ]
  %length.02.i14 = phi i32 [ %6, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %6 = add nsw i32 %length.02.i14, 1
  %7 = getelementptr inbounds i8* %.01.i15, i64 1
  %8 = load i8* %7, align 1, !tbaa !29
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i14, 2
  %phitmp22 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp22, %__RV_sstrlen.exit.loopexit ]
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fmt_pmd, i8* %fmt, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %11 = bitcast %struct.__va_list_tag* %ap to i8*
  %12 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %ap_pmd, i8* %11, i64 24, i8* %file_name, i8* %func_name, i32 %a_line, i32 %a_col, i8* %a_name)
  %13 = tail call i32 @vasprintf(i8** %strp, i8* %fmt, %struct.__va_list_tag* %ap) #9
  %14 = load i8** %strp, align 8, !tbaa !5
  %15 = icmp eq i8* %14, null
  br i1 %15, label %__RV_sstrlen.exit5, label %.lr.ph.i3.preheader

.lr.ph.i3.preheader:                              ; preds = %__RV_sstrlen.exit
  %16 = load i8* %14, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %.lr.ph.i3.preheader, %.lr.ph.i3
  %.01.i213 = phi i8* [ %19, %.lr.ph.i3 ], [ %14, %.lr.ph.i3.preheader ]
  %length.02.i112 = phi i32 [ %18, %.lr.ph.i3 ], [ 0, %.lr.ph.i3.preheader ]
  %18 = add nsw i32 %length.02.i112, 1
  %19 = getelementptr inbounds i8* %.01.i213, i64 1
  %20 = load i8* %19, align 1, !tbaa !29
  %21 = icmp eq i8 %20, 0
  br i1 %21, label %__RV_sstrlen.exit5.loopexit, label %.lr.ph.i3

__RV_sstrlen.exit5.loopexit:                      ; preds = %.lr.ph.i3
  %phitmp23 = sext i32 %18 to i64
  %phitmp24 = add i64 %phitmp23, 1
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %__RV_sstrlen.exit5.loopexit, %.lr.ph.i3.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i4 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %.lr.ph.i3.preheader ], [ %phitmp24, %__RV_sstrlen.exit5.loopexit ]
  %22 = getelementptr inbounds i8* %14, i64 %length.0.lcssa.i4
  %23 = tail call noalias i8* @malloc(i64 16) #9
  %24 = icmp eq i8* %23, null
  br i1 %24, label %__RV_pmd_tbl_update_ns.exit, label %25

; <label>:25                                      ; preds = %__RV_sstrlen.exit5
  %26 = bitcast i8* %23 to %struct.__RV_stat_node*
  %27 = bitcast i8* %23 to i32*
  store i32 4, i32* %27, align 4, !tbaa !9
  %28 = getelementptr inbounds i8* %23, i64 8
  %29 = bitcast i8* %28 to i64*
  store i64 0, i64* %29, align 8, !tbaa !7
  br label %__RV_pmd_tbl_update_ns.exit

__RV_pmd_tbl_update_ns.exit:                      ; preds = %__RV_sstrlen.exit5, %25
  %.0.i.i = phi %struct.__RV_stat_node* [ %26, %25 ], [ null, %__RV_sstrlen.exit5 ]
  %30 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %strp, %struct.__RV_stat_node* %.0.i.i, i8* %14, i8* %22) #9
  %31 = icmp eq %struct.__RV_pmd* %strp_pmd, null
  br i1 %31, label %__RV_pmd_free_null_ptr.exit8, label %32

; <label>:32                                      ; preds = %__RV_pmd_tbl_update_ns.exit
  %33 = getelementptr inbounds %struct.__RV_pmd* %strp_pmd, i64 0, i32 3
  %34 = load i8* %33, align 1, !tbaa !10
  %35 = icmp eq i8 %34, 2
  br i1 %35, label %36, label %__RV_pmd_free_null_ptr.exit8

; <label>:36                                      ; preds = %32
  %37 = getelementptr inbounds %struct.__RV_pmd* %strp_pmd, i64 0, i32 2
  %38 = load %struct.__RV_stat_node** %37, align 8, !tbaa !12
  %39 = icmp eq %struct.__RV_stat_node* %38, null
  br i1 %39, label %__RV_pmd_free.exit.i7, label %40

; <label>:40                                      ; preds = %36
  %41 = getelementptr inbounds %struct.__RV_stat_node* %38, i64 0, i32 1
  %42 = load i64* %41, align 8, !tbaa !7
  switch i64 %42, label %43 [
    i64 0, label %__RV_pmd_free.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i.i6
  ]

; <label>:43                                      ; preds = %40
  %44 = add i64 %42, -1
  store i64 %44, i64* %41, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i7

__RV_stat_node_dec.exit.i.i.i6:                   ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_stat_node* %38, i64 0, i32 0
  %46 = load i32* %45, align 4, !tbaa !9
  %47 = icmp eq i32 %46, 4
  %48 = bitcast %struct.__RV_stat_node* %38 to i8*
  tail call void @free(i8* %48) #9
  br i1 %47, label %49, label %__RV_pmd_free.exit.i7

; <label>:49                                      ; preds = %__RV_stat_node_dec.exit.i.i.i6
  %50 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %51 = getelementptr inbounds %struct.__RV_pmd* %strp_pmd, i64 0, i32 0
  %52 = load i8** %51, align 8, !tbaa !13
  %53 = getelementptr inbounds %struct.__RV_pmd* %strp_pmd, i64 0, i32 1
  %54 = load i8** %53, align 8, !tbaa !14
  %55 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %50, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %52, i8* %54) #11
  %56 = load i64* @__RV_error_count, align 8, !tbaa !1
  %57 = add i64 %56, 1
  store i64 %57, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i7

__RV_pmd_free.exit.i7:                            ; preds = %49, %__RV_stat_node_dec.exit.i.i.i6, %43, %40, %36
  %58 = bitcast %struct.__RV_pmd* %strp_pmd to i8*
  tail call void @free(i8* %58) #9
  br label %__RV_pmd_free_null_ptr.exit8

__RV_pmd_free_null_ptr.exit8:                     ; preds = %__RV_pmd_tbl_update_ns.exit, %32, %__RV_pmd_free.exit.i7
  %59 = icmp eq %struct.__RV_pmd* %fmt_pmd, null
  br i1 %59, label %__RV_pmd_free_null_ptr.exit11, label %60

; <label>:60                                      ; preds = %__RV_pmd_free_null_ptr.exit8
  %61 = getelementptr inbounds %struct.__RV_pmd* %fmt_pmd, i64 0, i32 3
  %62 = load i8* %61, align 1, !tbaa !10
  %63 = icmp eq i8 %62, 2
  br i1 %63, label %64, label %__RV_pmd_free_null_ptr.exit11

; <label>:64                                      ; preds = %60
  %65 = getelementptr inbounds %struct.__RV_pmd* %fmt_pmd, i64 0, i32 2
  %66 = load %struct.__RV_stat_node** %65, align 8, !tbaa !12
  %67 = icmp eq %struct.__RV_stat_node* %66, null
  br i1 %67, label %__RV_pmd_free.exit.i10, label %68

; <label>:68                                      ; preds = %64
  %69 = getelementptr inbounds %struct.__RV_stat_node* %66, i64 0, i32 1
  %70 = load i64* %69, align 8, !tbaa !7
  switch i64 %70, label %71 [
    i64 0, label %__RV_pmd_free.exit.i10
    i64 1, label %__RV_stat_node_dec.exit.i.i.i9
  ]

; <label>:71                                      ; preds = %68
  %72 = add i64 %70, -1
  store i64 %72, i64* %69, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i10

__RV_stat_node_dec.exit.i.i.i9:                   ; preds = %68
  %73 = getelementptr inbounds %struct.__RV_stat_node* %66, i64 0, i32 0
  %74 = load i32* %73, align 4, !tbaa !9
  %75 = icmp eq i32 %74, 4
  %76 = bitcast %struct.__RV_stat_node* %66 to i8*
  tail call void @free(i8* %76) #9
  br i1 %75, label %77, label %__RV_pmd_free.exit.i10

; <label>:77                                      ; preds = %__RV_stat_node_dec.exit.i.i.i9
  %78 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %79 = getelementptr inbounds %struct.__RV_pmd* %fmt_pmd, i64 0, i32 0
  %80 = load i8** %79, align 8, !tbaa !13
  %81 = getelementptr inbounds %struct.__RV_pmd* %fmt_pmd, i64 0, i32 1
  %82 = load i8** %81, align 8, !tbaa !14
  %83 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %78, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %80, i8* %82) #11
  %84 = load i64* @__RV_error_count, align 8, !tbaa !1
  %85 = add i64 %84, 1
  store i64 %85, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i10

__RV_pmd_free.exit.i10:                           ; preds = %77, %__RV_stat_node_dec.exit.i.i.i9, %71, %68, %64
  %86 = bitcast %struct.__RV_pmd* %fmt_pmd to i8*
  tail call void @free(i8* %86) #9
  br label %__RV_pmd_free_null_ptr.exit11

__RV_pmd_free_null_ptr.exit11:                    ; preds = %__RV_pmd_free_null_ptr.exit8, %60, %__RV_pmd_free.exit.i10
  %87 = icmp eq %struct.__RV_pmd* %ap_pmd, null
  br i1 %87, label %__RV_pmd_free_null_ptr.exit, label %88

; <label>:88                                      ; preds = %__RV_pmd_free_null_ptr.exit11
  %89 = getelementptr inbounds %struct.__RV_pmd* %ap_pmd, i64 0, i32 3
  %90 = load i8* %89, align 1, !tbaa !10
  %91 = icmp eq i8 %90, 2
  br i1 %91, label %92, label %__RV_pmd_free_null_ptr.exit

; <label>:92                                      ; preds = %88
  %93 = getelementptr inbounds %struct.__RV_pmd* %ap_pmd, i64 0, i32 2
  %94 = load %struct.__RV_stat_node** %93, align 8, !tbaa !12
  %95 = icmp eq %struct.__RV_stat_node* %94, null
  br i1 %95, label %__RV_pmd_free.exit.i, label %96

; <label>:96                                      ; preds = %92
  %97 = getelementptr inbounds %struct.__RV_stat_node* %94, i64 0, i32 1
  %98 = load i64* %97, align 8, !tbaa !7
  switch i64 %98, label %99 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:99                                      ; preds = %96
  %100 = add i64 %98, -1
  store i64 %100, i64* %97, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %96
  %101 = getelementptr inbounds %struct.__RV_stat_node* %94, i64 0, i32 0
  %102 = load i32* %101, align 4, !tbaa !9
  %103 = icmp eq i32 %102, 4
  %104 = bitcast %struct.__RV_stat_node* %94 to i8*
  tail call void @free(i8* %104) #9
  br i1 %103, label %105, label %__RV_pmd_free.exit.i

; <label>:105                                     ; preds = %__RV_stat_node_dec.exit.i.i.i
  %106 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %107 = getelementptr inbounds %struct.__RV_pmd* %ap_pmd, i64 0, i32 0
  %108 = load i8** %107, align 8, !tbaa !13
  %109 = getelementptr inbounds %struct.__RV_pmd* %ap_pmd, i64 0, i32 1
  %110 = load i8** %109, align 8, !tbaa !14
  %111 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %106, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %108, i8* %110) #11
  %112 = load i64* @__RV_error_count, align 8, !tbaa !1
  %113 = add i64 %112, 1
  store i64 %113, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %105, %__RV_stat_node_dec.exit.i.i.i, %99, %96, %92
  %114 = bitcast %struct.__RV_pmd* %ap_pmd to i8*
  tail call void @free(i8* %114) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit11, %88, %__RV_pmd_free.exit.i
  ret i32 %13
}

declare i32 @vasprintf(i8**, i8*, %struct.__va_list_tag*) #8

; Function Attrs: nounwind uwtable
define i32 @_RV_vfprintf(%struct.__RV_pmd* %fp_pmd, %struct.__RV_pmd* %format_pmd, %struct.__RV_pmd* %arg_pmd, %struct._IO_FILE* %fp, i8* %format, %struct.__va_list_tag* %arg, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %r_line, i32 %r_col, i8* %r_name, i32 %a_line, i32 %a_col, i8* %a_name) #0 {
  %1 = bitcast %struct._IO_FILE* %fp to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %fp_pmd, i8* %1, i64 216, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq i8* %format, null
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %4 = load i8* %format, align 1, !tbaa !29
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i8 = phi i8* [ %7, %.lr.ph.i ], [ %format, %.lr.ph.i.preheader ]
  %length.02.i7 = phi i32 [ %6, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %6 = add nsw i32 %length.02.i7, 1
  %7 = getelementptr inbounds i8* %.01.i8, i64 1
  %8 = load i8* %7, align 1, !tbaa !29
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i7, 2
  %phitmp10 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp10, %__RV_sstrlen.exit.loopexit ]
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %format_pmd, i8* %format, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %r_line, i32 %r_col, i8* %r_name)
  %11 = bitcast %struct.__va_list_tag* %arg to i8*
  %12 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %arg_pmd, i8* %11, i64 24, i8* %file_name, i8* %func_name, i32 %a_line, i32 %a_col, i8* %a_name)
  %13 = icmp eq %struct.__RV_pmd* %fp_pmd, null
  br i1 %13, label %__RV_pmd_free_null_ptr.exit3, label %14

; <label>:14                                      ; preds = %__RV_sstrlen.exit
  %15 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 3
  %16 = load i8* %15, align 1, !tbaa !10
  %17 = icmp eq i8 %16, 2
  br i1 %17, label %18, label %__RV_pmd_free_null_ptr.exit3

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 2
  %20 = load %struct.__RV_stat_node** %19, align 8, !tbaa !12
  %21 = icmp eq %struct.__RV_stat_node* %20, null
  br i1 %21, label %__RV_pmd_free.exit.i2, label %22

; <label>:22                                      ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %20, i64 0, i32 1
  %24 = load i64* %23, align 8, !tbaa !7
  switch i64 %24, label %25 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:25                                      ; preds = %22
  %26 = add i64 %24, -1
  store i64 %26, i64* %23, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %22
  %27 = getelementptr inbounds %struct.__RV_stat_node* %20, i64 0, i32 0
  %28 = load i32* %27, align 4, !tbaa !9
  %29 = icmp eq i32 %28, 4
  %30 = bitcast %struct.__RV_stat_node* %20 to i8*
  tail call void @free(i8* %30) #9
  br i1 %29, label %31, label %__RV_pmd_free.exit.i2

; <label>:31                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %32 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %33 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 0
  %34 = load i8** %33, align 8, !tbaa !13
  %35 = getelementptr inbounds %struct.__RV_pmd* %fp_pmd, i64 0, i32 1
  %36 = load i8** %35, align 8, !tbaa !14
  %37 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %32, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %34, i8* %36) #11
  %38 = load i64* @__RV_error_count, align 8, !tbaa !1
  %39 = add i64 %38, 1
  store i64 %39, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %31, %__RV_stat_node_dec.exit.i.i.i1, %25, %22, %18
  %40 = bitcast %struct.__RV_pmd* %fp_pmd to i8*
  tail call void @free(i8* %40) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_sstrlen.exit, %14, %__RV_pmd_free.exit.i2
  %41 = icmp eq %struct.__RV_pmd* %format_pmd, null
  br i1 %41, label %__RV_pmd_free_null_ptr.exit6, label %42

; <label>:42                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %43 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 3
  %44 = load i8* %43, align 1, !tbaa !10
  %45 = icmp eq i8 %44, 2
  br i1 %45, label %46, label %__RV_pmd_free_null_ptr.exit6

; <label>:46                                      ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 2
  %48 = load %struct.__RV_stat_node** %47, align 8, !tbaa !12
  %49 = icmp eq %struct.__RV_stat_node* %48, null
  br i1 %49, label %__RV_pmd_free.exit.i5, label %50

; <label>:50                                      ; preds = %46
  %51 = getelementptr inbounds %struct.__RV_stat_node* %48, i64 0, i32 1
  %52 = load i64* %51, align 8, !tbaa !7
  switch i64 %52, label %53 [
    i64 0, label %__RV_pmd_free.exit.i5
    i64 1, label %__RV_stat_node_dec.exit.i.i.i4
  ]

; <label>:53                                      ; preds = %50
  %54 = add i64 %52, -1
  store i64 %54, i64* %51, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i5

__RV_stat_node_dec.exit.i.i.i4:                   ; preds = %50
  %55 = getelementptr inbounds %struct.__RV_stat_node* %48, i64 0, i32 0
  %56 = load i32* %55, align 4, !tbaa !9
  %57 = icmp eq i32 %56, 4
  %58 = bitcast %struct.__RV_stat_node* %48 to i8*
  tail call void @free(i8* %58) #9
  br i1 %57, label %59, label %__RV_pmd_free.exit.i5

; <label>:59                                      ; preds = %__RV_stat_node_dec.exit.i.i.i4
  %60 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %61 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 0
  %62 = load i8** %61, align 8, !tbaa !13
  %63 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 1
  %64 = load i8** %63, align 8, !tbaa !14
  %65 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %60, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %62, i8* %64) #11
  %66 = load i64* @__RV_error_count, align 8, !tbaa !1
  %67 = add i64 %66, 1
  store i64 %67, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i5

__RV_pmd_free.exit.i5:                            ; preds = %59, %__RV_stat_node_dec.exit.i.i.i4, %53, %50, %46
  %68 = bitcast %struct.__RV_pmd* %format_pmd to i8*
  tail call void @free(i8* %68) #9
  br label %__RV_pmd_free_null_ptr.exit6

__RV_pmd_free_null_ptr.exit6:                     ; preds = %__RV_pmd_free_null_ptr.exit3, %42, %__RV_pmd_free.exit.i5
  %69 = icmp eq %struct.__RV_pmd* %arg_pmd, null
  br i1 %69, label %__RV_pmd_free_null_ptr.exit, label %70

; <label>:70                                      ; preds = %__RV_pmd_free_null_ptr.exit6
  %71 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 3
  %72 = load i8* %71, align 1, !tbaa !10
  %73 = icmp eq i8 %72, 2
  br i1 %73, label %74, label %__RV_pmd_free_null_ptr.exit

; <label>:74                                      ; preds = %70
  %75 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 2
  %76 = load %struct.__RV_stat_node** %75, align 8, !tbaa !12
  %77 = icmp eq %struct.__RV_stat_node* %76, null
  br i1 %77, label %__RV_pmd_free.exit.i, label %78

; <label>:78                                      ; preds = %74
  %79 = getelementptr inbounds %struct.__RV_stat_node* %76, i64 0, i32 1
  %80 = load i64* %79, align 8, !tbaa !7
  switch i64 %80, label %81 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:81                                      ; preds = %78
  %82 = add i64 %80, -1
  store i64 %82, i64* %79, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %78
  %83 = getelementptr inbounds %struct.__RV_stat_node* %76, i64 0, i32 0
  %84 = load i32* %83, align 4, !tbaa !9
  %85 = icmp eq i32 %84, 4
  %86 = bitcast %struct.__RV_stat_node* %76 to i8*
  tail call void @free(i8* %86) #9
  br i1 %85, label %87, label %__RV_pmd_free.exit.i

; <label>:87                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %88 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %89 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 0
  %90 = load i8** %89, align 8, !tbaa !13
  %91 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 1
  %92 = load i8** %91, align 8, !tbaa !14
  %93 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %88, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %90, i8* %92) #11
  %94 = load i64* @__RV_error_count, align 8, !tbaa !1
  %95 = add i64 %94, 1
  store i64 %95, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %87, %__RV_stat_node_dec.exit.i.i.i, %81, %78, %74
  %96 = bitcast %struct.__RV_pmd* %arg_pmd to i8*
  tail call void @free(i8* %96) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit6, %70, %__RV_pmd_free.exit.i
  %97 = tail call i32 @vfprintf(%struct._IO_FILE* %fp, i8* %format, %struct.__va_list_tag* %arg) #9
  ret i32 %97
}

; Function Attrs: nounwind
declare i32 @vfprintf(%struct._IO_FILE* nocapture, i8* nocapture readonly, %struct.__va_list_tag*) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_vprintf(%struct.__RV_pmd* %format_pmd, %struct.__RV_pmd* %arg_pmd, i8* %format, %struct.__va_list_tag* %arg, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %a_line, i32 %a_col, i8* %a_name) #0 {
  %1 = icmp eq i8* %format, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %format, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %5, %.lr.ph.i ], [ %format, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i4, 1
  %5 = getelementptr inbounds i8* %.01.i5, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %format_pmd, i8* %format, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %9 = bitcast %struct.__va_list_tag* %arg to i8*
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %arg_pmd, i8* %9, i64 24, i8* %file_name, i8* %func_name, i32 %a_line, i32 %a_col, i8* %a_name)
  %11 = icmp eq %struct.__RV_pmd* %format_pmd, null
  br i1 %11, label %__RV_pmd_free_null_ptr.exit, label %12

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 3
  %14 = load i8* %13, align 1, !tbaa !10
  %15 = icmp eq i8 %14, 2
  br i1 %15, label %16, label %__RV_pmd_free_null_ptr.exit

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 2
  %18 = load %struct.__RV_stat_node** %17, align 8, !tbaa !12
  %19 = icmp eq %struct.__RV_stat_node* %18, null
  br i1 %19, label %__RV_pmd_free.exit.i, label %20

; <label>:20                                      ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 1
  %22 = load i64* %21, align 8, !tbaa !7
  switch i64 %22, label %23 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:23                                      ; preds = %20
  %24 = add i64 %22, -1
  store i64 %24, i64* %21, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %20
  %25 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 0
  %26 = load i32* %25, align 4, !tbaa !9
  %27 = icmp eq i32 %26, 4
  %28 = bitcast %struct.__RV_stat_node* %18 to i8*
  tail call void @free(i8* %28) #9
  br i1 %27, label %29, label %__RV_pmd_free.exit.i

; <label>:29                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %30 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %31 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 0
  %32 = load i8** %31, align 8, !tbaa !13
  %33 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 1
  %34 = load i8** %33, align 8, !tbaa !14
  %35 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %30, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %32, i8* %34) #11
  %36 = load i64* @__RV_error_count, align 8, !tbaa !1
  %37 = add i64 %36, 1
  store i64 %37, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %29, %__RV_stat_node_dec.exit.i.i.i, %23, %20, %16
  %38 = bitcast %struct.__RV_pmd* %format_pmd to i8*
  tail call void @free(i8* %38) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %12, %__RV_pmd_free.exit.i
  %39 = icmp eq %struct.__RV_pmd* %arg_pmd, null
  br i1 %39, label %__RV_pmd_free_null_ptr.exit3, label %40

; <label>:40                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %41 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 3
  %42 = load i8* %41, align 1, !tbaa !10
  %43 = icmp eq i8 %42, 2
  br i1 %43, label %44, label %__RV_pmd_free_null_ptr.exit3

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !12
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_pmd_free.exit.i2, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_pmd_free.exit.i2

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !13
  %61 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 1
  %62 = load i8** %61, align 8, !tbaa !14
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %57, %__RV_stat_node_dec.exit.i.i.i1, %51, %48, %44
  %66 = bitcast %struct.__RV_pmd* %arg_pmd to i8*
  tail call void @free(i8* %66) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %40, %__RV_pmd_free.exit.i2
  %67 = load %struct._IO_FILE** @stdout, align 8, !tbaa !5
  %68 = tail call i32 @vfprintf(%struct._IO_FILE* %67, i8* %format, %struct.__va_list_tag* %arg) #9
  ret i32 %68
}

; Function Attrs: inlinehint nounwind uwtable
define available_externally i32 @vprintf(i8* noalias nocapture readonly %__fmt, %struct.__va_list_tag* %__arg) #2 {
  %1 = load %struct._IO_FILE** @stdout, align 8, !tbaa !5
  %2 = tail call i32 @vfprintf(%struct._IO_FILE* %1, i8* %__fmt, %struct.__va_list_tag* %__arg) #9
  ret i32 %2
}

; Function Attrs: nounwind uwtable
define i32 @_RV_vsprintf(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %format_pmd, %struct.__RV_pmd* %arg_pmd, i8* %str, i8* %format, %struct.__va_list_tag* %arg, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %f_line, i32 %f_col, i8* %f_name, i32 %a_line, i32 %a_col, i8* %a_name) #0 {
  %buffer = alloca [8192 x i8], align 16
  %1 = getelementptr inbounds [8192 x i8]* %buffer, i64 0, i64 0
  call void @llvm.lifetime.start(i64 8192, i8* %1) #9
  %2 = icmp eq i8* %format, null
  br i1 %2, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %3 = load i8* %format, align 1, !tbaa !29
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i15 = phi i8* [ %6, %.lr.ph.i ], [ %format, %.lr.ph.i.preheader ]
  %length.02.i14 = phi i32 [ %5, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %5 = add nsw i32 %length.02.i14, 1
  %6 = getelementptr inbounds i8* %.01.i15, i64 1
  %7 = load i8* %6, align 1, !tbaa !29
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp20 = add i32 %length.02.i14, 2
  %phitmp21 = sext i32 %phitmp20 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp21, %__RV_sstrlen.exit.loopexit ]
  %9 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %format_pmd, i8* %format, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %10 = bitcast %struct.__va_list_tag* %arg to i8*
  %11 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %arg_pmd, i8* %10, i64 24, i8* %file_name, i8* %func_name, i32 %a_line, i32 %a_col, i8* %a_name)
  %12 = call i32 @vsprintf(i8* %1, i8* %format, %struct.__va_list_tag* %arg) #9
  %13 = load i8* %1, align 16, !tbaa !29
  %14 = icmp eq i8 %13, 0
  br i1 %14, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %__RV_sstrlen.exit, %.lr.ph.i3
  %.01.i213 = phi i8* [ %15, %.lr.ph.i3 ], [ %1, %__RV_sstrlen.exit ]
  %length.02.i112 = phi i32 [ %phitmp, %.lr.ph.i3 ], [ 1, %__RV_sstrlen.exit ]
  %15 = getelementptr inbounds i8* %.01.i213, i64 1
  %phitmp = add i32 %length.02.i112, 1
  %16 = load i8* %15, align 1, !tbaa !29
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge, label %.lr.ph.i3

.lr.ph.i3.__RV_sstrlen.exit5_crit_edge:           ; preds = %.lr.ph.i3
  %phitmp18 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge, %__RV_sstrlen.exit
  %length.02.i1.lcssa = phi i64 [ %phitmp18, %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge ], [ 1, %__RV_sstrlen.exit ]
  %18 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.02.i1.lcssa, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %19 = call i8* @strcpy(i8* %str, i8* %1) #9
  %20 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %20, label %__RV_pmd_free_null_ptr.exit8, label %21

; <label>:21                                      ; preds = %__RV_sstrlen.exit5
  %22 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %23 = load i8* %22, align 1, !tbaa !10
  %24 = icmp eq i8 %23, 2
  br i1 %24, label %25, label %__RV_pmd_free_null_ptr.exit8

; <label>:25                                      ; preds = %21
  %26 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %27 = load %struct.__RV_stat_node** %26, align 8, !tbaa !12
  %28 = icmp eq %struct.__RV_stat_node* %27, null
  br i1 %28, label %__RV_pmd_free.exit.i7, label %29

; <label>:29                                      ; preds = %25
  %30 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 1
  %31 = load i64* %30, align 8, !tbaa !7
  switch i64 %31, label %32 [
    i64 0, label %__RV_pmd_free.exit.i7
    i64 1, label %__RV_stat_node_dec.exit.i.i.i6
  ]

; <label>:32                                      ; preds = %29
  %33 = add i64 %31, -1
  store i64 %33, i64* %30, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i7

__RV_stat_node_dec.exit.i.i.i6:                   ; preds = %29
  %34 = getelementptr inbounds %struct.__RV_stat_node* %27, i64 0, i32 0
  %35 = load i32* %34, align 4, !tbaa !9
  %36 = icmp eq i32 %35, 4
  %37 = bitcast %struct.__RV_stat_node* %27 to i8*
  tail call void @free(i8* %37) #9
  br i1 %36, label %38, label %__RV_pmd_free.exit.i7

; <label>:38                                      ; preds = %__RV_stat_node_dec.exit.i.i.i6
  %39 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %40 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %41 = load i8** %40, align 8, !tbaa !13
  %42 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %43 = load i8** %42, align 8, !tbaa !14
  %44 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %39, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %41, i8* %43) #11
  %45 = load i64* @__RV_error_count, align 8, !tbaa !1
  %46 = add i64 %45, 1
  store i64 %46, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i7

__RV_pmd_free.exit.i7:                            ; preds = %38, %__RV_stat_node_dec.exit.i.i.i6, %32, %29, %25
  %47 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %47) #9
  br label %__RV_pmd_free_null_ptr.exit8

__RV_pmd_free_null_ptr.exit8:                     ; preds = %__RV_sstrlen.exit5, %21, %__RV_pmd_free.exit.i7
  %48 = icmp eq %struct.__RV_pmd* %format_pmd, null
  br i1 %48, label %__RV_pmd_free_null_ptr.exit11, label %49

; <label>:49                                      ; preds = %__RV_pmd_free_null_ptr.exit8
  %50 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 3
  %51 = load i8* %50, align 1, !tbaa !10
  %52 = icmp eq i8 %51, 2
  br i1 %52, label %53, label %__RV_pmd_free_null_ptr.exit11

; <label>:53                                      ; preds = %49
  %54 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 2
  %55 = load %struct.__RV_stat_node** %54, align 8, !tbaa !12
  %56 = icmp eq %struct.__RV_stat_node* %55, null
  br i1 %56, label %__RV_pmd_free.exit.i10, label %57

; <label>:57                                      ; preds = %53
  %58 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 1
  %59 = load i64* %58, align 8, !tbaa !7
  switch i64 %59, label %60 [
    i64 0, label %__RV_pmd_free.exit.i10
    i64 1, label %__RV_stat_node_dec.exit.i.i.i9
  ]

; <label>:60                                      ; preds = %57
  %61 = add i64 %59, -1
  store i64 %61, i64* %58, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i10

__RV_stat_node_dec.exit.i.i.i9:                   ; preds = %57
  %62 = getelementptr inbounds %struct.__RV_stat_node* %55, i64 0, i32 0
  %63 = load i32* %62, align 4, !tbaa !9
  %64 = icmp eq i32 %63, 4
  %65 = bitcast %struct.__RV_stat_node* %55 to i8*
  tail call void @free(i8* %65) #9
  br i1 %64, label %66, label %__RV_pmd_free.exit.i10

; <label>:66                                      ; preds = %__RV_stat_node_dec.exit.i.i.i9
  %67 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %68 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 0
  %69 = load i8** %68, align 8, !tbaa !13
  %70 = getelementptr inbounds %struct.__RV_pmd* %format_pmd, i64 0, i32 1
  %71 = load i8** %70, align 8, !tbaa !14
  %72 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %67, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %69, i8* %71) #11
  %73 = load i64* @__RV_error_count, align 8, !tbaa !1
  %74 = add i64 %73, 1
  store i64 %74, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i10

__RV_pmd_free.exit.i10:                           ; preds = %66, %__RV_stat_node_dec.exit.i.i.i9, %60, %57, %53
  %75 = bitcast %struct.__RV_pmd* %format_pmd to i8*
  tail call void @free(i8* %75) #9
  br label %__RV_pmd_free_null_ptr.exit11

__RV_pmd_free_null_ptr.exit11:                    ; preds = %__RV_pmd_free_null_ptr.exit8, %49, %__RV_pmd_free.exit.i10
  %76 = icmp eq %struct.__RV_pmd* %arg_pmd, null
  br i1 %76, label %__RV_pmd_free_null_ptr.exit, label %77

; <label>:77                                      ; preds = %__RV_pmd_free_null_ptr.exit11
  %78 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 3
  %79 = load i8* %78, align 1, !tbaa !10
  %80 = icmp eq i8 %79, 2
  br i1 %80, label %81, label %__RV_pmd_free_null_ptr.exit

; <label>:81                                      ; preds = %77
  %82 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 2
  %83 = load %struct.__RV_stat_node** %82, align 8, !tbaa !12
  %84 = icmp eq %struct.__RV_stat_node* %83, null
  br i1 %84, label %__RV_pmd_free.exit.i, label %85

; <label>:85                                      ; preds = %81
  %86 = getelementptr inbounds %struct.__RV_stat_node* %83, i64 0, i32 1
  %87 = load i64* %86, align 8, !tbaa !7
  switch i64 %87, label %88 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:88                                      ; preds = %85
  %89 = add i64 %87, -1
  store i64 %89, i64* %86, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %85
  %90 = getelementptr inbounds %struct.__RV_stat_node* %83, i64 0, i32 0
  %91 = load i32* %90, align 4, !tbaa !9
  %92 = icmp eq i32 %91, 4
  %93 = bitcast %struct.__RV_stat_node* %83 to i8*
  tail call void @free(i8* %93) #9
  br i1 %92, label %94, label %__RV_pmd_free.exit.i

; <label>:94                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %95 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %96 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 0
  %97 = load i8** %96, align 8, !tbaa !13
  %98 = getelementptr inbounds %struct.__RV_pmd* %arg_pmd, i64 0, i32 1
  %99 = load i8** %98, align 8, !tbaa !14
  %100 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %95, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %97, i8* %99) #11
  %101 = load i64* @__RV_error_count, align 8, !tbaa !1
  %102 = add i64 %101, 1
  store i64 %102, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %94, %__RV_stat_node_dec.exit.i.i.i, %88, %85, %81
  %103 = bitcast %struct.__RV_pmd* %arg_pmd to i8*
  tail call void @free(i8* %103) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit11, %77, %__RV_pmd_free.exit.i
  call void @llvm.lifetime.end(i64 8192, i8* %1) #9
  ret i32 %12
}

; Function Attrs: nounwind
declare void @llvm.lifetime.start(i64, i8* nocapture) #9

; Function Attrs: nounwind
declare i32 @vsprintf(i8* nocapture, i8* nocapture readonly, %struct.__va_list_tag*) #1

; Function Attrs: nounwind
declare void @llvm.lifetime.end(i64, i8* nocapture) #9

; Function Attrs: nounwind uwtable
define void @__RV_stdio_init_code() #0 {
  %1 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %2 = load %struct._IO_FILE** @stdin, align 8, !tbaa !5
  %3 = bitcast %struct._IO_FILE* %2 to i8*
  %4 = getelementptr inbounds %struct._IO_FILE* %2, i64 1
  %5 = bitcast %struct._IO_FILE* %4 to i8*
  %6 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stdin to i8**), %struct.__RV_stat_node* %1, i8* %3, i8* %5)
  %7 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %8 = load %struct._IO_FILE** @stdout, align 8, !tbaa !5
  %9 = bitcast %struct._IO_FILE* %8 to i8*
  %10 = getelementptr inbounds %struct._IO_FILE* %8, i64 1
  %11 = bitcast %struct._IO_FILE* %10 to i8*
  %12 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stdout to i8**), %struct.__RV_stat_node* %7, i8* %9, i8* %11)
  %13 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %14 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %15 = bitcast %struct._IO_FILE* %14 to i8*
  %16 = getelementptr inbounds %struct._IO_FILE* %14, i64 1
  %17 = bitcast %struct._IO_FILE* %16 to i8*
  %18 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stderr to i8**), %struct.__RV_stat_node* %13, i8* %15, i8* %17)
  ret void
}

; Function Attrs: nounwind uwtable
define void @__RV_stdio_clear_code() #0 {
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stdin to i8**))
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stdout to i8**))
  tail call void @__RV_pmd_tbl_remove(i8** bitcast (%struct._IO_FILE** @stderr to i8**))
  ret void
}

; Function Attrs: nounwind uwtable
define i32 @_RV_atexit(%struct.__RV_pmd* %func_pmd, void ()* %func, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name) #0 {
  %1 = bitcast void ()* %func to i8*
  %2 = tail call i8* @__RV_check_dpfv(%struct.__RV_pmd* %func_pmd, i8* %1, i8* %file_name, i8* %func_name, i32 %f_line, i32 %f_col, i8* %f_name)
  %3 = icmp eq %struct.__RV_pmd* %func_pmd, null
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %4

; <label>:4                                       ; preds = %0
  %5 = getelementptr inbounds %struct.__RV_pmd* %func_pmd, i64 0, i32 3
  %6 = load i8* %5, align 1, !tbaa !10
  %7 = icmp eq i8 %6, 2
  br i1 %7, label %8, label %__RV_pmd_free_null_ptr.exit

; <label>:8                                       ; preds = %4
  %9 = getelementptr inbounds %struct.__RV_pmd* %func_pmd, i64 0, i32 2
  %10 = load %struct.__RV_stat_node** %9, align 8, !tbaa !12
  %11 = icmp eq %struct.__RV_stat_node* %10, null
  br i1 %11, label %__RV_pmd_free.exit.i, label %12

; <label>:12                                      ; preds = %8
  %13 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 1
  %14 = load i64* %13, align 8, !tbaa !7
  switch i64 %14, label %15 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:15                                      ; preds = %12
  %16 = add i64 %14, -1
  store i64 %16, i64* %13, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_stat_node* %10, i64 0, i32 0
  %18 = load i32* %17, align 4, !tbaa !9
  %19 = icmp eq i32 %18, 4
  %20 = bitcast %struct.__RV_stat_node* %10 to i8*
  tail call void @free(i8* %20) #9
  br i1 %19, label %21, label %__RV_pmd_free.exit.i

; <label>:21                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %22 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %23 = getelementptr inbounds %struct.__RV_pmd* %func_pmd, i64 0, i32 0
  %24 = load i8** %23, align 8, !tbaa !13
  %25 = getelementptr inbounds %struct.__RV_pmd* %func_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %22, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %24, i8* %26) #11
  %28 = load i64* @__RV_error_count, align 8, !tbaa !1
  %29 = add i64 %28, 1
  store i64 %29, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %21, %__RV_stat_node_dec.exit.i.i.i, %15, %12, %8
  %30 = bitcast %struct.__RV_pmd* %func_pmd to i8*
  tail call void @free(i8* %30) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %4, %__RV_pmd_free.exit.i
  %31 = tail call i32 @atexit(void ()* %func) #9
  ret i32 %31
}

; Function Attrs: nounwind
declare i32 @atexit(void ()*) #1

; Function Attrs: nounwind uwtable
define double @_RV_atof(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call double @strtod(i8* nocapture %str, i8** null) #9
  ret double %37
}

; Function Attrs: inlinehint nounwind readonly uwtable
define available_externally double @atof(i8* nocapture readonly %__nptr) #3 {
  %1 = tail call double @strtod(i8* nocapture %__nptr, i8** null) #9
  ret double %1
}

; Function Attrs: nounwind uwtable
define i32 @_RV_atoi(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i64 @strtol(i8* nocapture %str, i8** null, i32 10) #9
  %38 = trunc i64 %37 to i32
  ret i32 %38
}

; Function Attrs: inlinehint nounwind readonly uwtable
define available_externally i32 @atoi(i8* nocapture readonly %__nptr) #3 {
  %1 = tail call i64 @strtol(i8* nocapture %__nptr, i8** null, i32 10) #9
  %2 = trunc i64 %1 to i32
  ret i32 %2
}

; Function Attrs: nounwind uwtable
define i64 @_RV_atol(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i64 @strtol(i8* nocapture %str, i8** null, i32 10) #9
  ret i64 %37
}

; Function Attrs: inlinehint nounwind readonly uwtable
define available_externally i64 @atol(i8* nocapture readonly %__nptr) #3 {
  %1 = tail call i64 @strtol(i8* nocapture %__nptr, i8** null, i32 10) #9
  ret i64 %1
}

; Function Attrs: nounwind uwtable
define i8* @_RV_bsearch(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %key_pmd, %struct.__RV_pmd* %base_pmd, %struct.__RV_pmd* %compar_pmd, i8* %key, i8* %base, i64 %num, i64 %size, i32 (i8*, i8*)* %compar, i8* %file_name, i8* %func_name, i32 %k_line, i32 %k_col, i8* %k_name, i32 %b_line, i32 %b_col, i8* %b_name, i32 %c_line, i32 %c_col, i8* %c_name) #0 {
  %1 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %key_pmd, i8* %key, i64 %size, i8* %file_name, i8* %func_name, i32 %k_line, i32 %k_col, i8* %k_name)
  %2 = mul i64 %size, %num
  %3 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %base_pmd, i8* %base, i64 %2, i8* %file_name, i8* %func_name, i32 %b_line, i32 %b_col, i8* %b_name)
  %4 = bitcast i32 (i8*, i8*)* %compar to i8*
  %5 = tail call i8* @__RV_check_dpfv(%struct.__RV_pmd* %compar_pmd, i8* %4, i8* %file_name, i8* %func_name, i32 %c_line, i32 %c_col, i8* %c_name)
  %6 = bitcast i32 (i8*, i8*)* %compar to void ()*
  %7 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* %6, i8 zeroext 2)
  %8 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_update_pmd(void ()* %6, i8 zeroext 0, %struct.__RV_pmd* %key_pmd)
  %9 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_update_pmd(void ()* %6, i8 zeroext 1, %struct.__RV_pmd* %base_pmd)
  %10 = icmp eq i64 %num, 0
  br i1 %10, label %bsearch.exit.thread, label %.lr.ph.i

.outer.loopexit.i:                                ; preds = %14
  %11 = icmp ult i64 %__l.02.i, %16
  br i1 %11, label %.lr.ph.i, label %bsearch.exit.thread

.lr.ph.i:                                         ; preds = %0, %.outer.loopexit.i
  %__l.0.ph5.i = phi i64 [ %__l.02.i, %.outer.loopexit.i ], [ 0, %0 ]
  %__u.0.ph4.i = phi i64 [ %16, %.outer.loopexit.i ], [ %num, %0 ]
  br label %14

; <label>:12                                      ; preds = %21
  %13 = icmp ult i64 %23, %__u.0.ph4.i
  br i1 %13, label %14, label %bsearch.exit.thread

; <label>:14                                      ; preds = %12, %.lr.ph.i
  %__l.02.i = phi i64 [ %__l.0.ph5.i, %.lr.ph.i ], [ %23, %12 ]
  %15 = add i64 %__l.02.i, %__u.0.ph4.i
  %16 = lshr i64 %15, 1
  %17 = mul i64 %16, %size
  %18 = getelementptr inbounds i8* %base, i64 %17
  %19 = tail call i32 %compar(i8* %key, i8* %18) #9
  %20 = icmp slt i32 %19, 0
  br i1 %20, label %.outer.loopexit.i, label %21

; <label>:21                                      ; preds = %14
  %22 = icmp sgt i32 %19, 0
  %23 = add i64 %16, 1
  br i1 %22, label %12, label %bsearch.exit

bsearch.exit.thread:                              ; preds = %.outer.loopexit.i, %12, %0
  tail call void @__RV_fmd_tbl_remove(void ()* %6)
  br label %25

bsearch.exit:                                     ; preds = %21
  tail call void @__RV_fmd_tbl_remove(void ()* %6)
  %24 = icmp eq i8* %18, null
  br i1 %24, label %25, label %54

; <label>:25                                      ; preds = %bsearch.exit.thread, %bsearch.exit
  %26 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %26, label %__RV_pmd_set_null.exit, label %27

; <label>:27                                      ; preds = %25
  %28 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %29 = load %struct.__RV_stat_node** %28, align 8, !tbaa !12
  %30 = icmp eq %struct.__RV_stat_node* %29, null
  br i1 %30, label %__RV_pmd_dc_snda.exit.i, label %31

; <label>:31                                      ; preds = %27
  %32 = getelementptr inbounds %struct.__RV_stat_node* %29, i64 0, i32 1
  %33 = load i64* %32, align 8, !tbaa !7
  switch i64 %33, label %34 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:34                                      ; preds = %31
  %35 = add i64 %33, -1
  store i64 %35, i64* %32, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %31
  %36 = getelementptr inbounds %struct.__RV_stat_node* %29, i64 0, i32 0
  %37 = load i32* %36, align 4, !tbaa !9
  %38 = icmp eq i32 %37, 4
  %39 = bitcast %struct.__RV_stat_node* %29 to i8*
  tail call void @free(i8* %39) #9
  br i1 %38, label %40, label %__RV_pmd_dc_snda.exit.i

; <label>:40                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %41 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %42 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %43 = load i8** %42, align 8, !tbaa !13
  %44 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %45 = load i8** %44, align 8, !tbaa !14
  %46 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %41, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %43, i8* %45) #11
  %47 = load i64* @__RV_error_count, align 8, !tbaa !1
  %48 = add i64 %47, 1
  store i64 %48, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %40, %__RV_stat_node_dec.exit.i.i, %34, %31, %27
  %49 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %50 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %50, i8 0, i64 24, i32 8, i1 false) #9
  %51 = load i8* %49, align 1, !tbaa !10
  %52 = icmp eq i8 %51, 0
  br i1 %52, label %53, label %__RV_pmd_set_null.exit

; <label>:53                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %49, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:54                                      ; preds = %bsearch.exit
  %55 = tail call %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %base_pmd)
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %53, %__RV_pmd_dc_snda.exit.i, %25, %54
  %.0.i7 = phi i8* [ %18, %54 ], [ null, %25 ], [ null, %__RV_pmd_dc_snda.exit.i ], [ null, %53 ]
  %56 = icmp eq %struct.__RV_pmd* %key_pmd, null
  br i1 %56, label %__RV_pmd_free_null_ptr.exit, label %57

; <label>:57                                      ; preds = %__RV_pmd_set_null.exit
  %58 = getelementptr inbounds %struct.__RV_pmd* %key_pmd, i64 0, i32 3
  %59 = load i8* %58, align 1, !tbaa !10
  %60 = icmp eq i8 %59, 2
  br i1 %60, label %61, label %__RV_pmd_free_null_ptr.exit

; <label>:61                                      ; preds = %57
  %62 = getelementptr inbounds %struct.__RV_pmd* %key_pmd, i64 0, i32 2
  %63 = load %struct.__RV_stat_node** %62, align 8, !tbaa !12
  %64 = icmp eq %struct.__RV_stat_node* %63, null
  br i1 %64, label %__RV_pmd_free.exit.i, label %65

; <label>:65                                      ; preds = %61
  %66 = getelementptr inbounds %struct.__RV_stat_node* %63, i64 0, i32 1
  %67 = load i64* %66, align 8, !tbaa !7
  switch i64 %67, label %68 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:68                                      ; preds = %65
  %69 = add i64 %67, -1
  store i64 %69, i64* %66, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %65
  %70 = getelementptr inbounds %struct.__RV_stat_node* %63, i64 0, i32 0
  %71 = load i32* %70, align 4, !tbaa !9
  %72 = icmp eq i32 %71, 4
  %73 = bitcast %struct.__RV_stat_node* %63 to i8*
  tail call void @free(i8* %73) #9
  br i1 %72, label %74, label %__RV_pmd_free.exit.i

; <label>:74                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %75 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %76 = getelementptr inbounds %struct.__RV_pmd* %key_pmd, i64 0, i32 0
  %77 = load i8** %76, align 8, !tbaa !13
  %78 = getelementptr inbounds %struct.__RV_pmd* %key_pmd, i64 0, i32 1
  %79 = load i8** %78, align 8, !tbaa !14
  %80 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %75, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %77, i8* %79) #11
  %81 = load i64* @__RV_error_count, align 8, !tbaa !1
  %82 = add i64 %81, 1
  store i64 %82, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %74, %__RV_stat_node_dec.exit.i.i.i, %68, %65, %61
  %83 = bitcast %struct.__RV_pmd* %key_pmd to i8*
  tail call void @free(i8* %83) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set_null.exit, %57, %__RV_pmd_free.exit.i
  %84 = icmp eq %struct.__RV_pmd* %base_pmd, null
  br i1 %84, label %__RV_pmd_free_null_ptr.exit3, label %85

; <label>:85                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %86 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 3
  %87 = load i8* %86, align 1, !tbaa !10
  %88 = icmp eq i8 %87, 2
  br i1 %88, label %89, label %__RV_pmd_free_null_ptr.exit3

; <label>:89                                      ; preds = %85
  %90 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 2
  %91 = load %struct.__RV_stat_node** %90, align 8, !tbaa !12
  %92 = icmp eq %struct.__RV_stat_node* %91, null
  br i1 %92, label %__RV_pmd_free.exit.i2, label %93

; <label>:93                                      ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_stat_node* %91, i64 0, i32 1
  %95 = load i64* %94, align 8, !tbaa !7
  switch i64 %95, label %96 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:96                                      ; preds = %93
  %97 = add i64 %95, -1
  store i64 %97, i64* %94, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %93
  %98 = getelementptr inbounds %struct.__RV_stat_node* %91, i64 0, i32 0
  %99 = load i32* %98, align 4, !tbaa !9
  %100 = icmp eq i32 %99, 4
  %101 = bitcast %struct.__RV_stat_node* %91 to i8*
  tail call void @free(i8* %101) #9
  br i1 %100, label %102, label %__RV_pmd_free.exit.i2

; <label>:102                                     ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %103 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %104 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 0
  %105 = load i8** %104, align 8, !tbaa !13
  %106 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 1
  %107 = load i8** %106, align 8, !tbaa !14
  %108 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %103, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %105, i8* %107) #11
  %109 = load i64* @__RV_error_count, align 8, !tbaa !1
  %110 = add i64 %109, 1
  store i64 %110, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %102, %__RV_stat_node_dec.exit.i.i.i1, %96, %93, %89
  %111 = bitcast %struct.__RV_pmd* %base_pmd to i8*
  tail call void @free(i8* %111) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %85, %__RV_pmd_free.exit.i2
  %112 = icmp eq %struct.__RV_pmd* %compar_pmd, null
  br i1 %112, label %__RV_pmd_free_null_ptr.exit6, label %113

; <label>:113                                     ; preds = %__RV_pmd_free_null_ptr.exit3
  %114 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 3
  %115 = load i8* %114, align 1, !tbaa !10
  %116 = icmp eq i8 %115, 2
  br i1 %116, label %117, label %__RV_pmd_free_null_ptr.exit6

; <label>:117                                     ; preds = %113
  %118 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 2
  %119 = load %struct.__RV_stat_node** %118, align 8, !tbaa !12
  %120 = icmp eq %struct.__RV_stat_node* %119, null
  br i1 %120, label %__RV_pmd_free.exit.i5, label %121

; <label>:121                                     ; preds = %117
  %122 = getelementptr inbounds %struct.__RV_stat_node* %119, i64 0, i32 1
  %123 = load i64* %122, align 8, !tbaa !7
  switch i64 %123, label %124 [
    i64 0, label %__RV_pmd_free.exit.i5
    i64 1, label %__RV_stat_node_dec.exit.i.i.i4
  ]

; <label>:124                                     ; preds = %121
  %125 = add i64 %123, -1
  store i64 %125, i64* %122, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i5

__RV_stat_node_dec.exit.i.i.i4:                   ; preds = %121
  %126 = getelementptr inbounds %struct.__RV_stat_node* %119, i64 0, i32 0
  %127 = load i32* %126, align 4, !tbaa !9
  %128 = icmp eq i32 %127, 4
  %129 = bitcast %struct.__RV_stat_node* %119 to i8*
  tail call void @free(i8* %129) #9
  br i1 %128, label %130, label %__RV_pmd_free.exit.i5

; <label>:130                                     ; preds = %__RV_stat_node_dec.exit.i.i.i4
  %131 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %132 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 0
  %133 = load i8** %132, align 8, !tbaa !13
  %134 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 1
  %135 = load i8** %134, align 8, !tbaa !14
  %136 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %131, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %133, i8* %135) #11
  %137 = load i64* @__RV_error_count, align 8, !tbaa !1
  %138 = add i64 %137, 1
  store i64 %138, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i5

__RV_pmd_free.exit.i5:                            ; preds = %130, %__RV_stat_node_dec.exit.i.i.i4, %124, %121, %117
  %139 = bitcast %struct.__RV_pmd* %compar_pmd to i8*
  tail call void @free(i8* %139) #9
  br label %__RV_pmd_free_null_ptr.exit6

__RV_pmd_free_null_ptr.exit6:                     ; preds = %__RV_pmd_free_null_ptr.exit3, %113, %__RV_pmd_free.exit.i5
  ret i8* %.0.i7
}

; Function Attrs: inlinehint nounwind uwtable
define available_externally i8* @bsearch(i8* %__key, i8* %__base, i64 %__nmemb, i64 %__size, i32 (i8*, i8*)* nocapture %__compar) #2 {
  %1 = icmp eq i64 %__nmemb, 0
  br i1 %1, label %split3, label %.lr.ph

.outer.loopexit:                                  ; preds = %5
  %2 = icmp ult i64 %__l.02, %7
  br i1 %2, label %.lr.ph, label %split3

.lr.ph:                                           ; preds = %0, %.outer.loopexit
  %__l.0.ph5 = phi i64 [ %__l.02, %.outer.loopexit ], [ 0, %0 ]
  %__u.0.ph4 = phi i64 [ %7, %.outer.loopexit ], [ %__nmemb, %0 ]
  br label %5

; <label>:3                                       ; preds = %12
  %4 = icmp ult i64 %14, %__u.0.ph4
  br i1 %4, label %5, label %split3

; <label>:5                                       ; preds = %.lr.ph, %3
  %__l.02 = phi i64 [ %__l.0.ph5, %.lr.ph ], [ %14, %3 ]
  %6 = add i64 %__l.02, %__u.0.ph4
  %7 = lshr i64 %6, 1
  %8 = mul i64 %7, %__size
  %9 = getelementptr inbounds i8* %__base, i64 %8
  %10 = tail call i32 %__compar(i8* %__key, i8* %9) #9
  %11 = icmp slt i32 %10, 0
  br i1 %11, label %.outer.loopexit, label %12

; <label>:12                                      ; preds = %5
  %13 = icmp sgt i32 %10, 0
  %14 = add i64 %7, 1
  br i1 %13, label %3, label %split3

split3:                                           ; preds = %.outer.loopexit, %3, %12, %0
  %.0 = phi i8* [ null, %0 ], [ null, %3 ], [ %9, %12 ], [ null, %.outer.loopexit ]
  ret i8* %.0
}

; Function Attrs: nounwind uwtable
define i8* @_RV_calloc(%struct.__RV_pmd* %ret_pmd, i64 %n, i64 %size) #0 {
  %1 = tail call noalias i8* @calloc(i64 %n, i64 %size) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %3, label %32

; <label>:3                                       ; preds = %0
  %4 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %4, label %__RV_pmd_set_null.exit, label %5

; <label>:5                                       ; preds = %3
  %6 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %7 = load %struct.__RV_stat_node** %6, align 8, !tbaa !12
  %8 = icmp eq %struct.__RV_stat_node* %7, null
  br i1 %8, label %__RV_pmd_dc_snda.exit.i, label %9

; <label>:9                                       ; preds = %5
  %10 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 1
  %11 = load i64* %10, align 8, !tbaa !7
  switch i64 %11, label %12 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:12                                      ; preds = %9
  %13 = add i64 %11, -1
  store i64 %13, i64* %10, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %9
  %14 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 0
  %15 = load i32* %14, align 4, !tbaa !9
  %16 = icmp eq i32 %15, 4
  %17 = bitcast %struct.__RV_stat_node* %7 to i8*
  tail call void @free(i8* %17) #9
  br i1 %16, label %18, label %__RV_pmd_dc_snda.exit.i

; <label>:18                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %19 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %20 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %21 = load i8** %20, align 8, !tbaa !13
  %22 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %23 = load i8** %22, align 8, !tbaa !14
  %24 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %19, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %21, i8* %23) #11
  %25 = load i64* @__RV_error_count, align 8, !tbaa !1
  %26 = add i64 %25, 1
  store i64 %26, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %18, %__RV_stat_node_dec.exit.i.i, %12, %9, %5
  %27 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %28 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %28, i8 0, i64 24, i32 8, i1 false) #9
  %29 = load i8* %27, align 1, !tbaa !10
  %30 = icmp eq i8 %29, 0
  br i1 %30, label %31, label %__RV_pmd_set_null.exit

; <label>:31                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %27, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:32                                      ; preds = %0
  %33 = mul i64 %size, %n
  %34 = getelementptr inbounds i8* %1, i64 %33
  %35 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %35, label %__RV_pmd_set_null.exit, label %36

; <label>:36                                      ; preds = %32
  %37 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %38 = load %struct.__RV_stat_node** %37, align 8, !tbaa !12
  %39 = icmp eq %struct.__RV_stat_node* %38, null
  br i1 %39, label %__RV_pmd_dc_snda.exit.i2, label %40

; <label>:40                                      ; preds = %36
  %41 = getelementptr inbounds %struct.__RV_stat_node* %38, i64 0, i32 1
  %42 = load i64* %41, align 8, !tbaa !7
  switch i64 %42, label %43 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:43                                      ; preds = %40
  %44 = add i64 %42, -1
  store i64 %44, i64* %41, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_stat_node* %38, i64 0, i32 0
  %46 = load i32* %45, align 4, !tbaa !9
  %47 = icmp eq i32 %46, 4
  %48 = bitcast %struct.__RV_stat_node* %38 to i8*
  tail call void @free(i8* %48) #9
  br i1 %47, label %49, label %__RV_pmd_dc_snda.exit.i2

; <label>:49                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %50 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %51 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %52 = load i8** %51, align 8, !tbaa !13
  %53 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %54 = load i8** %53, align 8, !tbaa !14
  %55 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %50, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %52, i8* %54) #11
  %56 = load i64* @__RV_error_count, align 8, !tbaa !1
  %57 = add i64 %56, 1
  store i64 %57, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %49, %__RV_stat_node_dec.exit.i.i1, %43, %40, %36
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %37, align 8, !tbaa !12
  %58 = tail call noalias i8* @malloc(i64 16) #9
  %59 = icmp eq i8* %58, null
  br i1 %59, label %__RV_stat_node_create.exit.i, label %60

; <label>:60                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %61 = bitcast i8* %58 to %struct.__RV_stat_node*
  %62 = bitcast i8* %58 to i32*
  store i32 4, i32* %62, align 4, !tbaa !9
  %63 = getelementptr inbounds i8* %58, i64 8
  %64 = bitcast i8* %63 to i64*
  store i64 1, i64* %64, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %60, %__RV_pmd_dc_snda.exit.i2
  %.0.i.i = phi %struct.__RV_stat_node* [ %61, %60 ], [ null, %__RV_pmd_dc_snda.exit.i2 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %37, align 8, !tbaa !12
  %65 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %1, i8** %65, align 8, !tbaa !13
  %66 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %34, i8** %66, align 8, !tbaa !14
  %67 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %68 = load i8* %67, align 1, !tbaa !10
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %70, label %__RV_pmd_set_null.exit

; <label>:70                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %67, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %70, %__RV_stat_node_create.exit.i, %32, %31, %__RV_pmd_dc_snda.exit.i, %3
  ret i8* %1
}

; Function Attrs: nounwind
declare noalias i8* @calloc(i64, i64) #1

; Function Attrs: nounwind uwtable
define void @_RV_free(%struct.__RV_pmd* %ptr_pmd, i8* %ptr, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name) #0 {
  %1 = icmp eq %struct.__RV_pmd* %ptr_pmd, null
  br i1 %1, label %__RV_pmd_get_stat.exit, label %2

; <label>:2                                       ; preds = %0
  %3 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %4 = load %struct.__RV_stat_node** %3, align 8, !tbaa !12
  %5 = icmp eq %struct.__RV_stat_node* %4, null
  br i1 %5, label %__RV_pmd_get_stat.exit, label %6

; <label>:6                                       ; preds = %2
  %7 = getelementptr inbounds %struct.__RV_stat_node* %4, i64 0, i32 0
  %8 = load i32* %7, align 4, !tbaa !9
  br label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %0, %2, %6
  %.0.i = phi i32 [ 0, %0 ], [ %8, %6 ], [ 0, %2 ]
  %9 = icmp eq i8* %ptr, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_pmd_get_stat.exit
  br i1 %1, label %__RV_pmd_set_stat.exit.thread, label %11

; <label>:11                                      ; preds = %10
  switch i32 %.0.i, label %22 [
    i32 0, label %switch.early.test.thread
    i32 6, label %33
    i32 4, label %33
  ]

switch.early.test.thread:                         ; preds = %11
  %12 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %13 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %12, i8* getelementptr inbounds ([23 x i8]* @.str24, i64 0, i64 0), i8* %file_name, i8* %func_name) #11
  %14 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %15 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %16 = load i8** %15, align 8, !tbaa !13
  %17 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %18 = load i8** %17, align 8, !tbaa !14
  %19 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %14, i8* getelementptr inbounds ([137 x i8]* @.str26, i64 0, i64 0), i8* %file_name, i32 %p_line, i32 %p_col, i8* %p_name, i8* %ptr, i8* %16, i8* %18) #11
  %20 = load i64* @__RV_error_count, align 8, !tbaa !1
  %21 = add i64 %20, 1
  store i64 %21, i64* @__RV_error_count, align 8, !tbaa !1
  br label %22

; <label>:22                                      ; preds = %11, %switch.early.test.thread
  %23 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %24 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %23, i8* getelementptr inbounds ([23 x i8]* @.str24, i64 0, i64 0), i8* %file_name, i8* %func_name) #11
  %25 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %26 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %27 = load i8** %26, align 8, !tbaa !13
  %28 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %29 = load i8** %28, align 8, !tbaa !14
  %30 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %25, i8* getelementptr inbounds ([140 x i8]* @.str27, i64 0, i64 0), i8* %file_name, i32 %p_line, i32 %p_col, i8* %p_name, i8* %ptr, i8* %27, i8* %29) #11
  %31 = load i64* @__RV_error_count, align 8, !tbaa !1
  %32 = add i64 %31, 1
  store i64 %32, i64* @__RV_error_count, align 8, !tbaa !1
  br label %33

; <label>:33                                      ; preds = %11, %11, %22
  %34 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %35 = load i8** %34, align 8, !tbaa !13
  %36 = icmp eq i8* %35, %ptr
  br i1 %36, label %47, label %37

; <label>:37                                      ; preds = %33
  %38 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %39 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %38, i8* getelementptr inbounds ([23 x i8]* @.str24, i64 0, i64 0), i8* %file_name, i8* %func_name) #11
  %40 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %41 = load i8** %34, align 8, !tbaa !13
  %42 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %43 = load i8** %42, align 8, !tbaa !14
  %44 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %40, i8* getelementptr inbounds ([132 x i8]* @.str28, i64 0, i64 0), i8* %file_name, i32 %p_line, i32 %p_col, i8* %p_name, i8* %ptr, i8* %41, i8* %43) #11
  %45 = load i64* @__RV_error_count, align 8, !tbaa !1
  %46 = add i64 %45, 1
  store i64 %46, i64* @__RV_error_count, align 8, !tbaa !1
  br label %47

; <label>:47                                      ; preds = %33, %37
  tail call void @free(i8* %ptr) #9
  br i1 %1, label %__RV_pmd_free_null_ptr.exit, label %48

; <label>:48                                      ; preds = %47
  %49 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %50 = load %struct.__RV_stat_node** %49, align 8, !tbaa !12
  %51 = icmp eq %struct.__RV_stat_node* %50, null
  br i1 %51, label %__RV_pmd_get_bound.exit, label %__RV_pmd_get_stat.exit7

__RV_pmd_get_stat.exit7:                          ; preds = %48
  %52 = getelementptr inbounds %struct.__RV_stat_node* %50, i64 0, i32 0
  %53 = load i32* %52, align 4, !tbaa !9
  %54 = icmp eq i32 %53, 4
  br i1 %54, label %55, label %__RV_pmd_set_stat.exit

; <label>:55                                      ; preds = %__RV_pmd_get_stat.exit7
  store i32 0, i32* %52, align 4, !tbaa !9
  br label %__RV_pmd_set_stat.exit

__RV_pmd_set_stat.exit.thread:                    ; preds = %10
  %56 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %57 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %56, i8* getelementptr inbounds ([23 x i8]* @.str24, i64 0, i64 0), i8* %file_name, i8* %func_name) #11
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([109 x i8]* @.str25, i64 0, i64 0), i8* %file_name, i32 %p_line, i32 %p_col, i8* %p_name, i8* %ptr) #11
  %60 = load i64* @__RV_error_count, align 8, !tbaa !1
  %61 = add i64 %60, 1
  store i64 %61, i64* @__RV_error_count, align 8, !tbaa !1
  tail call void @free(i8* %ptr) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_set_stat.exit:                           ; preds = %55, %__RV_pmd_get_stat.exit7
  br i1 %1, label %__RV_pmd_free_null_ptr.exit, label %__RV_pmd_get_bound.exit

__RV_pmd_get_bound.exit:                          ; preds = %__RV_pmd_set_stat.exit, %48
  %62 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %63 = load i8** %62, align 8, !tbaa !14
  %64 = icmp ugt i8* %63, %ptr
  br i1 %64, label %.lr.ph, label %._crit_edge.thread

.lr.ph:                                           ; preds = %__RV_pmd_get_bound.exit, %.lr.ph
  %p.013 = phi i8* [ %66, %.lr.ph ], [ %ptr, %__RV_pmd_get_bound.exit ]
  %65 = bitcast i8* %p.013 to i8**
  tail call void @__RV_pmd_tbl_remove(i8** %65)
  %66 = getelementptr inbounds i8* %p.013, i64 8
  %67 = icmp ult i8* %66, %63
  br i1 %67, label %.lr.ph, label %._crit_edge

._crit_edge:                                      ; preds = %.lr.ph
  br i1 %1, label %__RV_pmd_free_null_ptr.exit, label %._crit_edge.thread

._crit_edge.thread:                               ; preds = %__RV_pmd_get_bound.exit, %._crit_edge
  %68 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 3
  %69 = load i8* %68, align 1, !tbaa !10
  %70 = icmp eq i8 %69, 2
  br i1 %70, label %71, label %__RV_pmd_free_null_ptr.exit

; <label>:71                                      ; preds = %._crit_edge.thread
  %72 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %73 = load %struct.__RV_stat_node** %72, align 8, !tbaa !12
  %74 = icmp eq %struct.__RV_stat_node* %73, null
  br i1 %74, label %__RV_pmd_free.exit.i, label %75

; <label>:75                                      ; preds = %71
  %76 = getelementptr inbounds %struct.__RV_stat_node* %73, i64 0, i32 1
  %77 = load i64* %76, align 8, !tbaa !7
  switch i64 %77, label %78 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:78                                      ; preds = %75
  %79 = add i64 %77, -1
  store i64 %79, i64* %76, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %75
  %80 = getelementptr inbounds %struct.__RV_stat_node* %73, i64 0, i32 0
  %81 = load i32* %80, align 4, !tbaa !9
  %82 = icmp eq i32 %81, 4
  %83 = bitcast %struct.__RV_stat_node* %73 to i8*
  tail call void @free(i8* %83) #9
  br i1 %82, label %84, label %__RV_pmd_free.exit.i

; <label>:84                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %85 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %86 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %87 = load i8** %86, align 8, !tbaa !13
  %88 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %89 = load i8** %88, align 8, !tbaa !14
  %90 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %85, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %87, i8* %89) #11
  %91 = load i64* @__RV_error_count, align 8, !tbaa !1
  %92 = add i64 %91, 1
  store i64 %92, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %84, %__RV_stat_node_dec.exit.i.i.i, %78, %75, %71
  %93 = bitcast %struct.__RV_pmd* %ptr_pmd to i8*
  tail call void @free(i8* %93) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set_stat.exit, %47, %__RV_pmd_set_stat.exit.thread, %__RV_pmd_free.exit.i, %._crit_edge.thread, %._crit_edge, %__RV_pmd_get_stat.exit
  ret void
}

; Function Attrs: nounwind uwtable
define i8* @_RV_getenv(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %name_pmd, i8* %name, i8* %file_name, i8* %func_name, i32 %n_line, i32 %n_col, i8* %n_name) #0 {
  %1 = icmp eq i8* %name, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %name, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i9 = phi i8* [ %5, %.lr.ph.i ], [ %name, %.lr.ph.i.preheader ]
  %length.02.i8 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i8, 1
  %5 = getelementptr inbounds i8* %.01.i9, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp16 = add i32 %length.02.i8, 2
  %phitmp17 = sext i32 %phitmp16 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp17, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %name_pmd, i8* %name, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %n_line, i32 %n_col, i8* %n_name)
  %9 = tail call i8* @getenv(i8* %name) #9
  %10 = icmp eq i8* %9, null
  br i1 %10, label %11, label %40

; <label>:11                                      ; preds = %__RV_sstrlen.exit
  %12 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %12, label %__RV_pmd_set_null.exit, label %13

; <label>:13                                      ; preds = %11
  %14 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %15 = load %struct.__RV_stat_node** %14, align 8, !tbaa !12
  %16 = icmp eq %struct.__RV_stat_node* %15, null
  br i1 %16, label %__RV_pmd_dc_snda.exit.i, label %17

; <label>:17                                      ; preds = %13
  %18 = getelementptr inbounds %struct.__RV_stat_node* %15, i64 0, i32 1
  %19 = load i64* %18, align 8, !tbaa !7
  switch i64 %19, label %20 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:20                                      ; preds = %17
  %21 = add i64 %19, -1
  store i64 %21, i64* %18, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %17
  %22 = getelementptr inbounds %struct.__RV_stat_node* %15, i64 0, i32 0
  %23 = load i32* %22, align 4, !tbaa !9
  %24 = icmp eq i32 %23, 4
  %25 = bitcast %struct.__RV_stat_node* %15 to i8*
  tail call void @free(i8* %25) #9
  br i1 %24, label %26, label %__RV_pmd_dc_snda.exit.i

; <label>:26                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %27 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %28 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %29 = load i8** %28, align 8, !tbaa !13
  %30 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %31 = load i8** %30, align 8, !tbaa !14
  %32 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %27, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %29, i8* %31) #11
  %33 = load i64* @__RV_error_count, align 8, !tbaa !1
  %34 = add i64 %33, 1
  store i64 %34, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %26, %__RV_stat_node_dec.exit.i.i, %20, %17, %13
  %35 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %36 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %36, i8 0, i64 24, i32 8, i1 false) #9
  %37 = load i8* %35, align 1, !tbaa !10
  %38 = icmp eq i8 %37, 0
  br i1 %38, label %39, label %__RV_pmd_set_null.exit

; <label>:39                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %35, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:40                                      ; preds = %__RV_sstrlen.exit
  %41 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %42 = load i8* %9, align 1, !tbaa !29
  %43 = icmp eq i8 %42, 0
  br i1 %43, label %__RV_sstrlen.exit5, label %.lr.ph.i3

.lr.ph.i3:                                        ; preds = %40, %.lr.ph.i3
  %.01.i27 = phi i8* [ %45, %.lr.ph.i3 ], [ %9, %40 ]
  %length.02.i16 = phi i32 [ %44, %.lr.ph.i3 ], [ 0, %40 ]
  %44 = add nsw i32 %length.02.i16, 1
  %45 = getelementptr inbounds i8* %.01.i27, i64 1
  %46 = load i8* %45, align 1, !tbaa !29
  %47 = icmp eq i8 %46, 0
  br i1 %47, label %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge, label %.lr.ph.i3

.lr.ph.i3.__RV_sstrlen.exit5_crit_edge:           ; preds = %.lr.ph.i3
  %phitmp = sext i32 %44 to i64
  %phitmp12 = add i64 %phitmp, 1
  br label %__RV_sstrlen.exit5

__RV_sstrlen.exit5:                               ; preds = %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge, %40
  %length.02.i1.lcssa = phi i64 [ %phitmp12, %.lr.ph.i3.__RV_sstrlen.exit5_crit_edge ], [ 1, %40 ]
  %48 = getelementptr inbounds i8* %9, i64 %length.02.i1.lcssa
  %49 = tail call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %ret_pmd, %struct.__RV_stat_node* %41, i32 0, i8* %9, i8* %48)
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %39, %__RV_pmd_dc_snda.exit.i, %11, %__RV_sstrlen.exit5
  %50 = icmp eq %struct.__RV_pmd* %name_pmd, null
  br i1 %50, label %__RV_pmd_free_null_ptr.exit, label %51

; <label>:51                                      ; preds = %__RV_pmd_set_null.exit
  %52 = getelementptr inbounds %struct.__RV_pmd* %name_pmd, i64 0, i32 3
  %53 = load i8* %52, align 1, !tbaa !10
  %54 = icmp eq i8 %53, 2
  br i1 %54, label %55, label %__RV_pmd_free_null_ptr.exit

; <label>:55                                      ; preds = %51
  %56 = getelementptr inbounds %struct.__RV_pmd* %name_pmd, i64 0, i32 2
  %57 = load %struct.__RV_stat_node** %56, align 8, !tbaa !12
  %58 = icmp eq %struct.__RV_stat_node* %57, null
  br i1 %58, label %__RV_pmd_free.exit.i, label %59

; <label>:59                                      ; preds = %55
  %60 = getelementptr inbounds %struct.__RV_stat_node* %57, i64 0, i32 1
  %61 = load i64* %60, align 8, !tbaa !7
  switch i64 %61, label %62 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:62                                      ; preds = %59
  %63 = add i64 %61, -1
  store i64 %63, i64* %60, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %59
  %64 = getelementptr inbounds %struct.__RV_stat_node* %57, i64 0, i32 0
  %65 = load i32* %64, align 4, !tbaa !9
  %66 = icmp eq i32 %65, 4
  %67 = bitcast %struct.__RV_stat_node* %57 to i8*
  tail call void @free(i8* %67) #9
  br i1 %66, label %68, label %__RV_pmd_free.exit.i

; <label>:68                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %69 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %70 = getelementptr inbounds %struct.__RV_pmd* %name_pmd, i64 0, i32 0
  %71 = load i8** %70, align 8, !tbaa !13
  %72 = getelementptr inbounds %struct.__RV_pmd* %name_pmd, i64 0, i32 1
  %73 = load i8** %72, align 8, !tbaa !14
  %74 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %69, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %71, i8* %73) #11
  %75 = load i64* @__RV_error_count, align 8, !tbaa !1
  %76 = add i64 %75, 1
  store i64 %76, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %68, %__RV_stat_node_dec.exit.i.i.i, %62, %59, %55
  %77 = bitcast %struct.__RV_pmd* %name_pmd to i8*
  tail call void @free(i8* %77) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set_null.exit, %51, %__RV_pmd_free.exit.i
  ret i8* %9
}

; Function Attrs: nounwind readonly
declare i8* @getenv(i8* nocapture) #7

; Function Attrs: nounwind uwtable
define i8* @_RV_malloc(%struct.__RV_pmd* %ret_pmd, i64 %size) #0 {
  %1 = tail call noalias i8* @malloc(i64 %size) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %3, label %32

; <label>:3                                       ; preds = %0
  %4 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %4, label %__RV_pmd_set_null.exit, label %5

; <label>:5                                       ; preds = %3
  %6 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %7 = load %struct.__RV_stat_node** %6, align 8, !tbaa !12
  %8 = icmp eq %struct.__RV_stat_node* %7, null
  br i1 %8, label %__RV_pmd_dc_snda.exit.i, label %9

; <label>:9                                       ; preds = %5
  %10 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 1
  %11 = load i64* %10, align 8, !tbaa !7
  switch i64 %11, label %12 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:12                                      ; preds = %9
  %13 = add i64 %11, -1
  store i64 %13, i64* %10, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %9
  %14 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 0
  %15 = load i32* %14, align 4, !tbaa !9
  %16 = icmp eq i32 %15, 4
  %17 = bitcast %struct.__RV_stat_node* %7 to i8*
  tail call void @free(i8* %17) #9
  br i1 %16, label %18, label %__RV_pmd_dc_snda.exit.i

; <label>:18                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %19 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %20 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %21 = load i8** %20, align 8, !tbaa !13
  %22 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %23 = load i8** %22, align 8, !tbaa !14
  %24 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %19, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %21, i8* %23) #11
  %25 = load i64* @__RV_error_count, align 8, !tbaa !1
  %26 = add i64 %25, 1
  store i64 %26, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %18, %__RV_stat_node_dec.exit.i.i, %12, %9, %5
  %27 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %28 = bitcast %struct.__RV_pmd* %ret_pmd to i8*
  tail call void @llvm.memset.p0i8.i64(i8* %28, i8 0, i64 24, i32 8, i1 false) #9
  %29 = load i8* %27, align 1, !tbaa !10
  %30 = icmp eq i8 %29, 0
  br i1 %30, label %31, label %__RV_pmd_set_null.exit

; <label>:31                                      ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %27, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

; <label>:32                                      ; preds = %0
  %33 = getelementptr inbounds i8* %1, i64 %size
  %34 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %34, label %__RV_pmd_set_null.exit, label %35

; <label>:35                                      ; preds = %32
  %36 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %37 = load %struct.__RV_stat_node** %36, align 8, !tbaa !12
  %38 = icmp eq %struct.__RV_stat_node* %37, null
  br i1 %38, label %__RV_pmd_dc_snda.exit.i2, label %39

; <label>:39                                      ; preds = %35
  %40 = getelementptr inbounds %struct.__RV_stat_node* %37, i64 0, i32 1
  %41 = load i64* %40, align 8, !tbaa !7
  switch i64 %41, label %42 [
    i64 0, label %__RV_pmd_dc_snda.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i1
  ]

; <label>:42                                      ; preds = %39
  %43 = add i64 %41, -1
  store i64 %43, i64* %40, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i2

__RV_stat_node_dec.exit.i.i1:                     ; preds = %39
  %44 = getelementptr inbounds %struct.__RV_stat_node* %37, i64 0, i32 0
  %45 = load i32* %44, align 4, !tbaa !9
  %46 = icmp eq i32 %45, 4
  %47 = bitcast %struct.__RV_stat_node* %37 to i8*
  tail call void @free(i8* %47) #9
  br i1 %46, label %48, label %__RV_pmd_dc_snda.exit.i2

; <label>:48                                      ; preds = %__RV_stat_node_dec.exit.i.i1
  %49 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %50 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %51 = load i8** %50, align 8, !tbaa !13
  %52 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %53 = load i8** %52, align 8, !tbaa !14
  %54 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %49, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %51, i8* %53) #11
  %55 = load i64* @__RV_error_count, align 8, !tbaa !1
  %56 = add i64 %55, 1
  store i64 %56, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i2

__RV_pmd_dc_snda.exit.i2:                         ; preds = %48, %__RV_stat_node_dec.exit.i.i1, %42, %39, %35
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %36, align 8, !tbaa !12
  %57 = tail call noalias i8* @malloc(i64 16) #9
  %58 = icmp eq i8* %57, null
  br i1 %58, label %__RV_stat_node_create.exit.i, label %59

; <label>:59                                      ; preds = %__RV_pmd_dc_snda.exit.i2
  %60 = bitcast i8* %57 to %struct.__RV_stat_node*
  %61 = bitcast i8* %57 to i32*
  store i32 4, i32* %61, align 4, !tbaa !9
  %62 = getelementptr inbounds i8* %57, i64 8
  %63 = bitcast i8* %62 to i64*
  store i64 1, i64* %63, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %59, %__RV_pmd_dc_snda.exit.i2
  %.0.i.i = phi %struct.__RV_stat_node* [ %60, %59 ], [ null, %__RV_pmd_dc_snda.exit.i2 ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %36, align 8, !tbaa !12
  %64 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %1, i8** %64, align 8, !tbaa !13
  %65 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %33, i8** %65, align 8, !tbaa !14
  %66 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %67 = load i8* %66, align 1, !tbaa !10
  %68 = icmp eq i8 %67, 0
  br i1 %68, label %69, label %__RV_pmd_set_null.exit

; <label>:69                                      ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %66, align 1, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %69, %__RV_stat_node_create.exit.i, %32, %31, %__RV_pmd_dc_snda.exit.i, %3
  ret i8* %1
}

; Function Attrs: nounwind uwtable
define i32 @_RV_mblen(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %n, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @mblen(i8* %str, i64 %n) #9
  ret i32 %37
}

; Function Attrs: nounwind
declare i32 @mblen(i8*, i64) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_mbstowcs(%struct.__RV_pmd* %pwcs_pmd, %struct.__RV_pmd* %str_pmd, i32* %pwcs, i8* %str, i64 %n, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = bitcast i32* %pwcs to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pwcs_pmd, i8* %1, i64 4, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %3 = icmp eq i8* %str, null
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %4 = load i8* %str, align 1, !tbaa !29
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %7, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %6, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %6 = add nsw i32 %length.02.i4, 1
  %7 = getelementptr inbounds i8* %.01.i5, i64 1
  %8 = load i8* %7, align 1, !tbaa !29
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %11 = icmp eq %struct.__RV_pmd* %pwcs_pmd, null
  br i1 %11, label %__RV_pmd_free_null_ptr.exit3, label %12

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 3
  %14 = load i8* %13, align 1, !tbaa !10
  %15 = icmp eq i8 %14, 2
  br i1 %15, label %16, label %__RV_pmd_free_null_ptr.exit3

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 2
  %18 = load %struct.__RV_stat_node** %17, align 8, !tbaa !12
  %19 = icmp eq %struct.__RV_stat_node* %18, null
  br i1 %19, label %__RV_pmd_free.exit.i2, label %20

; <label>:20                                      ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 1
  %22 = load i64* %21, align 8, !tbaa !7
  switch i64 %22, label %23 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:23                                      ; preds = %20
  %24 = add i64 %22, -1
  store i64 %24, i64* %21, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %20
  %25 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 0
  %26 = load i32* %25, align 4, !tbaa !9
  %27 = icmp eq i32 %26, 4
  %28 = bitcast %struct.__RV_stat_node* %18 to i8*
  tail call void @free(i8* %28) #9
  br i1 %27, label %29, label %__RV_pmd_free.exit.i2

; <label>:29                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %30 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %31 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 0
  %32 = load i8** %31, align 8, !tbaa !13
  %33 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 1
  %34 = load i8** %33, align 8, !tbaa !14
  %35 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %30, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %32, i8* %34) #11
  %36 = load i64* @__RV_error_count, align 8, !tbaa !1
  %37 = add i64 %36, 1
  store i64 %37, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %29, %__RV_stat_node_dec.exit.i.i.i1, %23, %20, %16
  %38 = bitcast %struct.__RV_pmd* %pwcs_pmd to i8*
  tail call void @free(i8* %38) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_sstrlen.exit, %12, %__RV_pmd_free.exit.i2
  %39 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %39, label %__RV_pmd_free_null_ptr.exit, label %40

; <label>:40                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %41 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %42 = load i8* %41, align 1, !tbaa !10
  %43 = icmp eq i8 %42, 2
  br i1 %43, label %44, label %__RV_pmd_free_null_ptr.exit

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !12
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_pmd_free.exit.i, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_pmd_free.exit.i

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !13
  %61 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %62 = load i8** %61, align 8, !tbaa !14
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %57, %__RV_stat_node_dec.exit.i.i.i, %51, %48, %44
  %66 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %66) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %40, %__RV_pmd_free.exit.i
  %67 = tail call i64 @mbstowcs(i32* %pwcs, i8* %str, i64 %n) #9
  ret i64 %67
}

; Function Attrs: nounwind
declare i64 @mbstowcs(i32*, i8*, i64) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_mbtowc(%struct.__RV_pmd* %pwc_pmd, %struct.__RV_pmd* %str_pmd, i32* %pwc, i8* %str, i64 %n, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = bitcast i32* %pwc to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pwc_pmd, i8* %1, i64 4, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %3 = icmp eq i8* %str, null
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %4 = load i8* %str, align 1, !tbaa !29
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %7, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %6, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %6 = add nsw i32 %length.02.i4, 1
  %7 = getelementptr inbounds i8* %.01.i5, i64 1
  %8 = load i8* %7, align 1, !tbaa !29
  %9 = icmp eq i8 %8, 0
  br i1 %9, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %11 = icmp eq %struct.__RV_pmd* %pwc_pmd, null
  br i1 %11, label %__RV_pmd_free_null_ptr.exit3, label %12

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = getelementptr inbounds %struct.__RV_pmd* %pwc_pmd, i64 0, i32 3
  %14 = load i8* %13, align 1, !tbaa !10
  %15 = icmp eq i8 %14, 2
  br i1 %15, label %16, label %__RV_pmd_free_null_ptr.exit3

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_pmd* %pwc_pmd, i64 0, i32 2
  %18 = load %struct.__RV_stat_node** %17, align 8, !tbaa !12
  %19 = icmp eq %struct.__RV_stat_node* %18, null
  br i1 %19, label %__RV_pmd_free.exit.i2, label %20

; <label>:20                                      ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 1
  %22 = load i64* %21, align 8, !tbaa !7
  switch i64 %22, label %23 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:23                                      ; preds = %20
  %24 = add i64 %22, -1
  store i64 %24, i64* %21, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %20
  %25 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 0
  %26 = load i32* %25, align 4, !tbaa !9
  %27 = icmp eq i32 %26, 4
  %28 = bitcast %struct.__RV_stat_node* %18 to i8*
  tail call void @free(i8* %28) #9
  br i1 %27, label %29, label %__RV_pmd_free.exit.i2

; <label>:29                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %30 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %31 = getelementptr inbounds %struct.__RV_pmd* %pwc_pmd, i64 0, i32 0
  %32 = load i8** %31, align 8, !tbaa !13
  %33 = getelementptr inbounds %struct.__RV_pmd* %pwc_pmd, i64 0, i32 1
  %34 = load i8** %33, align 8, !tbaa !14
  %35 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %30, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %32, i8* %34) #11
  %36 = load i64* @__RV_error_count, align 8, !tbaa !1
  %37 = add i64 %36, 1
  store i64 %37, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %29, %__RV_stat_node_dec.exit.i.i.i1, %23, %20, %16
  %38 = bitcast %struct.__RV_pmd* %pwc_pmd to i8*
  tail call void @free(i8* %38) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_sstrlen.exit, %12, %__RV_pmd_free.exit.i2
  %39 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %39, label %__RV_pmd_free_null_ptr.exit, label %40

; <label>:40                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %41 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %42 = load i8* %41, align 1, !tbaa !10
  %43 = icmp eq i8 %42, 2
  br i1 %43, label %44, label %__RV_pmd_free_null_ptr.exit

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !12
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_pmd_free.exit.i, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_pmd_free.exit.i

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !13
  %61 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %62 = load i8** %61, align 8, !tbaa !14
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %57, %__RV_stat_node_dec.exit.i.i.i, %51, %48, %44
  %66 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %66) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %40, %__RV_pmd_free.exit.i
  %67 = tail call i32 @mbtowc(i32* %pwc, i8* %str, i64 %n) #9
  ret i32 %67
}

; Function Attrs: nounwind
declare i32 @mbtowc(i32*, i8*, i64) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_putenv(%struct.__RV_pmd* %str_pmd, i8* %__string, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %__string, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %__string, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %__string, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %__string, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @putenv(i8* %__string) #9
  ret i32 %37
}

; Function Attrs: nounwind
declare i32 @putenv(i8*) #1

; Function Attrs: nounwind uwtable
define void @_RV_qsort(%struct.__RV_pmd* %base_pmd, %struct.__RV_pmd* %compar_pmd, i8* %base, i64 %num, i64 %size, i32 (i8*, i8*)* %compar, i8* %file_name, i8* %func_name, i32 %b_line, i32 %b_col, i8* %b_name, i32 %c_line, i32 %c_col, i8* %c_name) #0 {
  %1 = mul i64 %size, %num
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %base_pmd, i8* %base, i64 %1, i8* %file_name, i8* %func_name, i32 %b_line, i32 %b_col, i8* %b_name)
  %3 = bitcast i32 (i8*, i8*)* %compar to i8*
  %4 = tail call i8* @__RV_check_dpfv(%struct.__RV_pmd* %compar_pmd, i8* %3, i8* %file_name, i8* %func_name, i32 %c_line, i32 %c_col, i8* %c_name)
  %5 = bitcast i32 (i8*, i8*)* %compar to void ()*
  %6 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* %5, i8 zeroext 2)
  %7 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_update_pmd(void ()* %5, i8 zeroext 0, %struct.__RV_pmd* %base_pmd)
  %8 = tail call %struct.__RV_fmd* @__RV_fmd_tbl_update_pmd(void ()* %5, i8 zeroext 1, %struct.__RV_pmd* %base_pmd)
  tail call void @qsort(i8* %base, i64 %num, i64 %size, i32 (i8*, i8*)* %compar) #9
  tail call void @__RV_fmd_tbl_remove(void ()* %5)
  %9 = icmp eq %struct.__RV_pmd* %base_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %0
  %11 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %base_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %base_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %0, %10, %__RV_pmd_free.exit.i
  %37 = icmp eq %struct.__RV_pmd* %compar_pmd, null
  br i1 %37, label %__RV_pmd_free_null_ptr.exit3, label %38

; <label>:38                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %39 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 3
  %40 = load i8* %39, align 1, !tbaa !10
  %41 = icmp eq i8 %40, 2
  br i1 %41, label %42, label %__RV_pmd_free_null_ptr.exit3

; <label>:42                                      ; preds = %38
  %43 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 2
  %44 = load %struct.__RV_stat_node** %43, align 8, !tbaa !12
  %45 = icmp eq %struct.__RV_stat_node* %44, null
  br i1 %45, label %__RV_pmd_free.exit.i2, label %46

; <label>:46                                      ; preds = %42
  %47 = getelementptr inbounds %struct.__RV_stat_node* %44, i64 0, i32 1
  %48 = load i64* %47, align 8, !tbaa !7
  switch i64 %48, label %49 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:49                                      ; preds = %46
  %50 = add i64 %48, -1
  store i64 %50, i64* %47, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %46
  %51 = getelementptr inbounds %struct.__RV_stat_node* %44, i64 0, i32 0
  %52 = load i32* %51, align 4, !tbaa !9
  %53 = icmp eq i32 %52, 4
  %54 = bitcast %struct.__RV_stat_node* %44 to i8*
  tail call void @free(i8* %54) #9
  br i1 %53, label %55, label %__RV_pmd_free.exit.i2

; <label>:55                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %56 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %57 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 0
  %58 = load i8** %57, align 8, !tbaa !13
  %59 = getelementptr inbounds %struct.__RV_pmd* %compar_pmd, i64 0, i32 1
  %60 = load i8** %59, align 8, !tbaa !14
  %61 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %56, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %58, i8* %60) #11
  %62 = load i64* @__RV_error_count, align 8, !tbaa !1
  %63 = add i64 %62, 1
  store i64 %63, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %55, %__RV_stat_node_dec.exit.i.i.i1, %49, %46, %42
  %64 = bitcast %struct.__RV_pmd* %compar_pmd to i8*
  tail call void @free(i8* %64) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %38, %__RV_pmd_free.exit.i2
  ret void
}

declare void @qsort(i8*, i64, i64, i32 (i8*, i8*)* nocapture) #8

; Function Attrs: nounwind uwtable
define i8* @_RV_realloc(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %ptr_pmd, i8* %ptr, i64 %newsize, i8* nocapture readnone %file_name, i8* nocapture readnone %func_name, i32 %p_line, i32 %p_col, i8* nocapture readnone %p_name) #0 {
  %1 = tail call i8* @realloc(i8* %ptr, i64 %newsize) #9
  %2 = icmp eq i8* %1, %ptr
  %3 = icmp eq %struct.__RV_pmd* %ptr_pmd, null
  br i1 %2, label %4, label %16

; <label>:4                                       ; preds = %0
  br i1 %3, label %__RV_pmd_set_bound.exit, label %5

; <label>:5                                       ; preds = %4
  %6 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %7 = load %struct.__RV_stat_node** %6, align 8, !tbaa !12
  %8 = icmp eq %struct.__RV_stat_node* %7, null
  br i1 %8, label %11, label %9

; <label>:9                                       ; preds = %5
  %10 = getelementptr inbounds %struct.__RV_stat_node* %7, i64 0, i32 0
  store i32 4, i32* %10, align 4, !tbaa !9
  br label %11

; <label>:11                                      ; preds = %5, %9
  %12 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  store i8* %ptr, i8** %12, align 8, !tbaa !13
  %13 = getelementptr inbounds i8* %ptr, i64 %newsize
  %14 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  store i8* %13, i8** %14, align 8, !tbaa !14
  br label %__RV_pmd_set_bound.exit

__RV_pmd_set_bound.exit:                          ; preds = %4, %11
  %15 = tail call %struct.__RV_pmd* @__RV_pmd_cp_pmd(%struct.__RV_pmd* %ret_pmd, %struct.__RV_pmd* %ptr_pmd)
  br label %__RV_pmd_set.exit

; <label>:16                                      ; preds = %0
  br i1 %3, label %._crit_edge, label %17

; <label>:17                                      ; preds = %16
  %18 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %19 = load %struct.__RV_stat_node** %18, align 8, !tbaa !12
  %20 = icmp eq %struct.__RV_stat_node* %19, null
  br i1 %20, label %__RV_pmd_get_bound.exit, label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %17
  %21 = getelementptr inbounds %struct.__RV_stat_node* %19, i64 0, i32 0
  %22 = load i32* %21, align 4, !tbaa !9
  %23 = icmp eq i32 %22, 4
  br i1 %23, label %24, label %__RV_pmd_get_bound.exit

; <label>:24                                      ; preds = %__RV_pmd_get_stat.exit
  store i32 0, i32* %21, align 4, !tbaa !9
  br label %__RV_pmd_get_bound.exit

__RV_pmd_get_bound.exit:                          ; preds = %17, %24, %__RV_pmd_get_stat.exit
  %25 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %26 = load i8** %25, align 8, !tbaa !14
  %27 = icmp ugt i8* %26, %ptr
  br i1 %27, label %.lr.ph, label %._crit_edge

.lr.ph:                                           ; preds = %__RV_pmd_get_bound.exit
  %28 = ptrtoint i8* %ptr to i64
  br label %29

; <label>:29                                      ; preds = %.lr.ph, %__RV_pmd_tbl_lookup.exit.thread
  %p.07 = phi i8* [ %ptr, %.lr.ph ], [ %63, %__RV_pmd_tbl_lookup.exit.thread ]
  %30 = bitcast i8* %p.07 to i8**
  %31 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %32 = icmp eq %struct.__RV_pmd** %31, null
  br i1 %32, label %33, label %__RV_trie_get_trie_pmd.exit.i

; <label>:33                                      ; preds = %29
  %34 = tail call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %35 = icmp eq i8* %34, inttoptr (i64 -1 to i8*)
  br i1 %35, label %36, label %__RV_trie_create.exit.i.i.i

; <label>:36                                      ; preds = %33
  tail call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %33
  %37 = bitcast i8* %34 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %37, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %29
  %38 = phi %struct.__RV_pmd** [ %31, %29 ], [ %37, %__RV_trie_create.exit.i.i.i ]
  %39 = ptrtoint i8* %p.07 to i64
  %40 = lshr i64 %39, 25
  %41 = and i64 %40, 8388607
  %42 = lshr i64 %39, 3
  %43 = and i64 %42, 4194303
  %44 = getelementptr inbounds %struct.__RV_pmd** %38, i64 %41
  %45 = load %struct.__RV_pmd** %44, align 8, !tbaa !5
  %46 = icmp eq %struct.__RV_pmd* %45, null
  br i1 %46, label %__RV_pmd_tbl_lookup.exit.thread, label %47

; <label>:47                                      ; preds = %__RV_trie_get_trie_pmd.exit.i
  %48 = getelementptr inbounds %struct.__RV_pmd* %45, i64 %43, i32 3
  %49 = load i8* %48, align 1, !tbaa !10
  %50 = icmp eq i8 %49, 0
  br i1 %50, label %__RV_pmd_tbl_lookup.exit.thread, label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %47
  %51 = getelementptr inbounds %struct.__RV_pmd* %45, i64 %43
  %52 = icmp eq %struct.__RV_pmd* %51, null
  br i1 %52, label %__RV_pmd_tbl_lookup.exit.thread, label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %__RV_pmd_tbl_lookup.exit
  %53 = sub i64 %39, %28
  %54 = getelementptr inbounds i8* %1, i64 %53
  %55 = bitcast i8* %54 to i8**
  %56 = getelementptr inbounds %struct.__RV_pmd* %45, i64 %43, i32 2
  %57 = load %struct.__RV_stat_node** %56, align 8, !tbaa !12
  %58 = getelementptr inbounds %struct.__RV_pmd* %51, i64 0, i32 0
  %59 = load i8** %58, align 8, !tbaa !13
  %60 = getelementptr inbounds %struct.__RV_pmd* %45, i64 %43, i32 1
  %61 = load i8** %60, align 8, !tbaa !14
  %62 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %55, %struct.__RV_stat_node* %57, i8* %59, i8* %61) #9
  tail call void @__RV_pmd_tbl_remove(i8** %30)
  br label %__RV_pmd_tbl_lookup.exit.thread

__RV_pmd_tbl_lookup.exit.thread:                  ; preds = %47, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_lookup.exit, %__RV_pmd_tbl_update_pmd.exit
  %63 = getelementptr inbounds i8* %p.07, i64 8
  %64 = icmp ult i8* %63, %26
  br i1 %64, label %29, label %._crit_edge

._crit_edge:                                      ; preds = %__RV_pmd_tbl_lookup.exit.thread, %16, %__RV_pmd_get_bound.exit
  %65 = getelementptr inbounds i8* %1, i64 %newsize
  %66 = icmp eq %struct.__RV_pmd* %ret_pmd, null
  br i1 %66, label %__RV_pmd_set.exit, label %67

; <label>:67                                      ; preds = %._crit_edge
  %68 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 2
  %69 = load %struct.__RV_stat_node** %68, align 8, !tbaa !12
  %70 = icmp eq %struct.__RV_stat_node* %69, null
  br i1 %70, label %__RV_pmd_dc_snda.exit.i, label %71

; <label>:71                                      ; preds = %67
  %72 = getelementptr inbounds %struct.__RV_stat_node* %69, i64 0, i32 1
  %73 = load i64* %72, align 8, !tbaa !7
  switch i64 %73, label %74 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:74                                      ; preds = %71
  %75 = add i64 %73, -1
  store i64 %75, i64* %72, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %71
  %76 = getelementptr inbounds %struct.__RV_stat_node* %69, i64 0, i32 0
  %77 = load i32* %76, align 4, !tbaa !9
  %78 = icmp eq i32 %77, 4
  %79 = bitcast %struct.__RV_stat_node* %69 to i8*
  tail call void @free(i8* %79) #9
  br i1 %78, label %80, label %__RV_pmd_dc_snda.exit.i

; <label>:80                                      ; preds = %__RV_stat_node_dec.exit.i.i
  %81 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %82 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  %83 = load i8** %82, align 8, !tbaa !13
  %84 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  %85 = load i8** %84, align 8, !tbaa !14
  %86 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %81, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %83, i8* %85) #11
  %87 = load i64* @__RV_error_count, align 8, !tbaa !1
  %88 = add i64 %87, 1
  store i64 %88, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %80, %__RV_stat_node_dec.exit.i.i, %74, %71, %67
  store %struct.__RV_stat_node* null, %struct.__RV_stat_node** %68, align 8, !tbaa !12
  %89 = tail call noalias i8* @malloc(i64 16) #9
  %90 = icmp eq i8* %89, null
  br i1 %90, label %__RV_stat_node_create.exit.i, label %91

; <label>:91                                      ; preds = %__RV_pmd_dc_snda.exit.i
  %92 = bitcast i8* %89 to %struct.__RV_stat_node*
  %93 = bitcast i8* %89 to i32*
  store i32 4, i32* %93, align 4, !tbaa !9
  %94 = getelementptr inbounds i8* %89, i64 8
  %95 = bitcast i8* %94 to i64*
  store i64 1, i64* %95, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %91, %__RV_pmd_dc_snda.exit.i
  %.0.i.i = phi %struct.__RV_stat_node* [ %92, %91 ], [ null, %__RV_pmd_dc_snda.exit.i ]
  store %struct.__RV_stat_node* %.0.i.i, %struct.__RV_stat_node** %68, align 8, !tbaa !12
  %96 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 0
  store i8* %1, i8** %96, align 8, !tbaa !13
  %97 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 1
  store i8* %65, i8** %97, align 8, !tbaa !14
  %98 = getelementptr inbounds %struct.__RV_pmd* %ret_pmd, i64 0, i32 3
  %99 = load i8* %98, align 1, !tbaa !10
  %100 = icmp eq i8 %99, 0
  br i1 %100, label %101, label %__RV_pmd_set.exit

; <label>:101                                     ; preds = %__RV_stat_node_create.exit.i
  store i8 1, i8* %98, align 1, !tbaa !10
  br label %__RV_pmd_set.exit

__RV_pmd_set.exit:                                ; preds = %101, %__RV_stat_node_create.exit.i, %._crit_edge, %__RV_pmd_set_bound.exit
  br i1 %3, label %__RV_pmd_free_null_ptr.exit, label %102

; <label>:102                                     ; preds = %__RV_pmd_set.exit
  %103 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 3
  %104 = load i8* %103, align 1, !tbaa !10
  %105 = icmp eq i8 %104, 2
  br i1 %105, label %106, label %__RV_pmd_free_null_ptr.exit

; <label>:106                                     ; preds = %102
  %107 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 2
  %108 = load %struct.__RV_stat_node** %107, align 8, !tbaa !12
  %109 = icmp eq %struct.__RV_stat_node* %108, null
  br i1 %109, label %__RV_pmd_free.exit.i, label %110

; <label>:110                                     ; preds = %106
  %111 = getelementptr inbounds %struct.__RV_stat_node* %108, i64 0, i32 1
  %112 = load i64* %111, align 8, !tbaa !7
  switch i64 %112, label %113 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:113                                     ; preds = %110
  %114 = add i64 %112, -1
  store i64 %114, i64* %111, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %110
  %115 = getelementptr inbounds %struct.__RV_stat_node* %108, i64 0, i32 0
  %116 = load i32* %115, align 4, !tbaa !9
  %117 = icmp eq i32 %116, 4
  %118 = bitcast %struct.__RV_stat_node* %108 to i8*
  tail call void @free(i8* %118) #9
  br i1 %117, label %119, label %__RV_pmd_free.exit.i

; <label>:119                                     ; preds = %__RV_stat_node_dec.exit.i.i.i
  %120 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %121 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 0
  %122 = load i8** %121, align 8, !tbaa !13
  %123 = getelementptr inbounds %struct.__RV_pmd* %ptr_pmd, i64 0, i32 1
  %124 = load i8** %123, align 8, !tbaa !14
  %125 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %120, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %122, i8* %124) #11
  %126 = load i64* @__RV_error_count, align 8, !tbaa !1
  %127 = add i64 %126, 1
  store i64 %127, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %119, %__RV_stat_node_dec.exit.i.i.i, %113, %110, %106
  %128 = bitcast %struct.__RV_pmd* %ptr_pmd to i8*
  tail call void @free(i8* %128) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_set.exit, %102, %__RV_pmd_free.exit.i
  ret i8* %1
}

; Function Attrs: nounwind
declare noalias i8* @realloc(i8* nocapture, i64) #1

; Function Attrs: nounwind uwtable
define double @_RV_strtod(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %endptr_pmd, i8* %str, i8** %endptr, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %e_line, i32 %e_col, i8* %e_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i6 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i5 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i5, 1
  %5 = getelementptr inbounds i8* %.01.i6, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i5, 2
  %phitmp8 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp8, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq i8** %endptr, null
  br i1 %9, label %__RV_pmd_tbl_update_pmd.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = bitcast i8** %endptr to i8*
  %12 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %endptr_pmd, i8* %11, i64 8, i8* %file_name, i8* %func_name, i32 %e_line, i32 %e_col, i8* %e_name)
  %13 = tail call double @strtod(i8* %str, i8** %endptr) #9
  %14 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %14, label %__RV_pmd_tbl_update_pmd.exit.thread, label %__RV_pmd_tbl_update_pmd.exit.thread4

__RV_pmd_tbl_update_pmd.exit.thread:              ; preds = %10
  %15 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* null, i8* null, i8* null) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_tbl_update_pmd.exit.thread4:             ; preds = %10
  %16 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !12
  %18 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %19 = load i8** %18, align 8, !tbaa !13
  %20 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %21 = load i8** %20, align 8, !tbaa !14
  %22 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* %17, i8* %19, i8* %21) #9
  br label %25

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %__RV_sstrlen.exit
  %23 = tail call double @strtod(i8* nocapture %str, i8** null) #9
  %24 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %24, label %__RV_pmd_free_null_ptr.exit3, label %25

; <label>:25                                      ; preds = %__RV_pmd_tbl_update_pmd.exit.thread4, %__RV_pmd_tbl_update_pmd.exit
  %26 = phi double [ %13, %__RV_pmd_tbl_update_pmd.exit.thread4 ], [ %23, %__RV_pmd_tbl_update_pmd.exit ]
  %27 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %28 = load i8* %27, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 2
  br i1 %29, label %30, label %__RV_pmd_free_null_ptr.exit3

; <label>:30                                      ; preds = %25
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %32 = load %struct.__RV_stat_node** %31, align 8, !tbaa !12
  %33 = icmp eq %struct.__RV_stat_node* %32, null
  br i1 %33, label %__RV_pmd_free.exit.i2, label %34

; <label>:34                                      ; preds = %30
  %35 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 1
  %36 = load i64* %35, align 8, !tbaa !7
  switch i64 %36, label %37 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:37                                      ; preds = %34
  %38 = add i64 %36, -1
  store i64 %38, i64* %35, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 0
  %40 = load i32* %39, align 4, !tbaa !9
  %41 = icmp eq i32 %40, 4
  %42 = bitcast %struct.__RV_stat_node* %32 to i8*
  tail call void @free(i8* %42) #9
  br i1 %41, label %43, label %__RV_pmd_free.exit.i2

; <label>:43                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %44 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !13
  %47 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %48 = load i8** %47, align 8, !tbaa !14
  %49 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %44, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %46, i8* %48) #11
  %50 = load i64* @__RV_error_count, align 8, !tbaa !1
  %51 = add i64 %50, 1
  store i64 %51, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %43, %__RV_stat_node_dec.exit.i.i.i1, %37, %34, %30
  %52 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %52) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_tbl_update_pmd.exit.thread, %__RV_pmd_tbl_update_pmd.exit, %25, %__RV_pmd_free.exit.i2
  %53 = phi double [ %13, %__RV_pmd_tbl_update_pmd.exit.thread ], [ %23, %__RV_pmd_tbl_update_pmd.exit ], [ %26, %25 ], [ %26, %__RV_pmd_free.exit.i2 ]
  %54 = icmp eq %struct.__RV_pmd* %endptr_pmd, null
  br i1 %54, label %__RV_pmd_free_null_ptr.exit, label %55

; <label>:55                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %56 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 3
  %57 = load i8* %56, align 1, !tbaa !10
  %58 = icmp eq i8 %57, 2
  br i1 %58, label %59, label %__RV_pmd_free_null_ptr.exit

; <label>:59                                      ; preds = %55
  %60 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 2
  %61 = load %struct.__RV_stat_node** %60, align 8, !tbaa !12
  %62 = icmp eq %struct.__RV_stat_node* %61, null
  br i1 %62, label %__RV_pmd_free.exit.i, label %63

; <label>:63                                      ; preds = %59
  %64 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 1
  %65 = load i64* %64, align 8, !tbaa !7
  switch i64 %65, label %66 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:66                                      ; preds = %63
  %67 = add i64 %65, -1
  store i64 %67, i64* %64, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %63
  %68 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 0
  %69 = load i32* %68, align 4, !tbaa !9
  %70 = icmp eq i32 %69, 4
  %71 = bitcast %struct.__RV_stat_node* %61 to i8*
  tail call void @free(i8* %71) #9
  br i1 %70, label %72, label %__RV_pmd_free.exit.i

; <label>:72                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %73 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %74 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 0
  %75 = load i8** %74, align 8, !tbaa !13
  %76 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 1
  %77 = load i8** %76, align 8, !tbaa !14
  %78 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %73, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %75, i8* %77) #11
  %79 = load i64* @__RV_error_count, align 8, !tbaa !1
  %80 = add i64 %79, 1
  store i64 %80, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %72, %__RV_stat_node_dec.exit.i.i.i, %66, %63, %59
  %81 = bitcast %struct.__RV_pmd* %endptr_pmd to i8*
  tail call void @free(i8* %81) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %55, %__RV_pmd_free.exit.i
  ret double %53
}

; Function Attrs: nounwind
declare double @strtod(i8* readonly, i8** nocapture) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_strtol(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %endptr_pmd, i8* %str, i8** %endptr, i32 %base, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %e_line, i32 %e_col, i8* %e_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i6 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i5 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i5, 1
  %5 = getelementptr inbounds i8* %.01.i6, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i5, 2
  %phitmp8 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp8, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq i8** %endptr, null
  br i1 %9, label %__RV_pmd_tbl_update_pmd.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = bitcast i8** %endptr to i8*
  %12 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %endptr_pmd, i8* %11, i64 8, i8* %file_name, i8* %func_name, i32 %e_line, i32 %e_col, i8* %e_name)
  %13 = tail call i64 @strtol(i8* %str, i8** %endptr, i32 %base) #9
  %14 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %14, label %__RV_pmd_tbl_update_pmd.exit.thread, label %__RV_pmd_tbl_update_pmd.exit.thread4

__RV_pmd_tbl_update_pmd.exit.thread:              ; preds = %10
  %15 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* null, i8* null, i8* null) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_tbl_update_pmd.exit.thread4:             ; preds = %10
  %16 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !12
  %18 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %19 = load i8** %18, align 8, !tbaa !13
  %20 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %21 = load i8** %20, align 8, !tbaa !14
  %22 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* %17, i8* %19, i8* %21) #9
  br label %25

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %__RV_sstrlen.exit
  %23 = tail call i64 @strtol(i8* nocapture %str, i8** null, i32 %base) #9
  %24 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %24, label %__RV_pmd_free_null_ptr.exit3, label %25

; <label>:25                                      ; preds = %__RV_pmd_tbl_update_pmd.exit.thread4, %__RV_pmd_tbl_update_pmd.exit
  %26 = phi i64 [ %13, %__RV_pmd_tbl_update_pmd.exit.thread4 ], [ %23, %__RV_pmd_tbl_update_pmd.exit ]
  %27 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %28 = load i8* %27, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 2
  br i1 %29, label %30, label %__RV_pmd_free_null_ptr.exit3

; <label>:30                                      ; preds = %25
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %32 = load %struct.__RV_stat_node** %31, align 8, !tbaa !12
  %33 = icmp eq %struct.__RV_stat_node* %32, null
  br i1 %33, label %__RV_pmd_free.exit.i2, label %34

; <label>:34                                      ; preds = %30
  %35 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 1
  %36 = load i64* %35, align 8, !tbaa !7
  switch i64 %36, label %37 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:37                                      ; preds = %34
  %38 = add i64 %36, -1
  store i64 %38, i64* %35, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 0
  %40 = load i32* %39, align 4, !tbaa !9
  %41 = icmp eq i32 %40, 4
  %42 = bitcast %struct.__RV_stat_node* %32 to i8*
  tail call void @free(i8* %42) #9
  br i1 %41, label %43, label %__RV_pmd_free.exit.i2

; <label>:43                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %44 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !13
  %47 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %48 = load i8** %47, align 8, !tbaa !14
  %49 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %44, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %46, i8* %48) #11
  %50 = load i64* @__RV_error_count, align 8, !tbaa !1
  %51 = add i64 %50, 1
  store i64 %51, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %43, %__RV_stat_node_dec.exit.i.i.i1, %37, %34, %30
  %52 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %52) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_tbl_update_pmd.exit.thread, %__RV_pmd_tbl_update_pmd.exit, %25, %__RV_pmd_free.exit.i2
  %53 = phi i64 [ %13, %__RV_pmd_tbl_update_pmd.exit.thread ], [ %23, %__RV_pmd_tbl_update_pmd.exit ], [ %26, %25 ], [ %26, %__RV_pmd_free.exit.i2 ]
  %54 = icmp eq %struct.__RV_pmd* %endptr_pmd, null
  br i1 %54, label %__RV_pmd_free_null_ptr.exit, label %55

; <label>:55                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %56 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 3
  %57 = load i8* %56, align 1, !tbaa !10
  %58 = icmp eq i8 %57, 2
  br i1 %58, label %59, label %__RV_pmd_free_null_ptr.exit

; <label>:59                                      ; preds = %55
  %60 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 2
  %61 = load %struct.__RV_stat_node** %60, align 8, !tbaa !12
  %62 = icmp eq %struct.__RV_stat_node* %61, null
  br i1 %62, label %__RV_pmd_free.exit.i, label %63

; <label>:63                                      ; preds = %59
  %64 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 1
  %65 = load i64* %64, align 8, !tbaa !7
  switch i64 %65, label %66 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:66                                      ; preds = %63
  %67 = add i64 %65, -1
  store i64 %67, i64* %64, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %63
  %68 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 0
  %69 = load i32* %68, align 4, !tbaa !9
  %70 = icmp eq i32 %69, 4
  %71 = bitcast %struct.__RV_stat_node* %61 to i8*
  tail call void @free(i8* %71) #9
  br i1 %70, label %72, label %__RV_pmd_free.exit.i

; <label>:72                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %73 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %74 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 0
  %75 = load i8** %74, align 8, !tbaa !13
  %76 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 1
  %77 = load i8** %76, align 8, !tbaa !14
  %78 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %73, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %75, i8* %77) #11
  %79 = load i64* @__RV_error_count, align 8, !tbaa !1
  %80 = add i64 %79, 1
  store i64 %80, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %72, %__RV_stat_node_dec.exit.i.i.i, %66, %63, %59
  %81 = bitcast %struct.__RV_pmd* %endptr_pmd to i8*
  tail call void @free(i8* %81) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %55, %__RV_pmd_free.exit.i
  ret i64 %53
}

; Function Attrs: nounwind
declare i64 @strtol(i8* readonly, i8** nocapture, i32) #1

; Function Attrs: nounwind uwtable
define i64 @_RV_strtoul(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %endptr_pmd, i8* %str, i8** %endptr, i32 %base, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %e_line, i32 %e_col, i8* %e_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i6 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i5 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i5, 1
  %5 = getelementptr inbounds i8* %.01.i6, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i5, 2
  %phitmp8 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp8, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq i8** %endptr, null
  br i1 %9, label %__RV_pmd_tbl_update_pmd.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = bitcast i8** %endptr to i8*
  %12 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %endptr_pmd, i8* %11, i64 8, i8* %file_name, i8* %func_name, i32 %e_line, i32 %e_col, i8* %e_name)
  %13 = tail call i64 @strtoul(i8* %str, i8** %endptr, i32 %base) #9
  %14 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %14, label %__RV_pmd_tbl_update_pmd.exit.thread, label %__RV_pmd_tbl_update_pmd.exit.thread4

__RV_pmd_tbl_update_pmd.exit.thread:              ; preds = %10
  %15 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* null, i8* null, i8* null) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_tbl_update_pmd.exit.thread4:             ; preds = %10
  %16 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %17 = load %struct.__RV_stat_node** %16, align 8, !tbaa !12
  %18 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %19 = load i8** %18, align 8, !tbaa !13
  %20 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %21 = load i8** %20, align 8, !tbaa !14
  %22 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %endptr, %struct.__RV_stat_node* %17, i8* %19, i8* %21) #9
  br label %25

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %__RV_sstrlen.exit
  %23 = tail call i64 @strtoul(i8* nocapture %str, i8** null, i32 %base) #9
  %24 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %24, label %__RV_pmd_free_null_ptr.exit3, label %25

; <label>:25                                      ; preds = %__RV_pmd_tbl_update_pmd.exit.thread4, %__RV_pmd_tbl_update_pmd.exit
  %26 = phi i64 [ %13, %__RV_pmd_tbl_update_pmd.exit.thread4 ], [ %23, %__RV_pmd_tbl_update_pmd.exit ]
  %27 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %28 = load i8* %27, align 1, !tbaa !10
  %29 = icmp eq i8 %28, 2
  br i1 %29, label %30, label %__RV_pmd_free_null_ptr.exit3

; <label>:30                                      ; preds = %25
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %32 = load %struct.__RV_stat_node** %31, align 8, !tbaa !12
  %33 = icmp eq %struct.__RV_stat_node* %32, null
  br i1 %33, label %__RV_pmd_free.exit.i2, label %34

; <label>:34                                      ; preds = %30
  %35 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 1
  %36 = load i64* %35, align 8, !tbaa !7
  switch i64 %36, label %37 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:37                                      ; preds = %34
  %38 = add i64 %36, -1
  store i64 %38, i64* %35, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %34
  %39 = getelementptr inbounds %struct.__RV_stat_node* %32, i64 0, i32 0
  %40 = load i32* %39, align 4, !tbaa !9
  %41 = icmp eq i32 %40, 4
  %42 = bitcast %struct.__RV_stat_node* %32 to i8*
  tail call void @free(i8* %42) #9
  br i1 %41, label %43, label %__RV_pmd_free.exit.i2

; <label>:43                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %44 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %45 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %46 = load i8** %45, align 8, !tbaa !13
  %47 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %48 = load i8** %47, align 8, !tbaa !14
  %49 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %44, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %46, i8* %48) #11
  %50 = load i64* @__RV_error_count, align 8, !tbaa !1
  %51 = add i64 %50, 1
  store i64 %51, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %43, %__RV_stat_node_dec.exit.i.i.i1, %37, %34, %30
  %52 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %52) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_tbl_update_pmd.exit.thread, %__RV_pmd_tbl_update_pmd.exit, %25, %__RV_pmd_free.exit.i2
  %53 = phi i64 [ %13, %__RV_pmd_tbl_update_pmd.exit.thread ], [ %23, %__RV_pmd_tbl_update_pmd.exit ], [ %26, %25 ], [ %26, %__RV_pmd_free.exit.i2 ]
  %54 = icmp eq %struct.__RV_pmd* %endptr_pmd, null
  br i1 %54, label %__RV_pmd_free_null_ptr.exit, label %55

; <label>:55                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %56 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 3
  %57 = load i8* %56, align 1, !tbaa !10
  %58 = icmp eq i8 %57, 2
  br i1 %58, label %59, label %__RV_pmd_free_null_ptr.exit

; <label>:59                                      ; preds = %55
  %60 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 2
  %61 = load %struct.__RV_stat_node** %60, align 8, !tbaa !12
  %62 = icmp eq %struct.__RV_stat_node* %61, null
  br i1 %62, label %__RV_pmd_free.exit.i, label %63

; <label>:63                                      ; preds = %59
  %64 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 1
  %65 = load i64* %64, align 8, !tbaa !7
  switch i64 %65, label %66 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:66                                      ; preds = %63
  %67 = add i64 %65, -1
  store i64 %67, i64* %64, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %63
  %68 = getelementptr inbounds %struct.__RV_stat_node* %61, i64 0, i32 0
  %69 = load i32* %68, align 4, !tbaa !9
  %70 = icmp eq i32 %69, 4
  %71 = bitcast %struct.__RV_stat_node* %61 to i8*
  tail call void @free(i8* %71) #9
  br i1 %70, label %72, label %__RV_pmd_free.exit.i

; <label>:72                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %73 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %74 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 0
  %75 = load i8** %74, align 8, !tbaa !13
  %76 = getelementptr inbounds %struct.__RV_pmd* %endptr_pmd, i64 0, i32 1
  %77 = load i8** %76, align 8, !tbaa !14
  %78 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %73, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %75, i8* %77) #11
  %79 = load i64* @__RV_error_count, align 8, !tbaa !1
  %80 = add i64 %79, 1
  store i64 %80, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %72, %__RV_stat_node_dec.exit.i.i.i, %66, %63, %59
  %81 = bitcast %struct.__RV_pmd* %endptr_pmd to i8*
  tail call void @free(i8* %81) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %55, %__RV_pmd_free.exit.i
  ret i64 %53
}

; Function Attrs: nounwind
declare i64 @strtoul(i8* readonly, i8** nocapture, i32) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_system(%struct.__RV_pmd* %str_pmd, i8* %str, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @system(i8* %str) #9
  ret i32 %37
}

declare i32 @system(i8* nocapture readonly) #8

; Function Attrs: nounwind uwtable
define i64 @_RV_wcstombs(%struct.__RV_pmd* %str_pmd, %struct.__RV_pmd* %pwcs_pmd, i8* %str, i32* %pwcs, i64 %n, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name, i32 %p_line, i32 %p_col, i8* %p_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i5 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i4 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i4, 1
  %5 = getelementptr inbounds i8* %.01.i5, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i4, 2
  %phitmp7 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp7, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = bitcast i32* %pwcs to i8*
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %pwcs_pmd, i8* %9, i64 4, i8* %file_name, i8* %func_name, i32 %p_line, i32 %p_col, i8* %p_name)
  %11 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %11, label %__RV_pmd_free_null_ptr.exit3, label %12

; <label>:12                                      ; preds = %__RV_sstrlen.exit
  %13 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %14 = load i8* %13, align 1, !tbaa !10
  %15 = icmp eq i8 %14, 2
  br i1 %15, label %16, label %__RV_pmd_free_null_ptr.exit3

; <label>:16                                      ; preds = %12
  %17 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %18 = load %struct.__RV_stat_node** %17, align 8, !tbaa !12
  %19 = icmp eq %struct.__RV_stat_node* %18, null
  br i1 %19, label %__RV_pmd_free.exit.i2, label %20

; <label>:20                                      ; preds = %16
  %21 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 1
  %22 = load i64* %21, align 8, !tbaa !7
  switch i64 %22, label %23 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:23                                      ; preds = %20
  %24 = add i64 %22, -1
  store i64 %24, i64* %21, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %20
  %25 = getelementptr inbounds %struct.__RV_stat_node* %18, i64 0, i32 0
  %26 = load i32* %25, align 4, !tbaa !9
  %27 = icmp eq i32 %26, 4
  %28 = bitcast %struct.__RV_stat_node* %18 to i8*
  tail call void @free(i8* %28) #9
  br i1 %27, label %29, label %__RV_pmd_free.exit.i2

; <label>:29                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %30 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %32 = load i8** %31, align 8, !tbaa !13
  %33 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %34 = load i8** %33, align 8, !tbaa !14
  %35 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %30, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %32, i8* %34) #11
  %36 = load i64* @__RV_error_count, align 8, !tbaa !1
  %37 = add i64 %36, 1
  store i64 %37, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %29, %__RV_stat_node_dec.exit.i.i.i1, %23, %20, %16
  %38 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %38) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_sstrlen.exit, %12, %__RV_pmd_free.exit.i2
  %39 = icmp eq %struct.__RV_pmd* %pwcs_pmd, null
  br i1 %39, label %__RV_pmd_free_null_ptr.exit, label %40

; <label>:40                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %41 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 3
  %42 = load i8* %41, align 1, !tbaa !10
  %43 = icmp eq i8 %42, 2
  br i1 %43, label %44, label %__RV_pmd_free_null_ptr.exit

; <label>:44                                      ; preds = %40
  %45 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 2
  %46 = load %struct.__RV_stat_node** %45, align 8, !tbaa !12
  %47 = icmp eq %struct.__RV_stat_node* %46, null
  br i1 %47, label %__RV_pmd_free.exit.i, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 1
  %50 = load i64* %49, align 8, !tbaa !7
  switch i64 %50, label %51 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:51                                      ; preds = %48
  %52 = add i64 %50, -1
  store i64 %52, i64* %49, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_stat_node* %46, i64 0, i32 0
  %54 = load i32* %53, align 4, !tbaa !9
  %55 = icmp eq i32 %54, 4
  %56 = bitcast %struct.__RV_stat_node* %46 to i8*
  tail call void @free(i8* %56) #9
  br i1 %55, label %57, label %__RV_pmd_free.exit.i

; <label>:57                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %58 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %59 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 0
  %60 = load i8** %59, align 8, !tbaa !13
  %61 = getelementptr inbounds %struct.__RV_pmd* %pwcs_pmd, i64 0, i32 1
  %62 = load i8** %61, align 8, !tbaa !14
  %63 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %58, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %60, i8* %62) #11
  %64 = load i64* @__RV_error_count, align 8, !tbaa !1
  %65 = add i64 %64, 1
  store i64 %65, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %57, %__RV_stat_node_dec.exit.i.i.i, %51, %48, %44
  %66 = bitcast %struct.__RV_pmd* %pwcs_pmd to i8*
  tail call void @free(i8* %66) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_free_null_ptr.exit3, %40, %__RV_pmd_free.exit.i
  %67 = tail call i64 @wcstombs(i8* %str, i32* %pwcs, i64 %n) #9
  ret i64 %67
}

; Function Attrs: nounwind
declare i64 @wcstombs(i8*, i32*, i64) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_wctomb(%struct.__RV_pmd* %str_pmd, i8* %str, i32 %wchar, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name) #0 {
  %1 = icmp eq i8* %str, null
  br i1 %1, label %__RV_sstrlen.exit, label %.lr.ph.i.preheader

.lr.ph.i.preheader:                               ; preds = %0
  %2 = load i8* %str, align 1, !tbaa !29
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %__RV_sstrlen.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.lr.ph.i.preheader, %.lr.ph.i
  %.01.i2 = phi i8* [ %5, %.lr.ph.i ], [ %str, %.lr.ph.i.preheader ]
  %length.02.i1 = phi i32 [ %4, %.lr.ph.i ], [ 0, %.lr.ph.i.preheader ]
  %4 = add nsw i32 %length.02.i1, 1
  %5 = getelementptr inbounds i8* %.01.i2, i64 1
  %6 = load i8* %5, align 1, !tbaa !29
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %__RV_sstrlen.exit.loopexit, label %.lr.ph.i

__RV_sstrlen.exit.loopexit:                       ; preds = %.lr.ph.i
  %phitmp = add i32 %length.02.i1, 2
  %phitmp4 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %.lr.ph.i.preheader, %0
  %length.0.lcssa.i = phi i64 [ 1, %0 ], [ 1, %.lr.ph.i.preheader ], [ %phitmp4, %__RV_sstrlen.exit.loopexit ]
  %8 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %str_pmd, i8* %str, i64 %length.0.lcssa.i, i8* %file_name, i8* %func_name, i32 %s_line, i32 %s_col, i8* %s_name)
  %9 = icmp eq %struct.__RV_pmd* %str_pmd, null
  br i1 %9, label %__RV_pmd_free_null_ptr.exit, label %10

; <label>:10                                      ; preds = %__RV_sstrlen.exit
  %11 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 3
  %12 = load i8* %11, align 1, !tbaa !10
  %13 = icmp eq i8 %12, 2
  br i1 %13, label %14, label %__RV_pmd_free_null_ptr.exit

; <label>:14                                      ; preds = %10
  %15 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 2
  %16 = load %struct.__RV_stat_node** %15, align 8, !tbaa !12
  %17 = icmp eq %struct.__RV_stat_node* %16, null
  br i1 %17, label %__RV_pmd_free.exit.i, label %18

; <label>:18                                      ; preds = %14
  %19 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 1
  %20 = load i64* %19, align 8, !tbaa !7
  switch i64 %20, label %21 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:21                                      ; preds = %18
  %22 = add i64 %20, -1
  store i64 %22, i64* %19, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %18
  %23 = getelementptr inbounds %struct.__RV_stat_node* %16, i64 0, i32 0
  %24 = load i32* %23, align 4, !tbaa !9
  %25 = icmp eq i32 %24, 4
  %26 = bitcast %struct.__RV_stat_node* %16 to i8*
  tail call void @free(i8* %26) #9
  br i1 %25, label %27, label %__RV_pmd_free.exit.i

; <label>:27                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %28 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %29 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 0
  %30 = load i8** %29, align 8, !tbaa !13
  %31 = getelementptr inbounds %struct.__RV_pmd* %str_pmd, i64 0, i32 1
  %32 = load i8** %31, align 8, !tbaa !14
  %33 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %28, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %30, i8* %32) #11
  %34 = load i64* @__RV_error_count, align 8, !tbaa !1
  %35 = add i64 %34, 1
  store i64 %35, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %27, %__RV_stat_node_dec.exit.i.i.i, %21, %18, %14
  %36 = bitcast %struct.__RV_pmd* %str_pmd to i8*
  tail call void @free(i8* %36) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %10, %__RV_pmd_free.exit.i
  %37 = tail call i32 @wctomb(i8* %str, i32 %wchar) #9
  ret i32 %37
}

; Function Attrs: nounwind
declare i32 @wctomb(i8*, i32) #1

; Function Attrs: nounwind uwtable
define i32 @_RV_select(%struct.__RV_pmd* %readfds_pmd, %struct.__RV_pmd* %writefds_pmd, %struct.__RV_pmd* %exceptfds_pmd, %struct.__RV_pmd* %timeout_pmd, i32 %__nfds, %struct.fd_set* noalias %__readfds, %struct.fd_set* noalias %__writefds, %struct.fd_set* noalias %__exceptfds, %struct.timeval* noalias %__timeout, i8* %file_name, i8* %func_name, i32 %r_line, i32 %r_col, i8* %r_name, i32 %w_line, i32 %w_col, i8* %w_name, i32 %e_line, i32 %e_col, i8* %e_name, i32 %t_line, i32 %t_col, i8* %t_name) #0 {
  %1 = bitcast %struct.fd_set* %__readfds to i8*
  %2 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %readfds_pmd, i8* %1, i64 128, i8* %file_name, i8* %func_name, i32 %r_line, i32 %r_col, i8* %r_name)
  %3 = bitcast %struct.fd_set* %__writefds to i8*
  %4 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %writefds_pmd, i8* %3, i64 128, i8* %file_name, i8* %func_name, i32 %w_line, i32 %w_col, i8* %w_name)
  %5 = bitcast %struct.fd_set* %__exceptfds to i8*
  %6 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %exceptfds_pmd, i8* %5, i64 128, i8* %file_name, i8* %func_name, i32 %e_line, i32 %e_col, i8* %e_name)
  %7 = icmp eq %struct.timeval* %__timeout, null
  br i1 %7, label %11, label %8

; <label>:8                                       ; preds = %0
  %9 = bitcast %struct.timeval* %__timeout to i8*
  %10 = tail call i8* @__RV_check_dpv(%struct.__RV_pmd* %timeout_pmd, i8* %9, i64 16, i8* %file_name, i8* %func_name, i32 %t_line, i32 %t_col, i8* %t_name)
  br label %11

; <label>:11                                      ; preds = %0, %8
  %12 = icmp eq %struct.__RV_pmd* %readfds_pmd, null
  br i1 %12, label %__RV_pmd_free_null_ptr.exit, label %13

; <label>:13                                      ; preds = %11
  %14 = getelementptr inbounds %struct.__RV_pmd* %readfds_pmd, i64 0, i32 3
  %15 = load i8* %14, align 1, !tbaa !10
  %16 = icmp eq i8 %15, 2
  br i1 %16, label %17, label %__RV_pmd_free_null_ptr.exit

; <label>:17                                      ; preds = %13
  %18 = getelementptr inbounds %struct.__RV_pmd* %readfds_pmd, i64 0, i32 2
  %19 = load %struct.__RV_stat_node** %18, align 8, !tbaa !12
  %20 = icmp eq %struct.__RV_stat_node* %19, null
  br i1 %20, label %__RV_pmd_free.exit.i, label %21

; <label>:21                                      ; preds = %17
  %22 = getelementptr inbounds %struct.__RV_stat_node* %19, i64 0, i32 1
  %23 = load i64* %22, align 8, !tbaa !7
  switch i64 %23, label %24 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:24                                      ; preds = %21
  %25 = add i64 %23, -1
  store i64 %25, i64* %22, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %21
  %26 = getelementptr inbounds %struct.__RV_stat_node* %19, i64 0, i32 0
  %27 = load i32* %26, align 4, !tbaa !9
  %28 = icmp eq i32 %27, 4
  %29 = bitcast %struct.__RV_stat_node* %19 to i8*
  tail call void @free(i8* %29) #9
  br i1 %28, label %30, label %__RV_pmd_free.exit.i

; <label>:30                                      ; preds = %__RV_stat_node_dec.exit.i.i.i
  %31 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %32 = getelementptr inbounds %struct.__RV_pmd* %readfds_pmd, i64 0, i32 0
  %33 = load i8** %32, align 8, !tbaa !13
  %34 = getelementptr inbounds %struct.__RV_pmd* %readfds_pmd, i64 0, i32 1
  %35 = load i8** %34, align 8, !tbaa !14
  %36 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %31, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %33, i8* %35) #11
  %37 = load i64* @__RV_error_count, align 8, !tbaa !1
  %38 = add i64 %37, 1
  store i64 %38, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %30, %__RV_stat_node_dec.exit.i.i.i, %24, %21, %17
  %39 = bitcast %struct.__RV_pmd* %readfds_pmd to i8*
  tail call void @free(i8* %39) #9
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %11, %13, %__RV_pmd_free.exit.i
  %40 = icmp eq %struct.__RV_pmd* %writefds_pmd, null
  br i1 %40, label %__RV_pmd_free_null_ptr.exit3, label %41

; <label>:41                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %42 = getelementptr inbounds %struct.__RV_pmd* %writefds_pmd, i64 0, i32 3
  %43 = load i8* %42, align 1, !tbaa !10
  %44 = icmp eq i8 %43, 2
  br i1 %44, label %45, label %__RV_pmd_free_null_ptr.exit3

; <label>:45                                      ; preds = %41
  %46 = getelementptr inbounds %struct.__RV_pmd* %writefds_pmd, i64 0, i32 2
  %47 = load %struct.__RV_stat_node** %46, align 8, !tbaa !12
  %48 = icmp eq %struct.__RV_stat_node* %47, null
  br i1 %48, label %__RV_pmd_free.exit.i2, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_stat_node* %47, i64 0, i32 1
  %51 = load i64* %50, align 8, !tbaa !7
  switch i64 %51, label %52 [
    i64 0, label %__RV_pmd_free.exit.i2
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1
  ]

; <label>:52                                      ; preds = %49
  %53 = add i64 %51, -1
  store i64 %53, i64* %50, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2

__RV_stat_node_dec.exit.i.i.i1:                   ; preds = %49
  %54 = getelementptr inbounds %struct.__RV_stat_node* %47, i64 0, i32 0
  %55 = load i32* %54, align 4, !tbaa !9
  %56 = icmp eq i32 %55, 4
  %57 = bitcast %struct.__RV_stat_node* %47 to i8*
  tail call void @free(i8* %57) #9
  br i1 %56, label %58, label %__RV_pmd_free.exit.i2

; <label>:58                                      ; preds = %__RV_stat_node_dec.exit.i.i.i1
  %59 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %60 = getelementptr inbounds %struct.__RV_pmd* %writefds_pmd, i64 0, i32 0
  %61 = load i8** %60, align 8, !tbaa !13
  %62 = getelementptr inbounds %struct.__RV_pmd* %writefds_pmd, i64 0, i32 1
  %63 = load i8** %62, align 8, !tbaa !14
  %64 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %59, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %61, i8* %63) #11
  %65 = load i64* @__RV_error_count, align 8, !tbaa !1
  %66 = add i64 %65, 1
  store i64 %66, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2

__RV_pmd_free.exit.i2:                            ; preds = %58, %__RV_stat_node_dec.exit.i.i.i1, %52, %49, %45
  %67 = bitcast %struct.__RV_pmd* %writefds_pmd to i8*
  tail call void @free(i8* %67) #9
  br label %__RV_pmd_free_null_ptr.exit3

__RV_pmd_free_null_ptr.exit3:                     ; preds = %__RV_pmd_free_null_ptr.exit, %41, %__RV_pmd_free.exit.i2
  %68 = icmp eq %struct.__RV_pmd* %exceptfds_pmd, null
  br i1 %68, label %__RV_pmd_free_null_ptr.exit6, label %69

; <label>:69                                      ; preds = %__RV_pmd_free_null_ptr.exit3
  %70 = getelementptr inbounds %struct.__RV_pmd* %exceptfds_pmd, i64 0, i32 3
  %71 = load i8* %70, align 1, !tbaa !10
  %72 = icmp eq i8 %71, 2
  br i1 %72, label %73, label %__RV_pmd_free_null_ptr.exit6

; <label>:73                                      ; preds = %69
  %74 = getelementptr inbounds %struct.__RV_pmd* %exceptfds_pmd, i64 0, i32 2
  %75 = load %struct.__RV_stat_node** %74, align 8, !tbaa !12
  %76 = icmp eq %struct.__RV_stat_node* %75, null
  br i1 %76, label %__RV_pmd_free.exit.i5, label %77

; <label>:77                                      ; preds = %73
  %78 = getelementptr inbounds %struct.__RV_stat_node* %75, i64 0, i32 1
  %79 = load i64* %78, align 8, !tbaa !7
  switch i64 %79, label %80 [
    i64 0, label %__RV_pmd_free.exit.i5
    i64 1, label %__RV_stat_node_dec.exit.i.i.i4
  ]

; <label>:80                                      ; preds = %77
  %81 = add i64 %79, -1
  store i64 %81, i64* %78, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i5

__RV_stat_node_dec.exit.i.i.i4:                   ; preds = %77
  %82 = getelementptr inbounds %struct.__RV_stat_node* %75, i64 0, i32 0
  %83 = load i32* %82, align 4, !tbaa !9
  %84 = icmp eq i32 %83, 4
  %85 = bitcast %struct.__RV_stat_node* %75 to i8*
  tail call void @free(i8* %85) #9
  br i1 %84, label %86, label %__RV_pmd_free.exit.i5

; <label>:86                                      ; preds = %__RV_stat_node_dec.exit.i.i.i4
  %87 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %88 = getelementptr inbounds %struct.__RV_pmd* %exceptfds_pmd, i64 0, i32 0
  %89 = load i8** %88, align 8, !tbaa !13
  %90 = getelementptr inbounds %struct.__RV_pmd* %exceptfds_pmd, i64 0, i32 1
  %91 = load i8** %90, align 8, !tbaa !14
  %92 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %87, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %89, i8* %91) #11
  %93 = load i64* @__RV_error_count, align 8, !tbaa !1
  %94 = add i64 %93, 1
  store i64 %94, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i5

__RV_pmd_free.exit.i5:                            ; preds = %86, %__RV_stat_node_dec.exit.i.i.i4, %80, %77, %73
  %95 = bitcast %struct.__RV_pmd* %exceptfds_pmd to i8*
  tail call void @free(i8* %95) #9
  br label %__RV_pmd_free_null_ptr.exit6

__RV_pmd_free_null_ptr.exit6:                     ; preds = %__RV_pmd_free_null_ptr.exit3, %69, %__RV_pmd_free.exit.i5
  %96 = icmp eq %struct.__RV_pmd* %timeout_pmd, null
  br i1 %96, label %__RV_pmd_free_null_ptr.exit9, label %97

; <label>:97                                      ; preds = %__RV_pmd_free_null_ptr.exit6
  %98 = getelementptr inbounds %struct.__RV_pmd* %timeout_pmd, i64 0, i32 3
  %99 = load i8* %98, align 1, !tbaa !10
  %100 = icmp eq i8 %99, 2
  br i1 %100, label %101, label %__RV_pmd_free_null_ptr.exit9

; <label>:101                                     ; preds = %97
  %102 = getelementptr inbounds %struct.__RV_pmd* %timeout_pmd, i64 0, i32 2
  %103 = load %struct.__RV_stat_node** %102, align 8, !tbaa !12
  %104 = icmp eq %struct.__RV_stat_node* %103, null
  br i1 %104, label %__RV_pmd_free.exit.i8, label %105

; <label>:105                                     ; preds = %101
  %106 = getelementptr inbounds %struct.__RV_stat_node* %103, i64 0, i32 1
  %107 = load i64* %106, align 8, !tbaa !7
  switch i64 %107, label %108 [
    i64 0, label %__RV_pmd_free.exit.i8
    i64 1, label %__RV_stat_node_dec.exit.i.i.i7
  ]

; <label>:108                                     ; preds = %105
  %109 = add i64 %107, -1
  store i64 %109, i64* %106, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i8

__RV_stat_node_dec.exit.i.i.i7:                   ; preds = %105
  %110 = getelementptr inbounds %struct.__RV_stat_node* %103, i64 0, i32 0
  %111 = load i32* %110, align 4, !tbaa !9
  %112 = icmp eq i32 %111, 4
  %113 = bitcast %struct.__RV_stat_node* %103 to i8*
  tail call void @free(i8* %113) #9
  br i1 %112, label %114, label %__RV_pmd_free.exit.i8

; <label>:114                                     ; preds = %__RV_stat_node_dec.exit.i.i.i7
  %115 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %116 = getelementptr inbounds %struct.__RV_pmd* %timeout_pmd, i64 0, i32 0
  %117 = load i8** %116, align 8, !tbaa !13
  %118 = getelementptr inbounds %struct.__RV_pmd* %timeout_pmd, i64 0, i32 1
  %119 = load i8** %118, align 8, !tbaa !14
  %120 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %115, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %117, i8* %119) #11
  %121 = load i64* @__RV_error_count, align 8, !tbaa !1
  %122 = add i64 %121, 1
  store i64 %122, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i8

__RV_pmd_free.exit.i8:                            ; preds = %114, %__RV_stat_node_dec.exit.i.i.i7, %108, %105, %101
  %123 = bitcast %struct.__RV_pmd* %timeout_pmd to i8*
  tail call void @free(i8* %123) #9
  br label %__RV_pmd_free_null_ptr.exit9

__RV_pmd_free_null_ptr.exit9:                     ; preds = %__RV_pmd_free_null_ptr.exit6, %97, %__RV_pmd_free.exit.i8
  %124 = tail call i32 @select(i32 %__nfds, %struct.fd_set* %__readfds, %struct.fd_set* %__writefds, %struct.fd_set* %__exceptfds, %struct.timeval* %__timeout) #9
  ret i32 %124
}

declare i32 @select(i32, %struct.fd_set*, %struct.fd_set*, %struct.fd_set*, %struct.timeval*) #8

; Function Attrs: nounwind uwtable
define void @__RV_call_wrapper_by_ptr(void ()* %fp, ...) #0 {
  %vl = alloca [1 x %struct.__va_list_tag], align 16
  %1 = bitcast [1 x %struct.__va_list_tag]* %vl to i8*
  call void @llvm.va_start(i8* %1)
  %2 = icmp eq void ()* %fp, bitcast (i8* (i64)* @malloc to void ()*)
  br i1 %2, label %3, label %52

; <label>:3                                       ; preds = %0
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 0
  %5 = load i32* %4, align 16
  %6 = icmp ult i32 %5, 41
  br i1 %6, label %12, label %.thread

.thread:                                          ; preds = %3
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %8 = load i8** %7, align 8
  %9 = getelementptr i8* %8, i64 8
  store i8* %9, i8** %7, align 8
  %10 = bitcast i8* %8 to i8***
  %11 = load i8*** %10, align 8
  br label %27

; <label>:12                                      ; preds = %3
  %13 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %14 = load i8** %13, align 16
  %15 = sext i32 %5 to i64
  %16 = getelementptr i8* %14, i64 %15
  %17 = add i32 %5, 8
  store i32 %17, i32* %4, align 16
  %18 = bitcast i8* %16 to i8***
  %19 = load i8*** %18, align 8
  %20 = icmp ult i32 %17, 41
  br i1 %20, label %21, label %27

; <label>:21                                      ; preds = %12
  %22 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %23 = load i8** %22, align 16
  %24 = sext i32 %17 to i64
  %25 = getelementptr i8* %23, i64 %24
  %26 = add i32 %5, 16
  store i32 %26, i32* %4, align 16
  br label %32

; <label>:27                                      ; preds = %.thread, %12
  %28 = phi i8** [ %11, %.thread ], [ %19, %12 ]
  %.pr2440 = phi i32 [ %5, %.thread ], [ %17, %12 ]
  %29 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %30 = load i8** %29, align 8
  %31 = getelementptr i8* %30, i64 8
  store i8* %31, i8** %29, align 8
  br label %32

; <label>:32                                      ; preds = %27, %21
  %33 = phi i8** [ %28, %27 ], [ %19, %21 ]
  %34 = phi i32 [ %.pr2440, %27 ], [ %26, %21 ]
  %.in22 = phi i8* [ %30, %27 ], [ %25, %21 ]
  %35 = bitcast i8* %.in22 to %struct.__RV_pmd**
  %36 = load %struct.__RV_pmd** %35, align 8
  %37 = icmp ult i32 %34, 41
  br i1 %37, label %38, label %44

; <label>:38                                      ; preds = %32
  %39 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %40 = load i8** %39, align 16
  %41 = sext i32 %34 to i64
  %42 = getelementptr i8* %40, i64 %41
  %43 = add i32 %34, 8
  store i32 %43, i32* %4, align 16
  br label %48

; <label>:44                                      ; preds = %32
  %45 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %46 = load i8** %45, align 8
  %47 = getelementptr i8* %46, i64 8
  store i8* %47, i8** %45, align 8
  br label %48

; <label>:48                                      ; preds = %44, %38
  %.in23 = phi i8* [ %42, %38 ], [ %46, %44 ]
  %49 = bitcast i8* %.in23 to i64*
  %50 = load i64* %49, align 8
  call void @llvm.va_end(i8* %1)
  %51 = call i8* @_RV_malloc(%struct.__RV_pmd* %36, i64 %50)
  store i8* %51, i8** %33, align 8, !tbaa !5
  br label %281

; <label>:52                                      ; preds = %0
  %53 = icmp eq void ()* %fp, bitcast (i8* (i8*, i64)* @realloc to void ()*)
  br i1 %53, label %54, label %172

; <label>:54                                      ; preds = %52
  %55 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 0
  %56 = load i32* %55, align 16
  %57 = icmp ult i32 %56, 41
  br i1 %57, label %63, label %.thread41

.thread41:                                        ; preds = %54
  %58 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %59 = load i8** %58, align 8
  %60 = getelementptr i8* %59, i64 8
  store i8* %60, i8** %58, align 8
  %61 = bitcast i8* %59 to i8***
  %62 = load i8*** %61, align 8
  br label %78

; <label>:63                                      ; preds = %54
  %64 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %65 = load i8** %64, align 16
  %66 = sext i32 %56 to i64
  %67 = getelementptr i8* %65, i64 %66
  %68 = add i32 %56, 8
  store i32 %68, i32* %55, align 16
  %69 = bitcast i8* %67 to i8***
  %70 = load i8*** %69, align 8
  %71 = icmp ult i32 %68, 41
  br i1 %71, label %72, label %78

; <label>:72                                      ; preds = %63
  %73 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %74 = load i8** %73, align 16
  %75 = sext i32 %68 to i64
  %76 = getelementptr i8* %74, i64 %75
  %77 = add i32 %56, 16
  store i32 %77, i32* %55, align 16
  br label %83

; <label>:78                                      ; preds = %.thread41, %63
  %79 = phi i8** [ %62, %.thread41 ], [ %70, %63 ]
  %.pr2642 = phi i32 [ %56, %.thread41 ], [ %68, %63 ]
  %80 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %81 = load i8** %80, align 8
  %82 = getelementptr i8* %81, i64 8
  store i8* %82, i8** %80, align 8
  br label %83

; <label>:83                                      ; preds = %78, %72
  %84 = phi i8** [ %79, %78 ], [ %70, %72 ]
  %.pr27 = phi i32 [ %.pr2642, %78 ], [ %77, %72 ]
  %.in17 = phi i8* [ %81, %78 ], [ %76, %72 ]
  %85 = bitcast i8* %.in17 to %struct.__RV_pmd**
  %86 = load %struct.__RV_pmd** %85, align 8
  %87 = icmp ult i32 %.pr27, 41
  br i1 %87, label %88, label %94

; <label>:88                                      ; preds = %83
  %89 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %90 = load i8** %89, align 16
  %91 = sext i32 %.pr27 to i64
  %92 = getelementptr i8* %90, i64 %91
  %93 = add i32 %.pr27, 8
  store i32 %93, i32* %55, align 16
  br label %98

; <label>:94                                      ; preds = %83
  %95 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %96 = load i8** %95, align 8
  %97 = getelementptr i8* %96, i64 8
  store i8* %97, i8** %95, align 8
  br label %98

; <label>:98                                      ; preds = %94, %88
  %.pr28 = phi i32 [ %.pr27, %94 ], [ %93, %88 ]
  %.in18 = phi i8* [ %96, %94 ], [ %92, %88 ]
  %99 = bitcast i8* %.in18 to %struct.__RV_pmd**
  %100 = load %struct.__RV_pmd** %99, align 8
  %101 = icmp ult i32 %.pr28, 41
  br i1 %101, label %102, label %108

; <label>:102                                     ; preds = %98
  %103 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %104 = load i8** %103, align 16
  %105 = sext i32 %.pr28 to i64
  %106 = getelementptr i8* %104, i64 %105
  %107 = add i32 %.pr28, 8
  store i32 %107, i32* %55, align 16
  br label %112

; <label>:108                                     ; preds = %98
  %109 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %110 = load i8** %109, align 8
  %111 = getelementptr i8* %110, i64 8
  store i8* %111, i8** %109, align 8
  br label %112

; <label>:112                                     ; preds = %108, %102
  %.pr29 = phi i32 [ %.pr28, %108 ], [ %107, %102 ]
  %.in19 = phi i8* [ %110, %108 ], [ %106, %102 ]
  %113 = bitcast i8* %.in19 to i8**
  %114 = load i8** %113, align 8
  %115 = icmp ult i32 %.pr29, 41
  br i1 %115, label %116, label %122

; <label>:116                                     ; preds = %112
  %117 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %118 = load i8** %117, align 16
  %119 = sext i32 %.pr29 to i64
  %120 = getelementptr i8* %118, i64 %119
  %121 = add i32 %.pr29, 8
  store i32 %121, i32* %55, align 16
  br label %126

; <label>:122                                     ; preds = %112
  %123 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %124 = load i8** %123, align 8
  %125 = getelementptr i8* %124, i64 8
  store i8* %125, i8** %123, align 8
  br label %126

; <label>:126                                     ; preds = %122, %116
  %.pr30 = phi i32 [ %.pr29, %122 ], [ %121, %116 ]
  %.in20 = phi i8* [ %124, %122 ], [ %120, %116 ]
  %127 = bitcast i8* %.in20 to i32*
  %128 = load i32* %127, align 4
  %129 = icmp ult i32 %.pr30, 41
  br i1 %129, label %130, label %132

; <label>:130                                     ; preds = %126
  %131 = add i32 %.pr30, 8
  store i32 %131, i32* %55, align 16
  br label %136

; <label>:132                                     ; preds = %126
  %133 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %134 = load i8** %133, align 8
  %135 = getelementptr i8* %134, i64 8
  store i8* %135, i8** %133, align 8
  br label %136

; <label>:136                                     ; preds = %132, %130
  %.pr31 = phi i32 [ %.pr30, %132 ], [ %131, %130 ]
  %137 = icmp ult i32 %.pr31, 41
  br i1 %137, label %138, label %140

; <label>:138                                     ; preds = %136
  %139 = add i32 %.pr31, 8
  store i32 %139, i32* %55, align 16
  br label %144

; <label>:140                                     ; preds = %136
  %141 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %142 = load i8** %141, align 8
  %143 = getelementptr i8* %142, i64 8
  store i8* %143, i8** %141, align 8
  br label %144

; <label>:144                                     ; preds = %140, %138
  %.pr32 = phi i32 [ %.pr31, %140 ], [ %139, %138 ]
  %145 = icmp ult i32 %.pr32, 41
  br i1 %145, label %146, label %148

; <label>:146                                     ; preds = %144
  %147 = add i32 %.pr32, 8
  store i32 %147, i32* %55, align 16
  br label %152

; <label>:148                                     ; preds = %144
  %149 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %150 = load i8** %149, align 8
  %151 = getelementptr i8* %150, i64 8
  store i8* %151, i8** %149, align 8
  br label %152

; <label>:152                                     ; preds = %148, %146
  %.pr33 = phi i32 [ %.pr32, %148 ], [ %147, %146 ]
  %153 = icmp ult i32 %.pr33, 41
  br i1 %153, label %154, label %156

; <label>:154                                     ; preds = %152
  %155 = add i32 %.pr33, 8
  store i32 %155, i32* %55, align 16
  br label %160

; <label>:156                                     ; preds = %152
  %157 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %158 = load i8** %157, align 8
  %159 = getelementptr i8* %158, i64 8
  store i8* %159, i8** %157, align 8
  br label %160

; <label>:160                                     ; preds = %156, %154
  %161 = phi i32 [ %.pr33, %156 ], [ %155, %154 ]
  %162 = icmp ult i32 %161, 41
  br i1 %162, label %163, label %165

; <label>:163                                     ; preds = %160
  %164 = add i32 %161, 8
  store i32 %164, i32* %55, align 16
  br label %169

; <label>:165                                     ; preds = %160
  %166 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %167 = load i8** %166, align 8
  %168 = getelementptr i8* %167, i64 8
  store i8* %168, i8** %166, align 8
  br label %169

; <label>:169                                     ; preds = %165, %163
  call void @llvm.va_end(i8* %1)
  %170 = zext i32 %128 to i64
  %171 = call i8* @_RV_realloc(%struct.__RV_pmd* %86, %struct.__RV_pmd* %100, i8* %114, i64 %170, i8* undef, i8* undef, i32 undef, i32 undef, i8* undef)
  store i8* %171, i8** %84, align 8, !tbaa !5
  br label %281

; <label>:172                                     ; preds = %52
  %173 = icmp eq void ()* %fp, bitcast (void (i8*)* @free to void ()*)
  br i1 %173, label %174, label %278

; <label>:174                                     ; preds = %172
  %175 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 0
  %176 = load i32* %175, align 16
  %177 = icmp ult i32 %176, 41
  br i1 %177, label %183, label %.thread43

.thread43:                                        ; preds = %174
  %178 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %179 = load i8** %178, align 8
  %180 = getelementptr i8* %179, i64 8
  store i8* %180, i8** %178, align 8
  %181 = bitcast i8* %179 to %struct.__RV_pmd**
  %182 = load %struct.__RV_pmd** %181, align 8
  br label %198

; <label>:183                                     ; preds = %174
  %184 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %185 = load i8** %184, align 16
  %186 = sext i32 %176 to i64
  %187 = getelementptr i8* %185, i64 %186
  %188 = add i32 %176, 8
  store i32 %188, i32* %175, align 16
  %189 = bitcast i8* %187 to %struct.__RV_pmd**
  %190 = load %struct.__RV_pmd** %189, align 8
  %191 = icmp ult i32 %188, 41
  br i1 %191, label %192, label %198

; <label>:192                                     ; preds = %183
  %193 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %194 = load i8** %193, align 16
  %195 = sext i32 %188 to i64
  %196 = getelementptr i8* %194, i64 %195
  %197 = add i32 %176, 16
  store i32 %197, i32* %175, align 16
  br label %203

; <label>:198                                     ; preds = %.thread43, %183
  %199 = phi %struct.__RV_pmd* [ %182, %.thread43 ], [ %190, %183 ]
  %.pr3544 = phi i32 [ %176, %.thread43 ], [ %188, %183 ]
  %200 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %201 = load i8** %200, align 8
  %202 = getelementptr i8* %201, i64 8
  store i8* %202, i8** %200, align 8
  br label %203

; <label>:203                                     ; preds = %198, %192
  %204 = phi %struct.__RV_pmd* [ %199, %198 ], [ %190, %192 ]
  %.pr36 = phi i32 [ %.pr3544, %198 ], [ %197, %192 ]
  %.in10 = phi i8* [ %201, %198 ], [ %196, %192 ]
  %205 = bitcast i8* %.in10 to i8**
  %206 = load i8** %205, align 8
  %207 = icmp ult i32 %.pr36, 41
  br i1 %207, label %208, label %214

; <label>:208                                     ; preds = %203
  %209 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %210 = load i8** %209, align 16
  %211 = sext i32 %.pr36 to i64
  %212 = getelementptr i8* %210, i64 %211
  %213 = add i32 %.pr36, 8
  store i32 %213, i32* %175, align 16
  br label %218

; <label>:214                                     ; preds = %203
  %215 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %216 = load i8** %215, align 8
  %217 = getelementptr i8* %216, i64 8
  store i8* %217, i8** %215, align 8
  br label %218

; <label>:218                                     ; preds = %214, %208
  %.pr37 = phi i32 [ %.pr36, %214 ], [ %213, %208 ]
  %.in11 = phi i8* [ %216, %214 ], [ %212, %208 ]
  %219 = bitcast i8* %.in11 to i8**
  %220 = load i8** %219, align 8
  %221 = icmp ult i32 %.pr37, 41
  br i1 %221, label %222, label %228

; <label>:222                                     ; preds = %218
  %223 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %224 = load i8** %223, align 16
  %225 = sext i32 %.pr37 to i64
  %226 = getelementptr i8* %224, i64 %225
  %227 = add i32 %.pr37, 8
  store i32 %227, i32* %175, align 16
  br label %232

; <label>:228                                     ; preds = %218
  %229 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %230 = load i8** %229, align 8
  %231 = getelementptr i8* %230, i64 8
  store i8* %231, i8** %229, align 8
  br label %232

; <label>:232                                     ; preds = %228, %222
  %.pr38 = phi i32 [ %.pr37, %228 ], [ %227, %222 ]
  %.in12 = phi i8* [ %230, %228 ], [ %226, %222 ]
  %233 = bitcast i8* %.in12 to i8**
  %234 = load i8** %233, align 8
  %235 = icmp ult i32 %.pr38, 41
  br i1 %235, label %236, label %242

; <label>:236                                     ; preds = %232
  %237 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %238 = load i8** %237, align 16
  %239 = sext i32 %.pr38 to i64
  %240 = getelementptr i8* %238, i64 %239
  %241 = add i32 %.pr38, 8
  store i32 %241, i32* %175, align 16
  br label %246

; <label>:242                                     ; preds = %232
  %243 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %244 = load i8** %243, align 8
  %245 = getelementptr i8* %244, i64 8
  store i8* %245, i8** %243, align 8
  br label %246

; <label>:246                                     ; preds = %242, %236
  %.pr39 = phi i32 [ %.pr38, %242 ], [ %241, %236 ]
  %.in13 = phi i8* [ %244, %242 ], [ %240, %236 ]
  %247 = bitcast i8* %.in13 to i32*
  %248 = load i32* %247, align 4
  %249 = icmp ult i32 %.pr39, 41
  br i1 %249, label %250, label %256

; <label>:250                                     ; preds = %246
  %251 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %252 = load i8** %251, align 16
  %253 = sext i32 %.pr39 to i64
  %254 = getelementptr i8* %252, i64 %253
  %255 = add i32 %.pr39, 8
  store i32 %255, i32* %175, align 16
  br label %260

; <label>:256                                     ; preds = %246
  %257 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %258 = load i8** %257, align 8
  %259 = getelementptr i8* %258, i64 8
  store i8* %259, i8** %257, align 8
  br label %260

; <label>:260                                     ; preds = %256, %250
  %261 = phi i32 [ %.pr39, %256 ], [ %255, %250 ]
  %.in14 = phi i8* [ %258, %256 ], [ %254, %250 ]
  %262 = bitcast i8* %.in14 to i32*
  %263 = load i32* %262, align 4
  %264 = icmp ult i32 %261, 41
  br i1 %264, label %265, label %271

; <label>:265                                     ; preds = %260
  %266 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 3
  %267 = load i8** %266, align 16
  %268 = sext i32 %261 to i64
  %269 = getelementptr i8* %267, i64 %268
  %270 = add i32 %261, 8
  store i32 %270, i32* %175, align 16
  br label %275

; <label>:271                                     ; preds = %260
  %272 = getelementptr inbounds [1 x %struct.__va_list_tag]* %vl, i64 0, i64 0, i32 2
  %273 = load i8** %272, align 8
  %274 = getelementptr i8* %273, i64 8
  store i8* %274, i8** %272, align 8
  br label %275

; <label>:275                                     ; preds = %271, %265
  %.in15 = phi i8* [ %269, %265 ], [ %273, %271 ]
  %276 = bitcast i8* %.in15 to i8**
  %277 = load i8** %276, align 8
  call void @llvm.va_end(i8* %1)
  call void @_RV_free(%struct.__RV_pmd* %204, i8* %206, i8* %220, i8* %234, i32 %248, i32 %263, i8* %277)
  br label %281

; <label>:278                                     ; preds = %172
  %279 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %280 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %279, i8* getelementptr inbounds ([46 x i8]* @.str29, i64 0, i64 0), void ()* %fp) #11
  call void @abort() #12
  unreachable

; <label>:281                                     ; preds = %275, %169, %48
  ret void
}

; Function Attrs: nounwind
declare void @llvm.va_start(i8*) #9

; Function Attrs: nounwind
declare void @llvm.va_end(i8*) #9

; Function Attrs: noreturn nounwind
declare void @abort() #4

; Function Attrs: nounwind readnone uwtable
define i32 @__RV_has_wrapper(void ()* %fp) #10 {
  %1 = icmp eq void ()* %fp, bitcast (i32 (void ()*)* @atexit to void ()*)
  %2 = icmp eq void ()* %fp, bitcast (double (i8*)* @atof to void ()*)
  %or.cond = or i1 %1, %2
  %3 = icmp eq void ()* %fp, bitcast (i32 (i8*)* @atoi to void ()*)
  %or.cond3 = or i1 %or.cond, %3
  %4 = icmp eq void ()* %fp, bitcast (i64 (i8*)* @atol to void ()*)
  %or.cond5 = or i1 %or.cond3, %4
  %5 = icmp eq void ()* %fp, bitcast (i8* (i8*, i8*, i64, i64, i32 (i8*, i8*)*)* @bsearch to void ()*)
  %or.cond7 = or i1 %or.cond5, %5
  %6 = icmp eq void ()* %fp, bitcast (i8* (i64, i64)* @calloc to void ()*)
  %or.cond9 = or i1 %or.cond7, %6
  %7 = icmp eq void ()* %fp, bitcast (void (%struct._IO_FILE*)* @clearerr to void ()*)
  %or.cond11 = or i1 %or.cond9, %7
  %8 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @fclose to void ()*)
  %or.cond13 = or i1 %or.cond11, %8
  %9 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @feof to void ()*)
  %or.cond15 = or i1 %or.cond13, %9
  %10 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @ferror to void ()*)
  %or.cond17 = or i1 %or.cond15, %10
  %11 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @fflush to void ()*)
  %or.cond19 = or i1 %or.cond17, %11
  %12 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @fgetc to void ()*)
  %or.cond21 = or i1 %or.cond19, %12
  %13 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, %struct._G_fpos_t*)* @fgetpos to void ()*)
  %or.cond23 = or i1 %or.cond21, %13
  %14 = icmp eq void ()* %fp, bitcast (i8* (i8*, i32, %struct._IO_FILE*)* @fgets to void ()*)
  %or.cond25 = or i1 %or.cond23, %14
  %15 = icmp eq void ()* %fp, bitcast (%struct._IO_FILE* (i8*, i8*)* @fopen to void ()*)
  %or.cond27 = or i1 %or.cond25, %15
  %16 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, i8*, ...)* @fprintf to void ()*)
  %or.cond29 = or i1 %or.cond27, %16
  %17 = icmp eq void ()* %fp, bitcast (i32 (i32, %struct._IO_FILE*)* @fputc to void ()*)
  %or.cond31 = or i1 %or.cond29, %17
  %18 = icmp eq void ()* %fp, bitcast (i32 (i8*, %struct._IO_FILE*)* @fputs to void ()*)
  %or.cond33 = or i1 %or.cond31, %18
  %19 = icmp eq void ()* %fp, bitcast (i64 (i8*, i64, i64, %struct._IO_FILE*)* @fread to void ()*)
  %or.cond35 = or i1 %or.cond33, %19
  %20 = icmp eq void ()* %fp, bitcast (void (i8*)* @free to void ()*)
  %or.cond37 = or i1 %or.cond35, %20
  %21 = icmp eq void ()* %fp, bitcast (%struct._IO_FILE* (i8*, i8*, %struct._IO_FILE*)* @freopen to void ()*)
  %or.cond39 = or i1 %or.cond37, %21
  %22 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, i8*, ...)* @__isoc99_fscanf to void ()*)
  %or.cond41 = or i1 %or.cond39, %22
  %23 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, i64, i32)* @fseek to void ()*)
  %or.cond43 = or i1 %or.cond41, %23
  %24 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, %struct._G_fpos_t*)* @fsetpos to void ()*)
  %or.cond45 = or i1 %or.cond43, %24
  %25 = icmp eq void ()* %fp, bitcast (i64 (%struct._IO_FILE*)* @ftell to void ()*)
  %or.cond47 = or i1 %or.cond45, %25
  %26 = icmp eq void ()* %fp, bitcast (i64 (i8*, i64, i64, %struct._IO_FILE*)* @fwrite to void ()*)
  %or.cond49 = or i1 %or.cond47, %26
  %27 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*)* @getc to void ()*)
  %or.cond51 = or i1 %or.cond49, %27
  %28 = icmp eq void ()* %fp, bitcast (i8* (i8*)* @getenv to void ()*)
  %or.cond53 = or i1 %or.cond51, %28
  %29 = icmp eq void ()* %fp, bitcast (i8* (i64)* @malloc to void ()*)
  %or.cond55 = or i1 %or.cond53, %29
  %30 = icmp eq void ()* %fp, bitcast (i32 (i8*, i64)* @mblen to void ()*)
  %or.cond57 = or i1 %or.cond55, %30
  %31 = icmp eq void ()* %fp, bitcast (i64 (i32*, i8*, i64)* @mbstowcs to void ()*)
  %or.cond59 = or i1 %or.cond57, %31
  %32 = icmp eq void ()* %fp, bitcast (i32 (i32*, i8*, i64)* @mbtowc to void ()*)
  %or.cond61 = or i1 %or.cond59, %32
  %33 = icmp eq void ()* %fp, bitcast (void (i8*)* @perror to void ()*)
  %or.cond63 = or i1 %or.cond61, %33
  %34 = icmp eq void ()* %fp, bitcast (i32 (i8*, ...)* @printf to void ()*)
  %or.cond65 = or i1 %or.cond63, %34
  %35 = icmp eq void ()* %fp, bitcast (i32 (i32, %struct._IO_FILE*)* @putc to void ()*)
  %or.cond67 = or i1 %or.cond65, %35
  %36 = icmp eq void ()* %fp, bitcast (i32 (i8*)* @puts to void ()*)
  %or.cond69 = or i1 %or.cond67, %36
  %37 = icmp eq void ()* %fp, bitcast (void (i8*, i64, i64, i32 (i8*, i8*)*)* @qsort to void ()*)
  %or.cond71 = or i1 %or.cond69, %37
  %38 = icmp eq void ()* %fp, bitcast (i8* (i8*, i64)* @realloc to void ()*)
  %or.cond73 = or i1 %or.cond71, %38
  %39 = icmp eq void ()* %fp, bitcast (i32 (i8*)* @remove to void ()*)
  %or.cond75 = or i1 %or.cond73, %39
  %40 = icmp eq void ()* %fp, bitcast (i32 (i8*, i8*)* @rename to void ()*)
  %or.cond77 = or i1 %or.cond75, %40
  %41 = icmp eq void ()* %fp, bitcast (void (%struct._IO_FILE*)* @rewind to void ()*)
  %or.cond79 = or i1 %or.cond77, %41
  %42 = icmp eq void ()* %fp, bitcast (i32 (i8*, ...)* @__isoc99_scanf to void ()*)
  %or.cond81 = or i1 %or.cond79, %42
  %43 = icmp eq void ()* %fp, bitcast (i32 (i32, %struct.fd_set*, %struct.fd_set*, %struct.fd_set*, %struct.timeval*)* @select to void ()*)
  %or.cond83 = or i1 %or.cond81, %43
  %44 = icmp eq void ()* %fp, bitcast (void (%struct._IO_FILE*, i8*)* @setbuf to void ()*)
  %or.cond85 = or i1 %or.cond83, %44
  %45 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, i8*, i32, i64)* @setvbuf to void ()*)
  %or.cond87 = or i1 %or.cond85, %45
  %46 = icmp eq void ()* %fp, bitcast (i32 (i8*, i8*, ...)* @sprintf to void ()*)
  %or.cond89 = or i1 %or.cond87, %46
  %47 = icmp eq void ()* %fp, bitcast (i32 (i8*, i8*, ...)* @__isoc99_sscanf to void ()*)
  %or.cond91 = or i1 %or.cond89, %47
  %48 = icmp eq void ()* %fp, bitcast (double (i8*, i8**)* @strtod to void ()*)
  %or.cond93 = or i1 %or.cond91, %48
  %49 = icmp eq void ()* %fp, bitcast (i64 (i8*, i8**, i32)* @strtol to void ()*)
  %or.cond95 = or i1 %or.cond93, %49
  %50 = icmp eq void ()* %fp, bitcast (i64 (i8*, i8**, i32)* @strtoul to void ()*)
  %or.cond97 = or i1 %or.cond95, %50
  %51 = icmp eq void ()* %fp, bitcast (i32 (i8*)* @system to void ()*)
  %or.cond99 = or i1 %or.cond97, %51
  %52 = icmp eq void ()* %fp, bitcast (%struct._IO_FILE* ()* @tmpfile to void ()*)
  %or.cond101 = or i1 %or.cond99, %52
  %53 = icmp eq void ()* %fp, bitcast (i32 (i32, %struct._IO_FILE*)* @ungetc to void ()*)
  %or.cond103 = or i1 %or.cond101, %53
  %54 = icmp eq void ()* %fp, bitcast (i32 (i8**, i8*, %struct.__va_list_tag*)* @vasprintf to void ()*)
  %or.cond105 = or i1 %or.cond103, %54
  %55 = icmp eq void ()* %fp, bitcast (i32 (%struct._IO_FILE*, i8*, %struct.__va_list_tag*)* @vfprintf to void ()*)
  %or.cond107 = or i1 %or.cond105, %55
  %56 = icmp eq void ()* %fp, bitcast (i32 (i8*, %struct.__va_list_tag*)* @vprintf to void ()*)
  %or.cond109 = or i1 %or.cond107, %56
  %57 = icmp eq void ()* %fp, bitcast (i32 (i8*, i8*, %struct.__va_list_tag*)* @vsprintf to void ()*)
  %or.cond111 = or i1 %or.cond109, %57
  %58 = icmp eq void ()* %fp, bitcast (i64 (i8*, i32*, i64)* @wcstombs to void ()*)
  %or.cond113 = or i1 %or.cond111, %58
  %59 = icmp eq void ()* %fp, bitcast (i32 (i8*, i32)* @wctomb to void ()*)
  %or.cond115 = or i1 %or.cond113, %59
  %. = zext i1 %or.cond115 to i32
  ret i32 %.
}

declare i32 @__isoc99_fscanf(%struct._IO_FILE*, i8*, ...) #8

; Function Attrs: nounwind
declare i32 @__isoc99_scanf(i8* nocapture readonly, ...) #1

; Function Attrs: nounwind
declare i32 @sprintf(i8* nocapture, i8* nocapture readonly, ...) #1

; Function Attrs: nounwind
declare i32 @__isoc99_sscanf(i8* nocapture readonly, i8* nocapture readonly, ...) #1

; Function Attrs: nounwind uwtable
define void @__RV_global_init_code() #0 {
  %1 = tail call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 1, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 1, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  store %struct.__RV_stat_node* %.0.i, %struct.__RV_stat_node** @__RV_function_sa, align 8, !tbaa !5
  %8 = tail call noalias i8* @malloc(i64 16) #9
  %9 = icmp eq i8* %8, null
  br i1 %9, label %__RV_stat_node_create.exit2, label %10

; <label>:10                                      ; preds = %__RV_stat_node_create.exit
  %11 = bitcast i8* %8 to %struct.__RV_stat_node*
  %12 = bitcast i8* %8 to i32*
  store i32 2, i32* %12, align 4, !tbaa !9
  %13 = getelementptr inbounds i8* %8, i64 8
  %14 = bitcast i8* %13 to i64*
  store i64 1, i64* %14, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit2

__RV_stat_node_create.exit2:                      ; preds = %__RV_stat_node_create.exit, %10
  %.0.i1 = phi %struct.__RV_stat_node* [ %11, %10 ], [ null, %__RV_stat_node_create.exit ]
  store %struct.__RV_stat_node* %.0.i1, %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %15 = tail call noalias i8* @malloc(i64 16) #9
  %16 = icmp eq i8* %15, null
  br i1 %16, label %__RV_stat_node_create.exit4, label %17

; <label>:17                                      ; preds = %__RV_stat_node_create.exit2
  %18 = bitcast i8* %15 to %struct.__RV_stat_node*
  %19 = bitcast i8* %15 to i32*
  store i32 3, i32* %19, align 4, !tbaa !9
  %20 = getelementptr inbounds i8* %15, i64 8
  %21 = bitcast i8* %20 to i64*
  store i64 1, i64* %21, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit4

__RV_stat_node_create.exit4:                      ; preds = %__RV_stat_node_create.exit2, %17
  %22 = phi %struct.__RV_stat_node* [ %18, %17 ], [ null, %__RV_stat_node_create.exit2 ]
  store %struct.__RV_stat_node* %22, %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %23 = tail call noalias i8* @malloc(i64 16) #9
  %24 = icmp eq i8* %23, null
  br i1 %24, label %__RV_stat_node_create.exit6, label %25

; <label>:25                                      ; preds = %__RV_stat_node_create.exit4
  %26 = bitcast i8* %23 to %struct.__RV_stat_node*
  %27 = bitcast i8* %23 to i32*
  store i32 6, i32* %27, align 4, !tbaa !9
  %28 = getelementptr inbounds i8* %23, i64 8
  %29 = bitcast i8* %28 to i64*
  store i64 1, i64* %29, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit6

__RV_stat_node_create.exit6:                      ; preds = %__RV_stat_node_create.exit4, %25
  %.0.i5 = phi %struct.__RV_stat_node* [ %26, %25 ], [ null, %__RV_stat_node_create.exit4 ]
  store %struct.__RV_stat_node* %.0.i5, %struct.__RV_stat_node** @__RV_library_sa, align 8, !tbaa !5
  %30 = load %struct._IO_FILE** @stdin, align 8, !tbaa !5
  %31 = bitcast %struct._IO_FILE* %30 to i8*
  %32 = getelementptr inbounds %struct._IO_FILE* %30, i64 1
  %33 = bitcast %struct._IO_FILE* %32 to i8*
  %34 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stdin to i8**), %struct.__RV_stat_node* %22, i8* %31, i8* %33) #9
  %35 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %36 = load %struct._IO_FILE** @stdout, align 8, !tbaa !5
  %37 = bitcast %struct._IO_FILE* %36 to i8*
  %38 = getelementptr inbounds %struct._IO_FILE* %36, i64 1
  %39 = bitcast %struct._IO_FILE* %38 to i8*
  %40 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stdout to i8**), %struct.__RV_stat_node* %35, i8* %37, i8* %39) #9
  %41 = load %struct.__RV_stat_node** @__RV_static_sa, align 8, !tbaa !5
  %42 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %43 = bitcast %struct._IO_FILE* %42 to i8*
  %44 = getelementptr inbounds %struct._IO_FILE* %42, i64 1
  %45 = bitcast %struct._IO_FILE* %44 to i8*
  %46 = tail call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** bitcast (%struct._IO_FILE** @stderr to i8**), %struct.__RV_stat_node* %41, i8* %43, i8* %45) #9
  ret void
}

; Function Attrs: nounwind uwtable
define i32 @_RV_main(i32 %argc, i8** %argv) #0 {
  %is_string.i = alloca [3 x i8], align 1
  %_RV_pmd_argv_103147866650000 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_A_103147866652472 = alloca %struct.__RV_pmd, align 16
  %_RV_pmd_B_103147866653112 = alloca %struct.__RV_pmd, align 16
  %1 = call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 1, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = bitcast %struct.__RV_pmd* %_RV_pmd_argv_103147866650000 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %8, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %9 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866652472 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %9, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %10 = bitcast %struct.__RV_pmd* %_RV_pmd_B_103147866653112 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %10, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %11 = call noalias i8* @malloc(i64 16) #9
  %12 = icmp eq i8* %11, null
  br i1 %12, label %__RV_stat_node_create.exit.i, label %13

; <label>:13                                      ; preds = %__RV_stat_node_create.exit
  %14 = bitcast i8* %11 to %struct.__RV_stat_node*
  %15 = bitcast i8* %11 to i32*
  store i32 5, i32* %15, align 4, !tbaa !9
  %16 = getelementptr inbounds i8* %11, i64 8
  %17 = bitcast i8* %16 to i64*
  store i64 0, i64* %17, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %13, %__RV_stat_node_create.exit
  %.0.i.i = phi %struct.__RV_stat_node* [ %14, %13 ], [ null, %__RV_stat_node_create.exit ]
  %18 = icmp sgt i32 %argc, 0
  br i1 %18, label %.lr.ph4.i, label %__RV_pmd_var_update_argv.exit

.lr.ph4.i:                                        ; preds = %__RV_stat_node_create.exit.i, %__RV_sstrlen.exit.i
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %__RV_sstrlen.exit.i ], [ 0, %__RV_stat_node_create.exit.i ]
  %19 = getelementptr inbounds i8** %argv, i64 %indvars.iv.i
  %20 = load i8** %19, align 8, !tbaa !5
  %21 = icmp eq i8* %20, null
  br i1 %21, label %__RV_sstrlen.exit.i, label %.lr.ph.i.preheader.i

.lr.ph.i.preheader.i:                             ; preds = %.lr.ph4.i
  %22 = load i8* %20, align 1, !tbaa !29
  %23 = icmp eq i8 %22, 0
  br i1 %23, label %__RV_sstrlen.exit.i, label %.lr.ph.i.i

.lr.ph.i.i:                                       ; preds = %.lr.ph.i.preheader.i, %.lr.ph.i.i
  %.01.i2.i = phi i8* [ %25, %.lr.ph.i.i ], [ %20, %.lr.ph.i.preheader.i ]
  %length.02.i1.i = phi i32 [ %24, %.lr.ph.i.i ], [ 0, %.lr.ph.i.preheader.i ]
  %24 = add nsw i32 %length.02.i1.i, 1
  %25 = getelementptr inbounds i8* %.01.i2.i, i64 1
  %26 = load i8* %25, align 1, !tbaa !29
  %27 = icmp eq i8 %26, 0
  br i1 %27, label %__RV_sstrlen.exit.i.loopexit, label %.lr.ph.i.i

__RV_sstrlen.exit.i.loopexit:                     ; preds = %.lr.ph.i.i
  %phitmp179 = sext i32 %24 to i64
  %phitmp180 = add i64 %phitmp179, 1
  br label %__RV_sstrlen.exit.i

__RV_sstrlen.exit.i:                              ; preds = %__RV_sstrlen.exit.i.loopexit, %.lr.ph.i.preheader.i, %.lr.ph4.i
  %length.0.lcssa.i.i = phi i64 [ 1, %.lr.ph4.i ], [ 1, %.lr.ph.i.preheader.i ], [ %phitmp180, %__RV_sstrlen.exit.i.loopexit ]
  %28 = getelementptr inbounds i8* %20, i64 %length.0.lcssa.i.i
  %29 = call %struct.__RV_pmd* @__RV_pmd_tbl_update_sa(i8** %19, %struct.__RV_stat_node* %.0.i.i, i8* %20, i8* %28) #9
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next.i to i32
  %exitcond = icmp eq i32 %lftr.wideiv, %argc
  br i1 %exitcond, label %__RV_pmd_var_update_argv.exit, label %.lr.ph4.i

__RV_pmd_var_update_argv.exit:                    ; preds = %__RV_sstrlen.exit.i, %__RV_stat_node_create.exit.i
  %30 = bitcast i8** %argv to i8*
  %31 = sext i32 %argc to i64
  %32 = getelementptr inbounds i8** %argv, i64 %31
  %33 = bitcast i8** %32 to i8*
  %34 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %_RV_pmd_argv_103147866650000, %struct.__RV_stat_node* %.0.i.i, i32 0, i8* %30, i8* %33) #9
  %35 = icmp slt i32 %argc, 4
  br i1 %35, label %36, label %228

; <label>:36                                      ; preds = %__RV_pmd_var_update_argv.exit
  %37 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %38 = icmp eq %struct.__RV_pmd** %37, null
  br i1 %38, label %39, label %__RV_trie_get_trie_pmd.exit.i

; <label>:39                                      ; preds = %36
  %40 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %41 = icmp eq i8* %40, inttoptr (i64 -1 to i8*)
  br i1 %41, label %42, label %__RV_trie_create.exit.i.i.i

; <label>:42                                      ; preds = %39
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %39
  %43 = bitcast i8* %40 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %43, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %36
  %44 = phi %struct.__RV_pmd** [ %37, %36 ], [ %43, %__RV_trie_create.exit.i.i.i ]
  %45 = getelementptr inbounds %struct.__RV_pmd** %44, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %46 = load %struct.__RV_pmd** %45, align 8, !tbaa !5
  %47 = icmp eq %struct.__RV_pmd* %46, null
  br i1 %47, label %__RV_pmd_tbl_lookup.exit, label %48

; <label>:48                                      ; preds = %__RV_trie_get_trie_pmd.exit.i
  %49 = getelementptr inbounds %struct.__RV_pmd* %46, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %50 = load i8* %49, align 1, !tbaa !10
  %51 = icmp eq i8 %50, 0
  br i1 %51, label %__RV_pmd_tbl_lookup.exit, label %52

; <label>:52                                      ; preds = %48
  %53 = getelementptr inbounds %struct.__RV_pmd* %46, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %__RV_trie_get_trie_pmd.exit.i, %48, %52
  %.0.i.i2 = phi %struct.__RV_pmd* [ %53, %52 ], [ null, %__RV_trie_get_trie_pmd.exit.i ], [ null, %48 ]
  %54 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %55 = call noalias i8* @malloc(i64 32) #9
  %56 = icmp eq i8* %55, null
  br i1 %56, label %__RV_pmd_create.exit, label %57

; <label>:57                                      ; preds = %__RV_pmd_tbl_lookup.exit
  %58 = bitcast i8* %55 to %struct.__RV_pmd*
  %59 = getelementptr inbounds i8* %55, i64 24
  call void @llvm.memset.p0i8.i64(i8* %55, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %59, align 1, !tbaa !10
  br label %__RV_pmd_create.exit

__RV_pmd_create.exit:                             ; preds = %__RV_pmd_tbl_lookup.exit, %57
  %.0.i.i3 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit ], [ %58, %57 ]
  %60 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i3, %struct.__RV_stat_node* %54, i32 2, i8* getelementptr inbounds ([30 x i8]* @.str30, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str30, i64 1, i64 0)) #9
  %61 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %62 = icmp eq %struct.__RV_pmd** %61, null
  br i1 %62, label %63, label %__RV_trie_get_trie_pmd.exit.i5

; <label>:63                                      ; preds = %__RV_pmd_create.exit
  %64 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %65 = icmp eq i8* %64, inttoptr (i64 -1 to i8*)
  br i1 %65, label %66, label %__RV_trie_create.exit.i.i.i4

; <label>:66                                      ; preds = %63
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i4:                     ; preds = %63
  %67 = bitcast i8* %64 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %67, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i5

__RV_trie_get_trie_pmd.exit.i5:                   ; preds = %__RV_trie_create.exit.i.i.i4, %__RV_pmd_create.exit
  %68 = phi %struct.__RV_pmd** [ %61, %__RV_pmd_create.exit ], [ %67, %__RV_trie_create.exit.i.i.i4 ]
  %69 = ptrtoint i8** %argv to i64
  %70 = lshr i64 %69, 25
  %71 = and i64 %70, 8388607
  %72 = lshr i64 %69, 3
  %73 = and i64 %72, 4194303
  %74 = getelementptr inbounds %struct.__RV_pmd** %68, i64 %71
  %75 = load %struct.__RV_pmd** %74, align 8, !tbaa !5
  %76 = icmp eq %struct.__RV_pmd* %75, null
  br i1 %76, label %__RV_pmd_tbl_lookup.exit7, label %77

; <label>:77                                      ; preds = %__RV_trie_get_trie_pmd.exit.i5
  %78 = getelementptr inbounds %struct.__RV_pmd* %75, i64 %73, i32 3
  %79 = load i8* %78, align 1, !tbaa !10
  %80 = icmp eq i8 %79, 0
  br i1 %80, label %__RV_pmd_tbl_lookup.exit7, label %81

; <label>:81                                      ; preds = %77
  %82 = getelementptr inbounds %struct.__RV_pmd* %75, i64 %73
  br label %__RV_pmd_tbl_lookup.exit7

__RV_pmd_tbl_lookup.exit7:                        ; preds = %__RV_trie_get_trie_pmd.exit.i5, %77, %81
  %.0.i.i6 = phi %struct.__RV_pmd* [ %82, %81 ], [ null, %__RV_trie_get_trie_pmd.exit.i5 ], [ null, %77 ]
  %83 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %84 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i8* %30, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str32, i64 0, i64 0), i32 55, i32 60, i8* getelementptr inbounds ([8 x i8]* @.str33, i64 0, i64 0)) #9
  %85 = load i8** %argv, align 8, !tbaa !5
  %86 = getelementptr inbounds [3 x i8]* %is_string.i, i64 0, i64 0
  call void @llvm.lifetime.start(i64 3, i8* %86) #9
  call void @llvm.memset.p0i8.i64(i8* %86, i8 0, i64 3, i32 1, i1 false) #9
  br label %.outer.outer.i

.outer.outer.i:                                   ; preds = %115, %__RV_pmd_tbl_lookup.exit7
  %p.0.ph.ph.i = phi i8* [ getelementptr inbounds ([30 x i8]* @.str30, i64 0, i64 0), %__RV_pmd_tbl_lookup.exit7 ], [ %116, %115 ]
  %fmt_cnt.0.ph.ph.i = phi i8 [ 0, %__RV_pmd_tbl_lookup.exit7 ], [ %117, %115 ]
  %i.0.ph.ph.i = phi i8 [ 2, %__RV_pmd_tbl_lookup.exit7 ], [ %i.1.i, %115 ]
  br label %.outer.i

.outer.i:                                         ; preds = %97, %.outer.outer.i
  %p.0.ph.i = phi i8* [ %98, %97 ], [ %p.0.ph.ph.i, %.outer.outer.i ]
  %fmt_cnt.0.ph.i = phi i8 [ %99, %97 ], [ %fmt_cnt.0.ph.ph.i, %.outer.outer.i ]
  br label %.backedge15.i

.backedge15.i:                                    ; preds = %.thread9.i, %91, %.outer.i
  %p.0.i = phi i8* [ %p.0.ph.i, %.outer.i ], [ %92, %91 ], [ %.pre27.i, %.thread9.i ]
  %87 = load i8* %p.0.i, align 1, !tbaa !29
  switch i8 %87, label %.thread9.i [
    i8 0, label %.critedge.i
    i8 37, label %88
  ]

; <label>:88                                      ; preds = %.backedge15.i
  %89 = getelementptr inbounds i8* %p.0.i, i64 1
  %90 = load i8* %89, align 1, !tbaa !29
  switch i8 %90, label %.preheader.i [
    i8 37, label %91
    i8 42, label %93
  ]

; <label>:91                                      ; preds = %88
  %92 = getelementptr inbounds i8* %p.0.i, i64 2
  br label %.backedge15.i

; <label>:93                                      ; preds = %88
  %94 = getelementptr inbounds i8* %p.0.i, i64 2
  %95 = load i8* %94, align 1, !tbaa !29
  %96 = icmp eq i8 %95, 100
  br i1 %96, label %97, label %.preheader.i

; <label>:97                                      ; preds = %93
  %98 = getelementptr inbounds i8* %p.0.i, i64 3
  %99 = add i8 %fmt_cnt.0.ph.i, 2
  br label %.outer.i

.preheader.i:                                     ; preds = %88, %93, %.backedge.i
  %100 = phi i8 [ %.pre.i, %.backedge.i ], [ %90, %88 ], [ 42, %93 ]
  %p.1.i = phi i8* [ %101, %.backedge.i ], [ %p.0.i, %93 ], [ %p.0.i, %88 ]
  %101 = getelementptr inbounds i8* %p.1.i, i64 1
  %.off.i = add i8 %100, -48
  %102 = icmp ult i8 %.off.i, 10
  br i1 %102, label %.backedge.i, label %103

.backedge.i:                                      ; preds = %103, %103, %.preheader.i
  %.phi.trans.insert.i = getelementptr inbounds i8* %p.1.i, i64 2
  %.pre.i = load i8* %.phi.trans.insert.i, align 1, !tbaa !29
  br label %.preheader.i

; <label>:103                                     ; preds = %.preheader.i
  switch i8 %100, label %108 [
    i8 46, label %.backedge.i
    i8 42, label %.backedge.i
    i8 115, label %104
  ]

; <label>:104                                     ; preds = %103
  %105 = add i8 %i.0.ph.ph.i, 1
  %106 = zext i8 %i.0.ph.ph.i to i64
  %107 = getelementptr inbounds [3 x i8]* %is_string.i, i64 0, i64 %106
  store i8 1, i8* %107, align 1, !tbaa !29
  br label %115

; <label>:108                                     ; preds = %103
  %109 = icmp eq i8 %100, 91
  %110 = add i8 %i.0.ph.ph.i, 1
  %111 = zext i8 %i.0.ph.ph.i to i64
  %112 = getelementptr inbounds [3 x i8]* %is_string.i, i64 0, i64 %111
  br i1 %109, label %113, label %114

; <label>:113                                     ; preds = %108
  store i8 1, i8* %112, align 1, !tbaa !29
  br label %115

; <label>:114                                     ; preds = %108
  store i8 0, i8* %112, align 1, !tbaa !29
  br label %115

; <label>:115                                     ; preds = %114, %113, %104
  %i.1.i = phi i8 [ %105, %104 ], [ %110, %113 ], [ %110, %114 ]
  %116 = getelementptr inbounds i8* %p.1.i, i64 2
  %117 = add i8 %fmt_cnt.0.ph.i, 1
  br label %.outer.outer.i

.thread9.i:                                       ; preds = %.backedge15.i
  %.pre27.i = getelementptr inbounds i8* %p.0.i, i64 1
  br label %.backedge15.i

.critedge.i:                                      ; preds = %.backedge15.i
  %118 = icmp ugt i8 %fmt_cnt.0.ph.i, 1
  br i1 %118, label %119, label %125

; <label>:119                                     ; preds = %.critedge.i
  %120 = zext i8 %fmt_cnt.0.ph.i to i32
  %121 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %122 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %121) #11
  %123 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %124 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %123, i8* getelementptr inbounds ([164 x i8]* @.str67, i64 0, i64 0), i32 %120) #11
  br label %125

; <label>:125                                     ; preds = %119, %.critedge.i
  %126 = bitcast %struct._IO_FILE* %83 to i8*
  %127 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i2, i8* %126, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %128 = ptrtoint i8* %p.0.i to i64
  %129 = add i64 %128, add (i64 sub (i64 0, i64 ptrtoint ([30 x i8]* @.str30 to i64)), i64 1)
  %130 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i3, i8* getelementptr inbounds ([30 x i8]* @.str30, i64 0, i64 0), i64 %129, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 55, i32 21, i8* getelementptr inbounds ([33 x i8]* @.str68, i64 0, i64 0)) #9
  %131 = getelementptr inbounds [3 x i8]* %is_string.i, i64 0, i64 2
  %132 = load i8* %131, align 1, !tbaa !29
  %133 = icmp eq i8 %132, 1
  %134 = icmp ne i8* %85, null
  %or.cond.i = and i1 %133, %134
  br i1 %or.cond.i, label %.lr.ph.i.preheader.i8, label %142

.lr.ph.i.preheader.i8:                            ; preds = %125
  %135 = load i8* %85, align 1, !tbaa !29
  %136 = icmp eq i8 %135, 0
  br i1 %136, label %__RV_sstrlen.exit.i10, label %.lr.ph.i.i9

.lr.ph.i.i9:                                      ; preds = %.lr.ph.i.preheader.i8, %.lr.ph.i.i9
  %.01.i11.i = phi i8* [ %138, %.lr.ph.i.i9 ], [ %85, %.lr.ph.i.preheader.i8 ]
  %length.02.i10.i = phi i32 [ %137, %.lr.ph.i.i9 ], [ 0, %.lr.ph.i.preheader.i8 ]
  %137 = add nsw i32 %length.02.i10.i, 1
  %138 = getelementptr inbounds i8* %.01.i11.i, i64 1
  %139 = load i8* %138, align 1, !tbaa !29
  %140 = icmp eq i8 %139, 0
  br i1 %140, label %__RV_sstrlen.exit.i10.loopexit, label %.lr.ph.i.i9

__RV_sstrlen.exit.i10.loopexit:                   ; preds = %.lr.ph.i.i9
  %phitmp = add i32 %length.02.i10.i, 2
  %phitmp178 = sext i32 %phitmp to i64
  br label %__RV_sstrlen.exit.i10

__RV_sstrlen.exit.i10:                            ; preds = %__RV_sstrlen.exit.i10.loopexit, %.lr.ph.i.preheader.i8
  %length.02.i.lcssa.i = phi i64 [ 1, %.lr.ph.i.preheader.i8 ], [ %phitmp178, %__RV_sstrlen.exit.i10.loopexit ]
  %141 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i6, i8* %85, i64 %length.02.i.lcssa.i, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 55, i32 55, i8* getelementptr inbounds ([8 x i8]* @.str33, i64 0, i64 0)) #9
  br label %142

; <label>:142                                     ; preds = %__RV_sstrlen.exit.i10, %125
  %143 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %83, i8* getelementptr inbounds ([30 x i8]* @.str30, i64 0, i64 0), i8* %85) #11
  %144 = icmp eq %struct.__RV_pmd* %.0.i.i2, null
  br i1 %144, label %__RV_pmd_free_null_ptr.exit4.i, label %145

; <label>:145                                     ; preds = %142
  %146 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 3
  %147 = load i8* %146, align 1, !tbaa !10
  %148 = icmp eq i8 %147, 2
  br i1 %148, label %149, label %__RV_pmd_free_null_ptr.exit4.i

; <label>:149                                     ; preds = %145
  %150 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 2
  %151 = load %struct.__RV_stat_node** %150, align 8, !tbaa !12
  %152 = icmp eq %struct.__RV_stat_node* %151, null
  br i1 %152, label %__RV_pmd_free.exit.i3.i, label %153

; <label>:153                                     ; preds = %149
  %154 = getelementptr inbounds %struct.__RV_stat_node* %151, i64 0, i32 1
  %155 = load i64* %154, align 8, !tbaa !7
  switch i64 %155, label %156 [
    i64 0, label %__RV_pmd_free.exit.i3.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i2.i
  ]

; <label>:156                                     ; preds = %153
  %157 = add i64 %155, -1
  store i64 %157, i64* %154, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i3.i

__RV_stat_node_dec.exit.i.i.i2.i:                 ; preds = %153
  %158 = getelementptr inbounds %struct.__RV_stat_node* %151, i64 0, i32 0
  %159 = load i32* %158, align 4, !tbaa !9
  %160 = icmp eq i32 %159, 4
  %161 = bitcast %struct.__RV_stat_node* %151 to i8*
  call void @free(i8* %161) #9
  br i1 %160, label %162, label %__RV_pmd_free.exit.i3.i

; <label>:162                                     ; preds = %__RV_stat_node_dec.exit.i.i.i2.i
  %163 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %164 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 0
  %165 = load i8** %164, align 8, !tbaa !13
  %166 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 1
  %167 = load i8** %166, align 8, !tbaa !14
  %168 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %163, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %165, i8* %167) #11
  %169 = load i64* @__RV_error_count, align 8, !tbaa !1
  %170 = add i64 %169, 1
  store i64 %170, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i3.i

__RV_pmd_free.exit.i3.i:                          ; preds = %162, %__RV_stat_node_dec.exit.i.i.i2.i, %156, %153, %149
  %171 = bitcast %struct.__RV_pmd* %.0.i.i2 to i8*
  call void @free(i8* %171) #9
  br label %__RV_pmd_free_null_ptr.exit4.i

__RV_pmd_free_null_ptr.exit4.i:                   ; preds = %__RV_pmd_free.exit.i3.i, %145, %142
  %172 = icmp eq %struct.__RV_pmd* %.0.i.i3, null
  br i1 %172, label %__RV_pmd_free_null_ptr.exit7.i, label %173

; <label>:173                                     ; preds = %__RV_pmd_free_null_ptr.exit4.i
  %174 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i3, i64 0, i32 3
  %175 = load i8* %174, align 1, !tbaa !10
  %176 = icmp eq i8 %175, 2
  br i1 %176, label %177, label %__RV_pmd_free_null_ptr.exit7.i

; <label>:177                                     ; preds = %173
  %178 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i3, i64 0, i32 2
  %179 = load %struct.__RV_stat_node** %178, align 8, !tbaa !12
  %180 = icmp eq %struct.__RV_stat_node* %179, null
  br i1 %180, label %__RV_pmd_free.exit.i6.i, label %181

; <label>:181                                     ; preds = %177
  %182 = getelementptr inbounds %struct.__RV_stat_node* %179, i64 0, i32 1
  %183 = load i64* %182, align 8, !tbaa !7
  switch i64 %183, label %184 [
    i64 0, label %__RV_pmd_free.exit.i6.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i5.i
  ]

; <label>:184                                     ; preds = %181
  %185 = add i64 %183, -1
  store i64 %185, i64* %182, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i6.i

__RV_stat_node_dec.exit.i.i.i5.i:                 ; preds = %181
  %186 = getelementptr inbounds %struct.__RV_stat_node* %179, i64 0, i32 0
  %187 = load i32* %186, align 4, !tbaa !9
  %188 = icmp eq i32 %187, 4
  %189 = bitcast %struct.__RV_stat_node* %179 to i8*
  call void @free(i8* %189) #9
  br i1 %188, label %190, label %__RV_pmd_free.exit.i6.i

; <label>:190                                     ; preds = %__RV_stat_node_dec.exit.i.i.i5.i
  %191 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %192 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i3, i64 0, i32 0
  %193 = load i8** %192, align 8, !tbaa !13
  %194 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i3, i64 0, i32 1
  %195 = load i8** %194, align 8, !tbaa !14
  %196 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %191, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %193, i8* %195) #11
  %197 = load i64* @__RV_error_count, align 8, !tbaa !1
  %198 = add i64 %197, 1
  store i64 %198, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i6.i

__RV_pmd_free.exit.i6.i:                          ; preds = %190, %__RV_stat_node_dec.exit.i.i.i5.i, %184, %181, %177
  %199 = bitcast %struct.__RV_pmd* %.0.i.i3 to i8*
  call void @free(i8* %199) #9
  br label %__RV_pmd_free_null_ptr.exit7.i

__RV_pmd_free_null_ptr.exit7.i:                   ; preds = %__RV_pmd_free.exit.i6.i, %173, %__RV_pmd_free_null_ptr.exit4.i
  %200 = icmp eq %struct.__RV_pmd* %.0.i.i6, null
  br i1 %200, label %_RV_fprintf_103147866650896.exit, label %201

; <label>:201                                     ; preds = %__RV_pmd_free_null_ptr.exit7.i
  %202 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i6, i64 0, i32 3
  %203 = load i8* %202, align 1, !tbaa !10
  %204 = icmp eq i8 %203, 2
  br i1 %204, label %205, label %_RV_fprintf_103147866650896.exit

; <label>:205                                     ; preds = %201
  %206 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i6, i64 0, i32 2
  %207 = load %struct.__RV_stat_node** %206, align 8, !tbaa !12
  %208 = icmp eq %struct.__RV_stat_node* %207, null
  br i1 %208, label %__RV_pmd_free.exit.i.i, label %209

; <label>:209                                     ; preds = %205
  %210 = getelementptr inbounds %struct.__RV_stat_node* %207, i64 0, i32 1
  %211 = load i64* %210, align 8, !tbaa !7
  switch i64 %211, label %212 [
    i64 0, label %__RV_pmd_free.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i
  ]

; <label>:212                                     ; preds = %209
  %213 = add i64 %211, -1
  store i64 %213, i64* %210, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i

__RV_stat_node_dec.exit.i.i.i.i:                  ; preds = %209
  %214 = getelementptr inbounds %struct.__RV_stat_node* %207, i64 0, i32 0
  %215 = load i32* %214, align 4, !tbaa !9
  %216 = icmp eq i32 %215, 4
  %217 = bitcast %struct.__RV_stat_node* %207 to i8*
  call void @free(i8* %217) #9
  br i1 %216, label %218, label %__RV_pmd_free.exit.i.i

; <label>:218                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i
  %219 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %220 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i6, i64 0, i32 0
  %221 = load i8** %220, align 8, !tbaa !13
  %222 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i6, i64 0, i32 1
  %223 = load i8** %222, align 8, !tbaa !14
  %224 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %219, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %221, i8* %223) #11
  %225 = load i64* @__RV_error_count, align 8, !tbaa !1
  %226 = add i64 %225, 1
  store i64 %226, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i

__RV_pmd_free.exit.i.i:                           ; preds = %218, %__RV_stat_node_dec.exit.i.i.i.i, %212, %209, %205
  %227 = bitcast %struct.__RV_pmd* %.0.i.i6 to i8*
  call void @free(i8* %227) #9
  br label %_RV_fprintf_103147866650896.exit

; <label>:228                                     ; preds = %__RV_pmd_var_update_argv.exit
  %229 = getelementptr inbounds i8** %argv, i64 1
  %230 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %231 = icmp eq %struct.__RV_pmd** %230, null
  br i1 %231, label %232, label %__RV_trie_get_trie_pmd.exit.i12

; <label>:232                                     ; preds = %228
  %233 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %234 = icmp eq i8* %233, inttoptr (i64 -1 to i8*)
  br i1 %234, label %235, label %__RV_trie_create.exit.i.i.i11

; <label>:235                                     ; preds = %232
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i11:                    ; preds = %232
  %236 = bitcast i8* %233 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %236, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i12

__RV_trie_get_trie_pmd.exit.i12:                  ; preds = %__RV_trie_create.exit.i.i.i11, %228
  %237 = phi %struct.__RV_pmd** [ %230, %228 ], [ %236, %__RV_trie_create.exit.i.i.i11 ]
  %238 = ptrtoint i8** %229 to i64
  %239 = lshr i64 %238, 25
  %240 = and i64 %239, 8388607
  %241 = lshr i64 %238, 3
  %242 = and i64 %241, 4194303
  %243 = getelementptr inbounds %struct.__RV_pmd** %237, i64 %240
  %244 = load %struct.__RV_pmd** %243, align 8, !tbaa !5
  %245 = icmp eq %struct.__RV_pmd* %244, null
  br i1 %245, label %__RV_pmd_tbl_lookup.exit14, label %246

; <label>:246                                     ; preds = %__RV_trie_get_trie_pmd.exit.i12
  %247 = getelementptr inbounds %struct.__RV_pmd* %244, i64 %242, i32 3
  %248 = load i8* %247, align 1, !tbaa !10
  %249 = icmp eq i8 %248, 0
  br i1 %249, label %__RV_pmd_tbl_lookup.exit14, label %250

; <label>:250                                     ; preds = %246
  %251 = getelementptr inbounds %struct.__RV_pmd* %244, i64 %242
  br label %__RV_pmd_tbl_lookup.exit14

__RV_pmd_tbl_lookup.exit14:                       ; preds = %__RV_trie_get_trie_pmd.exit.i12, %246, %250
  %.0.i.i13 = phi %struct.__RV_pmd* [ %251, %250 ], [ null, %__RV_trie_get_trie_pmd.exit.i12 ], [ null, %246 ]
  %252 = bitcast i8** %229 to i8*
  %253 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i8* %252, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str32, i64 0, i64 0), i32 59, i32 29, i8* getelementptr inbounds ([8 x i8]* @.str34, i64 0, i64 0)) #9
  %254 = load i8** %229, align 8, !tbaa !5
  %255 = call i32 @_RV_atoi(%struct.__RV_pmd* %.0.i.i13, i8* %254, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str35, i64 0, i64 0), i32 59, i32 24, i8* getelementptr inbounds ([8 x i8]* @.str34, i64 0, i64 0))
  %256 = getelementptr inbounds i8** %argv, i64 2
  %257 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %258 = icmp eq %struct.__RV_pmd** %257, null
  br i1 %258, label %259, label %__RV_trie_get_trie_pmd.exit.i16

; <label>:259                                     ; preds = %__RV_pmd_tbl_lookup.exit14
  %260 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %261 = icmp eq i8* %260, inttoptr (i64 -1 to i8*)
  br i1 %261, label %262, label %__RV_trie_create.exit.i.i.i15

; <label>:262                                     ; preds = %259
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i15:                    ; preds = %259
  %263 = bitcast i8* %260 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %263, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i16

__RV_trie_get_trie_pmd.exit.i16:                  ; preds = %__RV_trie_create.exit.i.i.i15, %__RV_pmd_tbl_lookup.exit14
  %264 = phi %struct.__RV_pmd** [ %257, %__RV_pmd_tbl_lookup.exit14 ], [ %263, %__RV_trie_create.exit.i.i.i15 ]
  %265 = ptrtoint i8** %256 to i64
  %266 = lshr i64 %265, 25
  %267 = and i64 %266, 8388607
  %268 = lshr i64 %265, 3
  %269 = and i64 %268, 4194303
  %270 = getelementptr inbounds %struct.__RV_pmd** %264, i64 %267
  %271 = load %struct.__RV_pmd** %270, align 8, !tbaa !5
  %272 = icmp eq %struct.__RV_pmd* %271, null
  br i1 %272, label %__RV_pmd_tbl_lookup.exit18, label %273

; <label>:273                                     ; preds = %__RV_trie_get_trie_pmd.exit.i16
  %274 = getelementptr inbounds %struct.__RV_pmd* %271, i64 %269, i32 3
  %275 = load i8* %274, align 1, !tbaa !10
  %276 = icmp eq i8 %275, 0
  br i1 %276, label %__RV_pmd_tbl_lookup.exit18, label %277

; <label>:277                                     ; preds = %273
  %278 = getelementptr inbounds %struct.__RV_pmd* %271, i64 %269
  br label %__RV_pmd_tbl_lookup.exit18

__RV_pmd_tbl_lookup.exit18:                       ; preds = %__RV_trie_get_trie_pmd.exit.i16, %273, %277
  %.0.i.i17 = phi %struct.__RV_pmd* [ %278, %277 ], [ null, %__RV_trie_get_trie_pmd.exit.i16 ], [ null, %273 ]
  %279 = bitcast i8** %256 to i8*
  %280 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i8* %279, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str32, i64 0, i64 0), i32 60, i32 26, i8* getelementptr inbounds ([8 x i8]* @.str36, i64 0, i64 0)) #9
  %281 = load i8** %256, align 8, !tbaa !5
  %282 = call i32 @_RV_atoi(%struct.__RV_pmd* %.0.i.i17, i8* %281, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str35, i64 0, i64 0), i32 60, i32 21, i8* getelementptr inbounds ([8 x i8]* @.str36, i64 0, i64 0))
  %283 = getelementptr inbounds i8** %argv, i64 3
  %284 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %285 = icmp eq %struct.__RV_pmd** %284, null
  br i1 %285, label %286, label %__RV_trie_get_trie_pmd.exit.i20

; <label>:286                                     ; preds = %__RV_pmd_tbl_lookup.exit18
  %287 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %288 = icmp eq i8* %287, inttoptr (i64 -1 to i8*)
  br i1 %288, label %289, label %__RV_trie_create.exit.i.i.i19

; <label>:289                                     ; preds = %286
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i19:                    ; preds = %286
  %290 = bitcast i8* %287 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %290, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i20

__RV_trie_get_trie_pmd.exit.i20:                  ; preds = %__RV_trie_create.exit.i.i.i19, %__RV_pmd_tbl_lookup.exit18
  %291 = phi %struct.__RV_pmd** [ %284, %__RV_pmd_tbl_lookup.exit18 ], [ %290, %__RV_trie_create.exit.i.i.i19 ]
  %292 = ptrtoint i8** %283 to i64
  %293 = lshr i64 %292, 25
  %294 = and i64 %293, 8388607
  %295 = lshr i64 %292, 3
  %296 = and i64 %295, 4194303
  %297 = getelementptr inbounds %struct.__RV_pmd** %291, i64 %294
  %298 = load %struct.__RV_pmd** %297, align 8, !tbaa !5
  %299 = icmp eq %struct.__RV_pmd* %298, null
  br i1 %299, label %__RV_pmd_tbl_lookup.exit22, label %300

; <label>:300                                     ; preds = %__RV_trie_get_trie_pmd.exit.i20
  %301 = getelementptr inbounds %struct.__RV_pmd* %298, i64 %296, i32 3
  %302 = load i8* %301, align 1, !tbaa !10
  %303 = icmp eq i8 %302, 0
  br i1 %303, label %__RV_pmd_tbl_lookup.exit22, label %304

; <label>:304                                     ; preds = %300
  %305 = getelementptr inbounds %struct.__RV_pmd* %298, i64 %296
  br label %__RV_pmd_tbl_lookup.exit22

__RV_pmd_tbl_lookup.exit22:                       ; preds = %__RV_trie_get_trie_pmd.exit.i20, %300, %304
  %.0.i.i21 = phi %struct.__RV_pmd* [ %305, %304 ], [ null, %__RV_trie_get_trie_pmd.exit.i20 ], [ null, %300 ]
  %306 = bitcast i8** %283 to i8*
  %307 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i8* %306, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str32, i64 0, i64 0), i32 61, i32 21, i8* getelementptr inbounds ([8 x i8]* @.str37, i64 0, i64 0)) #9
  %308 = load i8** %283, align 8, !tbaa !5
  %309 = call i32 @_RV_atoi(%struct.__RV_pmd* %.0.i.i21, i8* %308, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str35, i64 0, i64 0), i32 61, i32 16, i8* getelementptr inbounds ([8 x i8]* @.str37, i64 0, i64 0))
  %310 = sext i32 %309 to i64
  %311 = shl nsw i64 %310, 3
  %312 = mul i64 %311, %310
  %313 = call i8* @_RV_malloc(%struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 %312)
  %314 = bitcast i8* %313 to double*
  %315 = call i8* @_RV_malloc(%struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 %312)
  %316 = bitcast i8* %315 to double*
  %317 = icmp ne i8* %313, null
  %318 = icmp ne i8* %315, null
  %or.cond = and i1 %317, %318
  br i1 %or.cond, label %434, label %319

; <label>:319                                     ; preds = %__RV_pmd_tbl_lookup.exit22
  %320 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %321 = icmp eq %struct.__RV_pmd** %320, null
  br i1 %321, label %322, label %__RV_trie_get_trie_pmd.exit.i24

; <label>:322                                     ; preds = %319
  %323 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %324 = icmp eq i8* %323, inttoptr (i64 -1 to i8*)
  br i1 %324, label %325, label %__RV_trie_create.exit.i.i.i23

; <label>:325                                     ; preds = %322
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i23:                    ; preds = %322
  %326 = bitcast i8* %323 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %326, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i24

__RV_trie_get_trie_pmd.exit.i24:                  ; preds = %__RV_trie_create.exit.i.i.i23, %319
  %327 = phi %struct.__RV_pmd** [ %320, %319 ], [ %326, %__RV_trie_create.exit.i.i.i23 ]
  %328 = getelementptr inbounds %struct.__RV_pmd** %327, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %329 = load %struct.__RV_pmd** %328, align 8, !tbaa !5
  %330 = icmp eq %struct.__RV_pmd* %329, null
  br i1 %330, label %__RV_pmd_tbl_lookup.exit26, label %331

; <label>:331                                     ; preds = %__RV_trie_get_trie_pmd.exit.i24
  %332 = getelementptr inbounds %struct.__RV_pmd* %329, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %333 = load i8* %332, align 1, !tbaa !10
  %334 = icmp eq i8 %333, 0
  br i1 %334, label %__RV_pmd_tbl_lookup.exit26, label %335

; <label>:335                                     ; preds = %331
  %336 = getelementptr inbounds %struct.__RV_pmd* %329, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit26

__RV_pmd_tbl_lookup.exit26:                       ; preds = %__RV_trie_get_trie_pmd.exit.i24, %331, %335
  %.0.i.i25 = phi %struct.__RV_pmd* [ %336, %335 ], [ null, %__RV_trie_get_trie_pmd.exit.i24 ], [ null, %331 ]
  %337 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %338 = call noalias i8* @malloc(i64 32) #9
  %339 = icmp eq i8* %338, null
  br i1 %339, label %__RV_pmd_create.exit28, label %340

; <label>:340                                     ; preds = %__RV_pmd_tbl_lookup.exit26
  %341 = bitcast i8* %338 to %struct.__RV_pmd*
  %342 = getelementptr inbounds i8* %338, i64 24
  call void @llvm.memset.p0i8.i64(i8* %338, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %342, align 1, !tbaa !10
  br label %__RV_pmd_create.exit28

__RV_pmd_create.exit28:                           ; preds = %__RV_pmd_tbl_lookup.exit26, %340
  %.0.i.i27 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit26 ], [ %341, %340 ]
  %343 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i27, %struct.__RV_stat_node* %337, i32 2, i8* getelementptr inbounds ([19 x i8]* @.str38, i64 0, i64 0), i8* getelementptr inbounds ([19 x i8]* @.str38, i64 1, i64 0)) #9
  %344 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  br label %.outer.i31

.outer.i31:                                       ; preds = %362, %355, %__RV_pmd_create.exit28
  %p.0.ph.i29 = phi i8* [ getelementptr inbounds ([19 x i8]* @.str38, i64 0, i64 0), %__RV_pmd_create.exit28 ], [ %356, %355 ], [ %363, %362 ]
  %fmt_cnt.0.ph.i30 = phi i8 [ 0, %__RV_pmd_create.exit28 ], [ %357, %355 ], [ %364, %362 ]
  br label %.backedge6.i

.backedge6.i:                                     ; preds = %.thread5.i, %349, %.outer.i31
  %p.0.i32 = phi i8* [ %p.0.ph.i29, %.outer.i31 ], [ %350, %349 ], [ %.pre14.i, %.thread5.i ]
  %345 = load i8* %p.0.i32, align 1, !tbaa !29
  switch i8 %345, label %.thread5.i [
    i8 0, label %.critedge.i39
    i8 37, label %346
  ]

; <label>:346                                     ; preds = %.backedge6.i
  %347 = getelementptr inbounds i8* %p.0.i32, i64 1
  %348 = load i8* %347, align 1, !tbaa !29
  switch i8 %348, label %.preheader.i35 [
    i8 37, label %349
    i8 42, label %351
  ]

; <label>:349                                     ; preds = %346
  %350 = getelementptr inbounds i8* %p.0.i32, i64 2
  br label %.backedge6.i

; <label>:351                                     ; preds = %346
  %352 = getelementptr inbounds i8* %p.0.i32, i64 2
  %353 = load i8* %352, align 1, !tbaa !29
  %354 = icmp eq i8 %353, 100
  br i1 %354, label %355, label %.preheader.i35

; <label>:355                                     ; preds = %351
  %356 = getelementptr inbounds i8* %p.0.i32, i64 3
  %357 = add i8 %fmt_cnt.0.ph.i30, 2
  br label %.outer.i31

.preheader.i35:                                   ; preds = %351, %346, %.backedge.i38
  %358 = phi i8 [ %.pre.i37, %.backedge.i38 ], [ 42, %351 ], [ %348, %346 ]
  %p.1.i33 = phi i8* [ %359, %.backedge.i38 ], [ %p.0.i32, %346 ], [ %p.0.i32, %351 ]
  %359 = getelementptr inbounds i8* %p.1.i33, i64 1
  %.off.i34 = add i8 %358, -48
  %360 = icmp ult i8 %.off.i34, 10
  br i1 %360, label %.backedge.i38, label %361

.backedge.i38:                                    ; preds = %361, %361, %.preheader.i35
  %.phi.trans.insert.i36 = getelementptr inbounds i8* %p.1.i33, i64 2
  %.pre.i37 = load i8* %.phi.trans.insert.i36, align 1, !tbaa !29
  br label %.preheader.i35

; <label>:361                                     ; preds = %.preheader.i35
  switch i8 %358, label %362 [
    i8 46, label %.backedge.i38
    i8 42, label %.backedge.i38
  ]

; <label>:362                                     ; preds = %361
  %363 = getelementptr inbounds i8* %p.1.i33, i64 2
  %364 = add i8 %fmt_cnt.0.ph.i30, 1
  br label %.outer.i31

.thread5.i:                                       ; preds = %.backedge6.i
  %.pre14.i = getelementptr inbounds i8* %p.0.i32, i64 1
  br label %.backedge6.i

.critedge.i39:                                    ; preds = %.backedge6.i
  %365 = icmp eq i8 %fmt_cnt.0.ph.i30, 0
  br i1 %365, label %371, label %366

; <label>:366                                     ; preds = %.critedge.i39
  %367 = zext i8 %fmt_cnt.0.ph.i30 to i32
  %368 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %344) #11
  %369 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %370 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %369, i8* getelementptr inbounds ([152 x i8]* @.str65, i64 0, i64 0), i32 %367) #11
  br label %371

; <label>:371                                     ; preds = %366, %.critedge.i39
  %372 = bitcast %struct._IO_FILE* %344 to i8*
  %373 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i25, i8* %372, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %374 = ptrtoint i8* %p.0.i32 to i64
  %375 = add i64 %374, add (i64 sub (i64 0, i64 ptrtoint ([19 x i8]* @.str38 to i64)), i64 1)
  %376 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i27, i8* getelementptr inbounds ([19 x i8]* @.str38, i64 0, i64 0), i64 %375, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 67, i32 21, i8* getelementptr inbounds ([22 x i8]* @.str66, i64 0, i64 0)) #9
  %377 = call i64 @fwrite(i8* getelementptr inbounds ([19 x i8]* @.str38, i64 0, i64 0), i64 18, i64 1, %struct._IO_FILE* %344) #11
  %378 = icmp eq %struct.__RV_pmd* %.0.i.i25, null
  br i1 %378, label %__RV_pmd_free_null_ptr.exit.i, label %379

; <label>:379                                     ; preds = %371
  %380 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i25, i64 0, i32 3
  %381 = load i8* %380, align 1, !tbaa !10
  %382 = icmp eq i8 %381, 2
  br i1 %382, label %383, label %__RV_pmd_free_null_ptr.exit.i

; <label>:383                                     ; preds = %379
  %384 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i25, i64 0, i32 2
  %385 = load %struct.__RV_stat_node** %384, align 8, !tbaa !12
  %386 = icmp eq %struct.__RV_stat_node* %385, null
  br i1 %386, label %__RV_pmd_free.exit.i.i41, label %387

; <label>:387                                     ; preds = %383
  %388 = getelementptr inbounds %struct.__RV_stat_node* %385, i64 0, i32 1
  %389 = load i64* %388, align 8, !tbaa !7
  switch i64 %389, label %390 [
    i64 0, label %__RV_pmd_free.exit.i.i41
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i40
  ]

; <label>:390                                     ; preds = %387
  %391 = add i64 %389, -1
  store i64 %391, i64* %388, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i41

__RV_stat_node_dec.exit.i.i.i.i40:                ; preds = %387
  %392 = getelementptr inbounds %struct.__RV_stat_node* %385, i64 0, i32 0
  %393 = load i32* %392, align 4, !tbaa !9
  %394 = icmp eq i32 %393, 4
  %395 = bitcast %struct.__RV_stat_node* %385 to i8*
  call void @free(i8* %395) #9
  br i1 %394, label %396, label %__RV_pmd_free.exit.i.i41

; <label>:396                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i40
  %397 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %398 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i25, i64 0, i32 0
  %399 = load i8** %398, align 8, !tbaa !13
  %400 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i25, i64 0, i32 1
  %401 = load i8** %400, align 8, !tbaa !14
  %402 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %397, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %399, i8* %401) #11
  %403 = load i64* @__RV_error_count, align 8, !tbaa !1
  %404 = add i64 %403, 1
  store i64 %404, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i41

__RV_pmd_free.exit.i.i41:                         ; preds = %396, %__RV_stat_node_dec.exit.i.i.i.i40, %390, %387, %383
  %405 = bitcast %struct.__RV_pmd* %.0.i.i25 to i8*
  call void @free(i8* %405) #9
  br label %__RV_pmd_free_null_ptr.exit.i

__RV_pmd_free_null_ptr.exit.i:                    ; preds = %__RV_pmd_free.exit.i.i41, %379, %371
  %406 = icmp eq %struct.__RV_pmd* %.0.i.i27, null
  br i1 %406, label %_RV_fprintf_103147866654128.exit, label %407

; <label>:407                                     ; preds = %__RV_pmd_free_null_ptr.exit.i
  %408 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i27, i64 0, i32 3
  %409 = load i8* %408, align 1, !tbaa !10
  %410 = icmp eq i8 %409, 2
  br i1 %410, label %411, label %_RV_fprintf_103147866654128.exit

; <label>:411                                     ; preds = %407
  %412 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i27, i64 0, i32 2
  %413 = load %struct.__RV_stat_node** %412, align 8, !tbaa !12
  %414 = icmp eq %struct.__RV_stat_node* %413, null
  br i1 %414, label %__RV_pmd_free.exit.i2.i, label %415

; <label>:415                                     ; preds = %411
  %416 = getelementptr inbounds %struct.__RV_stat_node* %413, i64 0, i32 1
  %417 = load i64* %416, align 8, !tbaa !7
  switch i64 %417, label %418 [
    i64 0, label %__RV_pmd_free.exit.i2.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1.i
  ]

; <label>:418                                     ; preds = %415
  %419 = add i64 %417, -1
  store i64 %419, i64* %416, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2.i

__RV_stat_node_dec.exit.i.i.i1.i:                 ; preds = %415
  %420 = getelementptr inbounds %struct.__RV_stat_node* %413, i64 0, i32 0
  %421 = load i32* %420, align 4, !tbaa !9
  %422 = icmp eq i32 %421, 4
  %423 = bitcast %struct.__RV_stat_node* %413 to i8*
  call void @free(i8* %423) #9
  br i1 %422, label %424, label %__RV_pmd_free.exit.i2.i

; <label>:424                                     ; preds = %__RV_stat_node_dec.exit.i.i.i1.i
  %425 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %426 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i27, i64 0, i32 0
  %427 = load i8** %426, align 8, !tbaa !13
  %428 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i27, i64 0, i32 1
  %429 = load i8** %428, align 8, !tbaa !14
  %430 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %425, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %427, i8* %429) #11
  %431 = load i64* @__RV_error_count, align 8, !tbaa !1
  %432 = add i64 %431, 1
  store i64 %432, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2.i

__RV_pmd_free.exit.i2.i:                          ; preds = %424, %__RV_stat_node_dec.exit.i.i.i1.i, %418, %415, %411
  %433 = bitcast %struct.__RV_pmd* %.0.i.i27 to i8*
  call void @free(i8* %433) #9
  br label %_RV_fprintf_103147866654128.exit

_RV_fprintf_103147866654128.exit:                 ; preds = %__RV_pmd_free_null_ptr.exit.i, %407, %__RV_pmd_free.exit.i2.i
  call void @_RV_free(%struct.__RV_pmd* %_RV_pmd_A_103147866652472, i8* %313, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str39, i64 0, i64 0), i32 68, i32 10, i8* getelementptr inbounds ([2 x i8]* @.str40, i64 0, i64 0))
  call void @_RV_free(%struct.__RV_pmd* %_RV_pmd_B_103147866653112, i8* %315, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str39, i64 0, i64 0), i32 69, i32 10, i8* getelementptr inbounds ([2 x i8]* @.str41, i64 0, i64 0))
  br label %_RV_fprintf_103147866650896.exit

; <label>:434                                     ; preds = %__RV_pmd_tbl_lookup.exit22
  %435 = call %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* bitcast (void (i32, double*, double*)* @init_array to void ()*), i8 zeroext 2) #9
  %436 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %437 = icmp eq %struct.__RV_hashtbl* %436, null
  br i1 %437, label %438, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i

; <label>:438                                     ; preds = %434
  %439 = call noalias i8* @malloc(i64 32) #9
  %440 = bitcast i8* %439 to %struct.__RV_hashtbl*
  %441 = icmp eq i8* %439, null
  br i1 %441, label %__RV_fmd_pmd_cp_pmd.exit.thread, label %442

; <label>:442                                     ; preds = %438
  %443 = call noalias i8* @malloc(i64 8192) #9
  %444 = bitcast i8* %443 to i8**
  %445 = bitcast i8* %439 to i8***
  store i8** %444, i8*** %445, align 8, !tbaa !24
  %446 = icmp eq i8* %443, null
  br i1 %446, label %447, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i

; <label>:447                                     ; preds = %442
  call void @free(i8* %439) #9
  br label %__RV_fmd_pmd_cp_pmd.exit.thread

__RV_fmd_pmd_cp_pmd.exit.thread:                  ; preds = %438, %447
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %514

__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i:          ; preds = %442
  call void @llvm.memset.p0i8.i64(i8* %443, i8 0, i64 8192, i32 8, i1 false) #9
  %448 = getelementptr inbounds i8* %439, i64 8
  %449 = bitcast i8* %448 to i64*
  store i64 1024, i64* %449, align 8, !tbaa !26
  %450 = getelementptr inbounds i8* %439, i64 16
  call void @llvm.memset.p0i8.i64(i8* %450, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %440, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i:   ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i, %434
  %451 = phi %struct.__RV_hashtbl* [ %440, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i ], [ %436, %434 ]
  %452 = getelementptr inbounds %struct.__RV_hashtbl* %451, i64 0, i32 1
  %453 = load i64* %452, align 8, !tbaa !26
  %454 = add i64 %453, -1
  %455 = and i64 %454, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 4))
  %456 = getelementptr inbounds %struct.__RV_hashtbl* %451, i64 0, i32 0
  %457 = load i8*** %456, align 8, !tbaa !24
  %458 = getelementptr inbounds i8** %457, i64 %455
  %459 = load i8** %458, align 8
  %460 = icmp eq i8* %459, null
  br i1 %460, label %__RV_fmd_pmd_cp_pmd.exit, label %.lr.ph.i.preheader.i.i.i.i

.lr.ph.i.preheader.i.i.i.i:                       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i
  %461 = bitcast i8* %459 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i.i

; <label>:462                                     ; preds = %.lr.ph.i.i.i.i.i
  %463 = getelementptr inbounds %struct.__RV_fmd* %465, i64 0, i32 3
  %cur.0.i.i.i.i.i = load %struct.__RV_fmd** %463, align 8
  %464 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i.i, null
  br i1 %464, label %__RV_fmd_pmd_cp_pmd.exit, label %.lr.ph.i.i.i.i.i

.lr.ph.i.i.i.i.i:                                 ; preds = %462, %.lr.ph.i.preheader.i.i.i.i
  %465 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i.i, %462 ], [ %461, %.lr.ph.i.preheader.i.i.i.i ]
  %466 = getelementptr inbounds %struct.__RV_fmd* %465, i64 0, i32 2
  %467 = load void ()** %466, align 8, !tbaa !22
  %468 = icmp ult void ()* %467, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  br i1 %468, label %462, label %__RV_list_find_fmd_ref.exit.i.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i.i:              ; preds = %.lr.ph.i.i.i.i.i
  %469 = icmp ne void ()* %467, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  %470 = icmp eq %struct.__RV_fmd* %465, null
  %or.cond.i.i = or i1 %469, %470
  br i1 %or.cond.i.i, label %__RV_fmd_pmd_cp_pmd.exit, label %471

; <label>:471                                     ; preds = %__RV_list_find_fmd_ref.exit.i.i.i.i
  %472 = getelementptr inbounds %struct.__RV_fmd* %465, i64 0, i32 0
  %473 = load %struct.__RV_fmd_pmd** %472, align 8, !tbaa !19
  %474 = icmp eq %struct.__RV_fmd_pmd* %473, null
  br i1 %474, label %__RV_fmd_pmd_cp_pmd.exit, label %475

; <label>:475                                     ; preds = %471
  %476 = getelementptr inbounds %struct.__RV_fmd* %465, i64 0, i32 1
  %477 = load i8* %476, align 1, !tbaa !21
  %478 = icmp eq i8 %477, 0
  br i1 %478, label %__RV_fmd_pmd_cp_pmd.exit, label %479

; <label>:479                                     ; preds = %475
  %480 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %481 = load %struct.__RV_stat_node** %480, align 16, !tbaa !12
  %482 = getelementptr inbounds %struct.__RV_fmd_pmd* %473, i64 0, i32 2
  %483 = load %struct.__RV_stat_node** %482, align 8, !tbaa !15
  %484 = icmp eq %struct.__RV_stat_node* %483, %481
  br i1 %484, label %__RV_fmd_pmd_c_snda.exit.i, label %485

; <label>:485                                     ; preds = %479
  %486 = icmp eq %struct.__RV_stat_node* %483, null
  br i1 %486, label %__RV_fmd_pmd_dc_snda.exit.i2.i, label %487

; <label>:487                                     ; preds = %485
  %488 = getelementptr inbounds %struct.__RV_stat_node* %483, i64 0, i32 1
  %489 = load i64* %488, align 8, !tbaa !7
  switch i64 %489, label %490 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2.i
    i64 1, label %__RV_stat_node_dec.exit.i.i1.i
  ]

; <label>:490                                     ; preds = %487
  %491 = add i64 %489, -1
  store i64 %491, i64* %488, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i

__RV_stat_node_dec.exit.i.i1.i:                   ; preds = %487
  %492 = getelementptr inbounds %struct.__RV_stat_node* %483, i64 0, i32 0
  %493 = load i32* %492, align 4, !tbaa !9
  %494 = icmp eq i32 %493, 4
  %495 = bitcast %struct.__RV_stat_node* %483 to i8*
  call void @free(i8* %495) #9
  br i1 %494, label %496, label %__RV_fmd_pmd_dc_snda.exit.i2.i

; <label>:496                                     ; preds = %__RV_stat_node_dec.exit.i.i1.i
  %497 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %498 = getelementptr inbounds %struct.__RV_fmd_pmd* %473, i64 0, i32 0
  %499 = load i8** %498, align 8, !tbaa !17
  %500 = getelementptr inbounds %struct.__RV_fmd_pmd* %473, i64 0, i32 1
  %501 = load i8** %500, align 8, !tbaa !18
  %502 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %497, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %499, i8* %501) #11
  %503 = load i64* @__RV_error_count, align 8, !tbaa !1
  %504 = add i64 %503, 1
  store i64 %504, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i

__RV_fmd_pmd_dc_snda.exit.i2.i:                   ; preds = %496, %__RV_stat_node_dec.exit.i.i1.i, %490, %487, %485
  store %struct.__RV_stat_node* %481, %struct.__RV_stat_node** %482, align 8, !tbaa !15
  %505 = icmp eq %struct.__RV_stat_node* %481, null
  br i1 %505, label %__RV_fmd_pmd_c_snda.exit.i, label %506

; <label>:506                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i2.i
  %507 = getelementptr inbounds %struct.__RV_stat_node* %481, i64 0, i32 1
  %508 = load i64* %507, align 8, !tbaa !7
  %509 = add i64 %508, 1
  store i64 %509, i64* %507, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit.i

__RV_fmd_pmd_c_snda.exit.i:                       ; preds = %506, %__RV_fmd_pmd_dc_snda.exit.i2.i, %479
  %510 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866652472 to <2 x i8*>*
  %511 = load <2 x i8*>* %510, align 16, !tbaa !5
  %512 = bitcast %struct.__RV_fmd_pmd* %473 to <2 x i8*>*
  store <2 x i8*> %511, <2 x i8*>* %512, align 8, !tbaa !5
  %.pr.pre = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit

__RV_fmd_pmd_cp_pmd.exit:                         ; preds = %462, %475, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i, %__RV_list_find_fmd_ref.exit.i.i.i.i, %471, %__RV_fmd_pmd_c_snda.exit.i
  %.pr = phi %struct.__RV_hashtbl* [ %451, %475 ], [ %451, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i ], [ %451, %__RV_list_find_fmd_ref.exit.i.i.i.i ], [ %451, %471 ], [ %.pr.pre, %__RV_fmd_pmd_c_snda.exit.i ], [ %451, %462 ]
  %513 = icmp eq %struct.__RV_hashtbl* %.pr, null
  br i1 %513, label %514, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i

; <label>:514                                     ; preds = %__RV_fmd_pmd_cp_pmd.exit.thread, %__RV_fmd_pmd_cp_pmd.exit
  %515 = call noalias i8* @malloc(i64 32) #9
  %516 = bitcast i8* %515 to %struct.__RV_hashtbl*
  %517 = icmp eq i8* %515, null
  br i1 %517, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i, label %518

; <label>:518                                     ; preds = %514
  %519 = call noalias i8* @malloc(i64 8192) #9
  %520 = bitcast i8* %519 to i8**
  %521 = bitcast i8* %515 to i8***
  store i8** %520, i8*** %521, align 8, !tbaa !24
  %522 = icmp eq i8* %519, null
  br i1 %522, label %523, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i

; <label>:523                                     ; preds = %518
  call void @free(i8* %515) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i: ; preds = %523, %514
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit119

__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i:         ; preds = %518
  call void @llvm.memset.p0i8.i64(i8* %519, i8 0, i64 8192, i32 8, i1 false) #9
  %524 = getelementptr inbounds i8* %515, i64 8
  %525 = bitcast i8* %524 to i64*
  store i64 1024, i64* %525, align 8, !tbaa !26
  %526 = getelementptr inbounds i8* %515, i64 16
  call void @llvm.memset.p0i8.i64(i8* %526, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %516, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i:  ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i, %__RV_fmd_pmd_cp_pmd.exit
  %527 = phi %struct.__RV_hashtbl* [ %516, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i ], [ %.pr, %__RV_fmd_pmd_cp_pmd.exit ]
  %528 = getelementptr inbounds %struct.__RV_hashtbl* %527, i64 0, i32 1
  %529 = load i64* %528, align 8, !tbaa !26
  %530 = add i64 %529, -1
  %531 = and i64 %530, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 4))
  %532 = getelementptr inbounds %struct.__RV_hashtbl* %527, i64 0, i32 0
  %533 = load i8*** %532, align 8, !tbaa !24
  %534 = getelementptr inbounds i8** %533, i64 %531
  %535 = load i8** %534, align 8
  %536 = icmp eq i8* %535, null
  br i1 %536, label %__RV_fmd_pmd_cp_pmd.exit119, label %.lr.ph.i.preheader.i.i.i4.i

.lr.ph.i.preheader.i.i.i4.i:                      ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i
  %537 = bitcast i8* %535 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i6.i

; <label>:538                                     ; preds = %.lr.ph.i.i.i.i6.i
  %539 = getelementptr inbounds %struct.__RV_fmd* %541, i64 0, i32 3
  %cur.0.i.i.i.i5.i = load %struct.__RV_fmd** %539, align 8
  %540 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i5.i, null
  br i1 %540, label %__RV_fmd_pmd_cp_pmd.exit119, label %.lr.ph.i.i.i.i6.i

.lr.ph.i.i.i.i6.i:                                ; preds = %538, %.lr.ph.i.preheader.i.i.i4.i
  %541 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i5.i, %538 ], [ %537, %.lr.ph.i.preheader.i.i.i4.i ]
  %542 = getelementptr inbounds %struct.__RV_fmd* %541, i64 0, i32 2
  %543 = load void ()** %542, align 8, !tbaa !22
  %544 = icmp ult void ()* %543, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  br i1 %544, label %538, label %__RV_list_find_fmd_ref.exit.i.i.i8.i

__RV_list_find_fmd_ref.exit.i.i.i8.i:             ; preds = %.lr.ph.i.i.i.i6.i
  %545 = icmp ne void ()* %543, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  %546 = icmp eq %struct.__RV_fmd* %541, null
  %or.cond.i7.i = or i1 %545, %546
  br i1 %or.cond.i7.i, label %__RV_fmd_pmd_cp_pmd.exit119, label %547

; <label>:547                                     ; preds = %__RV_list_find_fmd_ref.exit.i.i.i8.i
  %548 = getelementptr inbounds %struct.__RV_fmd* %541, i64 0, i32 0
  %549 = load %struct.__RV_fmd_pmd** %548, align 8, !tbaa !19
  %550 = icmp eq %struct.__RV_fmd_pmd* %549, null
  br i1 %550, label %__RV_fmd_pmd_cp_pmd.exit119, label %551

; <label>:551                                     ; preds = %547
  %552 = getelementptr inbounds %struct.__RV_fmd* %541, i64 0, i32 1
  %553 = load i8* %552, align 1, !tbaa !21
  %554 = icmp ult i8 %553, 2
  %555 = getelementptr inbounds %struct.__RV_fmd_pmd* %549, i64 1
  br i1 %554, label %__RV_fmd_pmd_cp_pmd.exit119, label %556

; <label>:556                                     ; preds = %551
  %557 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 2
  %558 = load %struct.__RV_stat_node** %557, align 16, !tbaa !12
  %559 = getelementptr inbounds %struct.__RV_fmd_pmd* %549, i64 1, i32 2
  %560 = load %struct.__RV_stat_node** %559, align 8, !tbaa !15
  %561 = icmp eq %struct.__RV_stat_node* %560, %558
  br i1 %561, label %__RV_fmd_pmd_c_snda.exit.i118, label %562

; <label>:562                                     ; preds = %556
  %563 = icmp eq %struct.__RV_stat_node* %560, null
  br i1 %563, label %__RV_fmd_pmd_dc_snda.exit.i2.i117, label %564

; <label>:564                                     ; preds = %562
  %565 = getelementptr inbounds %struct.__RV_stat_node* %560, i64 0, i32 1
  %566 = load i64* %565, align 8, !tbaa !7
  switch i64 %566, label %567 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2.i117
    i64 1, label %__RV_stat_node_dec.exit.i.i1.i116
  ]

; <label>:567                                     ; preds = %564
  %568 = add i64 %566, -1
  store i64 %568, i64* %565, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i117

__RV_stat_node_dec.exit.i.i1.i116:                ; preds = %564
  %569 = getelementptr inbounds %struct.__RV_stat_node* %560, i64 0, i32 0
  %570 = load i32* %569, align 4, !tbaa !9
  %571 = icmp eq i32 %570, 4
  %572 = bitcast %struct.__RV_stat_node* %560 to i8*
  call void @free(i8* %572) #9
  br i1 %571, label %573, label %__RV_fmd_pmd_dc_snda.exit.i2.i117

; <label>:573                                     ; preds = %__RV_stat_node_dec.exit.i.i1.i116
  %574 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %575 = getelementptr inbounds %struct.__RV_fmd_pmd* %555, i64 0, i32 0
  %576 = load i8** %575, align 8, !tbaa !17
  %577 = getelementptr inbounds %struct.__RV_fmd_pmd* %549, i64 1, i32 1
  %578 = load i8** %577, align 8, !tbaa !18
  %579 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %574, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %576, i8* %578) #11
  %580 = load i64* @__RV_error_count, align 8, !tbaa !1
  %581 = add i64 %580, 1
  store i64 %581, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i117

__RV_fmd_pmd_dc_snda.exit.i2.i117:                ; preds = %573, %__RV_stat_node_dec.exit.i.i1.i116, %567, %564, %562
  store %struct.__RV_stat_node* %558, %struct.__RV_stat_node** %559, align 8, !tbaa !15
  %582 = icmp eq %struct.__RV_stat_node* %558, null
  br i1 %582, label %__RV_fmd_pmd_c_snda.exit.i118, label %583

; <label>:583                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i2.i117
  %584 = getelementptr inbounds %struct.__RV_stat_node* %558, i64 0, i32 1
  %585 = load i64* %584, align 8, !tbaa !7
  %586 = add i64 %585, 1
  store i64 %586, i64* %584, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit.i118

__RV_fmd_pmd_c_snda.exit.i118:                    ; preds = %583, %__RV_fmd_pmd_dc_snda.exit.i2.i117, %556
  %587 = bitcast %struct.__RV_pmd* %_RV_pmd_B_103147866653112 to <2 x i8*>*
  %588 = load <2 x i8*>* %587, align 16, !tbaa !5
  %589 = bitcast %struct.__RV_fmd_pmd* %555 to <2 x i8*>*
  store <2 x i8*> %588, <2 x i8*>* %589, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit119

__RV_fmd_pmd_cp_pmd.exit119:                      ; preds = %538, %551, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i, %__RV_list_find_fmd_ref.exit.i.i.i8.i, %547, %__RV_fmd_pmd_c_snda.exit.i118
  call void @init_array(i32 %309, double* %314, double* %316) #9
  call void @__RV_fmd_tbl_remove(void ()* bitcast (void (i32, double*, double*)* @init_array to void ()*)) #9
  %590 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 3
  %591 = load i8* %590, align 8, !tbaa !10
  %592 = icmp eq i8 %591, 2
  br i1 %592, label %593, label %__RV_pmd_free_null_ptr.exit.i44

; <label>:593                                     ; preds = %__RV_fmd_pmd_cp_pmd.exit119
  %594 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %595 = load %struct.__RV_stat_node** %594, align 16, !tbaa !12
  %596 = icmp eq %struct.__RV_stat_node* %595, null
  br i1 %596, label %__RV_pmd_free.exit.i.i43, label %597

; <label>:597                                     ; preds = %593
  %598 = getelementptr inbounds %struct.__RV_stat_node* %595, i64 0, i32 1
  %599 = load i64* %598, align 8, !tbaa !7
  switch i64 %599, label %600 [
    i64 0, label %__RV_pmd_free.exit.i.i43
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i42
  ]

; <label>:600                                     ; preds = %597
  %601 = add i64 %599, -1
  store i64 %601, i64* %598, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i43

__RV_stat_node_dec.exit.i.i.i.i42:                ; preds = %597
  %602 = getelementptr inbounds %struct.__RV_stat_node* %595, i64 0, i32 0
  %603 = load i32* %602, align 4, !tbaa !9
  %604 = icmp eq i32 %603, 4
  %605 = bitcast %struct.__RV_stat_node* %595 to i8*
  call void @free(i8* %605) #9
  br i1 %604, label %606, label %__RV_pmd_free.exit.i.i43

; <label>:606                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i42
  %607 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %608 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 0
  %609 = load i8** %608, align 16, !tbaa !13
  %610 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 1
  %611 = load i8** %610, align 8, !tbaa !14
  %612 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %607, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %609, i8* %611) #11
  %613 = load i64* @__RV_error_count, align 8, !tbaa !1
  %614 = add i64 %613, 1
  store i64 %614, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i43

__RV_pmd_free.exit.i.i43:                         ; preds = %606, %__RV_stat_node_dec.exit.i.i.i.i42, %600, %597, %593
  call void @free(i8* %9) #9
  br label %__RV_pmd_free_null_ptr.exit.i44

__RV_pmd_free_null_ptr.exit.i44:                  ; preds = %__RV_pmd_free.exit.i.i43, %__RV_fmd_pmd_cp_pmd.exit119
  %615 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 3
  %616 = load i8* %615, align 8, !tbaa !10
  %617 = icmp eq i8 %616, 2
  br i1 %617, label %618, label %_RV_init_array.exit

; <label>:618                                     ; preds = %__RV_pmd_free_null_ptr.exit.i44
  %619 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 2
  %620 = load %struct.__RV_stat_node** %619, align 16, !tbaa !12
  %621 = icmp eq %struct.__RV_stat_node* %620, null
  br i1 %621, label %__RV_pmd_free.exit.i12.i, label %622

; <label>:622                                     ; preds = %618
  %623 = getelementptr inbounds %struct.__RV_stat_node* %620, i64 0, i32 1
  %624 = load i64* %623, align 8, !tbaa !7
  switch i64 %624, label %625 [
    i64 0, label %__RV_pmd_free.exit.i12.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i11.i
  ]

; <label>:625                                     ; preds = %622
  %626 = add i64 %624, -1
  store i64 %626, i64* %623, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i12.i

__RV_stat_node_dec.exit.i.i.i11.i:                ; preds = %622
  %627 = getelementptr inbounds %struct.__RV_stat_node* %620, i64 0, i32 0
  %628 = load i32* %627, align 4, !tbaa !9
  %629 = icmp eq i32 %628, 4
  %630 = bitcast %struct.__RV_stat_node* %620 to i8*
  call void @free(i8* %630) #9
  br i1 %629, label %631, label %__RV_pmd_free.exit.i12.i

; <label>:631                                     ; preds = %__RV_stat_node_dec.exit.i.i.i11.i
  %632 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %633 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 0
  %634 = load i8** %633, align 16, !tbaa !13
  %635 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 1
  %636 = load i8** %635, align 8, !tbaa !14
  %637 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %632, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %634, i8* %636) #11
  %638 = load i64* @__RV_error_count, align 8, !tbaa !1
  %639 = add i64 %638, 1
  store i64 %639, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i12.i

__RV_pmd_free.exit.i12.i:                         ; preds = %631, %__RV_stat_node_dec.exit.i.i.i11.i, %625, %622, %618
  call void @free(i8* %10) #9
  br label %_RV_init_array.exit

_RV_init_array.exit:                              ; preds = %__RV_pmd_free_null_ptr.exit.i44, %__RV_pmd_free.exit.i12.i
  %640 = call %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*), i8 zeroext 2) #9
  %641 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %642 = icmp eq %struct.__RV_hashtbl* %641, null
  br i1 %642, label %643, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47

; <label>:643                                     ; preds = %_RV_init_array.exit
  %644 = call noalias i8* @malloc(i64 32) #9
  %645 = bitcast i8* %644 to %struct.__RV_hashtbl*
  %646 = icmp eq i8* %644, null
  br i1 %646, label %__RV_fmd_pmd_cp_pmd.exit123.thread, label %647

; <label>:647                                     ; preds = %643
  %648 = call noalias i8* @malloc(i64 8192) #9
  %649 = bitcast i8* %648 to i8**
  %650 = bitcast i8* %644 to i8***
  store i8** %649, i8*** %650, align 8, !tbaa !24
  %651 = icmp eq i8* %648, null
  br i1 %651, label %652, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i46

; <label>:652                                     ; preds = %647
  call void @free(i8* %644) #9
  br label %__RV_fmd_pmd_cp_pmd.exit123.thread

__RV_fmd_pmd_cp_pmd.exit123.thread:               ; preds = %643, %652
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %719

__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i46:        ; preds = %647
  call void @llvm.memset.p0i8.i64(i8* %648, i8 0, i64 8192, i32 8, i1 false) #9
  %653 = getelementptr inbounds i8* %644, i64 8
  %654 = bitcast i8* %653 to i64*
  store i64 1024, i64* %654, align 8, !tbaa !26
  %655 = getelementptr inbounds i8* %644, i64 16
  call void @llvm.memset.p0i8.i64(i8* %655, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %645, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47: ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i46, %_RV_init_array.exit
  %656 = phi %struct.__RV_hashtbl* [ %645, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i46 ], [ %641, %_RV_init_array.exit ]
  %657 = getelementptr inbounds %struct.__RV_hashtbl* %656, i64 0, i32 1
  %658 = load i64* %657, align 8, !tbaa !26
  %659 = add i64 %658, -1
  %660 = and i64 %659, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 4))
  %661 = getelementptr inbounds %struct.__RV_hashtbl* %656, i64 0, i32 0
  %662 = load i8*** %661, align 8, !tbaa !24
  %663 = getelementptr inbounds i8** %662, i64 %660
  %664 = load i8** %663, align 8
  %665 = icmp eq i8* %664, null
  br i1 %665, label %__RV_fmd_pmd_cp_pmd.exit123, label %.lr.ph.i.preheader.i.i.i.i48

.lr.ph.i.preheader.i.i.i.i48:                     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47
  %666 = bitcast i8* %664 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i.i50

; <label>:667                                     ; preds = %.lr.ph.i.i.i.i.i50
  %668 = getelementptr inbounds %struct.__RV_fmd* %670, i64 0, i32 3
  %cur.0.i.i.i.i.i49 = load %struct.__RV_fmd** %668, align 8
  %669 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i.i49, null
  br i1 %669, label %__RV_fmd_pmd_cp_pmd.exit123, label %.lr.ph.i.i.i.i.i50

.lr.ph.i.i.i.i.i50:                               ; preds = %667, %.lr.ph.i.preheader.i.i.i.i48
  %670 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i.i49, %667 ], [ %666, %.lr.ph.i.preheader.i.i.i.i48 ]
  %671 = getelementptr inbounds %struct.__RV_fmd* %670, i64 0, i32 2
  %672 = load void ()** %671, align 8, !tbaa !22
  %673 = icmp ult void ()* %672, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  br i1 %673, label %667, label %__RV_list_find_fmd_ref.exit.i.i.i.i52

__RV_list_find_fmd_ref.exit.i.i.i.i52:            ; preds = %.lr.ph.i.i.i.i.i50
  %674 = icmp ne void ()* %672, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  %675 = icmp eq %struct.__RV_fmd* %670, null
  %or.cond.i.i51 = or i1 %674, %675
  br i1 %or.cond.i.i51, label %__RV_fmd_pmd_cp_pmd.exit123, label %676

; <label>:676                                     ; preds = %__RV_list_find_fmd_ref.exit.i.i.i.i52
  %677 = getelementptr inbounds %struct.__RV_fmd* %670, i64 0, i32 0
  %678 = load %struct.__RV_fmd_pmd** %677, align 8, !tbaa !19
  %679 = icmp eq %struct.__RV_fmd_pmd* %678, null
  br i1 %679, label %__RV_fmd_pmd_cp_pmd.exit123, label %680

; <label>:680                                     ; preds = %676
  %681 = getelementptr inbounds %struct.__RV_fmd* %670, i64 0, i32 1
  %682 = load i8* %681, align 1, !tbaa !21
  %683 = icmp eq i8 %682, 0
  br i1 %683, label %__RV_fmd_pmd_cp_pmd.exit123, label %684

; <label>:684                                     ; preds = %680
  %685 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %686 = load %struct.__RV_stat_node** %685, align 16, !tbaa !12
  %687 = getelementptr inbounds %struct.__RV_fmd_pmd* %678, i64 0, i32 2
  %688 = load %struct.__RV_stat_node** %687, align 8, !tbaa !15
  %689 = icmp eq %struct.__RV_stat_node* %688, %686
  br i1 %689, label %__RV_fmd_pmd_c_snda.exit.i122, label %690

; <label>:690                                     ; preds = %684
  %691 = icmp eq %struct.__RV_stat_node* %688, null
  br i1 %691, label %__RV_fmd_pmd_dc_snda.exit.i2.i121, label %692

; <label>:692                                     ; preds = %690
  %693 = getelementptr inbounds %struct.__RV_stat_node* %688, i64 0, i32 1
  %694 = load i64* %693, align 8, !tbaa !7
  switch i64 %694, label %695 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2.i121
    i64 1, label %__RV_stat_node_dec.exit.i.i1.i120
  ]

; <label>:695                                     ; preds = %692
  %696 = add i64 %694, -1
  store i64 %696, i64* %693, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i121

__RV_stat_node_dec.exit.i.i1.i120:                ; preds = %692
  %697 = getelementptr inbounds %struct.__RV_stat_node* %688, i64 0, i32 0
  %698 = load i32* %697, align 4, !tbaa !9
  %699 = icmp eq i32 %698, 4
  %700 = bitcast %struct.__RV_stat_node* %688 to i8*
  call void @free(i8* %700) #9
  br i1 %699, label %701, label %__RV_fmd_pmd_dc_snda.exit.i2.i121

; <label>:701                                     ; preds = %__RV_stat_node_dec.exit.i.i1.i120
  %702 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %703 = getelementptr inbounds %struct.__RV_fmd_pmd* %678, i64 0, i32 0
  %704 = load i8** %703, align 8, !tbaa !17
  %705 = getelementptr inbounds %struct.__RV_fmd_pmd* %678, i64 0, i32 1
  %706 = load i8** %705, align 8, !tbaa !18
  %707 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %702, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %704, i8* %706) #11
  %708 = load i64* @__RV_error_count, align 8, !tbaa !1
  %709 = add i64 %708, 1
  store i64 %709, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i121

__RV_fmd_pmd_dc_snda.exit.i2.i121:                ; preds = %701, %__RV_stat_node_dec.exit.i.i1.i120, %695, %692, %690
  store %struct.__RV_stat_node* %686, %struct.__RV_stat_node** %687, align 8, !tbaa !15
  %710 = icmp eq %struct.__RV_stat_node* %686, null
  br i1 %710, label %__RV_fmd_pmd_c_snda.exit.i122, label %711

; <label>:711                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i2.i121
  %712 = getelementptr inbounds %struct.__RV_stat_node* %686, i64 0, i32 1
  %713 = load i64* %712, align 8, !tbaa !7
  %714 = add i64 %713, 1
  store i64 %714, i64* %712, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit.i122

__RV_fmd_pmd_c_snda.exit.i122:                    ; preds = %711, %__RV_fmd_pmd_dc_snda.exit.i2.i121, %684
  %715 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866652472 to <2 x i8*>*
  %716 = load <2 x i8*>* %715, align 16, !tbaa !5
  %717 = bitcast %struct.__RV_fmd_pmd* %678 to <2 x i8*>*
  store <2 x i8*> %716, <2 x i8*>* %717, align 8, !tbaa !5
  %.pr132.pre = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit123

__RV_fmd_pmd_cp_pmd.exit123:                      ; preds = %667, %680, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47, %__RV_list_find_fmd_ref.exit.i.i.i.i52, %676, %__RV_fmd_pmd_c_snda.exit.i122
  %.pr132 = phi %struct.__RV_hashtbl* [ %656, %680 ], [ %656, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i47 ], [ %656, %__RV_list_find_fmd_ref.exit.i.i.i.i52 ], [ %656, %676 ], [ %.pr132.pre, %__RV_fmd_pmd_c_snda.exit.i122 ], [ %656, %667 ]
  %718 = icmp eq %struct.__RV_hashtbl* %.pr132, null
  br i1 %718, label %719, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i58

; <label>:719                                     ; preds = %__RV_fmd_pmd_cp_pmd.exit123.thread, %__RV_fmd_pmd_cp_pmd.exit123
  %720 = call noalias i8* @malloc(i64 32) #9
  %721 = bitcast i8* %720 to %struct.__RV_hashtbl*
  %722 = icmp eq i8* %720, null
  br i1 %722, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i56, label %723

; <label>:723                                     ; preds = %719
  %724 = call noalias i8* @malloc(i64 8192) #9
  %725 = bitcast i8* %724 to i8**
  %726 = bitcast i8* %720 to i8***
  store i8** %725, i8*** %726, align 8, !tbaa !24
  %727 = icmp eq i8* %724, null
  br i1 %727, label %728, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i57

; <label>:728                                     ; preds = %723
  call void @free(i8* %720) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i56

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i56: ; preds = %728, %719
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit127

__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i57:       ; preds = %723
  call void @llvm.memset.p0i8.i64(i8* %724, i8 0, i64 8192, i32 8, i1 false) #9
  %729 = getelementptr inbounds i8* %720, i64 8
  %730 = bitcast i8* %729 to i64*
  store i64 1024, i64* %730, align 8, !tbaa !26
  %731 = getelementptr inbounds i8* %720, i64 16
  call void @llvm.memset.p0i8.i64(i8* %731, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %721, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i58

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i58: ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i57, %__RV_fmd_pmd_cp_pmd.exit123
  %732 = phi %struct.__RV_hashtbl* [ %721, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2.i57 ], [ %.pr132, %__RV_fmd_pmd_cp_pmd.exit123 ]
  %733 = getelementptr inbounds %struct.__RV_hashtbl* %732, i64 0, i32 1
  %734 = load i64* %733, align 8, !tbaa !26
  %735 = add i64 %734, -1
  %736 = and i64 %735, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 4))
  %737 = getelementptr inbounds %struct.__RV_hashtbl* %732, i64 0, i32 0
  %738 = load i8*** %737, align 8, !tbaa !24
  %739 = getelementptr inbounds i8** %738, i64 %736
  %740 = load i8** %739, align 8
  %741 = icmp eq i8* %740, null
  br i1 %741, label %__RV_fmd_pmd_cp_pmd.exit127, label %.lr.ph.i.preheader.i.i.i4.i59

.lr.ph.i.preheader.i.i.i4.i59:                    ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i58
  %742 = bitcast i8* %740 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i6.i61

; <label>:743                                     ; preds = %.lr.ph.i.i.i.i6.i61
  %744 = getelementptr inbounds %struct.__RV_fmd* %746, i64 0, i32 3
  %cur.0.i.i.i.i5.i60 = load %struct.__RV_fmd** %744, align 8
  %745 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i5.i60, null
  br i1 %745, label %__RV_fmd_pmd_cp_pmd.exit127, label %.lr.ph.i.i.i.i6.i61

.lr.ph.i.i.i.i6.i61:                              ; preds = %743, %.lr.ph.i.preheader.i.i.i4.i59
  %746 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i5.i60, %743 ], [ %742, %.lr.ph.i.preheader.i.i.i4.i59 ]
  %747 = getelementptr inbounds %struct.__RV_fmd* %746, i64 0, i32 2
  %748 = load void ()** %747, align 8, !tbaa !22
  %749 = icmp ult void ()* %748, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  br i1 %749, label %743, label %__RV_list_find_fmd_ref.exit.i.i.i8.i63

__RV_list_find_fmd_ref.exit.i.i.i8.i63:           ; preds = %.lr.ph.i.i.i.i6.i61
  %750 = icmp ne void ()* %748, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  %751 = icmp eq %struct.__RV_fmd* %746, null
  %or.cond.i7.i62 = or i1 %750, %751
  br i1 %or.cond.i7.i62, label %__RV_fmd_pmd_cp_pmd.exit127, label %752

; <label>:752                                     ; preds = %__RV_list_find_fmd_ref.exit.i.i.i8.i63
  %753 = getelementptr inbounds %struct.__RV_fmd* %746, i64 0, i32 0
  %754 = load %struct.__RV_fmd_pmd** %753, align 8, !tbaa !19
  %755 = icmp eq %struct.__RV_fmd_pmd* %754, null
  br i1 %755, label %__RV_fmd_pmd_cp_pmd.exit127, label %756

; <label>:756                                     ; preds = %752
  %757 = getelementptr inbounds %struct.__RV_fmd* %746, i64 0, i32 1
  %758 = load i8* %757, align 1, !tbaa !21
  %759 = icmp ult i8 %758, 2
  %760 = getelementptr inbounds %struct.__RV_fmd_pmd* %754, i64 1
  br i1 %759, label %__RV_fmd_pmd_cp_pmd.exit127, label %761

; <label>:761                                     ; preds = %756
  %762 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 2
  %763 = load %struct.__RV_stat_node** %762, align 16, !tbaa !12
  %764 = getelementptr inbounds %struct.__RV_fmd_pmd* %754, i64 1, i32 2
  %765 = load %struct.__RV_stat_node** %764, align 8, !tbaa !15
  %766 = icmp eq %struct.__RV_stat_node* %765, %763
  br i1 %766, label %__RV_fmd_pmd_c_snda.exit.i126, label %767

; <label>:767                                     ; preds = %761
  %768 = icmp eq %struct.__RV_stat_node* %765, null
  br i1 %768, label %__RV_fmd_pmd_dc_snda.exit.i2.i125, label %769

; <label>:769                                     ; preds = %767
  %770 = getelementptr inbounds %struct.__RV_stat_node* %765, i64 0, i32 1
  %771 = load i64* %770, align 8, !tbaa !7
  switch i64 %771, label %772 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2.i125
    i64 1, label %__RV_stat_node_dec.exit.i.i1.i124
  ]

; <label>:772                                     ; preds = %769
  %773 = add i64 %771, -1
  store i64 %773, i64* %770, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i125

__RV_stat_node_dec.exit.i.i1.i124:                ; preds = %769
  %774 = getelementptr inbounds %struct.__RV_stat_node* %765, i64 0, i32 0
  %775 = load i32* %774, align 4, !tbaa !9
  %776 = icmp eq i32 %775, 4
  %777 = bitcast %struct.__RV_stat_node* %765 to i8*
  call void @free(i8* %777) #9
  br i1 %776, label %778, label %__RV_fmd_pmd_dc_snda.exit.i2.i125

; <label>:778                                     ; preds = %__RV_stat_node_dec.exit.i.i1.i124
  %779 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %780 = getelementptr inbounds %struct.__RV_fmd_pmd* %760, i64 0, i32 0
  %781 = load i8** %780, align 8, !tbaa !17
  %782 = getelementptr inbounds %struct.__RV_fmd_pmd* %754, i64 1, i32 1
  %783 = load i8** %782, align 8, !tbaa !18
  %784 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %779, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %781, i8* %783) #11
  %785 = load i64* @__RV_error_count, align 8, !tbaa !1
  %786 = add i64 %785, 1
  store i64 %786, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i125

__RV_fmd_pmd_dc_snda.exit.i2.i125:                ; preds = %778, %__RV_stat_node_dec.exit.i.i1.i124, %772, %769, %767
  store %struct.__RV_stat_node* %763, %struct.__RV_stat_node** %764, align 8, !tbaa !15
  %787 = icmp eq %struct.__RV_stat_node* %763, null
  br i1 %787, label %__RV_fmd_pmd_c_snda.exit.i126, label %788

; <label>:788                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i2.i125
  %789 = getelementptr inbounds %struct.__RV_stat_node* %763, i64 0, i32 1
  %790 = load i64* %789, align 8, !tbaa !7
  %791 = add i64 %790, 1
  store i64 %791, i64* %789, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit.i126

__RV_fmd_pmd_c_snda.exit.i126:                    ; preds = %788, %__RV_fmd_pmd_dc_snda.exit.i2.i125, %761
  %792 = bitcast %struct.__RV_pmd* %_RV_pmd_B_103147866653112 to <2 x i8*>*
  %793 = load <2 x i8*>* %792, align 16, !tbaa !5
  %794 = bitcast %struct.__RV_fmd_pmd* %760 to <2 x i8*>*
  store <2 x i8*> %793, <2 x i8*>* %794, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit127

__RV_fmd_pmd_cp_pmd.exit127:                      ; preds = %743, %756, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3.i58, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1.i56, %__RV_list_find_fmd_ref.exit.i.i.i8.i63, %752, %__RV_fmd_pmd_c_snda.exit.i126
  call void @kernel_jacobi_2d_imper(i32 %282, i32 %309, double* %314, double* %316) #9
  call void @__RV_fmd_tbl_remove(void ()* bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)) #9
  %795 = load i8* %590, align 8, !tbaa !10
  %796 = icmp eq i8 %795, 2
  br i1 %796, label %797, label %__RV_pmd_free_null_ptr.exit.i69

; <label>:797                                     ; preds = %__RV_fmd_pmd_cp_pmd.exit127
  %798 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %799 = load %struct.__RV_stat_node** %798, align 16, !tbaa !12
  %800 = icmp eq %struct.__RV_stat_node* %799, null
  br i1 %800, label %__RV_pmd_free.exit.i.i68, label %801

; <label>:801                                     ; preds = %797
  %802 = getelementptr inbounds %struct.__RV_stat_node* %799, i64 0, i32 1
  %803 = load i64* %802, align 8, !tbaa !7
  switch i64 %803, label %804 [
    i64 0, label %__RV_pmd_free.exit.i.i68
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i67
  ]

; <label>:804                                     ; preds = %801
  %805 = add i64 %803, -1
  store i64 %805, i64* %802, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i68

__RV_stat_node_dec.exit.i.i.i.i67:                ; preds = %801
  %806 = getelementptr inbounds %struct.__RV_stat_node* %799, i64 0, i32 0
  %807 = load i32* %806, align 4, !tbaa !9
  %808 = icmp eq i32 %807, 4
  %809 = bitcast %struct.__RV_stat_node* %799 to i8*
  call void @free(i8* %809) #9
  br i1 %808, label %810, label %__RV_pmd_free.exit.i.i68

; <label>:810                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i67
  %811 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %812 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 0
  %813 = load i8** %812, align 16, !tbaa !13
  %814 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 1
  %815 = load i8** %814, align 8, !tbaa !14
  %816 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %811, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %813, i8* %815) #11
  %817 = load i64* @__RV_error_count, align 8, !tbaa !1
  %818 = add i64 %817, 1
  store i64 %818, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i68

__RV_pmd_free.exit.i.i68:                         ; preds = %810, %__RV_stat_node_dec.exit.i.i.i.i67, %804, %801, %797
  call void @free(i8* %9) #9
  br label %__RV_pmd_free_null_ptr.exit.i69

__RV_pmd_free_null_ptr.exit.i69:                  ; preds = %__RV_pmd_free.exit.i.i68, %__RV_fmd_pmd_cp_pmd.exit127
  %819 = load i8* %615, align 8, !tbaa !10
  %820 = icmp eq i8 %819, 2
  br i1 %820, label %821, label %_RV_kernel_jacobi_2d_imper.exit

; <label>:821                                     ; preds = %__RV_pmd_free_null_ptr.exit.i69
  %822 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 2
  %823 = load %struct.__RV_stat_node** %822, align 16, !tbaa !12
  %824 = icmp eq %struct.__RV_stat_node* %823, null
  br i1 %824, label %__RV_pmd_free.exit.i12.i71, label %825

; <label>:825                                     ; preds = %821
  %826 = getelementptr inbounds %struct.__RV_stat_node* %823, i64 0, i32 1
  %827 = load i64* %826, align 8, !tbaa !7
  switch i64 %827, label %828 [
    i64 0, label %__RV_pmd_free.exit.i12.i71
    i64 1, label %__RV_stat_node_dec.exit.i.i.i11.i70
  ]

; <label>:828                                     ; preds = %825
  %829 = add i64 %827, -1
  store i64 %829, i64* %826, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i12.i71

__RV_stat_node_dec.exit.i.i.i11.i70:              ; preds = %825
  %830 = getelementptr inbounds %struct.__RV_stat_node* %823, i64 0, i32 0
  %831 = load i32* %830, align 4, !tbaa !9
  %832 = icmp eq i32 %831, 4
  %833 = bitcast %struct.__RV_stat_node* %823 to i8*
  call void @free(i8* %833) #9
  br i1 %832, label %834, label %__RV_pmd_free.exit.i12.i71

; <label>:834                                     ; preds = %__RV_stat_node_dec.exit.i.i.i11.i70
  %835 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %836 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 0
  %837 = load i8** %836, align 16, !tbaa !13
  %838 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 1
  %839 = load i8** %838, align 8, !tbaa !14
  %840 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %835, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %837, i8* %839) #11
  %841 = load i64* @__RV_error_count, align 8, !tbaa !1
  %842 = add i64 %841, 1
  store i64 %842, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i12.i71

__RV_pmd_free.exit.i12.i71:                       ; preds = %834, %__RV_stat_node_dec.exit.i.i.i11.i70, %828, %825, %821
  call void @free(i8* %10) #9
  br label %_RV_kernel_jacobi_2d_imper.exit

_RV_kernel_jacobi_2d_imper.exit:                  ; preds = %__RV_pmd_free_null_ptr.exit.i69, %__RV_pmd_free.exit.i12.i71
  %843 = icmp eq i32 %255, 1
  br i1 %843, label %844, label %947

; <label>:844                                     ; preds = %_RV_kernel_jacobi_2d_imper.exit
  %845 = call %struct.__RV_fmd* @__RV_fmd_tbl_create(void ()* bitcast (void (i32, double*)* @print_array to void ()*), i8 zeroext 1) #9
  %846 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %847 = icmp eq %struct.__RV_hashtbl* %846, null
  br i1 %847, label %848, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i74

; <label>:848                                     ; preds = %844
  %849 = call noalias i8* @malloc(i64 32) #9
  %850 = bitcast i8* %849 to %struct.__RV_hashtbl*
  %851 = icmp eq i8* %849, null
  br i1 %851, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i.i72, label %852

; <label>:852                                     ; preds = %848
  %853 = call noalias i8* @malloc(i64 8192) #9
  %854 = bitcast i8* %853 to i8**
  %855 = bitcast i8* %849 to i8***
  store i8** %854, i8*** %855, align 8, !tbaa !24
  %856 = icmp eq i8* %853, null
  br i1 %856, label %857, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i73

; <label>:857                                     ; preds = %852
  call void @free(i8* %849) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i.i72

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i.i72: ; preds = %857, %848
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit131

__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i73:        ; preds = %852
  call void @llvm.memset.p0i8.i64(i8* %853, i8 0, i64 8192, i32 8, i1 false) #9
  %858 = getelementptr inbounds i8* %849, i64 8
  %859 = bitcast i8* %858 to i64*
  store i64 1024, i64* %859, align 8, !tbaa !26
  %860 = getelementptr inbounds i8* %849, i64 16
  call void @llvm.memset.p0i8.i64(i8* %860, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %850, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i74

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i74: ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i73, %844
  %861 = phi %struct.__RV_hashtbl* [ %850, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i.i73 ], [ %846, %844 ]
  %862 = getelementptr inbounds %struct.__RV_hashtbl* %861, i64 0, i32 1
  %863 = load i64* %862, align 8, !tbaa !26
  %864 = add i64 %863, -1
  %865 = and i64 %864, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12)), i64 4))
  %866 = getelementptr inbounds %struct.__RV_hashtbl* %861, i64 0, i32 0
  %867 = load i8*** %866, align 8, !tbaa !24
  %868 = getelementptr inbounds i8** %867, i64 %865
  %869 = load i8** %868, align 8
  %870 = icmp eq i8* %869, null
  br i1 %870, label %__RV_fmd_pmd_cp_pmd.exit131, label %.lr.ph.i.preheader.i.i.i.i75

.lr.ph.i.preheader.i.i.i.i75:                     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i74
  %871 = bitcast i8* %869 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i.i77

; <label>:872                                     ; preds = %.lr.ph.i.i.i.i.i77
  %873 = getelementptr inbounds %struct.__RV_fmd* %875, i64 0, i32 3
  %cur.0.i.i.i.i.i76 = load %struct.__RV_fmd** %873, align 8
  %874 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i.i76, null
  br i1 %874, label %__RV_fmd_pmd_cp_pmd.exit131, label %.lr.ph.i.i.i.i.i77

.lr.ph.i.i.i.i.i77:                               ; preds = %872, %.lr.ph.i.preheader.i.i.i.i75
  %875 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i.i76, %872 ], [ %871, %.lr.ph.i.preheader.i.i.i.i75 ]
  %876 = getelementptr inbounds %struct.__RV_fmd* %875, i64 0, i32 2
  %877 = load void ()** %876, align 8, !tbaa !22
  %878 = icmp ult void ()* %877, bitcast (void (i32, double*)* @print_array to void ()*)
  br i1 %878, label %872, label %__RV_list_find_fmd_ref.exit.i.i.i.i79

__RV_list_find_fmd_ref.exit.i.i.i.i79:            ; preds = %.lr.ph.i.i.i.i.i77
  %879 = icmp ne void ()* %877, bitcast (void (i32, double*)* @print_array to void ()*)
  %880 = icmp eq %struct.__RV_fmd* %875, null
  %or.cond.i.i78 = or i1 %879, %880
  br i1 %or.cond.i.i78, label %__RV_fmd_pmd_cp_pmd.exit131, label %881

; <label>:881                                     ; preds = %__RV_list_find_fmd_ref.exit.i.i.i.i79
  %882 = getelementptr inbounds %struct.__RV_fmd* %875, i64 0, i32 0
  %883 = load %struct.__RV_fmd_pmd** %882, align 8, !tbaa !19
  %884 = icmp eq %struct.__RV_fmd_pmd* %883, null
  br i1 %884, label %__RV_fmd_pmd_cp_pmd.exit131, label %885

; <label>:885                                     ; preds = %881
  %886 = getelementptr inbounds %struct.__RV_fmd* %875, i64 0, i32 1
  %887 = load i8* %886, align 1, !tbaa !21
  %888 = icmp eq i8 %887, 0
  br i1 %888, label %__RV_fmd_pmd_cp_pmd.exit131, label %889

; <label>:889                                     ; preds = %885
  %890 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %891 = load %struct.__RV_stat_node** %890, align 16, !tbaa !12
  %892 = getelementptr inbounds %struct.__RV_fmd_pmd* %883, i64 0, i32 2
  %893 = load %struct.__RV_stat_node** %892, align 8, !tbaa !15
  %894 = icmp eq %struct.__RV_stat_node* %893, %891
  br i1 %894, label %__RV_fmd_pmd_c_snda.exit.i130, label %895

; <label>:895                                     ; preds = %889
  %896 = icmp eq %struct.__RV_stat_node* %893, null
  br i1 %896, label %__RV_fmd_pmd_dc_snda.exit.i2.i129, label %897

; <label>:897                                     ; preds = %895
  %898 = getelementptr inbounds %struct.__RV_stat_node* %893, i64 0, i32 1
  %899 = load i64* %898, align 8, !tbaa !7
  switch i64 %899, label %900 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i2.i129
    i64 1, label %__RV_stat_node_dec.exit.i.i1.i128
  ]

; <label>:900                                     ; preds = %897
  %901 = add i64 %899, -1
  store i64 %901, i64* %898, align 8, !tbaa !7
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i129

__RV_stat_node_dec.exit.i.i1.i128:                ; preds = %897
  %902 = getelementptr inbounds %struct.__RV_stat_node* %893, i64 0, i32 0
  %903 = load i32* %902, align 4, !tbaa !9
  %904 = icmp eq i32 %903, 4
  %905 = bitcast %struct.__RV_stat_node* %893 to i8*
  call void @free(i8* %905) #9
  br i1 %904, label %906, label %__RV_fmd_pmd_dc_snda.exit.i2.i129

; <label>:906                                     ; preds = %__RV_stat_node_dec.exit.i.i1.i128
  %907 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %908 = getelementptr inbounds %struct.__RV_fmd_pmd* %883, i64 0, i32 0
  %909 = load i8** %908, align 8, !tbaa !17
  %910 = getelementptr inbounds %struct.__RV_fmd_pmd* %883, i64 0, i32 1
  %911 = load i8** %910, align 8, !tbaa !18
  %912 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %907, i8* getelementptr inbounds ([85 x i8]* @.str7, i64 0, i64 0), i8* %909, i8* %911) #11
  %913 = load i64* @__RV_error_count, align 8, !tbaa !1
  %914 = add i64 %913, 1
  store i64 %914, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_fmd_pmd_dc_snda.exit.i2.i129

__RV_fmd_pmd_dc_snda.exit.i2.i129:                ; preds = %906, %__RV_stat_node_dec.exit.i.i1.i128, %900, %897, %895
  store %struct.__RV_stat_node* %891, %struct.__RV_stat_node** %892, align 8, !tbaa !15
  %915 = icmp eq %struct.__RV_stat_node* %891, null
  br i1 %915, label %__RV_fmd_pmd_c_snda.exit.i130, label %916

; <label>:916                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i2.i129
  %917 = getelementptr inbounds %struct.__RV_stat_node* %891, i64 0, i32 1
  %918 = load i64* %917, align 8, !tbaa !7
  %919 = add i64 %918, 1
  store i64 %919, i64* %917, align 8, !tbaa !7
  br label %__RV_fmd_pmd_c_snda.exit.i130

__RV_fmd_pmd_c_snda.exit.i130:                    ; preds = %916, %__RV_fmd_pmd_dc_snda.exit.i2.i129, %889
  %920 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866652472 to <2 x i8*>*
  %921 = load <2 x i8*>* %920, align 16, !tbaa !5
  %922 = bitcast %struct.__RV_fmd_pmd* %883 to <2 x i8*>*
  store <2 x i8*> %921, <2 x i8*>* %922, align 8, !tbaa !5
  br label %__RV_fmd_pmd_cp_pmd.exit131

__RV_fmd_pmd_cp_pmd.exit131:                      ; preds = %872, %885, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i.i74, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i.i72, %__RV_list_find_fmd_ref.exit.i.i.i.i79, %881, %__RV_fmd_pmd_c_snda.exit.i130
  call void @print_array(i32 %309, double* %314) #9
  call void @__RV_fmd_tbl_remove(void ()* bitcast (void (i32, double*)* @print_array to void ()*)) #9
  %923 = load i8* %590, align 8, !tbaa !10
  %924 = icmp eq i8 %923, 2
  br i1 %924, label %925, label %_RV_print_array.exit

; <label>:925                                     ; preds = %__RV_fmd_pmd_cp_pmd.exit131
  %926 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %927 = load %struct.__RV_stat_node** %926, align 16, !tbaa !12
  %928 = icmp eq %struct.__RV_stat_node* %927, null
  br i1 %928, label %__RV_pmd_free.exit.i.i84, label %929

; <label>:929                                     ; preds = %925
  %930 = getelementptr inbounds %struct.__RV_stat_node* %927, i64 0, i32 1
  %931 = load i64* %930, align 8, !tbaa !7
  switch i64 %931, label %932 [
    i64 0, label %__RV_pmd_free.exit.i.i84
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i83
  ]

; <label>:932                                     ; preds = %929
  %933 = add i64 %931, -1
  store i64 %933, i64* %930, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i84

__RV_stat_node_dec.exit.i.i.i.i83:                ; preds = %929
  %934 = getelementptr inbounds %struct.__RV_stat_node* %927, i64 0, i32 0
  %935 = load i32* %934, align 4, !tbaa !9
  %936 = icmp eq i32 %935, 4
  %937 = bitcast %struct.__RV_stat_node* %927 to i8*
  call void @free(i8* %937) #9
  br i1 %936, label %938, label %__RV_pmd_free.exit.i.i84

; <label>:938                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i83
  %939 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %940 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 0
  %941 = load i8** %940, align 16, !tbaa !13
  %942 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 1
  %943 = load i8** %942, align 8, !tbaa !14
  %944 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %939, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %941, i8* %943) #11
  %945 = load i64* @__RV_error_count, align 8, !tbaa !1
  %946 = add i64 %945, 1
  store i64 %946, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i84

__RV_pmd_free.exit.i.i84:                         ; preds = %938, %__RV_stat_node_dec.exit.i.i.i.i83, %932, %929, %925
  call void @free(i8* %9) #9
  br label %_RV_print_array.exit

; <label>:947                                     ; preds = %_RV_kernel_jacobi_2d_imper.exit
  %948 = icmp sgt i32 %309, 1
  br i1 %948, label %949, label %_RV_print_array.exit

; <label>:949                                     ; preds = %947
  %950 = sdiv i32 %309, 2
  %951 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %952 = icmp eq %struct.__RV_pmd** %951, null
  br i1 %952, label %953, label %__RV_trie_get_trie_pmd.exit.i87

; <label>:953                                     ; preds = %949
  %954 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %955 = icmp eq i8* %954, inttoptr (i64 -1 to i8*)
  br i1 %955, label %956, label %__RV_trie_create.exit.i.i.i86

; <label>:956                                     ; preds = %953
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i86:                    ; preds = %953
  %957 = bitcast i8* %954 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %957, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i87

__RV_trie_get_trie_pmd.exit.i87:                  ; preds = %__RV_trie_create.exit.i.i.i86, %949
  %958 = phi %struct.__RV_pmd** [ %951, %949 ], [ %957, %__RV_trie_create.exit.i.i.i86 ]
  %959 = getelementptr inbounds %struct.__RV_pmd** %958, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %960 = load %struct.__RV_pmd** %959, align 8, !tbaa !5
  %961 = icmp eq %struct.__RV_pmd* %960, null
  br i1 %961, label %__RV_pmd_tbl_lookup.exit89, label %962

; <label>:962                                     ; preds = %__RV_trie_get_trie_pmd.exit.i87
  %963 = getelementptr inbounds %struct.__RV_pmd* %960, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %964 = load i8* %963, align 1, !tbaa !10
  %965 = icmp eq i8 %964, 0
  br i1 %965, label %__RV_pmd_tbl_lookup.exit89, label %966

; <label>:966                                     ; preds = %962
  %967 = getelementptr inbounds %struct.__RV_pmd* %960, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit89

__RV_pmd_tbl_lookup.exit89:                       ; preds = %__RV_trie_get_trie_pmd.exit.i87, %962, %966
  %.0.i.i88 = phi %struct.__RV_pmd* [ %967, %966 ], [ null, %__RV_trie_get_trie_pmd.exit.i87 ], [ null, %962 ]
  %968 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %969 = call noalias i8* @malloc(i64 32) #9
  %970 = icmp eq i8* %969, null
  br i1 %970, label %__RV_pmd_create.exit91, label %971

; <label>:971                                     ; preds = %__RV_pmd_tbl_lookup.exit89
  %972 = bitcast i8* %969 to %struct.__RV_pmd*
  %973 = getelementptr inbounds i8* %969, i64 24
  call void @llvm.memset.p0i8.i64(i8* %969, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %973, align 1, !tbaa !10
  br label %__RV_pmd_create.exit91

__RV_pmd_create.exit91:                           ; preds = %__RV_pmd_tbl_lookup.exit89, %971
  %.0.i.i90 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit89 ], [ %972, %971 ]
  %974 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i90, %struct.__RV_stat_node* %968, i32 2, i8* getelementptr inbounds ([11 x i8]* @.str42, i64 0, i64 0), i8* getelementptr inbounds ([11 x i8]* @.str42, i64 1, i64 0)) #9
  %975 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %976 = mul nsw i32 %950, %309
  %977 = add nsw i32 %976, %950
  %978 = sext i32 %977 to i64
  %979 = shl nsw i64 %978, 3
  %980 = getelementptr inbounds i8* %313, i64 %979
  %981 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866652472, i8* %980, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str32, i64 0, i64 0), i32 81, i32 38, i8* getelementptr inbounds ([17 x i8]* @.str43, i64 0, i64 0)) #9
  %982 = getelementptr inbounds double* %314, i64 %978
  %983 = load double* %982, align 8, !tbaa !30
  br label %.outer.i94

.outer.i94:                                       ; preds = %1001, %994, %__RV_pmd_create.exit91
  %p.0.ph.i92 = phi i8* [ getelementptr inbounds ([11 x i8]* @.str42, i64 0, i64 0), %__RV_pmd_create.exit91 ], [ %995, %994 ], [ %1002, %1001 ]
  %fmt_cnt.0.ph.i93 = phi i8 [ 0, %__RV_pmd_create.exit91 ], [ %996, %994 ], [ %1003, %1001 ]
  br label %.backedge6.i96

.backedge6.i96:                                   ; preds = %.thread5.i104, %988, %.outer.i94
  %p.0.i95 = phi i8* [ %p.0.ph.i92, %.outer.i94 ], [ %989, %988 ], [ %.pre14.i103, %.thread5.i104 ]
  %984 = load i8* %p.0.i95, align 1, !tbaa !29
  switch i8 %984, label %.thread5.i104 [
    i8 0, label %.critedge.i105
    i8 37, label %985
  ]

; <label>:985                                     ; preds = %.backedge6.i96
  %986 = getelementptr inbounds i8* %p.0.i95, i64 1
  %987 = load i8* %986, align 1, !tbaa !29
  switch i8 %987, label %.preheader.i99 [
    i8 37, label %988
    i8 42, label %990
  ]

; <label>:988                                     ; preds = %985
  %989 = getelementptr inbounds i8* %p.0.i95, i64 2
  br label %.backedge6.i96

; <label>:990                                     ; preds = %985
  %991 = getelementptr inbounds i8* %p.0.i95, i64 2
  %992 = load i8* %991, align 1, !tbaa !29
  %993 = icmp eq i8 %992, 100
  br i1 %993, label %994, label %.preheader.i99

; <label>:994                                     ; preds = %990
  %995 = getelementptr inbounds i8* %p.0.i95, i64 3
  %996 = add i8 %fmt_cnt.0.ph.i93, 2
  br label %.outer.i94

.preheader.i99:                                   ; preds = %990, %985, %.backedge.i102
  %997 = phi i8 [ %.pre.i101, %.backedge.i102 ], [ 42, %990 ], [ %987, %985 ]
  %p.1.i97 = phi i8* [ %998, %.backedge.i102 ], [ %p.0.i95, %985 ], [ %p.0.i95, %990 ]
  %998 = getelementptr inbounds i8* %p.1.i97, i64 1
  %.off.i98 = add i8 %997, -48
  %999 = icmp ult i8 %.off.i98, 10
  br i1 %999, label %.backedge.i102, label %1000

.backedge.i102:                                   ; preds = %1000, %1000, %.preheader.i99
  %.phi.trans.insert.i100 = getelementptr inbounds i8* %p.1.i97, i64 2
  %.pre.i101 = load i8* %.phi.trans.insert.i100, align 1, !tbaa !29
  br label %.preheader.i99

; <label>:1000                                    ; preds = %.preheader.i99
  switch i8 %997, label %1001 [
    i8 46, label %.backedge.i102
    i8 42, label %.backedge.i102
  ]

; <label>:1001                                    ; preds = %1000
  %1002 = getelementptr inbounds i8* %p.1.i97, i64 2
  %1003 = add i8 %fmt_cnt.0.ph.i93, 1
  br label %.outer.i94

.thread5.i104:                                    ; preds = %.backedge6.i96
  %.pre14.i103 = getelementptr inbounds i8* %p.0.i95, i64 1
  br label %.backedge6.i96

.critedge.i105:                                   ; preds = %.backedge6.i96
  %1004 = icmp ugt i8 %fmt_cnt.0.ph.i93, 1
  br i1 %1004, label %1005, label %1011

; <label>:1005                                    ; preds = %.critedge.i105
  %1006 = zext i8 %fmt_cnt.0.ph.i93 to i32
  %1007 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1008 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %1007) #11
  %1009 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1010 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1009, i8* getelementptr inbounds ([145 x i8]* @.str45, i64 0, i64 0), i32 %1006) #11
  br label %1011

; <label>:1011                                    ; preds = %1005, %.critedge.i105
  %1012 = bitcast %struct._IO_FILE* %975 to i8*
  %1013 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i88, i8* %1012, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %1014 = ptrtoint i8* %p.0.i95 to i64
  %1015 = add i64 %1014, add (i64 sub (i64 0, i64 ptrtoint ([11 x i8]* @.str42 to i64)), i64 1)
  %1016 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i90, i8* getelementptr inbounds ([11 x i8]* @.str42, i64 0, i64 0), i64 %1015, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 81, i32 21, i8* getelementptr inbounds ([14 x i8]* @.str48, i64 0, i64 0)) #9
  %1017 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %975, i8* getelementptr inbounds ([11 x i8]* @.str42, i64 0, i64 0), double %983) #11
  %1018 = icmp eq %struct.__RV_pmd* %.0.i.i88, null
  br i1 %1018, label %__RV_pmd_free_null_ptr.exit.i108, label %1019

; <label>:1019                                    ; preds = %1011
  %1020 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i88, i64 0, i32 3
  %1021 = load i8* %1020, align 1, !tbaa !10
  %1022 = icmp eq i8 %1021, 2
  br i1 %1022, label %1023, label %__RV_pmd_free_null_ptr.exit.i108

; <label>:1023                                    ; preds = %1019
  %1024 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i88, i64 0, i32 2
  %1025 = load %struct.__RV_stat_node** %1024, align 8, !tbaa !12
  %1026 = icmp eq %struct.__RV_stat_node* %1025, null
  br i1 %1026, label %__RV_pmd_free.exit.i.i107, label %1027

; <label>:1027                                    ; preds = %1023
  %1028 = getelementptr inbounds %struct.__RV_stat_node* %1025, i64 0, i32 1
  %1029 = load i64* %1028, align 8, !tbaa !7
  switch i64 %1029, label %1030 [
    i64 0, label %__RV_pmd_free.exit.i.i107
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i106
  ]

; <label>:1030                                    ; preds = %1027
  %1031 = add i64 %1029, -1
  store i64 %1031, i64* %1028, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i107

__RV_stat_node_dec.exit.i.i.i.i106:               ; preds = %1027
  %1032 = getelementptr inbounds %struct.__RV_stat_node* %1025, i64 0, i32 0
  %1033 = load i32* %1032, align 4, !tbaa !9
  %1034 = icmp eq i32 %1033, 4
  %1035 = bitcast %struct.__RV_stat_node* %1025 to i8*
  call void @free(i8* %1035) #9
  br i1 %1034, label %1036, label %__RV_pmd_free.exit.i.i107

; <label>:1036                                    ; preds = %__RV_stat_node_dec.exit.i.i.i.i106
  %1037 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1038 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i88, i64 0, i32 0
  %1039 = load i8** %1038, align 8, !tbaa !13
  %1040 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i88, i64 0, i32 1
  %1041 = load i8** %1040, align 8, !tbaa !14
  %1042 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1037, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %1039, i8* %1041) #11
  %1043 = load i64* @__RV_error_count, align 8, !tbaa !1
  %1044 = add i64 %1043, 1
  store i64 %1044, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i107

__RV_pmd_free.exit.i.i107:                        ; preds = %1036, %__RV_stat_node_dec.exit.i.i.i.i106, %1030, %1027, %1023
  %1045 = bitcast %struct.__RV_pmd* %.0.i.i88 to i8*
  call void @free(i8* %1045) #9
  br label %__RV_pmd_free_null_ptr.exit.i108

__RV_pmd_free_null_ptr.exit.i108:                 ; preds = %__RV_pmd_free.exit.i.i107, %1019, %1011
  %1046 = icmp eq %struct.__RV_pmd* %.0.i.i90, null
  br i1 %1046, label %_RV_print_array.exit, label %1047

; <label>:1047                                    ; preds = %__RV_pmd_free_null_ptr.exit.i108
  %1048 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i90, i64 0, i32 3
  %1049 = load i8* %1048, align 1, !tbaa !10
  %1050 = icmp eq i8 %1049, 2
  br i1 %1050, label %1051, label %_RV_print_array.exit

; <label>:1051                                    ; preds = %1047
  %1052 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i90, i64 0, i32 2
  %1053 = load %struct.__RV_stat_node** %1052, align 8, !tbaa !12
  %1054 = icmp eq %struct.__RV_stat_node* %1053, null
  br i1 %1054, label %__RV_pmd_free.exit.i2.i110, label %1055

; <label>:1055                                    ; preds = %1051
  %1056 = getelementptr inbounds %struct.__RV_stat_node* %1053, i64 0, i32 1
  %1057 = load i64* %1056, align 8, !tbaa !7
  switch i64 %1057, label %1058 [
    i64 0, label %__RV_pmd_free.exit.i2.i110
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1.i109
  ]

; <label>:1058                                    ; preds = %1055
  %1059 = add i64 %1057, -1
  store i64 %1059, i64* %1056, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2.i110

__RV_stat_node_dec.exit.i.i.i1.i109:              ; preds = %1055
  %1060 = getelementptr inbounds %struct.__RV_stat_node* %1053, i64 0, i32 0
  %1061 = load i32* %1060, align 4, !tbaa !9
  %1062 = icmp eq i32 %1061, 4
  %1063 = bitcast %struct.__RV_stat_node* %1053 to i8*
  call void @free(i8* %1063) #9
  br i1 %1062, label %1064, label %__RV_pmd_free.exit.i2.i110

; <label>:1064                                    ; preds = %__RV_stat_node_dec.exit.i.i.i1.i109
  %1065 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1066 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i90, i64 0, i32 0
  %1067 = load i8** %1066, align 8, !tbaa !13
  %1068 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i90, i64 0, i32 1
  %1069 = load i8** %1068, align 8, !tbaa !14
  %1070 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1065, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %1067, i8* %1069) #11
  %1071 = load i64* @__RV_error_count, align 8, !tbaa !1
  %1072 = add i64 %1071, 1
  store i64 %1072, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2.i110

__RV_pmd_free.exit.i2.i110:                       ; preds = %1064, %__RV_stat_node_dec.exit.i.i.i1.i109, %1058, %1055, %1051
  %1073 = bitcast %struct.__RV_pmd* %.0.i.i90 to i8*
  call void @free(i8* %1073) #9
  br label %_RV_print_array.exit

_RV_print_array.exit:                             ; preds = %__RV_pmd_free.exit.i2.i110, %1047, %__RV_pmd_free_null_ptr.exit.i108, %__RV_pmd_free.exit.i.i84, %__RV_fmd_pmd_cp_pmd.exit131, %947
  call void @_RV_free(%struct.__RV_pmd* %_RV_pmd_A_103147866652472, i8* %313, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str39, i64 0, i64 0), i32 84, i32 8, i8* getelementptr inbounds ([2 x i8]* @.str40, i64 0, i64 0))
  call void @_RV_free(%struct.__RV_pmd* %_RV_pmd_B_103147866653112, i8* %315, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8]* @.str39, i64 0, i64 0), i32 85, i32 8, i8* getelementptr inbounds ([2 x i8]* @.str41, i64 0, i64 0))
  br label %_RV_fprintf_103147866650896.exit

_RV_fprintf_103147866650896.exit:                 ; preds = %__RV_pmd_free.exit.i.i, %201, %__RV_pmd_free_null_ptr.exit7.i, %_RV_fprintf_103147866654128.exit, %_RV_print_array.exit
  %_RV_ret_val.2 = phi i32 [ 0, %_RV_print_array.exit ], [ 1, %_RV_fprintf_103147866654128.exit ], [ 1, %__RV_pmd_free_null_ptr.exit7.i ], [ 1, %201 ], [ 1, %__RV_pmd_free.exit.i.i ]
  call void @__RV_pmd_tbl_remove_pa(i8** %argv, i64 %31) #9
  %1074 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i64 0, i32 2
  %1075 = load %struct.__RV_stat_node** %1074, align 8, !tbaa !12
  %1076 = icmp eq %struct.__RV_stat_node* %1075, null
  br i1 %1076, label %__RV_pmd_dc_snda.exit.i.i, label %1077

; <label>:1077                                    ; preds = %_RV_fprintf_103147866650896.exit
  %1078 = getelementptr inbounds %struct.__RV_stat_node* %1075, i64 0, i32 1
  %1079 = load i64* %1078, align 8, !tbaa !7
  switch i64 %1079, label %1080 [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

; <label>:1080                                    ; preds = %1077
  %1081 = add i64 %1079, -1
  store i64 %1081, i64* %1078, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %1077
  %1082 = getelementptr inbounds %struct.__RV_stat_node* %1075, i64 0, i32 0
  %1083 = load i32* %1082, align 4, !tbaa !9
  %1084 = icmp eq i32 %1083, 4
  %1085 = bitcast %struct.__RV_stat_node* %1075 to i8*
  call void @free(i8* %1085) #9
  br i1 %1084, label %1086, label %__RV_pmd_dc_snda.exit.i.i

; <label>:1086                                    ; preds = %__RV_stat_node_dec.exit.i.i.i
  %1087 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1088 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i64 0, i32 0
  %1089 = load i8** %1088, align 8, !tbaa !13
  %1090 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i64 0, i32 1
  %1091 = load i8** %1090, align 8, !tbaa !14
  %1092 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1087, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %1089, i8* %1091) #11
  %1093 = load i64* @__RV_error_count, align 8, !tbaa !1
  %1094 = add i64 %1093, 1
  store i64 %1094, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %1086, %__RV_stat_node_dec.exit.i.i.i, %1080, %1077, %_RV_fprintf_103147866650896.exit
  %1095 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_argv_103147866650000, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 24, i32 8, i1 false) #9
  %1096 = load i8* %1095, align 8, !tbaa !10
  %1097 = icmp eq i8 %1096, 0
  br i1 %1097, label %1098, label %__RV_pmd_var_remove_argv.exit

; <label>:1098                                    ; preds = %__RV_pmd_dc_snda.exit.i.i
  store i8 1, i8* %1095, align 8, !tbaa !10
  br label %__RV_pmd_var_remove_argv.exit

__RV_pmd_var_remove_argv.exit:                    ; preds = %__RV_pmd_dc_snda.exit.i.i, %1098
  %1099 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 2
  %1100 = load %struct.__RV_stat_node** %1099, align 16, !tbaa !12
  %1101 = icmp eq %struct.__RV_stat_node* %1100, null
  br i1 %1101, label %__RV_pmd_dc_snda.exit.i, label %1102

; <label>:1102                                    ; preds = %__RV_pmd_var_remove_argv.exit
  %1103 = getelementptr inbounds %struct.__RV_stat_node* %1100, i64 0, i32 1
  %1104 = load i64* %1103, align 8, !tbaa !7
  switch i64 %1104, label %1105 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:1105                                    ; preds = %1102
  %1106 = add i64 %1104, -1
  store i64 %1106, i64* %1103, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %1102
  %1107 = getelementptr inbounds %struct.__RV_stat_node* %1100, i64 0, i32 0
  %1108 = load i32* %1107, align 4, !tbaa !9
  %1109 = icmp eq i32 %1108, 4
  %1110 = bitcast %struct.__RV_stat_node* %1100 to i8*
  call void @free(i8* %1110) #9
  br i1 %1109, label %1111, label %__RV_pmd_dc_snda.exit.i

; <label>:1111                                    ; preds = %__RV_stat_node_dec.exit.i.i
  %1112 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1113 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 0
  %1114 = load i8** %1113, align 16, !tbaa !13
  %1115 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 1
  %1116 = load i8** %1115, align 8, !tbaa !14
  %1117 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1112, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %1114, i8* %1116) #11
  %1118 = load i64* @__RV_error_count, align 8, !tbaa !1
  %1119 = add i64 %1118, 1
  store i64 %1119, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %1111, %__RV_stat_node_dec.exit.i.i, %1105, %1102, %__RV_pmd_var_remove_argv.exit
  %1120 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866652472, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %9, i8 0, i64 24, i32 16, i1 false) #9
  %1121 = load i8* %1120, align 8, !tbaa !10
  %1122 = icmp eq i8 %1121, 0
  br i1 %1122, label %1123, label %__RV_pmd_set_null.exit

; <label>:1123                                    ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %1120, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %1123
  %1124 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 2
  %1125 = load %struct.__RV_stat_node** %1124, align 16, !tbaa !12
  %1126 = icmp eq %struct.__RV_stat_node* %1125, null
  br i1 %1126, label %__RV_pmd_dc_snda.exit.i112, label %1127

; <label>:1127                                    ; preds = %__RV_pmd_set_null.exit
  %1128 = getelementptr inbounds %struct.__RV_stat_node* %1125, i64 0, i32 1
  %1129 = load i64* %1128, align 8, !tbaa !7
  switch i64 %1129, label %1130 [
    i64 0, label %__RV_pmd_dc_snda.exit.i112
    i64 1, label %__RV_stat_node_dec.exit.i.i111
  ]

; <label>:1130                                    ; preds = %1127
  %1131 = add i64 %1129, -1
  store i64 %1131, i64* %1128, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i112

__RV_stat_node_dec.exit.i.i111:                   ; preds = %1127
  %1132 = getelementptr inbounds %struct.__RV_stat_node* %1125, i64 0, i32 0
  %1133 = load i32* %1132, align 4, !tbaa !9
  %1134 = icmp eq i32 %1133, 4
  %1135 = bitcast %struct.__RV_stat_node* %1125 to i8*
  call void @free(i8* %1135) #9
  br i1 %1134, label %1136, label %__RV_pmd_dc_snda.exit.i112

; <label>:1136                                    ; preds = %__RV_stat_node_dec.exit.i.i111
  %1137 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %1138 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 0
  %1139 = load i8** %1138, align 16, !tbaa !13
  %1140 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 1
  %1141 = load i8** %1140, align 8, !tbaa !14
  %1142 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %1137, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %1139, i8* %1141) #11
  %1143 = load i64* @__RV_error_count, align 8, !tbaa !1
  %1144 = add i64 %1143, 1
  store i64 %1144, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i112

__RV_pmd_dc_snda.exit.i112:                       ; preds = %1136, %__RV_stat_node_dec.exit.i.i111, %1130, %1127, %__RV_pmd_set_null.exit
  %1145 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866653112, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %10, i8 0, i64 24, i32 16, i1 false) #9
  %1146 = load i8* %1145, align 8, !tbaa !10
  %1147 = icmp eq i8 %1146, 0
  br i1 %1147, label %1148, label %__RV_pmd_set_null.exit113

; <label>:1148                                    ; preds = %__RV_pmd_dc_snda.exit.i112
  store i8 1, i8* %1145, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit113

__RV_pmd_set_null.exit113:                        ; preds = %__RV_pmd_dc_snda.exit.i112, %1148
  %1149 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 0
  store i32 0, i32* %1149, align 4, !tbaa !9
  %1150 = icmp eq %struct.__RV_stat_node* %.0.i, null
  br i1 %1150, label %__RV_stat_node_dec.exit, label %1151

; <label>:1151                                    ; preds = %__RV_pmd_set_null.exit113
  %1152 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 1
  %1153 = load i64* %1152, align 8, !tbaa !7
  switch i64 %1153, label %1156 [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %1154
  ]

; <label>:1154                                    ; preds = %1151
  %1155 = bitcast %struct.__RV_stat_node* %.0.i to i8*
  call void @free(i8* %1155) #9
  br label %__RV_stat_node_dec.exit

; <label>:1156                                    ; preds = %1151
  %1157 = add i64 %1153, -1
  store i64 %1157, i64* %1152, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %__RV_pmd_set_null.exit113, %1151, %1154, %1156
  ret i32 %_RV_ret_val.2
}

; Function Attrs: nounwind
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* nocapture, i8* nocapture readonly, i64, i32, i1) #9

; Function Attrs: nounwind uwtable
define i32 @main(i32 %argc, i8** %argv) #0 {
  tail call void @__RV_global_init_code()
  %1 = tail call i32 @_RV_main(i32 %argc, i8** %argv)
  tail call void @__RV_global_clear_code() #9
  %2 = load i64* @__RV_error_count, align 8, !tbaa !1
  %3 = icmp eq i64 %2, 1
  br i1 %3, label %4, label %7

; <label>:4                                       ; preds = %0
  %5 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %6 = tail call i64 @fwrite(i8* getelementptr inbounds ([20 x i8]* @.str, i64 0, i64 0), i64 19, i64 1, %struct._IO_FILE* %5) #11
  %.pr.i = load i64* @__RV_error_count, align 8, !tbaa !1
  br label %7

; <label>:7                                       ; preds = %4, %0
  %8 = phi i64 [ %.pr.i, %4 ], [ %2, %0 ]
  %9 = icmp ugt i64 %8, 1
  br i1 %9, label %10, label %__RV_print_error_count.exit

; <label>:10                                      ; preds = %7
  %11 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %12 = tail call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %11, i8* getelementptr inbounds ([23 x i8]* @.str1, i64 0, i64 0), i64 %8) #11
  br label %__RV_print_error_count.exit

__RV_print_error_count.exit:                      ; preds = %7, %10
  ret i32 %1
}

; Function Attrs: nounwind
declare void @llvm.memset.p0i8.i64(i8* nocapture, i8, i64, i32, i1) #9

; Function Attrs: nounwind uwtable
define internal void @print_array(i32 %n, double* %A) #0 {
  %_RV_pmd_A_103147866639416 = alloca %struct.__RV_pmd, align 8
  %1 = call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 1, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866639416 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %8, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %9 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %10 = icmp eq %struct.__RV_hashtbl* %9, null
  br i1 %10, label %11, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

; <label>:11                                      ; preds = %__RV_stat_node_create.exit
  %12 = call noalias i8* @malloc(i64 32) #9
  %13 = bitcast i8* %12 to %struct.__RV_hashtbl*
  %14 = icmp eq i8* %12, null
  br i1 %14, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, label %15

; <label>:15                                      ; preds = %11
  %16 = call noalias i8* @malloc(i64 8192) #9
  %17 = bitcast i8* %16 to i8**
  %18 = bitcast i8* %12 to i8***
  store i8** %17, i8*** %18, align 8, !tbaa !24
  %19 = icmp eq i8* %16, null
  br i1 %19, label %20, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

; <label>:20                                      ; preds = %15
  call void @free(i8* %12) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i:    ; preds = %20, %11
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %15
  call void @llvm.memset.p0i8.i64(i8* %16, i8 0, i64 8192, i32 8, i1 false) #9
  %21 = getelementptr inbounds i8* %12, i64 8
  %22 = bitcast i8* %21 to i64*
  store i64 1024, i64* %22, align 8, !tbaa !26
  %23 = getelementptr inbounds i8* %12, i64 16
  call void @llvm.memset.p0i8.i64(i8* %23, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %13, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i:     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %__RV_stat_node_create.exit
  %24 = phi %struct.__RV_hashtbl* [ %13, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %9, %__RV_stat_node_create.exit ]
  %25 = getelementptr inbounds %struct.__RV_hashtbl* %24, i64 0, i32 1
  %26 = load i64* %25, align 8, !tbaa !26
  %27 = add i64 %26, -1
  %28 = and i64 %27, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 20), i64 ptrtoint (void (i32, double*)* @print_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*)* @print_array to i64), i64 12)), i64 4))
  %29 = getelementptr inbounds %struct.__RV_hashtbl* %24, i64 0, i32 0
  %30 = load i8*** %29, align 8, !tbaa !24
  %31 = getelementptr inbounds i8** %30, i64 %28
  %32 = load i8** %31, align 8
  %33 = icmp eq i8* %32, null
  br i1 %33, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.preheader.i.i.i

.lr.ph.i.preheader.i.i.i:                         ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i
  %34 = bitcast i8* %32 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i

; <label>:35                                      ; preds = %.lr.ph.i.i.i.i
  %36 = getelementptr inbounds %struct.__RV_fmd* %38, i64 0, i32 3
  %cur.0.i.i.i.i = load %struct.__RV_fmd** %36, align 8
  %37 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i, null
  br i1 %37, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.i.i.i

.lr.ph.i.i.i.i:                                   ; preds = %35, %.lr.ph.i.preheader.i.i.i
  %38 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i, %35 ], [ %34, %.lr.ph.i.preheader.i.i.i ]
  %39 = getelementptr inbounds %struct.__RV_fmd* %38, i64 0, i32 2
  %40 = load void ()** %39, align 8, !tbaa !22
  %41 = icmp ult void ()* %40, bitcast (void (i32, double*)* @print_array to void ()*)
  br i1 %41, label %35, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %.lr.ph.i.i.i.i
  %42 = icmp ne void ()* %40, bitcast (void (i32, double*)* @print_array to void ()*)
  %43 = icmp eq %struct.__RV_fmd* %38, null
  %or.cond.i = or i1 %42, %43
  br i1 %or.cond.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %44

; <label>:44                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %45 = getelementptr inbounds %struct.__RV_fmd* %38, i64 0, i32 0
  %46 = load %struct.__RV_fmd_pmd** %45, align 8, !tbaa !19
  %47 = icmp eq %struct.__RV_fmd_pmd* %46, null
  br i1 %47, label %__RV_fmd_tbl_lookup_fpmd.exit, label %48

; <label>:48                                      ; preds = %44
  %49 = getelementptr inbounds %struct.__RV_fmd* %38, i64 0, i32 1
  %50 = load i8* %49, align 1, !tbaa !21
  %51 = icmp ne i8 %50, 0
  %. = select i1 %51, %struct.__RV_fmd_pmd* %46, %struct.__RV_fmd_pmd* null
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_fmd_tbl_lookup_fpmd.exit:                    ; preds = %35, %48, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %44
  %.0.i.i = phi %struct.__RV_fmd_pmd* [ null, %44 ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i ], [ %., %48 ], [ null, %35 ]
  %52 = call %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %_RV_pmd_A_103147866639416, %struct.__RV_fmd_pmd* %.0.i.i)
  %53 = icmp sgt i32 %n, 0
  br i1 %53, label %.lr.ph, label %._crit_edge70

.lr.ph:                                           ; preds = %__RV_fmd_tbl_lookup_fpmd.exit, %._crit_edge
  %indvars.iv89 = phi i64 [ %indvars.iv.next90, %._crit_edge ], [ 0, %__RV_fmd_tbl_lookup_fpmd.exit ]
  %54 = trunc i64 %indvars.iv89 to i32
  %55 = mul nsw i32 %54, %n
  %56 = sext i32 %55 to i64
  br label %57

; <label>:57                                      ; preds = %.lr.ph, %_RV_fprintf_103147866642288.exit
  %indvars.iv = phi i64 [ 0, %.lr.ph ], [ %indvars.iv.next, %_RV_fprintf_103147866642288.exit ]
  %58 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %59 = icmp eq %struct.__RV_pmd** %58, null
  br i1 %59, label %60, label %__RV_trie_get_trie_pmd.exit.i

; <label>:60                                      ; preds = %57
  %61 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %62 = icmp eq i8* %61, inttoptr (i64 -1 to i8*)
  br i1 %62, label %63, label %__RV_trie_create.exit.i.i.i

; <label>:63                                      ; preds = %60
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %60
  %64 = bitcast i8* %61 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %64, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %57
  %65 = phi %struct.__RV_pmd** [ %58, %57 ], [ %64, %__RV_trie_create.exit.i.i.i ]
  %66 = getelementptr inbounds %struct.__RV_pmd** %65, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %67 = load %struct.__RV_pmd** %66, align 8, !tbaa !5
  %68 = icmp eq %struct.__RV_pmd* %67, null
  br i1 %68, label %__RV_pmd_tbl_lookup.exit, label %69

; <label>:69                                      ; preds = %__RV_trie_get_trie_pmd.exit.i
  %70 = getelementptr inbounds %struct.__RV_pmd* %67, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %71 = load i8* %70, align 1, !tbaa !10
  %72 = icmp eq i8 %71, 0
  br i1 %72, label %__RV_pmd_tbl_lookup.exit, label %73

; <label>:73                                      ; preds = %69
  %74 = getelementptr inbounds %struct.__RV_pmd* %67, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %__RV_trie_get_trie_pmd.exit.i, %69, %73
  %.0.i.i1 = phi %struct.__RV_pmd* [ %74, %73 ], [ null, %__RV_trie_get_trie_pmd.exit.i ], [ null, %69 ]
  %75 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %76 = call noalias i8* @malloc(i64 32) #9
  %77 = icmp eq i8* %76, null
  br i1 %77, label %__RV_pmd_create.exit, label %78

; <label>:78                                      ; preds = %__RV_pmd_tbl_lookup.exit
  %79 = bitcast i8* %76 to %struct.__RV_pmd*
  %80 = getelementptr inbounds i8* %76, i64 24
  call void @llvm.memset.p0i8.i64(i8* %76, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %80, align 1, !tbaa !10
  br label %__RV_pmd_create.exit

__RV_pmd_create.exit:                             ; preds = %__RV_pmd_tbl_lookup.exit, %78
  %.0.i.i2 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit ], [ %79, %78 ]
  %81 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i2, %struct.__RV_stat_node* %75, i32 2, i8* getelementptr inbounds ([8 x i8]* @.str49, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str49, i64 1, i64 0)) #9
  %82 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %83 = add nsw i64 %indvars.iv, %56
  %84 = getelementptr inbounds double* %A, i64 %83
  %85 = bitcast double* %84 to i8*
  %86 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866639416, i8* %85, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([12 x i8]* @.str50, i64 0, i64 0), i32 23, i32 36, i8* getelementptr inbounds ([13 x i8]* @.str51, i64 0, i64 0)) #9
  %87 = load double* %84, align 8, !tbaa !30
  br label %.outer.i

.outer.i:                                         ; preds = %105, %98, %__RV_pmd_create.exit
  %p.0.ph.i = phi i8* [ getelementptr inbounds ([8 x i8]* @.str49, i64 0, i64 0), %__RV_pmd_create.exit ], [ %99, %98 ], [ %106, %105 ]
  %fmt_cnt.0.ph.i = phi i8 [ 0, %__RV_pmd_create.exit ], [ %100, %98 ], [ %107, %105 ]
  br label %.backedge6.i

.backedge6.i:                                     ; preds = %.thread5.i, %92, %.outer.i
  %p.0.i = phi i8* [ %p.0.ph.i, %.outer.i ], [ %93, %92 ], [ %.pre14.i, %.thread5.i ]
  %88 = load i8* %p.0.i, align 1, !tbaa !29
  switch i8 %88, label %.thread5.i [
    i8 0, label %.critedge.i
    i8 37, label %89
  ]

; <label>:89                                      ; preds = %.backedge6.i
  %90 = getelementptr inbounds i8* %p.0.i, i64 1
  %91 = load i8* %90, align 1, !tbaa !29
  switch i8 %91, label %.preheader.i [
    i8 37, label %92
    i8 42, label %94
  ]

; <label>:92                                      ; preds = %89
  %93 = getelementptr inbounds i8* %p.0.i, i64 2
  br label %.backedge6.i

; <label>:94                                      ; preds = %89
  %95 = getelementptr inbounds i8* %p.0.i, i64 2
  %96 = load i8* %95, align 1, !tbaa !29
  %97 = icmp eq i8 %96, 100
  br i1 %97, label %98, label %.preheader.i

; <label>:98                                      ; preds = %94
  %99 = getelementptr inbounds i8* %p.0.i, i64 3
  %100 = add i8 %fmt_cnt.0.ph.i, 2
  br label %.outer.i

.preheader.i:                                     ; preds = %94, %89, %.backedge.i
  %101 = phi i8 [ %.pre.i, %.backedge.i ], [ 42, %94 ], [ %91, %89 ]
  %p.1.i = phi i8* [ %102, %.backedge.i ], [ %p.0.i, %89 ], [ %p.0.i, %94 ]
  %102 = getelementptr inbounds i8* %p.1.i, i64 1
  %.off.i = add i8 %101, -48
  %103 = icmp ult i8 %.off.i, 10
  br i1 %103, label %.backedge.i, label %104

.backedge.i:                                      ; preds = %104, %104, %.preheader.i
  %.phi.trans.insert.i = getelementptr inbounds i8* %p.1.i, i64 2
  %.pre.i = load i8* %.phi.trans.insert.i, align 1, !tbaa !29
  br label %.preheader.i

; <label>:104                                     ; preds = %.preheader.i
  switch i8 %101, label %105 [
    i8 46, label %.backedge.i
    i8 42, label %.backedge.i
  ]

; <label>:105                                     ; preds = %104
  %106 = getelementptr inbounds i8* %p.1.i, i64 2
  %107 = add i8 %fmt_cnt.0.ph.i, 1
  br label %.outer.i

.thread5.i:                                       ; preds = %.backedge6.i
  %.pre14.i = getelementptr inbounds i8* %p.0.i, i64 1
  br label %.backedge6.i

.critedge.i:                                      ; preds = %.backedge6.i
  %108 = icmp ugt i8 %fmt_cnt.0.ph.i, 1
  br i1 %108, label %109, label %115

; <label>:109                                     ; preds = %.critedge.i
  %110 = zext i8 %fmt_cnt.0.ph.i to i32
  %111 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %112 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %111) #11
  %113 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %114 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %113, i8* getelementptr inbounds ([141 x i8]* @.str56, i64 0, i64 0), i32 %110) #11
  br label %115

; <label>:115                                     ; preds = %109, %.critedge.i
  %116 = bitcast %struct._IO_FILE* %82 to i8*
  %117 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i1, i8* %116, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %118 = ptrtoint i8* %p.0.i to i64
  %119 = add i64 %118, add (i64 sub (i64 0, i64 ptrtoint ([8 x i8]* @.str49 to i64)), i64 1)
  %120 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i2, i8* getelementptr inbounds ([8 x i8]* @.str49, i64 0, i64 0), i64 %119, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 23, i32 23, i8* getelementptr inbounds ([10 x i8]* @.str57, i64 0, i64 0)) #9
  %121 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %82, i8* getelementptr inbounds ([8 x i8]* @.str49, i64 0, i64 0), double %87) #11
  %122 = icmp eq %struct.__RV_pmd* %.0.i.i1, null
  br i1 %122, label %__RV_pmd_free_null_ptr.exit.i, label %123

; <label>:123                                     ; preds = %115
  %124 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i1, i64 0, i32 3
  %125 = load i8* %124, align 1, !tbaa !10
  %126 = icmp eq i8 %125, 2
  br i1 %126, label %127, label %__RV_pmd_free_null_ptr.exit.i

; <label>:127                                     ; preds = %123
  %128 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i1, i64 0, i32 2
  %129 = load %struct.__RV_stat_node** %128, align 8, !tbaa !12
  %130 = icmp eq %struct.__RV_stat_node* %129, null
  br i1 %130, label %__RV_pmd_free.exit.i.i, label %131

; <label>:131                                     ; preds = %127
  %132 = getelementptr inbounds %struct.__RV_stat_node* %129, i64 0, i32 1
  %133 = load i64* %132, align 8, !tbaa !7
  switch i64 %133, label %134 [
    i64 0, label %__RV_pmd_free.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i
  ]

; <label>:134                                     ; preds = %131
  %135 = add i64 %133, -1
  store i64 %135, i64* %132, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i

__RV_stat_node_dec.exit.i.i.i.i:                  ; preds = %131
  %136 = getelementptr inbounds %struct.__RV_stat_node* %129, i64 0, i32 0
  %137 = load i32* %136, align 4, !tbaa !9
  %138 = icmp eq i32 %137, 4
  %139 = bitcast %struct.__RV_stat_node* %129 to i8*
  call void @free(i8* %139) #9
  br i1 %138, label %140, label %__RV_pmd_free.exit.i.i

; <label>:140                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i
  %141 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %142 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i1, i64 0, i32 0
  %143 = load i8** %142, align 8, !tbaa !13
  %144 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i1, i64 0, i32 1
  %145 = load i8** %144, align 8, !tbaa !14
  %146 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %141, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %143, i8* %145) #11
  %147 = load i64* @__RV_error_count, align 8, !tbaa !1
  %148 = add i64 %147, 1
  store i64 %148, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i

__RV_pmd_free.exit.i.i:                           ; preds = %140, %__RV_stat_node_dec.exit.i.i.i.i, %134, %131, %127
  %149 = bitcast %struct.__RV_pmd* %.0.i.i1 to i8*
  call void @free(i8* %149) #9
  br label %__RV_pmd_free_null_ptr.exit.i

__RV_pmd_free_null_ptr.exit.i:                    ; preds = %__RV_pmd_free.exit.i.i, %123, %115
  %150 = icmp eq %struct.__RV_pmd* %.0.i.i2, null
  br i1 %150, label %_RV_fprintf_103147866641176.exit, label %151

; <label>:151                                     ; preds = %__RV_pmd_free_null_ptr.exit.i
  %152 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 3
  %153 = load i8* %152, align 1, !tbaa !10
  %154 = icmp eq i8 %153, 2
  br i1 %154, label %155, label %_RV_fprintf_103147866641176.exit

; <label>:155                                     ; preds = %151
  %156 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 2
  %157 = load %struct.__RV_stat_node** %156, align 8, !tbaa !12
  %158 = icmp eq %struct.__RV_stat_node* %157, null
  br i1 %158, label %__RV_pmd_free.exit.i2.i, label %159

; <label>:159                                     ; preds = %155
  %160 = getelementptr inbounds %struct.__RV_stat_node* %157, i64 0, i32 1
  %161 = load i64* %160, align 8, !tbaa !7
  switch i64 %161, label %162 [
    i64 0, label %__RV_pmd_free.exit.i2.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1.i
  ]

; <label>:162                                     ; preds = %159
  %163 = add i64 %161, -1
  store i64 %163, i64* %160, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2.i

__RV_stat_node_dec.exit.i.i.i1.i:                 ; preds = %159
  %164 = getelementptr inbounds %struct.__RV_stat_node* %157, i64 0, i32 0
  %165 = load i32* %164, align 4, !tbaa !9
  %166 = icmp eq i32 %165, 4
  %167 = bitcast %struct.__RV_stat_node* %157 to i8*
  call void @free(i8* %167) #9
  br i1 %166, label %168, label %__RV_pmd_free.exit.i2.i

; <label>:168                                     ; preds = %__RV_stat_node_dec.exit.i.i.i1.i
  %169 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %170 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 0
  %171 = load i8** %170, align 8, !tbaa !13
  %172 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i2, i64 0, i32 1
  %173 = load i8** %172, align 8, !tbaa !14
  %174 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %169, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %171, i8* %173) #11
  %175 = load i64* @__RV_error_count, align 8, !tbaa !1
  %176 = add i64 %175, 1
  store i64 %176, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2.i

__RV_pmd_free.exit.i2.i:                          ; preds = %168, %__RV_stat_node_dec.exit.i.i.i1.i, %162, %159, %155
  %177 = bitcast %struct.__RV_pmd* %.0.i.i2 to i8*
  call void @free(i8* %177) #9
  br label %_RV_fprintf_103147866641176.exit

_RV_fprintf_103147866641176.exit:                 ; preds = %__RV_pmd_free_null_ptr.exit.i, %151, %__RV_pmd_free.exit.i2.i
  %178 = trunc i64 %83 to i32
  %179 = srem i32 %178, 20
  %180 = icmp eq i32 %179, 0
  br i1 %180, label %181, label %_RV_fprintf_103147866642288.exit

; <label>:181                                     ; preds = %_RV_fprintf_103147866641176.exit
  %182 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %183 = icmp eq %struct.__RV_pmd** %182, null
  br i1 %183, label %184, label %__RV_trie_get_trie_pmd.exit.i4

; <label>:184                                     ; preds = %181
  %185 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %186 = icmp eq i8* %185, inttoptr (i64 -1 to i8*)
  br i1 %186, label %187, label %__RV_trie_create.exit.i.i.i3

; <label>:187                                     ; preds = %184
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i3:                     ; preds = %184
  %188 = bitcast i8* %185 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %188, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i4

__RV_trie_get_trie_pmd.exit.i4:                   ; preds = %__RV_trie_create.exit.i.i.i3, %181
  %189 = phi %struct.__RV_pmd** [ %182, %181 ], [ %188, %__RV_trie_create.exit.i.i.i3 ]
  %190 = getelementptr inbounds %struct.__RV_pmd** %189, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %191 = load %struct.__RV_pmd** %190, align 8, !tbaa !5
  %192 = icmp eq %struct.__RV_pmd* %191, null
  br i1 %192, label %__RV_pmd_tbl_lookup.exit6, label %193

; <label>:193                                     ; preds = %__RV_trie_get_trie_pmd.exit.i4
  %194 = getelementptr inbounds %struct.__RV_pmd* %191, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %195 = load i8* %194, align 1, !tbaa !10
  %196 = icmp eq i8 %195, 0
  br i1 %196, label %__RV_pmd_tbl_lookup.exit6, label %197

; <label>:197                                     ; preds = %193
  %198 = getelementptr inbounds %struct.__RV_pmd* %191, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit6

__RV_pmd_tbl_lookup.exit6:                        ; preds = %__RV_trie_get_trie_pmd.exit.i4, %193, %197
  %.0.i.i5 = phi %struct.__RV_pmd* [ %198, %197 ], [ null, %__RV_trie_get_trie_pmd.exit.i4 ], [ null, %193 ]
  %199 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %200 = call noalias i8* @malloc(i64 32) #9
  %201 = icmp eq i8* %200, null
  br i1 %201, label %__RV_pmd_create.exit8, label %202

; <label>:202                                     ; preds = %__RV_pmd_tbl_lookup.exit6
  %203 = bitcast i8* %200 to %struct.__RV_pmd*
  %204 = getelementptr inbounds i8* %200, i64 24
  call void @llvm.memset.p0i8.i64(i8* %200, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %204, align 1, !tbaa !10
  br label %__RV_pmd_create.exit8

__RV_pmd_create.exit8:                            ; preds = %__RV_pmd_tbl_lookup.exit6, %202
  %.0.i.i7 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit6 ], [ %203, %202 ]
  %205 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i7, %struct.__RV_stat_node* %199, i32 2, i8* getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8]* @.str52, i64 1, i64 0)) #9
  %206 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  br label %.outer.i11

.outer.i11:                                       ; preds = %224, %217, %__RV_pmd_create.exit8
  %p.0.ph.i9 = phi i8* [ getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), %__RV_pmd_create.exit8 ], [ %218, %217 ], [ %225, %224 ]
  %fmt_cnt.0.ph.i10 = phi i8 [ 0, %__RV_pmd_create.exit8 ], [ %219, %217 ], [ %226, %224 ]
  br label %.backedge6.i13

.backedge6.i13:                                   ; preds = %.thread5.i21, %211, %.outer.i11
  %p.0.i12 = phi i8* [ %p.0.ph.i9, %.outer.i11 ], [ %212, %211 ], [ %.pre14.i20, %.thread5.i21 ]
  %207 = load i8* %p.0.i12, align 1, !tbaa !29
  switch i8 %207, label %.thread5.i21 [
    i8 0, label %.critedge.i22
    i8 37, label %208
  ]

; <label>:208                                     ; preds = %.backedge6.i13
  %209 = getelementptr inbounds i8* %p.0.i12, i64 1
  %210 = load i8* %209, align 1, !tbaa !29
  switch i8 %210, label %.preheader.i16 [
    i8 37, label %211
    i8 42, label %213
  ]

; <label>:211                                     ; preds = %208
  %212 = getelementptr inbounds i8* %p.0.i12, i64 2
  br label %.backedge6.i13

; <label>:213                                     ; preds = %208
  %214 = getelementptr inbounds i8* %p.0.i12, i64 2
  %215 = load i8* %214, align 1, !tbaa !29
  %216 = icmp eq i8 %215, 100
  br i1 %216, label %217, label %.preheader.i16

; <label>:217                                     ; preds = %213
  %218 = getelementptr inbounds i8* %p.0.i12, i64 3
  %219 = add i8 %fmt_cnt.0.ph.i10, 2
  br label %.outer.i11

.preheader.i16:                                   ; preds = %213, %208, %.backedge.i19
  %220 = phi i8 [ %.pre.i18, %.backedge.i19 ], [ 42, %213 ], [ %210, %208 ]
  %p.1.i14 = phi i8* [ %221, %.backedge.i19 ], [ %p.0.i12, %208 ], [ %p.0.i12, %213 ]
  %221 = getelementptr inbounds i8* %p.1.i14, i64 1
  %.off.i15 = add i8 %220, -48
  %222 = icmp ult i8 %.off.i15, 10
  br i1 %222, label %.backedge.i19, label %223

.backedge.i19:                                    ; preds = %223, %223, %.preheader.i16
  %.phi.trans.insert.i17 = getelementptr inbounds i8* %p.1.i14, i64 2
  %.pre.i18 = load i8* %.phi.trans.insert.i17, align 1, !tbaa !29
  br label %.preheader.i16

; <label>:223                                     ; preds = %.preheader.i16
  switch i8 %220, label %224 [
    i8 46, label %.backedge.i19
    i8 42, label %.backedge.i19
  ]

; <label>:224                                     ; preds = %223
  %225 = getelementptr inbounds i8* %p.1.i14, i64 2
  %226 = add i8 %fmt_cnt.0.ph.i10, 1
  br label %.outer.i11

.thread5.i21:                                     ; preds = %.backedge6.i13
  %.pre14.i20 = getelementptr inbounds i8* %p.0.i12, i64 1
  br label %.backedge6.i13

.critedge.i22:                                    ; preds = %.backedge6.i13
  %227 = icmp eq i8 %fmt_cnt.0.ph.i10, 0
  br i1 %227, label %233, label %228

; <label>:228                                     ; preds = %.critedge.i22
  %229 = zext i8 %fmt_cnt.0.ph.i10 to i32
  %230 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %206) #11
  %231 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %232 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %231, i8* getelementptr inbounds ([135 x i8]* @.str55, i64 0, i64 0), i32 %229) #11
  br label %233

; <label>:233                                     ; preds = %228, %.critedge.i22
  %234 = bitcast %struct._IO_FILE* %206 to i8*
  %235 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i5, i8* %234, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %236 = ptrtoint i8* %p.0.i12 to i64
  %237 = add i64 %236, add (i64 sub (i64 0, i64 ptrtoint ([2 x i8]* @.str52 to i64)), i64 1)
  %238 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i7, i8* getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), i64 %237, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 25, i32 25, i8* getelementptr inbounds ([5 x i8]* @.str54, i64 0, i64 0)) #9
  %fputc.i = call i32 @fputc(i32 10, %struct._IO_FILE* %206) #11
  %239 = icmp eq %struct.__RV_pmd* %.0.i.i5, null
  br i1 %239, label %__RV_pmd_free_null_ptr.exit.i25, label %240

; <label>:240                                     ; preds = %233
  %241 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i5, i64 0, i32 3
  %242 = load i8* %241, align 1, !tbaa !10
  %243 = icmp eq i8 %242, 2
  br i1 %243, label %244, label %__RV_pmd_free_null_ptr.exit.i25

; <label>:244                                     ; preds = %240
  %245 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i5, i64 0, i32 2
  %246 = load %struct.__RV_stat_node** %245, align 8, !tbaa !12
  %247 = icmp eq %struct.__RV_stat_node* %246, null
  br i1 %247, label %__RV_pmd_free.exit.i.i24, label %248

; <label>:248                                     ; preds = %244
  %249 = getelementptr inbounds %struct.__RV_stat_node* %246, i64 0, i32 1
  %250 = load i64* %249, align 8, !tbaa !7
  switch i64 %250, label %251 [
    i64 0, label %__RV_pmd_free.exit.i.i24
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i23
  ]

; <label>:251                                     ; preds = %248
  %252 = add i64 %250, -1
  store i64 %252, i64* %249, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i24

__RV_stat_node_dec.exit.i.i.i.i23:                ; preds = %248
  %253 = getelementptr inbounds %struct.__RV_stat_node* %246, i64 0, i32 0
  %254 = load i32* %253, align 4, !tbaa !9
  %255 = icmp eq i32 %254, 4
  %256 = bitcast %struct.__RV_stat_node* %246 to i8*
  call void @free(i8* %256) #9
  br i1 %255, label %257, label %__RV_pmd_free.exit.i.i24

; <label>:257                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i23
  %258 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %259 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i5, i64 0, i32 0
  %260 = load i8** %259, align 8, !tbaa !13
  %261 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i5, i64 0, i32 1
  %262 = load i8** %261, align 8, !tbaa !14
  %263 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %258, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %260, i8* %262) #11
  %264 = load i64* @__RV_error_count, align 8, !tbaa !1
  %265 = add i64 %264, 1
  store i64 %265, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i24

__RV_pmd_free.exit.i.i24:                         ; preds = %257, %__RV_stat_node_dec.exit.i.i.i.i23, %251, %248, %244
  %266 = bitcast %struct.__RV_pmd* %.0.i.i5 to i8*
  call void @free(i8* %266) #9
  br label %__RV_pmd_free_null_ptr.exit.i25

__RV_pmd_free_null_ptr.exit.i25:                  ; preds = %__RV_pmd_free.exit.i.i24, %240, %233
  %267 = icmp eq %struct.__RV_pmd* %.0.i.i7, null
  br i1 %267, label %_RV_fprintf_103147866642288.exit, label %268

; <label>:268                                     ; preds = %__RV_pmd_free_null_ptr.exit.i25
  %269 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i7, i64 0, i32 3
  %270 = load i8* %269, align 1, !tbaa !10
  %271 = icmp eq i8 %270, 2
  br i1 %271, label %272, label %_RV_fprintf_103147866642288.exit

; <label>:272                                     ; preds = %268
  %273 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i7, i64 0, i32 2
  %274 = load %struct.__RV_stat_node** %273, align 8, !tbaa !12
  %275 = icmp eq %struct.__RV_stat_node* %274, null
  br i1 %275, label %__RV_pmd_free.exit.i2.i27, label %276

; <label>:276                                     ; preds = %272
  %277 = getelementptr inbounds %struct.__RV_stat_node* %274, i64 0, i32 1
  %278 = load i64* %277, align 8, !tbaa !7
  switch i64 %278, label %279 [
    i64 0, label %__RV_pmd_free.exit.i2.i27
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1.i26
  ]

; <label>:279                                     ; preds = %276
  %280 = add i64 %278, -1
  store i64 %280, i64* %277, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2.i27

__RV_stat_node_dec.exit.i.i.i1.i26:               ; preds = %276
  %281 = getelementptr inbounds %struct.__RV_stat_node* %274, i64 0, i32 0
  %282 = load i32* %281, align 4, !tbaa !9
  %283 = icmp eq i32 %282, 4
  %284 = bitcast %struct.__RV_stat_node* %274 to i8*
  call void @free(i8* %284) #9
  br i1 %283, label %285, label %__RV_pmd_free.exit.i2.i27

; <label>:285                                     ; preds = %__RV_stat_node_dec.exit.i.i.i1.i26
  %286 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %287 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i7, i64 0, i32 0
  %288 = load i8** %287, align 8, !tbaa !13
  %289 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i7, i64 0, i32 1
  %290 = load i8** %289, align 8, !tbaa !14
  %291 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %286, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %288, i8* %290) #11
  %292 = load i64* @__RV_error_count, align 8, !tbaa !1
  %293 = add i64 %292, 1
  store i64 %293, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2.i27

__RV_pmd_free.exit.i2.i27:                        ; preds = %285, %__RV_stat_node_dec.exit.i.i.i1.i26, %279, %276, %272
  %294 = bitcast %struct.__RV_pmd* %.0.i.i7 to i8*
  call void @free(i8* %294) #9
  br label %_RV_fprintf_103147866642288.exit

_RV_fprintf_103147866642288.exit:                 ; preds = %__RV_pmd_free.exit.i2.i27, %268, %__RV_pmd_free_null_ptr.exit.i25, %_RV_fprintf_103147866641176.exit
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %295 = trunc i64 %indvars.iv.next to i32
  %296 = icmp slt i32 %295, %n
  br i1 %296, label %57, label %._crit_edge

._crit_edge:                                      ; preds = %_RV_fprintf_103147866642288.exit
  %indvars.iv.next90 = add nuw nsw i64 %indvars.iv89, 1
  %297 = trunc i64 %indvars.iv.next90 to i32
  %298 = icmp slt i32 %297, %n
  br i1 %298, label %.lr.ph, label %._crit_edge70

._crit_edge70:                                    ; preds = %._crit_edge, %__RV_fmd_tbl_lookup_fpmd.exit
  %299 = load %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  %300 = icmp eq %struct.__RV_pmd** %299, null
  br i1 %300, label %301, label %__RV_trie_get_trie_pmd.exit.i29

; <label>:301                                     ; preds = %._crit_edge70
  %302 = call i8* @mmap(i8* null, i64 67108864, i32 3, i32 16418, i32 -1, i64 0) #9
  %303 = icmp eq i8* %302, inttoptr (i64 -1 to i8*)
  br i1 %303, label %304, label %__RV_trie_create.exit.i.i.i28

; <label>:304                                     ; preds = %301
  call void @__assert_fail(i8* getelementptr inbounds ([27 x i8]* @.str8, i64 0, i64 0), i8* getelementptr inbounds ([30 x i8]* @.str9, i64 0, i64 0), i32 872, i8* getelementptr inbounds ([30 x i8]* @__PRETTY_FUNCTION__.__RV_trie_create, i64 0, i64 0)) #12
  unreachable

__RV_trie_create.exit.i.i.i28:                    ; preds = %301
  %305 = bitcast i8* %302 to %struct.__RV_pmd**
  store %struct.__RV_pmd** %305, %struct.__RV_pmd*** @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !5
  br label %__RV_trie_get_trie_pmd.exit.i29

__RV_trie_get_trie_pmd.exit.i29:                  ; preds = %__RV_trie_create.exit.i.i.i28, %._crit_edge70
  %306 = phi %struct.__RV_pmd** [ %299, %._crit_edge70 ], [ %305, %__RV_trie_create.exit.i.i.i28 ]
  %307 = getelementptr inbounds %struct.__RV_pmd** %306, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 25), i64 8388607)
  %308 = load %struct.__RV_pmd** %307, align 8, !tbaa !5
  %309 = icmp eq %struct.__RV_pmd* %308, null
  br i1 %309, label %__RV_pmd_tbl_lookup.exit31, label %310

; <label>:310                                     ; preds = %__RV_trie_get_trie_pmd.exit.i29
  %311 = getelementptr inbounds %struct.__RV_pmd* %308, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303), i32 3
  %312 = load i8* %311, align 1, !tbaa !10
  %313 = icmp eq i8 %312, 0
  br i1 %313, label %__RV_pmd_tbl_lookup.exit31, label %314

; <label>:314                                     ; preds = %310
  %315 = getelementptr inbounds %struct.__RV_pmd* %308, i64 and (i64 lshr (i64 ptrtoint (%struct._IO_FILE** @stderr to i64), i64 3), i64 4194303)
  br label %__RV_pmd_tbl_lookup.exit31

__RV_pmd_tbl_lookup.exit31:                       ; preds = %__RV_trie_get_trie_pmd.exit.i29, %310, %314
  %.0.i.i30 = phi %struct.__RV_pmd* [ %315, %314 ], [ null, %__RV_trie_get_trie_pmd.exit.i29 ], [ null, %310 ]
  %316 = load %struct.__RV_stat_node** @__RV_global_sa, align 8, !tbaa !5
  %317 = call noalias i8* @malloc(i64 32) #9
  %318 = icmp eq i8* %317, null
  br i1 %318, label %__RV_pmd_create.exit33, label %319

; <label>:319                                     ; preds = %__RV_pmd_tbl_lookup.exit31
  %320 = bitcast i8* %317 to %struct.__RV_pmd*
  %321 = getelementptr inbounds i8* %317, i64 24
  call void @llvm.memset.p0i8.i64(i8* %317, i8 0, i64 24, i32 8, i1 false) #9
  store i8 2, i8* %321, align 1, !tbaa !10
  br label %__RV_pmd_create.exit33

__RV_pmd_create.exit33:                           ; preds = %__RV_pmd_tbl_lookup.exit31, %319
  %.0.i.i32 = phi %struct.__RV_pmd* [ null, %__RV_pmd_tbl_lookup.exit31 ], [ %320, %319 ]
  %322 = call %struct.__RV_pmd* @__RV_pmd_set(%struct.__RV_pmd* %.0.i.i32, %struct.__RV_stat_node* %316, i32 2, i8* getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8]* @.str52, i64 1, i64 0)) #9
  %323 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  br label %.outer.i36

.outer.i36:                                       ; preds = %341, %334, %__RV_pmd_create.exit33
  %p.0.ph.i34 = phi i8* [ getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), %__RV_pmd_create.exit33 ], [ %335, %334 ], [ %342, %341 ]
  %fmt_cnt.0.ph.i35 = phi i8 [ 0, %__RV_pmd_create.exit33 ], [ %336, %334 ], [ %343, %341 ]
  br label %.backedge6.i38

.backedge6.i38:                                   ; preds = %.thread5.i46, %328, %.outer.i36
  %p.0.i37 = phi i8* [ %p.0.ph.i34, %.outer.i36 ], [ %329, %328 ], [ %.pre14.i45, %.thread5.i46 ]
  %324 = load i8* %p.0.i37, align 1, !tbaa !29
  switch i8 %324, label %.thread5.i46 [
    i8 0, label %.critedge.i47
    i8 37, label %325
  ]

; <label>:325                                     ; preds = %.backedge6.i38
  %326 = getelementptr inbounds i8* %p.0.i37, i64 1
  %327 = load i8* %326, align 1, !tbaa !29
  switch i8 %327, label %.preheader.i41 [
    i8 37, label %328
    i8 42, label %330
  ]

; <label>:328                                     ; preds = %325
  %329 = getelementptr inbounds i8* %p.0.i37, i64 2
  br label %.backedge6.i38

; <label>:330                                     ; preds = %325
  %331 = getelementptr inbounds i8* %p.0.i37, i64 2
  %332 = load i8* %331, align 1, !tbaa !29
  %333 = icmp eq i8 %332, 100
  br i1 %333, label %334, label %.preheader.i41

; <label>:334                                     ; preds = %330
  %335 = getelementptr inbounds i8* %p.0.i37, i64 3
  %336 = add i8 %fmt_cnt.0.ph.i35, 2
  br label %.outer.i36

.preheader.i41:                                   ; preds = %330, %325, %.backedge.i44
  %337 = phi i8 [ %.pre.i43, %.backedge.i44 ], [ 42, %330 ], [ %327, %325 ]
  %p.1.i39 = phi i8* [ %338, %.backedge.i44 ], [ %p.0.i37, %325 ], [ %p.0.i37, %330 ]
  %338 = getelementptr inbounds i8* %p.1.i39, i64 1
  %.off.i40 = add i8 %337, -48
  %339 = icmp ult i8 %.off.i40, 10
  br i1 %339, label %.backedge.i44, label %340

.backedge.i44:                                    ; preds = %340, %340, %.preheader.i41
  %.phi.trans.insert.i42 = getelementptr inbounds i8* %p.1.i39, i64 2
  %.pre.i43 = load i8* %.phi.trans.insert.i42, align 1, !tbaa !29
  br label %.preheader.i41

; <label>:340                                     ; preds = %.preheader.i41
  switch i8 %337, label %341 [
    i8 46, label %.backedge.i44
    i8 42, label %.backedge.i44
  ]

; <label>:341                                     ; preds = %340
  %342 = getelementptr inbounds i8* %p.1.i39, i64 2
  %343 = add i8 %fmt_cnt.0.ph.i35, 1
  br label %.outer.i36

.thread5.i46:                                     ; preds = %.backedge6.i38
  %.pre14.i45 = getelementptr inbounds i8* %p.0.i37, i64 1
  br label %.backedge6.i38

.critedge.i47:                                    ; preds = %.backedge6.i38
  %344 = icmp eq i8 %fmt_cnt.0.ph.i35, 0
  br i1 %344, label %350, label %345

; <label>:345                                     ; preds = %.critedge.i47
  %346 = zext i8 %fmt_cnt.0.ph.i35 to i32
  %347 = call i64 @fwrite(i8* getelementptr inbounds ([40 x i8]* @.str44, i64 0, i64 0), i64 39, i64 1, %struct._IO_FILE* %323) #11
  %348 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %349 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %348, i8* getelementptr inbounds ([135 x i8]* @.str53, i64 0, i64 0), i32 %346) #11
  br label %350

; <label>:350                                     ; preds = %345, %.critedge.i47
  %351 = bitcast %struct._IO_FILE* %323 to i8*
  %352 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i30, i8* %351, i64 216, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 149, i32 16, i8* getelementptr inbounds ([7 x i8]* @.str47, i64 0, i64 0)) #9
  %353 = ptrtoint i8* %p.0.i37 to i64
  %354 = add i64 %353, add (i64 sub (i64 0, i64 ptrtoint ([2 x i8]* @.str52 to i64)), i64 1)
  %355 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %.0.i.i32, i8* getelementptr inbounds ([2 x i8]* @.str52, i64 0, i64 0), i64 %354, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([8 x i8]* @.str46, i64 0, i64 0), i32 29, i32 19, i8* getelementptr inbounds ([5 x i8]* @.str54, i64 0, i64 0)) #9
  %fputc.i48 = call i32 @fputc(i32 10, %struct._IO_FILE* %323) #11
  %356 = icmp eq %struct.__RV_pmd* %.0.i.i30, null
  br i1 %356, label %__RV_pmd_free_null_ptr.exit.i51, label %357

; <label>:357                                     ; preds = %350
  %358 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i30, i64 0, i32 3
  %359 = load i8* %358, align 1, !tbaa !10
  %360 = icmp eq i8 %359, 2
  br i1 %360, label %361, label %__RV_pmd_free_null_ptr.exit.i51

; <label>:361                                     ; preds = %357
  %362 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i30, i64 0, i32 2
  %363 = load %struct.__RV_stat_node** %362, align 8, !tbaa !12
  %364 = icmp eq %struct.__RV_stat_node* %363, null
  br i1 %364, label %__RV_pmd_free.exit.i.i50, label %365

; <label>:365                                     ; preds = %361
  %366 = getelementptr inbounds %struct.__RV_stat_node* %363, i64 0, i32 1
  %367 = load i64* %366, align 8, !tbaa !7
  switch i64 %367, label %368 [
    i64 0, label %__RV_pmd_free.exit.i.i50
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i49
  ]

; <label>:368                                     ; preds = %365
  %369 = add i64 %367, -1
  store i64 %369, i64* %366, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i.i50

__RV_stat_node_dec.exit.i.i.i.i49:                ; preds = %365
  %370 = getelementptr inbounds %struct.__RV_stat_node* %363, i64 0, i32 0
  %371 = load i32* %370, align 4, !tbaa !9
  %372 = icmp eq i32 %371, 4
  %373 = bitcast %struct.__RV_stat_node* %363 to i8*
  call void @free(i8* %373) #9
  br i1 %372, label %374, label %__RV_pmd_free.exit.i.i50

; <label>:374                                     ; preds = %__RV_stat_node_dec.exit.i.i.i.i49
  %375 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %376 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i30, i64 0, i32 0
  %377 = load i8** %376, align 8, !tbaa !13
  %378 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i30, i64 0, i32 1
  %379 = load i8** %378, align 8, !tbaa !14
  %380 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %375, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %377, i8* %379) #11
  %381 = load i64* @__RV_error_count, align 8, !tbaa !1
  %382 = add i64 %381, 1
  store i64 %382, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i.i50

__RV_pmd_free.exit.i.i50:                         ; preds = %374, %__RV_stat_node_dec.exit.i.i.i.i49, %368, %365, %361
  %383 = bitcast %struct.__RV_pmd* %.0.i.i30 to i8*
  call void @free(i8* %383) #9
  br label %__RV_pmd_free_null_ptr.exit.i51

__RV_pmd_free_null_ptr.exit.i51:                  ; preds = %__RV_pmd_free.exit.i.i50, %357, %350
  %384 = icmp eq %struct.__RV_pmd* %.0.i.i32, null
  br i1 %384, label %_RV_fprintf_103147866642800.exit, label %385

; <label>:385                                     ; preds = %__RV_pmd_free_null_ptr.exit.i51
  %386 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i32, i64 0, i32 3
  %387 = load i8* %386, align 1, !tbaa !10
  %388 = icmp eq i8 %387, 2
  br i1 %388, label %389, label %_RV_fprintf_103147866642800.exit

; <label>:389                                     ; preds = %385
  %390 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i32, i64 0, i32 2
  %391 = load %struct.__RV_stat_node** %390, align 8, !tbaa !12
  %392 = icmp eq %struct.__RV_stat_node* %391, null
  br i1 %392, label %__RV_pmd_free.exit.i2.i53, label %393

; <label>:393                                     ; preds = %389
  %394 = getelementptr inbounds %struct.__RV_stat_node* %391, i64 0, i32 1
  %395 = load i64* %394, align 8, !tbaa !7
  switch i64 %395, label %396 [
    i64 0, label %__RV_pmd_free.exit.i2.i53
    i64 1, label %__RV_stat_node_dec.exit.i.i.i1.i52
  ]

; <label>:396                                     ; preds = %393
  %397 = add i64 %395, -1
  store i64 %397, i64* %394, align 8, !tbaa !7
  br label %__RV_pmd_free.exit.i2.i53

__RV_stat_node_dec.exit.i.i.i1.i52:               ; preds = %393
  %398 = getelementptr inbounds %struct.__RV_stat_node* %391, i64 0, i32 0
  %399 = load i32* %398, align 4, !tbaa !9
  %400 = icmp eq i32 %399, 4
  %401 = bitcast %struct.__RV_stat_node* %391 to i8*
  call void @free(i8* %401) #9
  br i1 %400, label %402, label %__RV_pmd_free.exit.i2.i53

; <label>:402                                     ; preds = %__RV_stat_node_dec.exit.i.i.i1.i52
  %403 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %404 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i32, i64 0, i32 0
  %405 = load i8** %404, align 8, !tbaa !13
  %406 = getelementptr inbounds %struct.__RV_pmd* %.0.i.i32, i64 0, i32 1
  %407 = load i8** %406, align 8, !tbaa !14
  %408 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %403, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %405, i8* %407) #11
  %409 = load i64* @__RV_error_count, align 8, !tbaa !1
  %410 = add i64 %409, 1
  store i64 %410, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_free.exit.i2.i53

__RV_pmd_free.exit.i2.i53:                        ; preds = %402, %__RV_stat_node_dec.exit.i.i.i1.i52, %396, %393, %389
  %411 = bitcast %struct.__RV_pmd* %.0.i.i32 to i8*
  call void @free(i8* %411) #9
  br label %_RV_fprintf_103147866642800.exit

_RV_fprintf_103147866642800.exit:                 ; preds = %__RV_pmd_free_null_ptr.exit.i51, %385, %__RV_pmd_free.exit.i2.i53
  %412 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866639416, i64 0, i32 2
  %413 = load %struct.__RV_stat_node** %412, align 8, !tbaa !12
  %414 = icmp eq %struct.__RV_stat_node* %413, null
  br i1 %414, label %__RV_pmd_dc_snda.exit.i, label %415

; <label>:415                                     ; preds = %_RV_fprintf_103147866642800.exit
  %416 = getelementptr inbounds %struct.__RV_stat_node* %413, i64 0, i32 1
  %417 = load i64* %416, align 8, !tbaa !7
  switch i64 %417, label %418 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:418                                     ; preds = %415
  %419 = add i64 %417, -1
  store i64 %419, i64* %416, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %415
  %420 = getelementptr inbounds %struct.__RV_stat_node* %413, i64 0, i32 0
  %421 = load i32* %420, align 4, !tbaa !9
  %422 = icmp eq i32 %421, 4
  %423 = bitcast %struct.__RV_stat_node* %413 to i8*
  call void @free(i8* %423) #9
  br i1 %422, label %424, label %__RV_pmd_dc_snda.exit.i

; <label>:424                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %425 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %426 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866639416, i64 0, i32 0
  %427 = load i8** %426, align 8, !tbaa !13
  %428 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866639416, i64 0, i32 1
  %429 = load i8** %428, align 8, !tbaa !14
  %430 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %425, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %427, i8* %429) #11
  %431 = load i64* @__RV_error_count, align 8, !tbaa !1
  %432 = add i64 %431, 1
  store i64 %432, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %424, %__RV_stat_node_dec.exit.i.i, %418, %415, %_RV_fprintf_103147866642800.exit
  %433 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866639416, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 24, i32 8, i1 false) #9
  %434 = load i8* %433, align 8, !tbaa !10
  %435 = icmp eq i8 %434, 0
  br i1 %435, label %436, label %__RV_pmd_set_null.exit

; <label>:436                                     ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %433, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %436
  %437 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 0
  store i32 0, i32* %437, align 4, !tbaa !9
  %438 = icmp eq %struct.__RV_stat_node* %.0.i, null
  br i1 %438, label %__RV_stat_node_dec.exit, label %439

; <label>:439                                     ; preds = %__RV_pmd_set_null.exit
  %440 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 1
  %441 = load i64* %440, align 8, !tbaa !7
  switch i64 %441, label %444 [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %442
  ]

; <label>:442                                     ; preds = %439
  %443 = bitcast %struct.__RV_stat_node* %.0.i to i8*
  call void @free(i8* %443) #9
  br label %__RV_stat_node_dec.exit

; <label>:444                                     ; preds = %439
  %445 = add i64 %441, -1
  store i64 %445, i64* %440, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %__RV_pmd_set_null.exit, %439, %442, %444
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @kernel_jacobi_2d_imper(i32 %tsteps, i32 %n, double* %A, double* %B) #0 {
  %_RV_pmd_A_103147866643232 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_B_103147866643360 = alloca %struct.__RV_pmd, align 8
  %1 = call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 1, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866643232 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %8, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %9 = bitcast %struct.__RV_pmd* %_RV_pmd_B_103147866643360 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %9, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %10 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %11 = icmp eq %struct.__RV_hashtbl* %10, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

; <label>:12                                      ; preds = %__RV_stat_node_create.exit
  %13 = call noalias i8* @malloc(i64 32) #9
  %14 = bitcast i8* %13 to %struct.__RV_hashtbl*
  %15 = icmp eq i8* %13, null
  br i1 %15, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, label %16

; <label>:16                                      ; preds = %12
  %17 = call noalias i8* @malloc(i64 8192) #9
  %18 = bitcast i8* %17 to i8**
  %19 = bitcast i8* %13 to i8***
  store i8** %18, i8*** %19, align 8, !tbaa !24
  %20 = icmp eq i8* %17, null
  br i1 %20, label %21, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

; <label>:21                                      ; preds = %16
  call void @free(i8* %13) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i:    ; preds = %21, %12
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %16
  call void @llvm.memset.p0i8.i64(i8* %17, i8 0, i64 8192, i32 8, i1 false) #9
  %22 = getelementptr inbounds i8* %13, i64 8
  %23 = bitcast i8* %22 to i64*
  store i64 1024, i64* %23, align 8, !tbaa !26
  %24 = getelementptr inbounds i8* %13, i64 16
  call void @llvm.memset.p0i8.i64(i8* %24, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %14, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i:     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %__RV_stat_node_create.exit
  %25 = phi %struct.__RV_hashtbl* [ %14, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %10, %__RV_stat_node_create.exit ]
  %26 = getelementptr inbounds %struct.__RV_hashtbl* %25, i64 0, i32 1
  %27 = load i64* %26, align 8, !tbaa !26
  %28 = add i64 %27, -1
  %29 = and i64 %28, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 4))
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %25, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.preheader.i.i.i

.lr.ph.i.preheader.i.i.i:                         ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i, null
  br i1 %38, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.i.i.i

.lr.ph.i.i.i.i:                                   ; preds = %36, %.lr.ph.i.preheader.i.i.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i.i.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %.lr.ph.i.i.i.i
  %43 = icmp ne void ()* %41, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  %44 = icmp eq %struct.__RV_fmd* %39, null
  %or.cond.i = or i1 %43, %44
  br i1 %or.cond.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %45

; <label>:45                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %46 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 0
  %47 = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  %48 = icmp eq %struct.__RV_fmd_pmd* %47, null
  br i1 %48, label %__RV_fmd_tbl_lookup_fpmd.exit, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 1
  %51 = load i8* %50, align 1, !tbaa !21
  %52 = icmp ne i8 %51, 0
  %. = select i1 %52, %struct.__RV_fmd_pmd* %47, %struct.__RV_fmd_pmd* null
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_fmd_tbl_lookup_fpmd.exit:                    ; preds = %36, %49, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %45
  %.0.i.i = phi %struct.__RV_fmd_pmd* [ null, %45 ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i ], [ %., %49 ], [ null, %36 ]
  %53 = call %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, %struct.__RV_fmd_pmd* %.0.i.i)
  %54 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %55 = icmp eq %struct.__RV_hashtbl* %54, null
  br i1 %55, label %56, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5

; <label>:56                                      ; preds = %__RV_fmd_tbl_lookup_fpmd.exit
  %57 = call noalias i8* @malloc(i64 32) #9
  %58 = bitcast i8* %57 to %struct.__RV_hashtbl*
  %59 = icmp eq i8* %57, null
  br i1 %59, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i3, label %60

; <label>:60                                      ; preds = %56
  %61 = call noalias i8* @malloc(i64 8192) #9
  %62 = bitcast i8* %61 to i8**
  %63 = bitcast i8* %57 to i8***
  store i8** %62, i8*** %63, align 8, !tbaa !24
  %64 = icmp eq i8* %61, null
  br i1 %64, label %65, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i4

; <label>:65                                      ; preds = %60
  call void @free(i8* %57) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i3

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i3:   ; preds = %65, %56
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_tbl_lookup_fpmd.exit12

__RV_hashtbl_get_hashtbl_fmd.exit.i.i4:           ; preds = %60
  call void @llvm.memset.p0i8.i64(i8* %61, i8 0, i64 8192, i32 8, i1 false) #9
  %66 = getelementptr inbounds i8* %57, i64 8
  %67 = bitcast i8* %66 to i64*
  store i64 1024, i64* %67, align 8, !tbaa !26
  %68 = getelementptr inbounds i8* %57, i64 16
  call void @llvm.memset.p0i8.i64(i8* %68, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %58, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5:    ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i4, %__RV_fmd_tbl_lookup_fpmd.exit
  %69 = phi %struct.__RV_hashtbl* [ %58, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i4 ], [ %54, %__RV_fmd_tbl_lookup_fpmd.exit ]
  %70 = getelementptr inbounds %struct.__RV_hashtbl* %69, i64 0, i32 1
  %71 = load i64* %70, align 8, !tbaa !26
  %72 = add i64 %71, -1
  %73 = and i64 %72, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 20), i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64)), i64 lshr (i64 ptrtoint (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to i64), i64 12)), i64 4))
  %74 = getelementptr inbounds %struct.__RV_hashtbl* %69, i64 0, i32 0
  %75 = load i8*** %74, align 8, !tbaa !24
  %76 = getelementptr inbounds i8** %75, i64 %73
  %77 = load i8** %76, align 8
  %78 = icmp eq i8* %77, null
  br i1 %78, label %__RV_fmd_tbl_lookup_fpmd.exit12, label %.lr.ph.i.preheader.i.i.i6

.lr.ph.i.preheader.i.i.i6:                        ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5
  %79 = bitcast i8* %77 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i8

; <label>:80                                      ; preds = %.lr.ph.i.i.i.i8
  %81 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 3
  %cur.0.i.i.i.i7 = load %struct.__RV_fmd** %81, align 8
  %82 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i7, null
  br i1 %82, label %__RV_fmd_tbl_lookup_fpmd.exit12, label %.lr.ph.i.i.i.i8

.lr.ph.i.i.i.i8:                                  ; preds = %80, %.lr.ph.i.preheader.i.i.i6
  %83 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i7, %80 ], [ %79, %.lr.ph.i.preheader.i.i.i6 ]
  %84 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 2
  %85 = load void ()** %84, align 8, !tbaa !22
  %86 = icmp ult void ()* %85, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  br i1 %86, label %80, label %__RV_list_find_fmd_ref.exit.i.i.i10

__RV_list_find_fmd_ref.exit.i.i.i10:              ; preds = %.lr.ph.i.i.i.i8
  %87 = icmp ne void ()* %85, bitcast (void (i32, i32, double*, double*)* @kernel_jacobi_2d_imper to void ()*)
  %88 = icmp eq %struct.__RV_fmd* %83, null
  %or.cond.i9 = or i1 %87, %88
  br i1 %or.cond.i9, label %__RV_fmd_tbl_lookup_fpmd.exit12, label %89

; <label>:89                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i.i10
  %90 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 0
  %91 = load %struct.__RV_fmd_pmd** %90, align 8, !tbaa !19
  %92 = icmp eq %struct.__RV_fmd_pmd* %91, null
  br i1 %92, label %__RV_fmd_tbl_lookup_fpmd.exit12, label %93

; <label>:93                                      ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 1
  %95 = load i8* %94, align 1, !tbaa !21
  %96 = icmp ugt i8 %95, 1
  %97 = getelementptr inbounds %struct.__RV_fmd_pmd* %91, i64 1
  %.17 = select i1 %96, %struct.__RV_fmd_pmd* %97, %struct.__RV_fmd_pmd* null
  br label %__RV_fmd_tbl_lookup_fpmd.exit12

__RV_fmd_tbl_lookup_fpmd.exit12:                  ; preds = %80, %93, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i3, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5, %__RV_list_find_fmd_ref.exit.i.i.i10, %89
  %.0.i.i11 = phi %struct.__RV_fmd_pmd* [ null, %89 ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i10 ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i3 ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i5 ], [ %.17, %93 ], [ null, %80 ]
  %98 = call %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %_RV_pmd_B_103147866643360, %struct.__RV_fmd_pmd* %.0.i.i11)
  %99 = icmp sgt i32 %tsteps, 0
  br i1 %99, label %.preheader19.lr.ph, label %._crit_edge28

.preheader19.lr.ph:                               ; preds = %__RV_fmd_tbl_lookup_fpmd.exit12
  %100 = add nsw i32 %n, -1
  %101 = icmp sgt i32 %100, 1
  br label %.preheader19

.preheader19:                                     ; preds = %._crit_edge26, %.preheader19.lr.ph
  %t.027 = phi i32 [ 0, %.preheader19.lr.ph ], [ %164, %._crit_edge26 ]
  br i1 %101, label %.lr.ph.us, label %._crit_edge26

; <label>:102                                     ; preds = %103
  %exitcond40 = icmp eq i32 %143, %100
  br i1 %exitcond40, label %.loopexit, label %.lr.ph.us

; <label>:103                                     ; preds = %103, %.lr.ph.us
  %indvars.iv = phi i64 [ 1, %.lr.ph.us ], [ %indvars.iv.next, %103 ]
  %104 = add nsw i64 %indvars.iv, %148
  %105 = getelementptr inbounds double* %A, i64 %104
  %106 = bitcast double* %105 to i8*
  %107 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %106, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 37, i32 27, i8* getelementptr inbounds ([13 x i8]* @.str51, i64 0, i64 0)) #9
  %108 = load double* %105, align 8, !tbaa !30
  %109 = trunc i64 %indvars.iv to i32
  %110 = add i32 %141, %109
  %111 = sext i32 %110 to i64
  %112 = getelementptr inbounds double* %A, i64 %111
  %113 = bitcast double* %112 to i8*
  %114 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %113, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 38, i32 27, i8* getelementptr inbounds ([19 x i8]* @.str59, i64 0, i64 0)) #9
  %115 = load double* %112, align 8, !tbaa !30
  %116 = fadd double %108, %115
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %117 = add nsw i64 %indvars.iv.next, %148
  %118 = getelementptr inbounds double* %A, i64 %117
  %119 = bitcast double* %118 to i8*
  %120 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %119, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 39, i32 27, i8* getelementptr inbounds ([19 x i8]* @.str60, i64 0, i64 0)) #9
  %121 = load double* %118, align 8, !tbaa !30
  %122 = fadd double %116, %121
  %123 = add nsw i64 %indvars.iv, %149
  %124 = getelementptr inbounds double* %A, i64 %123
  %125 = bitcast double* %124 to i8*
  %126 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %125, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 40, i32 27, i8* getelementptr inbounds ([19 x i8]* @.str61, i64 0, i64 0)) #9
  %127 = load double* %124, align 8, !tbaa !30
  %128 = fadd double %122, %127
  %129 = add nsw i64 %indvars.iv, %150
  %130 = getelementptr inbounds double* %A, i64 %129
  %131 = bitcast double* %130 to i8*
  %132 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %131, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 41, i32 27, i8* getelementptr inbounds ([19 x i8]* @.str62, i64 0, i64 0)) #9
  %133 = load double* %130, align 8, !tbaa !30
  %134 = fadd double %128, %133
  %135 = fmul double %134, 2.000000e-01
  %136 = getelementptr inbounds double* %B, i64 %104
  %137 = bitcast double* %136 to i8*
  %138 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_B_103147866643360, i8* %137, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 36, i32 11, i8* getelementptr inbounds ([13 x i8]* @.str63, i64 0, i64 0)) #9
  store double %135, double* %136, align 8, !tbaa !30
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32
  %exitcond = icmp eq i32 %lftr.wideiv, %100
  br i1 %exitcond, label %102, label %103

.lr.ph.us:                                        ; preds = %.preheader19, %102
  %indvars.iv37 = phi i64 [ %142, %102 ], [ 1, %.preheader19 ]
  %139 = trunc i64 %indvars.iv37 to i32
  %140 = mul nsw i32 %139, %n
  %141 = add i32 %140, -1
  %142 = add nsw i64 %indvars.iv37, 1
  %143 = trunc i64 %142 to i32
  %144 = mul nsw i32 %143, %n
  %145 = add nsw i64 %indvars.iv37, 4294967295
  %146 = trunc i64 %145 to i32
  %147 = mul nsw i32 %146, %n
  %148 = sext i32 %140 to i64
  %149 = sext i32 %144 to i64
  %150 = sext i32 %147 to i64
  br label %103

.loopexit:                                        ; preds = %102
  br i1 %101, label %.lr.ph23.us, label %._crit_edge26

; <label>:151                                     ; preds = %152
  %indvars.iv.next48 = add nuw nsw i64 %indvars.iv47, 1
  %lftr.wideiv49 = trunc i64 %indvars.iv.next48 to i32
  %exitcond50 = icmp eq i32 %lftr.wideiv49, %100
  br i1 %exitcond50, label %._crit_edge26, label %.lr.ph23.us

; <label>:152                                     ; preds = %152, %.lr.ph23.us
  %indvars.iv41 = phi i64 [ 1, %.lr.ph23.us ], [ %indvars.iv.next42, %152 ]
  %153 = add nsw i64 %indvars.iv41, %163
  %154 = getelementptr inbounds double* %B, i64 %153
  %155 = bitcast double* %154 to i8*
  %156 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_B_103147866643360, i8* %155, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 47, i32 26, i8* getelementptr inbounds ([13 x i8]* @.str63, i64 0, i64 0)) #9
  %157 = load double* %154, align 8, !tbaa !30
  %158 = getelementptr inbounds double* %A, i64 %153
  %159 = bitcast double* %158 to i8*
  %160 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866643232, i8* %159, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([23 x i8]* @.str58, i64 0, i64 0), i32 47, i32 11, i8* getelementptr inbounds ([13 x i8]* @.str51, i64 0, i64 0)) #9
  store double %157, double* %158, align 8, !tbaa !30
  %indvars.iv.next42 = add nuw nsw i64 %indvars.iv41, 1
  %lftr.wideiv43 = trunc i64 %indvars.iv.next42 to i32
  %exitcond44 = icmp eq i32 %lftr.wideiv43, %100
  br i1 %exitcond44, label %151, label %152

.lr.ph23.us:                                      ; preds = %.loopexit, %151
  %indvars.iv47 = phi i64 [ %indvars.iv.next48, %151 ], [ 1, %.loopexit ]
  %161 = trunc i64 %indvars.iv47 to i32
  %162 = mul nsw i32 %161, %n
  %163 = sext i32 %162 to i64
  br label %152

._crit_edge26:                                    ; preds = %151, %.preheader19, %.loopexit
  %164 = add nsw i32 %t.027, 1
  %exitcond51 = icmp eq i32 %164, %tsteps
  br i1 %exitcond51, label %._crit_edge28, label %.preheader19

._crit_edge28:                                    ; preds = %._crit_edge26, %__RV_fmd_tbl_lookup_fpmd.exit12
  %165 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866643232, i64 0, i32 2
  %166 = load %struct.__RV_stat_node** %165, align 8, !tbaa !12
  %167 = icmp eq %struct.__RV_stat_node* %166, null
  br i1 %167, label %__RV_pmd_dc_snda.exit.i, label %168

; <label>:168                                     ; preds = %._crit_edge28
  %169 = getelementptr inbounds %struct.__RV_stat_node* %166, i64 0, i32 1
  %170 = load i64* %169, align 8, !tbaa !7
  switch i64 %170, label %171 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:171                                     ; preds = %168
  %172 = add i64 %170, -1
  store i64 %172, i64* %169, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %168
  %173 = getelementptr inbounds %struct.__RV_stat_node* %166, i64 0, i32 0
  %174 = load i32* %173, align 4, !tbaa !9
  %175 = icmp eq i32 %174, 4
  %176 = bitcast %struct.__RV_stat_node* %166 to i8*
  call void @free(i8* %176) #9
  br i1 %175, label %177, label %__RV_pmd_dc_snda.exit.i

; <label>:177                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %178 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %179 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866643232, i64 0, i32 0
  %180 = load i8** %179, align 8, !tbaa !13
  %181 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866643232, i64 0, i32 1
  %182 = load i8** %181, align 8, !tbaa !14
  %183 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %178, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %180, i8* %182) #11
  %184 = load i64* @__RV_error_count, align 8, !tbaa !1
  %185 = add i64 %184, 1
  store i64 %185, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %177, %__RV_stat_node_dec.exit.i.i, %171, %168, %._crit_edge28
  %186 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866643232, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 24, i32 8, i1 false) #9
  %187 = load i8* %186, align 8, !tbaa !10
  %188 = icmp eq i8 %187, 0
  br i1 %188, label %189, label %__RV_pmd_set_null.exit

; <label>:189                                     ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %186, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %189
  %190 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866643360, i64 0, i32 2
  %191 = load %struct.__RV_stat_node** %190, align 8, !tbaa !12
  %192 = icmp eq %struct.__RV_stat_node* %191, null
  br i1 %192, label %__RV_pmd_dc_snda.exit.i14, label %193

; <label>:193                                     ; preds = %__RV_pmd_set_null.exit
  %194 = getelementptr inbounds %struct.__RV_stat_node* %191, i64 0, i32 1
  %195 = load i64* %194, align 8, !tbaa !7
  switch i64 %195, label %196 [
    i64 0, label %__RV_pmd_dc_snda.exit.i14
    i64 1, label %__RV_stat_node_dec.exit.i.i13
  ]

; <label>:196                                     ; preds = %193
  %197 = add i64 %195, -1
  store i64 %197, i64* %194, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i14

__RV_stat_node_dec.exit.i.i13:                    ; preds = %193
  %198 = getelementptr inbounds %struct.__RV_stat_node* %191, i64 0, i32 0
  %199 = load i32* %198, align 4, !tbaa !9
  %200 = icmp eq i32 %199, 4
  %201 = bitcast %struct.__RV_stat_node* %191 to i8*
  call void @free(i8* %201) #9
  br i1 %200, label %202, label %__RV_pmd_dc_snda.exit.i14

; <label>:202                                     ; preds = %__RV_stat_node_dec.exit.i.i13
  %203 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %204 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866643360, i64 0, i32 0
  %205 = load i8** %204, align 8, !tbaa !13
  %206 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866643360, i64 0, i32 1
  %207 = load i8** %206, align 8, !tbaa !14
  %208 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %203, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %205, i8* %207) #11
  %209 = load i64* @__RV_error_count, align 8, !tbaa !1
  %210 = add i64 %209, 1
  store i64 %210, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i14

__RV_pmd_dc_snda.exit.i14:                        ; preds = %202, %__RV_stat_node_dec.exit.i.i13, %196, %193, %__RV_pmd_set_null.exit
  %211 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866643360, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %9, i8 0, i64 24, i32 8, i1 false) #9
  %212 = load i8* %211, align 8, !tbaa !10
  %213 = icmp eq i8 %212, 0
  br i1 %213, label %214, label %__RV_pmd_set_null.exit15

; <label>:214                                     ; preds = %__RV_pmd_dc_snda.exit.i14
  store i8 1, i8* %211, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit15

__RV_pmd_set_null.exit15:                         ; preds = %__RV_pmd_dc_snda.exit.i14, %214
  %215 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 0
  store i32 0, i32* %215, align 4, !tbaa !9
  %216 = icmp eq %struct.__RV_stat_node* %.0.i, null
  br i1 %216, label %__RV_stat_node_dec.exit, label %217

; <label>:217                                     ; preds = %__RV_pmd_set_null.exit15
  %218 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 1
  %219 = load i64* %218, align 8, !tbaa !7
  switch i64 %219, label %222 [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %220
  ]

; <label>:220                                     ; preds = %217
  %221 = bitcast %struct.__RV_stat_node* %.0.i to i8*
  call void @free(i8* %221) #9
  br label %__RV_stat_node_dec.exit

; <label>:222                                     ; preds = %217
  %223 = add i64 %219, -1
  store i64 %223, i64* %218, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %__RV_pmd_set_null.exit15, %217, %220, %222
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @init_array(i32 %n, double* %A, double* %B) #0 {
  %_RV_pmd_A_103147866635968 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_B_103147866636096 = alloca %struct.__RV_pmd, align 8
  %1 = call noalias i8* @malloc(i64 16) #9
  %2 = icmp eq i8* %1, null
  br i1 %2, label %__RV_stat_node_create.exit, label %3

; <label>:3                                       ; preds = %0
  %4 = bitcast i8* %1 to %struct.__RV_stat_node*
  %5 = bitcast i8* %1 to i32*
  store i32 5, i32* %5, align 4, !tbaa !9
  %6 = getelementptr inbounds i8* %1, i64 8
  %7 = bitcast i8* %6 to i64*
  store i64 1, i64* %7, align 8, !tbaa !7
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %0, %3
  %.0.i = phi %struct.__RV_stat_node* [ %4, %3 ], [ null, %0 ]
  %8 = bitcast %struct.__RV_pmd* %_RV_pmd_A_103147866635968 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %8, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %9 = bitcast %struct.__RV_pmd* %_RV_pmd_B_103147866636096 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* %9, i8* bitcast ({ i8*, i8*, %struct.__RV_stat_node*, i8, [7 x i8] }* @init_array._RV_pmd_B_103147866636096 to i8*), i64 32, i32 8, i1 false)
  %10 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %11 = icmp eq %struct.__RV_hashtbl* %10, null
  br i1 %11, label %12, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

; <label>:12                                      ; preds = %__RV_stat_node_create.exit
  %13 = call noalias i8* @malloc(i64 32) #9
  %14 = bitcast i8* %13 to %struct.__RV_hashtbl*
  %15 = icmp eq i8* %13, null
  br i1 %15, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, label %16

; <label>:16                                      ; preds = %12
  %17 = call noalias i8* @malloc(i64 8192) #9
  %18 = bitcast i8* %17 to i8**
  %19 = bitcast i8* %13 to i8***
  store i8** %18, i8*** %19, align 8, !tbaa !24
  %20 = icmp eq i8* %17, null
  br i1 %20, label %21, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

; <label>:21                                      ; preds = %16
  call void @free(i8* %13) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i:    ; preds = %21, %12
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %16
  call void @llvm.memset.p0i8.i64(i8* %17, i8 0, i64 8192, i32 8, i1 false) #9
  %22 = getelementptr inbounds i8* %13, i64 8
  %23 = bitcast i8* %22 to i64*
  store i64 1024, i64* %23, align 8, !tbaa !26
  %24 = getelementptr inbounds i8* %13, i64 16
  call void @llvm.memset.p0i8.i64(i8* %24, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %14, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i:     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %__RV_stat_node_create.exit
  %25 = phi %struct.__RV_hashtbl* [ %14, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %10, %__RV_stat_node_create.exit ]
  %26 = getelementptr inbounds %struct.__RV_hashtbl* %25, i64 0, i32 1
  %27 = load i64* %26, align 8, !tbaa !26
  %28 = add i64 %27, -1
  %29 = and i64 %28, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 4))
  %30 = getelementptr inbounds %struct.__RV_hashtbl* %25, i64 0, i32 0
  %31 = load i8*** %30, align 8, !tbaa !24
  %32 = getelementptr inbounds i8** %31, i64 %29
  %33 = load i8** %32, align 8
  %34 = icmp eq i8* %33, null
  br i1 %34, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.preheader.i.i.i

.lr.ph.i.preheader.i.i.i:                         ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i
  %35 = bitcast i8* %33 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i

; <label>:36                                      ; preds = %.lr.ph.i.i.i.i
  %37 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 3
  %cur.0.i.i.i.i = load %struct.__RV_fmd** %37, align 8
  %38 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i, null
  br i1 %38, label %__RV_fmd_tbl_lookup_fpmd.exit, label %.lr.ph.i.i.i.i

.lr.ph.i.i.i.i:                                   ; preds = %36, %.lr.ph.i.preheader.i.i.i
  %39 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i, %36 ], [ %35, %.lr.ph.i.preheader.i.i.i ]
  %40 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 2
  %41 = load void ()** %40, align 8, !tbaa !22
  %42 = icmp ult void ()* %41, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  br i1 %42, label %36, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %.lr.ph.i.i.i.i
  %43 = icmp ne void ()* %41, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  %44 = icmp eq %struct.__RV_fmd* %39, null
  %or.cond.i = or i1 %43, %44
  br i1 %or.cond.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %45

; <label>:45                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %46 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 0
  %47 = load %struct.__RV_fmd_pmd** %46, align 8, !tbaa !19
  %48 = icmp eq %struct.__RV_fmd_pmd* %47, null
  br i1 %48, label %__RV_fmd_tbl_lookup_fpmd.exit, label %49

; <label>:49                                      ; preds = %45
  %50 = getelementptr inbounds %struct.__RV_fmd* %39, i64 0, i32 1
  %51 = load i8* %50, align 1, !tbaa !21
  %52 = icmp ne i8 %51, 0
  %. = select i1 %52, %struct.__RV_fmd_pmd* %47, %struct.__RV_fmd_pmd* null
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_fmd_tbl_lookup_fpmd.exit:                    ; preds = %36, %49, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %45
  %.0.i.i = phi %struct.__RV_fmd_pmd* [ null, %45 ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i ], [ %., %49 ], [ null, %36 ]
  %53 = call %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %_RV_pmd_A_103147866635968, %struct.__RV_fmd_pmd* %.0.i.i)
  %54 = load %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  %55 = icmp eq %struct.__RV_hashtbl* %54, null
  br i1 %55, label %56, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3

; <label>:56                                      ; preds = %__RV_fmd_tbl_lookup_fpmd.exit
  %57 = call noalias i8* @malloc(i64 32) #9
  %58 = bitcast i8* %57 to %struct.__RV_hashtbl*
  %59 = icmp eq i8* %57, null
  br i1 %59, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1, label %60

; <label>:60                                      ; preds = %56
  %61 = call noalias i8* @malloc(i64 8192) #9
  %62 = bitcast i8* %61 to i8**
  %63 = bitcast i8* %57 to i8***
  store i8** %62, i8*** %63, align 8, !tbaa !24
  %64 = icmp eq i8* %61, null
  br i1 %64, label %65, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2

; <label>:65                                      ; preds = %60
  call void @free(i8* %57) #9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1

__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1:   ; preds = %65, %56
  store %struct.__RV_hashtbl* null, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_fmd_tbl_lookup_fpmd.exit10

__RV_hashtbl_get_hashtbl_fmd.exit.i.i2:           ; preds = %60
  call void @llvm.memset.p0i8.i64(i8* %61, i8 0, i64 8192, i32 8, i1 false) #9
  %66 = getelementptr inbounds i8* %57, i64 8
  %67 = bitcast i8* %66 to i64*
  store i64 1024, i64* %67, align 8, !tbaa !26
  %68 = getelementptr inbounds i8* %57, i64 16
  call void @llvm.memset.p0i8.i64(i8* %68, i8 0, i64 16, i32 8, i1 false) #9
  store %struct.__RV_hashtbl* %58, %struct.__RV_hashtbl** @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !5
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3

__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3:    ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2, %__RV_fmd_tbl_lookup_fpmd.exit
  %69 = phi %struct.__RV_hashtbl* [ %58, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i2 ], [ %54, %__RV_fmd_tbl_lookup_fpmd.exit ]
  %70 = getelementptr inbounds %struct.__RV_hashtbl* %69, i64 0, i32 1
  %71 = load i64* %70, align 8, !tbaa !26
  %72 = add i64 %71, -1
  %73 = and i64 %72, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 7), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12))), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 20), i64 ptrtoint (void (i32, double*, double*)* @init_array to i64)), i64 lshr (i64 ptrtoint (void (i32, double*, double*)* @init_array to i64), i64 12)), i64 4))
  %74 = getelementptr inbounds %struct.__RV_hashtbl* %69, i64 0, i32 0
  %75 = load i8*** %74, align 8, !tbaa !24
  %76 = getelementptr inbounds i8** %75, i64 %73
  %77 = load i8** %76, align 8
  %78 = icmp eq i8* %77, null
  br i1 %78, label %__RV_fmd_tbl_lookup_fpmd.exit10, label %.lr.ph.i.preheader.i.i.i4

.lr.ph.i.preheader.i.i.i4:                        ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3
  %79 = bitcast i8* %77 to %struct.__RV_fmd*
  br label %.lr.ph.i.i.i.i6

; <label>:80                                      ; preds = %.lr.ph.i.i.i.i6
  %81 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 3
  %cur.0.i.i.i.i5 = load %struct.__RV_fmd** %81, align 8
  %82 = icmp eq %struct.__RV_fmd* %cur.0.i.i.i.i5, null
  br i1 %82, label %__RV_fmd_tbl_lookup_fpmd.exit10, label %.lr.ph.i.i.i.i6

.lr.ph.i.i.i.i6:                                  ; preds = %80, %.lr.ph.i.preheader.i.i.i4
  %83 = phi %struct.__RV_fmd* [ %cur.0.i.i.i.i5, %80 ], [ %79, %.lr.ph.i.preheader.i.i.i4 ]
  %84 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 2
  %85 = load void ()** %84, align 8, !tbaa !22
  %86 = icmp ult void ()* %85, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  br i1 %86, label %80, label %__RV_list_find_fmd_ref.exit.i.i.i8

__RV_list_find_fmd_ref.exit.i.i.i8:               ; preds = %.lr.ph.i.i.i.i6
  %87 = icmp ne void ()* %85, bitcast (void (i32, double*, double*)* @init_array to void ()*)
  %88 = icmp eq %struct.__RV_fmd* %83, null
  %or.cond.i7 = or i1 %87, %88
  br i1 %or.cond.i7, label %__RV_fmd_tbl_lookup_fpmd.exit10, label %89

; <label>:89                                      ; preds = %__RV_list_find_fmd_ref.exit.i.i.i8
  %90 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 0
  %91 = load %struct.__RV_fmd_pmd** %90, align 8, !tbaa !19
  %92 = icmp eq %struct.__RV_fmd_pmd* %91, null
  br i1 %92, label %__RV_fmd_tbl_lookup_fpmd.exit10, label %93

; <label>:93                                      ; preds = %89
  %94 = getelementptr inbounds %struct.__RV_fmd* %83, i64 0, i32 1
  %95 = load i8* %94, align 1, !tbaa !21
  %96 = icmp ugt i8 %95, 1
  %97 = getelementptr inbounds %struct.__RV_fmd_pmd* %91, i64 1
  %.15 = select i1 %96, %struct.__RV_fmd_pmd* %97, %struct.__RV_fmd_pmd* null
  br label %__RV_fmd_tbl_lookup_fpmd.exit10

__RV_fmd_tbl_lookup_fpmd.exit10:                  ; preds = %80, %93, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3, %__RV_list_find_fmd_ref.exit.i.i.i8, %89
  %.0.i.i9 = phi %struct.__RV_fmd_pmd* [ null, %89 ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i8 ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread1.i.i1 ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread.i.i3 ], [ %.15, %93 ], [ null, %80 ]
  %98 = call %struct.__RV_pmd* @__RV_pmd_cp_fmd_pmd(%struct.__RV_pmd* %_RV_pmd_B_103147866636096, %struct.__RV_fmd_pmd* %.0.i.i9)
  %99 = icmp sgt i32 %n, 0
  br i1 %99, label %.preheader.lr.ph.split.us, label %._crit_edge18

.preheader.lr.ph.split.us:                        ; preds = %__RV_fmd_tbl_lookup_fpmd.exit10
  %100 = sitofp i32 %n to double
  br label %.lr.ph.us

; <label>:101                                     ; preds = %102
  %indvars.iv.next34 = add nuw nsw i64 %indvars.iv33, 1
  %lftr.wideiv35 = trunc i64 %indvars.iv.next34 to i32
  %exitcond36 = icmp eq i32 %lftr.wideiv35, %n
  br i1 %exitcond36, label %._crit_edge18, label %.lr.ph.us

; <label>:102                                     ; preds = %102, %.lr.ph.us
  %indvars.iv = phi i64 [ 0, %.lr.ph.us ], [ %indvars.iv.next, %102 ]
  %103 = add nsw i64 %indvars.iv, 2
  %104 = trunc i64 %103 to i32
  %105 = sitofp i32 %104 to double
  %106 = fmul double %123, %105
  %107 = fadd double %106, 2.000000e+00
  %108 = fdiv double %107, %100
  %109 = add nsw i64 %indvars.iv, %125
  %110 = getelementptr inbounds double* %A, i64 %109
  %111 = bitcast double* %110 to i8*
  %112 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_A_103147866635968, i8* %111, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([11 x i8]* @.str64, i64 0, i64 0), i32 14, i32 9, i8* getelementptr inbounds ([13 x i8]* @.str51, i64 0, i64 0)) #9
  store double %108, double* %110, align 8, !tbaa !30
  %113 = add nsw i64 %indvars.iv, 3
  %114 = trunc i64 %113 to i32
  %115 = sitofp i32 %114 to double
  %116 = fmul double %123, %115
  %117 = fadd double %116, 3.000000e+00
  %118 = fdiv double %117, %100
  %119 = getelementptr inbounds double* %B, i64 %109
  %120 = bitcast double* %119 to i8*
  %121 = call i8* @__RV_check_dpv(%struct.__RV_pmd* %_RV_pmd_B_103147866636096, i8* %120, i64 8, i8* getelementptr inbounds ([15 x i8]* @.str31, i64 0, i64 0), i8* getelementptr inbounds ([11 x i8]* @.str64, i64 0, i64 0), i32 15, i32 9, i8* getelementptr inbounds ([13 x i8]* @.str63, i64 0, i64 0)) #9
  store double %118, double* %119, align 8, !tbaa !30
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32
  %exitcond = icmp eq i32 %lftr.wideiv, %n
  br i1 %exitcond, label %101, label %102

.lr.ph.us:                                        ; preds = %.preheader.lr.ph.split.us, %101
  %indvars.iv33 = phi i64 [ %indvars.iv.next34, %101 ], [ 0, %.preheader.lr.ph.split.us ]
  %122 = trunc i64 %indvars.iv33 to i32
  %123 = sitofp i32 %122 to double
  %124 = mul nsw i32 %122, %n
  %125 = sext i32 %124 to i64
  br label %102

._crit_edge18:                                    ; preds = %101, %__RV_fmd_tbl_lookup_fpmd.exit10
  %126 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866635968, i64 0, i32 2
  %127 = load %struct.__RV_stat_node** %126, align 8, !tbaa !12
  %128 = icmp eq %struct.__RV_stat_node* %127, null
  br i1 %128, label %__RV_pmd_dc_snda.exit.i, label %129

; <label>:129                                     ; preds = %._crit_edge18
  %130 = getelementptr inbounds %struct.__RV_stat_node* %127, i64 0, i32 1
  %131 = load i64* %130, align 8, !tbaa !7
  switch i64 %131, label %132 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

; <label>:132                                     ; preds = %129
  %133 = add i64 %131, -1
  store i64 %133, i64* %130, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %129
  %134 = getelementptr inbounds %struct.__RV_stat_node* %127, i64 0, i32 0
  %135 = load i32* %134, align 4, !tbaa !9
  %136 = icmp eq i32 %135, 4
  %137 = bitcast %struct.__RV_stat_node* %127 to i8*
  call void @free(i8* %137) #9
  br i1 %136, label %138, label %__RV_pmd_dc_snda.exit.i

; <label>:138                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %139 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %140 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866635968, i64 0, i32 0
  %141 = load i8** %140, align 8, !tbaa !13
  %142 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866635968, i64 0, i32 1
  %143 = load i8** %142, align 8, !tbaa !14
  %144 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %139, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %141, i8* %143) #11
  %145 = load i64* @__RV_error_count, align 8, !tbaa !1
  %146 = add i64 %145, 1
  store i64 %146, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %138, %__RV_stat_node_dec.exit.i.i, %132, %129, %._crit_edge18
  %147 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_A_103147866635968, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %8, i8 0, i64 24, i32 8, i1 false) #9
  %148 = load i8* %147, align 8, !tbaa !10
  %149 = icmp eq i8 %148, 0
  br i1 %149, label %150, label %__RV_pmd_set_null.exit

; <label>:150                                     ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, i8* %147, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %150
  %151 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866636096, i64 0, i32 2
  %152 = load %struct.__RV_stat_node** %151, align 8, !tbaa !12
  %153 = icmp eq %struct.__RV_stat_node* %152, null
  br i1 %153, label %__RV_pmd_dc_snda.exit.i12, label %154

; <label>:154                                     ; preds = %__RV_pmd_set_null.exit
  %155 = getelementptr inbounds %struct.__RV_stat_node* %152, i64 0, i32 1
  %156 = load i64* %155, align 8, !tbaa !7
  switch i64 %156, label %157 [
    i64 0, label %__RV_pmd_dc_snda.exit.i12
    i64 1, label %__RV_stat_node_dec.exit.i.i11
  ]

; <label>:157                                     ; preds = %154
  %158 = add i64 %156, -1
  store i64 %158, i64* %155, align 8, !tbaa !7
  br label %__RV_pmd_dc_snda.exit.i12

__RV_stat_node_dec.exit.i.i11:                    ; preds = %154
  %159 = getelementptr inbounds %struct.__RV_stat_node* %152, i64 0, i32 0
  %160 = load i32* %159, align 4, !tbaa !9
  %161 = icmp eq i32 %160, 4
  %162 = bitcast %struct.__RV_stat_node* %152 to i8*
  call void @free(i8* %162) #9
  br i1 %161, label %163, label %__RV_pmd_dc_snda.exit.i12

; <label>:163                                     ; preds = %__RV_stat_node_dec.exit.i.i11
  %164 = load %struct._IO_FILE** @stderr, align 8, !tbaa !5
  %165 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866636096, i64 0, i32 0
  %166 = load i8** %165, align 8, !tbaa !13
  %167 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866636096, i64 0, i32 1
  %168 = load i8** %167, align 8, !tbaa !14
  %169 = call i32 (%struct._IO_FILE*, i8*, ...)* @fprintf(%struct._IO_FILE* %164, i8* getelementptr inbounds ([43 x i8]* @.str6, i64 0, i64 0), i8* %166, i8* %168) #11
  %170 = load i64* @__RV_error_count, align 8, !tbaa !1
  %171 = add i64 %170, 1
  store i64 %171, i64* @__RV_error_count, align 8, !tbaa !1
  br label %__RV_pmd_dc_snda.exit.i12

__RV_pmd_dc_snda.exit.i12:                        ; preds = %163, %__RV_stat_node_dec.exit.i.i11, %157, %154, %__RV_pmd_set_null.exit
  %172 = getelementptr inbounds %struct.__RV_pmd* %_RV_pmd_B_103147866636096, i64 0, i32 3
  call void @llvm.memset.p0i8.i64(i8* %9, i8 0, i64 24, i32 8, i1 false) #9
  %173 = load i8* %172, align 8, !tbaa !10
  %174 = icmp eq i8 %173, 0
  br i1 %174, label %175, label %__RV_pmd_set_null.exit13

; <label>:175                                     ; preds = %__RV_pmd_dc_snda.exit.i12
  store i8 1, i8* %172, align 8, !tbaa !10
  br label %__RV_pmd_set_null.exit13

__RV_pmd_set_null.exit13:                         ; preds = %__RV_pmd_dc_snda.exit.i12, %175
  %176 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 0
  store i32 0, i32* %176, align 4, !tbaa !9
  %177 = icmp eq %struct.__RV_stat_node* %.0.i, null
  br i1 %177, label %__RV_stat_node_dec.exit, label %178

; <label>:178                                     ; preds = %__RV_pmd_set_null.exit13
  %179 = getelementptr inbounds %struct.__RV_stat_node* %.0.i, i64 0, i32 1
  %180 = load i64* %179, align 8, !tbaa !7
  switch i64 %180, label %183 [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %181
  ]

; <label>:181                                     ; preds = %178
  %182 = bitcast %struct.__RV_stat_node* %.0.i to i8*
  call void @free(i8* %182) #9
  br label %__RV_stat_node_dec.exit

; <label>:183                                     ; preds = %178
  %184 = add i64 %180, -1
  store i64 %184, i64* %179, align 8, !tbaa !7
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %__RV_pmd_set_null.exit13, %178, %181, %183
  ret void
}

attributes #0 = { nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { inlinehint nounwind uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { inlinehint nounwind readonly uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { noreturn nounwind "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { inlinehint nounwind readnone uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readonly uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readonly "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #8 = { "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #9 = { nounwind }
attributes #10 = { nounwind readnone uwtable "less-precise-fpmad"="false" "no-frame-pointer-elim"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #11 = { cold nounwind }
attributes #12 = { noreturn nounwind }

!llvm.ident = !{!0}

!0 = metadata !{metadata !"clang version 3.4 "}
!1 = metadata !{metadata !2, metadata !2, i64 0}
!2 = metadata !{metadata !"long", metadata !3, i64 0}
!3 = metadata !{metadata !"omnipotent char", metadata !4, i64 0}
!4 = metadata !{metadata !"Simple C/C++ TBAA"}
!5 = metadata !{metadata !6, metadata !6, i64 0}
!6 = metadata !{metadata !"any pointer", metadata !3, i64 0}
!7 = metadata !{metadata !8, metadata !2, i64 8}
!8 = metadata !{metadata !"", metadata !3, i64 0, metadata !2, i64 8}
!9 = metadata !{metadata !8, metadata !3, i64 0}
!10 = metadata !{metadata !11, metadata !3, i64 24}
!11 = metadata !{metadata !"__RV_pmd", metadata !6, i64 0, metadata !6, i64 8, metadata !6, i64 16, metadata !3, i64 24}
!12 = metadata !{metadata !11, metadata !6, i64 16}
!13 = metadata !{metadata !11, metadata !6, i64 0}
!14 = metadata !{metadata !11, metadata !6, i64 8}
!15 = metadata !{metadata !16, metadata !6, i64 16}
!16 = metadata !{metadata !"", metadata !6, i64 0, metadata !6, i64 8, metadata !6, i64 16}
!17 = metadata !{metadata !16, metadata !6, i64 0}
!18 = metadata !{metadata !16, metadata !6, i64 8}
!19 = metadata !{metadata !20, metadata !6, i64 0}
!20 = metadata !{metadata !"__RV_fmd", metadata !6, i64 0, metadata !3, i64 8, metadata !6, i64 16, metadata !6, i64 24}
!21 = metadata !{metadata !20, metadata !3, i64 8}
!22 = metadata !{metadata !20, metadata !6, i64 16}
!23 = metadata !{metadata !20, metadata !6, i64 24}
!24 = metadata !{metadata !25, metadata !6, i64 0}
!25 = metadata !{metadata !"", metadata !6, i64 0, metadata !2, i64 8, metadata !2, i64 16, metadata !2, i64 24}
!26 = metadata !{metadata !25, metadata !2, i64 8}
!27 = metadata !{metadata !25, metadata !2, i64 16}
!28 = metadata !{metadata !25, metadata !2, i64 24}
!29 = metadata !{metadata !3, metadata !3, i64 0}
!30 = metadata !{metadata !31, metadata !31, i64 0}
!31 = metadata !{metadata !"double", metadata !3, i64 0}
