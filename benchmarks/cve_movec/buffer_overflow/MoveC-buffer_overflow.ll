; ModuleID = '/workspace/benchmarks/cve_movec/buffer_overflow/MoveC-buffer_overflow.c'
source_filename = "/workspace/benchmarks/cve_movec/buffer_overflow/MoveC-buffer_overflow.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__RV_pmd = type { ptr, ptr, ptr, i8 }
%struct.__RV_stat_node = type { i32, i64 }
%struct.__RV_fmd_pmd = type { ptr, ptr, ptr }
%struct.__RV_fmd = type { ptr, i8, ptr, ptr }
%struct.__RV_hashtbl = type { ptr, i64, i64, i64 }
%struct._IO_FILE = type { i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i32, i32, i64, i16, i8, [1 x i8], ptr, i64, ptr, ptr, ptr, ptr, i64, i32, [20 x i8] }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }

@__RV_error_count = dso_local local_unnamed_addr global i64 0, align 8
@stderr = external global ptr, align 8
@.str = private unnamed_addr constant [20 x i8] c"1 error generated.\0A\00", align 1
@.str.1 = private unnamed_addr constant [23 x i8] c"%lu errors generated.\0A\00", align 1
@.str.3 = private unnamed_addr constant [31 x i8] c"The pmd is [%p, %p), status = \00", align 1
@.str.5 = private unnamed_addr constant [11 x i8] c"(%d, %lu)\0A\00", align 1
@.str.6 = private unnamed_addr constant [43 x i8] c"error: memory leak of the block [%p, %p).\0A\00", align 1
@.str.7 = private unnamed_addr constant [85 x i8] c"error: memory leak of the block [%p, %p), the last pointer is a function parameter.\0A\00", align 1
@_RV_TRIE_PRIMARY_ENTRIES = dso_local local_unnamed_addr constant i64 8388608, align 8
@_RV_TRIE_SECONDARY_ENTRIES = dso_local local_unnamed_addr constant i64 4194304, align 8
@.str.8 = private unnamed_addr constant [27 x i8] c"trie_primary != (void *)-1\00", align 1
@.str.9 = private unnamed_addr constant [62 x i8] c"/workspace/benchmarks/cve_movec/buffer_overflow/_RV_memsafe.c\00", align 1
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
@__RV_static_sa = dso_local local_unnamed_addr global ptr null, align 8
@stdout = external global ptr, align 8
@__RV_global_sa = dso_local local_unnamed_addr global ptr null, align 8
@__RV_library_sa = dso_local local_unnamed_addr global ptr null, align 8
@_RV_strtok.pmd = internal global %struct.__RV_pmd zeroinitializer, align 16
@.str.24 = private unnamed_addr constant [46 x i8] c"error: unhandled call wrapper by pointer %p.\0A\00", align 1
@__RV_function_sa = dso_local local_unnamed_addr global ptr null, align 8
@.str.25 = private unnamed_addr constant [35 x i8] c"examples/cve/cve_buffer_overflow.c\00", align 1
@.str.26 = private unnamed_addr constant [7 x i8] c"strcpy\00", align 1
@.str.27 = private unnamed_addr constant [7 x i8] c"buffer\00", align 1
@.str.28 = private unnamed_addr constant [6 x i8] c"input\00", align 1
@.str.29 = private unnamed_addr constant [12 x i8] c"Buffer: %s\0A\00", align 1
@.str.30 = private unnamed_addr constant [26 x i8] c"Usage: %s <input_string>\0A\00", align 1
@.str.31 = private unnamed_addr constant [5 x i8] c"main\00", align 1
@.str.32 = private unnamed_addr constant [8 x i8] c"argv[0]\00", align 1
@.str.33 = private unnamed_addr constant [8 x i8] c"argv[1]\00", align 1
@.str.34 = private unnamed_addr constant [59 x i8] c"examples/cve/cve_buffer_overflow.c: In function 'printf':\0A\00", align 1
@.str.35 = private unnamed_addr constant [164 x i8] c"examples/cve/cve_buffer_overflow.c:9:12: error: the format string \22Buffer: %%s\\n\22 takes %d format specifiers but printf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str.36 = private unnamed_addr constant [7 x i8] c"printf\00", align 1
@.str.37 = private unnamed_addr constant [15 x i8] c"\22Buffer: %s\\n\22\00", align 1
@.str.38 = private unnamed_addr constant [179 x i8] c"examples/cve/cve_buffer_overflow.c:14:16: error: the format string \22Usage: %%s <input_string>\\n\22 takes %d format specifiers but printf has only 1 data arguments. [spatial error]\0A\00", align 1
@.str.39 = private unnamed_addr constant [29 x i8] c"\22Usage: %s <input_string>\\n\22\00", align 1
@str = private unnamed_addr constant [24 x i8] c"The pmd does not exist.\00", align 1
@str.42 = private unnamed_addr constant [7 x i8] c"(null)\00", align 1

; Function Attrs: nounwind uwtable
define dso_local void @__RV_print_error_count() local_unnamed_addr #0 {
entry:
  tail call void @__RV_global_clear_code()
  %0 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %cmp = icmp eq i64 %0, 1
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %1 = load ptr, ptr @stderr, align 8, !tbaa !9
  %2 = tail call i64 @fwrite(ptr nonnull @.str, i64 19, i64 1, ptr %1) #37
  %.pr = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %3 = phi i64 [ %.pr, %if.then ], [ %0, %entry ]
  %cmp1 = icmp ugt i64 %3, 1
  br i1 %cmp1, label %if.then2, label %if.end4

if.then2:                                         ; preds = %if.end
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call3 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.1, i64 noundef %3) #37
  br label %if.end4

if.end4:                                          ; preds = %if.then2, %if.end
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_global_clear_code() local_unnamed_addr #0 {
entry:
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stdin)
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stdout)
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stderr)
  %0 = load ptr, ptr @__RV_library_sa, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %__RV_stat_node_dec.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %if.then6.i
  ]

if.then6.i:                                       ; preds = %if.end.i
  tail call void @free(ptr noundef nonnull %0) #38
  br label %__RV_stat_node_dec.exit

if.else.i:                                        ; preds = %if.end.i
  %dec.i = add i64 %1, -1
  store i64 %dec.i, ptr %count.i, align 8, !tbaa !11
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %entry, %if.end.i, %if.then6.i, %if.else.i
  %2 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %cmp.i4 = icmp eq ptr %2, null
  br i1 %cmp.i4, label %__RV_stat_node_dec.exit13, label %if.end.i5

if.end.i5:                                        ; preds = %__RV_stat_node_dec.exit
  %count.i6 = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i64 0, i32 1
  %3 = load i64, ptr %count.i6, align 8, !tbaa !11
  switch i64 %3, label %if.else.i11 [
    i64 0, label %__RV_stat_node_dec.exit13
    i64 1, label %if.then6.i7
  ]

if.then6.i7:                                      ; preds = %if.end.i5
  tail call void @free(ptr noundef nonnull %2) #38
  br label %__RV_stat_node_dec.exit13

if.else.i11:                                      ; preds = %if.end.i5
  %dec.i12 = add i64 %3, -1
  store i64 %dec.i12, ptr %count.i6, align 8, !tbaa !11
  br label %__RV_stat_node_dec.exit13

__RV_stat_node_dec.exit13:                        ; preds = %__RV_stat_node_dec.exit, %if.end.i5, %if.then6.i7, %if.else.i11
  %4 = load ptr, ptr @__RV_global_sa, align 8, !tbaa !9
  %cmp.i14 = icmp eq ptr %4, null
  br i1 %cmp.i14, label %__RV_stat_node_dec.exit23, label %if.end.i15

if.end.i15:                                       ; preds = %__RV_stat_node_dec.exit13
  %count.i16 = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i16, align 8, !tbaa !11
  switch i64 %5, label %if.else.i21 [
    i64 0, label %__RV_stat_node_dec.exit23
    i64 1, label %if.then6.i17
  ]

if.then6.i17:                                     ; preds = %if.end.i15
  tail call void @free(ptr noundef nonnull %4) #38
  br label %__RV_stat_node_dec.exit23

if.else.i21:                                      ; preds = %if.end.i15
  %dec.i22 = add i64 %5, -1
  store i64 %dec.i22, ptr %count.i16, align 8, !tbaa !11
  br label %__RV_stat_node_dec.exit23

__RV_stat_node_dec.exit23:                        ; preds = %__RV_stat_node_dec.exit13, %if.end.i15, %if.then6.i17, %if.else.i21
  %6 = load ptr, ptr @__RV_function_sa, align 8, !tbaa !9
  %cmp.i24 = icmp eq ptr %6, null
  br i1 %cmp.i24, label %__RV_stat_node_dec.exit33, label %if.end.i25

if.end.i25:                                       ; preds = %__RV_stat_node_dec.exit23
  %count.i26 = getelementptr inbounds %struct.__RV_stat_node, ptr %6, i64 0, i32 1
  %7 = load i64, ptr %count.i26, align 8, !tbaa !11
  switch i64 %7, label %if.else.i31 [
    i64 0, label %__RV_stat_node_dec.exit33
    i64 1, label %if.then6.i27
  ]

if.then6.i27:                                     ; preds = %if.end.i25
  tail call void @free(ptr noundef nonnull %6) #38
  br label %__RV_stat_node_dec.exit33

if.else.i31:                                      ; preds = %if.end.i25
  %dec.i32 = add i64 %7, -1
  store i64 %dec.i32, ptr %count.i26, align 8, !tbaa !11
  br label %__RV_stat_node_dec.exit33

__RV_stat_node_dec.exit33:                        ; preds = %__RV_stat_node_dec.exit23, %if.end.i25, %if.then6.i27, %if.else.i31
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) #1

; Function Attrs: inlinehint mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias ptr @__RV_stat_node_create(i32 noundef %stat, i64 noundef %count) local_unnamed_addr #2 {
entry:
  %call = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  store i32 %stat, ptr %call, align 8, !tbaa !13
  %count2 = getelementptr inbounds %struct.__RV_stat_node, ptr %call, i64 0, i32 1
  store i64 %count, ptr %count2, align 8, !tbaa !11
  br label %cleanup

cleanup:                                          ; preds = %entry, %if.end
  ret ptr %call
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #3

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #3

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @__RV_stat_node_get_stat(ptr noundef readonly %snda) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %snda, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %0 = load i32, ptr %snda, align 8, !tbaa !13
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi i32 [ %0, %if.end ], [ 0, %entry ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @__RV_stat_node_get_count(ptr noundef readonly %snda) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %snda, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %0 = load i64, ptr %count, align 8, !tbaa !11
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi i64 [ %0, %if.end ], [ 0, %entry ]
  ret i64 %retval.0
}

; Function Attrs: inlinehint mustprogress nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define dso_local i32 @__RV_stat_node_dec(ptr noundef %snda) local_unnamed_addr #6 {
entry:
  %cmp = icmp eq ptr %snda, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %0 = load i64, ptr %count, align 8, !tbaa !11
  switch i64 %0, label %if.else [
    i64 0, label %cleanup
    i64 1, label %if.then6
  ]

if.then6:                                         ; preds = %if.end
  %1 = load i32, ptr %snda, align 8, !tbaa !13
  %cmp7 = icmp eq i32 %1, 4
  %spec.select = zext i1 %cmp7 to i32
  tail call void @free(ptr noundef nonnull %snda) #38
  br label %cleanup

if.else:                                          ; preds = %if.end
  %dec = add i64 %0, -1
  store i64 %dec, ptr %count, align 8, !tbaa !11
  br label %cleanup

cleanup:                                          ; preds = %if.then6, %if.else, %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ 0, %if.end ], [ %spec.select, %if.then6 ], [ 0, %if.else ]
  ret i32 %retval.0
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr nocapture noundef) local_unnamed_addr #7

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @__RV_stat_node_inc(ptr noundef %snda) local_unnamed_addr #8 {
entry:
  %cmp = icmp eq ptr %snda, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %0 = load i64, ptr %count, align 8, !tbaa !11
  %inc = add i64 %0, 1
  store i64 %inc, ptr %count, align 8, !tbaa !11
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_create(ptr noundef readnone %ptra, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) local_unnamed_addr #9 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_pmd_create_null.exit, label %__RV_pmd_init_null.exit.i

__RV_pmd_init_null.exit.i:                        ; preds = %entry
  %cmp.i.i = icmp eq ptr %ptra, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call.i, i8 0, i64 24, i1 false)
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i, i64 0, i32 3
  %..i.i = select i1 %cmp.i.i, i8 2, i8 1
  store i8 %..i.i, ptr %pmdflag.i.i, align 8, !tbaa !14
  br label %__RV_pmd_create_null.exit

__RV_pmd_create_null.exit:                        ; preds = %entry, %__RV_pmd_init_null.exit.i
  %call1 = tail call ptr @__RV_pmd_set(ptr noundef %call.i, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound)
  ret ptr %call.i
}

; Function Attrs: inlinehint mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias ptr @__RV_pmd_create_null(ptr noundef readnone %ptra) local_unnamed_addr #2 {
entry:
  %call = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %cleanup, label %__RV_pmd_init_null.exit

__RV_pmd_init_null.exit:                          ; preds = %entry
  %cmp.i = icmp eq ptr %ptra, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call, i8 0, i64 24, i1 false)
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %call, i64 0, i32 3
  %..i = select i1 %cmp.i, i8 2, i8 1
  store i8 %..i, ptr %pmdflag.i, align 8, !tbaa !14
  br label %cleanup

cleanup:                                          ; preds = %entry, %__RV_pmd_init_null.exit
  ret ptr %call
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_set(ptr noundef returned %pmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %cmp1.not = icmp eq ptr %snda, null
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  br i1 %cmp1.not, label %if.end.i, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %if.end
  %cmp2.i = icmp eq ptr %0, %snda
  br i1 %cmp2.i, label %if.end7, label %if.end.i.i

if.end.i.i:                                       ; preds = %lor.lhs.false.i
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.end.i10.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %if.end.i10.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %if.end.i10.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %if.end.i10.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end.i10.i

if.end.i10.i:                                     ; preds = %if.end.i.i, %if.end.i.i.i, %if.else.i.i.i, %__RV_stat_node_dec.exit.i.i, %if.then4.i.i
  store ptr %snda, ptr %snda.i, align 8, !tbaa !16
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %7 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %7, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %if.end7

if.end.i:                                         ; preds = %if.end
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_dc_snda.exit, label %if.end.i.i27

if.end.i.i27:                                     ; preds = %if.end.i
  %count.i.i28 = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %8 = load i64, ptr %count.i.i28, align 8, !tbaa !11
  switch i64 %8, label %if.else.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i27
  %dec.i.i = add i64 %8, -1
  store i64 %dec.i.i, ptr %count.i.i28, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i27
  %9 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %9, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then4.i, label %__RV_pmd_dc_snda.exit

if.then4.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %10 = load ptr, ptr @stderr, align 8, !tbaa !9
  %11 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %12 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call5.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.6, ptr noundef %11, ptr noundef %12) #37
  %13 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %13, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %if.end.i, %if.end.i.i27, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then4.i
  store ptr null, ptr %snda.i, align 8, !tbaa !16
  %cmp3.not = icmp eq i32 %stat, 0
  br i1 %cmp3.not, label %if.end7, label %if.then4

if.then4:                                         ; preds = %__RV_pmd_dc_snda.exit
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29 = icmp eq ptr %call.i, null
  br i1 %cmp.i29, label %__RV_stat_node_create.exit, label %if.end.i30

if.end.i30:                                       ; preds = %if.then4
  store i32 %stat, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 1, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %if.then4, %if.end.i30
  store ptr %call.i, ptr %snda.i, align 8, !tbaa !16
  br label %if.end7

if.end7:                                          ; preds = %if.end.i10.i, %lor.lhs.false.i, %__RV_pmd_dc_snda.exit, %__RV_stat_node_create.exit
  store ptr %base, ptr %pmd, align 8, !tbaa !17
  %bound9 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  store ptr %bound, ptr %bound9, align 8, !tbaa !18
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %14 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp10 = icmp eq i8 %14, 0
  br i1 %cmp10, label %if.then12, label %return

if.then12:                                        ; preds = %if.end7
  store i8 1, ptr %pmdflag, align 8, !tbaa !14
  br label %return

return:                                           ; preds = %if.end7, %if.then12, %entry
  ret ptr %pmd
}

; Function Attrs: inlinehint mustprogress nofree nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @__RV_pmd_init_null(ptr noundef writeonly %pmd, ptr noundef readnone %ptra) local_unnamed_addr #10 {
entry:
  %tobool.not = icmp eq ptr %pmd, null
  br i1 %tobool.not, label %if.end3, label %if.end

if.end:                                           ; preds = %entry
  %cmp = icmp eq ptr %ptra, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %pmd, i8 0, i64 24, i1 false)
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %. = select i1 %cmp, i8 2, i8 1
  store i8 %., ptr %pmdflag, align 8, !tbaa !14
  br label %if.end3

if.end3:                                          ; preds = %if.end, %entry
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_free(ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end.i

if.end.i:                                         ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_dc_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %1, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then4.i, label %__RV_pmd_dc_snda.exit

if.then4.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call5.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %6, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %if.end.i, %if.end.i.i, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then4.i
  tail call void @free(ptr noundef nonnull %pmd) #38
  br label %return

return:                                           ; preds = %entry, %__RV_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_dc_snda(ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %if.end6, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i [
    i64 0, label %if.end6
    i64 1, label %__RV_stat_node_dec.exit
  ]

if.else.i:                                        ; preds = %if.end.i
  %dec.i = add i64 %1, -1
  store i64 %dec.i, ptr %count.i, align 8, !tbaa !11
  br label %if.end6

__RV_stat_node_dec.exit:                          ; preds = %if.end.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not, label %if.then4, label %if.end6

if.then4:                                         ; preds = %__RV_stat_node_dec.exit
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound, align 8, !tbaa !18
  %call5 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc = add i64 %6, 1
  store i64 %inc, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end6

if.end6:                                          ; preds = %if.else.i, %if.end.i, %if.end, %if.then4, %__RV_stat_node_dec.exit
  store ptr null, ptr %snda, align 8, !tbaa !16
  br label %cleanup

cleanup:                                          ; preds = %entry, %if.end6
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_free_null_ptr(ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %if.end4, label %if.end

if.end:                                           ; preds = %entry
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp1 = icmp eq i8 %0, 2
  br i1 %cmp1, label %if.end.i.i, label %if.end4

if.end.i.i:                                       ; preds = %if.end
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i, label %__RV_pmd_free.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_free.exit
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_free.exit

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %7, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit

__RV_pmd_free.exit:                               ; preds = %if.end.i.i, %if.end.i.i.i, %if.else.i.i.i, %__RV_stat_node_dec.exit.i.i, %if.then4.i.i
  tail call void @free(ptr noundef nonnull %pmd) #38
  br label %if.end4

if.end4:                                          ; preds = %entry, %__RV_pmd_free.exit, %if.end
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @__RV_pmd_is_null(ptr noundef readonly %pmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %land.lhs.true, label %if.end6

land.lhs.true:                                    ; preds = %if.end
  %1 = load ptr, ptr %pmd, align 8, !tbaa !17
  %cmp2 = icmp eq ptr %1, null
  br i1 %cmp2, label %land.lhs.true3, label %if.end6

land.lhs.true3:                                   ; preds = %land.lhs.true
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %2 = load ptr, ptr %bound, align 8, !tbaa !18
  %cmp4 = icmp eq ptr %2, null
  br i1 %cmp4, label %return, label %if.end6

if.end6:                                          ; preds = %land.lhs.true3, %land.lhs.true, %if.end
  br label %return

return:                                           ; preds = %land.lhs.true3, %entry, %if.end6
  %retval.0 = phi i32 [ 0, %if.end6 ], [ 1, %entry ], [ 1, %land.lhs.true3 ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_pmd_get_base(ptr noundef readonly %pmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %0 = load ptr, ptr %pmd, align 8, !tbaa !17
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_pmd_get_bound(ptr noundef readonly %pmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %0 = load ptr, ptr %bound, align 8, !tbaa !18
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_pmd_get_snda(ptr noundef readonly %pmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @__RV_pmd_get_stat(ptr noundef readonly %pmd) local_unnamed_addr #11 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %return, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %1 = load i32, ptr %0, align 8, !tbaa !13
  br label %return

return:                                           ; preds = %if.end.i, %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %1, %if.end.i ], [ 0, %if.end ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i64 @__RV_pmd_get_count(ptr noundef readonly %pmd) local_unnamed_addr #11 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %return, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i, align 8, !tbaa !11
  br label %return

return:                                           ; preds = %if.end.i, %if.end, %entry
  %retval.0 = phi i64 [ 0, %entry ], [ %1, %if.end.i ], [ 0, %if.end ]
  ret i64 %retval.0
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local void @__RV_pmd_print(ptr noundef readonly %pmd) local_unnamed_addr #12 {
entry:
  %tobool.not = icmp eq ptr %pmd, null
  br i1 %tobool.not, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %if.end9

if.else:                                          ; preds = %entry
  %0 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %1 = load ptr, ptr %bound, align 8, !tbaa !18
  %call1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, ptr noundef %0, ptr noundef %1)
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %2 = load ptr, ptr %snda, align 8, !tbaa !16
  %tobool2.not = icmp eq ptr %2, null
  br i1 %tobool2.not, label %if.then3, label %if.else5

if.then3:                                         ; preds = %if.else
  %puts15 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  br label %if.end9

if.else5:                                         ; preds = %if.else
  %3 = load i32, ptr %2, align 8, !tbaa !13
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i64 0, i32 1
  %4 = load i64, ptr %count, align 8, !tbaa !11
  %call8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %3, i64 noundef %4)
  br label %if.end9

if.end9:                                          ; preds = %if.then3, %if.else5, %if.then
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) #1

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @__RV_pmd_set_base(ptr noundef writeonly %pmd, ptr noundef %base) local_unnamed_addr #13 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  store ptr %base, ptr %pmd, align 8, !tbaa !17
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @__RV_pmd_set_bound(ptr noundef writeonly %pmd, ptr noundef %bound) local_unnamed_addr #13 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %bound1 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  store ptr %bound, ptr %bound1, align 8, !tbaa !18
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_c_snda(ptr noundef %pmd, ptr noundef %snda) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %snda1 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda1, align 8, !tbaa !16
  %cmp2 = icmp eq ptr %0, %snda
  br i1 %cmp2, label %return, label %if.end.i

if.end.i:                                         ; preds = %lor.lhs.false
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_dc_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %1, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then4.i, label %__RV_pmd_dc_snda.exit

if.then4.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call5.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %6, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %if.end.i, %if.end.i.i, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then4.i
  store ptr %snda, ptr %snda1, align 8, !tbaa !16
  %cmp.i9 = icmp eq ptr %snda, null
  br i1 %cmp.i9, label %return, label %if.end.i10

if.end.i10:                                       ; preds = %__RV_pmd_dc_snda.exit
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %7 = load i64, ptr %count.i, align 8, !tbaa !11
  %inc.i11 = add i64 %7, 1
  store i64 %inc.i11, ptr %count.i, align 8, !tbaa !11
  br label %return

return:                                           ; preds = %if.end.i10, %__RV_pmd_dc_snda.exit, %entry, %lor.lhs.false
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none) uwtable
define dso_local void @__RV_pmd_set_stat(ptr noundef readonly %pmd, i32 noundef %stat) local_unnamed_addr #14 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %return, label %if.end

if.end:                                           ; preds = %lor.lhs.false
  store i32 %stat, ptr %0, align 8, !tbaa !13
  br label %return

return:                                           ; preds = %entry, %lor.lhs.false, %if.end
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_set_ret(ptr noundef %pmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound, ptr noundef readnone returned %ret) local_unnamed_addr #9 {
entry:
  %call = tail call ptr @__RV_pmd_set(ptr noundef %pmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound)
  ret ptr %ret
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_set_null(ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %if.end5, label %if.end.i

if.end.i:                                         ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_dc_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %1, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then4.i, label %__RV_pmd_dc_snda.exit

if.then4.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call5.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %6, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit

__RV_pmd_dc_snda.exit:                            ; preds = %if.end.i, %if.end.i.i, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then4.i
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp1 = icmp eq i8 %7, 0
  br i1 %cmp1, label %if.then3, label %if.end5

if.then3:                                         ; preds = %__RV_pmd_dc_snda.exit
  store i8 1, ptr %pmdflag, align 8, !tbaa !14
  br label %if.end5

if.end5:                                          ; preds = %entry, %if.then3, %__RV_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_cp_pmd(ptr noundef returned %pmd, ptr noundef readonly %pmd2) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %cmp1 = icmp eq ptr %pmd2, null
  br i1 %cmp1, label %if.end.i.i, label %lor.lhs.false.i

if.end.i.i:                                       ; preds = %if.end
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %return.sink.split, label %return

lor.lhs.false.i:                                  ; preds = %if.end
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd2, i64 0, i32 2
  %8 = load ptr, ptr %snda, align 8, !tbaa !16
  %snda1.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda1.i, align 8, !tbaa !16
  %cmp2.i = icmp eq ptr %9, %8
  br i1 %cmp2.i, label %__RV_pmd_c_snda.exit, label %if.end.i.i23

if.end.i.i23:                                     ; preds = %lor.lhs.false.i
  %cmp.i.i.i24 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i24, label %__RV_pmd_dc_snda.exit.i29, label %if.end.i.i.i25

if.end.i.i.i25:                                   ; preds = %if.end.i.i23
  %count.i.i.i26 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i26, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i34 [
    i64 0, label %__RV_pmd_dc_snda.exit.i29
    i64 1, label %__RV_stat_node_dec.exit.i.i27
  ]

if.else.i.i.i34:                                  ; preds = %if.end.i.i.i25
  %dec.i.i.i35 = add i64 %10, -1
  store i64 %dec.i.i.i35, ptr %count.i.i.i26, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i29

__RV_stat_node_dec.exit.i.i27:                    ; preds = %if.end.i.i.i25
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i28 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i28, label %if.then4.i.i30, label %__RV_pmd_dc_snda.exit.i29

if.then4.i.i30:                                   ; preds = %__RV_stat_node_dec.exit.i.i27
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i31, align 8, !tbaa !18
  %call5.i.i32 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i33 = add i64 %15, 1
  store i64 %inc.i.i33, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i29

__RV_pmd_dc_snda.exit.i29:                        ; preds = %if.then4.i.i30, %__RV_stat_node_dec.exit.i.i27, %if.else.i.i.i34, %if.end.i.i.i25, %if.end.i.i23
  store ptr %8, ptr %snda1.i, align 8, !tbaa !16
  %cmp.i9.i = icmp eq ptr %8, null
  br i1 %cmp.i9.i, label %__RV_pmd_c_snda.exit, label %if.end.i10.i

if.end.i10.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i29
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %16 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %16, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %lor.lhs.false.i, %__RV_pmd_dc_snda.exit.i29, %if.end.i10.i
  %17 = load <2 x ptr>, ptr %pmd2, align 8, !tbaa !9
  store <2 x ptr> %17, ptr %pmd, align 8, !tbaa !9
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %18 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp5 = icmp eq i8 %18, 0
  br i1 %cmp5, label %return.sink.split, label %return

return.sink.split:                                ; preds = %__RV_pmd_c_snda.exit, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag, %__RV_pmd_c_snda.exit ]
  store i8 1, ptr %pmdflag.i.sink, align 8, !tbaa !14
  br label %return

return:                                           ; preds = %return.sink.split, %__RV_pmd_dc_snda.exit.i, %__RV_pmd_c_snda.exit, %entry
  ret ptr %pmd
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_cp_pmd_ret(ptr noundef %pmd, ptr noundef %pmd2, ptr noundef readnone returned %ret) local_unnamed_addr #9 {
entry:
  %call = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %pmd, ptr noundef %pmd2)
  ret ptr %ret
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_cp_fmd_pmd(ptr noundef returned %pmd, ptr noundef readonly %fpmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %cmp1 = icmp eq ptr %fpmd, null
  br i1 %cmp1, label %if.end.i.i, label %lor.lhs.false.i

if.end.i.i:                                       ; preds = %if.end
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %return.sink.split, label %return

lor.lhs.false.i:                                  ; preds = %if.end
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %8 = load ptr, ptr %snda, align 8, !tbaa !19
  %snda1.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda1.i, align 8, !tbaa !16
  %cmp2.i = icmp eq ptr %9, %8
  br i1 %cmp2.i, label %__RV_pmd_c_snda.exit, label %if.end.i.i23

if.end.i.i23:                                     ; preds = %lor.lhs.false.i
  %cmp.i.i.i24 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i24, label %__RV_pmd_dc_snda.exit.i29, label %if.end.i.i.i25

if.end.i.i.i25:                                   ; preds = %if.end.i.i23
  %count.i.i.i26 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i26, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i34 [
    i64 0, label %__RV_pmd_dc_snda.exit.i29
    i64 1, label %__RV_stat_node_dec.exit.i.i27
  ]

if.else.i.i.i34:                                  ; preds = %if.end.i.i.i25
  %dec.i.i.i35 = add i64 %10, -1
  store i64 %dec.i.i.i35, ptr %count.i.i.i26, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i29

__RV_stat_node_dec.exit.i.i27:                    ; preds = %if.end.i.i.i25
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i28 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i28, label %if.then4.i.i30, label %__RV_pmd_dc_snda.exit.i29

if.then4.i.i30:                                   ; preds = %__RV_stat_node_dec.exit.i.i27
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i31, align 8, !tbaa !18
  %call5.i.i32 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i33 = add i64 %15, 1
  store i64 %inc.i.i33, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i29

__RV_pmd_dc_snda.exit.i29:                        ; preds = %if.then4.i.i30, %__RV_stat_node_dec.exit.i.i27, %if.else.i.i.i34, %if.end.i.i.i25, %if.end.i.i23
  store ptr %8, ptr %snda1.i, align 8, !tbaa !16
  %cmp.i9.i = icmp eq ptr %8, null
  br i1 %cmp.i9.i, label %__RV_pmd_c_snda.exit, label %if.end.i10.i

if.end.i10.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i29
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %16 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %16, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %lor.lhs.false.i, %__RV_pmd_dc_snda.exit.i29, %if.end.i10.i
  %17 = load <2 x ptr>, ptr %fpmd, align 8, !tbaa !9
  store <2 x ptr> %17, ptr %pmd, align 8, !tbaa !9
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %18 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp5 = icmp eq i8 %18, 0
  br i1 %cmp5, label %return.sink.split, label %return

return.sink.split:                                ; preds = %__RV_pmd_c_snda.exit, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag, %__RV_pmd_c_snda.exit ]
  store i8 1, ptr %pmdflag.i.sink, align 8, !tbaa !14
  br label %return

return:                                           ; preds = %return.sink.split, %__RV_pmd_dc_snda.exit.i, %__RV_pmd_c_snda.exit, %entry
  ret ptr %pmd
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @__RV_fmd_pmd_is_null(ptr noundef readonly %fpmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !19
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %land.lhs.true, label %if.end6

land.lhs.true:                                    ; preds = %if.end
  %1 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %cmp2 = icmp eq ptr %1, null
  br i1 %cmp2, label %land.lhs.true3, label %if.end6

land.lhs.true3:                                   ; preds = %land.lhs.true
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %2 = load ptr, ptr %bound, align 8, !tbaa !22
  %cmp4 = icmp eq ptr %2, null
  br i1 %cmp4, label %return, label %if.end6

if.end6:                                          ; preds = %land.lhs.true3, %land.lhs.true, %if.end
  br label %return

return:                                           ; preds = %land.lhs.true3, %entry, %if.end6
  %retval.0 = phi i32 [ 0, %if.end6 ], [ 1, %entry ], [ 1, %land.lhs.true3 ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_fmd_pmd_get_base(ptr noundef readonly %fpmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %0 = load ptr, ptr %fpmd, align 8, !tbaa !21
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_fmd_pmd_get_bound(ptr noundef readonly %fpmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %0 = load ptr, ptr %bound, align 8, !tbaa !22
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_fmd_pmd_get_snda(ptr noundef readonly %fpmd) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !19
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi ptr [ %0, %if.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @__RV_fmd_pmd_get_stat(ptr noundef readonly %fpmd) local_unnamed_addr #11 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !19
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %return, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %1 = load i32, ptr %0, align 8, !tbaa !13
  br label %return

return:                                           ; preds = %if.end.i, %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %1, %if.end.i ], [ 0, %if.end ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_pmd_dc_snda(ptr noundef %fpmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !19
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %if.end4, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i [
    i64 0, label %if.end4
    i64 1, label %__RV_stat_node_dec.exit
  ]

if.else.i:                                        ; preds = %if.end.i
  %dec.i = add i64 %1, -1
  store i64 %dec.i, ptr %count.i, align 8, !tbaa !11
  br label %if.end4

__RV_stat_node_dec.exit:                          ; preds = %if.end.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not, label %if.then2, label %if.end4

if.then2:                                         ; preds = %__RV_stat_node_dec.exit
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %5 = load ptr, ptr %bound, align 8, !tbaa !22
  %call3 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.7, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc = add i64 %6, 1
  store i64 %inc, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end4

if.end4:                                          ; preds = %if.else.i, %if.end.i, %if.end, %if.then2, %__RV_stat_node_dec.exit
  store ptr null, ptr %snda, align 8, !tbaa !19
  br label %return

return:                                           ; preds = %entry, %if.end4
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_pmd_c_snda(ptr noundef %fpmd, ptr noundef %snda) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %snda1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda1, align 8, !tbaa !19
  %cmp2 = icmp eq ptr %0, %snda
  br i1 %cmp2, label %return, label %if.end.i

if.end.i:                                         ; preds = %lor.lhs.false
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_fmd_pmd_dc_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %1, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then2.i, label %__RV_fmd_pmd_dc_snda.exit

if.then2.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i, align 8, !tbaa !22
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.7, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %6, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %if.end.i, %if.end.i.i, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then2.i
  store ptr %snda, ptr %snda1, align 8, !tbaa !19
  %cmp.i9 = icmp eq ptr %snda, null
  br i1 %cmp.i9, label %return, label %if.end.i10

if.end.i10:                                       ; preds = %__RV_fmd_pmd_dc_snda.exit
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %7 = load i64, ptr %count.i, align 8, !tbaa !11
  %inc.i11 = add i64 %7, 1
  store i64 %inc.i11, ptr %count.i, align 8, !tbaa !11
  br label %return

return:                                           ; preds = %if.end.i10, %__RV_fmd_pmd_dc_snda.exit, %entry, %lor.lhs.false
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_pmd_set(ptr noundef %fpmd, ptr noundef %snda, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %cmp1.not = icmp eq ptr %snda, null
  %snda.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !19
  br i1 %cmp1.not, label %if.end.i, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %if.end
  %cmp2.i = icmp eq ptr %0, %snda
  br i1 %cmp2.i, label %if.end7, label %if.end.i.i

if.end.i.i:                                       ; preds = %lor.lhs.false.i
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.end.i10.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %if.end.i10.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %if.end.i10.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then2.i.i, label %if.end.i10.i

if.then2.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !22
  %call3.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.7, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end.i10.i

if.end.i10.i:                                     ; preds = %if.end.i.i, %if.end.i.i.i, %if.else.i.i.i, %__RV_stat_node_dec.exit.i.i, %if.then2.i.i
  store ptr %snda, ptr %snda.i, align 8, !tbaa !19
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %7 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %7, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %if.end7

if.end.i:                                         ; preds = %if.end
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_fmd_pmd_dc_snda.exit, label %if.end.i.i18

if.end.i.i18:                                     ; preds = %if.end.i
  %count.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %8 = load i64, ptr %count.i.i19, align 8, !tbaa !11
  switch i64 %8, label %if.else.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i18
  %dec.i.i = add i64 %8, -1
  store i64 %dec.i.i, ptr %count.i.i19, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i18
  %9 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %9, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then2.i, label %__RV_fmd_pmd_dc_snda.exit

if.then2.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %10 = load ptr, ptr @stderr, align 8, !tbaa !9
  %11 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %12 = load ptr, ptr %bound.i, align 8, !tbaa !22
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.7, ptr noundef %11, ptr noundef %12) #37
  %13 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %13, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %if.end.i, %if.end.i.i18, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then2.i
  store ptr null, ptr %snda.i, align 8, !tbaa !19
  %cmp3.not = icmp eq i32 %stat, 0
  br i1 %cmp3.not, label %if.end7, label %if.then4

if.then4:                                         ; preds = %__RV_fmd_pmd_dc_snda.exit
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i20 = icmp eq ptr %call.i, null
  br i1 %cmp.i20, label %__RV_stat_node_create.exit, label %if.end.i21

if.end.i21:                                       ; preds = %if.then4
  store i32 %stat, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 1, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %if.then4, %if.end.i21
  store ptr %call.i, ptr %snda.i, align 8, !tbaa !19
  br label %if.end7

if.end7:                                          ; preds = %if.end.i10.i, %lor.lhs.false.i, %__RV_fmd_pmd_dc_snda.exit, %__RV_stat_node_create.exit
  store ptr %base, ptr %fpmd, align 8, !tbaa !21
  %bound9 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  store ptr %bound, ptr %bound9, align 8, !tbaa !22
  br label %return

return:                                           ; preds = %entry, %if.end7
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_pmd_set_null(ptr noundef %fpmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %return, label %if.end.i

if.end.i:                                         ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !19
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_fmd_pmd_dc_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %1, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i, label %if.then2.i, label %__RV_fmd_pmd_dc_snda.exit

if.then2.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i, align 8, !tbaa !22
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.7, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %6, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %if.end.i, %if.end.i.i, %if.else.i.i, %__RV_stat_node_dec.exit.i, %if.then2.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %fpmd, i8 0, i64 24, i1 false)
  br label %return

return:                                           ; preds = %entry, %__RV_fmd_pmd_dc_snda.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_pmd_cp_pmd(ptr noundef %fpmd, ptr noundef readonly %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %if.end5, label %if.end

if.end:                                           ; preds = %entry
  %cmp1 = icmp eq ptr %pmd, null
  br i1 %cmp1, label %if.end.i.i, label %lor.lhs.false.i

if.end.i.i:                                       ; preds = %if.end
  %snda.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !19
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_fmd_pmd_set_null.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_fmd_pmd_set_null.exit
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_set_null.exit

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then2.i.i, label %__RV_fmd_pmd_set_null.exit

if.then2.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !22
  %call3.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.7, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %if.end.i.i, %if.end.i.i.i, %if.else.i.i.i, %__RV_stat_node_dec.exit.i.i, %if.then2.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %fpmd, i8 0, i64 24, i1 false)
  br label %if.end5

lor.lhs.false.i:                                  ; preds = %if.end
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %7 = load ptr, ptr %snda, align 8, !tbaa !16
  %snda1.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %8 = load ptr, ptr %snda1.i, align 8, !tbaa !19
  %cmp2.i = icmp eq ptr %8, %7
  br i1 %cmp2.i, label %__RV_fmd_pmd_c_snda.exit, label %if.end.i.i14

if.end.i.i14:                                     ; preds = %lor.lhs.false.i
  %cmp.i.i.i15 = icmp eq ptr %8, null
  br i1 %cmp.i.i.i15, label %__RV_fmd_pmd_dc_snda.exit.i20, label %if.end.i.i.i16

if.end.i.i.i16:                                   ; preds = %if.end.i.i14
  %count.i.i.i17 = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %9 = load i64, ptr %count.i.i.i17, align 8, !tbaa !11
  switch i64 %9, label %if.else.i.i.i25 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i20
    i64 1, label %__RV_stat_node_dec.exit.i.i18
  ]

if.else.i.i.i25:                                  ; preds = %if.end.i.i.i16
  %dec.i.i.i26 = add i64 %9, -1
  store i64 %dec.i.i.i26, ptr %count.i.i.i17, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i20

__RV_stat_node_dec.exit.i.i18:                    ; preds = %if.end.i.i.i16
  %10 = load i32, ptr %8, align 8, !tbaa !13
  %cmp7.i.not.i.i19 = icmp eq i32 %10, 4
  tail call void @free(ptr noundef nonnull %8) #38
  br i1 %cmp7.i.not.i.i19, label %if.then2.i.i21, label %__RV_fmd_pmd_dc_snda.exit.i20

if.then2.i.i21:                                   ; preds = %__RV_stat_node_dec.exit.i.i18
  %11 = load ptr, ptr @stderr, align 8, !tbaa !9
  %12 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound.i.i22 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %13 = load ptr, ptr %bound.i.i22, align 8, !tbaa !22
  %call3.i.i23 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.7, ptr noundef %12, ptr noundef %13) #37
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i24 = add i64 %14, 1
  store i64 %inc.i.i24, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i20

__RV_fmd_pmd_dc_snda.exit.i20:                    ; preds = %if.then2.i.i21, %__RV_stat_node_dec.exit.i.i18, %if.else.i.i.i25, %if.end.i.i.i16, %if.end.i.i14
  store ptr %7, ptr %snda1.i, align 8, !tbaa !19
  %cmp.i9.i = icmp eq ptr %7, null
  br i1 %cmp.i9.i, label %__RV_fmd_pmd_c_snda.exit, label %if.end.i10.i

if.end.i10.i:                                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i20
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %7, i64 0, i32 1
  %15 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %15, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_c_snda.exit

__RV_fmd_pmd_c_snda.exit:                         ; preds = %lor.lhs.false.i, %__RV_fmd_pmd_dc_snda.exit.i20, %if.end.i10.i
  %16 = load <2 x ptr>, ptr %pmd, align 8, !tbaa !9
  store <2 x ptr> %16, ptr %fpmd, align 8, !tbaa !9
  br label %if.end5

if.end5:                                          ; preds = %entry, %__RV_fmd_pmd_c_snda.exit, %__RV_fmd_pmd_set_null.exit
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local noalias ptr @__RV_fmd_create(ptr noundef %func, i8 noundef zeroext %capacity) local_unnamed_addr #15 {
entry:
  %call = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %conv = zext i8 %capacity to i64
  %mul = mul nuw nsw i64 %conv, 24
  %call1 = tail call noalias ptr @malloc(i64 noundef %mul) #39
  store ptr %call1, ptr %call, align 8, !tbaa !23
  %cmp3 = icmp eq ptr %call1, null
  br i1 %cmp3, label %if.then5, label %for.cond.preheader

for.cond.preheader:                               ; preds = %if.end
  %cmp937.not = icmp eq i8 %capacity, 0
  br i1 %cmp937.not, label %for.end, label %for.body.preheader

for.body.preheader:                               ; preds = %for.cond.preheader
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1, i8 0, i64 %mul, i1 false), !tbaa !9
  br label %for.end

if.then5:                                         ; preds = %if.end
  tail call void @free(ptr noundef nonnull %call) #38
  br label %cleanup

for.end:                                          ; preds = %for.body.preheader, %for.cond.preheader
  %capacity18 = getelementptr inbounds %struct.__RV_fmd, ptr %call, i64 0, i32 1
  store i8 %capacity, ptr %capacity18, align 8, !tbaa !25
  %func19 = getelementptr inbounds %struct.__RV_fmd, ptr %call, i64 0, i32 2
  store ptr %func, ptr %func19, align 8, !tbaa !26
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %call, i64 0, i32 3
  store ptr null, ptr %next, align 8, !tbaa !27
  br label %cleanup

cleanup:                                          ; preds = %entry, %for.end, %if.then5
  %retval.0 = phi ptr [ null, %if.then5 ], [ %call, %for.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_fmd_free_pmds(ptr noundef %fmd) local_unnamed_addr #0 {
entry:
  %cmp = icmp eq ptr %fmd, null
  br i1 %cmp, label %cleanup, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %0 = load ptr, ptr %fmd, align 8, !tbaa !23
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %cleanup, label %for.cond.preheader

for.cond.preheader:                               ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %1 = load i8, ptr %capacity, align 8, !tbaa !25
  %cmp318.not = icmp eq i8 %1, 0
  br i1 %cmp318.not, label %for.end, label %for.body

for.body:                                         ; preds = %for.cond.preheader, %__RV_fmd_pmd_dc_snda.exit
  %2 = phi i8 [ %11, %__RV_fmd_pmd_dc_snda.exit ], [ %1, %for.cond.preheader ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_fmd_pmd_dc_snda.exit ], [ 0, %for.cond.preheader ]
  %3 = load ptr, ptr %fmd, align 8, !tbaa !23
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %__RV_fmd_pmd_dc_snda.exit, label %if.end.i

if.end.i:                                         ; preds = %for.body
  %snda.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 2
  %4 = load ptr, ptr %snda.i, align 8, !tbaa !19
  %cmp.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i, label %if.end4.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i [
    i64 0, label %if.end4.i
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %5, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %if.end4.i

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i, label %if.then2.i, label %if.end4.i

if.then2.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr, align 8, !tbaa !21
  %bound.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 1
  %9 = load ptr, ptr %bound.i, align 8, !tbaa !22
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.7, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %10, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end4.i

if.end4.i:                                        ; preds = %if.then2.i, %__RV_stat_node_dec.exit.i, %if.else.i.i, %if.end.i.i, %if.end.i
  store ptr null, ptr %snda.i, align 8, !tbaa !19
  %.pre = load i8, ptr %capacity, align 8, !tbaa !25
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %for.body, %if.end4.i
  %11 = phi i8 [ %2, %for.body ], [ %.pre, %if.end4.i ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %12 = zext i8 %11 to i64
  %cmp3 = icmp ult i64 %indvars.iv.next, %12
  br i1 %cmp3, label %for.body, label %for.end.loopexit20, !llvm.loop !28

for.end.loopexit20:                               ; preds = %__RV_fmd_pmd_dc_snda.exit
  %.pre22 = load ptr, ptr %fmd, align 8, !tbaa !23
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit20, %for.cond.preheader
  %13 = phi ptr [ %.pre22, %for.end.loopexit20 ], [ %0, %for.cond.preheader ]
  tail call void @free(ptr noundef %13) #38
  store ptr null, ptr %fmd, align 8, !tbaa !23
  store i8 0, ptr %capacity, align 8, !tbaa !25
  br label %cleanup

cleanup:                                          ; preds = %entry, %lor.lhs.false, %for.end
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_free(ptr noundef %fmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fmd, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %fmd)
  tail call void @free(ptr noundef nonnull %fmd) #38
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @__RV_fmd_get_fmd_pmd(ptr noundef readonly %fmd, i8 noundef zeroext %i) local_unnamed_addr #5 {
entry:
  %cmp = icmp eq ptr %fmd, null
  br i1 %cmp, label %return, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %0 = load ptr, ptr %fmd, align 8, !tbaa !23
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %return, label %lor.lhs.false2

lor.lhs.false2:                                   ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %1 = load i8, ptr %capacity, align 8, !tbaa !25
  %cmp4.not = icmp ugt i8 %1, %i
  br i1 %cmp4.not, label %if.end, label %return

if.end:                                           ; preds = %lor.lhs.false2
  %idx.ext = zext i8 %i to i64
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %0, i64 %idx.ext
  br label %return

return:                                           ; preds = %entry, %lor.lhs.false, %lor.lhs.false2, %if.end
  %retval.0 = phi ptr [ %add.ptr, %if.end ], [ null, %lor.lhs.false2 ], [ null, %lor.lhs.false ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_fmd_dc_snda(ptr noundef readonly %fmd) local_unnamed_addr #0 {
entry:
  %cmp = icmp eq ptr %fmd, null
  br i1 %cmp, label %cleanup, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %0 = load ptr, ptr %fmd, align 8, !tbaa !23
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %cleanup, label %for.cond.preheader

for.cond.preheader:                               ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %1 = load i8, ptr %capacity, align 8, !tbaa !25
  %cmp312.not = icmp eq i8 %1, 0
  br i1 %cmp312.not, label %cleanup, label %for.body

for.body:                                         ; preds = %for.cond.preheader, %__RV_fmd_pmd_dc_snda.exit
  %2 = phi i8 [ %11, %__RV_fmd_pmd_dc_snda.exit ], [ %1, %for.cond.preheader ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_fmd_pmd_dc_snda.exit ], [ 0, %for.cond.preheader ]
  %3 = load ptr, ptr %fmd, align 8, !tbaa !23
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %__RV_fmd_pmd_dc_snda.exit, label %if.end.i

if.end.i:                                         ; preds = %for.body
  %snda.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 2
  %4 = load ptr, ptr %snda.i, align 8, !tbaa !19
  %cmp.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i, label %if.end4.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i [
    i64 0, label %if.end4.i
    i64 1, label %__RV_stat_node_dec.exit.i
  ]

if.else.i.i:                                      ; preds = %if.end.i.i
  %dec.i.i = add i64 %5, -1
  store i64 %dec.i.i, ptr %count.i.i, align 8, !tbaa !11
  br label %if.end4.i

__RV_stat_node_dec.exit.i:                        ; preds = %if.end.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i, label %if.then2.i, label %if.end4.i

if.then2.i:                                       ; preds = %__RV_stat_node_dec.exit.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr, align 8, !tbaa !21
  %bound.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 1
  %9 = load ptr, ptr %bound.i, align 8, !tbaa !22
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.7, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i = add i64 %10, 1
  store i64 %inc.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end4.i

if.end4.i:                                        ; preds = %if.then2.i, %__RV_stat_node_dec.exit.i, %if.else.i.i, %if.end.i.i, %if.end.i
  store ptr null, ptr %snda.i, align 8, !tbaa !19
  %.pre = load i8, ptr %capacity, align 8, !tbaa !25
  br label %__RV_fmd_pmd_dc_snda.exit

__RV_fmd_pmd_dc_snda.exit:                        ; preds = %for.body, %if.end4.i
  %11 = phi i8 [ %2, %for.body ], [ %.pre, %if.end4.i ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %12 = zext i8 %11 to i64
  %cmp3 = icmp ult i64 %indvars.iv.next, %12
  br i1 %cmp3, label %for.body, label %cleanup, !llvm.loop !31

cleanup:                                          ; preds = %__RV_fmd_pmd_dc_snda.exit, %for.cond.preheader, %entry, %lor.lhs.false
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_set_null(ptr noundef readonly %fmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fmd, null
  br i1 %cmp, label %cleanup, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %0 = load ptr, ptr %fmd, align 8, !tbaa !23
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %cleanup, label %for.cond.preheader

for.cond.preheader:                               ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %1 = load i8, ptr %capacity, align 8, !tbaa !25
  %cmp312.not = icmp eq i8 %1, 0
  br i1 %cmp312.not, label %cleanup, label %for.body

for.body:                                         ; preds = %for.cond.preheader, %__RV_fmd_pmd_set_null.exit
  %2 = phi i8 [ %11, %__RV_fmd_pmd_set_null.exit ], [ %1, %for.cond.preheader ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_fmd_pmd_set_null.exit ], [ 0, %for.cond.preheader ]
  %3 = load ptr, ptr %fmd, align 8, !tbaa !23
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %__RV_fmd_pmd_set_null.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %for.body
  %snda.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !19
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_fmd_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then2.i.i, label %__RV_fmd_pmd_dc_snda.exit.i

if.then2.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr, align 8, !tbaa !21
  %bound.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !22
  %call3.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.7, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_fmd_pmd_dc_snda.exit.i:                      ; preds = %if.then2.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr, i8 0, i64 24, i1 false)
  %.pre = load i8, ptr %capacity, align 8, !tbaa !25
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %for.body, %__RV_fmd_pmd_dc_snda.exit.i
  %11 = phi i8 [ %2, %for.body ], [ %.pre, %__RV_fmd_pmd_dc_snda.exit.i ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %12 = zext i8 %11 to i64
  %cmp3 = icmp ult i64 %indvars.iv.next, %12
  br i1 %cmp3, label %for.body, label %cleanup, !llvm.loop !32

cleanup:                                          ; preds = %__RV_fmd_pmd_set_null.exit, %for.cond.preheader, %entry, %lor.lhs.false
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_cp_pmd(ptr noundef readonly %fmd, i8 noundef zeroext %i, ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %cmp.i = icmp eq ptr %fmd, null
  br i1 %cmp.i, label %__RV_fmd_get_fmd_pmd.exit, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %entry
  %0 = load ptr, ptr %fmd, align 8, !tbaa !23
  %cmp1.i = icmp eq ptr %0, null
  br i1 %cmp1.i, label %__RV_fmd_get_fmd_pmd.exit, label %lor.lhs.false2.i

lor.lhs.false2.i:                                 ; preds = %lor.lhs.false.i
  %capacity.i = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %1 = load i8, ptr %capacity.i, align 8, !tbaa !25
  %cmp4.not.i = icmp ugt i8 %1, %i
  br i1 %cmp4.not.i, label %if.end.i, label %__RV_fmd_get_fmd_pmd.exit

if.end.i:                                         ; preds = %lor.lhs.false2.i
  %idx.ext.i = zext i8 %i to i64
  %add.ptr.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %0, i64 %idx.ext.i
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_fmd_get_fmd_pmd.exit:                        ; preds = %entry, %lor.lhs.false.i, %lor.lhs.false2.i, %if.end.i
  %retval.0.i = phi ptr [ %add.ptr.i, %if.end.i ], [ null, %lor.lhs.false2.i ], [ null, %lor.lhs.false.i ], [ null, %entry ]
  tail call void @__RV_fmd_pmd_cp_pmd(ptr noundef %retval.0.i, ptr noundef %pmd)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_fmd_resize_pmds(ptr nocapture noundef %fmd, i8 noundef zeroext %new_capacity, i8 noundef zeroext %clear) local_unnamed_addr #0 {
entry:
  %capacity = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 1
  %0 = load i8, ptr %capacity, align 8, !tbaa !25
  %cmp.not = icmp ult i8 %0, %new_capacity
  br i1 %cmp.not, label %if.else, label %if.then

if.then:                                          ; preds = %entry
  %cmp4.not = icmp ne i8 %clear, 0
  %cmp9165 = icmp ne i8 %new_capacity, 0
  %or.cond = and i1 %cmp4.not, %cmp9165
  br i1 %or.cond, label %for.body.lr.ph, label %if.end

for.body.lr.ph:                                   ; preds = %if.then
  %1 = load ptr, ptr %fmd, align 8, !tbaa !23
  %2 = icmp eq ptr %1, null
  br i1 %2, label %if.end, label %for.body.preheader

for.body.preheader:                               ; preds = %for.body.lr.ph
  %wide.trip.count = zext i8 %new_capacity to i64
  br label %for.body

for.bodythread-pre-split:                         ; preds = %__RV_fmd_pmd_set_null.exit
  %.pr = load ptr, ptr %fmd, align 8, !tbaa !23
  br label %for.body

for.body:                                         ; preds = %for.bodythread-pre-split, %for.body.preheader
  %3 = phi ptr [ %.pr, %for.bodythread-pre-split ], [ %1, %for.body.preheader ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.bodythread-pre-split ], [ 0, %for.body.preheader ]
  %add.ptr = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %__RV_fmd_pmd_set_null.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %for.body
  %snda.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !19
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_fmd_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then2.i.i, label %__RV_fmd_pmd_dc_snda.exit.i

if.then2.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr, align 8, !tbaa !21
  %bound.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %3, i64 %indvars.iv, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !22
  %call3.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.7, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_fmd_pmd_dc_snda.exit.i:                      ; preds = %if.then2.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr, i8 0, i64 24, i1 false)
  br label %__RV_fmd_pmd_set_null.exit

__RV_fmd_pmd_set_null.exit:                       ; preds = %for.body, %__RV_fmd_pmd_dc_snda.exit.i
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %if.end.loopexit176, label %for.bodythread-pre-split, !llvm.loop !33

if.end.loopexit176:                               ; preds = %__RV_fmd_pmd_set_null.exit
  %.pre = load i8, ptr %capacity, align 8, !tbaa !25
  br label %if.end

if.end:                                           ; preds = %for.body.lr.ph, %if.end.loopexit176, %if.then
  %11 = phi i8 [ %.pre, %if.end.loopexit176 ], [ %0, %if.then ], [ %0, %for.body.lr.ph ]
  %cmp16167 = icmp ugt i8 %11, %new_capacity
  br i1 %cmp16167, label %for.body18.lr.ph, label %if.end98

for.body18.lr.ph:                                 ; preds = %if.end
  %12 = load ptr, ptr %fmd, align 8, !tbaa !23
  %13 = icmp eq ptr %12, null
  br i1 %13, label %if.end98, label %for.body18.preheader

for.body18.preheader:                             ; preds = %for.body18.lr.ph
  %14 = zext i8 %new_capacity to i64
  br label %for.body18

for.body18thread-pre-split:                       ; preds = %__RV_fmd_pmd_set_null.exit163
  %.pr193 = load ptr, ptr %fmd, align 8, !tbaa !23
  br label %for.body18

for.body18:                                       ; preds = %for.body18thread-pre-split, %for.body18.preheader
  %15 = phi ptr [ %.pr193, %for.body18thread-pre-split ], [ %12, %for.body18.preheader ]
  %16 = phi i8 [ %24, %for.body18thread-pre-split ], [ %11, %for.body18.preheader ]
  %indvars.iv178 = phi i64 [ %indvars.iv.next179, %for.body18thread-pre-split ], [ %14, %for.body18.preheader ]
  %add.ptr22 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %15, i64 %indvars.iv178
  %cmp.i148 = icmp eq ptr %15, null
  br i1 %cmp.i148, label %__RV_fmd_pmd_set_null.exit163, label %if.end.i.i149

if.end.i.i149:                                    ; preds = %for.body18
  %snda.i.i150 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %15, i64 %indvars.iv178, i32 2
  %17 = load ptr, ptr %snda.i.i150, align 8, !tbaa !19
  %cmp.i.i.i151 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i151, label %__RV_fmd_pmd_dc_snda.exit.i156, label %if.end.i.i.i152

if.end.i.i.i152:                                  ; preds = %if.end.i.i149
  %count.i.i.i153 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i153, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i161 [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i156
    i64 1, label %__RV_stat_node_dec.exit.i.i154
  ]

if.else.i.i.i161:                                 ; preds = %if.end.i.i.i152
  %dec.i.i.i162 = add i64 %18, -1
  store i64 %dec.i.i.i162, ptr %count.i.i.i153, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i156

__RV_stat_node_dec.exit.i.i154:                   ; preds = %if.end.i.i.i152
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i155 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i155, label %if.then2.i.i157, label %__RV_fmd_pmd_dc_snda.exit.i156

if.then2.i.i157:                                  ; preds = %__RV_stat_node_dec.exit.i.i154
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %add.ptr22, align 8, !tbaa !21
  %bound.i.i158 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %15, i64 %indvars.iv178, i32 1
  %22 = load ptr, ptr %bound.i.i158, align 8, !tbaa !22
  %call3.i.i159 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.7, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i160 = add i64 %23, 1
  store i64 %inc.i.i160, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i156

__RV_fmd_pmd_dc_snda.exit.i156:                   ; preds = %if.then2.i.i157, %__RV_stat_node_dec.exit.i.i154, %if.else.i.i.i161, %if.end.i.i.i152, %if.end.i.i149
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr22, i8 0, i64 24, i1 false)
  %.pre192 = load i8, ptr %capacity, align 8, !tbaa !25
  br label %__RV_fmd_pmd_set_null.exit163

__RV_fmd_pmd_set_null.exit163:                    ; preds = %for.body18, %__RV_fmd_pmd_dc_snda.exit.i156
  %24 = phi i8 [ %16, %for.body18 ], [ %.pre192, %__RV_fmd_pmd_dc_snda.exit.i156 ]
  %indvars.iv.next179 = add nuw nsw i64 %indvars.iv178, 1
  %25 = zext i8 %24 to i64
  %cmp16 = icmp ult i64 %indvars.iv.next179, %25
  br i1 %cmp16, label %for.body18thread-pre-split, label %if.end98, !llvm.loop !34

if.else:                                          ; preds = %entry
  %conv26 = zext i8 %new_capacity to i64
  %mul = mul nuw nsw i64 %conv26, 24
  %call = tail call noalias ptr @malloc(i64 noundef %mul) #39
  %cmp28.not = icmp eq i8 %clear, 0
  br i1 %cmp28.not, label %for.cond45.preheader, label %for.body36.preheader

for.body36.preheader:                             ; preds = %if.else
  %26 = add i8 %new_capacity, -1
  br label %if.end94.sink.split

for.cond45.preheader:                             ; preds = %if.else
  %cmp49170.not = icmp eq i8 %0, 0
  br i1 %cmp49170.not, label %for.cond76.preheader, label %for.body51.lr.ph

for.body51.lr.ph:                                 ; preds = %for.cond45.preheader
  %27 = load ptr, ptr %fmd, align 8, !tbaa !23
  %wide.trip.count187 = zext i8 %0 to i64
  %xtraiter = and i64 %wide.trip.count187, 1
  %28 = icmp eq i8 %0, 1
  br i1 %28, label %for.cond76.preheader.loopexit.unr-lcssa, label %for.body51.lr.ph.new

for.body51.lr.ph.new:                             ; preds = %for.body51.lr.ph
  %unroll_iter = and i64 %wide.trip.count187, 254
  br label %for.body51

for.cond76.preheader.loopexit.unr-lcssa:          ; preds = %for.body51, %for.body51.lr.ph
  %indvars.iv184.unr = phi i64 [ 0, %for.body51.lr.ph ], [ %indvars.iv.next185.1, %for.body51 ]
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.cond76.preheader, label %for.body51.epil

for.body51.epil:                                  ; preds = %for.cond76.preheader.loopexit.unr-lcssa
  %arrayidx54.epil = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv184.unr
  %arrayidx57.epil = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv184.unr
  %29 = load <2 x ptr>, ptr %arrayidx54.epil, align 8, !tbaa !9
  store <2 x ptr> %29, ptr %arrayidx57.epil, align 8, !tbaa !9
  %snda69.epil = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv184.unr, i32 2
  %30 = load ptr, ptr %snda69.epil, align 8, !tbaa !19
  %snda72.epil = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv184.unr, i32 2
  store ptr %30, ptr %snda72.epil, align 8, !tbaa !19
  br label %for.cond76.preheader

for.cond76.preheader:                             ; preds = %for.body51.epil, %for.cond76.preheader.loopexit.unr-lcssa, %for.cond45.preheader
  %cmp79172 = icmp ult i8 %0, %new_capacity
  br i1 %cmp79172, label %for.body81.preheader, label %if.end94

for.body81.preheader:                             ; preds = %for.cond76.preheader
  %31 = zext i8 %0 to i64
  %32 = mul nuw nsw i64 %31, 24
  %scevgep = getelementptr i8, ptr %call, i64 %32
  %33 = xor i8 %0, -1
  %34 = add i8 %33, %new_capacity
  br label %if.end94.sink.split

for.body51:                                       ; preds = %for.body51, %for.body51.lr.ph.new
  %indvars.iv184 = phi i64 [ 0, %for.body51.lr.ph.new ], [ %indvars.iv.next185.1, %for.body51 ]
  %niter = phi i64 [ 0, %for.body51.lr.ph.new ], [ %niter.next.1, %for.body51 ]
  %arrayidx54 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv184
  %arrayidx57 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv184
  %35 = load <2 x ptr>, ptr %arrayidx54, align 8, !tbaa !9
  store <2 x ptr> %35, ptr %arrayidx57, align 8, !tbaa !9
  %snda69 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv184, i32 2
  %36 = load ptr, ptr %snda69, align 8, !tbaa !19
  %snda72 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv184, i32 2
  store ptr %36, ptr %snda72, align 8, !tbaa !19
  %indvars.iv.next185 = or i64 %indvars.iv184, 1
  %arrayidx54.1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv.next185
  %arrayidx57.1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv.next185
  %37 = load <2 x ptr>, ptr %arrayidx54.1, align 8, !tbaa !9
  store <2 x ptr> %37, ptr %arrayidx57.1, align 8, !tbaa !9
  %snda69.1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %27, i64 %indvars.iv.next185, i32 2
  %38 = load ptr, ptr %snda69.1, align 8, !tbaa !19
  %snda72.1 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %call, i64 %indvars.iv.next185, i32 2
  store ptr %38, ptr %snda72.1, align 8, !tbaa !19
  %indvars.iv.next185.1 = add nuw nsw i64 %indvars.iv184, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %for.cond76.preheader.loopexit.unr-lcssa, label %for.body51, !llvm.loop !35

if.end94.sink.split:                              ; preds = %for.body81.preheader, %for.body36.preheader
  %.sink195 = phi i8 [ %26, %for.body36.preheader ], [ %34, %for.body81.preheader ]
  %call.sink = phi ptr [ %call, %for.body36.preheader ], [ %scevgep, %for.body81.preheader ]
  %39 = zext i8 %.sink195 to i64
  %40 = mul nuw nsw i64 %39, 24
  %41 = add nuw nsw i64 %40, 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %call.sink, i8 0, i64 %41, i1 false), !tbaa !9
  br label %if.end94

if.end94:                                         ; preds = %if.end94.sink.split, %for.cond76.preheader
  %42 = load ptr, ptr %fmd, align 8, !tbaa !23
  tail call void @free(ptr noundef %42) #38
  store ptr %call, ptr %fmd, align 8, !tbaa !23
  store i8 %new_capacity, ptr %capacity, align 8, !tbaa !25
  br label %if.end98

if.end98:                                         ; preds = %__RV_fmd_pmd_set_null.exit163, %for.body18.lr.ph, %if.end, %if.end94
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @__RV_trie_get_index(ptr noundef %ptra, ptr nocapture noundef writeonly %primary_index, ptr nocapture noundef writeonly %secondary_index) local_unnamed_addr #13 {
entry:
  %0 = ptrtoint ptr %ptra to i64
  %shr = lshr i64 %0, 25
  %and = and i64 %shr, 8388607
  store i64 %and, ptr %primary_index, align 8, !tbaa !5
  %shr1 = lshr i64 %0, 3
  %and2 = and i64 %shr1, 4194303
  store i64 %and2, ptr %secondary_index, align 8, !tbaa !5
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_trie_create() local_unnamed_addr #9 {
entry:
  %call = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not = icmp eq ptr %call, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not, label %if.else, label %if.end

if.else:                                          ; preds = %entry
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

if.end:                                           ; preds = %entry
  ret ptr %call
}

; Function Attrs: nounwind
declare ptr @mmap(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #16

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #17

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_trie_create_secondary() local_unnamed_addr #9 {
entry:
  %call = tail call ptr @mmap(ptr noundef null, i64 noundef 134217728, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not = icmp eq ptr %call, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not, label %if.else, label %if.end

if.else:                                          ; preds = %entry
  tail call void @__assert_fail(ptr noundef nonnull @.str.10, ptr noundef nonnull @.str.9, i32 noundef 887, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #40
  unreachable

if.end:                                           ; preds = %entry
  ret ptr %call
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @__RV_trie_find_pmd(ptr nocapture noundef readonly %tbl, ptr noundef %ptra) local_unnamed_addr #11 {
entry:
  %0 = ptrtoint ptr %ptra to i64
  %shr.i = lshr i64 %0, 25
  %and.i = and i64 %shr.i, 8388607
  %arrayidx = getelementptr inbounds ptr, ptr %tbl, i64 %and.i
  %1 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %shr1.i = lshr i64 %0, 3
  %and2.i = and i64 %shr1.i, 4194303
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i, i32 3
  %2 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp2 = icmp eq i8 %2, 0
  %arrayidx1 = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i
  %spec.select = select i1 %cmp2, ptr null, ptr %arrayidx1
  br label %cleanup

cleanup:                                          ; preds = %if.end, %entry
  %retval.0 = phi ptr [ null, %entry ], [ %spec.select, %if.end ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_trie_insert_pmd_ptr(ptr nocapture noundef %tbl, ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = ptrtoint ptr %ptra to i64
  %shr.i = lshr i64 %0, 25
  %and.i = and i64 %shr.i, 8388607
  %arrayidx = getelementptr inbounds ptr, ptr %tbl, i64 %and.i
  %1 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp = icmp eq ptr %1, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call.i = tail call ptr @mmap(ptr noundef null, i64 noundef 134217728, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i = icmp eq ptr %call.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i, label %if.else.i, label %__RV_trie_create_secondary.exit

if.else.i:                                        ; preds = %if.then
  tail call void @__assert_fail(ptr noundef nonnull @.str.10, ptr noundef nonnull @.str.9, i32 noundef 887, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #40
  unreachable

__RV_trie_create_secondary.exit:                  ; preds = %if.then
  store ptr %call.i, ptr %arrayidx, align 8, !tbaa !9
  br label %if.end

if.end:                                           ; preds = %__RV_trie_create_secondary.exit, %entry
  %secondary_table.0 = phi ptr [ %call.i, %__RV_trie_create_secondary.exit ], [ %1, %entry ]
  %shr1.i = lshr i64 %0, 3
  %and2.i = and i64 %shr1.i, 4194303
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0, i64 %and2.i, i32 3
  store i8 1, ptr %pmdflag, align 8, !tbaa !14
  %add.ptr = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0, i64 %and2.i
  ret ptr %add.ptr
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local i32 @__RV_trie_remove_pmd(ptr nocapture noundef readonly %tbl, ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = ptrtoint ptr %ptra to i64
  %shr.i.i = lshr i64 %0, 25
  %and.i.i = and i64 %shr.i.i, 8388607
  %arrayidx.i = getelementptr inbounds ptr, ptr %tbl, i64 %and.i.i
  %1 = load ptr, ptr %arrayidx.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %1, null
  br i1 %cmp.i, label %cleanup, label %if.end.i

if.end.i:                                         ; preds = %entry
  %shr1.i.i = lshr i64 %0, 3
  %and2.i.i = and i64 %shr1.i.i, 4194303
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i.i, i32 3
  %2 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp2.i = icmp eq i8 %2, 0
  %arrayidx1.i = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i.i
  br i1 %cmp2.i, label %cleanup, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i.i, i32 2
  %3 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %3, i64 0, i32 1
  %4 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %4, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %4, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %5 = load i32, ptr %3, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %5, 4
  tail call void @free(ptr noundef nonnull %3) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %6 = load ptr, ptr @stderr, align 8, !tbaa !9
  %7 = load ptr, ptr %arrayidx1.i, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %1, i64 %and2.i.i, i32 1
  %8 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef nonnull @.str.6, ptr noundef %7, ptr noundef %8) #37
  %9 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %9, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %arrayidx1.i, i8 0, i64 24, i1 false)
  store i8 0, ptr %pmdflag.i, align 8, !tbaa !14
  br label %cleanup

cleanup:                                          ; preds = %if.end.i, %entry, %__RV_pmd_dc_snda.exit.i
  %retval.0 = phi i32 [ 1, %__RV_pmd_dc_snda.exit.i ], [ 0, %entry ], [ 0, %if.end.i ]
  ret i32 %retval.0
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @__RV_trie_get_trie_ref_pmd() local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i = icmp eq ptr %call.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i, label %if.else.i, label %__RV_trie_create.exit

if.else.i:                                        ; preds = %if.then
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit:                            ; preds = %if.then
  store ptr %call.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %if.end

if.end:                                           ; preds = %__RV_trie_create.exit, %entry
  ret ptr @__RV_trie_get_trie_ref_pmd.tbl
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_trie_get_trie_pmd() local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %if.then.i, label %__RV_trie_get_trie_ref_pmd.exit

if.then.i:                                        ; preds = %entry
  %call.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i = icmp eq ptr %call.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i, label %if.else.i.i, label %__RV_trie_create.exit.i

if.else.i.i:                                      ; preds = %if.then.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i:                          ; preds = %if.then.i
  store ptr %call.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_ref_pmd.exit

__RV_trie_get_trie_ref_pmd.exit:                  ; preds = %entry, %__RV_trie_create.exit.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i, %__RV_trie_create.exit.i ]
  ret ptr %1
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) uwtable
define dso_local i32 @__RV_list_find_fmd_ref(ptr noundef %head_ref, ptr noundef readnone %func, ptr nocapture noundef writeonly %prev_ref) local_unnamed_addr #18 {
entry:
  store ptr %head_ref, ptr %prev_ref, align 8, !tbaa !9
  %cur.015 = load ptr, ptr %head_ref, align 8, !tbaa !9
  %cmp16 = icmp eq ptr %cur.015, null
  br i1 %cmp16, label %cleanup, label %if.end

while.cond:                                       ; preds = %if.end
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017, i64 0, i32 3
  store ptr %next, ptr %prev_ref, align 8, !tbaa !9
  %cur.0 = load ptr, ptr %next, align 8, !tbaa !9
  %cmp = icmp eq ptr %cur.0, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry, %while.cond
  %cur.017 = phi ptr [ %cur.0, %while.cond ], [ %cur.015, %entry ]
  %func1 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017, i64 0, i32 2
  %0 = load ptr, ptr %func1, align 8, !tbaa !26
  %cmp2.not = icmp ult ptr %0, %func
  br i1 %cmp2.not, label %while.cond, label %if.then3

if.then3:                                         ; preds = %if.end
  %cmp5 = icmp eq ptr %0, %func
  %conv = zext i1 %cmp5 to i32
  br label %cleanup

cleanup:                                          ; preds = %while.cond, %entry, %if.then3
  %retval.0 = phi i32 [ %conv, %if.then3 ], [ 0, %entry ], [ 0, %while.cond ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local i32 @__RV_list_insert_fmd(ptr noundef %head_ref, ptr noundef %fmd, ptr nocapture noundef %prev_ref) local_unnamed_addr #9 {
entry:
  %func = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 2
  %0 = load ptr, ptr %func, align 8, !tbaa !26
  store ptr %head_ref, ptr %prev_ref, align 8, !tbaa !9
  %cur.015.i = load ptr, ptr %head_ref, align 8, !tbaa !9
  %cmp16.i = icmp eq ptr %cur.015.i, null
  br i1 %cmp16.i, label %if.end, label %if.end.i

while.cond.i:                                     ; preds = %if.end.i
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  store ptr %next.i, ptr %prev_ref, align 8, !tbaa !9
  %cur.0.i = load ptr, ptr %next.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %cur.0.i, null
  br i1 %cmp.i, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %entry, %while.cond.i
  %1 = phi ptr [ %cur.0.i, %while.cond.i ], [ %cur.015.i, %entry ]
  %func1.i = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 2
  %2 = load ptr, ptr %func1.i, align 8, !tbaa !26
  %cmp2.not.i = icmp ult ptr %2, %0
  br i1 %cmp2.not.i, label %while.cond.i, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %if.end.i
  %cmp5.i.not = icmp eq ptr %2, %0
  br i1 %cmp5.i.not, label %__RV_fmd_free.exit, label %if.end

__RV_fmd_free.exit:                               ; preds = %__RV_list_find_fmd_ref.exit
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  %3 = load ptr, ptr %next, align 8, !tbaa !27
  %next1 = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 3
  store ptr %3, ptr %next1, align 8, !tbaa !27
  %4 = load ptr, ptr %prev_ref, align 8, !tbaa !9
  store ptr %fmd, ptr %4, align 8, !tbaa !9
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %1)
  tail call void @free(ptr noundef nonnull %1) #38
  br label %cleanup

if.end:                                           ; preds = %while.cond.i, %entry, %__RV_list_find_fmd_ref.exit
  %5 = phi ptr [ null, %entry ], [ %1, %__RV_list_find_fmd_ref.exit ], [ null, %while.cond.i ]
  %next2 = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 3
  store ptr %5, ptr %next2, align 8, !tbaa !27
  %6 = load ptr, ptr %prev_ref, align 8, !tbaa !9
  store ptr %fmd, ptr %6, align 8, !tbaa !9
  br label %cleanup

cleanup:                                          ; preds = %if.end, %__RV_fmd_free.exit
  %retval.0 = phi i32 [ 0, %__RV_fmd_free.exit ], [ 1, %if.end ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local i32 @__RV_list_insert_fmd_func(ptr noundef %head_ref, ptr noundef %func, i8 noundef zeroext %capacity, ptr nocapture noundef writeonly %prev_ref) local_unnamed_addr #9 {
entry:
  store ptr %head_ref, ptr %prev_ref, align 8, !tbaa !9
  %cur.015.i = load ptr, ptr %head_ref, align 8, !tbaa !9
  %cmp16.i = icmp eq ptr %cur.015.i, null
  br i1 %cmp16.i, label %if.end, label %if.end.i.preheader

if.end.i.preheader:                               ; preds = %entry
  %func1.i27 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i, i64 0, i32 2
  %0 = load ptr, ptr %func1.i27, align 8, !tbaa !26
  %cmp2.not.i28 = icmp ult ptr %0, %func
  br i1 %cmp2.not.i28, label %while.cond.i, label %__RV_list_find_fmd_ref.exit

while.cond.i:                                     ; preds = %if.end.i.preheader, %if.end.i
  %1 = phi ptr [ %cur.0.i, %if.end.i ], [ %cur.015.i, %if.end.i.preheader ]
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  store ptr %next.i, ptr %prev_ref, align 8, !tbaa !9
  %cur.0.i = load ptr, ptr %next.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %cur.0.i, null
  br i1 %cmp.i, label %if.end.loopexit, label %if.end.i

if.end.i:                                         ; preds = %while.cond.i
  %func1.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i, i64 0, i32 2
  %2 = load ptr, ptr %func1.i, align 8, !tbaa !26
  %cmp2.not.i = icmp ult ptr %2, %func
  br i1 %cmp2.not.i, label %while.cond.i, label %__RV_list_find_fmd_ref.exit.loopexit

__RV_list_find_fmd_ref.exit.loopexit:             ; preds = %if.end.i
  %next.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %__RV_list_find_fmd_ref.exit.loopexit, %if.end.i.preheader
  %.lcssa25 = phi ptr [ %head_ref, %if.end.i.preheader ], [ %next.i.le, %__RV_list_find_fmd_ref.exit.loopexit ]
  %.lcssa23 = phi ptr [ %cur.015.i, %if.end.i.preheader ], [ %cur.0.i, %__RV_list_find_fmd_ref.exit.loopexit ]
  %.lcssa = phi ptr [ %0, %if.end.i.preheader ], [ %2, %__RV_list_find_fmd_ref.exit.loopexit ]
  %cmp5.i.not = icmp eq ptr %.lcssa, %func
  br i1 %cmp5.i.not, label %if.then, label %if.end

if.then:                                          ; preds = %__RV_list_find_fmd_ref.exit
  tail call void @__RV_fmd_resize_pmds(ptr noundef nonnull %.lcssa23, i8 noundef zeroext %capacity, i8 noundef zeroext 0)
  br label %cleanup

if.end.loopexit:                                  ; preds = %while.cond.i
  %next.i.le38 = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  br label %if.end

if.end:                                           ; preds = %if.end.loopexit, %entry, %__RV_list_find_fmd_ref.exit
  %3 = phi ptr [ %head_ref, %entry ], [ %.lcssa25, %__RV_list_find_fmd_ref.exit ], [ %next.i.le38, %if.end.loopexit ]
  %call.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i8 = icmp eq ptr %call.i, null
  br i1 %cmp.i8, label %__RV_fmd_create.exit, label %if.end.i9

if.end.i9:                                        ; preds = %if.end
  %conv.i10 = zext i8 %capacity to i64
  %mul.i = mul nuw nsw i64 %conv.i10, 24
  %call1.i = tail call noalias ptr @malloc(i64 noundef %mul.i) #39
  store ptr %call1.i, ptr %call.i, align 8, !tbaa !23
  %cmp3.i = icmp eq ptr %call1.i, null
  br i1 %cmp3.i, label %if.then5.i, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %if.end.i9
  %cmp937.not.i = icmp eq i8 %capacity, 0
  br i1 %cmp937.not.i, label %for.end.i, label %for.body.preheader.i

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i, i8 0, i64 %mul.i, i1 false), !tbaa !9
  br label %for.end.i

if.then5.i:                                       ; preds = %if.end.i9
  tail call void @free(ptr noundef nonnull %call.i) #38
  br label %__RV_fmd_create.exit

for.end.i:                                        ; preds = %for.body.preheader.i, %for.cond.preheader.i
  %capacity18.i = getelementptr inbounds %struct.__RV_fmd, ptr %call.i, i64 0, i32 1
  store i8 %capacity, ptr %capacity18.i, align 8, !tbaa !25
  %func19.i = getelementptr inbounds %struct.__RV_fmd, ptr %call.i, i64 0, i32 2
  store ptr %func, ptr %func19.i, align 8, !tbaa !26
  %next.i11 = getelementptr inbounds %struct.__RV_fmd, ptr %call.i, i64 0, i32 3
  store ptr null, ptr %next.i11, align 8, !tbaa !27
  br label %__RV_fmd_create.exit

__RV_fmd_create.exit:                             ; preds = %if.end, %if.then5.i, %for.end.i
  %retval.0.i12 = phi ptr [ null, %if.then5.i ], [ %call.i, %for.end.i ], [ null, %if.end ]
  %4 = load ptr, ptr %3, align 8, !tbaa !9
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %retval.0.i12, i64 0, i32 3
  store ptr %4, ptr %next, align 8, !tbaa !27
  store ptr %retval.0.i12, ptr %3, align 8, !tbaa !9
  br label %cleanup

cleanup:                                          ; preds = %__RV_fmd_create.exit, %if.then
  %retval.0 = phi i32 [ 0, %if.then ], [ 1, %__RV_fmd_create.exit ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local i32 @__RV_list_remove_fmd(ptr noundef %head_ref, ptr noundef readnone %func, ptr nocapture noundef writeonly %prev_ref) local_unnamed_addr #9 {
entry:
  store ptr %head_ref, ptr %prev_ref, align 8, !tbaa !9
  %cur.015.i = load ptr, ptr %head_ref, align 8, !tbaa !9
  %cmp16.i = icmp eq ptr %cur.015.i, null
  br i1 %cmp16.i, label %cleanup, label %if.end.i.preheader

if.end.i.preheader:                               ; preds = %entry
  %func1.i20 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i, i64 0, i32 2
  %0 = load ptr, ptr %func1.i20, align 8, !tbaa !26
  %cmp2.not.i21 = icmp ult ptr %0, %func
  br i1 %cmp2.not.i21, label %while.cond.i, label %__RV_list_find_fmd_ref.exit

while.cond.i:                                     ; preds = %if.end.i.preheader, %if.end.i
  %1 = phi ptr [ %cur.0.i, %if.end.i ], [ %cur.015.i, %if.end.i.preheader ]
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  store ptr %next.i, ptr %prev_ref, align 8, !tbaa !9
  %cur.0.i = load ptr, ptr %next.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %cur.0.i, null
  br i1 %cmp.i, label %cleanup, label %if.end.i

if.end.i:                                         ; preds = %while.cond.i
  %func1.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i, i64 0, i32 2
  %2 = load ptr, ptr %func1.i, align 8, !tbaa !26
  %cmp2.not.i = icmp ult ptr %2, %func
  br i1 %cmp2.not.i, label %while.cond.i, label %__RV_list_find_fmd_ref.exit.loopexit

__RV_list_find_fmd_ref.exit.loopexit:             ; preds = %if.end.i
  %next.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %1, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %__RV_list_find_fmd_ref.exit.loopexit, %if.end.i.preheader
  %.lcssa18 = phi ptr [ %head_ref, %if.end.i.preheader ], [ %next.i.le, %__RV_list_find_fmd_ref.exit.loopexit ]
  %.lcssa16 = phi ptr [ %cur.015.i, %if.end.i.preheader ], [ %cur.0.i, %__RV_list_find_fmd_ref.exit.loopexit ]
  %.lcssa = phi ptr [ %0, %if.end.i.preheader ], [ %2, %__RV_list_find_fmd_ref.exit.loopexit ]
  %cmp5.i.not = icmp eq ptr %.lcssa, %func
  br i1 %cmp5.i.not, label %__RV_fmd_free.exit, label %cleanup

__RV_fmd_free.exit:                               ; preds = %__RV_list_find_fmd_ref.exit
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %.lcssa16, i64 0, i32 3
  %3 = load ptr, ptr %next, align 8, !tbaa !27
  store ptr %3, ptr %.lcssa18, align 8, !tbaa !9
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %.lcssa16)
  tail call void @free(ptr noundef nonnull %.lcssa16) #38
  br label %cleanup

cleanup:                                          ; preds = %while.cond.i, %entry, %__RV_list_find_fmd_ref.exit, %__RV_fmd_free.exit
  %retval.0 = phi i32 [ 1, %__RV_fmd_free.exit ], [ 0, %__RV_list_find_fmd_ref.exit ], [ 0, %entry ], [ 0, %while.cond.i ]
  ret i32 %retval.0
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @__RV_hashtbl_hash(i64 noundef %key, i64 noundef %capacity) local_unnamed_addr #19 {
entry:
  %shr = lshr i64 %key, 20
  %shr1 = lshr i64 %key, 12
  %0 = xor i64 %shr1, %shr
  %xor2 = xor i64 %0, %key
  %shr3 = lshr i64 %xor2, 7
  %shr5 = lshr i64 %xor2, 4
  %1 = xor i64 %shr5, %shr3
  %xor6 = xor i64 %1, %xor2
  %sub = add i64 %capacity, -1
  %and = and i64 %xor6, %sub
  ret i64 %and
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local noalias ptr @__RV_hashtbl_create(i64 noundef %capacity) local_unnamed_addr #15 {
entry:
  %call = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %mul = shl i64 %capacity, 3
  %call1 = tail call noalias ptr @malloc(i64 noundef %mul) #39
  store ptr %call1, ptr %call, align 8, !tbaa !36
  %cmp3 = icmp eq ptr %call1, null
  br i1 %cmp3, label %if.then4, label %for.cond.preheader

for.cond.preheader:                               ; preds = %if.end
  %cmp622.not = icmp eq i64 %capacity, 0
  br i1 %cmp622.not, label %for.end, label %for.body.preheader

for.body.preheader:                               ; preds = %for.cond.preheader
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1, i8 0, i64 %mul, i1 false), !tbaa !9
  br label %for.end

if.then4:                                         ; preds = %if.end
  tail call void @free(ptr noundef nonnull %call) #38
  br label %cleanup

for.end:                                          ; preds = %for.body.preheader, %for.cond.preheader
  %capacity8 = getelementptr inbounds %struct.__RV_hashtbl, ptr %call, i64 0, i32 1
  store i64 %capacity, ptr %capacity8, align 8, !tbaa !38
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %call, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size, i8 0, i64 16, i1 false)
  br label %cleanup

cleanup:                                          ; preds = %entry, %for.end, %if.then4
  %retval.0 = phi ptr [ null, %if.then4 ], [ %call, %for.end ], [ null, %entry ]
  ret ptr %retval.0
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_hashtbl_free_slots_fmd(ptr noundef %tbl) local_unnamed_addr #0 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %cleanup, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %0 = load ptr, ptr %tbl, align 8, !tbaa !36
  %cmp1 = icmp eq ptr %0, null
  br i1 %cmp1, label %cleanup, label %for.cond.preheader

for.cond.preheader:                               ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %1 = load i64, ptr %capacity, align 8, !tbaa !38
  %cmp225.not = icmp eq i64 %1, 0
  br i1 %cmp225.not, label %for.end, label %for.body

for.body:                                         ; preds = %for.cond.preheader, %for.inc
  %2 = phi i64 [ %20, %for.inc ], [ %1, %for.cond.preheader ]
  %i.026 = phi i64 [ %inc, %for.inc ], [ 0, %for.cond.preheader ]
  %3 = load ptr, ptr %tbl, align 8, !tbaa !36
  %arrayidx = getelementptr inbounds ptr, ptr %3, i64 %i.026
  %4 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp4.not23 = icmp eq ptr %4, null
  br i1 %cmp4.not23, label %for.inc, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %for.body, %__RV_fmd_free.exit
  %fmd.024 = phi ptr [ %5, %__RV_fmd_free.exit ], [ %4, %for.body ]
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %fmd.024, i64 0, i32 3
  %5 = load ptr, ptr %next, align 8, !tbaa !27
  %6 = load ptr, ptr %fmd.024, align 8, !tbaa !23
  %cmp1.i = icmp eq ptr %6, null
  br i1 %cmp1.i, label %__RV_fmd_free.exit, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %lor.lhs.false.i
  %capacity.i = getelementptr inbounds %struct.__RV_fmd, ptr %fmd.024, i64 0, i32 1
  %7 = load i8, ptr %capacity.i, align 8, !tbaa !25
  %cmp318.not.i = icmp eq i8 %7, 0
  br i1 %cmp318.not.i, label %for.end.i, label %for.body.i

for.body.i:                                       ; preds = %for.cond.preheader.i, %__RV_fmd_pmd_dc_snda.exit.i
  %8 = phi i8 [ %17, %__RV_fmd_pmd_dc_snda.exit.i ], [ %7, %for.cond.preheader.i ]
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %__RV_fmd_pmd_dc_snda.exit.i ], [ 0, %for.cond.preheader.i ]
  %9 = load ptr, ptr %fmd.024, align 8, !tbaa !23
  %add.ptr.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %indvars.iv.i
  %cmp.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i, label %__RV_fmd_pmd_dc_snda.exit.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %for.body.i
  %snda.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %indvars.iv.i, i32 2
  %10 = load ptr, ptr %snda.i.i, align 8, !tbaa !19
  %cmp.i.i.i = icmp eq ptr %10, null
  br i1 %cmp.i.i.i, label %if.end4.i.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %10, i64 0, i32 1
  %11 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %11, label %if.else.i.i.i [
    i64 0, label %if.end4.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %11, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %if.end4.i.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %12 = load i32, ptr %10, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %12, 4
  tail call void @free(ptr noundef nonnull %10) #38
  br i1 %cmp7.i.not.i.i, label %if.then2.i.i, label %if.end4.i.i

if.then2.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %13 = load ptr, ptr @stderr, align 8, !tbaa !9
  %14 = load ptr, ptr %add.ptr.i, align 8, !tbaa !21
  %bound.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %indvars.iv.i, i32 1
  %15 = load ptr, ptr %bound.i.i, align 8, !tbaa !22
  %call3.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef nonnull @.str.7, ptr noundef %14, ptr noundef %15) #37
  %16 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %16, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end4.i.i

if.end4.i.i:                                      ; preds = %if.then2.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  store ptr null, ptr %snda.i.i, align 8, !tbaa !19
  %.pre.i = load i8, ptr %capacity.i, align 8, !tbaa !25
  br label %__RV_fmd_pmd_dc_snda.exit.i

__RV_fmd_pmd_dc_snda.exit.i:                      ; preds = %if.end4.i.i, %for.body.i
  %17 = phi i8 [ %8, %for.body.i ], [ %.pre.i, %if.end4.i.i ]
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %18 = zext i8 %17 to i64
  %cmp3.i = icmp ult i64 %indvars.iv.next.i, %18
  br i1 %cmp3.i, label %for.body.i, label %for.end.loopexit20.i, !llvm.loop !28

for.end.loopexit20.i:                             ; preds = %__RV_fmd_pmd_dc_snda.exit.i
  %.pre22.i = load ptr, ptr %fmd.024, align 8, !tbaa !23
  br label %for.end.i

for.end.i:                                        ; preds = %for.end.loopexit20.i, %for.cond.preheader.i
  %19 = phi ptr [ %.pre22.i, %for.end.loopexit20.i ], [ %6, %for.cond.preheader.i ]
  tail call void @free(ptr noundef %19) #38
  br label %__RV_fmd_free.exit

__RV_fmd_free.exit:                               ; preds = %for.end.i, %lor.lhs.false.i
  tail call void @free(ptr noundef nonnull %fmd.024) #38
  %cmp4.not = icmp eq ptr %5, null
  br i1 %cmp4.not, label %for.inc.loopexit, label %lor.lhs.false.i, !llvm.loop !39

for.inc.loopexit:                                 ; preds = %__RV_fmd_free.exit
  %.pre = load i64, ptr %capacity, align 8, !tbaa !38
  br label %for.inc

for.inc:                                          ; preds = %for.inc.loopexit, %for.body
  %20 = phi i64 [ %.pre, %for.inc.loopexit ], [ %2, %for.body ]
  %inc = add nuw i64 %i.026, 1
  %cmp2 = icmp ult i64 %inc, %20
  br i1 %cmp2, label %for.body, label %for.end.loopexit, !llvm.loop !40

for.end.loopexit:                                 ; preds = %for.inc
  %.pre27 = load ptr, ptr %tbl, align 8, !tbaa !36
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit, %for.cond.preheader
  %21 = phi ptr [ %.pre27, %for.end.loopexit ], [ %0, %for.cond.preheader ]
  tail call void @free(ptr noundef %21) #38
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %tbl, i8 0, i64 32, i1 false)
  br label %cleanup

cleanup:                                          ; preds = %entry, %lor.lhs.false, %for.end
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_hashtbl_free_fmd(ptr noundef %tbl) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  tail call void @__RV_hashtbl_free_slots_fmd(ptr noundef nonnull %tbl)
  tail call void @free(ptr noundef nonnull %tbl) #38
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void
}

; Function Attrs: inlinehint nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @__RV_hashtbl_find_fmd(ptr noundef readonly %tbl, ptr noundef %func) local_unnamed_addr #20 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %0 = ptrtoint ptr %func to i64
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %1 = load i64, ptr %capacity, align 8, !tbaa !38
  %shr.i = lshr i64 %0, 20
  %shr1.i = lshr i64 %0, 12
  %2 = xor i64 %shr.i, %shr1.i
  %xor2.i = xor i64 %2, %0
  %shr3.i = lshr i64 %xor2.i, 7
  %shr5.i = lshr i64 %xor2.i, 4
  %3 = xor i64 %shr3.i, %shr5.i
  %xor6.i = xor i64 %3, %xor2.i
  %sub.i = add i64 %1, -1
  %and.i = and i64 %sub.i, %xor6.i
  %4 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr = getelementptr inbounds ptr, ptr %4, i64 %and.i
  %cur.015.i = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %cmp16.i = icmp eq ptr %cur.015.i, null
  br i1 %cmp16.i, label %cleanup, label %if.end.i.preheader

if.end.i.preheader:                               ; preds = %if.end
  %func1.i13 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i, i64 0, i32 2
  %5 = load ptr, ptr %func1.i13, align 8, !tbaa !26
  %cmp2.not.i14 = icmp ult ptr %5, %func
  br i1 %cmp2.not.i14, label %while.cond.i, label %__RV_list_find_fmd_ref.exit

while.cond.i:                                     ; preds = %if.end.i.preheader, %if.end.i
  %cur.017.i15 = phi ptr [ %cur.0.i, %if.end.i ], [ %cur.015.i, %if.end.i.preheader ]
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15, i64 0, i32 3
  %cur.0.i = load ptr, ptr %next.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %cur.0.i, null
  br i1 %cmp.i, label %cleanup, label %if.end.i

if.end.i:                                         ; preds = %while.cond.i
  %func1.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i, align 8, !tbaa !26
  %cmp2.not.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i, label %while.cond.i, label %__RV_list_find_fmd_ref.exit

__RV_list_find_fmd_ref.exit:                      ; preds = %if.end.i, %if.end.i.preheader
  %7 = phi ptr [ %cur.015.i, %if.end.i.preheader ], [ %cur.0.i, %if.end.i ]
  %.lcssa = phi ptr [ %5, %if.end.i.preheader ], [ %6, %if.end.i ]
  %cmp5.i.not = icmp eq ptr %.lcssa, %func
  %spec.select = select i1 %cmp5.i.not, ptr %7, ptr null
  br label %cleanup

cleanup:                                          ; preds = %while.cond.i, %__RV_list_find_fmd_ref.exit, %if.end, %entry
  %retval.0 = phi ptr [ null, %entry ], [ null, %if.end ], [ %spec.select, %__RV_list_find_fmd_ref.exit ], [ null, %while.cond.i ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_hashtbl_insert_fmd(ptr noundef %tbl, ptr noundef %fmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %tbl, null
  %cmp1 = icmp eq ptr %fmd, null
  %or.cond = or i1 %cmp, %cmp1
  br i1 %or.cond, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %func = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 2
  %0 = load ptr, ptr %func, align 8, !tbaa !26
  %1 = ptrtoint ptr %0 to i64
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %2 = load i64, ptr %capacity, align 8, !tbaa !38
  %shr.i = lshr i64 %1, 20
  %shr1.i = lshr i64 %1, 12
  %3 = xor i64 %shr.i, %shr1.i
  %xor2.i = xor i64 %3, %1
  %shr3.i = lshr i64 %xor2.i, 7
  %shr5.i = lshr i64 %xor2.i, 4
  %4 = xor i64 %shr3.i, %shr5.i
  %xor6.i = xor i64 %4, %xor2.i
  %sub.i = add i64 %2, -1
  %and.i = and i64 %xor6.i, %sub.i
  %5 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr = getelementptr inbounds ptr, ptr %5, i64 %and.i
  %cur.015.i.i = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %cmp16.i.i = icmp eq ptr %cur.015.i.i, null
  br i1 %cmp16.i.i, label %if.then3, label %if.end.i.i.preheader

if.end.i.i.preheader:                             ; preds = %if.end
  %func1.i.i39 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i.i39, align 8, !tbaa !26
  %cmp2.not.i.i40 = icmp ult ptr %6, %0
  br i1 %cmp2.not.i.i40, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i

while.cond.i.i:                                   ; preds = %if.end.i.i.preheader, %if.end.i.i
  %7 = phi ptr [ %cur.0.i.i, %if.end.i.i ], [ %cur.015.i.i, %if.end.i.i.preheader ]
  %next.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %7, i64 0, i32 3
  %cur.0.i.i = load ptr, ptr %next.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %cur.0.i.i, null
  br i1 %cmp.i.i, label %if.then3.loopexit, label %if.end.i.i

if.end.i.i:                                       ; preds = %while.cond.i.i
  %func1.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i, i64 0, i32 2
  %8 = load ptr, ptr %func1.i.i, align 8, !tbaa !26
  %cmp2.not.i.i = icmp ult ptr %8, %0
  br i1 %cmp2.not.i.i, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i.loopexit

__RV_list_find_fmd_ref.exit.i.loopexit:           ; preds = %if.end.i.i
  %next.i.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %7, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %__RV_list_find_fmd_ref.exit.i.loopexit, %if.end.i.i.preheader
  %prev.0.lcssa = phi ptr [ %add.ptr, %if.end.i.i.preheader ], [ %next.i.i.le, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa36 = phi ptr [ %cur.015.i.i, %if.end.i.i.preheader ], [ %cur.0.i.i, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa = phi ptr [ %6, %if.end.i.i.preheader ], [ %8, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %cmp5.i.not.i = icmp eq ptr %.lcssa, %0
  br i1 %cmp5.i.not.i, label %__RV_list_insert_fmd.exit.thread, label %if.then3

__RV_list_insert_fmd.exit.thread:                 ; preds = %__RV_list_find_fmd_ref.exit.i
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %.lcssa36, i64 0, i32 3
  %9 = load ptr, ptr %next.i, align 8, !tbaa !27
  %next1.i = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 3
  store ptr %9, ptr %next1.i, align 8, !tbaa !27
  store ptr %fmd, ptr %prev.0.lcssa, align 8, !tbaa !9
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %.lcssa36)
  tail call void @free(ptr noundef nonnull %.lcssa36) #38
  br label %cleanup

if.then3.loopexit:                                ; preds = %while.cond.i.i
  %next.i.i.le50 = getelementptr inbounds %struct.__RV_fmd, ptr %7, i64 0, i32 3
  br label %if.then3

if.then3:                                         ; preds = %if.then3.loopexit, %__RV_list_find_fmd_ref.exit.i, %if.end
  %prev.1 = phi ptr [ %add.ptr, %if.end ], [ %prev.0.lcssa, %__RV_list_find_fmd_ref.exit.i ], [ %next.i.i.le50, %if.then3.loopexit ]
  %10 = phi ptr [ null, %if.end ], [ %.lcssa36, %__RV_list_find_fmd_ref.exit.i ], [ null, %if.then3.loopexit ]
  %next2.i = getelementptr inbounds %struct.__RV_fmd, ptr %fmd, i64 0, i32 3
  store ptr %10, ptr %next2.i, align 8, !tbaa !27
  store ptr %fmd, ptr %prev.1, align 8, !tbaa !9
  %11 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr5 = getelementptr inbounds ptr, ptr %11, i64 %and.i
  %cmp6 = icmp eq ptr %prev.1, %add.ptr5
  br i1 %cmp6, label %land.lhs.true, label %lor.lhs.false.i

land.lhs.true:                                    ; preds = %if.then3
  %12 = load ptr, ptr %next2.i, align 8, !tbaa !27
  %cmp7 = icmp eq ptr %12, null
  br i1 %cmp7, label %if.then8, label %lor.lhs.false.i

if.then8:                                         ; preds = %land.lhs.true
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %13 = load i64, ptr %size, align 8, !tbaa !41
  %inc = add i64 %13, 1
  store i64 %inc, ptr %size, align 8, !tbaa !41
  br label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %if.then3, %land.lhs.true, %if.then8
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 3
  %14 = load i64, ptr %count, align 8, !tbaa !42
  %inc10 = add i64 %14, 1
  store i64 %inc10, ptr %count, align 8, !tbaa !42
  %size.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %15 = load i64, ptr %size.i, align 8, !tbaa !41
  %mul.i = mul i64 %15, 3
  %cmp1.not.i = icmp ugt i64 %inc10, %mul.i
  br i1 %cmp1.not.i, label %if.end.i23, label %cleanup

if.end.i23:                                       ; preds = %lor.lhs.false.i
  %mul2.i = shl i64 %2, 1
  %call.i24 = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i25 = icmp eq ptr %call.i24, null
  br i1 %cmp.i25, label %__RV_hashtbl_create.exit, label %if.end.i26

if.end.i26:                                       ; preds = %if.end.i23
  %mul.i27 = shl i64 %2, 4
  %call1.i = tail call noalias ptr @malloc(i64 noundef %mul.i27) #39
  store ptr %call1.i, ptr %call.i24, align 8, !tbaa !36
  %cmp3.i = icmp eq ptr %call1.i, null
  br i1 %cmp3.i, label %if.then4.i, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %if.end.i26
  %cmp622.not.i = icmp eq i64 %mul2.i, 0
  br i1 %cmp622.not.i, label %for.end.i, label %for.body.preheader.i

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i, i8 0, i64 %mul.i27, i1 false), !tbaa !9
  br label %for.end.i

if.then4.i:                                       ; preds = %if.end.i26
  tail call void @free(ptr noundef nonnull %call.i24) #38
  br label %__RV_hashtbl_create.exit

for.end.i:                                        ; preds = %for.body.preheader.i, %for.cond.preheader.i
  %capacity8.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i24, i64 0, i32 1
  store i64 %mul2.i, ptr %capacity8.i, align 8, !tbaa !38
  %size.i28 = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i24, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i28, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit

__RV_hashtbl_create.exit:                         ; preds = %if.end.i23, %if.then4.i, %for.end.i
  %retval.0.i29 = phi ptr [ null, %if.then4.i ], [ %call.i24, %for.end.i ], [ null, %if.end.i23 ]
  %call3.i = tail call ptr @__RV_hashtbl_transfer_fmds(ptr noundef nonnull %tbl, ptr noundef %retval.0.i29)
  %16 = load ptr, ptr %tbl, align 8, !tbaa !36
  tail call void @free(ptr noundef %16) #38
  %17 = load ptr, ptr %call3.i, align 8, !tbaa !36
  store ptr %17, ptr %tbl, align 8, !tbaa !36
  %capacity6.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i, i64 0, i32 1
  %18 = load <2 x i64>, ptr %capacity6.i, align 8, !tbaa !5
  store <2 x i64> %18, ptr %capacity, align 8, !tbaa !5
  %count10.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i, i64 0, i32 3
  %19 = load i64, ptr %count10.i, align 8, !tbaa !42
  store i64 %19, ptr %count, align 8, !tbaa !42
  tail call void @free(ptr noundef %call3.i) #38
  br label %cleanup

cleanup:                                          ; preds = %__RV_hashtbl_create.exit, %lor.lhs.false.i, %__RV_list_insert_fmd.exit.thread, %entry
  %retval.0 = phi ptr [ null, %entry ], [ %fmd, %__RV_list_insert_fmd.exit.thread ], [ %fmd, %lor.lhs.false.i ], [ %fmd, %__RV_hashtbl_create.exit ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_hashtbl_resize_fmd(ptr noundef %tbl) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %cleanup, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %entry
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 3
  %0 = load i64, ptr %count, align 8, !tbaa !42
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %1 = load i64, ptr %size, align 8, !tbaa !41
  %mul = mul i64 %1, 3
  %cmp1.not = icmp ugt i64 %0, %mul
  br i1 %cmp1.not, label %if.end, label %cleanup

if.end:                                           ; preds = %lor.lhs.false
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %2 = load i64, ptr %capacity, align 8, !tbaa !38
  %mul2 = shl i64 %2, 1
  %call.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_hashtbl_create.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %mul.i = shl i64 %2, 4
  %call1.i = tail call noalias ptr @malloc(i64 noundef %mul.i) #39
  store ptr %call1.i, ptr %call.i, align 8, !tbaa !36
  %cmp3.i = icmp eq ptr %call1.i, null
  br i1 %cmp3.i, label %if.then4.i, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %if.end.i
  %cmp622.not.i = icmp eq i64 %mul2, 0
  br i1 %cmp622.not.i, label %for.end.i, label %for.body.preheader.i

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i, i8 0, i64 %mul.i, i1 false), !tbaa !9
  br label %for.end.i

if.then4.i:                                       ; preds = %if.end.i
  tail call void @free(ptr noundef nonnull %call.i) #38
  br label %__RV_hashtbl_create.exit

for.end.i:                                        ; preds = %for.body.preheader.i, %for.cond.preheader.i
  %capacity8.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 1
  store i64 %mul2, ptr %capacity8.i, align 8, !tbaa !38
  %size.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit

__RV_hashtbl_create.exit:                         ; preds = %if.end, %if.then4.i, %for.end.i
  %retval.0.i = phi ptr [ null, %if.then4.i ], [ %call.i, %for.end.i ], [ null, %if.end ]
  %call3 = tail call ptr @__RV_hashtbl_transfer_fmds(ptr noundef nonnull %tbl, ptr noundef %retval.0.i)
  %3 = load ptr, ptr %tbl, align 8, !tbaa !36
  tail call void @free(ptr noundef %3) #38
  %4 = load ptr, ptr %call3, align 8, !tbaa !36
  store ptr %4, ptr %tbl, align 8, !tbaa !36
  %capacity6 = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3, i64 0, i32 1
  %5 = load <2 x i64>, ptr %capacity6, align 8, !tbaa !5
  store <2 x i64> %5, ptr %capacity, align 8, !tbaa !5
  %count10 = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3, i64 0, i32 3
  %6 = load i64, ptr %count10, align 8, !tbaa !42
  store i64 %6, ptr %count, align 8, !tbaa !42
  tail call void @free(ptr noundef %call3) #38
  br label %cleanup

cleanup:                                          ; preds = %entry, %lor.lhs.false, %__RV_hashtbl_create.exit
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_hashtbl_insert_fmd_func(ptr noundef %tbl, ptr noundef %func, i8 noundef zeroext %capacity) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %0 = ptrtoint ptr %func to i64
  %capacity1 = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %1 = load i64, ptr %capacity1, align 8, !tbaa !38
  %shr.i = lshr i64 %0, 20
  %shr1.i = lshr i64 %0, 12
  %2 = xor i64 %shr.i, %shr1.i
  %xor2.i = xor i64 %2, %0
  %shr3.i = lshr i64 %xor2.i, 7
  %shr5.i = lshr i64 %xor2.i, 4
  %3 = xor i64 %shr3.i, %shr5.i
  %xor6.i = xor i64 %3, %xor2.i
  %sub.i = add i64 %1, -1
  %and.i = and i64 %sub.i, %xor6.i
  %4 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr = getelementptr inbounds ptr, ptr %4, i64 %and.i
  %cur.015.i.i = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %cmp16.i.i = icmp eq ptr %cur.015.i.i, null
  br i1 %cmp16.i.i, label %if.end.i, label %if.end.i.i.preheader

if.end.i.i.preheader:                             ; preds = %if.end
  %func1.i.i44 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i, i64 0, i32 2
  %5 = load ptr, ptr %func1.i.i44, align 8, !tbaa !26
  %cmp2.not.i.i45 = icmp ult ptr %5, %func
  br i1 %cmp2.not.i.i45, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i

while.cond.i.i:                                   ; preds = %if.end.i.i.preheader, %if.end.i.i
  %6 = phi ptr [ %cur.0.i.i, %if.end.i.i ], [ %cur.015.i.i, %if.end.i.i.preheader ]
  %next.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %6, i64 0, i32 3
  %cur.0.i.i = load ptr, ptr %next.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %cur.0.i.i, null
  br i1 %cmp.i.i, label %if.end.i.loopexit, label %if.end.i.i

if.end.i.i:                                       ; preds = %while.cond.i.i
  %func1.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i, align 8, !tbaa !26
  %cmp2.not.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i.loopexit

__RV_list_find_fmd_ref.exit.i.loopexit:           ; preds = %if.end.i.i
  %next.i.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %6, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %__RV_list_find_fmd_ref.exit.i.loopexit, %if.end.i.i.preheader
  %prev.0.lcssa = phi ptr [ %add.ptr, %if.end.i.i.preheader ], [ %next.i.i.le, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa41 = phi ptr [ %cur.015.i.i, %if.end.i.i.preheader ], [ %cur.0.i.i, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa = phi ptr [ %5, %if.end.i.i.preheader ], [ %7, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %cmp5.i.not.i = icmp eq ptr %.lcssa, %func
  br i1 %cmp5.i.not.i, label %if.then3, label %if.end.i

if.end.i.loopexit:                                ; preds = %while.cond.i.i
  %next.i.i.le55 = getelementptr inbounds %struct.__RV_fmd, ptr %6, i64 0, i32 3
  br label %if.end.i

if.end.i:                                         ; preds = %if.end.i.loopexit, %__RV_list_find_fmd_ref.exit.i, %if.end
  %prev.1 = phi ptr [ %add.ptr, %if.end ], [ %prev.0.lcssa, %__RV_list_find_fmd_ref.exit.i ], [ %next.i.i.le55, %if.end.i.loopexit ]
  %call.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i8.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i8.i, label %if.end4, label %if.end.i9.i

if.end.i9.i:                                      ; preds = %if.end.i
  %conv.i10.i = zext i8 %capacity to i64
  %mul.i.i = mul nuw nsw i64 %conv.i10.i, 24
  %call1.i.i = tail call noalias ptr @malloc(i64 noundef %mul.i.i) #39
  store ptr %call1.i.i, ptr %call.i.i, align 8, !tbaa !23
  %cmp3.i.i = icmp eq ptr %call1.i.i, null
  br i1 %cmp3.i.i, label %if.then5.i.i, label %for.cond.preheader.i.i

for.cond.preheader.i.i:                           ; preds = %if.end.i9.i
  %cmp937.not.i.i = icmp eq i8 %capacity, 0
  br i1 %cmp937.not.i.i, label %for.end.i.i, label %for.body.preheader.i.i

for.body.preheader.i.i:                           ; preds = %for.cond.preheader.i.i
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i.i, i8 0, i64 %mul.i.i, i1 false), !tbaa !9
  br label %for.end.i.i

if.then5.i.i:                                     ; preds = %if.end.i9.i
  tail call void @free(ptr noundef nonnull %call.i.i) #38
  br label %if.end4

for.end.i.i:                                      ; preds = %for.body.preheader.i.i, %for.cond.preheader.i.i
  %capacity18.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %call.i.i, i64 0, i32 1
  store i8 %capacity, ptr %capacity18.i.i, align 8, !tbaa !25
  %func19.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %call.i.i, i64 0, i32 2
  store ptr %func, ptr %func19.i.i, align 8, !tbaa !26
  %next.i11.i = getelementptr inbounds %struct.__RV_fmd, ptr %call.i.i, i64 0, i32 3
  store ptr null, ptr %next.i11.i, align 8, !tbaa !27
  br label %if.end4

if.then3:                                         ; preds = %__RV_list_find_fmd_ref.exit.i
  tail call void @__RV_fmd_resize_pmds(ptr noundef nonnull %.lcssa41, i8 noundef zeroext %capacity, i8 noundef zeroext 0)
  %8 = load ptr, ptr %prev.0.lcssa, align 8, !tbaa !9
  tail call void @__RV_fmd_resize_pmds(ptr noundef %8, i8 noundef zeroext %capacity, i8 noundef zeroext 0)
  %9 = load ptr, ptr %prev.0.lcssa, align 8, !tbaa !9
  br label %cleanup

if.end4:                                          ; preds = %for.end.i.i, %if.then5.i.i, %if.end.i
  %retval.0.i12.i = phi ptr [ null, %if.then5.i.i ], [ %call.i.i, %for.end.i.i ], [ null, %if.end.i ]
  %10 = load ptr, ptr %prev.1, align 8, !tbaa !9
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %retval.0.i12.i, i64 0, i32 3
  store ptr %10, ptr %next.i, align 8, !tbaa !27
  store ptr %retval.0.i12.i, ptr %prev.1, align 8, !tbaa !9
  %11 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr6 = getelementptr inbounds ptr, ptr %11, i64 %and.i
  %cmp7 = icmp eq ptr %prev.1, %add.ptr6
  br i1 %cmp7, label %land.lhs.true, label %lor.lhs.false.i

land.lhs.true:                                    ; preds = %if.end4
  %12 = load ptr, ptr %next.i, align 8, !tbaa !27
  %cmp8 = icmp eq ptr %12, null
  br i1 %cmp8, label %if.then9, label %lor.lhs.false.i

if.then9:                                         ; preds = %land.lhs.true
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %13 = load i64, ptr %size, align 8, !tbaa !41
  %inc = add i64 %13, 1
  store i64 %inc, ptr %size, align 8, !tbaa !41
  br label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %if.end4, %land.lhs.true, %if.then9
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 3
  %14 = load i64, ptr %count, align 8, !tbaa !42
  %inc11 = add i64 %14, 1
  store i64 %inc11, ptr %count, align 8, !tbaa !42
  %size.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %15 = load i64, ptr %size.i, align 8, !tbaa !41
  %mul.i = mul i64 %15, 3
  %cmp1.not.i = icmp ugt i64 %inc11, %mul.i
  br i1 %cmp1.not.i, label %if.end.i24, label %cleanup

if.end.i24:                                       ; preds = %lor.lhs.false.i
  %mul2.i = shl i64 %1, 1
  %call.i.i25 = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i26 = icmp eq ptr %call.i.i25, null
  br i1 %cmp.i.i26, label %__RV_hashtbl_create.exit.i, label %if.end.i.i27

if.end.i.i27:                                     ; preds = %if.end.i24
  %mul.i.i28 = shl i64 %1, 4
  %call1.i.i29 = tail call noalias ptr @malloc(i64 noundef %mul.i.i28) #39
  store ptr %call1.i.i29, ptr %call.i.i25, align 8, !tbaa !36
  %cmp3.i.i30 = icmp eq ptr %call1.i.i29, null
  br i1 %cmp3.i.i30, label %if.then4.i.i, label %for.cond.preheader.i.i31

for.cond.preheader.i.i31:                         ; preds = %if.end.i.i27
  %cmp622.not.i.i = icmp eq i64 %mul2.i, 0
  br i1 %cmp622.not.i.i, label %for.end.i.i33, label %for.body.preheader.i.i32

for.body.preheader.i.i32:                         ; preds = %for.cond.preheader.i.i31
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i.i29, i8 0, i64 %mul.i.i28, i1 false), !tbaa !9
  br label %for.end.i.i33

if.then4.i.i:                                     ; preds = %if.end.i.i27
  tail call void @free(ptr noundef nonnull %call.i.i25) #38
  br label %__RV_hashtbl_create.exit.i

for.end.i.i33:                                    ; preds = %for.body.preheader.i.i32, %for.cond.preheader.i.i31
  %capacity8.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i25, i64 0, i32 1
  store i64 %mul2.i, ptr %capacity8.i.i, align 8, !tbaa !38
  %size.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i25, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit.i

__RV_hashtbl_create.exit.i:                       ; preds = %for.end.i.i33, %if.then4.i.i, %if.end.i24
  %retval.0.i.i = phi ptr [ null, %if.then4.i.i ], [ %call.i.i25, %for.end.i.i33 ], [ null, %if.end.i24 ]
  %call3.i = tail call ptr @__RV_hashtbl_transfer_fmds(ptr noundef nonnull %tbl, ptr noundef %retval.0.i.i)
  %16 = load ptr, ptr %tbl, align 8, !tbaa !36
  tail call void @free(ptr noundef %16) #38
  %17 = load ptr, ptr %call3.i, align 8, !tbaa !36
  store ptr %17, ptr %tbl, align 8, !tbaa !36
  %capacity6.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i, i64 0, i32 1
  %18 = load <2 x i64>, ptr %capacity6.i, align 8, !tbaa !5
  store <2 x i64> %18, ptr %capacity1, align 8, !tbaa !5
  %count10.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i, i64 0, i32 3
  %19 = load i64, ptr %count10.i, align 8, !tbaa !42
  store i64 %19, ptr %count, align 8, !tbaa !42
  tail call void @free(ptr noundef %call3.i) #38
  br label %cleanup

cleanup:                                          ; preds = %__RV_hashtbl_create.exit.i, %lor.lhs.false.i, %entry, %if.then3
  %retval.0 = phi ptr [ %9, %if.then3 ], [ null, %entry ], [ %retval.0.i12.i, %lor.lhs.false.i ], [ %retval.0.i12.i, %__RV_hashtbl_create.exit.i ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local i32 @__RV_hashtbl_remove_fmd(ptr noundef %tbl, ptr noundef %func) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %tbl, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %0 = ptrtoint ptr %func to i64
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 1
  %1 = load i64, ptr %capacity, align 8, !tbaa !38
  %shr.i = lshr i64 %0, 20
  %shr1.i = lshr i64 %0, 12
  %2 = xor i64 %shr.i, %shr1.i
  %xor2.i = xor i64 %2, %0
  %shr3.i = lshr i64 %xor2.i, 7
  %shr5.i = lshr i64 %xor2.i, 4
  %3 = xor i64 %shr3.i, %shr5.i
  %xor6.i = xor i64 %3, %xor2.i
  %sub.i = add i64 %1, -1
  %and.i = and i64 %sub.i, %xor6.i
  %4 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr = getelementptr inbounds ptr, ptr %4, i64 %and.i
  %cur.015.i.i = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %cmp16.i.i = icmp eq ptr %cur.015.i.i, null
  br i1 %cmp16.i.i, label %cleanup, label %if.end.i.i.preheader

if.end.i.i.preheader:                             ; preds = %if.end
  %func1.i.i26 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i, i64 0, i32 2
  %5 = load ptr, ptr %func1.i.i26, align 8, !tbaa !26
  %cmp2.not.i.i27 = icmp ult ptr %5, %func
  br i1 %cmp2.not.i.i27, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i

while.cond.i.i:                                   ; preds = %if.end.i.i.preheader, %if.end.i.i
  %6 = phi ptr [ %cur.0.i.i, %if.end.i.i ], [ %cur.015.i.i, %if.end.i.i.preheader ]
  %next.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %6, i64 0, i32 3
  %cur.0.i.i = load ptr, ptr %next.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %cur.0.i.i, null
  br i1 %cmp.i.i, label %cleanup, label %if.end.i.i

if.end.i.i:                                       ; preds = %while.cond.i.i
  %func1.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i, align 8, !tbaa !26
  %cmp2.not.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i.loopexit

__RV_list_find_fmd_ref.exit.i.loopexit:           ; preds = %if.end.i.i
  %next.i.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %6, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %__RV_list_find_fmd_ref.exit.i.loopexit, %if.end.i.i.preheader
  %prev.0.lcssa = phi ptr [ %add.ptr, %if.end.i.i.preheader ], [ %next.i.i.le, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa23 = phi ptr [ %cur.015.i.i, %if.end.i.i.preheader ], [ %cur.0.i.i, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %.lcssa = phi ptr [ %5, %if.end.i.i.preheader ], [ %7, %__RV_list_find_fmd_ref.exit.i.loopexit ]
  %cmp5.i.not.i = icmp eq ptr %.lcssa, %func
  br i1 %cmp5.i.not.i, label %if.end3, label %cleanup

if.end3:                                          ; preds = %__RV_list_find_fmd_ref.exit.i
  %next.i = getelementptr inbounds %struct.__RV_fmd, ptr %.lcssa23, i64 0, i32 3
  %8 = load ptr, ptr %next.i, align 8, !tbaa !27
  store ptr %8, ptr %prev.0.lcssa, align 8, !tbaa !9
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %.lcssa23)
  tail call void @free(ptr noundef nonnull %.lcssa23) #38
  %9 = load ptr, ptr %tbl, align 8, !tbaa !36
  %add.ptr5 = getelementptr inbounds ptr, ptr %9, i64 %and.i
  %cmp6 = icmp eq ptr %prev.0.lcssa, %add.ptr5
  br i1 %cmp6, label %land.lhs.true, label %if.end9

land.lhs.true:                                    ; preds = %if.end3
  %10 = load ptr, ptr %prev.0.lcssa, align 8, !tbaa !9
  %cmp7 = icmp eq ptr %10, null
  br i1 %cmp7, label %if.then8, label %if.end9

if.then8:                                         ; preds = %land.lhs.true
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 2
  %11 = load i64, ptr %size, align 8, !tbaa !41
  %dec = add i64 %11, -1
  store i64 %dec, ptr %size, align 8, !tbaa !41
  br label %if.end9

if.end9:                                          ; preds = %if.then8, %land.lhs.true, %if.end3
  %count = getelementptr inbounds %struct.__RV_hashtbl, ptr %tbl, i64 0, i32 3
  %12 = load i64, ptr %count, align 8, !tbaa !42
  %dec10 = add i64 %12, -1
  store i64 %dec10, ptr %count, align 8, !tbaa !42
  br label %cleanup

cleanup:                                          ; preds = %while.cond.i.i, %if.end, %__RV_list_find_fmd_ref.exit.i, %entry, %if.end9
  %retval.0 = phi i32 [ 1, %if.end9 ], [ 0, %entry ], [ 0, %__RV_list_find_fmd_ref.exit.i ], [ 0, %if.end ], [ 0, %while.cond.i.i ]
  ret i32 %retval.0
}

; Function Attrs: nounwind uwtable
define dso_local ptr @__RV_hashtbl_transfer_fmds(ptr noundef %old_tbl, ptr noundef %new_tbl) local_unnamed_addr #0 {
entry:
  %cmp = icmp eq ptr %new_tbl, null
  br i1 %cmp, label %cleanup, label %if.end

if.end:                                           ; preds = %entry
  %cmp1 = icmp eq ptr %old_tbl, null
  br i1 %cmp1, label %cleanup, label %for.cond.preheader

for.cond.preheader:                               ; preds = %if.end
  %capacity = getelementptr inbounds %struct.__RV_hashtbl, ptr %old_tbl, i64 0, i32 1
  %0 = load i64, ptr %capacity, align 8, !tbaa !38
  %cmp445.not = icmp eq i64 %0, 0
  br i1 %cmp445.not, label %for.end, label %for.body.lr.ph

for.body.lr.ph:                                   ; preds = %for.cond.preheader
  %capacity.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %new_tbl, i64 0, i32 1
  %size.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %new_tbl, i64 0, i32 2
  %count.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %new_tbl, i64 0, i32 3
  br label %for.body

for.body:                                         ; preds = %for.body.lr.ph, %for.inc
  %1 = phi i64 [ %0, %for.body.lr.ph ], [ %25, %for.inc ]
  %i.046 = phi i64 [ 0, %for.body.lr.ph ], [ %inc, %for.inc ]
  %2 = load ptr, ptr %old_tbl, align 8, !tbaa !36
  %arrayidx = getelementptr inbounds ptr, ptr %2, i64 %i.046
  %3 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  store ptr null, ptr %arrayidx, align 8, !tbaa !9
  %cmp7.not43 = icmp eq ptr %3, null
  br i1 %cmp7.not43, label %for.inc, label %if.end.i

if.end.i:                                         ; preds = %for.body, %__RV_hashtbl_insert_fmd.exit
  %4 = phi ptr [ %5, %__RV_hashtbl_insert_fmd.exit ], [ %3, %for.body ]
  %next = getelementptr inbounds %struct.__RV_fmd, ptr %4, i64 0, i32 3
  %5 = load ptr, ptr %next, align 8, !tbaa !27
  store ptr null, ptr %next, align 8, !tbaa !27
  %func.i = getelementptr inbounds %struct.__RV_fmd, ptr %4, i64 0, i32 2
  %6 = load ptr, ptr %func.i, align 8, !tbaa !26
  %7 = ptrtoint ptr %6 to i64
  %8 = load i64, ptr %capacity.i, align 8, !tbaa !38
  %shr.i.i = lshr i64 %7, 20
  %shr1.i.i = lshr i64 %7, 12
  %9 = xor i64 %shr.i.i, %shr1.i.i
  %xor2.i.i = xor i64 %9, %7
  %shr3.i.i = lshr i64 %xor2.i.i, 7
  %shr5.i.i = lshr i64 %xor2.i.i, 4
  %10 = xor i64 %shr3.i.i, %shr5.i.i
  %xor6.i.i = xor i64 %10, %xor2.i.i
  %sub.i.i = add i64 %8, -1
  %and.i.i = and i64 %xor6.i.i, %sub.i.i
  %11 = load ptr, ptr %new_tbl, align 8, !tbaa !36
  %add.ptr.i = getelementptr inbounds ptr, ptr %11, i64 %and.i.i
  %cur.015.i.i.i = load ptr, ptr %add.ptr.i, align 8, !tbaa !9
  %cmp16.i.i.i = icmp eq ptr %cur.015.i.i.i, null
  br i1 %cmp16.i.i.i, label %if.then3.i, label %if.end.i.i.i.preheader

if.end.i.i.i.preheader:                           ; preds = %if.end.i
  %func1.i.i.i39 = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i, i64 0, i32 2
  %12 = load ptr, ptr %func1.i.i.i39, align 8, !tbaa !26
  %cmp2.not.i.i.i40 = icmp ult ptr %12, %6
  br i1 %cmp2.not.i.i.i40, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

while.cond.i.i.i:                                 ; preds = %if.end.i.i.i.preheader, %if.end.i.i.i
  %13 = phi ptr [ %cur.0.i.i.i, %if.end.i.i.i ], [ %cur.015.i.i.i, %if.end.i.i.i.preheader ]
  %next.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %13, i64 0, i32 3
  %cur.0.i.i.i = load ptr, ptr %next.i.i.i, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %cur.0.i.i.i, null
  br i1 %cmp.i.i.i, label %if.then3.i.loopexit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %while.cond.i.i.i
  %func1.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i, i64 0, i32 2
  %14 = load ptr, ptr %func1.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i = icmp ult ptr %14, %6
  br i1 %cmp2.not.i.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.loopexit

__RV_list_find_fmd_ref.exit.i.i.loopexit:         ; preds = %if.end.i.i.i
  %next.i.i.i.le = getelementptr inbounds %struct.__RV_fmd, ptr %13, i64 0, i32 3
  br label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %__RV_list_find_fmd_ref.exit.i.i.loopexit, %if.end.i.i.i.preheader
  %prev.i.0.lcssa = phi ptr [ %add.ptr.i, %if.end.i.i.i.preheader ], [ %next.i.i.i.le, %__RV_list_find_fmd_ref.exit.i.i.loopexit ]
  %.lcssa36 = phi ptr [ %cur.015.i.i.i, %if.end.i.i.i.preheader ], [ %cur.0.i.i.i, %__RV_list_find_fmd_ref.exit.i.i.loopexit ]
  %.lcssa = phi ptr [ %12, %if.end.i.i.i.preheader ], [ %14, %__RV_list_find_fmd_ref.exit.i.i.loopexit ]
  %cmp5.i.not.i.i = icmp eq ptr %.lcssa, %6
  br i1 %cmp5.i.not.i.i, label %__RV_list_insert_fmd.exit.i.thread, label %if.then3.i

__RV_list_insert_fmd.exit.i.thread:               ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %next.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %.lcssa36, i64 0, i32 3
  %15 = load ptr, ptr %next.i.i, align 8, !tbaa !27
  store ptr %15, ptr %next, align 8, !tbaa !27
  store ptr %4, ptr %prev.i.0.lcssa, align 8, !tbaa !9
  tail call void @__RV_fmd_free_pmds(ptr noundef nonnull %.lcssa36)
  tail call void @free(ptr noundef nonnull %.lcssa36) #38
  br label %__RV_hashtbl_insert_fmd.exit

if.then3.i.loopexit:                              ; preds = %while.cond.i.i.i
  %next.i.i.i.le56 = getelementptr inbounds %struct.__RV_fmd, ptr %13, i64 0, i32 3
  br label %if.then3.i

if.then3.i:                                       ; preds = %if.then3.i.loopexit, %__RV_list_find_fmd_ref.exit.i.i, %if.end.i
  %prev.i.1 = phi ptr [ %add.ptr.i, %if.end.i ], [ %prev.i.0.lcssa, %__RV_list_find_fmd_ref.exit.i.i ], [ %next.i.i.i.le56, %if.then3.i.loopexit ]
  %16 = phi ptr [ null, %if.end.i ], [ %.lcssa36, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %if.then3.i.loopexit ]
  store ptr %16, ptr %next, align 8, !tbaa !27
  store ptr %4, ptr %prev.i.1, align 8, !tbaa !9
  %17 = load ptr, ptr %new_tbl, align 8, !tbaa !36
  %add.ptr5.i = getelementptr inbounds ptr, ptr %17, i64 %and.i.i
  %cmp6.i = icmp eq ptr %prev.i.1, %add.ptr5.i
  br i1 %cmp6.i, label %land.lhs.true.i, label %if.then3.i.lor.lhs.false.i.i_crit_edge

if.then3.i.lor.lhs.false.i.i_crit_edge:           ; preds = %if.then3.i
  %.pre = load i64, ptr %size.i, align 8, !tbaa !41
  br label %lor.lhs.false.i.i

land.lhs.true.i:                                  ; preds = %if.then3.i
  %18 = load ptr, ptr %next, align 8, !tbaa !27
  %cmp7.i = icmp eq ptr %18, null
  %.pre50 = load i64, ptr %size.i, align 8, !tbaa !41
  br i1 %cmp7.i, label %if.then8.i, label %lor.lhs.false.i.i

if.then8.i:                                       ; preds = %land.lhs.true.i
  %inc.i = add i64 %.pre50, 1
  store i64 %inc.i, ptr %size.i, align 8, !tbaa !41
  br label %lor.lhs.false.i.i

lor.lhs.false.i.i:                                ; preds = %if.then3.i.lor.lhs.false.i.i_crit_edge, %land.lhs.true.i, %if.then8.i
  %19 = phi i64 [ %.pre, %if.then3.i.lor.lhs.false.i.i_crit_edge ], [ %.pre50, %land.lhs.true.i ], [ %inc.i, %if.then8.i ]
  %20 = load i64, ptr %count.i, align 8, !tbaa !42
  %inc10.i = add i64 %20, 1
  store i64 %inc10.i, ptr %count.i, align 8, !tbaa !42
  %mul.i.i = mul i64 %19, 3
  %cmp1.not.i.i = icmp ugt i64 %inc10.i, %mul.i.i
  br i1 %cmp1.not.i.i, label %if.end.i23.i, label %__RV_hashtbl_insert_fmd.exit

if.end.i23.i:                                     ; preds = %lor.lhs.false.i.i
  %mul2.i.i = shl i64 %8, 1
  %call.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i26 = icmp eq ptr %call.i, null
  br i1 %cmp.i26, label %__RV_hashtbl_create.exit, label %if.end.i27

if.end.i27:                                       ; preds = %if.end.i23.i
  %mul.i = shl i64 %8, 4
  %call1.i = tail call noalias ptr @malloc(i64 noundef %mul.i) #39
  store ptr %call1.i, ptr %call.i, align 8, !tbaa !36
  %cmp3.i = icmp eq ptr %call1.i, null
  br i1 %cmp3.i, label %if.then4.i, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %if.end.i27
  %cmp622.not.i = icmp eq i64 %mul2.i.i, 0
  br i1 %cmp622.not.i, label %for.end.i, label %for.body.preheader.i

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %call1.i, i8 0, i64 %mul.i, i1 false), !tbaa !9
  br label %for.end.i

if.then4.i:                                       ; preds = %if.end.i27
  tail call void @free(ptr noundef nonnull %call.i) #38
  br label %__RV_hashtbl_create.exit

for.end.i:                                        ; preds = %for.body.preheader.i, %for.cond.preheader.i
  %capacity8.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 1
  store i64 %mul2.i.i, ptr %capacity8.i, align 8, !tbaa !38
  %size.i28 = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i28, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit

__RV_hashtbl_create.exit:                         ; preds = %if.end.i23.i, %if.then4.i, %for.end.i
  %retval.0.i29 = phi ptr [ null, %if.then4.i ], [ %call.i, %for.end.i ], [ null, %if.end.i23.i ]
  %call3.i.i = tail call ptr @__RV_hashtbl_transfer_fmds(ptr noundef nonnull %new_tbl, ptr noundef %retval.0.i29)
  %21 = load ptr, ptr %new_tbl, align 8, !tbaa !36
  tail call void @free(ptr noundef %21) #38
  %22 = load ptr, ptr %call3.i.i, align 8, !tbaa !36
  store ptr %22, ptr %new_tbl, align 8, !tbaa !36
  %capacity6.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i.i, i64 0, i32 1
  %23 = load <2 x i64>, ptr %capacity6.i.i, align 8, !tbaa !5
  store <2 x i64> %23, ptr %capacity.i, align 8, !tbaa !5
  %count10.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call3.i.i, i64 0, i32 3
  %24 = load i64, ptr %count10.i.i, align 8, !tbaa !42
  store i64 %24, ptr %count.i, align 8, !tbaa !42
  tail call void @free(ptr noundef %call3.i.i) #38
  br label %__RV_hashtbl_insert_fmd.exit

__RV_hashtbl_insert_fmd.exit:                     ; preds = %lor.lhs.false.i.i, %__RV_hashtbl_create.exit, %__RV_list_insert_fmd.exit.i.thread
  %cmp7.not = icmp eq ptr %5, null
  br i1 %cmp7.not, label %for.inc.loopexit, label %if.end.i, !llvm.loop !43

for.inc.loopexit:                                 ; preds = %__RV_hashtbl_insert_fmd.exit
  %.pre51 = load i64, ptr %capacity, align 8, !tbaa !38
  br label %for.inc

for.inc:                                          ; preds = %for.inc.loopexit, %for.body
  %25 = phi i64 [ %.pre51, %for.inc.loopexit ], [ %1, %for.body ]
  %inc = add nuw i64 %i.046, 1
  %cmp4 = icmp ult i64 %inc, %25
  br i1 %cmp4, label %for.body, label %for.end, !llvm.loop !44

for.end:                                          ; preds = %for.inc, %for.cond.preheader
  %size = getelementptr inbounds %struct.__RV_hashtbl, ptr %old_tbl, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size, i8 0, i64 16, i1 false)
  br label %cleanup

cleanup:                                          ; preds = %if.end, %entry, %for.end
  %retval.0 = phi ptr [ %new_tbl, %for.end ], [ %old_tbl, %entry ], [ %new_tbl, %if.end ]
  ret ptr %retval.0
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local nonnull ptr @__RV_hashtbl_get_hashtbl_ref_fmd() local_unnamed_addr #15 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp = icmp eq ptr %0, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %call.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_hashtbl_create.exit, label %if.end.i

if.end.i:                                         ; preds = %if.then
  %calloc = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc, ptr %call.i, align 8, !tbaa !36
  %cmp3.i = icmp eq ptr %calloc, null
  br i1 %cmp3.i, label %if.then4.i, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %if.end.i
  %capacity8.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i, align 8, !tbaa !38
  %size.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit

if.then4.i:                                       ; preds = %if.end.i
  tail call void @free(ptr noundef nonnull %call.i) #38
  br label %__RV_hashtbl_create.exit

__RV_hashtbl_create.exit:                         ; preds = %if.then, %if.then4.i, %for.cond.preheader.i
  %retval.0.i = phi ptr [ null, %if.then4.i ], [ %call.i, %for.cond.preheader.i ], [ null, %if.then ]
  store ptr %retval.0.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end

if.end:                                           ; preds = %__RV_hashtbl_create.exit, %entry
  ret ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl
}

; Function Attrs: inlinehint mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local ptr @__RV_hashtbl_get_hashtbl_fmd() local_unnamed_addr #21 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %0, null
  br i1 %cmp.i, label %if.then.i, label %__RV_hashtbl_get_hashtbl_ref_fmd.exit

if.then.i:                                        ; preds = %entry
  %call.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i.i, label %__RV_hashtbl_create.exit.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then.i
  %calloc.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i, ptr %call.i.i, align 8, !tbaa !36
  %cmp3.i.i = icmp eq ptr %calloc.i, null
  br i1 %cmp3.i.i, label %if.then4.i.i, label %for.cond.preheader.i.i

for.cond.preheader.i.i:                           ; preds = %if.end.i.i
  %capacity8.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i, align 8, !tbaa !38
  %size.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit.i

if.then4.i.i:                                     ; preds = %if.end.i.i
  tail call void @free(ptr noundef nonnull %call.i.i) #38
  br label %__RV_hashtbl_create.exit.i

__RV_hashtbl_create.exit.i:                       ; preds = %if.then4.i.i, %for.cond.preheader.i.i, %if.then.i
  %retval.0.i.i = phi ptr [ null, %if.then4.i.i ], [ %call.i.i, %for.cond.preheader.i.i ], [ null, %if.then.i ]
  store ptr %retval.0.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_hashtbl_get_hashtbl_ref_fmd.exit

__RV_hashtbl_get_hashtbl_ref_fmd.exit:            ; preds = %entry, %__RV_hashtbl_create.exit.i
  %1 = phi ptr [ %0, %entry ], [ %retval.0.i.i, %__RV_hashtbl_create.exit.i ]
  ret ptr %1
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @__RV_sstrlen(ptr noundef readonly %str) local_unnamed_addr #22 {
entry:
  %tobool.not5 = icmp eq ptr %str, null
  br i1 %tobool.not5, label %while.end, label %land.rhs.preheader

land.rhs.preheader:                               ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not9 = icmp eq i8 %0, 0
  br i1 %cmp.not9, label %while.end, label %while.body

while.body:                                       ; preds = %land.rhs.preheader, %while.body
  %str.addr.0611 = phi ptr [ %incdec.ptr, %while.body ], [ %str, %land.rhs.preheader ]
  %length.0710 = phi i32 [ %inc, %while.body ], [ 0, %land.rhs.preheader ]
  %inc = add nuw nsw i32 %length.0710, 1
  %incdec.ptr = getelementptr inbounds i8, ptr %str.addr.0611, i64 1
  %1 = load i8, ptr %incdec.ptr, align 1, !tbaa !45
  %cmp.not = icmp eq i8 %1, 0
  br i1 %cmp.not, label %while.end, label %while.body

while.end:                                        ; preds = %while.body, %land.rhs.preheader, %entry
  %length.0.lcssa = phi i32 [ 0, %entry ], [ 0, %land.rhs.preheader ], [ %inc, %while.body ]
  ret i32 %length.0.lcssa
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_create(ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i = lshr i64 %2, 25
  %and.i.i = and i64 %shr.i.i, 8388607
  %arrayidx.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i
  %3 = load ptr, ptr %arrayidx.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %if.then.i, label %__RV_trie_insert_pmd_ptr.exit

if.then.i:                                        ; preds = %__RV_trie_get_trie_pmd.exit
  %call.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 134217728, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i = icmp eq ptr %call.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i, label %if.else.i.i, label %__RV_trie_create_secondary.exit.i

if.else.i.i:                                      ; preds = %if.then.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.10, ptr noundef nonnull @.str.9, i32 noundef 887, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #40
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %if.then.i
  store ptr %call.i.i, ptr %arrayidx.i, align 8, !tbaa !9
  br label %__RV_trie_insert_pmd_ptr.exit

__RV_trie_insert_pmd_ptr.exit:                    ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_create_secondary.exit.i
  %secondary_table.0.i = phi ptr [ %call.i.i, %__RV_trie_create_secondary.exit.i ], [ %3, %__RV_trie_get_trie_pmd.exit ]
  %shr1.i.i = lshr i64 %2, 3
  %and2.i.i = and i64 %shr1.i.i, 4194303
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 3
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  %add.ptr.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i
  ret ptr %add.ptr.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_lookup(ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i = lshr i64 %2, 25
  %and.i.i = and i64 %shr.i.i, 8388607
  %arrayidx.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i
  %3 = load ptr, ptr %arrayidx.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %__RV_trie_find_pmd.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_trie_get_trie_pmd.exit
  %shr1.i.i = lshr i64 %2, 3
  %and2.i.i = and i64 %shr1.i.i, 4194303
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp2.i = icmp eq i8 %4, 0
  %arrayidx1.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i
  %spec.select.i = select i1 %cmp2.i, ptr null, ptr %arrayidx1.i
  br label %__RV_trie_find_pmd.exit

__RV_trie_find_pmd.exit:                          ; preds = %__RV_trie_get_trie_pmd.exit, %if.end.i
  %retval.0.i = phi ptr [ null, %__RV_trie_get_trie_pmd.exit ], [ %spec.select.i, %if.end.i ]
  ret ptr %retval.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_tbl_print(ptr noundef %ptra, ptr noundef %ptr_name) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %entry
  %call.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %entry
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i.i = lshr i64 %2, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i.i
  %3 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i, label %if.then, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %2, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %4, 0
  br i1 %cmp2.i.i, label %if.then, label %if.else

if.then:                                          ; preds = %if.end.i.i, %__RV_trie_get_trie_pmd.exit.i
  %call1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.11, ptr noundef %ptr_name, ptr noundef %ptra)
  br label %if.end10

if.else:                                          ; preds = %if.end.i.i
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i
  %5 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 1
  %6 = load ptr, ptr %bound, align 8, !tbaa !18
  %call2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12, ptr noundef %ptr_name, ptr noundef %ptra, ptr noundef %5, ptr noundef %6)
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 2
  %7 = load ptr, ptr %snda, align 8, !tbaa !16
  %tobool3.not = icmp eq ptr %7, null
  br i1 %tobool3.not, label %if.then4, label %if.else6

if.then4:                                         ; preds = %if.else
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  br label %if.end10

if.else6:                                         ; preds = %if.else
  %8 = load i32, ptr %7, align 8, !tbaa !13
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %7, i64 0, i32 1
  %9 = load i64, ptr %count, align 8, !tbaa !11
  %call9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %8, i64 noundef %9)
  br label %if.end10

if.end10:                                         ; preds = %if.then4, %if.else6, %if.then
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %snda, ptr noundef %base, ptr noundef %bound) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i = lshr i64 %2, 25
  %and.i.i = and i64 %shr.i.i, 8388607
  %arrayidx.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i
  %3 = load ptr, ptr %arrayidx.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %if.then.i, label %lor.lhs.false.i

if.then.i:                                        ; preds = %__RV_trie_get_trie_pmd.exit
  %call.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 134217728, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i = icmp eq ptr %call.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i, label %if.else.i.i, label %__RV_trie_create_secondary.exit.i

if.else.i.i:                                      ; preds = %if.then.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.10, ptr noundef nonnull @.str.9, i32 noundef 887, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #40
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %if.then.i
  store ptr %call.i.i, ptr %arrayidx.i, align 8, !tbaa !9
  br label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %__RV_trie_create_secondary.exit.i, %__RV_trie_get_trie_pmd.exit
  %secondary_table.0.i = phi ptr [ %call.i.i, %__RV_trie_create_secondary.exit.i ], [ %3, %__RV_trie_get_trie_pmd.exit ]
  %shr1.i.i = lshr i64 %2, 3
  %and2.i.i = and i64 %shr1.i.i, 4194303
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 3
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  %add.ptr.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i
  %snda1.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 2
  %4 = load ptr, ptr %snda1.i, align 8, !tbaa !16
  %cmp2.i = icmp eq ptr %4, %snda
  br i1 %cmp2.i, label %__RV_pmd_c_snda.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %lor.lhs.false.i
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i8 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i8:                                   ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr.i, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i8, %if.end.i.i.i, %if.end.i.i
  store ptr %snda, ptr %snda1.i, align 8, !tbaa !16
  %cmp.i9.i = icmp eq ptr %snda, null
  br i1 %cmp.i9.i, label %__RV_pmd_c_snda.exit, label %if.end.i10.i

if.end.i10.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i
  %count.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %snda, i64 0, i32 1
  %11 = load i64, ptr %count.i.i, align 8, !tbaa !11
  %inc.i11.i = add i64 %11, 1
  store i64 %inc.i11.i, ptr %count.i.i, align 8, !tbaa !11
  br label %__RV_pmd_c_snda.exit

__RV_pmd_c_snda.exit:                             ; preds = %lor.lhs.false.i, %__RV_pmd_dc_snda.exit.i, %if.end.i10.i
  store ptr %base, ptr %add.ptr.i, align 8, !tbaa !17
  %bound3 = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 1
  store ptr %bound, ptr %bound3, align 8, !tbaa !18
  ret ptr %add.ptr.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_sa_ret(ptr noundef %ptra, ptr noundef %snda, ptr noundef %base, ptr noundef %bound, ptr noundef readnone returned %ret) local_unnamed_addr #9 {
entry:
  %call = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %snda, ptr noundef %base, ptr noundef %bound)
  ret ptr %ret
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_ns(ptr noundef %ptra, i32 noundef %stat, ptr noundef %base, ptr noundef %bound) local_unnamed_addr #9 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 %stat, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 0, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  %call1 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %call.i, ptr noundef %base, ptr noundef %bound)
  ret ptr %call1
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_pmd(ptr noundef %ptra, ptr noundef readonly %pmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %pmd, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %call = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef null, ptr noundef null, ptr noundef null)
  br label %return

if.else:                                          ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !16
  %1 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %2 = load ptr, ptr %bound, align 8, !tbaa !18
  %call1 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %0, ptr noundef %1, ptr noundef %2)
  br label %return

return:                                           ; preds = %if.else, %if.then
  %retval.0 = phi ptr [ %call, %if.then ], [ %call1, %if.else ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_pmd_ret(ptr noundef %ptra, ptr noundef readonly %pmd, ptr noundef readnone returned %ret) local_unnamed_addr #9 {
entry:
  %cmp.i = icmp eq ptr %pmd, null
  br i1 %cmp.i, label %if.then.i, label %if.else.i

if.then.i:                                        ; preds = %entry
  %call.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef null, ptr noundef null, ptr noundef null)
  br label %__RV_pmd_tbl_update_pmd.exit

if.else.i:                                        ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %1 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %2 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %0, ptr noundef %1, ptr noundef %2)
  br label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %if.then.i, %if.else.i
  ret ptr %ret
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_fpmd(ptr noundef %ptra, ptr noundef readonly %fpmd) local_unnamed_addr #9 {
entry:
  %cmp = icmp eq ptr %fpmd, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %call = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef null, ptr noundef null, ptr noundef null)
  br label %return

if.else:                                          ; preds = %entry
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 2
  %0 = load ptr, ptr %snda, align 8, !tbaa !19
  %1 = load ptr, ptr %fpmd, align 8, !tbaa !21
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %fpmd, i64 0, i32 1
  %2 = load ptr, ptr %bound, align 8, !tbaa !22
  %call1 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %0, ptr noundef %1, ptr noundef %2)
  br label %return

return:                                           ; preds = %if.else, %if.then
  %retval.0 = phi ptr [ %call, %if.then ], [ %call1, %if.else ]
  ret ptr %retval.0
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_ptr(ptr noundef %ptra, ptr noundef %ptra1) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %entry
  %call.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %entry
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %2 = ptrtoint ptr %ptra1 to i64
  %shr.i.i.i = lshr i64 %2, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i.i
  %3 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i, label %if.then.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %2, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %4, 0
  br i1 %cmp2.i.i, label %if.then.i, label %if.else.i

if.then.i:                                        ; preds = %if.end.i.i, %__RV_trie_get_trie_pmd.exit.i
  %call.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef null, ptr noundef null, ptr noundef null)
  br label %__RV_pmd_tbl_update_pmd.exit

if.else.i:                                        ; preds = %if.end.i.i
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 2
  %5 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %6 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 1
  %7 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %5, ptr noundef %6, ptr noundef %7)
  br label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %if.then.i, %if.else.i
  %retval.0.i = phi ptr [ %call.i, %if.then.i ], [ %call1.i, %if.else.i ]
  ret ptr %retval.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_ptr_ret(ptr noundef %ptra, ptr noundef %ptra1, ptr noundef readnone returned %ret) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i.i, label %if.then.i.i.i.i, label %__RV_trie_get_trie_pmd.exit.i.i

if.then.i.i.i.i:                                  ; preds = %entry
  %call.i.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i.i = icmp eq ptr %call.i.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i.i, label %if.else.i.i.i.i.i, label %__RV_trie_create.exit.i.i.i.i

if.else.i.i.i.i.i:                                ; preds = %if.then.i.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i.i:                    ; preds = %if.then.i.i.i.i
  store ptr %call.i.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i.i

__RV_trie_get_trie_pmd.exit.i.i:                  ; preds = %__RV_trie_create.exit.i.i.i.i, %entry
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i.i.i, %__RV_trie_create.exit.i.i.i.i ]
  %2 = ptrtoint ptr %ptra1 to i64
  %shr.i.i.i.i = lshr i64 %2, 25
  %and.i.i.i.i = and i64 %shr.i.i.i.i, 8388607
  %arrayidx.i.i.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i.i.i
  %3 = load ptr, ptr %arrayidx.i.i.i, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i.i, label %if.then.i.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i.i
  %shr1.i.i.i.i = lshr i64 %2, 3
  %and2.i.i.i.i = and i64 %shr1.i.i.i.i, 4194303
  %pmdflag.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i.i.i, align 8, !tbaa !14
  %cmp2.i.i.i = icmp eq i8 %4, 0
  br i1 %cmp2.i.i.i, label %if.then.i.i, label %if.else.i.i

if.then.i.i:                                      ; preds = %if.end.i.i.i, %__RV_trie_get_trie_pmd.exit.i.i
  %call.i.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef null, ptr noundef null, ptr noundef null)
  br label %__RV_pmd_tbl_update_ptr.exit

if.else.i.i:                                      ; preds = %if.end.i.i.i
  %arrayidx1.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i.i
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i.i, i32 2
  %5 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %6 = load ptr, ptr %arrayidx1.i.i.i, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i.i, i32 1
  %7 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call1.i.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %ptra, ptr noundef %5, ptr noundef %6, ptr noundef %7)
  br label %__RV_pmd_tbl_update_ptr.exit

__RV_pmd_tbl_update_ptr.exit:                     ; preds = %if.then.i.i, %if.else.i.i
  ret ptr %ret
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_null(ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i = lshr i64 %2, 25
  %and.i.i = and i64 %shr.i.i, 8388607
  %arrayidx.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i
  %3 = load ptr, ptr %arrayidx.i, align 8, !tbaa !9
  %cmp.i = icmp eq ptr %3, null
  br i1 %cmp.i, label %if.then.i, label %if.end.i.i

if.then.i:                                        ; preds = %__RV_trie_get_trie_pmd.exit
  %call.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 134217728, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i = icmp eq ptr %call.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i, label %if.else.i.i, label %__RV_trie_create_secondary.exit.i

if.else.i.i:                                      ; preds = %if.then.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.10, ptr noundef nonnull @.str.9, i32 noundef 887, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create_secondary) #40
  unreachable

__RV_trie_create_secondary.exit.i:                ; preds = %if.then.i
  store ptr %call.i.i, ptr %arrayidx.i, align 8, !tbaa !9
  br label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_create_secondary.exit.i, %__RV_trie_get_trie_pmd.exit
  %secondary_table.0.i = phi ptr [ %call.i.i, %__RV_trie_create_secondary.exit.i ], [ %3, %__RV_trie_get_trie_pmd.exit ]
  %shr1.i.i = lshr i64 %2, 3
  %and2.i.i = and i64 %shr1.i.i, 4194303
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 3
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  %add.ptr.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i.thread, label %if.end.i.i.i

__RV_pmd_dc_snda.exit.i.thread:                   ; preds = %if.end.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr.i, i8 0, i64 24, i1 false)
  br label %__RV_pmd_set_null.exit

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i5 [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i5:                                   ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %add.ptr.i, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %secondary_table.0.i, i64 %and2.i.i, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i5, %if.end.i.i.i
  %.pr = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr.i, i8 0, i64 24, i1 false)
  %cmp1.i = icmp eq i8 %.pr, 0
  br i1 %cmp1.i, label %if.then3.i, label %__RV_pmd_set_null.exit

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i.thread, %__RV_pmd_dc_snda.exit.i, %if.then3.i
  ret ptr %add.ptr.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_tbl_remove(ptr noundef %ptra) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %2 = ptrtoint ptr %ptra to i64
  %shr.i.i.i = lshr i64 %2, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i.i
  %3 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i2 = icmp eq ptr %3, null
  br i1 %cmp.i.i2, label %__RV_trie_remove_pmd.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit
  %shr1.i.i.i = lshr i64 %2, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %4, 0
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i
  br i1 %cmp2.i.i, label %__RV_trie_remove_pmd.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_dc_snda.exit.i.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_dc_snda.exit.i.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(25) %arrayidx1.i.i, i8 0, i64 25, i1 false)
  br label %__RV_trie_remove_pmd.exit

__RV_trie_remove_pmd.exit:                        ; preds = %__RV_trie_get_trie_pmd.exit, %if.end.i.i, %__RV_pmd_dc_snda.exit.i.i
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_pmd_tbl_remove_pa(ptr noundef %array, i64 noundef %size) local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_trie_get_trie_pmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i = icmp eq ptr %call.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i, label %if.else.i.i.i, label %__RV_trie_create.exit.i.i

if.else.i.i.i:                                    ; preds = %if.then.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i:                        ; preds = %if.then.i.i
  store ptr %call.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit

__RV_trie_get_trie_pmd.exit:                      ; preds = %entry, %__RV_trie_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %call.i.i.i, %__RV_trie_create.exit.i.i ]
  %cmp5.not = icmp eq i64 %size, 0
  br i1 %cmp5.not, label %for.end, label %for.body

for.body:                                         ; preds = %__RV_trie_get_trie_pmd.exit, %__RV_trie_remove_pmd.exit
  %i.06 = phi i64 [ %inc, %__RV_trie_remove_pmd.exit ], [ 0, %__RV_trie_get_trie_pmd.exit ]
  %add.ptr = getelementptr inbounds ptr, ptr %array, i64 %i.06
  %2 = ptrtoint ptr %add.ptr to i64
  %shr.i.i.i = lshr i64 %2, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %1, i64 %and.i.i.i
  %3 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i4 = icmp eq ptr %3, null
  br i1 %cmp.i.i4, label %__RV_trie_remove_pmd.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %for.body
  %shr1.i.i.i = lshr i64 %2, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 3
  %4 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %4, 0
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i
  br i1 %cmp2.i.i, label %__RV_trie_remove_pmd.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_dc_snda.exit.i.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_dc_snda.exit.i.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %3, i64 %and2.i.i.i, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(25) %arrayidx1.i.i, i8 0, i64 25, i1 false)
  br label %__RV_trie_remove_pmd.exit

__RV_trie_remove_pmd.exit:                        ; preds = %for.body, %if.end.i.i, %__RV_pmd_dc_snda.exit.i.i
  %inc = add nuw i64 %i.06, 1
  %exitcond.not = icmp eq i64 %inc, %size
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !46

for.end:                                          ; preds = %__RV_trie_remove_pmd.exit, %__RV_trie_get_trie_pmd.exit
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_pmd_var_remove_pa(ptr noundef %array, i64 noundef %size) local_unnamed_addr #0 {
entry:
  %cmp3.not = icmp eq i64 %size, 0
  %cmp.i = icmp eq ptr %array, null
  %or.cond = or i1 %cmp3.not, %cmp.i
  br i1 %or.cond, label %for.end, label %for.body

for.body:                                         ; preds = %entry, %__RV_pmd_set_null.exit
  %i.04 = phi i64 [ %inc, %__RV_pmd_set_null.exit ], [ 0, %entry ]
  %add.ptr = getelementptr inbounds %struct.__RV_pmd, ptr %array, i64 %i.04
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %array, i64 %i.04, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %for.body
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %add.ptr, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %array, i64 %i.04, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %for.body
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %array, i64 %i.04, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %__RV_pmd_set_null.exit

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %if.then3.i
  %inc = add nuw i64 %i.04, 1
  %exitcond.not = icmp eq i64 %inc, %size
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !47

for.end:                                          ; preds = %__RV_pmd_set_null.exit, %entry
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_argv(i32 noundef %argc, ptr noundef %argv_addr, ptr noundef %argv) local_unnamed_addr #0 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 5, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 0, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  %cmp28 = icmp sgt i32 %argc, 0
  br i1 %cmp28, label %for.body.preheader, label %for.end

for.body.preheader:                               ; preds = %__RV_stat_node_create.exit
  %wide.trip.count = zext i32 %argc to i64
  br label %for.body

for.body:                                         ; preds = %for.body.preheader, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %__RV_sstrlen.exit ]
  %add.ptr = getelementptr inbounds ptr, ptr %argv, i64 %indvars.iv
  %0 = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %tobool.not5.i = icmp eq ptr %0, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %for.body
  %1 = load i8, ptr %0, align 1, !tbaa !45
  %cmp.not.i25 = icmp eq i8 %1, 0
  br i1 %cmp.not.i25, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i27 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %0, %land.rhs.i.preheader ]
  %length.07.i26 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i26, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i27, i64 1
  %2 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %2, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %for.body
  %length.0.lcssa.i = phi i32 [ 0, %for.body ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %idx.ext6 = zext i32 %length.0.lcssa.i to i64
  %add.ptr7 = getelementptr inbounds i8, ptr %0, i64 %idx.ext6
  %add.ptr8 = getelementptr inbounds i8, ptr %add.ptr7, i64 1
  %call9 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr, ptr noundef %call.i, ptr noundef %0, ptr noundef nonnull %add.ptr8)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !48

for.end:                                          ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %idx.ext10 = sext i32 %argc to i64
  %add.ptr11 = getelementptr inbounds ptr, ptr %argv, i64 %idx.ext10
  %call12 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %argv_addr, ptr noundef %call.i, ptr noundef %argv, ptr noundef %add.ptr11)
  ret ptr %call12
}

; Function Attrs: nounwind uwtable
define dso_local ptr @__RV_pmd_var_update_argv(i32 noundef %argc, ptr noundef returned %argv_pmd, ptr noundef %argv) local_unnamed_addr #0 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 5, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 0, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  %cmp28 = icmp sgt i32 %argc, 0
  br i1 %cmp28, label %for.body.preheader, label %for.end

for.body.preheader:                               ; preds = %__RV_stat_node_create.exit
  %wide.trip.count = zext i32 %argc to i64
  br label %for.body

for.body:                                         ; preds = %for.body.preheader, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %__RV_sstrlen.exit ]
  %add.ptr = getelementptr inbounds ptr, ptr %argv, i64 %indvars.iv
  %0 = load ptr, ptr %add.ptr, align 8, !tbaa !9
  %tobool.not5.i = icmp eq ptr %0, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %for.body
  %1 = load i8, ptr %0, align 1, !tbaa !45
  %cmp.not.i25 = icmp eq i8 %1, 0
  br i1 %cmp.not.i25, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i27 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %0, %land.rhs.i.preheader ]
  %length.07.i26 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i26, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i27, i64 1
  %2 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %2, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %for.body
  %length.0.lcssa.i = phi i32 [ 0, %for.body ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %idx.ext6 = zext i32 %length.0.lcssa.i to i64
  %add.ptr7 = getelementptr inbounds i8, ptr %0, i64 %idx.ext6
  %add.ptr8 = getelementptr inbounds i8, ptr %add.ptr7, i64 1
  %call9 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr, ptr noundef %call.i, ptr noundef %0, ptr noundef nonnull %add.ptr8)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !49

for.end:                                          ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %idx.ext10 = sext i32 %argc to i64
  %add.ptr11 = getelementptr inbounds ptr, ptr %argv, i64 %idx.ext10
  %call12 = tail call ptr @__RV_pmd_set(ptr noundef %argv_pmd, ptr noundef %call.i, i32 noundef 0, ptr noundef %argv, ptr noundef %add.ptr11)
  ret ptr %argv_pmd
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_tbl_remove_argv(i32 noundef %argc, ptr noundef %argv_addr, ptr noundef %argv) local_unnamed_addr #9 {
entry:
  %conv = sext i32 %argc to i64
  tail call void @__RV_pmd_tbl_remove_pa(ptr noundef %argv, i64 noundef %conv)
  tail call void @__RV_pmd_tbl_remove(ptr noundef %argv_addr)
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_pmd_var_remove_argv(i32 noundef %argc, ptr noundef %argv_pmd, ptr noundef %argv) local_unnamed_addr #9 {
entry:
  %conv = sext i32 %argc to i64
  tail call void @__RV_pmd_tbl_remove_pa(ptr noundef %argv, i64 noundef %conv)
  %cmp.i = icmp eq ptr %argv_pmd, null
  br i1 %cmp.i, label %__RV_pmd_set_null.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %entry
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %argv_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %argv_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %argv_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %argv_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %argv_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %__RV_pmd_set_null.exit

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %entry, %__RV_pmd_dc_snda.exit.i, %if.then3.i
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @__RV_pmd_tbl_update_envp(ptr noundef %envp_addr, ptr noundef %envp) local_unnamed_addr #0 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 5, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 0, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  %0 = load ptr, ptr %envp, align 8, !tbaa !9
  %cmp.not32 = icmp eq ptr %0, null
  br i1 %cmp.not32, label %while.end, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %1 = phi ptr [ %4, %__RV_sstrlen.exit ], [ %0, %__RV_stat_node_create.exit ]
  %arrayidx34 = phi ptr [ %arrayidx, %__RV_sstrlen.exit ], [ %envp, %__RV_stat_node_create.exit ]
  %2 = load i8, ptr %1, align 1, !tbaa !45
  %cmp.not.i29 = icmp eq i8 %2, 0
  br i1 %cmp.not.i29, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i31 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %1, %land.rhs.i.preheader ]
  %length.07.i30 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i30, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i31, i64 1
  %3 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %3, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader
  %length.07.i.lcssa = phi i32 [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %idx.ext8 = zext i32 %length.07.i.lcssa to i64
  %add.ptr9 = getelementptr inbounds i8, ptr %1, i64 %idx.ext8
  %add.ptr10 = getelementptr inbounds i8, ptr %add.ptr9, i64 1
  %call11 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %arrayidx34, ptr noundef %call.i, ptr noundef nonnull %1, ptr noundef nonnull %add.ptr10)
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %arrayidx = getelementptr inbounds ptr, ptr %envp, i64 %indvars.iv.next
  %4 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp.not = icmp eq ptr %4, null
  br i1 %cmp.not, label %while.end, label %land.rhs.i.preheader, !llvm.loop !50

while.end:                                        ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %arrayidx.lcssa = phi ptr [ %envp, %__RV_stat_node_create.exit ], [ %arrayidx, %__RV_sstrlen.exit ]
  %add.ptr14 = getelementptr inbounds ptr, ptr %arrayidx.lcssa, i64 1
  %call15 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %envp_addr, ptr noundef %call.i, ptr noundef nonnull %envp, ptr noundef nonnull %add.ptr14)
  ret ptr %call15
}

; Function Attrs: nounwind uwtable
define dso_local ptr @__RV_pmd_var_update_envp(ptr noundef returned %envp_pmd, ptr noundef %envp) local_unnamed_addr #0 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 5, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 0, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  %0 = load ptr, ptr %envp, align 8, !tbaa !9
  %cmp.not32 = icmp eq ptr %0, null
  br i1 %cmp.not32, label %while.end, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %__RV_stat_node_create.exit, %__RV_sstrlen.exit
  %indvars.iv = phi i64 [ %indvars.iv.next, %__RV_sstrlen.exit ], [ 0, %__RV_stat_node_create.exit ]
  %1 = phi ptr [ %4, %__RV_sstrlen.exit ], [ %0, %__RV_stat_node_create.exit ]
  %arrayidx34 = phi ptr [ %arrayidx, %__RV_sstrlen.exit ], [ %envp, %__RV_stat_node_create.exit ]
  %2 = load i8, ptr %1, align 1, !tbaa !45
  %cmp.not.i29 = icmp eq i8 %2, 0
  br i1 %cmp.not.i29, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i31 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %1, %land.rhs.i.preheader ]
  %length.07.i30 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i30, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i31, i64 1
  %3 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %3, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader
  %length.07.i.lcssa = phi i32 [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %idx.ext8 = zext i32 %length.07.i.lcssa to i64
  %add.ptr9 = getelementptr inbounds i8, ptr %1, i64 %idx.ext8
  %add.ptr10 = getelementptr inbounds i8, ptr %add.ptr9, i64 1
  %call11 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %arrayidx34, ptr noundef %call.i, ptr noundef nonnull %1, ptr noundef nonnull %add.ptr10)
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %arrayidx = getelementptr inbounds ptr, ptr %envp, i64 %indvars.iv.next
  %4 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp.not = icmp eq ptr %4, null
  br i1 %cmp.not, label %while.end, label %land.rhs.i.preheader, !llvm.loop !51

while.end:                                        ; preds = %__RV_sstrlen.exit, %__RV_stat_node_create.exit
  %arrayidx.lcssa = phi ptr [ %envp, %__RV_stat_node_create.exit ], [ %arrayidx, %__RV_sstrlen.exit ]
  %add.ptr14 = getelementptr inbounds ptr, ptr %arrayidx.lcssa, i64 1
  %call15 = tail call ptr @__RV_pmd_set(ptr noundef %envp_pmd, ptr noundef %call.i, i32 noundef 0, ptr noundef nonnull %envp, ptr noundef nonnull %add.ptr14)
  ret ptr %envp_pmd
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_pmd_tbl_remove_envp(ptr noundef %envp_addr, ptr noundef %envp) local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr %envp, align 8, !tbaa !9
  %cmp.not4 = icmp eq ptr %0, null
  br i1 %cmp.not4, label %while.end, label %while.body

while.body:                                       ; preds = %entry, %while.body
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.body ], [ 0, %entry ]
  %arrayidx6 = phi ptr [ %arrayidx, %while.body ], [ %envp, %entry ]
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull %arrayidx6)
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %arrayidx = getelementptr inbounds ptr, ptr %envp, i64 %indvars.iv.next
  %1 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp.not = icmp eq ptr %1, null
  br i1 %cmp.not, label %while.end, label %while.body, !llvm.loop !52

while.end:                                        ; preds = %while.body, %entry
  tail call void @__RV_pmd_tbl_remove(ptr noundef %envp_addr)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_pmd_var_remove_envp(ptr noundef %envp_pmd, ptr noundef %envp) local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr %envp, align 8, !tbaa !9
  %cmp.not4 = icmp eq ptr %0, null
  br i1 %cmp.not4, label %while.end, label %while.body

while.body:                                       ; preds = %entry, %while.body
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.body ], [ 0, %entry ]
  %arrayidx6 = phi ptr [ %arrayidx, %while.body ], [ %envp, %entry ]
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull %arrayidx6)
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %arrayidx = getelementptr inbounds ptr, ptr %envp, i64 %indvars.iv.next
  %1 = load ptr, ptr %arrayidx, align 8, !tbaa !9
  %cmp.not = icmp eq ptr %1, null
  br i1 %cmp.not, label %while.end, label %while.body, !llvm.loop !53

while.end:                                        ; preds = %while.body, %entry
  %cmp.i = icmp eq ptr %envp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_set_null.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %while.end
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %envp_pmd, i64 0, i32 2
  %2 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i64 0, i32 1
  %3 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %3, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %3, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %4 = load i32, ptr %2, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %4, 4
  tail call void @free(ptr noundef nonnull %2) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %envp_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %envp_pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.6, ptr noundef %6, ptr noundef %7) #37
  %8 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %8, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %envp_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %envp_pmd, i8 0, i64 24, i1 false)
  %9 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %9, 0
  br i1 %cmp1.i, label %if.then3.i, label %__RV_pmd_set_null.exit

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %while.end, %__RV_pmd_dc_snda.exit.i, %if.then3.i
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_fmd_tbl_create(ptr noundef %func, i8 noundef zeroext %capacity) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i = icmp eq ptr %call.i.i.i, null
  br i1 %cmp.i.i.i, label %__RV_hashtbl_create.exit.i.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.then.i.i
  %calloc.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i, ptr %call.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i = icmp eq ptr %calloc.i.i, null
  br i1 %cmp3.i.i.i, label %if.then4.i.i.i, label %for.cond.preheader.i.i.i

for.cond.preheader.i.i.i:                         ; preds = %if.end.i.i.i
  %capacity8.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i, align 8, !tbaa !38
  %size.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i, i8 0, i64 16, i1 false)
  br label %__RV_hashtbl_create.exit.i.i

if.then4.i.i.i:                                   ; preds = %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i) #38
  br label %__RV_hashtbl_create.exit.i.i

__RV_hashtbl_create.exit.i.i:                     ; preds = %if.then4.i.i.i, %for.cond.preheader.i.i.i, %if.then.i.i
  %retval.0.i.i.i = phi ptr [ null, %if.then4.i.i.i ], [ %call.i.i.i, %for.cond.preheader.i.i.i ], [ null, %if.then.i.i ]
  store ptr %retval.0.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_hashtbl_get_hashtbl_fmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit:                ; preds = %entry, %__RV_hashtbl_create.exit.i.i
  %1 = phi ptr [ %0, %entry ], [ %retval.0.i.i.i, %__RV_hashtbl_create.exit.i.i ]
  %call1 = tail call ptr @__RV_hashtbl_insert_fmd_func(ptr noundef %1, ptr noundef %func, i8 noundef zeroext %capacity)
  %cmp.i = icmp eq ptr %call1, null
  br i1 %cmp.i, label %__RV_fmd_set_null.exit, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit
  %2 = load ptr, ptr %call1, align 8, !tbaa !23
  %cmp1.i = icmp eq ptr %2, null
  br i1 %cmp1.i, label %__RV_fmd_set_null.exit, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %lor.lhs.false.i
  %capacity.i = getelementptr inbounds %struct.__RV_fmd, ptr %call1, i64 0, i32 1
  %3 = load i8, ptr %capacity.i, align 8, !tbaa !25
  %cmp312.not.i = icmp eq i8 %3, 0
  br i1 %cmp312.not.i, label %__RV_fmd_set_null.exit, label %for.body.i

for.body.i:                                       ; preds = %for.cond.preheader.i, %__RV_fmd_pmd_set_null.exit.i
  %4 = phi i8 [ %13, %__RV_fmd_pmd_set_null.exit.i ], [ %3, %for.cond.preheader.i ]
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %__RV_fmd_pmd_set_null.exit.i ], [ 0, %for.cond.preheader.i ]
  %5 = load ptr, ptr %call1, align 8, !tbaa !23
  %add.ptr.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i64 %indvars.iv.i
  %cmp.i.i3 = icmp eq ptr %5, null
  br i1 %cmp.i.i3, label %__RV_fmd_pmd_set_null.exit.i, label %if.end.i.i.i4

if.end.i.i.i4:                                    ; preds = %for.body.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i64 %indvars.iv.i, i32 2
  %6 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !19
  %cmp.i.i.i.i = icmp eq ptr %6, null
  br i1 %cmp.i.i.i.i, label %__RV_fmd_pmd_dc_snda.exit.i.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i4
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %6, i64 0, i32 1
  %7 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %7, label %if.else.i.i.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %7, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %8 = load i32, ptr %6, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %8, 4
  tail call void @free(ptr noundef nonnull %6) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then2.i.i.i, label %__RV_fmd_pmd_dc_snda.exit.i.i

if.then2.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %9 = load ptr, ptr @stderr, align 8, !tbaa !9
  %10 = load ptr, ptr %add.ptr.i, align 8, !tbaa !21
  %bound.i.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %5, i64 %indvars.iv.i, i32 1
  %11 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !22
  %call3.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef nonnull @.str.7, ptr noundef %10, ptr noundef %11) #37
  %12 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %12, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_fmd_pmd_dc_snda.exit.i.i:                    ; preds = %if.then2.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i4
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr.i, i8 0, i64 24, i1 false)
  %.pre.i = load i8, ptr %capacity.i, align 8, !tbaa !25
  br label %__RV_fmd_pmd_set_null.exit.i

__RV_fmd_pmd_set_null.exit.i:                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i.i, %for.body.i
  %13 = phi i8 [ %4, %for.body.i ], [ %.pre.i, %__RV_fmd_pmd_dc_snda.exit.i.i ]
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %14 = zext i8 %13 to i64
  %cmp3.i = icmp ult i64 %indvars.iv.next.i, %14
  br i1 %cmp3.i, label %for.body.i, label %__RV_fmd_set_null.exit, !llvm.loop !32

__RV_fmd_set_null.exit:                           ; preds = %__RV_fmd_pmd_set_null.exit.i, %__RV_hashtbl_get_hashtbl_fmd.exit, %lor.lhs.false.i, %for.cond.preheader.i
  ret ptr %call1
}

; Function Attrs: inlinehint nounwind memory(readwrite, argmem: read) uwtable
define dso_local ptr @__RV_fmd_tbl_lookup(ptr noundef %func) local_unnamed_addr #23 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %if.then.i.i, label %entry.if.end.i_crit_edge

entry.if.end.i_crit_edge:                         ; preds = %entry
  %capacity.i.phi.trans.insert = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre = load i64, ptr %capacity.i.phi.trans.insert, align 8, !tbaa !38
  %.pre9 = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre, -1
  br label %if.end.i

if.then.i.i:                                      ; preds = %entry
  %call.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i = icmp eq ptr %call.i.i.i, null
  br i1 %cmp.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.then.i.i
  %calloc.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i, ptr %call.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i = icmp eq ptr %calloc.i.i, null
  br i1 %cmp3.i.i.i, label %if.then4.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit

if.then4.i.i.i:                                   ; preds = %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4

__RV_hashtbl_get_hashtbl_fmd.exit.thread4:        ; preds = %if.then4.i.i.i, %if.then.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_hashtbl_find_fmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit:                ; preds = %if.end.i.i.i
  %capacity8.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i, align 8, !tbaa !38
  %size.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i

if.end.i:                                         ; preds = %entry.if.end.i_crit_edge, %__RV_hashtbl_get_hashtbl_fmd.exit
  %2 = phi ptr [ %calloc.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit ], [ %.pre9, %entry.if.end.i_crit_edge ]
  %sub.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit ], [ %1, %entry.if.end.i_crit_edge ]
  %3 = ptrtoint ptr %func to i64
  %shr.i.i = lshr i64 %3, 20
  %shr1.i.i = lshr i64 %3, 12
  %4 = xor i64 %shr1.i.i, %shr.i.i
  %xor2.i.i = xor i64 %4, %3
  %shr3.i.i = lshr i64 %xor2.i.i, 7
  %shr5.i.i = lshr i64 %xor2.i.i, 4
  %5 = xor i64 %shr5.i.i, %shr3.i.i
  %xor6.i.i = xor i64 %5, %xor2.i.i
  %and.i.i = and i64 %sub.i.i, %xor6.i.i
  %add.ptr.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i
  %cur.015.i.i = load ptr, ptr %add.ptr.i, align 8, !tbaa !9
  %cmp16.i.i = icmp eq ptr %cur.015.i.i, null
  br i1 %cmp16.i.i, label %__RV_hashtbl_find_fmd.exit, label %if.end.i.preheader.i

if.end.i.preheader.i:                             ; preds = %if.end.i
  %func1.i13.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i13.i, align 8, !tbaa !26
  %cmp2.not.i14.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i14.i, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i

while.cond.i.i:                                   ; preds = %if.end.i.preheader.i, %if.end.i.i
  %cur.017.i15.i = phi ptr [ %cur.0.i.i, %if.end.i.i ], [ %cur.015.i.i, %if.end.i.preheader.i ]
  %next.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i, i64 0, i32 3
  %cur.0.i.i = load ptr, ptr %next.i.i, align 8, !tbaa !9
  %cmp.i.i2 = icmp eq ptr %cur.0.i.i, null
  br i1 %cmp.i.i2, label %__RV_hashtbl_find_fmd.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %while.cond.i.i
  %func1.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i, align 8, !tbaa !26
  %cmp2.not.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i, label %while.cond.i.i, label %__RV_list_find_fmd_ref.exit.i

__RV_list_find_fmd_ref.exit.i:                    ; preds = %if.end.i.i, %if.end.i.preheader.i
  %8 = phi ptr [ %cur.015.i.i, %if.end.i.preheader.i ], [ %cur.0.i.i, %if.end.i.i ]
  %.lcssa.i = phi ptr [ %6, %if.end.i.preheader.i ], [ %7, %if.end.i.i ]
  %cmp5.i.not.i = icmp eq ptr %.lcssa.i, %func
  %spec.select.i = select i1 %cmp5.i.not.i, ptr %8, ptr null
  br label %__RV_hashtbl_find_fmd.exit

__RV_hashtbl_find_fmd.exit:                       ; preds = %while.cond.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4, %if.end.i, %__RV_list_find_fmd_ref.exit.i
  %retval.0.i = phi ptr [ null, %if.end.i ], [ %spec.select.i, %__RV_list_find_fmd_ref.exit.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4 ], [ null, %while.cond.i.i ]
  ret ptr %retval.0.i
}

; Function Attrs: inlinehint nounwind memory(readwrite, argmem: read) uwtable
define dso_local ptr @__RV_fmd_tbl_lookup_fpmd(ptr noundef %func, i8 noundef zeroext %i) local_unnamed_addr #23 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %entry.if.end.i_crit_edge.i

entry.if.end.i_crit_edge.i:                       ; preds = %entry
  %capacity.i.phi.trans.insert.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i = load i64, ptr %capacity.i.phi.trans.insert.i, align 8, !tbaa !38
  %.pre9.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i, -1
  br label %if.end.i.i

if.then.i.i.i:                                    ; preds = %entry
  %call.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i = icmp eq ptr %call.i.i.i.i, null
  br i1 %cmp.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.then.i.i.i
  %calloc.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i, ptr %call.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i = icmp eq ptr %calloc.i.i.i, null
  br i1 %cmp3.i.i.i.i, label %if.then4.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

if.then4.i.i.i.i:                                 ; preds = %if.end.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i:      ; preds = %if.then4.i.i.i.i, %if.then.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %if.end.i.i.i.i
  %capacity8.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %entry.if.end.i_crit_edge.i
  %2 = phi ptr [ %calloc.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %.pre9.i, %entry.if.end.i_crit_edge.i ]
  %sub.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %entry.if.end.i_crit_edge.i ]
  %3 = ptrtoint ptr %func to i64
  %shr.i.i.i = lshr i64 %3, 20
  %shr1.i.i.i = lshr i64 %3, 12
  %4 = xor i64 %shr.i.i.i, %shr1.i.i.i
  %xor2.i.i.i = xor i64 %4, %3
  %shr3.i.i.i = lshr i64 %xor2.i.i.i, 7
  %shr5.i.i.i = lshr i64 %xor2.i.i.i, 4
  %5 = xor i64 %shr3.i.i.i, %shr5.i.i.i
  %xor6.i.i.i = xor i64 %5, %xor2.i.i.i
  %and.i.i.i = and i64 %sub.i.i.i, %xor6.i.i.i
  %add.ptr.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i
  %cur.015.i.i.i = load ptr, ptr %add.ptr.i.i, align 8, !tbaa !9
  %cmp16.i.i.i = icmp eq ptr %cur.015.i.i.i, null
  br i1 %cmp16.i.i.i, label %__RV_fmd_get_fmd_pmd.exit, label %if.end.i.preheader.i.i

if.end.i.preheader.i.i:                           ; preds = %if.end.i.i
  %func1.i13.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i13.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i14.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

while.cond.i.i.i:                                 ; preds = %if.end.i.preheader.i.i, %if.end.i.i.i
  %cur.017.i15.i.i = phi ptr [ %cur.0.i.i.i, %if.end.i.i.i ], [ %cur.015.i.i.i, %if.end.i.preheader.i.i ]
  %next.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i, i64 0, i32 3
  %cur.0.i.i.i = load ptr, ptr %next.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i = icmp eq ptr %cur.0.i.i.i, null
  br i1 %cmp.i.i2.i, label %__RV_fmd_get_fmd_pmd.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %while.cond.i.i.i
  %func1.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %if.end.i.i.i, %if.end.i.preheader.i.i
  %8 = phi ptr [ %cur.015.i.i.i, %if.end.i.preheader.i.i ], [ %cur.0.i.i.i, %if.end.i.i.i ]
  %.lcssa.i.i = phi ptr [ %6, %if.end.i.preheader.i.i ], [ %7, %if.end.i.i.i ]
  %cmp5.i.not.i.i = icmp eq ptr %.lcssa.i.i, %func
  br i1 %cmp5.i.not.i.i, label %lor.lhs.false.i, label %__RV_fmd_get_fmd_pmd.exit

lor.lhs.false.i:                                  ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %9 = load ptr, ptr %8, align 8, !tbaa !23
  %cmp1.i = icmp eq ptr %9, null
  br i1 %cmp1.i, label %__RV_fmd_get_fmd_pmd.exit, label %lor.lhs.false2.i

lor.lhs.false2.i:                                 ; preds = %lor.lhs.false.i
  %capacity.i = getelementptr inbounds %struct.__RV_fmd, ptr %8, i64 0, i32 1
  %10 = load i8, ptr %capacity.i, align 8, !tbaa !25
  %cmp4.not.i = icmp ugt i8 %10, %i
  br i1 %cmp4.not.i, label %if.end.i, label %__RV_fmd_get_fmd_pmd.exit

if.end.i:                                         ; preds = %lor.lhs.false2.i
  %idx.ext.i = zext i8 %i to i64
  %add.ptr.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idx.ext.i
  br label %__RV_fmd_get_fmd_pmd.exit

__RV_fmd_get_fmd_pmd.exit:                        ; preds = %while.cond.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, %__RV_list_find_fmd_ref.exit.i.i, %if.end.i.i, %lor.lhs.false.i, %lor.lhs.false2.i, %if.end.i
  %retval.0.i = phi ptr [ %add.ptr.i, %if.end.i ], [ null, %lor.lhs.false2.i ], [ null, %lor.lhs.false.i ], [ null, %if.end.i.i ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i ], [ null, %while.cond.i.i.i ]
  ret ptr %retval.0.i
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_tbl_print(ptr noundef %func, i8 noundef zeroext %i, ptr noundef %func_name) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i.i, label %if.then.i.i.i.i, label %entry.if.end.i_crit_edge.i.i

entry.if.end.i_crit_edge.i.i:                     ; preds = %entry
  %capacity.i.phi.trans.insert.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i.i = load i64, ptr %capacity.i.phi.trans.insert.i.i, align 8, !tbaa !38
  %.pre9.i.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i.i, -1
  br label %if.end.i.i.i

if.then.i.i.i.i:                                  ; preds = %entry
  %call.i.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i.i = icmp eq ptr %call.i.i.i.i.i, null
  br i1 %cmp.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, label %if.end.i.i.i.i.i

if.end.i.i.i.i.i:                                 ; preds = %if.then.i.i.i.i
  %calloc.i.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i.i, ptr %call.i.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i.i = icmp eq ptr %calloc.i.i.i.i, null
  br i1 %cmp3.i.i.i.i.i, label %if.then4.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

if.then4.i.i.i.i.i:                               ; preds = %if.end.i.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i:    ; preds = %if.then4.i.i.i.i.i, %if.then.i.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.then

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %if.end.i.i.i.i.i
  %capacity8.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %entry.if.end.i_crit_edge.i.i
  %2 = phi ptr [ %calloc.i.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %.pre9.i.i, %entry.if.end.i_crit_edge.i.i ]
  %sub.i.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %1, %entry.if.end.i_crit_edge.i.i ]
  %3 = ptrtoint ptr %func to i64
  %shr.i.i.i.i = lshr i64 %3, 20
  %shr1.i.i.i.i = lshr i64 %3, 12
  %4 = xor i64 %shr1.i.i.i.i, %shr.i.i.i.i
  %xor2.i.i.i.i = xor i64 %4, %3
  %shr3.i.i.i.i = lshr i64 %xor2.i.i.i.i, 7
  %shr5.i.i.i.i = lshr i64 %xor2.i.i.i.i, 4
  %5 = xor i64 %shr5.i.i.i.i, %shr3.i.i.i.i
  %xor6.i.i.i.i = xor i64 %5, %xor2.i.i.i.i
  %and.i.i.i.i = and i64 %sub.i.i.i.i, %xor6.i.i.i.i
  %add.ptr.i.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i.i
  %cur.015.i.i.i.i = load ptr, ptr %add.ptr.i.i.i, align 8, !tbaa !9
  %cmp16.i.i.i.i = icmp eq ptr %cur.015.i.i.i.i, null
  br i1 %cmp16.i.i.i.i, label %if.then, label %if.end.i.preheader.i.i.i

if.end.i.preheader.i.i.i:                         ; preds = %if.end.i.i.i
  %func1.i13.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i13.i.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i14.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

while.cond.i.i.i.i:                               ; preds = %if.end.i.preheader.i.i.i, %if.end.i.i.i.i
  %cur.017.i15.i.i.i = phi ptr [ %cur.0.i.i.i.i, %if.end.i.i.i.i ], [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ]
  %next.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i.i, i64 0, i32 3
  %cur.0.i.i.i.i = load ptr, ptr %next.i.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i.i = icmp eq ptr %cur.0.i.i.i.i, null
  br i1 %cmp.i.i2.i.i, label %if.then, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %while.cond.i.i.i.i
  %func1.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %if.end.i.i.i.i, %if.end.i.preheader.i.i.i
  %8 = phi ptr [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ], [ %cur.0.i.i.i.i, %if.end.i.i.i.i ]
  %.lcssa.i.i.i = phi ptr [ %6, %if.end.i.preheader.i.i.i ], [ %7, %if.end.i.i.i.i ]
  %cmp5.i.not.i.i.i = icmp eq ptr %.lcssa.i.i.i, %func
  br i1 %cmp5.i.not.i.i.i, label %lor.lhs.false.i.i, label %if.then

lor.lhs.false.i.i:                                ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %9 = load ptr, ptr %8, align 8, !tbaa !23
  %cmp1.i.i = icmp eq ptr %9, null
  br i1 %cmp1.i.i, label %if.then, label %lor.lhs.false2.i.i

lor.lhs.false2.i.i:                               ; preds = %lor.lhs.false.i.i
  %capacity.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %8, i64 0, i32 1
  %10 = load i8, ptr %capacity.i.i, align 8, !tbaa !25
  %cmp4.not.i.i = icmp ugt i8 %10, %i
  br i1 %cmp4.not.i.i, label %if.else, label %if.then

if.then:                                          ; preds = %while.cond.i.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %if.end.i.i.i, %lor.lhs.false.i.i, %lor.lhs.false2.i.i
  %conv = zext i8 %i to i32
  %call1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13, ptr noundef %func_name, i32 noundef %conv)
  br label %if.end11

if.else:                                          ; preds = %lor.lhs.false2.i.i
  %idx.ext.i.i = zext i8 %i to i64
  %add.ptr.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idx.ext.i.i
  %conv2 = zext i8 %i to i32
  %11 = load ptr, ptr %add.ptr.i.i, align 8, !tbaa !21
  %bound = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idx.ext.i.i, i32 1
  %12 = load ptr, ptr %bound, align 8, !tbaa !22
  %call3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.14, ptr noundef %func_name, i32 noundef %conv2, ptr noundef %11, ptr noundef %12)
  %snda = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idx.ext.i.i, i32 2
  %13 = load ptr, ptr %snda, align 8, !tbaa !19
  %tobool4.not = icmp eq ptr %13, null
  br i1 %tobool4.not, label %if.then5, label %if.else7

if.then5:                                         ; preds = %if.else
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  br label %if.end11

if.else7:                                         ; preds = %if.else
  %14 = load i32, ptr %13, align 8, !tbaa !13
  %count = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %15 = load i64, ptr %count, align 8, !tbaa !11
  %call10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %14, i64 noundef %15)
  br label %if.end11

if.end11:                                         ; preds = %if.then5, %if.else7, %if.then
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local ptr @__RV_fmd_tbl_update_pmd(ptr noundef %func, i8 noundef zeroext %i, ptr noundef %pmd) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %entry.if.end.i_crit_edge.i

entry.if.end.i_crit_edge.i:                       ; preds = %entry
  %capacity.i.phi.trans.insert.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i = load i64, ptr %capacity.i.phi.trans.insert.i, align 8, !tbaa !38
  %.pre9.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i, -1
  br label %if.end.i.i

if.then.i.i.i:                                    ; preds = %entry
  %call.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i = icmp eq ptr %call.i.i.i.i, null
  br i1 %cmp.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.then.i.i.i
  %calloc.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i, ptr %call.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i = icmp eq ptr %calloc.i.i.i, null
  br i1 %cmp3.i.i.i.i, label %if.then4.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

if.then4.i.i.i.i:                                 ; preds = %if.end.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i:      ; preds = %if.then4.i.i.i.i, %if.then.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_fmd_cp_pmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %if.end.i.i.i.i
  %capacity8.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %entry.if.end.i_crit_edge.i
  %2 = phi ptr [ %calloc.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %.pre9.i, %entry.if.end.i_crit_edge.i ]
  %sub.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %entry.if.end.i_crit_edge.i ]
  %3 = ptrtoint ptr %func to i64
  %shr.i.i.i = lshr i64 %3, 20
  %shr1.i.i.i = lshr i64 %3, 12
  %4 = xor i64 %shr.i.i.i, %shr1.i.i.i
  %xor2.i.i.i = xor i64 %4, %3
  %shr3.i.i.i = lshr i64 %xor2.i.i.i, 7
  %shr5.i.i.i = lshr i64 %xor2.i.i.i, 4
  %5 = xor i64 %shr3.i.i.i, %shr5.i.i.i
  %xor6.i.i.i = xor i64 %5, %xor2.i.i.i
  %and.i.i.i = and i64 %sub.i.i.i, %xor6.i.i.i
  %add.ptr.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i
  %cur.015.i.i.i = load ptr, ptr %add.ptr.i.i, align 8, !tbaa !9
  %cmp16.i.i.i = icmp eq ptr %cur.015.i.i.i, null
  br i1 %cmp16.i.i.i, label %__RV_fmd_cp_pmd.exit, label %if.end.i.preheader.i.i

if.end.i.preheader.i.i:                           ; preds = %if.end.i.i
  %func1.i13.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i13.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i14.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

while.cond.i.i.i:                                 ; preds = %if.end.i.preheader.i.i, %if.end.i.i.i
  %cur.017.i15.i.i = phi ptr [ %cur.0.i.i.i, %if.end.i.i.i ], [ %cur.015.i.i.i, %if.end.i.preheader.i.i ]
  %next.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i, i64 0, i32 3
  %cur.0.i.i.i = load ptr, ptr %next.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i = icmp eq ptr %cur.0.i.i.i, null
  br i1 %cmp.i.i2.i, label %__RV_fmd_cp_pmd.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %while.cond.i.i.i
  %func1.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %if.end.i.i.i, %if.end.i.preheader.i.i
  %8 = phi ptr [ %cur.015.i.i.i, %if.end.i.preheader.i.i ], [ %cur.0.i.i.i, %if.end.i.i.i ]
  %.lcssa.i.i = phi ptr [ %6, %if.end.i.preheader.i.i ], [ %7, %if.end.i.i.i ]
  %cmp5.i.not.i.i = icmp eq ptr %.lcssa.i.i, %func
  br i1 %cmp5.i.not.i.i, label %lor.lhs.false.i.i, label %__RV_fmd_cp_pmd.exit

lor.lhs.false.i.i:                                ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %9 = load ptr, ptr %8, align 8, !tbaa !23
  %cmp1.i.i = icmp eq ptr %9, null
  br i1 %cmp1.i.i, label %__RV_fmd_cp_pmd.exit, label %lor.lhs.false2.i.i

lor.lhs.false2.i.i:                               ; preds = %lor.lhs.false.i.i
  %capacity.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %8, i64 0, i32 1
  %10 = load i8, ptr %capacity.i.i, align 8, !tbaa !25
  %cmp4.not.i.i = icmp ugt i8 %10, %i
  br i1 %cmp4.not.i.i, label %if.end.i.i3, label %__RV_fmd_cp_pmd.exit

if.end.i.i3:                                      ; preds = %lor.lhs.false2.i.i
  %idx.ext.i.i = zext i8 %i to i64
  %add.ptr.i.i4 = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %9, i64 %idx.ext.i.i
  br label %__RV_fmd_cp_pmd.exit

__RV_fmd_cp_pmd.exit:                             ; preds = %while.cond.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, %__RV_list_find_fmd_ref.exit.i.i, %if.end.i.i, %lor.lhs.false.i.i, %lor.lhs.false2.i.i, %if.end.i.i3
  %retval.0.i.i7 = phi ptr [ %8, %if.end.i.i3 ], [ %8, %lor.lhs.false2.i.i ], [ %8, %lor.lhs.false.i.i ], [ null, %if.end.i.i ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i ], [ null, %while.cond.i.i.i ]
  %retval.0.i.i2 = phi ptr [ %add.ptr.i.i4, %if.end.i.i3 ], [ null, %lor.lhs.false2.i.i ], [ null, %lor.lhs.false.i.i ], [ null, %if.end.i.i ], [ null, %__RV_list_find_fmd_ref.exit.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i ], [ null, %while.cond.i.i.i ]
  tail call void @__RV_fmd_pmd_cp_pmd(ptr noundef %retval.0.i.i2, ptr noundef %pmd)
  ret ptr %retval.0.i.i7
}

; Function Attrs: inlinehint nounwind uwtable
define dso_local void @__RV_fmd_tbl_remove(ptr noundef %func) local_unnamed_addr #9 {
entry:
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %entry.if.end.i_crit_edge.i

entry.if.end.i_crit_edge.i:                       ; preds = %entry
  %capacity.i.phi.trans.insert.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i = load i64, ptr %capacity.i.phi.trans.insert.i, align 8, !tbaa !38
  %.pre9.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i, -1
  br label %if.end.i.i

if.then.i.i.i:                                    ; preds = %entry
  %call.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i = icmp eq ptr %call.i.i.i.i, null
  br i1 %cmp.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.then.i.i.i
  %calloc.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i, ptr %call.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i = icmp eq ptr %calloc.i.i.i, null
  br i1 %cmp3.i.i.i.i, label %if.then4.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i

if.then4.i.i.i.i:                                 ; preds = %if.end.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i:      ; preds = %if.then4.i.i.i.i, %if.then.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_fmd_set_null.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i:              ; preds = %if.end.i.i.i.i
  %capacity8.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i, %entry.if.end.i_crit_edge.i
  %2 = phi ptr [ %calloc.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %.pre9.i, %entry.if.end.i_crit_edge.i ]
  %sub.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i ], [ %1, %entry.if.end.i_crit_edge.i ]
  %3 = ptrtoint ptr %func to i64
  %shr.i.i.i = lshr i64 %3, 20
  %shr1.i.i.i = lshr i64 %3, 12
  %4 = xor i64 %shr.i.i.i, %shr1.i.i.i
  %xor2.i.i.i = xor i64 %4, %3
  %shr3.i.i.i = lshr i64 %xor2.i.i.i, 7
  %shr5.i.i.i = lshr i64 %xor2.i.i.i, 4
  %5 = xor i64 %shr3.i.i.i, %shr5.i.i.i
  %xor6.i.i.i = xor i64 %5, %xor2.i.i.i
  %and.i.i.i = and i64 %sub.i.i.i, %xor6.i.i.i
  %add.ptr.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i
  %cur.015.i.i.i = load ptr, ptr %add.ptr.i.i, align 8, !tbaa !9
  %cmp16.i.i.i = icmp eq ptr %cur.015.i.i.i, null
  br i1 %cmp16.i.i.i, label %__RV_fmd_set_null.exit, label %if.end.i.preheader.i.i

if.end.i.preheader.i.i:                           ; preds = %if.end.i.i
  %func1.i13.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i, i64 0, i32 2
  %6 = load ptr, ptr %func1.i13.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i = icmp ult ptr %6, %func
  br i1 %cmp2.not.i14.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

while.cond.i.i.i:                                 ; preds = %if.end.i.preheader.i.i, %if.end.i.i.i
  %cur.017.i15.i.i = phi ptr [ %cur.0.i.i.i, %if.end.i.i.i ], [ %cur.015.i.i.i, %if.end.i.preheader.i.i ]
  %next.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i, i64 0, i32 3
  %cur.0.i.i.i = load ptr, ptr %next.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i = icmp eq ptr %cur.0.i.i.i, null
  br i1 %cmp.i.i2.i, label %__RV_fmd_set_null.exit, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %while.cond.i.i.i
  %func1.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i, i64 0, i32 2
  %7 = load ptr, ptr %func1.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i = icmp ult ptr %7, %func
  br i1 %cmp2.not.i.i.i, label %while.cond.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i

__RV_list_find_fmd_ref.exit.i.i:                  ; preds = %if.end.i.i.i, %if.end.i.preheader.i.i
  %8 = phi ptr [ %cur.015.i.i.i, %if.end.i.preheader.i.i ], [ %cur.0.i.i.i, %if.end.i.i.i ]
  %.lcssa.i.i = phi ptr [ %6, %if.end.i.preheader.i.i ], [ %7, %if.end.i.i.i ]
  %cmp5.i.not.i.i = icmp eq ptr %.lcssa.i.i, %func
  br i1 %cmp5.i.not.i.i, label %lor.lhs.false.i, label %__RV_fmd_set_null.exit

lor.lhs.false.i:                                  ; preds = %__RV_list_find_fmd_ref.exit.i.i
  %9 = load ptr, ptr %8, align 8, !tbaa !23
  %cmp1.i = icmp eq ptr %9, null
  br i1 %cmp1.i, label %__RV_fmd_set_null.exit, label %for.cond.preheader.i

for.cond.preheader.i:                             ; preds = %lor.lhs.false.i
  %capacity.i = getelementptr inbounds %struct.__RV_fmd, ptr %8, i64 0, i32 1
  %10 = load i8, ptr %capacity.i, align 8, !tbaa !25
  %cmp312.not.i = icmp eq i8 %10, 0
  br i1 %cmp312.not.i, label %__RV_fmd_set_null.exit, label %for.body.i

for.body.i:                                       ; preds = %for.cond.preheader.i, %__RV_fmd_pmd_set_null.exit.i
  %11 = phi i8 [ %20, %__RV_fmd_pmd_set_null.exit.i ], [ %10, %for.cond.preheader.i ]
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %__RV_fmd_pmd_set_null.exit.i ], [ 0, %for.cond.preheader.i ]
  %12 = load ptr, ptr %8, align 8, !tbaa !23
  %add.ptr.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %12, i64 %indvars.iv.i
  %cmp.i.i = icmp eq ptr %12, null
  br i1 %cmp.i.i, label %__RV_fmd_pmd_set_null.exit.i, label %if.end.i.i.i1

if.end.i.i.i1:                                    ; preds = %for.body.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %12, i64 %indvars.iv.i, i32 2
  %13 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !19
  %cmp.i.i.i.i2 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i2, label %__RV_fmd_pmd_dc_snda.exit.i.i, label %if.end.i.i.i.i3

if.end.i.i.i.i3:                                  ; preds = %if.end.i.i.i1
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i [
    i64 0, label %__RV_fmd_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i3
  %dec.i.i.i.i = add i64 %14, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i3
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then2.i.i.i, label %__RV_fmd_pmd_dc_snda.exit.i.i

if.then2.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %add.ptr.i, align 8, !tbaa !21
  %bound.i.i.i = getelementptr inbounds %struct.__RV_fmd_pmd, ptr %12, i64 %indvars.iv.i, i32 1
  %18 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !22
  %call3.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.7, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %19, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_fmd_pmd_dc_snda.exit.i.i

__RV_fmd_pmd_dc_snda.exit.i.i:                    ; preds = %if.then2.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i3, %if.end.i.i.i1
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %add.ptr.i, i8 0, i64 24, i1 false)
  %.pre.i4 = load i8, ptr %capacity.i, align 8, !tbaa !25
  br label %__RV_fmd_pmd_set_null.exit.i

__RV_fmd_pmd_set_null.exit.i:                     ; preds = %__RV_fmd_pmd_dc_snda.exit.i.i, %for.body.i
  %20 = phi i8 [ %11, %for.body.i ], [ %.pre.i4, %__RV_fmd_pmd_dc_snda.exit.i.i ]
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %21 = zext i8 %20 to i64
  %cmp3.i = icmp ult i64 %indvars.iv.next.i, %21
  br i1 %cmp3.i, label %for.body.i, label %__RV_fmd_set_null.exit, !llvm.loop !32

__RV_fmd_set_null.exit:                           ; preds = %while.cond.i.i.i, %__RV_fmd_pmd_set_null.exit.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i, %__RV_list_find_fmd_ref.exit.i.i, %if.end.i.i, %lor.lhs.false.i, %for.cond.preheader.i
  ret void
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local ptr @__RV_check_dpv(ptr noundef readonly %pmd, ptr noundef returned %ptr, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %cmp.i = icmp eq ptr %pmd, null
  br i1 %cmp.i, label %__RV_pmd_get_stat.exit.thread, label %if.end.i

if.end.i:                                         ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_get_stat.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %1 = load i32, ptr %0, align 8, !tbaa !13
  br label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %if.end.i, %if.end.i.i
  %retval.0.i = phi i32 [ %1, %if.end.i.i ], [ 0, %if.end.i ]
  %cmp = icmp eq ptr %ptr, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

__RV_pmd_get_stat.exit.thread:                    ; preds = %entry
  %cmp94 = icmp eq ptr %ptr, null
  br i1 %cmp94, label %if.then, label %if.then5

if.then:                                          ; preds = %__RV_pmd_get_stat.exit.thread, %__RV_pmd_get_stat.exit
  %2 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call1 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %2, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #37
  br label %cleanup.sink.split

lor.lhs.false:                                    ; preds = %__RV_pmd_get_stat.exit
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %3 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp3 = icmp eq i8 %3, 0
  br i1 %cmp3, label %if.then5, label %if.end8

if.then5:                                         ; preds = %__RV_pmd_get_stat.exit.thread, %lor.lhs.false
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call6 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.16, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, i64 noundef %size) #37
  br label %cleanup.sink.split

if.end8:                                          ; preds = %lor.lhs.false
  switch i32 %retval.0.i, label %if.end21 [
    i32 0, label %if.then11
    i32 1, label %if.then17
  ]

if.then11:                                        ; preds = %if.end8
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound, align 8, !tbaa !18
  %call12 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.17, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, i64 noundef %size, ptr noundef %6, ptr noundef %7) #37
  br label %cleanup.sink.split

if.then17:                                        ; preds = %if.end8
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %pmd, align 8, !tbaa !17
  %call19 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.18, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, i64 noundef %size, ptr noundef %9) #37
  br label %cleanup.sink.split

if.end21:                                         ; preds = %if.end8
  %10 = load ptr, ptr %pmd, align 8, !tbaa !17
  %cmp23 = icmp ugt ptr %10, %ptr
  br i1 %cmp23, label %if.end21.if.then33_crit_edge, label %lor.lhs.false25

if.end21.if.then33_crit_edge:                     ; preds = %if.end21
  %bound35.phi.trans.insert = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %.pre = load ptr, ptr %bound35.phi.trans.insert, align 8, !tbaa !18
  br label %if.then33

lor.lhs.false25:                                  ; preds = %if.end21
  %add.ptr = getelementptr inbounds i8, ptr %ptr, i64 %size
  %bound26 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %11 = load ptr, ptr %bound26, align 8, !tbaa !18
  %cmp27 = icmp ugt ptr %add.ptr, %11
  %cmp31 = icmp slt i64 %size, 0
  %or.cond = or i1 %cmp31, %cmp27
  br i1 %or.cond, label %if.then33, label %cleanup

if.then33:                                        ; preds = %if.end21.if.then33_crit_edge, %lor.lhs.false25
  %12 = phi ptr [ %.pre, %if.end21.if.then33_crit_edge ], [ %11, %lor.lhs.false25 ]
  %13 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call36 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef nonnull @.str.19, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, i64 noundef %size, ptr noundef %10, ptr noundef %12) #37
  br label %cleanup.sink.split

cleanup.sink.split:                               ; preds = %if.then, %if.then5, %if.then11, %if.then17, %if.then33
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc37 = add i64 %14, 1
  store i64 %inc37, ptr @__RV_error_count, align 8, !tbaa !5
  br label %cleanup

cleanup:                                          ; preds = %cleanup.sink.split, %lor.lhs.false25
  ret ptr %ptr
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local i64 @__RV_check_dpv_ss(ptr noundef %pmd, ptr noundef %ptr, i64 noundef returned %subscript, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %mul = mul i64 %size, %subscript
  %add.ptr = getelementptr inbounds i8, ptr %ptr, i64 %mul
  %call = tail call ptr @__RV_check_dpv(ptr noundef %pmd, ptr noundef %add.ptr, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name)
  ret i64 %subscript
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local ptr @__RV_check_dpfv(ptr noundef readonly %pmd, ptr noundef returned %ptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %cmp.i = icmp eq ptr %pmd, null
  br i1 %cmp.i, label %__RV_pmd_get_stat.exit.thread, label %if.end.i

if.end.i:                                         ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i, label %__RV_pmd_get_stat.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.end.i
  %1 = load i32, ptr %0, align 8, !tbaa !13
  br label %__RV_pmd_get_stat.exit

__RV_pmd_get_stat.exit:                           ; preds = %if.end.i, %if.end.i.i
  %retval.0.i = phi i32 [ %1, %if.end.i.i ], [ 0, %if.end.i ]
  %cmp = icmp eq ptr %ptr, null
  br i1 %cmp, label %if.then, label %lor.lhs.false

__RV_pmd_get_stat.exit.thread:                    ; preds = %entry
  %cmp80 = icmp eq ptr %ptr, null
  br i1 %cmp80, label %if.then, label %if.then5

if.then:                                          ; preds = %__RV_pmd_get_stat.exit.thread, %__RV_pmd_get_stat.exit
  %2 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call1 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %2, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #37
  br label %cleanup.sink.split

lor.lhs.false:                                    ; preds = %__RV_pmd_get_stat.exit
  %pmdflag = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 3
  %3 = load i8, ptr %pmdflag, align 8, !tbaa !14
  %cmp3 = icmp eq i8 %3, 0
  br i1 %cmp3, label %if.then5, label %if.end8

if.then5:                                         ; preds = %__RV_pmd_get_stat.exit.thread, %lor.lhs.false
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call6 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.20, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr) #37
  br label %cleanup.sink.split

if.end8:                                          ; preds = %lor.lhs.false
  switch i32 %retval.0.i, label %if.then19 [
    i32 0, label %if.then11
    i32 6, label %if.end24
    i32 1, label %if.end24
  ]

if.then11:                                        ; preds = %if.end8
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound, align 8, !tbaa !18
  %call12 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.21, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, ptr noundef %6, ptr noundef %7) #37
  br label %cleanup.sink.split

if.then19:                                        ; preds = %if.end8
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %pmd, align 8, !tbaa !17
  %bound21 = getelementptr inbounds %struct.__RV_pmd, ptr %pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound21, align 8, !tbaa !18
  %call22 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.22, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, ptr noundef %9, ptr noundef %10) #37
  br label %cleanup.sink.split

if.end24:                                         ; preds = %if.end8, %if.end8
  %11 = load ptr, ptr %pmd, align 8, !tbaa !17
  %cmp26.not = icmp eq ptr %11, %ptr
  br i1 %cmp26.not, label %cleanup, label %if.then28

if.then28:                                        ; preds = %if.end24
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call30 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.23, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, ptr noundef %11) #37
  br label %cleanup.sink.split

cleanup.sink.split:                               ; preds = %if.then, %if.then5, %if.then11, %if.then19, %if.then28
  %13 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc31 = add i64 %13, 1
  store i64 %inc31, ptr @__RV_error_count, align 8, !tbaa !5
  br label %cleanup

cleanup:                                          ; preds = %cleanup.sink.split, %if.end24
  ret ptr %ptr
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local ptr @__RV_check_dpc(ptr noundef %base, ptr noundef %bound, ptr noundef returned %ptr, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %cmp = icmp eq ptr %ptr, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %0 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %0, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #37
  br label %return.sink.split

if.end:                                           ; preds = %entry
  %cmp1 = icmp ult ptr %ptr, %base
  %add.ptr = getelementptr inbounds i8, ptr %ptr, i64 %size
  %cmp2 = icmp ugt ptr %add.ptr, %bound
  %or.cond = select i1 %cmp1, i1 true, i1 %cmp2
  %cmp5 = icmp slt i64 %size, 0
  %or.cond29 = or i1 %cmp5, %or.cond
  br i1 %or.cond29, label %if.then6, label %return

if.then6:                                         ; preds = %if.end
  %1 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call7 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef nonnull @.str.19, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, i64 noundef %size, ptr noundef %base, ptr noundef %bound) #37
  br label %return.sink.split

return.sink.split:                                ; preds = %if.then, %if.then6
  %2 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc8 = add i64 %2, 1
  store i64 %inc8, ptr @__RV_error_count, align 8, !tbaa !5
  br label %return

return:                                           ; preds = %return.sink.split, %if.end
  ret ptr %ptr
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local i64 @__RV_check_dpc_ss(ptr noundef %base, ptr noundef %bound, ptr noundef %ptr, i64 noundef returned %subscript, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %mul = mul i64 %size, %subscript
  %add.ptr = getelementptr inbounds i8, ptr %ptr, i64 %mul
  %cmp.i = icmp eq ptr %ptr, null
  br i1 %cmp.i, label %if.then.i, label %if.end.i

if.then.i:                                        ; preds = %entry
  %0 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %0, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #37
  br label %return.sink.split.i

if.end.i:                                         ; preds = %entry
  %cmp1.i = icmp ult ptr %add.ptr, %base
  %add.ptr.i = getelementptr inbounds i8, ptr %add.ptr, i64 %size
  %cmp2.i = icmp ugt ptr %add.ptr.i, %bound
  %or.cond.i = select i1 %cmp1.i, i1 true, i1 %cmp2.i
  %cmp5.i = icmp slt i64 %size, 0
  %or.cond29.i = or i1 %cmp5.i, %or.cond.i
  br i1 %or.cond29.i, label %if.then6.i, label %__RV_check_dpc.exit

if.then6.i:                                       ; preds = %if.end.i
  %1 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call7.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef nonnull @.str.19, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %add.ptr, i64 noundef %size, ptr noundef %base, ptr noundef %bound) #37
  br label %return.sink.split.i

return.sink.split.i:                              ; preds = %if.then6.i, %if.then.i
  %2 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc8.i = add i64 %2, 1
  store i64 %inc8.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_check_dpc.exit

__RV_check_dpc.exit:                              ; preds = %if.end.i, %return.sink.split.i
  ret i64 %subscript
}

; Function Attrs: inlinehint nofree nounwind uwtable
define dso_local ptr @__RV_check_dpfc(ptr noundef %base, ptr nocapture noundef readnone %bound, ptr noundef returned %ptr, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) local_unnamed_addr #12 {
entry:
  %cmp = icmp eq ptr %ptr, null
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %0 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %0, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name) #37
  br label %return.sink.split

if.end:                                           ; preds = %entry
  %cmp1.not = icmp eq ptr %ptr, %base
  br i1 %cmp1.not, label %return, label %if.then2

if.then2:                                         ; preds = %if.end
  %1 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call3 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %1, ptr noundef nonnull @.str.23, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %line, i32 noundef %column, ptr noundef %ptr_name, ptr noundef nonnull %ptr, ptr noundef %base) #37
  br label %return.sink.split

return.sink.split:                                ; preds = %if.then, %if.then2
  %2 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc4 = add i64 %2, 1
  store i64 %inc4, ptr @__RV_error_count, align 8, !tbaa !5
  br label %return

return:                                           ; preds = %return.sink.split, %if.end
  ret ptr %ptr
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV__IO_getc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @getc(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV__IO_putc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @putc(i32 noundef %ch, ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @putc(i32 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local void @_RV_clearerr(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  tail call void @clearerr(ptr noundef %fp) #38
  ret void
}

; Function Attrs: nofree nounwind
declare void @clearerr(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fclose(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp1.i = icmp eq ptr %0, null
  br i1 %cmp1.i, label %if.end.i6, label %if.end.i6.thread

if.end.i6:                                        ; preds = %lor.lhs.false.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %1 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i7 = icmp eq i8 %1, 2
  br i1 %cmp1.i7, label %__RV_pmd_free.exit.i, label %__RV_pmd_free_null_ptr.exit

if.end.i6.thread:                                 ; preds = %lor.lhs.false.i
  store i32 0, ptr %0, align 8, !tbaa !13
  %pmdflag.i8 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %2 = load i8, ptr %pmdflag.i8, align 8, !tbaa !14
  %cmp1.i79 = icmp eq i8 %2, 2
  br i1 %cmp1.i79, label %if.end.i.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i.i:                                   ; preds = %if.end.i6.thread
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %3 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %3, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %3, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %4 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %4, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.6, ptr noundef %6, ptr noundef %7) #37
  %8 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %8, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.end.i6, %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end.i6.thread, %entry, %if.end.i6, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fclose(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_fdopen(ptr noundef %ret_pmd, ptr noundef %mode_pmd, i32 noundef %fd, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %mode, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %mode, align 1, !tbaa !45
  %cmp.not.i31 = icmp eq i8 %0, 0
  br i1 %cmp.not.i31, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i33 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %mode, %land.rhs.i.preheader ]
  %length.07.i32 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i32, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i33, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i32, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %mode_pmd, ptr noundef %mode, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name)
  %call2 = tail call noalias ptr @fdopen(i32 noundef %fd, ptr noundef %mode) #38
  %cmp = icmp eq ptr %call2, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %call2, i64 1
  %cmp.i12 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i12, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %snda.i.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %12 = load ptr, ptr %snda.i.i13, align 8, !tbaa !16
  %cmp.i.i.i15 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i15, label %__RV_pmd_dc_snda.exit.i18, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %13 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %13, label %if.else.i.i.i24 [
    i64 0, label %__RV_pmd_dc_snda.exit.i18
    i64 1, label %__RV_stat_node_dec.exit.i.i16
  ]

if.else.i.i.i24:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i25 = add i64 %13, -1
  store i64 %dec.i.i.i25, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i18

__RV_stat_node_dec.exit.i.i16:                    ; preds = %if.end.i.i27.i
  %14 = load i32, ptr %12, align 8, !tbaa !13
  %cmp7.i.not.i.i17 = icmp eq i32 %14, 4
  tail call void @free(ptr noundef nonnull %12) #38
  br i1 %cmp7.i.not.i.i17, label %if.then4.i.i20, label %__RV_pmd_dc_snda.exit.i18

if.then4.i.i20:                                   ; preds = %__RV_stat_node_dec.exit.i.i16
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i21 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %17 = load ptr, ptr %bound.i.i21, align 8, !tbaa !18
  %call5.i.i22 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef nonnull @.str.6, ptr noundef %16, ptr noundef %17) #37
  %18 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i23 = add i64 %18, 1
  store i64 %inc.i.i23, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i18

__RV_pmd_dc_snda.exit.i18:                        ; preds = %if.then4.i.i20, %__RV_stat_node_dec.exit.i.i16, %if.else.i.i.i24, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i18
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i18
  store ptr %call.i.i, ptr %snda.i.i13, align 8, !tbaa !16
  store ptr %call2, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i19 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %19 = load i8, ptr %pmdflag.i19, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %19, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i19.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i19, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i19.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then
  %cmp.i26 = icmp eq ptr %mode_pmd, null
  br i1 %cmp.i26, label %__RV_pmd_free_null_ptr.exit, label %if.end.i27

if.end.i27:                                       ; preds = %if.end
  %pmdflag.i28 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i28, align 8, !tbaa !14
  %cmp1.i29 = icmp eq i8 %20, 2
  br i1 %cmp1.i29, label %if.end.i.i.i30, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i30:                                   ; preds = %if.end.i27
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i30
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %mode_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %27, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i30
  tail call void @free(ptr noundef nonnull %mode_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i27, %__RV_pmd_free.exit.i
  ret ptr %call2
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fdopen(i32 noundef, ptr nocapture noundef readonly) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_feof(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @feof(ptr noundef %fp) #38
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @feof(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_ferror(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @ferror(ptr noundef %fp) #38
  ret i32 %call1
}

; Function Attrs: nofree nounwind memory(read)
declare noundef i32 @ferror(ptr nocapture noundef) #24

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fflush(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fflush(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fflush(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fgetc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fgetc(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fgetc(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fgetpos(ptr noundef %fp_pmd, ptr noundef %pos_pmd, ptr noundef %fp, ptr noundef %pos, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %pos_pmd, ptr noundef %pos, i64 noundef 16, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i9 = icmp eq ptr %pos_pmd, null
  br i1 %cmp.i9, label %__RV_pmd_free_null_ptr.exit27, label %if.end.i10

if.end.i10:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i11 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i11, align 8, !tbaa !14
  %cmp1.i12 = icmp eq i8 %8, 2
  br i1 %cmp1.i12, label %if.end.i.i.i13, label %__RV_pmd_free_null_ptr.exit27

if.end.i.i.i13:                                   ; preds = %if.end.i10
  %snda.i.i.i14 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i14, align 8, !tbaa !16
  %cmp.i.i.i.i15 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i15, label %__RV_pmd_free.exit.i20, label %if.end.i.i.i.i16

if.end.i.i.i.i16:                                 ; preds = %if.end.i.i.i13
  %count.i.i.i.i17 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i17, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i25 [
    i64 0, label %__RV_pmd_free.exit.i20
    i64 1, label %__RV_stat_node_dec.exit.i.i.i18
  ]

if.else.i.i.i.i25:                                ; preds = %if.end.i.i.i.i16
  %dec.i.i.i.i26 = add i64 %10, -1
  store i64 %dec.i.i.i.i26, ptr %count.i.i.i.i17, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i20

__RV_stat_node_dec.exit.i.i.i18:                  ; preds = %if.end.i.i.i.i16
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i19 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i19, label %if.then4.i.i.i21, label %__RV_pmd_free.exit.i20

if.then4.i.i.i21:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i18
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %pos_pmd, align 8, !tbaa !17
  %bound.i.i.i22 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i22, align 8, !tbaa !18
  %call5.i.i.i23 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i24 = add i64 %15, 1
  store i64 %inc.i.i.i24, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i20

__RV_pmd_free.exit.i20:                           ; preds = %if.then4.i.i.i21, %__RV_stat_node_dec.exit.i.i.i18, %if.else.i.i.i.i25, %if.end.i.i.i.i16, %if.end.i.i.i13
  tail call void @free(ptr noundef nonnull %pos_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit27

__RV_pmd_free_null_ptr.exit27:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i10, %__RV_pmd_free.exit.i20
  %call2 = tail call i32 @fgetpos(ptr noundef %fp, ptr noundef %pos)
  ret i32 %call2
}

; Function Attrs: nofree nounwind
declare noundef i32 @fgetpos(ptr nocapture noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_fgets(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %fp_pmd, ptr noundef %str, i32 noundef %n, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call1 = tail call ptr @fgets(ptr noundef %str, i32 noundef %n, ptr noundef %fp)
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i39 = icmp eq i8 %0, 0
  br i1 %cmp.not.i39, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i41 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i40 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i40, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i41, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i40, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call3 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %cmp = icmp eq ptr %call1, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit
  %call5 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %str_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i16 = icmp eq ptr %str_pmd, null
  br i1 %cmp.i16, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i17 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i17, align 8, !tbaa !14
  %cmp1.i18 = icmp eq i8 %12, 2
  br i1 %cmp1.i18, label %if.end.i.i.i19, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i19:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i19
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %14, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %19, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i19
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i20 = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i20, label %__RV_pmd_free_null_ptr.exit38, label %if.end.i21

if.end.i21:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i22 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i22, align 8, !tbaa !14
  %cmp1.i23 = icmp eq i8 %20, 2
  br i1 %cmp1.i23, label %if.end.i.i.i24, label %__RV_pmd_free_null_ptr.exit38

if.end.i.i.i24:                                   ; preds = %if.end.i21
  %snda.i.i.i25 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i25, align 8, !tbaa !16
  %cmp.i.i.i.i26 = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i26, label %__RV_pmd_free.exit.i31, label %if.end.i.i.i.i27

if.end.i.i.i.i27:                                 ; preds = %if.end.i.i.i24
  %count.i.i.i.i28 = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i28, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i36 [
    i64 0, label %__RV_pmd_free.exit.i31
    i64 1, label %__RV_stat_node_dec.exit.i.i.i29
  ]

if.else.i.i.i.i36:                                ; preds = %if.end.i.i.i.i27
  %dec.i.i.i.i37 = add i64 %22, -1
  store i64 %dec.i.i.i.i37, ptr %count.i.i.i.i28, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i31

__RV_stat_node_dec.exit.i.i.i29:                  ; preds = %if.end.i.i.i.i27
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i30 = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i30, label %if.then4.i.i.i32, label %__RV_pmd_free.exit.i31

if.then4.i.i.i32:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i29
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i33 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i33, align 8, !tbaa !18
  %call5.i.i.i34 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i35 = add i64 %27, 1
  store i64 %inc.i.i.i35, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i31

__RV_pmd_free.exit.i31:                           ; preds = %if.then4.i.i.i32, %__RV_stat_node_dec.exit.i.i.i29, %if.else.i.i.i.i36, %if.end.i.i.i.i27, %if.end.i.i.i24
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit38

__RV_pmd_free_null_ptr.exit38:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i21, %__RV_pmd_free.exit.i31
  ret ptr %call1
}

; Function Attrs: nofree nounwind
declare noundef ptr @fgets(ptr noundef, i32 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fileno(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fileno(ptr noundef %fp) #38
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fileno(ptr nocapture noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_fopen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %filename, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %filename, align 1, !tbaa !45
  %cmp.not.i69 = icmp eq i8 %0, 0
  br i1 %cmp.not.i69, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i71 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %filename, %land.rhs.i.preheader ]
  %length.07.i70 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i70, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i71, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %filename_pmd, ptr noundef %filename, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not5.i21 = icmp eq ptr %mode, null
  br i1 %tobool.not5.i21, label %__RV_sstrlen.exit30, label %land.rhs.i22.preheader

land.rhs.i22.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %mode, align 1, !tbaa !45
  %cmp.not.i2572 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2572, label %__RV_sstrlen.exit30, label %while.body.i26

while.body.i26:                                   ; preds = %land.rhs.i22.preheader, %while.body.i26
  %str.addr.06.i2474 = phi ptr [ %incdec.ptr.i28, %while.body.i26 ], [ %mode, %land.rhs.i22.preheader ]
  %length.07.i2373 = phi i32 [ %inc.i27, %while.body.i26 ], [ 0, %land.rhs.i22.preheader ]
  %inc.i27 = add nuw nsw i32 %length.07.i2373, 1
  %incdec.ptr.i28 = getelementptr inbounds i8, ptr %str.addr.06.i2474, i64 1
  %3 = load i8, ptr %incdec.ptr.i28, align 1, !tbaa !45
  %cmp.not.i25 = icmp eq i8 %3, 0
  br i1 %cmp.not.i25, label %__RV_sstrlen.exit30, label %while.body.i26

__RV_sstrlen.exit30:                              ; preds = %while.body.i26, %land.rhs.i22.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i29 = phi i32 [ 0, %__RV_sstrlen.exit ], [ 0, %land.rhs.i22.preheader ], [ %inc.i27, %while.body.i26 ]
  %add3 = add nuw nsw i32 %length.0.lcssa.i29, 1
  %conv4 = zext i32 %add3 to i64
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %mode_pmd, ptr noundef %mode, i64 noundef %conv4, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name)
  %call6 = tail call noalias ptr @fopen(ptr noundef %filename, ptr noundef %mode)
  %cmp = icmp eq ptr %call6, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit30
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit30
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %call6, i64 1
  %cmp.i31 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i31, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %snda.i.i32 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %12 = load ptr, ptr %snda.i.i32, align 8, !tbaa !16
  %cmp.i.i.i34 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i34, label %__RV_pmd_dc_snda.exit.i37, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %13 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %13, label %if.else.i.i.i43 [
    i64 0, label %__RV_pmd_dc_snda.exit.i37
    i64 1, label %__RV_stat_node_dec.exit.i.i35
  ]

if.else.i.i.i43:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i44 = add i64 %13, -1
  store i64 %dec.i.i.i44, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i37

__RV_stat_node_dec.exit.i.i35:                    ; preds = %if.end.i.i27.i
  %14 = load i32, ptr %12, align 8, !tbaa !13
  %cmp7.i.not.i.i36 = icmp eq i32 %14, 4
  tail call void @free(ptr noundef nonnull %12) #38
  br i1 %cmp7.i.not.i.i36, label %if.then4.i.i39, label %__RV_pmd_dc_snda.exit.i37

if.then4.i.i39:                                   ; preds = %__RV_stat_node_dec.exit.i.i35
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i40 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %17 = load ptr, ptr %bound.i.i40, align 8, !tbaa !18
  %call5.i.i41 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef nonnull @.str.6, ptr noundef %16, ptr noundef %17) #37
  %18 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i42 = add i64 %18, 1
  store i64 %inc.i.i42, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i37

__RV_pmd_dc_snda.exit.i37:                        ; preds = %if.then4.i.i39, %__RV_stat_node_dec.exit.i.i35, %if.else.i.i.i43, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i37
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i37
  store ptr %call.i.i, ptr %snda.i.i32, align 8, !tbaa !16
  store ptr %call6, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %19 = load i8, ptr %pmdflag.i38, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %19, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i38.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i38, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i38.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then
  %cmp.i45 = icmp eq ptr %filename_pmd, null
  br i1 %cmp.i45, label %__RV_pmd_free_null_ptr.exit, label %if.end.i46

if.end.i46:                                       ; preds = %if.end
  %pmdflag.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i47, align 8, !tbaa !14
  %cmp1.i48 = icmp eq i8 %20, 2
  br i1 %cmp1.i48, label %if.end.i.i.i49, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i49:                                   ; preds = %if.end.i46
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i49
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %filename_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %27, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i49
  tail call void @free(ptr noundef nonnull %filename_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i46, %__RV_pmd_free.exit.i
  %cmp.i50 = icmp eq ptr %mode_pmd, null
  br i1 %cmp.i50, label %__RV_pmd_free_null_ptr.exit68, label %if.end.i51

if.end.i51:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 3
  %28 = load i8, ptr %pmdflag.i52, align 8, !tbaa !14
  %cmp1.i53 = icmp eq i8 %28, 2
  br i1 %cmp1.i53, label %if.end.i.i.i54, label %__RV_pmd_free_null_ptr.exit68

if.end.i.i.i54:                                   ; preds = %if.end.i51
  %snda.i.i.i55 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 2
  %29 = load ptr, ptr %snda.i.i.i55, align 8, !tbaa !16
  %cmp.i.i.i.i56 = icmp eq ptr %29, null
  br i1 %cmp.i.i.i.i56, label %__RV_pmd_free.exit.i61, label %if.end.i.i.i.i57

if.end.i.i.i.i57:                                 ; preds = %if.end.i.i.i54
  %count.i.i.i.i58 = getelementptr inbounds %struct.__RV_stat_node, ptr %29, i64 0, i32 1
  %30 = load i64, ptr %count.i.i.i.i58, align 8, !tbaa !11
  switch i64 %30, label %if.else.i.i.i.i66 [
    i64 0, label %__RV_pmd_free.exit.i61
    i64 1, label %__RV_stat_node_dec.exit.i.i.i59
  ]

if.else.i.i.i.i66:                                ; preds = %if.end.i.i.i.i57
  %dec.i.i.i.i67 = add i64 %30, -1
  store i64 %dec.i.i.i.i67, ptr %count.i.i.i.i58, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i61

__RV_stat_node_dec.exit.i.i.i59:                  ; preds = %if.end.i.i.i.i57
  %31 = load i32, ptr %29, align 8, !tbaa !13
  %cmp7.i.not.i.i.i60 = icmp eq i32 %31, 4
  tail call void @free(ptr noundef nonnull %29) #38
  br i1 %cmp7.i.not.i.i.i60, label %if.then4.i.i.i62, label %__RV_pmd_free.exit.i61

if.then4.i.i.i62:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i59
  %32 = load ptr, ptr @stderr, align 8, !tbaa !9
  %33 = load ptr, ptr %mode_pmd, align 8, !tbaa !17
  %bound.i.i.i63 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 1
  %34 = load ptr, ptr %bound.i.i.i63, align 8, !tbaa !18
  %call5.i.i.i64 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %32, ptr noundef nonnull @.str.6, ptr noundef %33, ptr noundef %34) #37
  %35 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i65 = add i64 %35, 1
  store i64 %inc.i.i.i65, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i61

__RV_pmd_free.exit.i61:                           ; preds = %if.then4.i.i.i62, %__RV_stat_node_dec.exit.i.i.i59, %if.else.i.i.i.i66, %if.end.i.i.i.i57, %if.end.i.i.i54
  tail call void @free(ptr noundef nonnull %mode_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit68

__RV_pmd_free_null_ptr.exit68:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i51, %__RV_pmd_free.exit.i61
  ret ptr %call6
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr nocapture noundef readonly, ptr nocapture noundef readonly) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fputc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fputc(i32 noundef %ch, ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fputs(ptr noundef %str_pmd, ptr noundef %fp_pmd, ptr noundef %str, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i30 = icmp eq i8 %0, 0
  br i1 %cmp.not.i30, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i32 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i31 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i31, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i32, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i31, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %12, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %14, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %19, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call3 = tail call i32 @fputs(ptr noundef %str, ptr noundef %fp)
  ret i32 %call3
}

; Function Attrs: nofree nounwind
declare noundef i32 @fputs(ptr nocapture noundef readonly, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_fread(ptr noundef %ptr_pmd, ptr noundef %fp_pmd, ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %mul = mul i64 %nmemb, %size
  %call = tail call ptr @__RV_check_dpv(ptr noundef %ptr_pmd, ptr noundef %ptr, i64 noundef %mul, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %ptr_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %ptr_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %ptr_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %8, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %10, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %15, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call2 = tail call i64 @fread(ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp)
  ret i64 %call2
}

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr nocapture noundef, i64 noundef, i64 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_freopen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %fp_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %filename, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %filename, align 1, !tbaa !45
  %cmp.not.i93 = icmp eq i8 %0, 0
  br i1 %cmp.not.i93, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i95 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %filename, %land.rhs.i.preheader ]
  %length.07.i94 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i94, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i95, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %filename_pmd, ptr noundef %filename, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not5.i26 = icmp eq ptr %mode, null
  br i1 %tobool.not5.i26, label %__RV_sstrlen.exit35, label %land.rhs.i27.preheader

land.rhs.i27.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %mode, align 1, !tbaa !45
  %cmp.not.i3096 = icmp eq i8 %2, 0
  br i1 %cmp.not.i3096, label %__RV_sstrlen.exit35, label %while.body.i31

while.body.i31:                                   ; preds = %land.rhs.i27.preheader, %while.body.i31
  %str.addr.06.i2998 = phi ptr [ %incdec.ptr.i33, %while.body.i31 ], [ %mode, %land.rhs.i27.preheader ]
  %length.07.i2897 = phi i32 [ %inc.i32, %while.body.i31 ], [ 0, %land.rhs.i27.preheader ]
  %inc.i32 = add nuw nsw i32 %length.07.i2897, 1
  %incdec.ptr.i33 = getelementptr inbounds i8, ptr %str.addr.06.i2998, i64 1
  %3 = load i8, ptr %incdec.ptr.i33, align 1, !tbaa !45
  %cmp.not.i30 = icmp eq i8 %3, 0
  br i1 %cmp.not.i30, label %__RV_sstrlen.exit35, label %while.body.i31

__RV_sstrlen.exit35:                              ; preds = %while.body.i31, %land.rhs.i27.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i34 = phi i32 [ 0, %__RV_sstrlen.exit ], [ 0, %land.rhs.i27.preheader ], [ %inc.i32, %while.body.i31 ]
  %add3 = add nuw nsw i32 %length.0.lcssa.i34, 1
  %conv4 = zext i32 %add3 to i64
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %mode_pmd, ptr noundef %mode, i64 noundef %conv4, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name)
  %call6 = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name)
  %call7 = tail call ptr @freopen(ptr noundef %filename, ptr noundef %mode, ptr noundef %fp) #38
  %cmp = icmp eq ptr %call7, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit35
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit35
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %call7, i64 1
  %cmp.i36 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i36, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %snda.i.i37 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %12 = load ptr, ptr %snda.i.i37, align 8, !tbaa !16
  %cmp.i.i.i39 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i39, label %__RV_pmd_dc_snda.exit.i42, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %13 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %13, label %if.else.i.i.i48 [
    i64 0, label %__RV_pmd_dc_snda.exit.i42
    i64 1, label %__RV_stat_node_dec.exit.i.i40
  ]

if.else.i.i.i48:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i49 = add i64 %13, -1
  store i64 %dec.i.i.i49, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i42

__RV_stat_node_dec.exit.i.i40:                    ; preds = %if.end.i.i27.i
  %14 = load i32, ptr %12, align 8, !tbaa !13
  %cmp7.i.not.i.i41 = icmp eq i32 %14, 4
  tail call void @free(ptr noundef nonnull %12) #38
  br i1 %cmp7.i.not.i.i41, label %if.then4.i.i44, label %__RV_pmd_dc_snda.exit.i42

if.then4.i.i44:                                   ; preds = %__RV_stat_node_dec.exit.i.i40
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i45 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %17 = load ptr, ptr %bound.i.i45, align 8, !tbaa !18
  %call5.i.i46 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef nonnull @.str.6, ptr noundef %16, ptr noundef %17) #37
  %18 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i47 = add i64 %18, 1
  store i64 %inc.i.i47, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i42

__RV_pmd_dc_snda.exit.i42:                        ; preds = %if.then4.i.i44, %__RV_stat_node_dec.exit.i.i40, %if.else.i.i.i48, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i42
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i42
  store ptr %call.i.i, ptr %snda.i.i37, align 8, !tbaa !16
  store ptr %call7, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i43 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %19 = load i8, ptr %pmdflag.i43, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %19, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i43.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i43, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i43.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then
  %cmp.i50 = icmp eq ptr %filename_pmd, null
  br i1 %cmp.i50, label %__RV_pmd_free_null_ptr.exit, label %if.end.i51

if.end.i51:                                       ; preds = %if.end
  %pmdflag.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i52, align 8, !tbaa !14
  %cmp1.i53 = icmp eq i8 %20, 2
  br i1 %cmp1.i53, label %if.end.i.i.i54, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i54:                                   ; preds = %if.end.i51
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i54
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %filename_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %27, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i54
  tail call void @free(ptr noundef nonnull %filename_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i51, %__RV_pmd_free.exit.i
  %cmp.i55 = icmp eq ptr %mode_pmd, null
  br i1 %cmp.i55, label %__RV_pmd_free_null_ptr.exit73, label %if.end.i56

if.end.i56:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i57 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 3
  %28 = load i8, ptr %pmdflag.i57, align 8, !tbaa !14
  %cmp1.i58 = icmp eq i8 %28, 2
  br i1 %cmp1.i58, label %if.end.i.i.i59, label %__RV_pmd_free_null_ptr.exit73

if.end.i.i.i59:                                   ; preds = %if.end.i56
  %snda.i.i.i60 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 2
  %29 = load ptr, ptr %snda.i.i.i60, align 8, !tbaa !16
  %cmp.i.i.i.i61 = icmp eq ptr %29, null
  br i1 %cmp.i.i.i.i61, label %__RV_pmd_free.exit.i66, label %if.end.i.i.i.i62

if.end.i.i.i.i62:                                 ; preds = %if.end.i.i.i59
  %count.i.i.i.i63 = getelementptr inbounds %struct.__RV_stat_node, ptr %29, i64 0, i32 1
  %30 = load i64, ptr %count.i.i.i.i63, align 8, !tbaa !11
  switch i64 %30, label %if.else.i.i.i.i71 [
    i64 0, label %__RV_pmd_free.exit.i66
    i64 1, label %__RV_stat_node_dec.exit.i.i.i64
  ]

if.else.i.i.i.i71:                                ; preds = %if.end.i.i.i.i62
  %dec.i.i.i.i72 = add i64 %30, -1
  store i64 %dec.i.i.i.i72, ptr %count.i.i.i.i63, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i66

__RV_stat_node_dec.exit.i.i.i64:                  ; preds = %if.end.i.i.i.i62
  %31 = load i32, ptr %29, align 8, !tbaa !13
  %cmp7.i.not.i.i.i65 = icmp eq i32 %31, 4
  tail call void @free(ptr noundef nonnull %29) #38
  br i1 %cmp7.i.not.i.i.i65, label %if.then4.i.i.i67, label %__RV_pmd_free.exit.i66

if.then4.i.i.i67:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i64
  %32 = load ptr, ptr @stderr, align 8, !tbaa !9
  %33 = load ptr, ptr %mode_pmd, align 8, !tbaa !17
  %bound.i.i.i68 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 1
  %34 = load ptr, ptr %bound.i.i.i68, align 8, !tbaa !18
  %call5.i.i.i69 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %32, ptr noundef nonnull @.str.6, ptr noundef %33, ptr noundef %34) #37
  %35 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i70 = add i64 %35, 1
  store i64 %inc.i.i.i70, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i66

__RV_pmd_free.exit.i66:                           ; preds = %if.then4.i.i.i67, %__RV_stat_node_dec.exit.i.i.i64, %if.else.i.i.i.i71, %if.end.i.i.i.i62, %if.end.i.i.i59
  tail call void @free(ptr noundef nonnull %mode_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit73

__RV_pmd_free_null_ptr.exit73:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i56, %__RV_pmd_free.exit.i66
  %cmp.i74 = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i74, label %__RV_pmd_free_null_ptr.exit92, label %if.end.i75

if.end.i75:                                       ; preds = %__RV_pmd_free_null_ptr.exit73
  %pmdflag.i76 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %36 = load i8, ptr %pmdflag.i76, align 8, !tbaa !14
  %cmp1.i77 = icmp eq i8 %36, 2
  br i1 %cmp1.i77, label %if.end.i.i.i78, label %__RV_pmd_free_null_ptr.exit92

if.end.i.i.i78:                                   ; preds = %if.end.i75
  %snda.i.i.i79 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %37 = load ptr, ptr %snda.i.i.i79, align 8, !tbaa !16
  %cmp.i.i.i.i80 = icmp eq ptr %37, null
  br i1 %cmp.i.i.i.i80, label %__RV_pmd_free.exit.i85, label %if.end.i.i.i.i81

if.end.i.i.i.i81:                                 ; preds = %if.end.i.i.i78
  %count.i.i.i.i82 = getelementptr inbounds %struct.__RV_stat_node, ptr %37, i64 0, i32 1
  %38 = load i64, ptr %count.i.i.i.i82, align 8, !tbaa !11
  switch i64 %38, label %if.else.i.i.i.i90 [
    i64 0, label %__RV_pmd_free.exit.i85
    i64 1, label %__RV_stat_node_dec.exit.i.i.i83
  ]

if.else.i.i.i.i90:                                ; preds = %if.end.i.i.i.i81
  %dec.i.i.i.i91 = add i64 %38, -1
  store i64 %dec.i.i.i.i91, ptr %count.i.i.i.i82, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i85

__RV_stat_node_dec.exit.i.i.i83:                  ; preds = %if.end.i.i.i.i81
  %39 = load i32, ptr %37, align 8, !tbaa !13
  %cmp7.i.not.i.i.i84 = icmp eq i32 %39, 4
  tail call void @free(ptr noundef nonnull %37) #38
  br i1 %cmp7.i.not.i.i.i84, label %if.then4.i.i.i86, label %__RV_pmd_free.exit.i85

if.then4.i.i.i86:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i83
  %40 = load ptr, ptr @stderr, align 8, !tbaa !9
  %41 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i87 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %42 = load ptr, ptr %bound.i.i.i87, align 8, !tbaa !18
  %call5.i.i.i88 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef nonnull @.str.6, ptr noundef %41, ptr noundef %42) #37
  %43 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i89 = add i64 %43, 1
  store i64 %inc.i.i.i89, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i85

__RV_pmd_free.exit.i85:                           ; preds = %if.then4.i.i.i86, %__RV_stat_node_dec.exit.i.i.i83, %if.else.i.i.i.i90, %if.end.i.i.i.i81, %if.end.i.i.i78
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit92

__RV_pmd_free_null_ptr.exit92:                    ; preds = %__RV_pmd_free_null_ptr.exit73, %if.end.i75, %__RV_pmd_free.exit.i85
  ret ptr %call7
}

declare ptr @freopen(ptr noundef, ptr noundef, ptr noundef) #25

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fseek(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef %offset, i32 noundef %whence, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @fseek(ptr noundef %fp, i64 noundef %offset, i32 noundef %whence)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fseek(ptr nocapture noundef, i64 noundef, i32 noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_fsetpos(ptr noundef %fp_pmd, ptr noundef %pos_pmd, ptr noundef %fp, ptr noundef %pos, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %pos_pmd, ptr noundef %pos, i64 noundef 16, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i9 = icmp eq ptr %pos_pmd, null
  br i1 %cmp.i9, label %__RV_pmd_free_null_ptr.exit27, label %if.end.i10

if.end.i10:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i11 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i11, align 8, !tbaa !14
  %cmp1.i12 = icmp eq i8 %8, 2
  br i1 %cmp1.i12, label %if.end.i.i.i13, label %__RV_pmd_free_null_ptr.exit27

if.end.i.i.i13:                                   ; preds = %if.end.i10
  %snda.i.i.i14 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i14, align 8, !tbaa !16
  %cmp.i.i.i.i15 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i15, label %__RV_pmd_free.exit.i20, label %if.end.i.i.i.i16

if.end.i.i.i.i16:                                 ; preds = %if.end.i.i.i13
  %count.i.i.i.i17 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i17, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i25 [
    i64 0, label %__RV_pmd_free.exit.i20
    i64 1, label %__RV_stat_node_dec.exit.i.i.i18
  ]

if.else.i.i.i.i25:                                ; preds = %if.end.i.i.i.i16
  %dec.i.i.i.i26 = add i64 %10, -1
  store i64 %dec.i.i.i.i26, ptr %count.i.i.i.i17, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i20

__RV_stat_node_dec.exit.i.i.i18:                  ; preds = %if.end.i.i.i.i16
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i19 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i19, label %if.then4.i.i.i21, label %__RV_pmd_free.exit.i20

if.then4.i.i.i21:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i18
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %pos_pmd, align 8, !tbaa !17
  %bound.i.i.i22 = getelementptr inbounds %struct.__RV_pmd, ptr %pos_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i22, align 8, !tbaa !18
  %call5.i.i.i23 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i24 = add i64 %15, 1
  store i64 %inc.i.i.i24, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i20

__RV_pmd_free.exit.i20:                           ; preds = %if.then4.i.i.i21, %__RV_stat_node_dec.exit.i.i.i18, %if.else.i.i.i.i25, %if.end.i.i.i.i16, %if.end.i.i.i13
  tail call void @free(ptr noundef nonnull %pos_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit27

__RV_pmd_free_null_ptr.exit27:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i10, %__RV_pmd_free.exit.i20
  %call2 = tail call i32 @fsetpos(ptr noundef %fp, ptr noundef %pos)
  ret i32 %call2
}

; Function Attrs: nofree nounwind
declare noundef i32 @fsetpos(ptr nocapture noundef, ptr noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_ftell(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i64 @ftell(ptr noundef %fp)
  ret i64 %call1
}

; Function Attrs: nofree nounwind
declare noundef i64 @ftell(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_fwrite(ptr noundef %ptr_pmd, ptr noundef %fp_pmd, ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %mul = mul i64 %nmemb, %size
  %call = tail call ptr @__RV_check_dpv(ptr noundef %ptr_pmd, ptr noundef %ptr, i64 noundef %mul, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %p_line, i32 noundef %p_col, ptr noundef %p_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %ptr_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %ptr_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ptr_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %ptr_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %8, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %10, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %15, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call2 = tail call i64 @fwrite(ptr noundef %ptr, i64 noundef %size, i64 noundef %nmemb, ptr noundef %fp)
  ret i64 %call2
}

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr nocapture noundef, i64 noundef, i64 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_getc(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @getc(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_gets(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr @stdin, align 8, !tbaa !9
  %call = tail call ptr @fgets(ptr noundef %str, i32 noundef 1024, ptr noundef %0)
  %tobool.not = icmp eq ptr %call, null
  br i1 %tobool.not, label %if.else.split, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %1 = load i8, ptr %call, align 1, !tbaa !45
  %cmp.not.i29 = icmp eq i8 %1, 0
  br i1 %cmp.not.i29, label %__RV_sstrlen.exit26, label %while.body.i

land.rhs.i18.preheader:                           ; preds = %while.body.i
  br i1 %cmp.not.i29, label %__RV_sstrlen.exit26, label %while.body.i22

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i31 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %call, %land.rhs.i.preheader ]
  %length.07.i30 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i30, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i31, i64 1
  %2 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %2, 0
  br i1 %cmp.not.i, label %land.rhs.i18.preheader, label %while.body.i

while.body.i22:                                   ; preds = %land.rhs.i18.preheader, %while.body.i22
  %str.addr.06.i2034 = phi ptr [ %incdec.ptr.i24, %while.body.i22 ], [ %call, %land.rhs.i18.preheader ]
  %length.07.i1933 = phi i32 [ %inc.i23, %while.body.i22 ], [ 0, %land.rhs.i18.preheader ]
  %inc.i23 = add nuw nsw i32 %length.07.i1933, 1
  %incdec.ptr.i24 = getelementptr inbounds i8, ptr %str.addr.06.i2034, i64 1
  %3 = load i8, ptr %incdec.ptr.i24, align 1, !tbaa !45
  %cmp.not.i21 = icmp eq i8 %3, 0
  br i1 %cmp.not.i21, label %__RV_sstrlen.exit26.loopexit, label %while.body.i22

__RV_sstrlen.exit26.loopexit:                     ; preds = %while.body.i22
  %4 = add nuw nsw i32 %length.07.i1933, 2
  %5 = zext i32 %4 to i64
  br label %__RV_sstrlen.exit26

__RV_sstrlen.exit26:                              ; preds = %land.rhs.i.preheader, %__RV_sstrlen.exit26.loopexit, %land.rhs.i18.preheader
  %length.07.i.lcssa37 = phi i32 [ %inc.i, %land.rhs.i18.preheader ], [ %inc.i, %__RV_sstrlen.exit26.loopexit ], [ 0, %land.rhs.i.preheader ]
  %length.07.i19.lcssa = phi i64 [ 1, %land.rhs.i18.preheader ], [ %5, %__RV_sstrlen.exit26.loopexit ], [ 1, %land.rhs.i.preheader ]
  %call313 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef nonnull %call, i64 noundef %length.07.i19.lcssa, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  br label %if.end

if.else.split:                                    ; preds = %entry
  %6 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call1.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef nonnull @.str.15, ptr noundef %file_name, ptr noundef %func_name, ptr noundef %file_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc37.i = add i64 %7, 1
  store i64 %inc37.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end

if.end:                                           ; preds = %if.else.split, %__RV_sstrlen.exit26
  %ret.0 = phi i32 [ %length.07.i.lcssa37, %__RV_sstrlen.exit26 ], [ 0, %if.else.split ]
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i28, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i28:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i28
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i28
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  ret i32 %ret.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_pclose(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %lor.lhs.false.i

lor.lhs.false.i:                                  ; preds = %entry
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %cmp1.i = icmp eq ptr %0, null
  br i1 %cmp1.i, label %if.end.i6, label %if.end.i6.thread

if.end.i6:                                        ; preds = %lor.lhs.false.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %1 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i7 = icmp eq i8 %1, 2
  br i1 %cmp1.i7, label %__RV_pmd_free.exit.i, label %__RV_pmd_free_null_ptr.exit

if.end.i6.thread:                                 ; preds = %lor.lhs.false.i
  store i32 0, ptr %0, align 8, !tbaa !13
  %pmdflag.i8 = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %2 = load i8, ptr %pmdflag.i8, align 8, !tbaa !14
  %cmp1.i79 = icmp eq i8 %2, 2
  br i1 %cmp1.i79, label %if.end.i.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i.i:                                   ; preds = %if.end.i6.thread
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %3 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %3, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %3, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %4 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %4, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.6, ptr noundef %6, ptr noundef %7) #37
  %8 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %8, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.end.i6, %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end.i6.thread, %entry, %if.end.i6, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @pclose(ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @pclose(ptr nocapture noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local void @_RV_perror(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i5 = icmp eq i8 %0, 0
  br i1 %cmp.not.i5, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i7 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i6 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i6, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i7, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i6, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  tail call void @perror(ptr noundef %str) #37
  ret void
}

; Function Attrs: nofree nounwind
declare void @perror(ptr nocapture noundef readonly) #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_popen(ptr noundef %ret_pmd, ptr noundef %filename_pmd, ptr noundef %mode_pmd, ptr noundef %filename, ptr noundef %mode, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %filename, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %filename, align 1, !tbaa !45
  %cmp.not.i69 = icmp eq i8 %0, 0
  br i1 %cmp.not.i69, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i71 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %filename, %land.rhs.i.preheader ]
  %length.07.i70 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i70, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i71, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %filename_pmd, ptr noundef %filename, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not5.i21 = icmp eq ptr %mode, null
  br i1 %tobool.not5.i21, label %__RV_sstrlen.exit30, label %land.rhs.i22.preheader

land.rhs.i22.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %mode, align 1, !tbaa !45
  %cmp.not.i2572 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2572, label %__RV_sstrlen.exit30, label %while.body.i26

while.body.i26:                                   ; preds = %land.rhs.i22.preheader, %while.body.i26
  %str.addr.06.i2474 = phi ptr [ %incdec.ptr.i28, %while.body.i26 ], [ %mode, %land.rhs.i22.preheader ]
  %length.07.i2373 = phi i32 [ %inc.i27, %while.body.i26 ], [ 0, %land.rhs.i22.preheader ]
  %inc.i27 = add nuw nsw i32 %length.07.i2373, 1
  %incdec.ptr.i28 = getelementptr inbounds i8, ptr %str.addr.06.i2474, i64 1
  %3 = load i8, ptr %incdec.ptr.i28, align 1, !tbaa !45
  %cmp.not.i25 = icmp eq i8 %3, 0
  br i1 %cmp.not.i25, label %__RV_sstrlen.exit30, label %while.body.i26

__RV_sstrlen.exit30:                              ; preds = %while.body.i26, %land.rhs.i22.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i29 = phi i32 [ 0, %__RV_sstrlen.exit ], [ 0, %land.rhs.i22.preheader ], [ %inc.i27, %while.body.i26 ]
  %add3 = add nuw nsw i32 %length.0.lcssa.i29, 1
  %conv4 = zext i32 %add3 to i64
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %mode_pmd, ptr noundef %mode, i64 noundef %conv4, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %m_line, i32 noundef %m_col, ptr noundef %m_name)
  %call6 = tail call noalias ptr @popen(ptr noundef %filename, ptr noundef %mode)
  %cmp = icmp eq ptr %call6, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit30
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit30
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %call6, i64 1
  %cmp.i31 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i31, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %snda.i.i32 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %12 = load ptr, ptr %snda.i.i32, align 8, !tbaa !16
  %cmp.i.i.i34 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i34, label %__RV_pmd_dc_snda.exit.i37, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %13 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %13, label %if.else.i.i.i43 [
    i64 0, label %__RV_pmd_dc_snda.exit.i37
    i64 1, label %__RV_stat_node_dec.exit.i.i35
  ]

if.else.i.i.i43:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i44 = add i64 %13, -1
  store i64 %dec.i.i.i44, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i37

__RV_stat_node_dec.exit.i.i35:                    ; preds = %if.end.i.i27.i
  %14 = load i32, ptr %12, align 8, !tbaa !13
  %cmp7.i.not.i.i36 = icmp eq i32 %14, 4
  tail call void @free(ptr noundef nonnull %12) #38
  br i1 %cmp7.i.not.i.i36, label %if.then4.i.i39, label %__RV_pmd_dc_snda.exit.i37

if.then4.i.i39:                                   ; preds = %__RV_stat_node_dec.exit.i.i35
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i40 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %17 = load ptr, ptr %bound.i.i40, align 8, !tbaa !18
  %call5.i.i41 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef nonnull @.str.6, ptr noundef %16, ptr noundef %17) #37
  %18 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i42 = add i64 %18, 1
  store i64 %inc.i.i42, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i37

__RV_pmd_dc_snda.exit.i37:                        ; preds = %if.then4.i.i39, %__RV_stat_node_dec.exit.i.i35, %if.else.i.i.i43, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i37
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i37
  store ptr %call.i.i, ptr %snda.i.i32, align 8, !tbaa !16
  store ptr %call6, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %19 = load i8, ptr %pmdflag.i38, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %19, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i38.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i38, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i38.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then
  %cmp.i45 = icmp eq ptr %filename_pmd, null
  br i1 %cmp.i45, label %__RV_pmd_free_null_ptr.exit, label %if.end.i46

if.end.i46:                                       ; preds = %if.end
  %pmdflag.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i47, align 8, !tbaa !14
  %cmp1.i48 = icmp eq i8 %20, 2
  br i1 %cmp1.i48, label %if.end.i.i.i49, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i49:                                   ; preds = %if.end.i46
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i49
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %filename_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %27, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i49
  tail call void @free(ptr noundef nonnull %filename_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i46, %__RV_pmd_free.exit.i
  %cmp.i50 = icmp eq ptr %mode_pmd, null
  br i1 %cmp.i50, label %__RV_pmd_free_null_ptr.exit68, label %if.end.i51

if.end.i51:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 3
  %28 = load i8, ptr %pmdflag.i52, align 8, !tbaa !14
  %cmp1.i53 = icmp eq i8 %28, 2
  br i1 %cmp1.i53, label %if.end.i.i.i54, label %__RV_pmd_free_null_ptr.exit68

if.end.i.i.i54:                                   ; preds = %if.end.i51
  %snda.i.i.i55 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 2
  %29 = load ptr, ptr %snda.i.i.i55, align 8, !tbaa !16
  %cmp.i.i.i.i56 = icmp eq ptr %29, null
  br i1 %cmp.i.i.i.i56, label %__RV_pmd_free.exit.i61, label %if.end.i.i.i.i57

if.end.i.i.i.i57:                                 ; preds = %if.end.i.i.i54
  %count.i.i.i.i58 = getelementptr inbounds %struct.__RV_stat_node, ptr %29, i64 0, i32 1
  %30 = load i64, ptr %count.i.i.i.i58, align 8, !tbaa !11
  switch i64 %30, label %if.else.i.i.i.i66 [
    i64 0, label %__RV_pmd_free.exit.i61
    i64 1, label %__RV_stat_node_dec.exit.i.i.i59
  ]

if.else.i.i.i.i66:                                ; preds = %if.end.i.i.i.i57
  %dec.i.i.i.i67 = add i64 %30, -1
  store i64 %dec.i.i.i.i67, ptr %count.i.i.i.i58, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i61

__RV_stat_node_dec.exit.i.i.i59:                  ; preds = %if.end.i.i.i.i57
  %31 = load i32, ptr %29, align 8, !tbaa !13
  %cmp7.i.not.i.i.i60 = icmp eq i32 %31, 4
  tail call void @free(ptr noundef nonnull %29) #38
  br i1 %cmp7.i.not.i.i.i60, label %if.then4.i.i.i62, label %__RV_pmd_free.exit.i61

if.then4.i.i.i62:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i59
  %32 = load ptr, ptr @stderr, align 8, !tbaa !9
  %33 = load ptr, ptr %mode_pmd, align 8, !tbaa !17
  %bound.i.i.i63 = getelementptr inbounds %struct.__RV_pmd, ptr %mode_pmd, i64 0, i32 1
  %34 = load ptr, ptr %bound.i.i.i63, align 8, !tbaa !18
  %call5.i.i.i64 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %32, ptr noundef nonnull @.str.6, ptr noundef %33, ptr noundef %34) #37
  %35 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i65 = add i64 %35, 1
  store i64 %inc.i.i.i65, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i61

__RV_pmd_free.exit.i61:                           ; preds = %if.then4.i.i.i62, %__RV_stat_node_dec.exit.i.i.i59, %if.else.i.i.i.i66, %if.end.i.i.i.i57, %if.end.i.i.i54
  tail call void @free(ptr noundef nonnull %mode_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit68

__RV_pmd_free_null_ptr.exit68:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i51, %__RV_pmd_free.exit.i61
  ret ptr %call6
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @popen(ptr nocapture noundef readonly, ptr nocapture noundef readonly) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_putc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @putc(i32 noundef %ch, ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_puts(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i6 = icmp eq i8 %0, 0
  br i1 %cmp.not.i6, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i8 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i7 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i7, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i8, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i7, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %call2 = tail call i32 @puts(ptr noundef nonnull dereferenceable(1) %str)
  ret i32 %call2
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr nocapture noundef readonly) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_remove(ptr noundef %filename_pmd, ptr noundef %filename, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %filename, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %filename, align 1, !tbaa !45
  %cmp.not.i6 = icmp eq i8 %0, 0
  br i1 %cmp.not.i6, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i8 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %filename, %land.rhs.i.preheader ]
  %length.07.i7 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i7, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i8, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i7, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %filename_pmd, ptr noundef %filename, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %filename_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %filename_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %filename_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %filename_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %call2 = tail call i32 @remove(ptr noundef %filename) #38
  ret i32 %call2
}

; Function Attrs: nofree nounwind
declare noundef i32 @remove(ptr nocapture noundef readonly) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_rename(ptr noundef %old_pmd, ptr noundef %new_pmd, ptr noundef %old_filename, ptr noundef %new_filename, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %old_filename, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %old_filename, align 1, !tbaa !45
  %cmp.not.i44 = icmp eq i8 %0, 0
  br i1 %cmp.not.i44, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i46 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %old_filename, %land.rhs.i.preheader ]
  %length.07.i45 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i45, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i46, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i45, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %old_pmd, ptr noundef %old_filename, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not5.i15 = icmp eq ptr %new_filename, null
  br i1 %tobool.not5.i15, label %__RV_sstrlen.exit24, label %land.rhs.i16.preheader

land.rhs.i16.preheader:                           ; preds = %__RV_sstrlen.exit
  %4 = load i8, ptr %new_filename, align 1, !tbaa !45
  %cmp.not.i1947 = icmp eq i8 %4, 0
  br i1 %cmp.not.i1947, label %__RV_sstrlen.exit24, label %while.body.i20

while.body.i20:                                   ; preds = %land.rhs.i16.preheader, %while.body.i20
  %str.addr.06.i1849 = phi ptr [ %incdec.ptr.i22, %while.body.i20 ], [ %new_filename, %land.rhs.i16.preheader ]
  %length.07.i1748 = phi i32 [ %inc.i21, %while.body.i20 ], [ 0, %land.rhs.i16.preheader ]
  %inc.i21 = add nuw nsw i32 %length.07.i1748, 1
  %incdec.ptr.i22 = getelementptr inbounds i8, ptr %str.addr.06.i1849, i64 1
  %5 = load i8, ptr %incdec.ptr.i22, align 1, !tbaa !45
  %cmp.not.i19 = icmp eq i8 %5, 0
  br i1 %cmp.not.i19, label %__RV_sstrlen.exit24.loopexit, label %while.body.i20

__RV_sstrlen.exit24.loopexit:                     ; preds = %while.body.i20
  %6 = add nuw nsw i32 %length.07.i1748, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit24

__RV_sstrlen.exit24:                              ; preds = %__RV_sstrlen.exit24.loopexit, %land.rhs.i16.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i23 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i16.preheader ], [ %7, %__RV_sstrlen.exit24.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %new_pmd, ptr noundef %new_filename, i64 noundef %length.0.lcssa.i23, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name)
  %cmp.i = icmp eq ptr %old_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit24
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %old_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %old_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %old_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %old_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %old_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit24, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i25 = icmp eq ptr %new_pmd, null
  br i1 %cmp.i25, label %__RV_pmd_free_null_ptr.exit43, label %if.end.i26

if.end.i26:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i27 = getelementptr inbounds %struct.__RV_pmd, ptr %new_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i27, align 8, !tbaa !14
  %cmp1.i28 = icmp eq i8 %16, 2
  br i1 %cmp1.i28, label %if.end.i.i.i29, label %__RV_pmd_free_null_ptr.exit43

if.end.i.i.i29:                                   ; preds = %if.end.i26
  %snda.i.i.i30 = getelementptr inbounds %struct.__RV_pmd, ptr %new_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i30, align 8, !tbaa !16
  %cmp.i.i.i.i31 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i31, label %__RV_pmd_free.exit.i36, label %if.end.i.i.i.i32

if.end.i.i.i.i32:                                 ; preds = %if.end.i.i.i29
  %count.i.i.i.i33 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i33, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i41 [
    i64 0, label %__RV_pmd_free.exit.i36
    i64 1, label %__RV_stat_node_dec.exit.i.i.i34
  ]

if.else.i.i.i.i41:                                ; preds = %if.end.i.i.i.i32
  %dec.i.i.i.i42 = add i64 %18, -1
  store i64 %dec.i.i.i.i42, ptr %count.i.i.i.i33, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i36

__RV_stat_node_dec.exit.i.i.i34:                  ; preds = %if.end.i.i.i.i32
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i35 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i35, label %if.then4.i.i.i37, label %__RV_pmd_free.exit.i36

if.then4.i.i.i37:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i34
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %new_pmd, align 8, !tbaa !17
  %bound.i.i.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %new_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i38, align 8, !tbaa !18
  %call5.i.i.i39 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i40 = add i64 %23, 1
  store i64 %inc.i.i.i40, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i36

__RV_pmd_free.exit.i36:                           ; preds = %if.then4.i.i.i37, %__RV_stat_node_dec.exit.i.i.i34, %if.else.i.i.i.i41, %if.end.i.i.i.i32, %if.end.i.i.i29
  tail call void @free(ptr noundef nonnull %new_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit43

__RV_pmd_free_null_ptr.exit43:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i26, %__RV_pmd_free.exit.i36
  %call6 = tail call i32 @rename(ptr noundef %old_filename, ptr noundef %new_filename) #38
  ret i32 %call6
}

; Function Attrs: nofree nounwind
declare noundef i32 @rename(ptr nocapture noundef readonly, ptr nocapture noundef readonly) #1

; Function Attrs: nounwind uwtable
define dso_local void @_RV_rewind(ptr noundef %fp_pmd, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  tail call void @rewind(ptr noundef %fp)
  ret void
}

; Function Attrs: nofree nounwind
declare void @rewind(ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local void @_RV_setbuf(ptr noundef %fp_pmd, ptr noundef %buffer_pmd, ptr noundef %fp, ptr noundef %buffer, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not = icmp eq ptr %buffer, null
  br i1 %tobool.not, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %buffer_pmd, ptr noundef nonnull %buffer, i64 noundef 1, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i9 = icmp eq ptr %buffer_pmd, null
  br i1 %cmp.i9, label %__RV_pmd_free_null_ptr.exit27, label %if.end.i10

if.end.i10:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i11 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i11, align 8, !tbaa !14
  %cmp1.i12 = icmp eq i8 %8, 2
  br i1 %cmp1.i12, label %if.end.i.i.i13, label %__RV_pmd_free_null_ptr.exit27

if.end.i.i.i13:                                   ; preds = %if.end.i10
  %snda.i.i.i14 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i14, align 8, !tbaa !16
  %cmp.i.i.i.i15 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i15, label %__RV_pmd_free.exit.i20, label %if.end.i.i.i.i16

if.end.i.i.i.i16:                                 ; preds = %if.end.i.i.i13
  %count.i.i.i.i17 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i17, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i25 [
    i64 0, label %__RV_pmd_free.exit.i20
    i64 1, label %__RV_stat_node_dec.exit.i.i.i18
  ]

if.else.i.i.i.i25:                                ; preds = %if.end.i.i.i.i16
  %dec.i.i.i.i26 = add i64 %10, -1
  store i64 %dec.i.i.i.i26, ptr %count.i.i.i.i17, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i20

__RV_stat_node_dec.exit.i.i.i18:                  ; preds = %if.end.i.i.i.i16
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i19 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i19, label %if.then4.i.i.i21, label %__RV_pmd_free.exit.i20

if.then4.i.i.i21:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i18
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %buffer_pmd, align 8, !tbaa !17
  %bound.i.i.i22 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i22, align 8, !tbaa !18
  %call5.i.i.i23 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i24 = add i64 %15, 1
  store i64 %inc.i.i.i24, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i20

__RV_pmd_free.exit.i20:                           ; preds = %if.then4.i.i.i21, %__RV_stat_node_dec.exit.i.i.i18, %if.else.i.i.i.i25, %if.end.i.i.i.i16, %if.end.i.i.i13
  tail call void @free(ptr noundef nonnull %buffer_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit27

__RV_pmd_free_null_ptr.exit27:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i10, %__RV_pmd_free.exit.i20
  tail call void @setbuf(ptr noundef %fp, ptr noundef %buffer) #38
  ret void
}

; Function Attrs: nofree nounwind
declare void @setbuf(ptr nocapture noundef, ptr noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_setvbuf(ptr noundef %fp_pmd, ptr noundef %buffer_pmd, ptr noundef %fp, ptr noundef %buffer, i32 noundef %mode, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not = icmp eq ptr %buffer, null
  br i1 %tobool.not, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %buffer_pmd, ptr noundef nonnull %buffer, i64 noundef %size, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %b_line, i32 noundef %b_col, ptr noundef %b_name)
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %buffer_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %8, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %10, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %buffer_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %buffer_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %15, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %buffer_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call2 = tail call i32 @setvbuf(ptr noundef %fp, ptr noundef %buffer, i32 noundef %mode, i64 noundef %size) #38
  ret i32 %call2
}

; Function Attrs: nofree nounwind
declare noundef i32 @setvbuf(ptr nocapture noundef, ptr noundef, i32 noundef, i64 noundef) #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_tmpfile(ptr noundef %ret_pmd) local_unnamed_addr #0 {
entry:
  %call = tail call noalias ptr @tmpfile()
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %entry
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %call, i64 1
  %cmp.i6 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i6, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %snda.i.i7 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %8 = load ptr, ptr %snda.i.i7, align 8, !tbaa !16
  %cmp.i.i.i9 = icmp eq ptr %8, null
  br i1 %cmp.i.i.i9, label %__RV_pmd_dc_snda.exit.i12, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %9 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %9, label %if.else.i.i.i18 [
    i64 0, label %__RV_pmd_dc_snda.exit.i12
    i64 1, label %__RV_stat_node_dec.exit.i.i10
  ]

if.else.i.i.i18:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i19 = add i64 %9, -1
  store i64 %dec.i.i.i19, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i12

__RV_stat_node_dec.exit.i.i10:                    ; preds = %if.end.i.i27.i
  %10 = load i32, ptr %8, align 8, !tbaa !13
  %cmp7.i.not.i.i11 = icmp eq i32 %10, 4
  tail call void @free(ptr noundef nonnull %8) #38
  br i1 %cmp7.i.not.i.i11, label %if.then4.i.i14, label %__RV_pmd_dc_snda.exit.i12

if.then4.i.i14:                                   ; preds = %__RV_stat_node_dec.exit.i.i10
  %11 = load ptr, ptr @stderr, align 8, !tbaa !9
  %12 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i15 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %13 = load ptr, ptr %bound.i.i15, align 8, !tbaa !18
  %call5.i.i16 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.6, ptr noundef %12, ptr noundef %13) #37
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i17 = add i64 %14, 1
  store i64 %inc.i.i17, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i12

__RV_pmd_dc_snda.exit.i12:                        ; preds = %if.then4.i.i14, %__RV_stat_node_dec.exit.i.i10, %if.else.i.i.i18, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i12
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i12
  store ptr %call.i.i, ptr %snda.i.i7, align 8, !tbaa !16
  store ptr %call, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %15 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %15, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i13.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i13, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i13.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then
  ret ptr %call
}

; Function Attrs: nofree nounwind
declare noalias noundef ptr @tmpfile() #1

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_tmpnam(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %if.else10.critedge, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i34 = icmp eq i8 %0, 0
  br i1 %cmp.not.i34, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i36 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i35 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i35, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i36, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i35, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader
  %length.07.i.lcssa = phi i64 [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef nonnull %str, i64 noundef %length.07.i.lcssa, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call2 = tail call i32 @mkstemp(ptr noundef nonnull @_RV_tmpnam.temp_file) #38
  %call3 = tail call i32 @unlink(ptr noundef nonnull @_RV_tmpnam.temp_file) #38
  %call4 = tail call i32 @close(i32 noundef %call2) #38
  %call6 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %str, ptr noundef nonnull dereferenceable(1) @_RV_tmpnam.temp_file) #38
  br label %if.else10

if.else10.critedge:                               ; preds = %entry
  %call1.c = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef null, i64 noundef 1, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call2.c = tail call i32 @mkstemp(ptr noundef nonnull @_RV_tmpnam.temp_file) #38
  %call3.c = tail call i32 @unlink(ptr noundef nonnull @_RV_tmpnam.temp_file) #38
  %call4.c = tail call i32 @close(i32 noundef %call2.c) #38
  br label %if.else10

if.else10:                                        ; preds = %if.else10.critedge, %__RV_sstrlen.exit
  %ret.0 = phi ptr [ %str, %__RV_sstrlen.exit ], [ @_RV_tmpnam.temp_file, %if.else10.critedge ]
  %4 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %5 = load i8, ptr %ret.0, align 1, !tbaa !45
  %cmp.not.i2837 = icmp eq i8 %5, 0
  br i1 %cmp.not.i2837, label %__RV_sstrlen.exit33, label %while.body.i29

while.body.i29:                                   ; preds = %if.else10, %while.body.i29
  %str.addr.06.i2739 = phi ptr [ %incdec.ptr.i31, %while.body.i29 ], [ %ret.0, %if.else10 ]
  %length.07.i2638 = phi i32 [ %inc.i30, %while.body.i29 ], [ 0, %if.else10 ]
  %inc.i30 = add nuw nsw i32 %length.07.i2638, 1
  %incdec.ptr.i31 = getelementptr inbounds i8, ptr %str.addr.06.i2739, i64 1
  %6 = load i8, ptr %incdec.ptr.i31, align 1, !tbaa !45
  %cmp.not.i28 = icmp eq i8 %6, 0
  br i1 %cmp.not.i28, label %__RV_sstrlen.exit33.loopexit, label %while.body.i29

__RV_sstrlen.exit33.loopexit:                     ; preds = %while.body.i29
  %7 = zext i32 %inc.i30 to i64
  br label %__RV_sstrlen.exit33

__RV_sstrlen.exit33:                              ; preds = %__RV_sstrlen.exit33.loopexit, %if.else10
  %length.07.i26.lcssa = phi i64 [ 0, %if.else10 ], [ %7, %__RV_sstrlen.exit33.loopexit ]
  %add.ptr = getelementptr inbounds i8, ptr %ret.0, i64 %length.07.i26.lcssa
  %add.ptr12 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call13 = tail call ptr @__RV_pmd_set(ptr noundef %ret_pmd, ptr noundef %4, i32 noundef 0, ptr noundef nonnull %ret.0, ptr noundef nonnull %add.ptr12)
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit33
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit33, %if.end.i, %__RV_pmd_free.exit.i
  ret ptr %ret.0
}

declare i32 @mkstemp(ptr noundef) local_unnamed_addr #25

; Function Attrs: nofree nounwind
declare noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #1

declare i32 @close(i32 noundef) local_unnamed_addr #25

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias nocapture noundef readonly) #26

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_ungetc(ptr noundef %fp_pmd, i32 noundef %ch, ptr noundef %fp, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %call1 = tail call i32 @ungetc(i32 noundef %ch, ptr noundef %fp)
  ret i32 %call1
}

; Function Attrs: nofree nounwind
declare noundef i32 @ungetc(i32 noundef, ptr nocapture noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_vasprintf(ptr noundef %strp_pmd, ptr noundef %fmt_pmd, ptr noundef %ap_pmd, ptr noundef %strp, ptr noundef %fmt, ptr noundef %ap, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %strp_pmd, ptr noundef %strp, i64 noundef 8, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %tobool.not5.i = icmp eq ptr %fmt, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %fmt, align 1, !tbaa !45
  %cmp.not.i71 = icmp eq i8 %0, 0
  br i1 %cmp.not.i71, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i73 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %fmt, %land.rhs.i.preheader ]
  %length.07.i72 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i72, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i73, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %fmt_pmd, ptr noundef %fmt, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call3 = tail call ptr @__RV_check_dpv(ptr noundef %ap_pmd, ptr noundef %ap, i64 noundef 24, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name)
  %call4 = tail call i32 @vasprintf(ptr noundef %strp, ptr noundef %fmt, ptr noundef %ap) #38
  %2 = load ptr, ptr %strp, align 8, !tbaa !9
  %tobool.not5.i23 = icmp eq ptr %2, null
  br i1 %tobool.not5.i23, label %__RV_sstrlen.exit32, label %land.rhs.i24.preheader

land.rhs.i24.preheader:                           ; preds = %__RV_sstrlen.exit
  %3 = load i8, ptr %2, align 1, !tbaa !45
  %cmp.not.i2774 = icmp eq i8 %3, 0
  br i1 %cmp.not.i2774, label %__RV_sstrlen.exit32, label %while.body.i28

while.body.i28:                                   ; preds = %land.rhs.i24.preheader, %while.body.i28
  %str.addr.06.i2676 = phi ptr [ %incdec.ptr.i30, %while.body.i28 ], [ %2, %land.rhs.i24.preheader ]
  %length.07.i2575 = phi i32 [ %inc.i29, %while.body.i28 ], [ 0, %land.rhs.i24.preheader ]
  %inc.i29 = add nuw nsw i32 %length.07.i2575, 1
  %incdec.ptr.i30 = getelementptr inbounds i8, ptr %str.addr.06.i2676, i64 1
  %4 = load i8, ptr %incdec.ptr.i30, align 1, !tbaa !45
  %cmp.not.i27 = icmp eq i8 %4, 0
  br i1 %cmp.not.i27, label %__RV_sstrlen.exit32.loopexit, label %while.body.i28

__RV_sstrlen.exit32.loopexit:                     ; preds = %while.body.i28
  %5 = zext i32 %inc.i29 to i64
  br label %__RV_sstrlen.exit32

__RV_sstrlen.exit32:                              ; preds = %__RV_sstrlen.exit32.loopexit, %land.rhs.i24.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i31 = phi i64 [ 0, %__RV_sstrlen.exit ], [ 0, %land.rhs.i24.preheader ], [ %5, %__RV_sstrlen.exit32.loopexit ]
  %add.ptr = getelementptr inbounds i8, ptr %2, i64 %length.0.lcssa.i31
  %add.ptr6 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i.i, label %__RV_pmd_tbl_update_ns.exit, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_sstrlen.exit32
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 0, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_pmd_tbl_update_ns.exit

__RV_pmd_tbl_update_ns.exit:                      ; preds = %__RV_sstrlen.exit32, %if.end.i.i
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %strp, ptr noundef %call.i.i, ptr noundef %2, ptr noundef nonnull %add.ptr6)
  %cmp.i = icmp eq ptr %strp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_pmd_tbl_update_ns.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %strp_pmd, i64 0, i32 3
  %6 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %6, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %strp_pmd, i64 0, i32 2
  %7 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %7, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %7, i64 0, i32 1
  %8 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %8, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %8, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %9 = load i32, ptr %7, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %9, 4
  tail call void @free(ptr noundef nonnull %7) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %10 = load ptr, ptr @stderr, align 8, !tbaa !9
  %11 = load ptr, ptr %strp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %strp_pmd, i64 0, i32 1
  %12 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.6, ptr noundef %11, ptr noundef %12) #37
  %13 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %13, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %strp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_pmd_tbl_update_ns.exit, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i33 = icmp eq ptr %fmt_pmd, null
  br i1 %cmp.i33, label %__RV_pmd_free_null_ptr.exit51, label %if.end.i34

if.end.i34:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i35 = getelementptr inbounds %struct.__RV_pmd, ptr %fmt_pmd, i64 0, i32 3
  %14 = load i8, ptr %pmdflag.i35, align 8, !tbaa !14
  %cmp1.i36 = icmp eq i8 %14, 2
  br i1 %cmp1.i36, label %if.end.i.i.i37, label %__RV_pmd_free_null_ptr.exit51

if.end.i.i.i37:                                   ; preds = %if.end.i34
  %snda.i.i.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %fmt_pmd, i64 0, i32 2
  %15 = load ptr, ptr %snda.i.i.i38, align 8, !tbaa !16
  %cmp.i.i.i.i39 = icmp eq ptr %15, null
  br i1 %cmp.i.i.i.i39, label %__RV_pmd_free.exit.i44, label %if.end.i.i.i.i40

if.end.i.i.i.i40:                                 ; preds = %if.end.i.i.i37
  %count.i.i.i.i41 = getelementptr inbounds %struct.__RV_stat_node, ptr %15, i64 0, i32 1
  %16 = load i64, ptr %count.i.i.i.i41, align 8, !tbaa !11
  switch i64 %16, label %if.else.i.i.i.i49 [
    i64 0, label %__RV_pmd_free.exit.i44
    i64 1, label %__RV_stat_node_dec.exit.i.i.i42
  ]

if.else.i.i.i.i49:                                ; preds = %if.end.i.i.i.i40
  %dec.i.i.i.i50 = add i64 %16, -1
  store i64 %dec.i.i.i.i50, ptr %count.i.i.i.i41, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i44

__RV_stat_node_dec.exit.i.i.i42:                  ; preds = %if.end.i.i.i.i40
  %17 = load i32, ptr %15, align 8, !tbaa !13
  %cmp7.i.not.i.i.i43 = icmp eq i32 %17, 4
  tail call void @free(ptr noundef nonnull %15) #38
  br i1 %cmp7.i.not.i.i.i43, label %if.then4.i.i.i45, label %__RV_pmd_free.exit.i44

if.then4.i.i.i45:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i42
  %18 = load ptr, ptr @stderr, align 8, !tbaa !9
  %19 = load ptr, ptr %fmt_pmd, align 8, !tbaa !17
  %bound.i.i.i46 = getelementptr inbounds %struct.__RV_pmd, ptr %fmt_pmd, i64 0, i32 1
  %20 = load ptr, ptr %bound.i.i.i46, align 8, !tbaa !18
  %call5.i.i.i47 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef nonnull @.str.6, ptr noundef %19, ptr noundef %20) #37
  %21 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i48 = add i64 %21, 1
  store i64 %inc.i.i.i48, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i44

__RV_pmd_free.exit.i44:                           ; preds = %if.then4.i.i.i45, %__RV_stat_node_dec.exit.i.i.i42, %if.else.i.i.i.i49, %if.end.i.i.i.i40, %if.end.i.i.i37
  tail call void @free(ptr noundef nonnull %fmt_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit51

__RV_pmd_free_null_ptr.exit51:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i34, %__RV_pmd_free.exit.i44
  %cmp.i52 = icmp eq ptr %ap_pmd, null
  br i1 %cmp.i52, label %__RV_pmd_free_null_ptr.exit70, label %if.end.i53

if.end.i53:                                       ; preds = %__RV_pmd_free_null_ptr.exit51
  %pmdflag.i54 = getelementptr inbounds %struct.__RV_pmd, ptr %ap_pmd, i64 0, i32 3
  %22 = load i8, ptr %pmdflag.i54, align 8, !tbaa !14
  %cmp1.i55 = icmp eq i8 %22, 2
  br i1 %cmp1.i55, label %if.end.i.i.i56, label %__RV_pmd_free_null_ptr.exit70

if.end.i.i.i56:                                   ; preds = %if.end.i53
  %snda.i.i.i57 = getelementptr inbounds %struct.__RV_pmd, ptr %ap_pmd, i64 0, i32 2
  %23 = load ptr, ptr %snda.i.i.i57, align 8, !tbaa !16
  %cmp.i.i.i.i58 = icmp eq ptr %23, null
  br i1 %cmp.i.i.i.i58, label %__RV_pmd_free.exit.i63, label %if.end.i.i.i.i59

if.end.i.i.i.i59:                                 ; preds = %if.end.i.i.i56
  %count.i.i.i.i60 = getelementptr inbounds %struct.__RV_stat_node, ptr %23, i64 0, i32 1
  %24 = load i64, ptr %count.i.i.i.i60, align 8, !tbaa !11
  switch i64 %24, label %if.else.i.i.i.i68 [
    i64 0, label %__RV_pmd_free.exit.i63
    i64 1, label %__RV_stat_node_dec.exit.i.i.i61
  ]

if.else.i.i.i.i68:                                ; preds = %if.end.i.i.i.i59
  %dec.i.i.i.i69 = add i64 %24, -1
  store i64 %dec.i.i.i.i69, ptr %count.i.i.i.i60, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i63

__RV_stat_node_dec.exit.i.i.i61:                  ; preds = %if.end.i.i.i.i59
  %25 = load i32, ptr %23, align 8, !tbaa !13
  %cmp7.i.not.i.i.i62 = icmp eq i32 %25, 4
  tail call void @free(ptr noundef nonnull %23) #38
  br i1 %cmp7.i.not.i.i.i62, label %if.then4.i.i.i64, label %__RV_pmd_free.exit.i63

if.then4.i.i.i64:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i61
  %26 = load ptr, ptr @stderr, align 8, !tbaa !9
  %27 = load ptr, ptr %ap_pmd, align 8, !tbaa !17
  %bound.i.i.i65 = getelementptr inbounds %struct.__RV_pmd, ptr %ap_pmd, i64 0, i32 1
  %28 = load ptr, ptr %bound.i.i.i65, align 8, !tbaa !18
  %call5.i.i.i66 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef nonnull @.str.6, ptr noundef %27, ptr noundef %28) #37
  %29 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i67 = add i64 %29, 1
  store i64 %inc.i.i.i67, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i63

__RV_pmd_free.exit.i63:                           ; preds = %if.then4.i.i.i64, %__RV_stat_node_dec.exit.i.i.i61, %if.else.i.i.i.i68, %if.end.i.i.i.i59, %if.end.i.i.i56
  tail call void @free(ptr noundef nonnull %ap_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit70

__RV_pmd_free_null_ptr.exit70:                    ; preds = %__RV_pmd_free_null_ptr.exit51, %if.end.i53, %__RV_pmd_free.exit.i63
  ret i32 %call4
}

declare i32 @vasprintf(ptr noundef, ptr noundef, ptr noundef) #25

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_vfprintf(ptr noundef %fp_pmd, ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %fp, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %r_line, i32 noundef %r_col, ptr noundef %r_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %fp_pmd, ptr noundef %fp, i64 noundef 216, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %tobool.not5.i = icmp eq ptr %format, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %format, align 1, !tbaa !45
  %cmp.not.i54 = icmp eq i8 %0, 0
  br i1 %cmp.not.i54, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i56 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %format, %land.rhs.i.preheader ]
  %length.07.i55 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i55, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i56, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i55, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %format_pmd, ptr noundef %format, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %r_line, i32 noundef %r_col, ptr noundef %r_name)
  %call3 = tail call ptr @__RV_check_dpv(ptr noundef %arg_pmd, ptr noundef %arg, i64 noundef 24, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name)
  %cmp.i = icmp eq ptr %fp_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %fp_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %fp_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %fp_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i16 = icmp eq ptr %format_pmd, null
  br i1 %cmp.i16, label %__RV_pmd_free_null_ptr.exit34, label %if.end.i17

if.end.i17:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i18 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i18, align 8, !tbaa !14
  %cmp1.i19 = icmp eq i8 %12, 2
  br i1 %cmp1.i19, label %if.end.i.i.i20, label %__RV_pmd_free_null_ptr.exit34

if.end.i.i.i20:                                   ; preds = %if.end.i17
  %snda.i.i.i21 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i21, align 8, !tbaa !16
  %cmp.i.i.i.i22 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i22, label %__RV_pmd_free.exit.i27, label %if.end.i.i.i.i23

if.end.i.i.i.i23:                                 ; preds = %if.end.i.i.i20
  %count.i.i.i.i24 = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i24, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i32 [
    i64 0, label %__RV_pmd_free.exit.i27
    i64 1, label %__RV_stat_node_dec.exit.i.i.i25
  ]

if.else.i.i.i.i32:                                ; preds = %if.end.i.i.i.i23
  %dec.i.i.i.i33 = add i64 %14, -1
  store i64 %dec.i.i.i.i33, ptr %count.i.i.i.i24, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i27

__RV_stat_node_dec.exit.i.i.i25:                  ; preds = %if.end.i.i.i.i23
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i26 = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i26, label %if.then4.i.i.i28, label %__RV_pmd_free.exit.i27

if.then4.i.i.i28:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i25
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %format_pmd, align 8, !tbaa !17
  %bound.i.i.i29 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i29, align 8, !tbaa !18
  %call5.i.i.i30 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i31 = add i64 %19, 1
  store i64 %inc.i.i.i31, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i27

__RV_pmd_free.exit.i27:                           ; preds = %if.then4.i.i.i28, %__RV_stat_node_dec.exit.i.i.i25, %if.else.i.i.i.i32, %if.end.i.i.i.i23, %if.end.i.i.i20
  tail call void @free(ptr noundef nonnull %format_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit34

__RV_pmd_free_null_ptr.exit34:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i17, %__RV_pmd_free.exit.i27
  %cmp.i35 = icmp eq ptr %arg_pmd, null
  br i1 %cmp.i35, label %__RV_pmd_free_null_ptr.exit53, label %if.end.i36

if.end.i36:                                       ; preds = %__RV_pmd_free_null_ptr.exit34
  %pmdflag.i37 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i37, align 8, !tbaa !14
  %cmp1.i38 = icmp eq i8 %20, 2
  br i1 %cmp1.i38, label %if.end.i.i.i39, label %__RV_pmd_free_null_ptr.exit53

if.end.i.i.i39:                                   ; preds = %if.end.i36
  %snda.i.i.i40 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i.i40, align 8, !tbaa !16
  %cmp.i.i.i.i41 = icmp eq ptr %21, null
  br i1 %cmp.i.i.i.i41, label %__RV_pmd_free.exit.i46, label %if.end.i.i.i.i42

if.end.i.i.i.i42:                                 ; preds = %if.end.i.i.i39
  %count.i.i.i.i43 = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i.i43, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i.i51 [
    i64 0, label %__RV_pmd_free.exit.i46
    i64 1, label %__RV_stat_node_dec.exit.i.i.i44
  ]

if.else.i.i.i.i51:                                ; preds = %if.end.i.i.i.i42
  %dec.i.i.i.i52 = add i64 %22, -1
  store i64 %dec.i.i.i.i52, ptr %count.i.i.i.i43, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i46

__RV_stat_node_dec.exit.i.i.i44:                  ; preds = %if.end.i.i.i.i42
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i.i45 = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i.i45, label %if.then4.i.i.i47, label %__RV_pmd_free.exit.i46

if.then4.i.i.i47:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i44
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %arg_pmd, align 8, !tbaa !17
  %bound.i.i.i48 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i.i48, align 8, !tbaa !18
  %call5.i.i.i49 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i50 = add i64 %27, 1
  store i64 %inc.i.i.i50, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i46

__RV_pmd_free.exit.i46:                           ; preds = %if.then4.i.i.i47, %__RV_stat_node_dec.exit.i.i.i44, %if.else.i.i.i.i51, %if.end.i.i.i.i42, %if.end.i.i.i39
  tail call void @free(ptr noundef nonnull %arg_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit53

__RV_pmd_free_null_ptr.exit53:                    ; preds = %__RV_pmd_free_null_ptr.exit34, %if.end.i36, %__RV_pmd_free.exit.i46
  %call4 = tail call i32 @vfprintf(ptr noundef %fp, ptr noundef %format, ptr noundef %arg)
  ret i32 %call4
}

; Function Attrs: nofree nounwind
declare noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_vprintf(ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %format, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %format, align 1, !tbaa !45
  %cmp.not.i30 = icmp eq i8 %0, 0
  br i1 %cmp.not.i30, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i32 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %format, %land.rhs.i.preheader ]
  %length.07.i31 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i31, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i32, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i31, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %format_pmd, ptr noundef %format, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %arg_pmd, ptr noundef %arg, i64 noundef 24, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name)
  %cmp.i = icmp eq ptr %format_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %format_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %format_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %arg_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %12, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %14, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %arg_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %19, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %arg_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %20 = load ptr, ptr @stdout, align 8, !tbaa !9, !noalias !54
  %call.i = tail call i32 @vfprintf(ptr noundef %20, ptr noundef %format, ptr noundef %arg)
  ret i32 %call.i
}

; Function Attrs: inlinehint nounwind uwtable
declare i32 @vprintf(ptr noalias noundef, ptr noundef) #9

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_vsprintf(ptr noundef %str_pmd, ptr noundef %format_pmd, ptr noundef %arg_pmd, ptr noundef %str, ptr noundef %format, ptr noundef %arg, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name) local_unnamed_addr #0 {
entry:
  %buffer = alloca [8192 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 8192, ptr nonnull %buffer) #38
  %tobool.not5.i = icmp eq ptr %format, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %format, align 1, !tbaa !45
  %cmp.not.i69 = icmp eq i8 %0, 0
  br i1 %cmp.not.i69, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i71 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %format, %land.rhs.i.preheader ]
  %length.07.i70 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i70, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i71, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i70, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %format_pmd, ptr noundef %format, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %f_line, i32 noundef %f_col, ptr noundef %f_name)
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %arg_pmd, ptr noundef %arg, i64 noundef 24, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %a_line, i32 noundef %a_col, ptr noundef %a_name)
  %call3 = call i32 @vsprintf(ptr noundef nonnull %buffer, ptr noundef %format, ptr noundef %arg) #38
  %4 = load i8, ptr %buffer, align 16, !tbaa !45
  %cmp.not.i2572 = icmp eq i8 %4, 0
  br i1 %cmp.not.i2572, label %__RV_sstrlen.exit30, label %while.body.i26

while.body.i26:                                   ; preds = %__RV_sstrlen.exit, %while.body.i26
  %str.addr.06.i2474 = phi ptr [ %incdec.ptr.i28, %while.body.i26 ], [ %buffer, %__RV_sstrlen.exit ]
  %length.07.i2373 = phi i32 [ %inc.i27, %while.body.i26 ], [ 0, %__RV_sstrlen.exit ]
  %inc.i27 = add nuw nsw i32 %length.07.i2373, 1
  %incdec.ptr.i28 = getelementptr inbounds i8, ptr %str.addr.06.i2474, i64 1
  %5 = load i8, ptr %incdec.ptr.i28, align 1, !tbaa !45
  %cmp.not.i25 = icmp eq i8 %5, 0
  br i1 %cmp.not.i25, label %__RV_sstrlen.exit30.loopexit, label %while.body.i26

__RV_sstrlen.exit30.loopexit:                     ; preds = %while.body.i26
  %6 = add nuw nsw i32 %length.07.i2373, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit30

__RV_sstrlen.exit30:                              ; preds = %__RV_sstrlen.exit30.loopexit, %__RV_sstrlen.exit
  %length.07.i23.lcssa = phi i64 [ 1, %__RV_sstrlen.exit ], [ %7, %__RV_sstrlen.exit30.loopexit ]
  %call8 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.07.i23.lcssa, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call10 = call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %str, ptr noundef nonnull dereferenceable(1) %buffer) #38
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit30
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit30, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i31 = icmp eq ptr %format_pmd, null
  br i1 %cmp.i31, label %__RV_pmd_free_null_ptr.exit49, label %if.end.i32

if.end.i32:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i33 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i33, align 8, !tbaa !14
  %cmp1.i34 = icmp eq i8 %16, 2
  br i1 %cmp1.i34, label %if.end.i.i.i35, label %__RV_pmd_free_null_ptr.exit49

if.end.i.i.i35:                                   ; preds = %if.end.i32
  %snda.i.i.i36 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i36, align 8, !tbaa !16
  %cmp.i.i.i.i37 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i37, label %__RV_pmd_free.exit.i42, label %if.end.i.i.i.i38

if.end.i.i.i.i38:                                 ; preds = %if.end.i.i.i35
  %count.i.i.i.i39 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i39, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i47 [
    i64 0, label %__RV_pmd_free.exit.i42
    i64 1, label %__RV_stat_node_dec.exit.i.i.i40
  ]

if.else.i.i.i.i47:                                ; preds = %if.end.i.i.i.i38
  %dec.i.i.i.i48 = add i64 %18, -1
  store i64 %dec.i.i.i.i48, ptr %count.i.i.i.i39, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i42

__RV_stat_node_dec.exit.i.i.i40:                  ; preds = %if.end.i.i.i.i38
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i41 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i41, label %if.then4.i.i.i43, label %__RV_pmd_free.exit.i42

if.then4.i.i.i43:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i40
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %format_pmd, align 8, !tbaa !17
  %bound.i.i.i44 = getelementptr inbounds %struct.__RV_pmd, ptr %format_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i44, align 8, !tbaa !18
  %call5.i.i.i45 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i46 = add i64 %23, 1
  store i64 %inc.i.i.i46, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i42

__RV_pmd_free.exit.i42:                           ; preds = %if.then4.i.i.i43, %__RV_stat_node_dec.exit.i.i.i40, %if.else.i.i.i.i47, %if.end.i.i.i.i38, %if.end.i.i.i35
  tail call void @free(ptr noundef nonnull %format_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit49

__RV_pmd_free_null_ptr.exit49:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i32, %__RV_pmd_free.exit.i42
  %cmp.i50 = icmp eq ptr %arg_pmd, null
  br i1 %cmp.i50, label %__RV_pmd_free_null_ptr.exit68, label %if.end.i51

if.end.i51:                                       ; preds = %__RV_pmd_free_null_ptr.exit49
  %pmdflag.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 3
  %24 = load i8, ptr %pmdflag.i52, align 8, !tbaa !14
  %cmp1.i53 = icmp eq i8 %24, 2
  br i1 %cmp1.i53, label %if.end.i.i.i54, label %__RV_pmd_free_null_ptr.exit68

if.end.i.i.i54:                                   ; preds = %if.end.i51
  %snda.i.i.i55 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 2
  %25 = load ptr, ptr %snda.i.i.i55, align 8, !tbaa !16
  %cmp.i.i.i.i56 = icmp eq ptr %25, null
  br i1 %cmp.i.i.i.i56, label %__RV_pmd_free.exit.i61, label %if.end.i.i.i.i57

if.end.i.i.i.i57:                                 ; preds = %if.end.i.i.i54
  %count.i.i.i.i58 = getelementptr inbounds %struct.__RV_stat_node, ptr %25, i64 0, i32 1
  %26 = load i64, ptr %count.i.i.i.i58, align 8, !tbaa !11
  switch i64 %26, label %if.else.i.i.i.i66 [
    i64 0, label %__RV_pmd_free.exit.i61
    i64 1, label %__RV_stat_node_dec.exit.i.i.i59
  ]

if.else.i.i.i.i66:                                ; preds = %if.end.i.i.i.i57
  %dec.i.i.i.i67 = add i64 %26, -1
  store i64 %dec.i.i.i.i67, ptr %count.i.i.i.i58, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i61

__RV_stat_node_dec.exit.i.i.i59:                  ; preds = %if.end.i.i.i.i57
  %27 = load i32, ptr %25, align 8, !tbaa !13
  %cmp7.i.not.i.i.i60 = icmp eq i32 %27, 4
  tail call void @free(ptr noundef nonnull %25) #38
  br i1 %cmp7.i.not.i.i.i60, label %if.then4.i.i.i62, label %__RV_pmd_free.exit.i61

if.then4.i.i.i62:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i59
  %28 = load ptr, ptr @stderr, align 8, !tbaa !9
  %29 = load ptr, ptr %arg_pmd, align 8, !tbaa !17
  %bound.i.i.i63 = getelementptr inbounds %struct.__RV_pmd, ptr %arg_pmd, i64 0, i32 1
  %30 = load ptr, ptr %bound.i.i.i63, align 8, !tbaa !18
  %call5.i.i.i64 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %28, ptr noundef nonnull @.str.6, ptr noundef %29, ptr noundef %30) #37
  %31 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i65 = add i64 %31, 1
  store i64 %inc.i.i.i65, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i61

__RV_pmd_free.exit.i61:                           ; preds = %if.then4.i.i.i62, %__RV_stat_node_dec.exit.i.i.i59, %if.else.i.i.i.i66, %if.end.i.i.i.i57, %if.end.i.i.i54
  tail call void @free(ptr noundef nonnull %arg_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit68

__RV_pmd_free_null_ptr.exit68:                    ; preds = %__RV_pmd_free_null_ptr.exit49, %if.end.i51, %__RV_pmd_free.exit.i61
  call void @llvm.lifetime.end.p0(i64 8192, ptr nonnull %buffer) #38
  ret i32 %call3
}

; Function Attrs: nofree nounwind
declare noundef i32 @vsprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) #1

; Function Attrs: nounwind uwtable
define dso_local void @__RV_stdio_init_code() local_unnamed_addr #0 {
entry:
  %0 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %1 = load ptr, ptr @stdin, align 8, !tbaa !9
  %add.ptr = getelementptr inbounds %struct._IO_FILE, ptr %1, i64 1
  %call = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stdin, ptr noundef %0, ptr noundef %1, ptr noundef nonnull %add.ptr)
  %2 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %3 = load ptr, ptr @stdout, align 8, !tbaa !9
  %add.ptr1 = getelementptr inbounds %struct._IO_FILE, ptr %3, i64 1
  %call2 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stdout, ptr noundef %2, ptr noundef %3, ptr noundef nonnull %add.ptr1)
  %4 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %add.ptr3 = getelementptr inbounds %struct._IO_FILE, ptr %5, i64 1
  %call4 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stderr, ptr noundef %4, ptr noundef %5, ptr noundef nonnull %add.ptr3)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @__RV_stdio_clear_code() local_unnamed_addr #0 {
entry:
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stdin)
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stdout)
  tail call void @__RV_pmd_tbl_remove(ptr noundef nonnull @stderr)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @_RV_bcopy(ptr noundef %src_pmd, ptr noundef %dest_pmd, ptr noundef %src, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %cmp = icmp ult ptr %dest, %src
  %cmp2 = icmp ne i64 %n, 0
  %or.cond = and i1 %cmp, %cmp2
  br i1 %or.cond, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %0 = ptrtoint ptr %src to i64
  %and = and i64 %0, -8
  %1 = inttoptr i64 %and to ptr
  %add.ptr = getelementptr inbounds i8, ptr %src, i64 %n
  %cmp3131 = icmp ugt ptr %add.ptr, %1
  br i1 %cmp3131, label %for.body, label %if.end35

for.body:                                         ; preds = %if.then, %for.inc
  %p.0132 = phi ptr [ %add.ptr11, %for.inc ], [ %1, %if.then ]
  %cmp4 = icmp ult ptr %p.0132, %src
  br i1 %cmp4, label %for.inc, label %if.end

if.end:                                           ; preds = %for.body
  %2 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %if.end
  %call.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %if.end
  %3 = phi ptr [ %2, %if.end ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %4 = ptrtoint ptr %p.0132 to i64
  %shr.i.i.i = lshr i64 %4, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %3, i64 %and.i.i.i
  %5 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i, label %for.inc, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %4, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 3
  %6 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %6, 0
  br i1 %cmp2.i.i, label %for.inc, label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %if.end.i.i
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i
  %sub.ptr.sub = sub i64 %4, %0
  %add.ptr8 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 2
  %7 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %8 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 1
  %9 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr8, ptr noundef %7, ptr noundef %8, ptr noundef %9)
  br label %for.inc

for.inc:                                          ; preds = %if.end.i.i, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_update_pmd.exit, %for.body
  %add.ptr11 = getelementptr inbounds i8, ptr %p.0132, i64 8
  %cmp3 = icmp ult ptr %add.ptr11, %add.ptr
  br i1 %cmp3, label %for.body, label %if.end35, !llvm.loop !57

if.else:                                          ; preds = %entry
  %cmp12 = icmp ugt ptr %dest, %src
  %or.cond36 = and i1 %cmp12, %cmp2
  br i1 %or.cond36, label %if.then15, label %if.end35

if.then15:                                        ; preds = %if.else
  %add.ptr16 = getelementptr inbounds i8, ptr %src, i64 %n
  %add.ptr17 = getelementptr inbounds i8, ptr %add.ptr16, i64 -1
  %10 = ptrtoint ptr %add.ptr17 to i64
  %and18 = and i64 %10, -8
  %11 = inttoptr i64 %and18 to ptr
  %cmp20.not129 = icmp ult ptr %11, %src
  br i1 %cmp20.not129, label %if.end35, label %for.body21.lr.ph

for.body21.lr.ph:                                 ; preds = %if.then15
  %sub.ptr.rhs.cast26 = ptrtoint ptr %src to i64
  %.pre134 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.body21

for.body21:                                       ; preds = %for.body21.lr.ph, %for.inc31
  %12 = phi ptr [ %.pre134, %for.body21.lr.ph ], [ %20, %for.inc31 ]
  %p.1130 = phi ptr [ %11, %for.body21.lr.ph ], [ %add.ptr32, %for.inc31 ]
  %cmp.i.i.i73 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i73, label %if.then.i.i.i87, label %__RV_trie_get_trie_pmd.exit.i74

if.then.i.i.i87:                                  ; preds = %for.body21
  %call.i.i.i.i88 = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i89 = icmp eq ptr %call.i.i.i.i88, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i89, label %if.else.i.i.i.i91, label %__RV_trie_create.exit.i.i.i90

if.else.i.i.i.i91:                                ; preds = %if.then.i.i.i87
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i90:                    ; preds = %if.then.i.i.i87
  store ptr %call.i.i.i.i88, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i74

__RV_trie_get_trie_pmd.exit.i74:                  ; preds = %__RV_trie_create.exit.i.i.i90, %for.body21
  %13 = phi ptr [ %12, %for.body21 ], [ %call.i.i.i.i88, %__RV_trie_create.exit.i.i.i90 ]
  %14 = ptrtoint ptr %p.1130 to i64
  %shr.i.i.i75 = lshr i64 %14, 25
  %and.i.i.i76 = and i64 %shr.i.i.i75, 8388607
  %arrayidx.i.i77 = getelementptr inbounds ptr, ptr %13, i64 %and.i.i.i76
  %15 = load ptr, ptr %arrayidx.i.i77, align 8, !tbaa !9
  %cmp.i.i78 = icmp eq ptr %15, null
  br i1 %cmp.i.i78, label %for.inc31, label %if.end.i.i79

if.end.i.i79:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i74
  %shr1.i.i.i80 = lshr i64 %14, 3
  %and2.i.i.i81 = and i64 %shr1.i.i.i80, 4194303
  %pmdflag.i.i82 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i81, i32 3
  %16 = load i8, ptr %pmdflag.i.i82, align 8, !tbaa !14
  %cmp2.i.i83 = icmp eq i8 %16, 0
  br i1 %cmp2.i.i83, label %for.inc31, label %__RV_pmd_tbl_update_pmd.exit101

__RV_pmd_tbl_update_pmd.exit101:                  ; preds = %if.end.i.i79
  %arrayidx1.i.i84 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i81
  %sub.ptr.sub27 = sub i64 %14, %sub.ptr.rhs.cast26
  %add.ptr28 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub27
  %snda.i95 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i81, i32 2
  %17 = load ptr, ptr %snda.i95, align 8, !tbaa !16
  %18 = load ptr, ptr %arrayidx1.i.i84, align 8, !tbaa !17
  %bound.i96 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i81, i32 1
  %19 = load ptr, ptr %bound.i96, align 8, !tbaa !18
  %call1.i97 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr28, ptr noundef %17, ptr noundef %18, ptr noundef %19)
  %.pre = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.inc31

for.inc31:                                        ; preds = %if.end.i.i79, %__RV_trie_get_trie_pmd.exit.i74, %__RV_pmd_tbl_update_pmd.exit101
  %20 = phi ptr [ %13, %if.end.i.i79 ], [ %13, %__RV_trie_get_trie_pmd.exit.i74 ], [ %.pre, %__RV_pmd_tbl_update_pmd.exit101 ]
  %add.ptr32 = getelementptr inbounds i8, ptr %p.1130, i64 -8
  %cmp20.not = icmp ult ptr %add.ptr32, %src
  br i1 %cmp20.not, label %if.end35, label %for.body21, !llvm.loop !58

if.end35:                                         ; preds = %for.inc31, %for.inc, %if.then15, %if.then, %if.else
  %cmp.i102 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i102, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end35
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %21 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %21, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %22 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %22, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %22, i64 0, i32 1
  %23 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %23, label %if.else.i.i.i.i103 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i103:                               ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %23, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %24 = load i32, ptr %22, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %24, 4
  tail call void @free(ptr noundef nonnull %22) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %25 = load ptr, ptr @stderr, align 8, !tbaa !9
  %26 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %27 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %25, ptr noundef nonnull @.str.6, ptr noundef %26, ptr noundef %27) #37
  %28 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %28, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i103, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end35, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i104 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i104, label %__RV_pmd_free_null_ptr.exit122, label %if.end.i105

if.end.i105:                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i106 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %29 = load i8, ptr %pmdflag.i106, align 8, !tbaa !14
  %cmp1.i107 = icmp eq i8 %29, 2
  br i1 %cmp1.i107, label %if.end.i.i.i108, label %__RV_pmd_free_null_ptr.exit122

if.end.i.i.i108:                                  ; preds = %if.end.i105
  %snda.i.i.i109 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %30 = load ptr, ptr %snda.i.i.i109, align 8, !tbaa !16
  %cmp.i.i.i.i110 = icmp eq ptr %30, null
  br i1 %cmp.i.i.i.i110, label %__RV_pmd_free.exit.i115, label %if.end.i.i.i.i111

if.end.i.i.i.i111:                                ; preds = %if.end.i.i.i108
  %count.i.i.i.i112 = getelementptr inbounds %struct.__RV_stat_node, ptr %30, i64 0, i32 1
  %31 = load i64, ptr %count.i.i.i.i112, align 8, !tbaa !11
  switch i64 %31, label %if.else.i.i.i.i120 [
    i64 0, label %__RV_pmd_free.exit.i115
    i64 1, label %__RV_stat_node_dec.exit.i.i.i113
  ]

if.else.i.i.i.i120:                               ; preds = %if.end.i.i.i.i111
  %dec.i.i.i.i121 = add i64 %31, -1
  store i64 %dec.i.i.i.i121, ptr %count.i.i.i.i112, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i115

__RV_stat_node_dec.exit.i.i.i113:                 ; preds = %if.end.i.i.i.i111
  %32 = load i32, ptr %30, align 8, !tbaa !13
  %cmp7.i.not.i.i.i114 = icmp eq i32 %32, 4
  tail call void @free(ptr noundef nonnull %30) #38
  br i1 %cmp7.i.not.i.i.i114, label %if.then4.i.i.i116, label %__RV_pmd_free.exit.i115

if.then4.i.i.i116:                                ; preds = %__RV_stat_node_dec.exit.i.i.i113
  %33 = load ptr, ptr @stderr, align 8, !tbaa !9
  %34 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i117 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %35 = load ptr, ptr %bound.i.i.i117, align 8, !tbaa !18
  %call5.i.i.i118 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %33, ptr noundef nonnull @.str.6, ptr noundef %34, ptr noundef %35) #37
  %36 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i119 = add i64 %36, 1
  store i64 %inc.i.i.i119, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i115

__RV_pmd_free.exit.i115:                          ; preds = %if.then4.i.i.i116, %__RV_stat_node_dec.exit.i.i.i113, %if.else.i.i.i.i120, %if.end.i.i.i.i111, %if.end.i.i.i108
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit122

__RV_pmd_free_null_ptr.exit122:                   ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i105, %__RV_pmd_free.exit.i115
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %dest, ptr align 1 %src, i64 %n, i1 false)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @_RV_bzero(ptr noundef %s_pmd, ptr noundef %s, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %s_pmd, ptr noundef %s, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %cmp.i = icmp eq ptr %s_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %s_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %s_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %s_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %s_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %s_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  tail call void @llvm.memset.p0.i64(ptr align 1 %s, i8 0, i64 %n, i1 false)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #27

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_memccpy(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef %dest, ptr noundef %src, i32 noundef %c, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %call2 = tail call ptr @memccpy(ptr noundef %dest, ptr noundef %src, i32 noundef %c, i64 noundef %n) #38
  %cmp = icmp eq ptr %call2, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %entry
  %call3 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i15 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i15, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i16, align 8, !tbaa !14
  %cmp1.i17 = icmp eq i8 %8, 2
  br i1 %cmp1.i17, label %if.end.i.i.i18, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i18:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i18
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i18
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i19 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i19, label %__RV_pmd_free_null_ptr.exit37, label %if.end.i20

if.end.i20:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i21 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i21, align 8, !tbaa !14
  %cmp1.i22 = icmp eq i8 %16, 2
  br i1 %cmp1.i22, label %if.end.i.i.i23, label %__RV_pmd_free_null_ptr.exit37

if.end.i.i.i23:                                   ; preds = %if.end.i20
  %snda.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i24, align 8, !tbaa !16
  %cmp.i.i.i.i25 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i25, label %__RV_pmd_free.exit.i30, label %if.end.i.i.i.i26

if.end.i.i.i.i26:                                 ; preds = %if.end.i.i.i23
  %count.i.i.i.i27 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i27, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i35 [
    i64 0, label %__RV_pmd_free.exit.i30
    i64 1, label %__RV_stat_node_dec.exit.i.i.i28
  ]

if.else.i.i.i.i35:                                ; preds = %if.end.i.i.i.i26
  %dec.i.i.i.i36 = add i64 %18, -1
  store i64 %dec.i.i.i.i36, ptr %count.i.i.i.i27, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i30

__RV_stat_node_dec.exit.i.i.i28:                  ; preds = %if.end.i.i.i.i26
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i29 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i29, label %if.then4.i.i.i31, label %__RV_pmd_free.exit.i30

if.then4.i.i.i31:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i28
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i32 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i32, align 8, !tbaa !18
  %call5.i.i.i33 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i34 = add i64 %23, 1
  store i64 %inc.i.i.i34, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i30

__RV_pmd_free.exit.i30:                           ; preds = %if.then4.i.i.i31, %__RV_stat_node_dec.exit.i.i.i28, %if.else.i.i.i.i35, %if.end.i.i.i.i26, %if.end.i.i.i23
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit37

__RV_pmd_free_null_ptr.exit37:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i20, %__RV_pmd_free.exit.i30
  ret ptr %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @memccpy(ptr noalias noundef writeonly, ptr noalias nocapture noundef readonly, i32 noundef, i64 noundef) local_unnamed_addr #26

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_memchr(ptr noundef %ret_pmd, ptr noundef %src_pmd, ptr noundef %src, i32 noundef %c, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @memchr(ptr noundef %src, i32 noundef %c, i64 noundef %n) #41
  %cmp = icmp eq ptr %call1, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %entry
  %call2 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %src_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i9 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i9, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i10 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i10, align 8, !tbaa !14
  %cmp1.i11 = icmp eq i8 %8, 2
  br i1 %cmp1.i11, label %if.end.i.i.i12, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i12:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i12
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i12
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  ret ptr %call1
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare ptr @memchr(ptr noundef, i32 noundef, i64 noundef) #28

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_memcmp(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %8, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %10, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %15, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call2 = tail call i32 @memcmp(ptr noundef %str1, ptr noundef %str2, i64 noundef %n) #41
  ret i32 %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @memcmp(ptr nocapture noundef, ptr nocapture noundef, i64 noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_memcpy(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dest, ptr align 1 %src, i64 %n, i1 false)
  %cmp = icmp ult ptr %dest, %src
  %cmp2 = icmp ne i64 %n, 0
  %or.cond = and i1 %cmp, %cmp2
  br i1 %or.cond, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %0 = ptrtoint ptr %src to i64
  %and = and i64 %0, -8
  %1 = inttoptr i64 %and to ptr
  %add.ptr = getelementptr inbounds i8, ptr %src, i64 %n
  %cmp3145 = icmp ugt ptr %add.ptr, %1
  br i1 %cmp3145, label %for.body, label %if.end35

for.body:                                         ; preds = %if.then, %for.inc
  %p.0146 = phi ptr [ %add.ptr11, %for.inc ], [ %1, %if.then ]
  %cmp4 = icmp ult ptr %p.0146, %src
  br i1 %cmp4, label %for.inc, label %if.end

if.end:                                           ; preds = %for.body
  %2 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %if.end
  %call.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %if.end
  %3 = phi ptr [ %2, %if.end ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %4 = ptrtoint ptr %p.0146 to i64
  %shr.i.i.i = lshr i64 %4, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %3, i64 %and.i.i.i
  %5 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i, label %for.inc, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %4, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 3
  %6 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %6, 0
  br i1 %cmp2.i.i, label %for.inc, label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %if.end.i.i
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i
  %sub.ptr.sub = sub i64 %4, %0
  %add.ptr8 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 2
  %7 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %8 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 1
  %9 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr8, ptr noundef %7, ptr noundef %8, ptr noundef %9)
  br label %for.inc

for.inc:                                          ; preds = %if.end.i.i, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_update_pmd.exit, %for.body
  %add.ptr11 = getelementptr inbounds i8, ptr %p.0146, i64 8
  %cmp3 = icmp ult ptr %add.ptr11, %add.ptr
  br i1 %cmp3, label %for.body, label %if.end35, !llvm.loop !59

if.else:                                          ; preds = %entry
  %cmp12 = icmp ugt ptr %dest, %src
  %or.cond41 = and i1 %cmp12, %cmp2
  br i1 %or.cond41, label %if.then15, label %if.end35

if.then15:                                        ; preds = %if.else
  %add.ptr16 = getelementptr inbounds i8, ptr %src, i64 %n
  %add.ptr17 = getelementptr inbounds i8, ptr %add.ptr16, i64 -1
  %10 = ptrtoint ptr %add.ptr17 to i64
  %and18 = and i64 %10, -8
  %11 = inttoptr i64 %and18 to ptr
  %cmp20.not143 = icmp ult ptr %11, %src
  br i1 %cmp20.not143, label %if.end35, label %for.body21.lr.ph

for.body21.lr.ph:                                 ; preds = %if.then15
  %sub.ptr.rhs.cast26 = ptrtoint ptr %src to i64
  %.pre148 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.body21

for.body21:                                       ; preds = %for.body21.lr.ph, %for.inc31
  %12 = phi ptr [ %.pre148, %for.body21.lr.ph ], [ %20, %for.inc31 ]
  %p.1144 = phi ptr [ %11, %for.body21.lr.ph ], [ %add.ptr32, %for.inc31 ]
  %cmp.i.i.i81 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i81, label %if.then.i.i.i95, label %__RV_trie_get_trie_pmd.exit.i82

if.then.i.i.i95:                                  ; preds = %for.body21
  %call.i.i.i.i96 = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i97 = icmp eq ptr %call.i.i.i.i96, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i97, label %if.else.i.i.i.i99, label %__RV_trie_create.exit.i.i.i98

if.else.i.i.i.i99:                                ; preds = %if.then.i.i.i95
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i98:                    ; preds = %if.then.i.i.i95
  store ptr %call.i.i.i.i96, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i82

__RV_trie_get_trie_pmd.exit.i82:                  ; preds = %__RV_trie_create.exit.i.i.i98, %for.body21
  %13 = phi ptr [ %12, %for.body21 ], [ %call.i.i.i.i96, %__RV_trie_create.exit.i.i.i98 ]
  %14 = ptrtoint ptr %p.1144 to i64
  %shr.i.i.i83 = lshr i64 %14, 25
  %and.i.i.i84 = and i64 %shr.i.i.i83, 8388607
  %arrayidx.i.i85 = getelementptr inbounds ptr, ptr %13, i64 %and.i.i.i84
  %15 = load ptr, ptr %arrayidx.i.i85, align 8, !tbaa !9
  %cmp.i.i86 = icmp eq ptr %15, null
  br i1 %cmp.i.i86, label %for.inc31, label %if.end.i.i87

if.end.i.i87:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i82
  %shr1.i.i.i88 = lshr i64 %14, 3
  %and2.i.i.i89 = and i64 %shr1.i.i.i88, 4194303
  %pmdflag.i.i90 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 3
  %16 = load i8, ptr %pmdflag.i.i90, align 8, !tbaa !14
  %cmp2.i.i91 = icmp eq i8 %16, 0
  br i1 %cmp2.i.i91, label %for.inc31, label %__RV_pmd_tbl_update_pmd.exit109

__RV_pmd_tbl_update_pmd.exit109:                  ; preds = %if.end.i.i87
  %arrayidx1.i.i92 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89
  %sub.ptr.sub27 = sub i64 %14, %sub.ptr.rhs.cast26
  %add.ptr28 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub27
  %snda.i103 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 2
  %17 = load ptr, ptr %snda.i103, align 8, !tbaa !16
  %18 = load ptr, ptr %arrayidx1.i.i92, align 8, !tbaa !17
  %bound.i104 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 1
  %19 = load ptr, ptr %bound.i104, align 8, !tbaa !18
  %call1.i105 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr28, ptr noundef %17, ptr noundef %18, ptr noundef %19)
  %.pre = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.inc31

for.inc31:                                        ; preds = %if.end.i.i87, %__RV_trie_get_trie_pmd.exit.i82, %__RV_pmd_tbl_update_pmd.exit109
  %20 = phi ptr [ %13, %if.end.i.i87 ], [ %13, %__RV_trie_get_trie_pmd.exit.i82 ], [ %.pre, %__RV_pmd_tbl_update_pmd.exit109 ]
  %add.ptr32 = getelementptr inbounds i8, ptr %p.1144, i64 -8
  %cmp20.not = icmp ult ptr %add.ptr32, %src
  br i1 %cmp20.not, label %if.end35, label %for.body21, !llvm.loop !60

if.end35:                                         ; preds = %for.inc31, %for.inc, %if.then15, %if.then, %if.else
  %cmp36 = icmp eq ptr %dest, null
  br i1 %cmp36, label %if.then37, label %if.else38

if.then37:                                        ; preds = %if.end35
  %cmp.i110 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i110, label %if.end40, label %if.end.i.i111

if.end.i.i111:                                    ; preds = %if.then37
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i112 = icmp eq ptr %21, null
  br i1 %cmp.i.i.i112, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i111
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %27, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i111
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %28 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %28, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end40

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end40

if.else38:                                        ; preds = %if.end35
  %call39 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end40

if.end40:                                         ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then37, %if.else38
  %cmp.i113 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i113, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end40
  %pmdflag.i114 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %29 = load i8, ptr %pmdflag.i114, align 8, !tbaa !14
  %cmp1.i115 = icmp eq i8 %29, 2
  br i1 %cmp1.i115, label %if.end.i.i.i116, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i116:                                  ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %30 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %30, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i116
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %30, i64 0, i32 1
  %31 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %31, label %if.else.i.i.i.i117 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i117:                               ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %31, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %32 = load i32, ptr %30, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %32, 4
  tail call void @free(ptr noundef nonnull %30) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %33 = load ptr, ptr @stderr, align 8, !tbaa !9
  %34 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %35 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %33, ptr noundef nonnull @.str.6, ptr noundef %34, ptr noundef %35) #37
  %36 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %36, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i117, %if.end.i.i.i.i, %if.end.i.i.i116
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end40, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i118 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i118, label %__RV_pmd_free_null_ptr.exit136, label %if.end.i119

if.end.i119:                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i120 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %37 = load i8, ptr %pmdflag.i120, align 8, !tbaa !14
  %cmp1.i121 = icmp eq i8 %37, 2
  br i1 %cmp1.i121, label %if.end.i.i.i122, label %__RV_pmd_free_null_ptr.exit136

if.end.i.i.i122:                                  ; preds = %if.end.i119
  %snda.i.i.i123 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %38 = load ptr, ptr %snda.i.i.i123, align 8, !tbaa !16
  %cmp.i.i.i.i124 = icmp eq ptr %38, null
  br i1 %cmp.i.i.i.i124, label %__RV_pmd_free.exit.i129, label %if.end.i.i.i.i125

if.end.i.i.i.i125:                                ; preds = %if.end.i.i.i122
  %count.i.i.i.i126 = getelementptr inbounds %struct.__RV_stat_node, ptr %38, i64 0, i32 1
  %39 = load i64, ptr %count.i.i.i.i126, align 8, !tbaa !11
  switch i64 %39, label %if.else.i.i.i.i134 [
    i64 0, label %__RV_pmd_free.exit.i129
    i64 1, label %__RV_stat_node_dec.exit.i.i.i127
  ]

if.else.i.i.i.i134:                               ; preds = %if.end.i.i.i.i125
  %dec.i.i.i.i135 = add i64 %39, -1
  store i64 %dec.i.i.i.i135, ptr %count.i.i.i.i126, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i129

__RV_stat_node_dec.exit.i.i.i127:                 ; preds = %if.end.i.i.i.i125
  %40 = load i32, ptr %38, align 8, !tbaa !13
  %cmp7.i.not.i.i.i128 = icmp eq i32 %40, 4
  tail call void @free(ptr noundef nonnull %38) #38
  br i1 %cmp7.i.not.i.i.i128, label %if.then4.i.i.i130, label %__RV_pmd_free.exit.i129

if.then4.i.i.i130:                                ; preds = %__RV_stat_node_dec.exit.i.i.i127
  %41 = load ptr, ptr @stderr, align 8, !tbaa !9
  %42 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i131 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %43 = load ptr, ptr %bound.i.i.i131, align 8, !tbaa !18
  %call5.i.i.i132 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef nonnull @.str.6, ptr noundef %42, ptr noundef %43) #37
  %44 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i133 = add i64 %44, 1
  store i64 %inc.i.i.i133, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i129

__RV_pmd_free.exit.i129:                          ; preds = %if.then4.i.i.i130, %__RV_stat_node_dec.exit.i.i.i127, %if.else.i.i.i.i134, %if.end.i.i.i.i125, %if.end.i.i.i122
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit136

__RV_pmd_free_null_ptr.exit136:                   ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i119, %__RV_pmd_free.exit.i129
  ret ptr %dest
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #29

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_memmove(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %dest, ptr align 1 %src, i64 %n, i1 false)
  %cmp = icmp ult ptr %dest, %src
  %cmp2 = icmp ne i64 %n, 0
  %or.cond = and i1 %cmp, %cmp2
  br i1 %or.cond, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %0 = ptrtoint ptr %src to i64
  %and = and i64 %0, -8
  %1 = inttoptr i64 %and to ptr
  %add.ptr = getelementptr inbounds i8, ptr %src, i64 %n
  %cmp3145 = icmp ugt ptr %add.ptr, %1
  br i1 %cmp3145, label %for.body, label %if.end35

for.body:                                         ; preds = %if.then, %for.inc
  %p.0146 = phi ptr [ %add.ptr11, %for.inc ], [ %1, %if.then ]
  %cmp4 = icmp ult ptr %p.0146, %src
  br i1 %cmp4, label %for.inc, label %if.end

if.end:                                           ; preds = %for.body
  %2 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %if.end
  %call.i.i.i.i = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %if.end
  %3 = phi ptr [ %2, %if.end ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %4 = ptrtoint ptr %p.0146 to i64
  %shr.i.i.i = lshr i64 %4, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %3, i64 %and.i.i.i
  %5 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i, label %for.inc, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %4, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 3
  %6 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %6, 0
  br i1 %cmp2.i.i, label %for.inc, label %__RV_pmd_tbl_update_pmd.exit

__RV_pmd_tbl_update_pmd.exit:                     ; preds = %if.end.i.i
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i
  %sub.ptr.sub = sub i64 %4, %0
  %add.ptr8 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub
  %snda.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 2
  %7 = load ptr, ptr %snda.i, align 8, !tbaa !16
  %8 = load ptr, ptr %arrayidx1.i.i, align 8, !tbaa !17
  %bound.i = getelementptr inbounds %struct.__RV_pmd, ptr %5, i64 %and2.i.i.i, i32 1
  %9 = load ptr, ptr %bound.i, align 8, !tbaa !18
  %call1.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef %add.ptr8, ptr noundef %7, ptr noundef %8, ptr noundef %9)
  br label %for.inc

for.inc:                                          ; preds = %if.end.i.i, %__RV_trie_get_trie_pmd.exit.i, %__RV_pmd_tbl_update_pmd.exit, %for.body
  %add.ptr11 = getelementptr inbounds i8, ptr %p.0146, i64 8
  %cmp3 = icmp ult ptr %add.ptr11, %add.ptr
  br i1 %cmp3, label %for.body, label %if.end35, !llvm.loop !61

if.else:                                          ; preds = %entry
  %cmp12 = icmp ugt ptr %dest, %src
  %or.cond41 = and i1 %cmp12, %cmp2
  br i1 %or.cond41, label %if.then15, label %if.end35

if.then15:                                        ; preds = %if.else
  %add.ptr16 = getelementptr inbounds i8, ptr %src, i64 %n
  %add.ptr17 = getelementptr inbounds i8, ptr %add.ptr16, i64 -1
  %10 = ptrtoint ptr %add.ptr17 to i64
  %and18 = and i64 %10, -8
  %11 = inttoptr i64 %and18 to ptr
  %cmp20.not143 = icmp ult ptr %11, %src
  br i1 %cmp20.not143, label %if.end35, label %for.body21.lr.ph

for.body21.lr.ph:                                 ; preds = %if.then15
  %sub.ptr.rhs.cast26 = ptrtoint ptr %src to i64
  %.pre148 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.body21

for.body21:                                       ; preds = %for.body21.lr.ph, %for.inc31
  %12 = phi ptr [ %.pre148, %for.body21.lr.ph ], [ %20, %for.inc31 ]
  %p.1144 = phi ptr [ %11, %for.body21.lr.ph ], [ %add.ptr32, %for.inc31 ]
  %cmp.i.i.i81 = icmp eq ptr %12, null
  br i1 %cmp.i.i.i81, label %if.then.i.i.i95, label %__RV_trie_get_trie_pmd.exit.i82

if.then.i.i.i95:                                  ; preds = %for.body21
  %call.i.i.i.i96 = tail call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i97 = icmp eq ptr %call.i.i.i.i96, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i97, label %if.else.i.i.i.i99, label %__RV_trie_create.exit.i.i.i98

if.else.i.i.i.i99:                                ; preds = %if.then.i.i.i95
  tail call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i98:                    ; preds = %if.then.i.i.i95
  store ptr %call.i.i.i.i96, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i82

__RV_trie_get_trie_pmd.exit.i82:                  ; preds = %__RV_trie_create.exit.i.i.i98, %for.body21
  %13 = phi ptr [ %12, %for.body21 ], [ %call.i.i.i.i96, %__RV_trie_create.exit.i.i.i98 ]
  %14 = ptrtoint ptr %p.1144 to i64
  %shr.i.i.i83 = lshr i64 %14, 25
  %and.i.i.i84 = and i64 %shr.i.i.i83, 8388607
  %arrayidx.i.i85 = getelementptr inbounds ptr, ptr %13, i64 %and.i.i.i84
  %15 = load ptr, ptr %arrayidx.i.i85, align 8, !tbaa !9
  %cmp.i.i86 = icmp eq ptr %15, null
  br i1 %cmp.i.i86, label %for.inc31, label %if.end.i.i87

if.end.i.i87:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i82
  %shr1.i.i.i88 = lshr i64 %14, 3
  %and2.i.i.i89 = and i64 %shr1.i.i.i88, 4194303
  %pmdflag.i.i90 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 3
  %16 = load i8, ptr %pmdflag.i.i90, align 8, !tbaa !14
  %cmp2.i.i91 = icmp eq i8 %16, 0
  br i1 %cmp2.i.i91, label %for.inc31, label %__RV_pmd_tbl_update_pmd.exit109

__RV_pmd_tbl_update_pmd.exit109:                  ; preds = %if.end.i.i87
  %arrayidx1.i.i92 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89
  %sub.ptr.sub27 = sub i64 %14, %sub.ptr.rhs.cast26
  %add.ptr28 = getelementptr inbounds i8, ptr %dest, i64 %sub.ptr.sub27
  %snda.i103 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 2
  %17 = load ptr, ptr %snda.i103, align 8, !tbaa !16
  %18 = load ptr, ptr %arrayidx1.i.i92, align 8, !tbaa !17
  %bound.i104 = getelementptr inbounds %struct.__RV_pmd, ptr %15, i64 %and2.i.i.i89, i32 1
  %19 = load ptr, ptr %bound.i104, align 8, !tbaa !18
  %call1.i105 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr28, ptr noundef %17, ptr noundef %18, ptr noundef %19)
  %.pre = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %for.inc31

for.inc31:                                        ; preds = %if.end.i.i87, %__RV_trie_get_trie_pmd.exit.i82, %__RV_pmd_tbl_update_pmd.exit109
  %20 = phi ptr [ %13, %if.end.i.i87 ], [ %13, %__RV_trie_get_trie_pmd.exit.i82 ], [ %.pre, %__RV_pmd_tbl_update_pmd.exit109 ]
  %add.ptr32 = getelementptr inbounds i8, ptr %p.1144, i64 -8
  %cmp20.not = icmp ult ptr %add.ptr32, %src
  br i1 %cmp20.not, label %if.end35, label %for.body21, !llvm.loop !62

if.end35:                                         ; preds = %for.inc31, %for.inc, %if.then15, %if.then, %if.else
  %cmp36 = icmp eq ptr %dest, null
  br i1 %cmp36, label %if.then37, label %if.else38

if.then37:                                        ; preds = %if.end35
  %cmp.i110 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i110, label %if.end40, label %if.end.i.i111

if.end.i.i111:                                    ; preds = %if.then37
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %21 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i112 = icmp eq ptr %21, null
  br i1 %cmp.i.i.i112, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i111
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %21, i64 0, i32 1
  %22 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %22, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %22, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %23 = load i32, ptr %21, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %23, 4
  tail call void @free(ptr noundef nonnull %21) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %24 = load ptr, ptr @stderr, align 8, !tbaa !9
  %25 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %26 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef nonnull @.str.6, ptr noundef %25, ptr noundef %26) #37
  %27 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %27, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i111
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %28 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %28, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end40

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end40

if.else38:                                        ; preds = %if.end35
  %call39 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end40

if.end40:                                         ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then37, %if.else38
  %cmp.i113 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i113, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end40
  %pmdflag.i114 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %29 = load i8, ptr %pmdflag.i114, align 8, !tbaa !14
  %cmp1.i115 = icmp eq i8 %29, 2
  br i1 %cmp1.i115, label %if.end.i.i.i116, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i116:                                  ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %30 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %30, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i116
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %30, i64 0, i32 1
  %31 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %31, label %if.else.i.i.i.i117 [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i117:                               ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %31, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %32 = load i32, ptr %30, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %32, 4
  tail call void @free(ptr noundef nonnull %30) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %33 = load ptr, ptr @stderr, align 8, !tbaa !9
  %34 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %35 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %33, ptr noundef nonnull @.str.6, ptr noundef %34, ptr noundef %35) #37
  %36 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %36, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i117, %if.end.i.i.i.i, %if.end.i.i.i116
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end40, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i118 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i118, label %__RV_pmd_free_null_ptr.exit136, label %if.end.i119

if.end.i119:                                      ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i120 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %37 = load i8, ptr %pmdflag.i120, align 8, !tbaa !14
  %cmp1.i121 = icmp eq i8 %37, 2
  br i1 %cmp1.i121, label %if.end.i.i.i122, label %__RV_pmd_free_null_ptr.exit136

if.end.i.i.i122:                                  ; preds = %if.end.i119
  %snda.i.i.i123 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %38 = load ptr, ptr %snda.i.i.i123, align 8, !tbaa !16
  %cmp.i.i.i.i124 = icmp eq ptr %38, null
  br i1 %cmp.i.i.i.i124, label %__RV_pmd_free.exit.i129, label %if.end.i.i.i.i125

if.end.i.i.i.i125:                                ; preds = %if.end.i.i.i122
  %count.i.i.i.i126 = getelementptr inbounds %struct.__RV_stat_node, ptr %38, i64 0, i32 1
  %39 = load i64, ptr %count.i.i.i.i126, align 8, !tbaa !11
  switch i64 %39, label %if.else.i.i.i.i134 [
    i64 0, label %__RV_pmd_free.exit.i129
    i64 1, label %__RV_stat_node_dec.exit.i.i.i127
  ]

if.else.i.i.i.i134:                               ; preds = %if.end.i.i.i.i125
  %dec.i.i.i.i135 = add i64 %39, -1
  store i64 %dec.i.i.i.i135, ptr %count.i.i.i.i126, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i129

__RV_stat_node_dec.exit.i.i.i127:                 ; preds = %if.end.i.i.i.i125
  %40 = load i32, ptr %38, align 8, !tbaa !13
  %cmp7.i.not.i.i.i128 = icmp eq i32 %40, 4
  tail call void @free(ptr noundef nonnull %38) #38
  br i1 %cmp7.i.not.i.i.i128, label %if.then4.i.i.i130, label %__RV_pmd_free.exit.i129

if.then4.i.i.i130:                                ; preds = %__RV_stat_node_dec.exit.i.i.i127
  %41 = load ptr, ptr @stderr, align 8, !tbaa !9
  %42 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i131 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %43 = load ptr, ptr %bound.i.i.i131, align 8, !tbaa !18
  %call5.i.i.i132 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef nonnull @.str.6, ptr noundef %42, ptr noundef %43) #37
  %44 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i133 = add i64 %44, 1
  store i64 %inc.i.i.i133, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i129

__RV_pmd_free.exit.i129:                          ; preds = %if.then4.i.i.i130, %__RV_stat_node_dec.exit.i.i.i127, %if.else.i.i.i.i134, %if.end.i.i.i.i125, %if.end.i.i.i122
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit136

__RV_pmd_free_null_ptr.exit136:                   ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i119, %__RV_pmd_free.exit.i129
  ret ptr %dest
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #29

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_memset(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef returned %str, i32 noundef %c, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %0 = trunc i32 %c to i8
  tail call void @llvm.memset.p0.i64(ptr align 1 %str, i8 %0, i64 %n, i1 false)
  %cmp = icmp eq ptr %str, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %7, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %entry
  %call1 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %str_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i8 = icmp eq ptr %str_pmd, null
  br i1 %cmp.i8, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i9 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %9 = load i8, ptr %pmdflag.i9, align 8, !tbaa !14
  %cmp1.i10 = icmp eq i8 %9, 2
  br i1 %cmp1.i10, label %if.end.i.i.i11, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i11:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %10 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %10, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i11
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %10, i64 0, i32 1
  %11 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %11, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %11, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %12 = load i32, ptr %10, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %12, 4
  tail call void @free(ptr noundef nonnull %10) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %13 = load ptr, ptr @stderr, align 8, !tbaa !9
  %14 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %15 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef nonnull @.str.6, ptr noundef %14, ptr noundef %15) #37
  %16 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %16, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i11
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  ret ptr %str
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_strcasecmp(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not63 = icmp eq i8 %0, 0
  br i1 %cmp.not63, label %for.end, label %land.rhs

land.rhs:                                         ; preds = %entry, %for.inc
  %1 = phi i8 [ %6, %for.inc ], [ %0, %entry ]
  %idxprom65 = phi i64 [ %idxprom, %for.inc ], [ 0, %entry ]
  %i.064 = phi i32 [ %inc, %for.inc ], [ 0, %entry ]
  %arrayidx3 = getelementptr inbounds i8, ptr %str2, i64 %idxprom65
  %2 = load i8, ptr %arrayidx3, align 1, !tbaa !45
  %cmp5.not = icmp eq i8 %2, 0
  br i1 %cmp5.not, label %for.end, label %for.body

for.body:                                         ; preds = %land.rhs
  %call = tail call ptr @__ctype_tolower_loc() #42
  %3 = load ptr, ptr %call, align 8, !tbaa !9
  %idxprom10 = sext i8 %1 to i64
  %arrayidx11 = getelementptr inbounds i32, ptr %3, i64 %idxprom10
  %4 = load i32, ptr %arrayidx11, align 4, !tbaa !63
  %idxprom17 = sext i8 %2 to i64
  %arrayidx18 = getelementptr inbounds i32, ptr %3, i64 %idxprom17
  %5 = load i32, ptr %arrayidx18, align 4, !tbaa !63
  %cmp20.not = icmp eq i32 %4, %5
  br i1 %cmp20.not, label %for.inc, label %for.end

for.inc:                                          ; preds = %for.body
  %inc = add i32 %i.064, 1
  %idxprom = zext i32 %inc to i64
  %arrayidx = getelementptr inbounds i8, ptr %str1, i64 %idxprom
  %6 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp.not = icmp eq i8 %6, 0
  br i1 %cmp.not, label %for.end, label %land.rhs, !llvm.loop !65

for.end:                                          ; preds = %land.rhs, %for.body, %for.inc, %entry
  %i.0.lcssa = phi i32 [ 0, %entry ], [ %inc, %for.inc ], [ %i.064, %for.body ], [ %i.064, %land.rhs ]
  %add = add i32 %i.0.lcssa, 1
  %conv22 = zext i32 %add to i64
  %call23 = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef nonnull %str1, i64 noundef %conv22, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %call26 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %conv22, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %for.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %8 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %8, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %9 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %9, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %9, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %10 = load i32, ptr %8, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %10, 4
  tail call void @free(ptr noundef nonnull %8) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %11 = load ptr, ptr @stderr, align 8, !tbaa !9
  %12 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %13 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.6, ptr noundef %12, ptr noundef %13) #37
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %14, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %for.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i44 = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i44, label %__RV_pmd_free_null_ptr.exit62, label %if.end.i45

if.end.i45:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i46 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %15 = load i8, ptr %pmdflag.i46, align 8, !tbaa !14
  %cmp1.i47 = icmp eq i8 %15, 2
  br i1 %cmp1.i47, label %if.end.i.i.i48, label %__RV_pmd_free_null_ptr.exit62

if.end.i.i.i48:                                   ; preds = %if.end.i45
  %snda.i.i.i49 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %16 = load ptr, ptr %snda.i.i.i49, align 8, !tbaa !16
  %cmp.i.i.i.i50 = icmp eq ptr %16, null
  br i1 %cmp.i.i.i.i50, label %__RV_pmd_free.exit.i55, label %if.end.i.i.i.i51

if.end.i.i.i.i51:                                 ; preds = %if.end.i.i.i48
  %count.i.i.i.i52 = getelementptr inbounds %struct.__RV_stat_node, ptr %16, i64 0, i32 1
  %17 = load i64, ptr %count.i.i.i.i52, align 8, !tbaa !11
  switch i64 %17, label %if.else.i.i.i.i60 [
    i64 0, label %__RV_pmd_free.exit.i55
    i64 1, label %__RV_stat_node_dec.exit.i.i.i53
  ]

if.else.i.i.i.i60:                                ; preds = %if.end.i.i.i.i51
  %dec.i.i.i.i61 = add i64 %17, -1
  store i64 %dec.i.i.i.i61, ptr %count.i.i.i.i52, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i55

__RV_stat_node_dec.exit.i.i.i53:                  ; preds = %if.end.i.i.i.i51
  %18 = load i32, ptr %16, align 8, !tbaa !13
  %cmp7.i.not.i.i.i54 = icmp eq i32 %18, 4
  tail call void @free(ptr noundef nonnull %16) #38
  br i1 %cmp7.i.not.i.i.i54, label %if.then4.i.i.i56, label %__RV_pmd_free.exit.i55

if.then4.i.i.i56:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i53
  %19 = load ptr, ptr @stderr, align 8, !tbaa !9
  %20 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i57 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %21 = load ptr, ptr %bound.i.i.i57, align 8, !tbaa !18
  %call5.i.i.i58 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %19, ptr noundef nonnull @.str.6, ptr noundef %20, ptr noundef %21) #37
  %22 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i59 = add i64 %22, 1
  store i64 %inc.i.i.i59, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i55

__RV_pmd_free.exit.i55:                           ; preds = %if.then4.i.i.i56, %__RV_stat_node_dec.exit.i.i.i53, %if.else.i.i.i.i60, %if.end.i.i.i.i51, %if.end.i.i.i48
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit62

__RV_pmd_free_null_ptr.exit62:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i45, %__RV_pmd_free.exit.i55
  %call27 = tail call i32 @strcasecmp(ptr noundef nonnull %str1, ptr noundef %str2) #41
  ret i32 %call27
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__ctype_tolower_loc() local_unnamed_addr #30

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare i32 @strcasecmp(ptr nocapture noundef, ptr nocapture noundef) local_unnamed_addr #31

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strcat(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %dest, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %dest, align 1, !tbaa !45
  %cmp.not.i66 = icmp eq i8 %0, 0
  br i1 %cmp.not.i66, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i68 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %dest, %land.rhs.i.preheader ]
  %length.07.i67 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i67, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i68, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %tobool.not5.i23 = icmp eq ptr %src, null
  br i1 %tobool.not5.i23, label %__RV_sstrlen.exit42.critedge, label %land.rhs.i24.preheader

land.rhs.i24.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %src, align 1, !tbaa !45
  %cmp.not.i2769 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2769, label %__RV_sstrlen.exit32, label %while.body.i28

while.body.i28:                                   ; preds = %land.rhs.i24.preheader, %while.body.i28
  %str.addr.06.i2671 = phi ptr [ %incdec.ptr.i30, %while.body.i28 ], [ %src, %land.rhs.i24.preheader ]
  %length.07.i2570 = phi i32 [ %inc.i29, %while.body.i28 ], [ 0, %land.rhs.i24.preheader ]
  %inc.i29 = add nuw nsw i32 %length.07.i2570, 1
  %incdec.ptr.i30 = getelementptr inbounds i8, ptr %str.addr.06.i2671, i64 1
  %3 = load i8, ptr %incdec.ptr.i30, align 1, !tbaa !45
  %cmp.not.i27 = icmp eq i8 %3, 0
  br i1 %cmp.not.i27, label %__RV_sstrlen.exit32, label %while.body.i28

__RV_sstrlen.exit32:                              ; preds = %while.body.i28, %land.rhs.i24.preheader
  %length.07.i25.lcssa = phi i32 [ 0, %land.rhs.i24.preheader ], [ %inc.i29, %while.body.i28 ]
  %add = add i32 %length.0.lcssa.i, 1
  %add2 = add i32 %add, %length.07.i25.lcssa
  %conv = zext i32 %add2 to i64
  %call3 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %4 = load i8, ptr %src, align 1, !tbaa !45
  %cmp.not.i3773 = icmp eq i8 %4, 0
  br i1 %cmp.not.i3773, label %__RV_sstrlen.exit42, label %while.body.i38

while.body.i38:                                   ; preds = %__RV_sstrlen.exit32, %while.body.i38
  %str.addr.06.i3675 = phi ptr [ %incdec.ptr.i40, %while.body.i38 ], [ %src, %__RV_sstrlen.exit32 ]
  %length.07.i3574 = phi i32 [ %inc.i39, %while.body.i38 ], [ 0, %__RV_sstrlen.exit32 ]
  %inc.i39 = add nuw nsw i32 %length.07.i3574, 1
  %incdec.ptr.i40 = getelementptr inbounds i8, ptr %str.addr.06.i3675, i64 1
  %5 = load i8, ptr %incdec.ptr.i40, align 1, !tbaa !45
  %cmp.not.i37 = icmp eq i8 %5, 0
  br i1 %cmp.not.i37, label %__RV_sstrlen.exit42.loopexit, label %while.body.i38

__RV_sstrlen.exit42.critedge:                     ; preds = %__RV_sstrlen.exit
  %add2.c = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv.c = zext i32 %add2.c to i64
  %call3.c = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %conv.c, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  br label %__RV_sstrlen.exit42

__RV_sstrlen.exit42.loopexit:                     ; preds = %while.body.i38
  %6 = add nuw nsw i32 %length.07.i3574, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit42

__RV_sstrlen.exit42:                              ; preds = %__RV_sstrlen.exit42.loopexit, %__RV_sstrlen.exit32, %__RV_sstrlen.exit42.critedge
  %length.0.lcssa.i41 = phi i64 [ 1, %__RV_sstrlen.exit42.critedge ], [ 1, %__RV_sstrlen.exit32 ], [ %7, %__RV_sstrlen.exit42.loopexit ]
  %call7 = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %length.0.lcssa.i41, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call8 = tail call ptr @strcat(ptr noundef nonnull dereferenceable(1) %dest, ptr noundef nonnull dereferenceable(1) %src) #38
  br i1 %tobool.not5.i, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit42
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %8 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %8, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %9 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %9, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %9, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %10 = load i32, ptr %8, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %10, 4
  tail call void @free(ptr noundef nonnull %8) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %11 = load ptr, ptr @stderr, align 8, !tbaa !9
  %12 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %13 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.6, ptr noundef %12, ptr noundef %13) #37
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %14, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %15 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %15, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit42
  %call10 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i43 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i43, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i44 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i44, align 8, !tbaa !14
  %cmp1.i45 = icmp eq i8 %16, 2
  br i1 %cmp1.i45, label %if.end.i.i.i46, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i46:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i46
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %18, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %23, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i46
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i47 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i47, label %__RV_pmd_free_null_ptr.exit65, label %if.end.i48

if.end.i48:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i49 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %24 = load i8, ptr %pmdflag.i49, align 8, !tbaa !14
  %cmp1.i50 = icmp eq i8 %24, 2
  br i1 %cmp1.i50, label %if.end.i.i.i51, label %__RV_pmd_free_null_ptr.exit65

if.end.i.i.i51:                                   ; preds = %if.end.i48
  %snda.i.i.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %25 = load ptr, ptr %snda.i.i.i52, align 8, !tbaa !16
  %cmp.i.i.i.i53 = icmp eq ptr %25, null
  br i1 %cmp.i.i.i.i53, label %__RV_pmd_free.exit.i58, label %if.end.i.i.i.i54

if.end.i.i.i.i54:                                 ; preds = %if.end.i.i.i51
  %count.i.i.i.i55 = getelementptr inbounds %struct.__RV_stat_node, ptr %25, i64 0, i32 1
  %26 = load i64, ptr %count.i.i.i.i55, align 8, !tbaa !11
  switch i64 %26, label %if.else.i.i.i.i63 [
    i64 0, label %__RV_pmd_free.exit.i58
    i64 1, label %__RV_stat_node_dec.exit.i.i.i56
  ]

if.else.i.i.i.i63:                                ; preds = %if.end.i.i.i.i54
  %dec.i.i.i.i64 = add i64 %26, -1
  store i64 %dec.i.i.i.i64, ptr %count.i.i.i.i55, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i58

__RV_stat_node_dec.exit.i.i.i56:                  ; preds = %if.end.i.i.i.i54
  %27 = load i32, ptr %25, align 8, !tbaa !13
  %cmp7.i.not.i.i.i57 = icmp eq i32 %27, 4
  tail call void @free(ptr noundef nonnull %25) #38
  br i1 %cmp7.i.not.i.i.i57, label %if.then4.i.i.i59, label %__RV_pmd_free.exit.i58

if.then4.i.i.i59:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i56
  %28 = load ptr, ptr @stderr, align 8, !tbaa !9
  %29 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i60 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %30 = load ptr, ptr %bound.i.i.i60, align 8, !tbaa !18
  %call5.i.i.i61 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %28, ptr noundef nonnull @.str.6, ptr noundef %29, ptr noundef %30) #37
  %31 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i62 = add i64 %31, 1
  store i64 %inc.i.i.i62, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i58

__RV_pmd_free.exit.i58:                           ; preds = %if.then4.i.i.i59, %__RV_stat_node_dec.exit.i.i.i56, %if.else.i.i.i.i63, %if.end.i.i.i.i54, %if.end.i.i.i51
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit65

__RV_pmd_free_null_ptr.exit65:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i48, %__RV_pmd_free.exit.i58
  ret ptr %dest
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strcat(ptr noalias noundef returned, ptr noalias nocapture noundef readonly) #26

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strchr(ptr noundef %ret_pmd, ptr noundef %src_pmd, ptr noundef %src, i32 noundef %c, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.cond, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.cond ]
  %idxprom = zext i32 %i.0 to i64
  %arrayidx = getelementptr inbounds i8, ptr %src, i64 %idxprom
  %0 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp.not = icmp eq i8 %0, 0
  %conv = sext i8 %0 to i32
  %cmp5 = icmp eq i32 %conv, %c
  %or.cond = or i1 %cmp.not, %cmp5
  %inc = add i32 %i.0, 1
  br i1 %or.cond, label %for.end, label %for.cond, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  %conv7 = zext i32 %inc to i64
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef nonnull %src, i64 noundef %conv7, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call8 = tail call ptr @strchr(ptr noundef nonnull dereferenceable(1) %src, i32 noundef %c) #41
  %cmp9 = icmp eq ptr %call8, null
  br i1 %cmp9, label %if.then11, label %if.else

if.then11:                                        ; preds = %for.end
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end13, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then11
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %7, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end13

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end13

if.else:                                          ; preds = %for.end
  %call12 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %src_pmd)
  br label %if.end13

if.end13:                                         ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then11, %if.else
  %cmp.i25 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i25, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end13
  %pmdflag.i26 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %9 = load i8, ptr %pmdflag.i26, align 8, !tbaa !14
  %cmp1.i27 = icmp eq i8 %9, 2
  br i1 %cmp1.i27, label %if.end.i.i.i28, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i28:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %10 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %10, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i28
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %10, i64 0, i32 1
  %11 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %11, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %11, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %12 = load i32, ptr %10, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %12, 4
  tail call void @free(ptr noundef nonnull %10) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %13 = load ptr, ptr @stderr, align 8, !tbaa !9
  %14 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %15 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef nonnull @.str.6, ptr noundef %14, ptr noundef %15) #37
  %16 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %16, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i28
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end13, %if.end.i, %__RV_pmd_free.exit.i
  ret ptr %call8
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare ptr @strchr(ptr noundef, i32 noundef) #28

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_strcmp(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not55 = icmp eq i8 %0, 0
  br i1 %cmp.not55, label %for.end, label %land.rhs

land.rhs:                                         ; preds = %entry, %for.inc
  %1 = phi i8 [ %3, %for.inc ], [ %0, %entry ]
  %idxprom57 = phi i64 [ %idxprom, %for.inc ], [ 0, %entry ]
  %i.056 = phi i32 [ %inc, %for.inc ], [ 0, %entry ]
  %arrayidx3 = getelementptr inbounds i8, ptr %str2, i64 %idxprom57
  %2 = load i8, ptr %arrayidx3, align 1, !tbaa !45
  %cmp5.not = icmp ne i8 %2, 0
  %cmp13.not = icmp eq i8 %1, %2
  %or.cond = and i1 %cmp5.not, %cmp13.not
  br i1 %or.cond, label %for.inc, label %for.end

for.inc:                                          ; preds = %land.rhs
  %inc = add i32 %i.056, 1
  %idxprom = zext i32 %inc to i64
  %arrayidx = getelementptr inbounds i8, ptr %str1, i64 %idxprom
  %3 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp.not = icmp eq i8 %3, 0
  br i1 %cmp.not, label %for.end, label %land.rhs, !llvm.loop !67

for.end:                                          ; preds = %land.rhs, %for.inc, %entry
  %i.0.lcssa = phi i32 [ 0, %entry ], [ %inc, %for.inc ], [ %i.056, %land.rhs ]
  %add = add i32 %i.0.lcssa, 1
  %conv15 = zext i32 %add to i64
  %call = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef nonnull %str1, i64 noundef %conv15, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %call18 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %conv15, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %for.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %for.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i36 = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i36, label %__RV_pmd_free_null_ptr.exit54, label %if.end.i37

if.end.i37:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i38, align 8, !tbaa !14
  %cmp1.i39 = icmp eq i8 %12, 2
  br i1 %cmp1.i39, label %if.end.i.i.i40, label %__RV_pmd_free_null_ptr.exit54

if.end.i.i.i40:                                   ; preds = %if.end.i37
  %snda.i.i.i41 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i41, align 8, !tbaa !16
  %cmp.i.i.i.i42 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i42, label %__RV_pmd_free.exit.i47, label %if.end.i.i.i.i43

if.end.i.i.i.i43:                                 ; preds = %if.end.i.i.i40
  %count.i.i.i.i44 = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i44, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i52 [
    i64 0, label %__RV_pmd_free.exit.i47
    i64 1, label %__RV_stat_node_dec.exit.i.i.i45
  ]

if.else.i.i.i.i52:                                ; preds = %if.end.i.i.i.i43
  %dec.i.i.i.i53 = add i64 %14, -1
  store i64 %dec.i.i.i.i53, ptr %count.i.i.i.i44, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i47

__RV_stat_node_dec.exit.i.i.i45:                  ; preds = %if.end.i.i.i.i43
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i46 = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i46, label %if.then4.i.i.i48, label %__RV_pmd_free.exit.i47

if.then4.i.i.i48:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i45
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i49 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i49, align 8, !tbaa !18
  %call5.i.i.i50 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i51 = add i64 %19, 1
  store i64 %inc.i.i.i51, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i47

__RV_pmd_free.exit.i47:                           ; preds = %if.then4.i.i.i48, %__RV_stat_node_dec.exit.i.i.i45, %if.else.i.i.i.i52, %if.end.i.i.i.i43, %if.end.i.i.i40
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit54

__RV_pmd_free_null_ptr.exit54:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i37, %__RV_pmd_free.exit.i47
  %call19 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %str1, ptr noundef nonnull dereferenceable(1) %str2) #41
  ret i32 %call19
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr nocapture noundef, ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_strcoll(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str1, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not.i44 = icmp eq i8 %0, 0
  br i1 %cmp.not.i44, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i46 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str1, %land.rhs.i.preheader ]
  %length.07.i45 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i45, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i46, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i45, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %tobool.not5.i15 = icmp eq ptr %str2, null
  br i1 %tobool.not5.i15, label %__RV_sstrlen.exit24, label %land.rhs.i16.preheader

land.rhs.i16.preheader:                           ; preds = %__RV_sstrlen.exit
  %4 = load i8, ptr %str2, align 1, !tbaa !45
  %cmp.not.i1947 = icmp eq i8 %4, 0
  br i1 %cmp.not.i1947, label %__RV_sstrlen.exit24, label %while.body.i20

while.body.i20:                                   ; preds = %land.rhs.i16.preheader, %while.body.i20
  %str.addr.06.i1849 = phi ptr [ %incdec.ptr.i22, %while.body.i20 ], [ %str2, %land.rhs.i16.preheader ]
  %length.07.i1748 = phi i32 [ %inc.i21, %while.body.i20 ], [ 0, %land.rhs.i16.preheader ]
  %inc.i21 = add nuw nsw i32 %length.07.i1748, 1
  %incdec.ptr.i22 = getelementptr inbounds i8, ptr %str.addr.06.i1849, i64 1
  %5 = load i8, ptr %incdec.ptr.i22, align 1, !tbaa !45
  %cmp.not.i19 = icmp eq i8 %5, 0
  br i1 %cmp.not.i19, label %__RV_sstrlen.exit24.loopexit, label %while.body.i20

__RV_sstrlen.exit24.loopexit:                     ; preds = %while.body.i20
  %6 = add nuw nsw i32 %length.07.i1748, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit24

__RV_sstrlen.exit24:                              ; preds = %__RV_sstrlen.exit24.loopexit, %land.rhs.i16.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i23 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i16.preheader ], [ %7, %__RV_sstrlen.exit24.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %length.0.lcssa.i23, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit24
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit24, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i25 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i25, label %__RV_pmd_free_null_ptr.exit43, label %if.end.i26

if.end.i26:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i27 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i27, align 8, !tbaa !14
  %cmp1.i28 = icmp eq i8 %16, 2
  br i1 %cmp1.i28, label %if.end.i.i.i29, label %__RV_pmd_free_null_ptr.exit43

if.end.i.i.i29:                                   ; preds = %if.end.i26
  %snda.i.i.i30 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i30, align 8, !tbaa !16
  %cmp.i.i.i.i31 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i31, label %__RV_pmd_free.exit.i36, label %if.end.i.i.i.i32

if.end.i.i.i.i32:                                 ; preds = %if.end.i.i.i29
  %count.i.i.i.i33 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i33, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i41 [
    i64 0, label %__RV_pmd_free.exit.i36
    i64 1, label %__RV_stat_node_dec.exit.i.i.i34
  ]

if.else.i.i.i.i41:                                ; preds = %if.end.i.i.i.i32
  %dec.i.i.i.i42 = add i64 %18, -1
  store i64 %dec.i.i.i.i42, ptr %count.i.i.i.i33, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i36

__RV_stat_node_dec.exit.i.i.i34:                  ; preds = %if.end.i.i.i.i32
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i35 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i35, label %if.then4.i.i.i37, label %__RV_pmd_free.exit.i36

if.then4.i.i.i37:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i34
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i38, align 8, !tbaa !18
  %call5.i.i.i39 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i40 = add i64 %23, 1
  store i64 %inc.i.i.i40, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i36

__RV_pmd_free.exit.i36:                           ; preds = %if.then4.i.i.i37, %__RV_stat_node_dec.exit.i.i.i34, %if.else.i.i.i.i41, %if.end.i.i.i.i32, %if.end.i.i.i29
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit43

__RV_pmd_free_null_ptr.exit43:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i26, %__RV_pmd_free.exit.i36
  %call6 = tail call i32 @strcoll(ptr noundef %str1, ptr noundef %str2) #41
  ret i32 %call6
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare i32 @strcoll(ptr nocapture noundef, ptr nocapture noundef) #31

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strcpy(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %src, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit.thread, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %src, align 1, !tbaa !45
  %cmp.not.i57 = icmp eq i8 %0, 0
  br i1 %cmp.not.i57, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit.thread:                         ; preds = %entry
  %call156 = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef null, i64 noundef 1, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  br label %__RV_sstrlen.exit29

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i59 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %src, %land.rhs.i.preheader ]
  %length.07.i58 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i58, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i59, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i58, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader
  %length.07.i.lcssa = phi i64 [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef nonnull %src, i64 noundef %length.07.i.lcssa, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %4 = load i8, ptr %src, align 1, !tbaa !45
  %cmp.not.i2460 = icmp eq i8 %4, 0
  br i1 %cmp.not.i2460, label %__RV_sstrlen.exit29, label %while.body.i25

while.body.i25:                                   ; preds = %__RV_sstrlen.exit, %while.body.i25
  %str.addr.06.i2362 = phi ptr [ %incdec.ptr.i27, %while.body.i25 ], [ %src, %__RV_sstrlen.exit ]
  %length.07.i2261 = phi i32 [ %inc.i26, %while.body.i25 ], [ 0, %__RV_sstrlen.exit ]
  %inc.i26 = add nuw nsw i32 %length.07.i2261, 1
  %incdec.ptr.i27 = getelementptr inbounds i8, ptr %str.addr.06.i2362, i64 1
  %5 = load i8, ptr %incdec.ptr.i27, align 1, !tbaa !45
  %cmp.not.i24 = icmp eq i8 %5, 0
  br i1 %cmp.not.i24, label %__RV_sstrlen.exit29.loopexit, label %while.body.i25

__RV_sstrlen.exit29.loopexit:                     ; preds = %while.body.i25
  %6 = add nuw nsw i32 %length.07.i2261, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit29

__RV_sstrlen.exit29:                              ; preds = %__RV_sstrlen.exit29.loopexit, %__RV_sstrlen.exit, %__RV_sstrlen.exit.thread
  %length.0.lcssa.i28 = phi i64 [ 1, %__RV_sstrlen.exit.thread ], [ 1, %__RV_sstrlen.exit ], [ %7, %__RV_sstrlen.exit29.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %length.0.lcssa.i28, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %call6 = tail call ptr @strcpy(ptr noundef nonnull dereferenceable(1) %dest, ptr noundef nonnull dereferenceable(1) %src) #38
  %cmp = icmp eq ptr %dest, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit29
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %8 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %8, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %8, i64 0, i32 1
  %9 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %9, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %9, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %10 = load i32, ptr %8, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %10, 4
  tail call void @free(ptr noundef nonnull %8) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %11 = load ptr, ptr @stderr, align 8, !tbaa !9
  %12 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %13 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef nonnull @.str.6, ptr noundef %12, ptr noundef %13) #37
  %14 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %14, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %15 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %15, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit29
  %call8 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i30 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i30, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i31, align 8, !tbaa !14
  %cmp1.i32 = icmp eq i8 %16, 2
  br i1 %cmp1.i32, label %if.end.i.i.i33, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i33:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i33
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %18, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %23, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i33
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i34 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i34, label %__RV_pmd_free_null_ptr.exit52, label %if.end.i35

if.end.i35:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i36 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %24 = load i8, ptr %pmdflag.i36, align 8, !tbaa !14
  %cmp1.i37 = icmp eq i8 %24, 2
  br i1 %cmp1.i37, label %if.end.i.i.i38, label %__RV_pmd_free_null_ptr.exit52

if.end.i.i.i38:                                   ; preds = %if.end.i35
  %snda.i.i.i39 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %25 = load ptr, ptr %snda.i.i.i39, align 8, !tbaa !16
  %cmp.i.i.i.i40 = icmp eq ptr %25, null
  br i1 %cmp.i.i.i.i40, label %__RV_pmd_free.exit.i45, label %if.end.i.i.i.i41

if.end.i.i.i.i41:                                 ; preds = %if.end.i.i.i38
  %count.i.i.i.i42 = getelementptr inbounds %struct.__RV_stat_node, ptr %25, i64 0, i32 1
  %26 = load i64, ptr %count.i.i.i.i42, align 8, !tbaa !11
  switch i64 %26, label %if.else.i.i.i.i50 [
    i64 0, label %__RV_pmd_free.exit.i45
    i64 1, label %__RV_stat_node_dec.exit.i.i.i43
  ]

if.else.i.i.i.i50:                                ; preds = %if.end.i.i.i.i41
  %dec.i.i.i.i51 = add i64 %26, -1
  store i64 %dec.i.i.i.i51, ptr %count.i.i.i.i42, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i45

__RV_stat_node_dec.exit.i.i.i43:                  ; preds = %if.end.i.i.i.i41
  %27 = load i32, ptr %25, align 8, !tbaa !13
  %cmp7.i.not.i.i.i44 = icmp eq i32 %27, 4
  tail call void @free(ptr noundef nonnull %25) #38
  br i1 %cmp7.i.not.i.i.i44, label %if.then4.i.i.i46, label %__RV_pmd_free.exit.i45

if.then4.i.i.i46:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i43
  %28 = load ptr, ptr @stderr, align 8, !tbaa !9
  %29 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %30 = load ptr, ptr %bound.i.i.i47, align 8, !tbaa !18
  %call5.i.i.i48 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %28, ptr noundef nonnull @.str.6, ptr noundef %29, ptr noundef %30) #37
  %31 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i49 = add i64 %31, 1
  store i64 %inc.i.i.i49, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i45

__RV_pmd_free.exit.i45:                           ; preds = %if.then4.i.i.i46, %__RV_stat_node_dec.exit.i.i.i43, %if.else.i.i.i.i50, %if.end.i.i.i.i41, %if.end.i.i.i38
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit52

__RV_pmd_free_null_ptr.exit52:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i35, %__RV_pmd_free.exit.i45
  ret ptr %dest
}

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_strcspn(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str1, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not.i44 = icmp eq i8 %0, 0
  br i1 %cmp.not.i44, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i46 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str1, %land.rhs.i.preheader ]
  %length.07.i45 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i45, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i46, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i45, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %tobool.not5.i15 = icmp eq ptr %str2, null
  br i1 %tobool.not5.i15, label %__RV_sstrlen.exit24, label %land.rhs.i16.preheader

land.rhs.i16.preheader:                           ; preds = %__RV_sstrlen.exit
  %4 = load i8, ptr %str2, align 1, !tbaa !45
  %cmp.not.i1947 = icmp eq i8 %4, 0
  br i1 %cmp.not.i1947, label %__RV_sstrlen.exit24, label %while.body.i20

while.body.i20:                                   ; preds = %land.rhs.i16.preheader, %while.body.i20
  %str.addr.06.i1849 = phi ptr [ %incdec.ptr.i22, %while.body.i20 ], [ %str2, %land.rhs.i16.preheader ]
  %length.07.i1748 = phi i32 [ %inc.i21, %while.body.i20 ], [ 0, %land.rhs.i16.preheader ]
  %inc.i21 = add nuw nsw i32 %length.07.i1748, 1
  %incdec.ptr.i22 = getelementptr inbounds i8, ptr %str.addr.06.i1849, i64 1
  %5 = load i8, ptr %incdec.ptr.i22, align 1, !tbaa !45
  %cmp.not.i19 = icmp eq i8 %5, 0
  br i1 %cmp.not.i19, label %__RV_sstrlen.exit24.loopexit, label %while.body.i20

__RV_sstrlen.exit24.loopexit:                     ; preds = %while.body.i20
  %6 = add nuw nsw i32 %length.07.i1748, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit24

__RV_sstrlen.exit24:                              ; preds = %__RV_sstrlen.exit24.loopexit, %land.rhs.i16.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i23 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i16.preheader ], [ %7, %__RV_sstrlen.exit24.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %length.0.lcssa.i23, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit24
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit24, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i25 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i25, label %__RV_pmd_free_null_ptr.exit43, label %if.end.i26

if.end.i26:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i27 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i27, align 8, !tbaa !14
  %cmp1.i28 = icmp eq i8 %16, 2
  br i1 %cmp1.i28, label %if.end.i.i.i29, label %__RV_pmd_free_null_ptr.exit43

if.end.i.i.i29:                                   ; preds = %if.end.i26
  %snda.i.i.i30 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i30, align 8, !tbaa !16
  %cmp.i.i.i.i31 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i31, label %__RV_pmd_free.exit.i36, label %if.end.i.i.i.i32

if.end.i.i.i.i32:                                 ; preds = %if.end.i.i.i29
  %count.i.i.i.i33 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i33, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i41 [
    i64 0, label %__RV_pmd_free.exit.i36
    i64 1, label %__RV_stat_node_dec.exit.i.i.i34
  ]

if.else.i.i.i.i41:                                ; preds = %if.end.i.i.i.i32
  %dec.i.i.i.i42 = add i64 %18, -1
  store i64 %dec.i.i.i.i42, ptr %count.i.i.i.i33, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i36

__RV_stat_node_dec.exit.i.i.i34:                  ; preds = %if.end.i.i.i.i32
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i35 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i35, label %if.then4.i.i.i37, label %__RV_pmd_free.exit.i36

if.then4.i.i.i37:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i34
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i38, align 8, !tbaa !18
  %call5.i.i.i39 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i40 = add i64 %23, 1
  store i64 %inc.i.i.i40, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i36

__RV_pmd_free.exit.i36:                           ; preds = %if.then4.i.i.i37, %__RV_stat_node_dec.exit.i.i.i34, %if.else.i.i.i.i41, %if.end.i.i.i.i32, %if.end.i.i.i29
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit43

__RV_pmd_free_null_ptr.exit43:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i26, %__RV_pmd_free.exit.i36
  %call6 = tail call i64 @strcspn(ptr noundef %str1, ptr noundef %str2) #41
  ret i64 %call6
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strcspn(ptr nocapture noundef, ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strdup(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i44 = icmp eq i8 %0, 0
  br i1 %cmp.not.i44, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i46 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i45 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i45, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i46, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call2 = tail call noalias ptr @strdup(ptr noundef %str) #38
  %cmp = icmp eq ptr %call2, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %2 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i64 0, i32 1
  %3 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %3, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %3, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %4 = load i32, ptr %2, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %4, 4
  tail call void @free(ptr noundef nonnull %2) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.6, ptr noundef %6, ptr noundef %7) #37
  %8 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %8, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %9 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %9, 0
  br i1 %cmp1.i, label %if.end.sink.split, label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit24, label %land.rhs.i16.preheader

land.rhs.i16.preheader:                           ; preds = %if.else
  %10 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i1947 = icmp eq i8 %10, 0
  br i1 %cmp.not.i1947, label %__RV_sstrlen.exit24, label %while.body.i20

while.body.i20:                                   ; preds = %land.rhs.i16.preheader, %while.body.i20
  %str.addr.06.i1849 = phi ptr [ %incdec.ptr.i22, %while.body.i20 ], [ %str, %land.rhs.i16.preheader ]
  %length.07.i1748 = phi i32 [ %inc.i21, %while.body.i20 ], [ 0, %land.rhs.i16.preheader ]
  %inc.i21 = add nuw nsw i32 %length.07.i1748, 1
  %incdec.ptr.i22 = getelementptr inbounds i8, ptr %str.addr.06.i1849, i64 1
  %11 = load i8, ptr %incdec.ptr.i22, align 1, !tbaa !45
  %cmp.not.i19 = icmp eq i8 %11, 0
  br i1 %cmp.not.i19, label %__RV_sstrlen.exit24.loopexit, label %while.body.i20

__RV_sstrlen.exit24.loopexit:                     ; preds = %while.body.i20
  %12 = zext i32 %inc.i21 to i64
  br label %__RV_sstrlen.exit24

__RV_sstrlen.exit24:                              ; preds = %__RV_sstrlen.exit24.loopexit, %land.rhs.i16.preheader, %if.else
  %length.0.lcssa.i23 = phi i64 [ 0, %if.else ], [ 0, %land.rhs.i16.preheader ], [ %12, %__RV_sstrlen.exit24.loopexit ]
  %add.ptr = getelementptr inbounds i8, ptr %call2, i64 %length.0.lcssa.i23
  %add.ptr5 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %cmp.i25 = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i25, label %if.end, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit24
  %snda.i.i26 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i26, align 8, !tbaa !16
  %cmp.i.i.i28 = icmp eq ptr %13, null
  br i1 %cmp.i.i.i28, label %__RV_pmd_dc_snda.exit.i31, label %if.end.i.i27.i

if.end.i.i27.i:                                   ; preds = %if.end.i
  %count.i.i28.i = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i28.i, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i37 [
    i64 0, label %__RV_pmd_dc_snda.exit.i31
    i64 1, label %__RV_stat_node_dec.exit.i.i29
  ]

if.else.i.i.i37:                                  ; preds = %if.end.i.i27.i
  %dec.i.i.i38 = add i64 %14, -1
  store i64 %dec.i.i.i38, ptr %count.i.i28.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i31

__RV_stat_node_dec.exit.i.i29:                    ; preds = %if.end.i.i27.i
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i30 = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i30, label %if.then4.i.i33, label %__RV_pmd_dc_snda.exit.i31

if.then4.i.i33:                                   ; preds = %__RV_stat_node_dec.exit.i.i29
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i34 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i34, align 8, !tbaa !18
  %call5.i.i35 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i36 = add i64 %19, 1
  store i64 %inc.i.i36, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i31

__RV_pmd_dc_snda.exit.i31:                        ; preds = %if.then4.i.i33, %__RV_stat_node_dec.exit.i.i29, %if.else.i.i.i37, %if.end.i.i27.i, %if.end.i
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i29.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i29.i, label %__RV_stat_node_create.exit.i, label %if.end.i30.i

if.end.i30.i:                                     ; preds = %__RV_pmd_dc_snda.exit.i31
  store i32 4, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 1, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i30.i, %__RV_pmd_dc_snda.exit.i31
  store ptr %call.i.i, ptr %snda.i.i26, align 8, !tbaa !16
  store ptr %call2, ptr %ret_pmd, align 8, !tbaa !17
  %bound9.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  store ptr %add.ptr5, ptr %bound9.i, align 8, !tbaa !18
  %pmdflag.i32 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %20 = load i8, ptr %pmdflag.i32, align 8, !tbaa !14
  %cmp10.i = icmp eq i8 %20, 0
  br i1 %cmp10.i, label %if.end.sink.split, label %if.end

if.end.sink.split:                                ; preds = %__RV_stat_node_create.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i32.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i32, %__RV_stat_node_create.exit.i ]
  store i8 1, ptr %pmdflag.i32.sink, align 8, !tbaa !14
  br label %if.end

if.end:                                           ; preds = %if.end.sink.split, %__RV_stat_node_create.exit.i, %__RV_sstrlen.exit24, %__RV_pmd_dc_snda.exit.i, %if.then
  %cmp.i39 = icmp eq ptr %str_pmd, null
  br i1 %cmp.i39, label %__RV_pmd_free_null_ptr.exit, label %if.end.i40

if.end.i40:                                       ; preds = %if.end
  %pmdflag.i41 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %21 = load i8, ptr %pmdflag.i41, align 8, !tbaa !14
  %cmp1.i42 = icmp eq i8 %21, 2
  br i1 %cmp1.i42, label %if.end.i.i.i43, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i43:                                   ; preds = %if.end.i40
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %22 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %22, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i43
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %22, i64 0, i32 1
  %23 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %23, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %23, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %24 = load i32, ptr %22, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %24, 4
  tail call void @free(ptr noundef nonnull %22) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %25 = load ptr, ptr @stderr, align 8, !tbaa !9
  %26 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %27 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %25, ptr noundef nonnull @.str.6, ptr noundef %26, ptr noundef %27) #37
  %28 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %28, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i43
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i40, %__RV_pmd_free.exit.i
  ret ptr %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias ptr @strdup(ptr nocapture noundef readonly) local_unnamed_addr #32

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strerror(ptr noundef %ret_pmd, i32 noundef %errnum) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @strerror(i32 noundef %errnum) #38
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %entry
  %8 = load ptr, ptr @__RV_global_sa, align 8, !tbaa !9
  %9 = load i8, ptr %call, align 1, !tbaa !45
  %cmp.not.i9 = icmp eq i8 %9, 0
  br i1 %cmp.not.i9, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %if.else, %while.body.i
  %str.addr.06.i11 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %call, %if.else ]
  %length.07.i10 = phi i32 [ %inc.i, %while.body.i ], [ 0, %if.else ]
  %inc.i = add nuw nsw i32 %length.07.i10, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i11, i64 1
  %10 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %10, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %11 = zext i32 %inc.i to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %if.else
  %length.07.i.lcssa = phi i64 [ 0, %if.else ], [ %11, %__RV_sstrlen.exit.loopexit ]
  %add.ptr = getelementptr inbounds i8, ptr %call, i64 %length.07.i.lcssa
  %add.ptr2 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call3 = tail call ptr @__RV_pmd_set(ptr noundef %ret_pmd, ptr noundef %8, i32 noundef 0, ptr noundef nonnull %call, ptr noundef nonnull %add.ptr2)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %__RV_sstrlen.exit
  ret ptr %call
}

; Function Attrs: nounwind
declare ptr @strerror(i32 noundef) #16

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_strlen(ptr noundef %str_pmd, ptr noundef %str, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i6 = icmp eq i8 %0, 0
  br i1 %cmp.not.i6, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i8 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i7 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i7, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i8, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i7, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %cmp.i = icmp eq ptr %str_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %4 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %4, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %5 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %5, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %5, i64 0, i32 1
  %6 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %6, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %6, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %7 = load i32, ptr %5, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %7, 4
  tail call void @free(ptr noundef nonnull %5) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %8 = load ptr, ptr @stderr, align 8, !tbaa !9
  %9 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %10 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.6, ptr noundef %9, ptr noundef %10) #37
  %11 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %11, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit, %if.end.i, %__RV_pmd_free.exit.i
  %call2 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %str) #41
  ret i64 %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_strncasecmp(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %sub = add i64 %n, -1
  %cmp48.not = icmp eq i64 %sub, 0
  br i1 %cmp48.not, label %for.end, label %for.body

for.body:                                         ; preds = %entry, %for.inc
  %conv50 = phi i64 [ %conv, %for.inc ], [ 0, %entry ]
  %i.049 = phi i32 [ %inc, %for.inc ], [ 0, %entry ]
  %arrayidx = getelementptr inbounds i8, ptr %str1, i64 %conv50
  %0 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp3 = icmp eq i8 %0, 0
  br i1 %cmp3, label %for.end, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %for.body
  %arrayidx6 = getelementptr inbounds i8, ptr %str2, i64 %conv50
  %1 = load i8, ptr %arrayidx6, align 1, !tbaa !45
  %cmp8 = icmp eq i8 %1, 0
  br i1 %cmp8, label %for.end, label %for.inc

for.inc:                                          ; preds = %lor.lhs.false
  %inc = add i32 %i.049, 1
  %conv = zext i32 %inc to i64
  %cmp = icmp ugt i64 %sub, %conv
  br i1 %cmp, label %for.body, label %for.end, !llvm.loop !68

for.end:                                          ; preds = %for.inc, %lor.lhs.false, %for.body, %entry
  %i.0.lcssa = phi i32 [ 0, %entry ], [ %i.049, %for.body ], [ %i.049, %lor.lhs.false ], [ %inc, %for.inc ]
  %add = add i32 %i.0.lcssa, 1
  %conv10 = zext i32 %add to i64
  %call = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %conv10, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %call13 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %conv10, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %for.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %2 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %2, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %3 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %3, i64 0, i32 1
  %4 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %4, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %4, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %5 = load i32, ptr %3, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %5, 4
  tail call void @free(ptr noundef nonnull %3) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %6 = load ptr, ptr @stderr, align 8, !tbaa !9
  %7 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %8 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef nonnull @.str.6, ptr noundef %7, ptr noundef %8) #37
  %9 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %9, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %for.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i29 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i29, label %__RV_pmd_free_null_ptr.exit47, label %if.end.i30

if.end.i30:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %10 = load i8, ptr %pmdflag.i31, align 8, !tbaa !14
  %cmp1.i32 = icmp eq i8 %10, 2
  br i1 %cmp1.i32, label %if.end.i.i.i33, label %__RV_pmd_free_null_ptr.exit47

if.end.i.i.i33:                                   ; preds = %if.end.i30
  %snda.i.i.i34 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %11 = load ptr, ptr %snda.i.i.i34, align 8, !tbaa !16
  %cmp.i.i.i.i35 = icmp eq ptr %11, null
  br i1 %cmp.i.i.i.i35, label %__RV_pmd_free.exit.i40, label %if.end.i.i.i.i36

if.end.i.i.i.i36:                                 ; preds = %if.end.i.i.i33
  %count.i.i.i.i37 = getelementptr inbounds %struct.__RV_stat_node, ptr %11, i64 0, i32 1
  %12 = load i64, ptr %count.i.i.i.i37, align 8, !tbaa !11
  switch i64 %12, label %if.else.i.i.i.i45 [
    i64 0, label %__RV_pmd_free.exit.i40
    i64 1, label %__RV_stat_node_dec.exit.i.i.i38
  ]

if.else.i.i.i.i45:                                ; preds = %if.end.i.i.i.i36
  %dec.i.i.i.i46 = add i64 %12, -1
  store i64 %dec.i.i.i.i46, ptr %count.i.i.i.i37, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i40

__RV_stat_node_dec.exit.i.i.i38:                  ; preds = %if.end.i.i.i.i36
  %13 = load i32, ptr %11, align 8, !tbaa !13
  %cmp7.i.not.i.i.i39 = icmp eq i32 %13, 4
  tail call void @free(ptr noundef nonnull %11) #38
  br i1 %cmp7.i.not.i.i.i39, label %if.then4.i.i.i41, label %__RV_pmd_free.exit.i40

if.then4.i.i.i41:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i38
  %14 = load ptr, ptr @stderr, align 8, !tbaa !9
  %15 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i42 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %16 = load ptr, ptr %bound.i.i.i42, align 8, !tbaa !18
  %call5.i.i.i43 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef nonnull @.str.6, ptr noundef %15, ptr noundef %16) #37
  %17 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i44 = add i64 %17, 1
  store i64 %inc.i.i.i44, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i40

__RV_pmd_free.exit.i40:                           ; preds = %if.then4.i.i.i41, %__RV_stat_node_dec.exit.i.i.i38, %if.else.i.i.i.i45, %if.end.i.i.i.i36, %if.end.i.i.i33
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit47

__RV_pmd_free_null_ptr.exit47:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i30, %__RV_pmd_free.exit.i40
  %call14 = tail call i32 @strncasecmp(ptr noundef %str1, ptr noundef %str2, i64 noundef %n) #41
  ret i32 %call14
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare i32 @strncasecmp(ptr nocapture noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #31

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strncat(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %cmp62.not = icmp eq i64 %n, 0
  br i1 %cmp62.not, label %for.end, label %for.body

for.body:                                         ; preds = %entry, %for.inc
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.inc ], [ 0, %entry ]
  %arrayidx = getelementptr inbounds i8, ptr %src, i64 %indvars.iv
  %0 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp3 = icmp eq i8 %0, 0
  br i1 %cmp3, label %for.end.loopexit, label %for.inc

for.inc:                                          ; preds = %for.body
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %n
  br i1 %exitcond.not, label %for.end.loopexit, label %for.body, !llvm.loop !69

for.end.loopexit:                                 ; preds = %for.body, %for.inc
  %conv.lcssa.ph = phi i64 [ %n, %for.inc ], [ %indvars.iv, %for.body ]
  %i.0.lcssa.ph = trunc i64 %conv.lcssa.ph to i32
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit, %entry
  %i.0.lcssa = phi i32 [ 0, %entry ], [ %i.0.lcssa.ph, %for.end.loopexit ]
  %conv.lcssa = phi i64 [ 0, %entry ], [ %conv.lcssa.ph, %for.end.loopexit ]
  %tobool.not5.i = icmp eq ptr %dest, null
  br i1 %tobool.not5.i, label %if.then17.critedge, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %for.end
  %1 = load i8, ptr %dest, align 1, !tbaa !45
  %cmp.not.i68 = icmp eq i8 %1, 0
  br i1 %cmp.not.i68, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i70 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %dest, %land.rhs.i.preheader ]
  %length.07.i69 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i69, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i70, i64 1
  %2 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %2, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader
  %length.07.i.lcssa = phi i32 [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add i32 %i.0.lcssa, 1
  %add5 = add i32 %add, %length.07.i.lcssa
  %conv6 = zext i32 %add5 to i64
  %call7 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef nonnull %dest, i64 noundef %conv6, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %cmp9 = icmp eq i64 %conv.lcssa, %n
  %conv12 = zext i32 %add to i64
  %cond = select i1 %cmp9, i64 %n, i64 %conv12
  %call13 = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %cond, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call14 = tail call ptr @strncat(ptr noundef nonnull dereferenceable(1) %dest, ptr noundef %src, i64 noundef %n) #38
  %call18 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end19

if.then17.critedge:                               ; preds = %for.end
  %add5.c = add nuw nsw i32 %i.0.lcssa, 1
  %conv6.c = zext i32 %add5.c to i64
  %call7.c = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef null, i64 noundef %conv6.c, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %cmp9.c = icmp eq i64 %conv.lcssa, %n
  %cond.c = select i1 %cmp9.c, i64 %n, i64 %conv6.c
  %call13.c = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %cond.c, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call14.c = tail call ptr @strncat(ptr noundef nonnull dereferenceable(1) null, ptr noundef %src, i64 noundef %n) #38
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end19, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then17.critedge
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %3 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %3, i64 0, i32 1
  %4 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %4, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %4, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %5 = load i32, ptr %3, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %5, 4
  tail call void @free(ptr noundef nonnull %3) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %6 = load ptr, ptr @stderr, align 8, !tbaa !9
  %7 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %8 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef nonnull @.str.6, ptr noundef %7, ptr noundef %8) #37
  %9 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %9, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %10 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %10, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end19

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end19

if.end19:                                         ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then17.critedge, %__RV_sstrlen.exit
  %cmp.i39 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i39, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end19
  %pmdflag.i40 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %11 = load i8, ptr %pmdflag.i40, align 8, !tbaa !14
  %cmp1.i41 = icmp eq i8 %11, 2
  br i1 %cmp1.i41, label %if.end.i.i.i42, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i42:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %12 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %12, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i42
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %13 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %13, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %13, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %14 = load i32, ptr %12, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %14, 4
  tail call void @free(ptr noundef nonnull %12) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %17 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %15, ptr noundef nonnull @.str.6, ptr noundef %16, ptr noundef %17) #37
  %18 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %18, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i42
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end19, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i43 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i43, label %__RV_pmd_free_null_ptr.exit61, label %if.end.i44

if.end.i44:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i45 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %19 = load i8, ptr %pmdflag.i45, align 8, !tbaa !14
  %cmp1.i46 = icmp eq i8 %19, 2
  br i1 %cmp1.i46, label %if.end.i.i.i47, label %__RV_pmd_free_null_ptr.exit61

if.end.i.i.i47:                                   ; preds = %if.end.i44
  %snda.i.i.i48 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %20 = load ptr, ptr %snda.i.i.i48, align 8, !tbaa !16
  %cmp.i.i.i.i49 = icmp eq ptr %20, null
  br i1 %cmp.i.i.i.i49, label %__RV_pmd_free.exit.i54, label %if.end.i.i.i.i50

if.end.i.i.i.i50:                                 ; preds = %if.end.i.i.i47
  %count.i.i.i.i51 = getelementptr inbounds %struct.__RV_stat_node, ptr %20, i64 0, i32 1
  %21 = load i64, ptr %count.i.i.i.i51, align 8, !tbaa !11
  switch i64 %21, label %if.else.i.i.i.i59 [
    i64 0, label %__RV_pmd_free.exit.i54
    i64 1, label %__RV_stat_node_dec.exit.i.i.i52
  ]

if.else.i.i.i.i59:                                ; preds = %if.end.i.i.i.i50
  %dec.i.i.i.i60 = add i64 %21, -1
  store i64 %dec.i.i.i.i60, ptr %count.i.i.i.i51, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i54

__RV_stat_node_dec.exit.i.i.i52:                  ; preds = %if.end.i.i.i.i50
  %22 = load i32, ptr %20, align 8, !tbaa !13
  %cmp7.i.not.i.i.i53 = icmp eq i32 %22, 4
  tail call void @free(ptr noundef nonnull %20) #38
  br i1 %cmp7.i.not.i.i.i53, label %if.then4.i.i.i55, label %__RV_pmd_free.exit.i54

if.then4.i.i.i55:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i52
  %23 = load ptr, ptr @stderr, align 8, !tbaa !9
  %24 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i56 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %25 = load ptr, ptr %bound.i.i.i56, align 8, !tbaa !18
  %call5.i.i.i57 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %23, ptr noundef nonnull @.str.6, ptr noundef %24, ptr noundef %25) #37
  %26 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i58 = add i64 %26, 1
  store i64 %inc.i.i.i58, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i54

__RV_pmd_free.exit.i54:                           ; preds = %if.then4.i.i.i55, %__RV_stat_node_dec.exit.i.i.i52, %if.else.i.i.i.i59, %if.end.i.i.i.i50, %if.end.i.i.i47
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit61

__RV_pmd_free_null_ptr.exit61:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i44, %__RV_pmd_free.exit.i54
  ret ptr %dest
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strncat(ptr noalias noundef returned, ptr noalias nocapture noundef readonly, i64 noundef) #26

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_strncmp(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %sub = add i64 %n, -1
  %cmp48.not = icmp eq i64 %sub, 0
  br i1 %cmp48.not, label %for.end, label %for.body

for.body:                                         ; preds = %entry, %for.inc
  %conv50 = phi i64 [ %conv, %for.inc ], [ 0, %entry ]
  %i.049 = phi i32 [ %inc, %for.inc ], [ 0, %entry ]
  %arrayidx = getelementptr inbounds i8, ptr %str1, i64 %conv50
  %0 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp3 = icmp eq i8 %0, 0
  br i1 %cmp3, label %for.end, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %for.body
  %arrayidx6 = getelementptr inbounds i8, ptr %str2, i64 %conv50
  %1 = load i8, ptr %arrayidx6, align 1, !tbaa !45
  %cmp8 = icmp eq i8 %1, 0
  br i1 %cmp8, label %for.end, label %for.inc

for.inc:                                          ; preds = %lor.lhs.false
  %inc = add i32 %i.049, 1
  %conv = zext i32 %inc to i64
  %cmp = icmp ugt i64 %sub, %conv
  br i1 %cmp, label %for.body, label %for.end, !llvm.loop !70

for.end:                                          ; preds = %for.inc, %lor.lhs.false, %for.body, %entry
  %i.0.lcssa = phi i32 [ 0, %entry ], [ %i.049, %for.body ], [ %i.049, %lor.lhs.false ], [ %inc, %for.inc ]
  %add = add i32 %i.0.lcssa, 1
  %conv10 = zext i32 %add to i64
  %call = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %conv10, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %call13 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %conv10, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %for.end
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %2 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %2, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %3 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %3, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %3, i64 0, i32 1
  %4 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %4, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %4, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %5 = load i32, ptr %3, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %5, 4
  tail call void @free(ptr noundef nonnull %3) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %6 = load ptr, ptr @stderr, align 8, !tbaa !9
  %7 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %8 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef nonnull @.str.6, ptr noundef %7, ptr noundef %8) #37
  %9 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %9, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %for.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i29 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i29, label %__RV_pmd_free_null_ptr.exit47, label %if.end.i30

if.end.i30:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %10 = load i8, ptr %pmdflag.i31, align 8, !tbaa !14
  %cmp1.i32 = icmp eq i8 %10, 2
  br i1 %cmp1.i32, label %if.end.i.i.i33, label %__RV_pmd_free_null_ptr.exit47

if.end.i.i.i33:                                   ; preds = %if.end.i30
  %snda.i.i.i34 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %11 = load ptr, ptr %snda.i.i.i34, align 8, !tbaa !16
  %cmp.i.i.i.i35 = icmp eq ptr %11, null
  br i1 %cmp.i.i.i.i35, label %__RV_pmd_free.exit.i40, label %if.end.i.i.i.i36

if.end.i.i.i.i36:                                 ; preds = %if.end.i.i.i33
  %count.i.i.i.i37 = getelementptr inbounds %struct.__RV_stat_node, ptr %11, i64 0, i32 1
  %12 = load i64, ptr %count.i.i.i.i37, align 8, !tbaa !11
  switch i64 %12, label %if.else.i.i.i.i45 [
    i64 0, label %__RV_pmd_free.exit.i40
    i64 1, label %__RV_stat_node_dec.exit.i.i.i38
  ]

if.else.i.i.i.i45:                                ; preds = %if.end.i.i.i.i36
  %dec.i.i.i.i46 = add i64 %12, -1
  store i64 %dec.i.i.i.i46, ptr %count.i.i.i.i37, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i40

__RV_stat_node_dec.exit.i.i.i38:                  ; preds = %if.end.i.i.i.i36
  %13 = load i32, ptr %11, align 8, !tbaa !13
  %cmp7.i.not.i.i.i39 = icmp eq i32 %13, 4
  tail call void @free(ptr noundef nonnull %11) #38
  br i1 %cmp7.i.not.i.i.i39, label %if.then4.i.i.i41, label %__RV_pmd_free.exit.i40

if.then4.i.i.i41:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i38
  %14 = load ptr, ptr @stderr, align 8, !tbaa !9
  %15 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i42 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %16 = load ptr, ptr %bound.i.i.i42, align 8, !tbaa !18
  %call5.i.i.i43 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef nonnull @.str.6, ptr noundef %15, ptr noundef %16) #37
  %17 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i44 = add i64 %17, 1
  store i64 %inc.i.i.i44, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i40

__RV_pmd_free.exit.i40:                           ; preds = %if.then4.i.i.i41, %__RV_stat_node_dec.exit.i.i.i38, %if.else.i.i.i.i45, %if.end.i.i.i.i36, %if.end.i.i.i33
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit47

__RV_pmd_free_null_ptr.exit47:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i30, %__RV_pmd_free.exit.i40
  %call14 = tail call i32 @strncmp(ptr noundef %str1, ptr noundef %str2, i64 noundef %n) #41
  ret i32 %call14
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @strncmp(ptr nocapture noundef, ptr nocapture noundef, i64 noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strncpy(ptr noundef %ret_pmd, ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef returned %dest, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %sub = add i64 %n, -1
  %cmp51.not = icmp eq i64 %sub, 0
  br i1 %cmp51.not, label %for.end, label %for.body.preheader

for.body.preheader:                               ; preds = %entry
  %0 = add i64 %n, 4294967295
  br label %for.body

for.body:                                         ; preds = %for.body.preheader, %for.inc
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.inc ]
  %arrayidx = getelementptr inbounds i8, ptr %src, i64 %indvars.iv
  %1 = load i8, ptr %arrayidx, align 1, !tbaa !45
  %cmp3 = icmp eq i8 %1, 0
  br i1 %cmp3, label %for.end, label %for.inc

for.inc:                                          ; preds = %for.body
  %indvars.iv.next = add nuw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %sub
  br i1 %exitcond.not, label %for.end, label %for.body, !llvm.loop !71

for.end:                                          ; preds = %for.inc, %for.body, %entry
  %i.0.lcssa = phi i64 [ 0, %entry ], [ %indvars.iv, %for.body ], [ %0, %for.inc ]
  %add = add i64 %i.0.lcssa, 1
  %conv5 = and i64 %add, 4294967295
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %conv5, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call6 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %call7 = tail call ptr @strncpy(ptr noundef %dest, ptr noundef %src, i64 noundef %n) #38
  %cmp8 = icmp eq ptr %dest, null
  br i1 %cmp8, label %if.then10, label %if.else

if.then10:                                        ; preds = %for.end
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end12, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then10
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %2 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %2, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %2, i64 0, i32 1
  %3 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %3, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %3, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %4 = load i32, ptr %2, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %4, 4
  tail call void @free(ptr noundef nonnull %2) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %5 = load ptr, ptr @stderr, align 8, !tbaa !9
  %6 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %7 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.6, ptr noundef %6, ptr noundef %7) #37
  %8 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %8, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %9 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %9, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end12

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end12

if.else:                                          ; preds = %for.end
  %call11 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %dest_pmd)
  br label %if.end12

if.end12:                                         ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then10, %if.else
  %cmp.i28 = icmp eq ptr %src_pmd, null
  br i1 %cmp.i28, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end12
  %pmdflag.i29 = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %10 = load i8, ptr %pmdflag.i29, align 8, !tbaa !14
  %cmp1.i30 = icmp eq i8 %10, 2
  br i1 %cmp1.i30, label %if.end.i.i.i31, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i31:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %11 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %11, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i31
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %11, i64 0, i32 1
  %12 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %12, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %12, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %13 = load i32, ptr %11, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %13, 4
  tail call void @free(ptr noundef nonnull %11) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %14 = load ptr, ptr @stderr, align 8, !tbaa !9
  %15 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %16 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef nonnull @.str.6, ptr noundef %15, ptr noundef %16) #37
  %17 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %17, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i31
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end12, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i32 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i32, label %__RV_pmd_free_null_ptr.exit50, label %if.end.i33

if.end.i33:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i34 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %18 = load i8, ptr %pmdflag.i34, align 8, !tbaa !14
  %cmp1.i35 = icmp eq i8 %18, 2
  br i1 %cmp1.i35, label %if.end.i.i.i36, label %__RV_pmd_free_null_ptr.exit50

if.end.i.i.i36:                                   ; preds = %if.end.i33
  %snda.i.i.i37 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %19 = load ptr, ptr %snda.i.i.i37, align 8, !tbaa !16
  %cmp.i.i.i.i38 = icmp eq ptr %19, null
  br i1 %cmp.i.i.i.i38, label %__RV_pmd_free.exit.i43, label %if.end.i.i.i.i39

if.end.i.i.i.i39:                                 ; preds = %if.end.i.i.i36
  %count.i.i.i.i40 = getelementptr inbounds %struct.__RV_stat_node, ptr %19, i64 0, i32 1
  %20 = load i64, ptr %count.i.i.i.i40, align 8, !tbaa !11
  switch i64 %20, label %if.else.i.i.i.i48 [
    i64 0, label %__RV_pmd_free.exit.i43
    i64 1, label %__RV_stat_node_dec.exit.i.i.i41
  ]

if.else.i.i.i.i48:                                ; preds = %if.end.i.i.i.i39
  %dec.i.i.i.i49 = add i64 %20, -1
  store i64 %dec.i.i.i.i49, ptr %count.i.i.i.i40, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i43

__RV_stat_node_dec.exit.i.i.i41:                  ; preds = %if.end.i.i.i.i39
  %21 = load i32, ptr %19, align 8, !tbaa !13
  %cmp7.i.not.i.i.i42 = icmp eq i32 %21, 4
  tail call void @free(ptr noundef nonnull %19) #38
  br i1 %cmp7.i.not.i.i.i42, label %if.then4.i.i.i44, label %__RV_pmd_free.exit.i43

if.then4.i.i.i44:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i41
  %22 = load ptr, ptr @stderr, align 8, !tbaa !9
  %23 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i45 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %24 = load ptr, ptr %bound.i.i.i45, align 8, !tbaa !18
  %call5.i.i.i46 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %22, ptr noundef nonnull @.str.6, ptr noundef %23, ptr noundef %24) #37
  %25 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i47 = add i64 %25, 1
  store i64 %inc.i.i.i47, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i43

__RV_pmd_free.exit.i43:                           ; preds = %if.then4.i.i.i44, %__RV_stat_node_dec.exit.i.i.i41, %if.else.i.i.i.i48, %if.end.i.i.i.i39, %if.end.i.i.i36
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit50

__RV_pmd_free_null_ptr.exit50:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i33, %__RV_pmd_free.exit.i43
  ret ptr %dest
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @strncpy(ptr noalias noundef returned writeonly, ptr noalias nocapture noundef readonly, i64 noundef) #26

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strpbrk(ptr noundef %ret_pmd, ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str1, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not.i53 = icmp eq i8 %0, 0
  br i1 %cmp.not.i53, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i55 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str1, %land.rhs.i.preheader ]
  %length.07.i54 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i54, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i55, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s1_line, i32 noundef %s1_col, ptr noundef %s1_name)
  %tobool.not5.i20 = icmp eq ptr %str2, null
  br i1 %tobool.not5.i20, label %__RV_sstrlen.exit29, label %land.rhs.i21.preheader

land.rhs.i21.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %str2, align 1, !tbaa !45
  %cmp.not.i2456 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2456, label %__RV_sstrlen.exit29, label %while.body.i25

while.body.i25:                                   ; preds = %land.rhs.i21.preheader, %while.body.i25
  %str.addr.06.i2358 = phi ptr [ %incdec.ptr.i27, %while.body.i25 ], [ %str2, %land.rhs.i21.preheader ]
  %length.07.i2257 = phi i32 [ %inc.i26, %while.body.i25 ], [ 0, %land.rhs.i21.preheader ]
  %inc.i26 = add nuw nsw i32 %length.07.i2257, 1
  %incdec.ptr.i27 = getelementptr inbounds i8, ptr %str.addr.06.i2358, i64 1
  %3 = load i8, ptr %incdec.ptr.i27, align 1, !tbaa !45
  %cmp.not.i24 = icmp eq i8 %3, 0
  br i1 %cmp.not.i24, label %__RV_sstrlen.exit29.loopexit, label %while.body.i25

__RV_sstrlen.exit29.loopexit:                     ; preds = %while.body.i25
  %4 = add nuw nsw i32 %length.07.i2257, 2
  %5 = zext i32 %4 to i64
  br label %__RV_sstrlen.exit29

__RV_sstrlen.exit29:                              ; preds = %__RV_sstrlen.exit29.loopexit, %land.rhs.i21.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i28 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i21.preheader ], [ %5, %__RV_sstrlen.exit29.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %length.0.lcssa.i28, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s2_line, i32 noundef %s2_col, ptr noundef %s2_name)
  %call6 = tail call ptr @strpbrk(ptr noundef %str1, ptr noundef %str2) #41
  %cmp = icmp eq ptr %call6, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit29
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %6 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %6, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %6, i64 0, i32 1
  %7 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %7, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %7, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %8 = load i32, ptr %6, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %8, 4
  tail call void @free(ptr noundef nonnull %6) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %9 = load ptr, ptr @stderr, align 8, !tbaa !9
  %10 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %11 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef nonnull @.str.6, ptr noundef %10, ptr noundef %11) #37
  %12 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %12, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %13 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %13, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit29
  %call8 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %str1_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i30 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i30, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %14 = load i8, ptr %pmdflag.i31, align 8, !tbaa !14
  %cmp1.i32 = icmp eq i8 %14, 2
  br i1 %cmp1.i32, label %if.end.i.i.i33, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i33:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %15 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %15, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i33
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %15, i64 0, i32 1
  %16 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %16, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %16, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %17 = load i32, ptr %15, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %17, 4
  tail call void @free(ptr noundef nonnull %15) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %18 = load ptr, ptr @stderr, align 8, !tbaa !9
  %19 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %20 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef nonnull @.str.6, ptr noundef %19, ptr noundef %20) #37
  %21 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %21, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i33
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i34 = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i34, label %__RV_pmd_free_null_ptr.exit52, label %if.end.i35

if.end.i35:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i36 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %22 = load i8, ptr %pmdflag.i36, align 8, !tbaa !14
  %cmp1.i37 = icmp eq i8 %22, 2
  br i1 %cmp1.i37, label %if.end.i.i.i38, label %__RV_pmd_free_null_ptr.exit52

if.end.i.i.i38:                                   ; preds = %if.end.i35
  %snda.i.i.i39 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %23 = load ptr, ptr %snda.i.i.i39, align 8, !tbaa !16
  %cmp.i.i.i.i40 = icmp eq ptr %23, null
  br i1 %cmp.i.i.i.i40, label %__RV_pmd_free.exit.i45, label %if.end.i.i.i.i41

if.end.i.i.i.i41:                                 ; preds = %if.end.i.i.i38
  %count.i.i.i.i42 = getelementptr inbounds %struct.__RV_stat_node, ptr %23, i64 0, i32 1
  %24 = load i64, ptr %count.i.i.i.i42, align 8, !tbaa !11
  switch i64 %24, label %if.else.i.i.i.i50 [
    i64 0, label %__RV_pmd_free.exit.i45
    i64 1, label %__RV_stat_node_dec.exit.i.i.i43
  ]

if.else.i.i.i.i50:                                ; preds = %if.end.i.i.i.i41
  %dec.i.i.i.i51 = add i64 %24, -1
  store i64 %dec.i.i.i.i51, ptr %count.i.i.i.i42, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i45

__RV_stat_node_dec.exit.i.i.i43:                  ; preds = %if.end.i.i.i.i41
  %25 = load i32, ptr %23, align 8, !tbaa !13
  %cmp7.i.not.i.i.i44 = icmp eq i32 %25, 4
  tail call void @free(ptr noundef nonnull %23) #38
  br i1 %cmp7.i.not.i.i.i44, label %if.then4.i.i.i46, label %__RV_pmd_free.exit.i45

if.then4.i.i.i46:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i43
  %26 = load ptr, ptr @stderr, align 8, !tbaa !9
  %27 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %28 = load ptr, ptr %bound.i.i.i47, align 8, !tbaa !18
  %call5.i.i.i48 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef nonnull @.str.6, ptr noundef %27, ptr noundef %28) #37
  %29 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i49 = add i64 %29, 1
  store i64 %inc.i.i.i49, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i45

__RV_pmd_free.exit.i45:                           ; preds = %if.then4.i.i.i46, %__RV_stat_node_dec.exit.i.i.i43, %if.else.i.i.i.i50, %if.end.i.i.i.i41, %if.end.i.i.i38
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit52

__RV_pmd_free_null_ptr.exit52:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i35, %__RV_pmd_free.exit.i45
  ret ptr %call6
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare ptr @strpbrk(ptr noundef, ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strrchr(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %str, i32 noundef %c, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i15 = icmp eq i8 %0, 0
  br i1 %cmp.not.i15, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i17 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %land.rhs.i.preheader ]
  %length.07.i16 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i16, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i17, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i16, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef %str, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call2 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %str, i32 noundef %c) #41
  %cmp = icmp eq ptr %call2, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit
  %call4 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %str_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i11 = icmp eq ptr %str_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i12 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %12 = load i8, ptr %pmdflag.i12, align 8, !tbaa !14
  %cmp1.i13 = icmp eq i8 %12, 2
  br i1 %cmp1.i13, label %if.end.i.i.i14, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i14:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %13, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i14
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %14, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %19, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i14
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  ret ptr %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare ptr @strrchr(ptr noundef, i32 noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strsignal(ptr noundef %ret_pmd, i32 noundef %__sig) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @strsignal(i32 noundef %__sig) #38
  %cmp = icmp eq ptr %call, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %0 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %0, i64 0, i32 1
  %1 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %1, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %1, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %2 = load i32, ptr %0, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %2, 4
  tail call void @free(ptr noundef nonnull %0) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %3 = load ptr, ptr @stderr, align 8, !tbaa !9
  %4 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %5 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef nonnull @.str.6, ptr noundef %4, ptr noundef %5) #37
  %6 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %6, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %7 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %7, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %entry
  %8 = load ptr, ptr @__RV_library_sa, align 8, !tbaa !9
  %9 = load i8, ptr %call, align 1, !tbaa !45
  %cmp.not.i9 = icmp eq i8 %9, 0
  br i1 %cmp.not.i9, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %if.else, %while.body.i
  %str.addr.06.i11 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %call, %if.else ]
  %length.07.i10 = phi i32 [ %inc.i, %while.body.i ], [ 0, %if.else ]
  %inc.i = add nuw nsw i32 %length.07.i10, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i11, i64 1
  %10 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %10, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %11 = zext i32 %inc.i to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %if.else
  %length.07.i.lcssa = phi i64 [ 0, %if.else ], [ %11, %__RV_sstrlen.exit.loopexit ]
  %add.ptr = getelementptr inbounds i8, ptr %call, i64 %length.07.i.lcssa
  %add.ptr2 = getelementptr inbounds i8, ptr %add.ptr, i64 1
  %call3 = tail call ptr @__RV_pmd_set(ptr noundef %ret_pmd, ptr noundef %8, i32 noundef 0, ptr noundef nonnull %call, ptr noundef nonnull %add.ptr2)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %__RV_sstrlen.exit
  ret ptr %call
}

; Function Attrs: nounwind
declare ptr @strsignal(i32 noundef) local_unnamed_addr #16

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_strspn(ptr noundef %str1_pmd, ptr noundef %str2_pmd, ptr noundef %str1, ptr noundef %str2, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %t_line, i32 noundef %t_col, ptr noundef %t_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %str1, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %str1, align 1, !tbaa !45
  %cmp.not.i44 = icmp eq i8 %0, 0
  br i1 %cmp.not.i44, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i46 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str1, %land.rhs.i.preheader ]
  %length.07.i45 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i45, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i46, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit.loopexit, label %while.body.i

__RV_sstrlen.exit.loopexit:                       ; preds = %while.body.i
  %2 = add nuw nsw i32 %length.07.i45, 2
  %3 = zext i32 %2 to i64
  br label %__RV_sstrlen.exit

__RV_sstrlen.exit:                                ; preds = %__RV_sstrlen.exit.loopexit, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i64 [ 1, %entry ], [ 1, %land.rhs.i.preheader ], [ %3, %__RV_sstrlen.exit.loopexit ]
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %str1_pmd, ptr noundef %str1, i64 noundef %length.0.lcssa.i, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %tobool.not5.i15 = icmp eq ptr %str2, null
  br i1 %tobool.not5.i15, label %__RV_sstrlen.exit24, label %land.rhs.i16.preheader

land.rhs.i16.preheader:                           ; preds = %__RV_sstrlen.exit
  %4 = load i8, ptr %str2, align 1, !tbaa !45
  %cmp.not.i1947 = icmp eq i8 %4, 0
  br i1 %cmp.not.i1947, label %__RV_sstrlen.exit24, label %while.body.i20

while.body.i20:                                   ; preds = %land.rhs.i16.preheader, %while.body.i20
  %str.addr.06.i1849 = phi ptr [ %incdec.ptr.i22, %while.body.i20 ], [ %str2, %land.rhs.i16.preheader ]
  %length.07.i1748 = phi i32 [ %inc.i21, %while.body.i20 ], [ 0, %land.rhs.i16.preheader ]
  %inc.i21 = add nuw nsw i32 %length.07.i1748, 1
  %incdec.ptr.i22 = getelementptr inbounds i8, ptr %str.addr.06.i1849, i64 1
  %5 = load i8, ptr %incdec.ptr.i22, align 1, !tbaa !45
  %cmp.not.i19 = icmp eq i8 %5, 0
  br i1 %cmp.not.i19, label %__RV_sstrlen.exit24.loopexit, label %while.body.i20

__RV_sstrlen.exit24.loopexit:                     ; preds = %while.body.i20
  %6 = add nuw nsw i32 %length.07.i1748, 2
  %7 = zext i32 %6 to i64
  br label %__RV_sstrlen.exit24

__RV_sstrlen.exit24:                              ; preds = %__RV_sstrlen.exit24.loopexit, %land.rhs.i16.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i23 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i16.preheader ], [ %7, %__RV_sstrlen.exit24.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %str2_pmd, ptr noundef %str2, i64 noundef %length.0.lcssa.i23, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %t_line, i32 noundef %t_col, ptr noundef %t_name)
  %cmp.i = icmp eq ptr %str1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_sstrlen.exit24
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %str1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %str1_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %str1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_sstrlen.exit24, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i25 = icmp eq ptr %str2_pmd, null
  br i1 %cmp.i25, label %__RV_pmd_free_null_ptr.exit43, label %if.end.i26

if.end.i26:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i27 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 3
  %16 = load i8, ptr %pmdflag.i27, align 8, !tbaa !14
  %cmp1.i28 = icmp eq i8 %16, 2
  br i1 %cmp1.i28, label %if.end.i.i.i29, label %__RV_pmd_free_null_ptr.exit43

if.end.i.i.i29:                                   ; preds = %if.end.i26
  %snda.i.i.i30 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 2
  %17 = load ptr, ptr %snda.i.i.i30, align 8, !tbaa !16
  %cmp.i.i.i.i31 = icmp eq ptr %17, null
  br i1 %cmp.i.i.i.i31, label %__RV_pmd_free.exit.i36, label %if.end.i.i.i.i32

if.end.i.i.i.i32:                                 ; preds = %if.end.i.i.i29
  %count.i.i.i.i33 = getelementptr inbounds %struct.__RV_stat_node, ptr %17, i64 0, i32 1
  %18 = load i64, ptr %count.i.i.i.i33, align 8, !tbaa !11
  switch i64 %18, label %if.else.i.i.i.i41 [
    i64 0, label %__RV_pmd_free.exit.i36
    i64 1, label %__RV_stat_node_dec.exit.i.i.i34
  ]

if.else.i.i.i.i41:                                ; preds = %if.end.i.i.i.i32
  %dec.i.i.i.i42 = add i64 %18, -1
  store i64 %dec.i.i.i.i42, ptr %count.i.i.i.i33, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i36

__RV_stat_node_dec.exit.i.i.i34:                  ; preds = %if.end.i.i.i.i32
  %19 = load i32, ptr %17, align 8, !tbaa !13
  %cmp7.i.not.i.i.i35 = icmp eq i32 %19, 4
  tail call void @free(ptr noundef nonnull %17) #38
  br i1 %cmp7.i.not.i.i.i35, label %if.then4.i.i.i37, label %__RV_pmd_free.exit.i36

if.then4.i.i.i37:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i34
  %20 = load ptr, ptr @stderr, align 8, !tbaa !9
  %21 = load ptr, ptr %str2_pmd, align 8, !tbaa !17
  %bound.i.i.i38 = getelementptr inbounds %struct.__RV_pmd, ptr %str2_pmd, i64 0, i32 1
  %22 = load ptr, ptr %bound.i.i.i38, align 8, !tbaa !18
  %call5.i.i.i39 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef nonnull @.str.6, ptr noundef %21, ptr noundef %22) #37
  %23 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i40 = add i64 %23, 1
  store i64 %inc.i.i.i40, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i36

__RV_pmd_free.exit.i36:                           ; preds = %if.then4.i.i.i37, %__RV_stat_node_dec.exit.i.i.i34, %if.else.i.i.i.i41, %if.end.i.i.i.i32, %if.end.i.i.i29
  tail call void @free(ptr noundef nonnull %str2_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit43

__RV_pmd_free_null_ptr.exit43:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i26, %__RV_pmd_free.exit.i36
  %call6 = tail call i64 @strspn(ptr noundef %str1, ptr noundef %str2) #41
  ret i64 %call6
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strspn(ptr nocapture noundef, ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strstr(ptr noundef %ret_pmd, ptr noundef %haystack_pmd, ptr noundef %needle_pmd, ptr noundef %haystack, ptr noundef %needle, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %h_line, i32 noundef %h_col, ptr noundef %h_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name) local_unnamed_addr #0 {
entry:
  %tobool.not5.i = icmp eq ptr %haystack, null
  br i1 %tobool.not5.i, label %__RV_sstrlen.exit, label %land.rhs.i.preheader

land.rhs.i.preheader:                             ; preds = %entry
  %0 = load i8, ptr %haystack, align 1, !tbaa !45
  %cmp.not.i53 = icmp eq i8 %0, 0
  br i1 %cmp.not.i53, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %land.rhs.i.preheader, %while.body.i
  %str.addr.06.i55 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %haystack, %land.rhs.i.preheader ]
  %length.07.i54 = phi i32 [ %inc.i, %while.body.i ], [ 0, %land.rhs.i.preheader ]
  %inc.i = add nuw nsw i32 %length.07.i54, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i55, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %land.rhs.i.preheader, %entry
  %length.0.lcssa.i = phi i32 [ 0, %entry ], [ 0, %land.rhs.i.preheader ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.0.lcssa.i, 1
  %conv = zext i32 %add to i64
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %haystack_pmd, ptr noundef %haystack, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %h_line, i32 noundef %h_col, ptr noundef %h_name)
  %tobool.not5.i20 = icmp eq ptr %needle, null
  br i1 %tobool.not5.i20, label %__RV_sstrlen.exit29, label %land.rhs.i21.preheader

land.rhs.i21.preheader:                           ; preds = %__RV_sstrlen.exit
  %2 = load i8, ptr %needle, align 1, !tbaa !45
  %cmp.not.i2456 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2456, label %__RV_sstrlen.exit29, label %while.body.i25

while.body.i25:                                   ; preds = %land.rhs.i21.preheader, %while.body.i25
  %str.addr.06.i2358 = phi ptr [ %incdec.ptr.i27, %while.body.i25 ], [ %needle, %land.rhs.i21.preheader ]
  %length.07.i2257 = phi i32 [ %inc.i26, %while.body.i25 ], [ 0, %land.rhs.i21.preheader ]
  %inc.i26 = add nuw nsw i32 %length.07.i2257, 1
  %incdec.ptr.i27 = getelementptr inbounds i8, ptr %str.addr.06.i2358, i64 1
  %3 = load i8, ptr %incdec.ptr.i27, align 1, !tbaa !45
  %cmp.not.i24 = icmp eq i8 %3, 0
  br i1 %cmp.not.i24, label %__RV_sstrlen.exit29.loopexit, label %while.body.i25

__RV_sstrlen.exit29.loopexit:                     ; preds = %while.body.i25
  %4 = add nuw nsw i32 %length.07.i2257, 2
  %5 = zext i32 %4 to i64
  br label %__RV_sstrlen.exit29

__RV_sstrlen.exit29:                              ; preds = %__RV_sstrlen.exit29.loopexit, %land.rhs.i21.preheader, %__RV_sstrlen.exit
  %length.0.lcssa.i28 = phi i64 [ 1, %__RV_sstrlen.exit ], [ 1, %land.rhs.i21.preheader ], [ %5, %__RV_sstrlen.exit29.loopexit ]
  %call5 = tail call ptr @__RV_check_dpv(ptr noundef %needle_pmd, ptr noundef %needle, i64 noundef %length.0.lcssa.i28, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %n_line, i32 noundef %n_col, ptr noundef %n_name)
  %call6 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %haystack, ptr noundef nonnull dereferenceable(1) %needle) #41
  %cmp = icmp eq ptr %call6, null
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %__RV_sstrlen.exit29
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp.i, label %if.end, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %6 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %6, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %6, i64 0, i32 1
  %7 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %7, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %7, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %8 = load i32, ptr %6, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %8, 4
  tail call void @free(ptr noundef nonnull %6) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %9 = load ptr, ptr @stderr, align 8, !tbaa !9
  %10 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %11 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef nonnull @.str.6, ptr noundef %10, ptr noundef %11) #37
  %12 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %12, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %13 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %13, 0
  br i1 %cmp1.i, label %if.then3.i, label %if.end

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %if.end

if.else:                                          ; preds = %__RV_sstrlen.exit29
  %call8 = tail call ptr @__RV_pmd_cp_pmd(ptr noundef %ret_pmd, ptr noundef %haystack_pmd)
  br label %if.end

if.end:                                           ; preds = %if.then3.i, %__RV_pmd_dc_snda.exit.i, %if.then, %if.else
  %cmp.i30 = icmp eq ptr %haystack_pmd, null
  br i1 %cmp.i30, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %if.end
  %pmdflag.i31 = getelementptr inbounds %struct.__RV_pmd, ptr %haystack_pmd, i64 0, i32 3
  %14 = load i8, ptr %pmdflag.i31, align 8, !tbaa !14
  %cmp1.i32 = icmp eq i8 %14, 2
  br i1 %cmp1.i32, label %if.end.i.i.i33, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i33:                                   ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %haystack_pmd, i64 0, i32 2
  %15 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %15, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i33
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %15, i64 0, i32 1
  %16 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %16, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %16, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %17 = load i32, ptr %15, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %17, 4
  tail call void @free(ptr noundef nonnull %15) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %18 = load ptr, ptr @stderr, align 8, !tbaa !9
  %19 = load ptr, ptr %haystack_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %haystack_pmd, i64 0, i32 1
  %20 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef nonnull @.str.6, ptr noundef %19, ptr noundef %20) #37
  %21 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %21, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i33
  tail call void @free(ptr noundef nonnull %haystack_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i34 = icmp eq ptr %needle_pmd, null
  br i1 %cmp.i34, label %__RV_pmd_free_null_ptr.exit52, label %if.end.i35

if.end.i35:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i36 = getelementptr inbounds %struct.__RV_pmd, ptr %needle_pmd, i64 0, i32 3
  %22 = load i8, ptr %pmdflag.i36, align 8, !tbaa !14
  %cmp1.i37 = icmp eq i8 %22, 2
  br i1 %cmp1.i37, label %if.end.i.i.i38, label %__RV_pmd_free_null_ptr.exit52

if.end.i.i.i38:                                   ; preds = %if.end.i35
  %snda.i.i.i39 = getelementptr inbounds %struct.__RV_pmd, ptr %needle_pmd, i64 0, i32 2
  %23 = load ptr, ptr %snda.i.i.i39, align 8, !tbaa !16
  %cmp.i.i.i.i40 = icmp eq ptr %23, null
  br i1 %cmp.i.i.i.i40, label %__RV_pmd_free.exit.i45, label %if.end.i.i.i.i41

if.end.i.i.i.i41:                                 ; preds = %if.end.i.i.i38
  %count.i.i.i.i42 = getelementptr inbounds %struct.__RV_stat_node, ptr %23, i64 0, i32 1
  %24 = load i64, ptr %count.i.i.i.i42, align 8, !tbaa !11
  switch i64 %24, label %if.else.i.i.i.i50 [
    i64 0, label %__RV_pmd_free.exit.i45
    i64 1, label %__RV_stat_node_dec.exit.i.i.i43
  ]

if.else.i.i.i.i50:                                ; preds = %if.end.i.i.i.i41
  %dec.i.i.i.i51 = add i64 %24, -1
  store i64 %dec.i.i.i.i51, ptr %count.i.i.i.i42, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i45

__RV_stat_node_dec.exit.i.i.i43:                  ; preds = %if.end.i.i.i.i41
  %25 = load i32, ptr %23, align 8, !tbaa !13
  %cmp7.i.not.i.i.i44 = icmp eq i32 %25, 4
  tail call void @free(ptr noundef nonnull %23) #38
  br i1 %cmp7.i.not.i.i.i44, label %if.then4.i.i.i46, label %__RV_pmd_free.exit.i45

if.then4.i.i.i46:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i43
  %26 = load ptr, ptr @stderr, align 8, !tbaa !9
  %27 = load ptr, ptr %needle_pmd, align 8, !tbaa !17
  %bound.i.i.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %needle_pmd, i64 0, i32 1
  %28 = load ptr, ptr %bound.i.i.i47, align 8, !tbaa !18
  %call5.i.i.i48 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef nonnull @.str.6, ptr noundef %27, ptr noundef %28) #37
  %29 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i49 = add i64 %29, 1
  store i64 %inc.i.i.i49, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i45

__RV_pmd_free.exit.i45:                           ; preds = %if.then4.i.i.i46, %__RV_stat_node_dec.exit.i.i.i43, %if.else.i.i.i.i50, %if.end.i.i.i.i41, %if.end.i.i.i38
  tail call void @free(ptr noundef nonnull %needle_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit52

__RV_pmd_free_null_ptr.exit52:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i35, %__RV_pmd_free.exit.i45
  ret ptr %call6
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr noundef, ptr nocapture noundef) #28

; Function Attrs: nounwind uwtable
define dso_local ptr @_RV_strtok(ptr noundef %ret_pmd, ptr noundef %str_pmd, ptr noundef %delim_pmd, ptr noundef %str, ptr noundef %delim, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name) local_unnamed_addr #0 {
entry:
  %tobool.not = icmp eq ptr %str, null
  br i1 %tobool.not, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  %call = tail call ptr @__RV_pmd_cp_pmd(ptr noundef nonnull @_RV_strtok.pmd, ptr noundef %str_pmd)
  %0 = load i8, ptr %str, align 1, !tbaa !45
  %cmp.not.i61 = icmp eq i8 %0, 0
  br i1 %cmp.not.i61, label %__RV_sstrlen.exit, label %while.body.i

while.body.i:                                     ; preds = %if.then, %while.body.i
  %str.addr.06.i63 = phi ptr [ %incdec.ptr.i, %while.body.i ], [ %str, %if.then ]
  %length.07.i62 = phi i32 [ %inc.i, %while.body.i ], [ 0, %if.then ]
  %inc.i = add nuw nsw i32 %length.07.i62, 1
  %incdec.ptr.i = getelementptr inbounds i8, ptr %str.addr.06.i63, i64 1
  %1 = load i8, ptr %incdec.ptr.i, align 1, !tbaa !45
  %cmp.not.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i, label %__RV_sstrlen.exit, label %while.body.i

__RV_sstrlen.exit:                                ; preds = %while.body.i, %if.then
  %length.07.i.lcssa = phi i32 [ 0, %if.then ], [ %inc.i, %while.body.i ]
  %add = add nuw nsw i32 %length.07.i.lcssa, 1
  %conv = zext i32 %add to i64
  %call2 = tail call ptr @__RV_check_dpv(ptr noundef %str_pmd, ptr noundef nonnull %str, i64 noundef %conv, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  br label %if.end

if.end:                                           ; preds = %__RV_sstrlen.exit, %entry
  %tobool.not5.i24 = icmp eq ptr %delim, null
  br i1 %tobool.not5.i24, label %__RV_sstrlen.exit33, label %land.rhs.i25.preheader

land.rhs.i25.preheader:                           ; preds = %if.end
  %2 = load i8, ptr %delim, align 1, !tbaa !45
  %cmp.not.i2864 = icmp eq i8 %2, 0
  br i1 %cmp.not.i2864, label %__RV_sstrlen.exit33, label %while.body.i29

while.body.i29:                                   ; preds = %land.rhs.i25.preheader, %while.body.i29
  %str.addr.06.i2766 = phi ptr [ %incdec.ptr.i31, %while.body.i29 ], [ %delim, %land.rhs.i25.preheader ]
  %length.07.i2665 = phi i32 [ %inc.i30, %while.body.i29 ], [ 0, %land.rhs.i25.preheader ]
  %inc.i30 = add nuw nsw i32 %length.07.i2665, 1
  %incdec.ptr.i31 = getelementptr inbounds i8, ptr %str.addr.06.i2766, i64 1
  %3 = load i8, ptr %incdec.ptr.i31, align 1, !tbaa !45
  %cmp.not.i28 = icmp eq i8 %3, 0
  br i1 %cmp.not.i28, label %__RV_sstrlen.exit33, label %while.body.i29

__RV_sstrlen.exit33:                              ; preds = %while.body.i29, %land.rhs.i25.preheader, %if.end
  %length.0.lcssa.i32 = phi i32 [ 0, %if.end ], [ 0, %land.rhs.i25.preheader ], [ %inc.i30, %while.body.i29 ]
  %add4 = add nuw nsw i32 %length.0.lcssa.i32, 1
  %conv5 = zext i32 %add4 to i64
  %call6 = tail call ptr @__RV_check_dpv(ptr noundef %delim_pmd, ptr noundef %delim, i64 noundef %conv5, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %call7 = tail call ptr @strtok(ptr noundef %str, ptr noundef %delim) #38
  %cmp = icmp eq ptr %call7, null
  %cmp.i = icmp eq ptr %ret_pmd, null
  br i1 %cmp, label %if.then9, label %if.else

if.then9:                                         ; preds = %__RV_sstrlen.exit33
  br i1 %cmp.i, label %if.end11, label %if.end.i.i

if.end.i.i:                                       ; preds = %if.then9
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %4 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %if.end.i.i
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %4, i64 0, i32 1
  %5 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %5, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i
  %dec.i.i.i = add i64 %5, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i
  %6 = load i32, ptr %4, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %6, 4
  tail call void @free(ptr noundef nonnull %4) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %7 = load ptr, ptr @stderr, align 8, !tbaa !9
  %8 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %9 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %7, ptr noundef nonnull @.str.6, ptr noundef %8, ptr noundef %9) #37
  %10 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i = add i64 %10, 1
  store i64 %inc.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i, %if.end.i.i
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %ret_pmd, i8 0, i64 24, i1 false)
  %11 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %11, 0
  br i1 %cmp1.i, label %if.end11.sink.split, label %if.end11

if.else:                                          ; preds = %__RV_sstrlen.exit33
  br i1 %cmp.i, label %if.end11, label %if.end.i

if.end.i:                                         ; preds = %if.else
  %12 = load ptr, ptr getelementptr inbounds (%struct.__RV_pmd, ptr @_RV_strtok.pmd, i64 0, i32 2), align 16, !tbaa !16
  %snda1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 2
  %13 = load ptr, ptr %snda1.i.i, align 8, !tbaa !16
  %cmp2.i.i = icmp eq ptr %13, %12
  br i1 %cmp2.i.i, label %__RV_pmd_c_snda.exit.i, label %if.end.i.i23.i

if.end.i.i23.i:                                   ; preds = %if.end.i
  %cmp.i.i.i24.i = icmp eq ptr %13, null
  br i1 %cmp.i.i.i24.i, label %__RV_pmd_dc_snda.exit.i29.i, label %if.end.i.i.i25.i

if.end.i.i.i25.i:                                 ; preds = %if.end.i.i23.i
  %count.i.i.i26.i = getelementptr inbounds %struct.__RV_stat_node, ptr %13, i64 0, i32 1
  %14 = load i64, ptr %count.i.i.i26.i, align 8, !tbaa !11
  switch i64 %14, label %if.else.i.i.i34.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i29.i
    i64 1, label %__RV_stat_node_dec.exit.i.i27.i
  ]

if.else.i.i.i34.i:                                ; preds = %if.end.i.i.i25.i
  %dec.i.i.i35.i = add i64 %14, -1
  store i64 %dec.i.i.i35.i, ptr %count.i.i.i26.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i29.i

__RV_stat_node_dec.exit.i.i27.i:                  ; preds = %if.end.i.i.i25.i
  %15 = load i32, ptr %13, align 8, !tbaa !13
  %cmp7.i.not.i.i28.i = icmp eq i32 %15, 4
  tail call void @free(ptr noundef nonnull %13) #38
  br i1 %cmp7.i.not.i.i28.i, label %if.then4.i.i30.i, label %__RV_pmd_dc_snda.exit.i29.i

if.then4.i.i30.i:                                 ; preds = %__RV_stat_node_dec.exit.i.i27.i
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %17 = load ptr, ptr %ret_pmd, align 8, !tbaa !17
  %bound.i.i31.i = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 1
  %18 = load ptr, ptr %bound.i.i31.i, align 8, !tbaa !18
  %call5.i.i32.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.6, ptr noundef %17, ptr noundef %18) #37
  %19 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i33.i = add i64 %19, 1
  store i64 %inc.i.i33.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i29.i

__RV_pmd_dc_snda.exit.i29.i:                      ; preds = %if.then4.i.i30.i, %__RV_stat_node_dec.exit.i.i27.i, %if.else.i.i.i34.i, %if.end.i.i.i25.i, %if.end.i.i23.i
  store ptr %12, ptr %snda1.i.i, align 8, !tbaa !16
  %cmp.i9.i.i = icmp eq ptr %12, null
  br i1 %cmp.i9.i.i, label %__RV_pmd_c_snda.exit.i, label %if.end.i10.i.i

if.end.i10.i.i:                                   ; preds = %__RV_pmd_dc_snda.exit.i29.i
  %count.i.i.i35 = getelementptr inbounds %struct.__RV_stat_node, ptr %12, i64 0, i32 1
  %20 = load i64, ptr %count.i.i.i35, align 8, !tbaa !11
  %inc.i11.i.i = add i64 %20, 1
  store i64 %inc.i11.i.i, ptr %count.i.i.i35, align 8, !tbaa !11
  br label %__RV_pmd_c_snda.exit.i

__RV_pmd_c_snda.exit.i:                           ; preds = %if.end.i10.i.i, %__RV_pmd_dc_snda.exit.i29.i, %if.end.i
  %21 = load <2 x ptr>, ptr @_RV_strtok.pmd, align 16, !tbaa !9
  store <2 x ptr> %21, ptr %ret_pmd, align 8, !tbaa !9
  %pmdflag.i36 = getelementptr inbounds %struct.__RV_pmd, ptr %ret_pmd, i64 0, i32 3
  %22 = load i8, ptr %pmdflag.i36, align 8, !tbaa !14
  %cmp5.i = icmp eq i8 %22, 0
  br i1 %cmp5.i, label %if.end11.sink.split, label %if.end11

if.end11.sink.split:                              ; preds = %__RV_pmd_c_snda.exit.i, %__RV_pmd_dc_snda.exit.i
  %pmdflag.i36.sink = phi ptr [ %pmdflag.i, %__RV_pmd_dc_snda.exit.i ], [ %pmdflag.i36, %__RV_pmd_c_snda.exit.i ]
  store i8 1, ptr %pmdflag.i36.sink, align 8, !tbaa !14
  br label %if.end11

if.end11:                                         ; preds = %if.end11.sink.split, %__RV_pmd_c_snda.exit.i, %if.else, %__RV_pmd_dc_snda.exit.i, %if.then9
  %cmp.i37 = icmp eq ptr %delim_pmd, null
  br i1 %cmp.i37, label %__RV_pmd_free_null_ptr.exit, label %if.end.i38

if.end.i38:                                       ; preds = %if.end11
  %pmdflag.i39 = getelementptr inbounds %struct.__RV_pmd, ptr %delim_pmd, i64 0, i32 3
  %23 = load i8, ptr %pmdflag.i39, align 8, !tbaa !14
  %cmp1.i40 = icmp eq i8 %23, 2
  br i1 %cmp1.i40, label %if.end.i.i.i41, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i41:                                   ; preds = %if.end.i38
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %delim_pmd, i64 0, i32 2
  %24 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %24, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i41
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %24, i64 0, i32 1
  %25 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %25, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %25, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %26 = load i32, ptr %24, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %26, 4
  tail call void @free(ptr noundef nonnull %24) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %27 = load ptr, ptr @stderr, align 8, !tbaa !9
  %28 = load ptr, ptr %delim_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %delim_pmd, i64 0, i32 1
  %29 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %27, ptr noundef nonnull @.str.6, ptr noundef %28, ptr noundef %29) #37
  %30 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %30, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i41
  tail call void @free(ptr noundef nonnull %delim_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %if.end11, %if.end.i38, %__RV_pmd_free.exit.i
  %cmp.i42 = icmp eq ptr %str_pmd, null
  br i1 %cmp.i42, label %__RV_pmd_free_null_ptr.exit60, label %if.end.i43

if.end.i43:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i44 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 3
  %31 = load i8, ptr %pmdflag.i44, align 8, !tbaa !14
  %cmp1.i45 = icmp eq i8 %31, 2
  br i1 %cmp1.i45, label %if.end.i.i.i46, label %__RV_pmd_free_null_ptr.exit60

if.end.i.i.i46:                                   ; preds = %if.end.i43
  %snda.i.i.i47 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 2
  %32 = load ptr, ptr %snda.i.i.i47, align 8, !tbaa !16
  %cmp.i.i.i.i48 = icmp eq ptr %32, null
  br i1 %cmp.i.i.i.i48, label %__RV_pmd_free.exit.i53, label %if.end.i.i.i.i49

if.end.i.i.i.i49:                                 ; preds = %if.end.i.i.i46
  %count.i.i.i.i50 = getelementptr inbounds %struct.__RV_stat_node, ptr %32, i64 0, i32 1
  %33 = load i64, ptr %count.i.i.i.i50, align 8, !tbaa !11
  switch i64 %33, label %if.else.i.i.i.i58 [
    i64 0, label %__RV_pmd_free.exit.i53
    i64 1, label %__RV_stat_node_dec.exit.i.i.i51
  ]

if.else.i.i.i.i58:                                ; preds = %if.end.i.i.i.i49
  %dec.i.i.i.i59 = add i64 %33, -1
  store i64 %dec.i.i.i.i59, ptr %count.i.i.i.i50, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i53

__RV_stat_node_dec.exit.i.i.i51:                  ; preds = %if.end.i.i.i.i49
  %34 = load i32, ptr %32, align 8, !tbaa !13
  %cmp7.i.not.i.i.i52 = icmp eq i32 %34, 4
  tail call void @free(ptr noundef nonnull %32) #38
  br i1 %cmp7.i.not.i.i.i52, label %if.then4.i.i.i54, label %__RV_pmd_free.exit.i53

if.then4.i.i.i54:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i51
  %35 = load ptr, ptr @stderr, align 8, !tbaa !9
  %36 = load ptr, ptr %str_pmd, align 8, !tbaa !17
  %bound.i.i.i55 = getelementptr inbounds %struct.__RV_pmd, ptr %str_pmd, i64 0, i32 1
  %37 = load ptr, ptr %bound.i.i.i55, align 8, !tbaa !18
  %call5.i.i.i56 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %35, ptr noundef nonnull @.str.6, ptr noundef %36, ptr noundef %37) #37
  %38 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i57 = add i64 %38, 1
  store i64 %inc.i.i.i57, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i53

__RV_pmd_free.exit.i53:                           ; preds = %if.then4.i.i.i54, %__RV_stat_node_dec.exit.i.i.i51, %if.else.i.i.i.i58, %if.end.i.i.i.i49, %if.end.i.i.i46
  tail call void @free(ptr noundef nonnull %str_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit60

__RV_pmd_free_null_ptr.exit60:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i43, %__RV_pmd_free.exit.i53
  ret ptr %call7
}

; Function Attrs: mustprogress nofree nounwind willreturn
declare ptr @strtok(ptr noundef, ptr nocapture noundef readonly) #33

; Function Attrs: nounwind uwtable
define dso_local i64 @_RV_strxfrm(ptr noundef %dest_pmd, ptr noundef %src_pmd, ptr noundef %dest, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_check_dpv(ptr noundef %src_pmd, ptr noundef %src, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %s_line, i32 noundef %s_col, ptr noundef %s_name)
  %call1 = tail call ptr @__RV_check_dpv(ptr noundef %dest_pmd, ptr noundef %dest, i64 noundef %n, ptr noundef %file_name, ptr noundef %func_name, i32 noundef %d_line, i32 noundef %d_col, ptr noundef %d_name)
  %cmp.i = icmp eq ptr %src_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 3
  %0 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %0, 2
  br i1 %cmp1.i, label %if.end.i.i.i, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i:                                     ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 2
  %1 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %1, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i.i
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %1, i64 0, i32 1
  %2 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %2, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i
  %dec.i.i.i.i = add i64 %2, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i
  %3 = load i32, ptr %1, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %3, 4
  tail call void @free(ptr noundef nonnull %1) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = load ptr, ptr %src_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %src_pmd, i64 0, i32 1
  %6 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.6, ptr noundef %5, ptr noundef %6) #37
  %7 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %7, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i, %if.end.i.i.i
  tail call void @free(ptr noundef nonnull %src_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %entry, %if.end.i, %__RV_pmd_free.exit.i
  %cmp.i11 = icmp eq ptr %dest_pmd, null
  br i1 %cmp.i11, label %__RV_pmd_free_null_ptr.exit29, label %if.end.i12

if.end.i12:                                       ; preds = %__RV_pmd_free_null_ptr.exit
  %pmdflag.i13 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i13, align 8, !tbaa !14
  %cmp1.i14 = icmp eq i8 %8, 2
  br i1 %cmp1.i14, label %if.end.i.i.i15, label %__RV_pmd_free_null_ptr.exit29

if.end.i.i.i15:                                   ; preds = %if.end.i12
  %snda.i.i.i16 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i16, align 8, !tbaa !16
  %cmp.i.i.i.i17 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i17, label %__RV_pmd_free.exit.i22, label %if.end.i.i.i.i18

if.end.i.i.i.i18:                                 ; preds = %if.end.i.i.i15
  %count.i.i.i.i19 = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i19, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i27 [
    i64 0, label %__RV_pmd_free.exit.i22
    i64 1, label %__RV_stat_node_dec.exit.i.i.i20
  ]

if.else.i.i.i.i27:                                ; preds = %if.end.i.i.i.i18
  %dec.i.i.i.i28 = add i64 %10, -1
  store i64 %dec.i.i.i.i28, ptr %count.i.i.i.i19, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i22

__RV_stat_node_dec.exit.i.i.i20:                  ; preds = %if.end.i.i.i.i18
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i21 = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i21, label %if.then4.i.i.i23, label %__RV_pmd_free.exit.i22

if.then4.i.i.i23:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i20
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %dest_pmd, align 8, !tbaa !17
  %bound.i.i.i24 = getelementptr inbounds %struct.__RV_pmd, ptr %dest_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i24, align 8, !tbaa !18
  %call5.i.i.i25 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i26 = add i64 %15, 1
  store i64 %inc.i.i.i26, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i22

__RV_pmd_free.exit.i22:                           ; preds = %if.then4.i.i.i23, %__RV_stat_node_dec.exit.i.i.i20, %if.else.i.i.i.i27, %if.end.i.i.i.i18, %if.end.i.i.i15
  tail call void @free(ptr noundef nonnull %dest_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit29

__RV_pmd_free_null_ptr.exit29:                    ; preds = %__RV_pmd_free_null_ptr.exit, %if.end.i12, %__RV_pmd_free.exit.i22
  %call2 = tail call i64 @strxfrm(ptr noundef %dest, ptr noundef %src, i64 noundef %n) #38
  ret i64 %call2
}

; Function Attrs: mustprogress nofree nounwind willreturn
declare i64 @strxfrm(ptr nocapture noundef, ptr nocapture noundef readonly, i64 noundef) #33

; Function Attrs: nounwind uwtable
define dso_local void @__RV_call_wrapper_by_ptr(ptr noundef %fp, ...) local_unnamed_addr #0 {
entry:
  %vl = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %vl) #38
  call void @llvm.va_start(ptr nonnull %vl)
  %cmp = icmp eq ptr %fp, @memcpy
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %gp_offset = load i32, ptr %vl, align 16
  %fits_in_gp = icmp ult i32 %gp_offset, 41
  br i1 %fits_in_gp, label %vaarg.end, label %vaarg.end.thread

vaarg.end.thread:                                 ; preds = %if.then
  %overflow_arg_area_p = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area = load ptr, ptr %overflow_arg_area_p, align 8
  %overflow_arg_area.next = getelementptr i8, ptr %overflow_arg_area, i64 8
  store ptr %overflow_arg_area.next, ptr %overflow_arg_area_p, align 8
  %0 = load ptr, ptr %overflow_arg_area, align 8
  br label %vaarg.end12.thread

vaarg.end:                                        ; preds = %if.then
  %1 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area = load ptr, ptr %1, align 16
  %2 = zext i32 %gp_offset to i64
  %3 = getelementptr i8, ptr %reg_save_area, i64 %2
  %4 = add nuw nsw i32 %gp_offset, 8
  store i32 %4, ptr %vl, align 16
  %5 = load ptr, ptr %3, align 8
  %fits_in_gp5 = icmp ult i32 %gp_offset, 33
  br i1 %fits_in_gp5, label %vaarg.end12, label %vaarg.end12.thread

vaarg.end12.thread:                               ; preds = %vaarg.end, %vaarg.end.thread
  %6 = phi ptr [ %0, %vaarg.end.thread ], [ %5, %vaarg.end ]
  %overflow_arg_area_p9 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area10 = load ptr, ptr %overflow_arg_area_p9, align 8
  %overflow_arg_area.next11 = getelementptr i8, ptr %overflow_arg_area10, i64 8
  store ptr %overflow_arg_area.next11, ptr %overflow_arg_area_p9, align 8
  %7 = load ptr, ptr %overflow_arg_area10, align 8
  br label %vaarg.end24.thread

vaarg.end12:                                      ; preds = %vaarg.end
  %8 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area7 = load ptr, ptr %8, align 16
  %9 = zext i32 %4 to i64
  %10 = getelementptr i8, ptr %reg_save_area7, i64 %9
  %11 = add nuw nsw i32 %gp_offset, 16
  store i32 %11, ptr %vl, align 16
  %12 = load ptr, ptr %10, align 8
  %fits_in_gp17 = icmp ult i32 %gp_offset, 25
  br i1 %fits_in_gp17, label %vaarg.end24, label %vaarg.end24.thread

vaarg.end24.thread:                               ; preds = %vaarg.end12, %vaarg.end12.thread
  %13 = phi ptr [ %7, %vaarg.end12.thread ], [ %12, %vaarg.end12 ]
  %14 = phi ptr [ %6, %vaarg.end12.thread ], [ %5, %vaarg.end12 ]
  %overflow_arg_area_p21 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area22 = load ptr, ptr %overflow_arg_area_p21, align 8
  %overflow_arg_area.next23 = getelementptr i8, ptr %overflow_arg_area22, i64 8
  store ptr %overflow_arg_area.next23, ptr %overflow_arg_area_p21, align 8
  %15 = load ptr, ptr %overflow_arg_area22, align 8
  br label %vaarg.end36.thread

vaarg.end24:                                      ; preds = %vaarg.end12
  %16 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area19 = load ptr, ptr %16, align 16
  %17 = zext i32 %11 to i64
  %18 = getelementptr i8, ptr %reg_save_area19, i64 %17
  %19 = add nuw nsw i32 %gp_offset, 24
  store i32 %19, ptr %vl, align 16
  %20 = load ptr, ptr %18, align 8
  %fits_in_gp29 = icmp ult i32 %gp_offset, 17
  br i1 %fits_in_gp29, label %vaarg.end36, label %vaarg.end36.thread

vaarg.end36.thread:                               ; preds = %vaarg.end24, %vaarg.end24.thread
  %21 = phi ptr [ %15, %vaarg.end24.thread ], [ %20, %vaarg.end24 ]
  %22 = phi ptr [ %14, %vaarg.end24.thread ], [ %5, %vaarg.end24 ]
  %23 = phi ptr [ %13, %vaarg.end24.thread ], [ %12, %vaarg.end24 ]
  %overflow_arg_area_p33 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area34 = load ptr, ptr %overflow_arg_area_p33, align 8
  %overflow_arg_area.next35 = getelementptr i8, ptr %overflow_arg_area34, i64 8
  store ptr %overflow_arg_area.next35, ptr %overflow_arg_area_p33, align 8
  %24 = load ptr, ptr %overflow_arg_area34, align 8
  br label %vaarg.end48.thread

vaarg.end36:                                      ; preds = %vaarg.end24
  %25 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area31 = load ptr, ptr %25, align 16
  %26 = zext i32 %19 to i64
  %27 = getelementptr i8, ptr %reg_save_area31, i64 %26
  %28 = add nuw nsw i32 %gp_offset, 32
  store i32 %28, ptr %vl, align 16
  %29 = load ptr, ptr %27, align 8
  %fits_in_gp41 = icmp ult i32 %gp_offset, 9
  br i1 %fits_in_gp41, label %vaarg.end48, label %vaarg.end48.thread

vaarg.end48.thread:                               ; preds = %vaarg.end36, %vaarg.end36.thread
  %30 = phi ptr [ %24, %vaarg.end36.thread ], [ %29, %vaarg.end36 ]
  %31 = phi ptr [ %23, %vaarg.end36.thread ], [ %12, %vaarg.end36 ]
  %32 = phi ptr [ %22, %vaarg.end36.thread ], [ %5, %vaarg.end36 ]
  %33 = phi ptr [ %21, %vaarg.end36.thread ], [ %20, %vaarg.end36 ]
  %overflow_arg_area_p45 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area46 = load ptr, ptr %overflow_arg_area_p45, align 8
  %overflow_arg_area.next47 = getelementptr i8, ptr %overflow_arg_area46, i64 8
  store ptr %overflow_arg_area.next47, ptr %overflow_arg_area_p45, align 8
  %34 = load ptr, ptr %overflow_arg_area46, align 8
  br label %vaarg.in_mem56

vaarg.end48:                                      ; preds = %vaarg.end36
  %35 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area43 = load ptr, ptr %35, align 16
  %36 = zext i32 %28 to i64
  %37 = getelementptr i8, ptr %reg_save_area43, i64 %36
  %38 = add nuw nsw i32 %gp_offset, 40
  store i32 %38, ptr %vl, align 16
  %39 = load ptr, ptr %37, align 8
  %fits_in_gp53 = icmp eq i32 %gp_offset, 0
  br i1 %fits_in_gp53, label %vaarg.in_reg54, label %vaarg.in_mem56

vaarg.in_reg54:                                   ; preds = %vaarg.end48
  %40 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 3
  %reg_save_area55 = load ptr, ptr %40, align 16
  %41 = zext i32 %38 to i64
  %42 = getelementptr i8, ptr %reg_save_area55, i64 %41
  %43 = add nuw nsw i32 %gp_offset, 48
  store i32 %43, ptr %vl, align 16
  br label %vaarg.end168

vaarg.in_mem56:                                   ; preds = %vaarg.end48.thread, %vaarg.end48
  %44 = phi ptr [ %34, %vaarg.end48.thread ], [ %39, %vaarg.end48 ]
  %45 = phi ptr [ %33, %vaarg.end48.thread ], [ %20, %vaarg.end48 ]
  %46 = phi ptr [ %32, %vaarg.end48.thread ], [ %5, %vaarg.end48 ]
  %47 = phi ptr [ %31, %vaarg.end48.thread ], [ %12, %vaarg.end48 ]
  %48 = phi ptr [ %30, %vaarg.end48.thread ], [ %29, %vaarg.end48 ]
  %overflow_arg_area_p57 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area58 = load ptr, ptr %overflow_arg_area_p57, align 8
  %overflow_arg_area.next59 = getelementptr i8, ptr %overflow_arg_area58, i64 8
  store ptr %overflow_arg_area.next59, ptr %overflow_arg_area_p57, align 8
  br label %vaarg.end168

vaarg.end168:                                     ; preds = %vaarg.in_mem56, %vaarg.in_reg54
  %49 = phi ptr [ %44, %vaarg.in_mem56 ], [ %39, %vaarg.in_reg54 ]
  %50 = phi ptr [ %45, %vaarg.in_mem56 ], [ %20, %vaarg.in_reg54 ]
  %51 = phi ptr [ %46, %vaarg.in_mem56 ], [ %5, %vaarg.in_reg54 ]
  %52 = phi ptr [ %47, %vaarg.in_mem56 ], [ %12, %vaarg.in_reg54 ]
  %53 = phi ptr [ %48, %vaarg.in_mem56 ], [ %29, %vaarg.in_reg54 ]
  %vaarg.addr61 = phi ptr [ %overflow_arg_area58, %vaarg.in_mem56 ], [ %42, %vaarg.in_reg54 ]
  %54 = load ptr, ptr %vaarg.addr61, align 8
  %overflow_arg_area_p69 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area70 = load ptr, ptr %overflow_arg_area_p69, align 8
  %overflow_arg_area.next71 = getelementptr i8, ptr %overflow_arg_area70, i64 8
  store ptr %overflow_arg_area.next71, ptr %overflow_arg_area_p69, align 8
  %55 = load i64, ptr %overflow_arg_area70, align 8
  %overflow_arg_area_p81 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next83 = getelementptr i8, ptr %overflow_arg_area70, i64 16
  store ptr %overflow_arg_area.next83, ptr %overflow_arg_area_p81, align 8
  %56 = load ptr, ptr %overflow_arg_area.next71, align 8
  %overflow_arg_area_p93 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next95 = getelementptr i8, ptr %overflow_arg_area70, i64 24
  store ptr %overflow_arg_area.next95, ptr %overflow_arg_area_p93, align 8
  %57 = load ptr, ptr %overflow_arg_area.next83, align 8
  %overflow_arg_area_p105 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next107 = getelementptr i8, ptr %overflow_arg_area70, i64 32
  store ptr %overflow_arg_area.next107, ptr %overflow_arg_area_p105, align 8
  %58 = load i32, ptr %overflow_arg_area.next95, align 4
  %overflow_arg_area_p117 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next119 = getelementptr i8, ptr %overflow_arg_area70, i64 40
  store ptr %overflow_arg_area.next119, ptr %overflow_arg_area_p117, align 8
  %59 = load i32, ptr %overflow_arg_area.next107, align 4
  %overflow_arg_area_p129 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next131 = getelementptr i8, ptr %overflow_arg_area70, i64 48
  store ptr %overflow_arg_area.next131, ptr %overflow_arg_area_p129, align 8
  %60 = load ptr, ptr %overflow_arg_area.next119, align 8
  %overflow_arg_area_p141 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next143 = getelementptr i8, ptr %overflow_arg_area70, i64 56
  store ptr %overflow_arg_area.next143, ptr %overflow_arg_area_p141, align 8
  %61 = load i32, ptr %overflow_arg_area.next131, align 4
  %overflow_arg_area_p153 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next155 = getelementptr i8, ptr %overflow_arg_area70, i64 64
  store ptr %overflow_arg_area.next155, ptr %overflow_arg_area_p153, align 8
  %62 = load i32, ptr %overflow_arg_area.next143, align 4
  %overflow_arg_area_p165 = getelementptr inbounds %struct.__va_list_tag, ptr %vl, i64 0, i32 2
  %overflow_arg_area.next167 = getelementptr i8, ptr %overflow_arg_area70, i64 72
  store ptr %overflow_arg_area.next167, ptr %overflow_arg_area_p165, align 8
  %63 = load ptr, ptr %overflow_arg_area.next155, align 8
  call void @llvm.va_end(ptr nonnull %vl)
  %call = call ptr @_RV_memcpy(ptr noundef %52, ptr noundef %50, ptr noundef %53, ptr noundef %49, ptr noundef %54, i64 noundef %55, ptr noundef %56, ptr noundef %57, i32 noundef %58, i32 noundef %59, ptr noundef %60, i32 noundef %61, i32 noundef %62, ptr noundef %63)
  store ptr %49, ptr %51, align 8, !tbaa !9
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %vl) #38
  ret void

if.end:                                           ; preds = %entry
  %64 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call171 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %64, ptr noundef nonnull @.str.24, ptr noundef %fp) #37
  call void @abort() #40
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #34

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @memcpy(ptr noalias noundef returned writeonly, ptr noalias nocapture noundef readonly, i64 noundef) #26

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #34

; Function Attrs: noreturn nounwind
declare void @abort() local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @__RV_has_wrapper(ptr noundef readnone %fp) local_unnamed_addr #35 {
entry:
  %0 = insertelement <32 x ptr> poison, ptr %fp, i64 0
  %1 = shufflevector <32 x ptr> %0, <32 x ptr> poison, <32 x i32> zeroinitializer
  %2 = icmp eq <32 x ptr> %1, <ptr @fclose, ptr @clearerr, ptr @feof, ptr @ferror, ptr @fflush, ptr @fgetc, ptr @fgetpos, ptr @fgets, ptr @fopen, ptr @fprintf, ptr @fputc, ptr @fputs, ptr @fread, ptr @freopen, ptr @__isoc99_fscanf, ptr @fseek, ptr @fsetpos, ptr @ftell, ptr @fwrite, ptr @getc, ptr @memchr, ptr @memcmp, ptr @memcpy, ptr @memmove, ptr @memset, ptr @perror, ptr @printf, ptr @putc, ptr @puts, ptr @remove, ptr @rename, ptr @rewind>
  %3 = insertelement <16 x ptr> poison, ptr %fp, i64 0
  %4 = shufflevector <16 x ptr> %3, <16 x ptr> poison, <16 x i32> zeroinitializer
  %5 = icmp eq <16 x ptr> %4, <ptr @__isoc99_scanf, ptr @setbuf, ptr @setvbuf, ptr @sprintf, ptr @__isoc99_sscanf, ptr @strcat, ptr @strchr, ptr @strcmp, ptr @strcoll, ptr @strcpy, ptr @strcspn, ptr @strerror, ptr @strlen, ptr @strncat, ptr @strncmp, ptr @strncpy>
  %6 = insertelement <8 x ptr> poison, ptr %fp, i64 0
  %7 = shufflevector <8 x ptr> %6, <8 x ptr> poison, <8 x i32> zeroinitializer
  %8 = icmp eq <8 x ptr> %7, <ptr @strpbrk, ptr @strrchr, ptr @strspn, ptr @strstr, ptr @strtok, ptr @strxfrm, ptr @tmpfile, ptr @ungetc>
  %cmp111 = icmp eq ptr %fp, @vasprintf
  %cmp113 = icmp eq ptr %fp, @vfprintf
  %cmp115 = icmp eq ptr %fp, @vprintf
  %cmp117 = icmp eq ptr %fp, @vsprintf
  %9 = bitcast <32 x i1> %2 to i32
  %10 = icmp ne i32 %9, 0
  %11 = bitcast <16 x i1> %5 to i16
  %12 = icmp ne i16 %11, 0
  %op.rdx = or i1 %10, %12
  %13 = bitcast <8 x i1> %8 to i8
  %14 = icmp ne i8 %13, 0
  %op.rdx235 = or i1 %op.rdx, %14
  %op.rdx236 = or i1 %op.rdx235, %cmp111
  %op.rdx237 = or i1 %cmp113, %cmp115
  %op.rdx238 = or i1 %op.rdx236, %op.rdx237
  %op.rdx239 = or i1 %op.rdx238, %cmp117
  %. = zext i1 %op.rdx239 to i32
  ret i32 %.
}

declare i32 @__isoc99_fscanf(ptr noundef, ptr noundef, ...) #25

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @memmove(ptr noundef returned writeonly, ptr nocapture noundef readonly, i64 noundef) #26

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare ptr @memset(ptr noundef writeonly, i32 noundef, i64 noundef) #26

; Function Attrs: nofree nounwind
declare noundef i32 @__isoc99_scanf(ptr nocapture noundef readonly, ...) #1

; Function Attrs: nofree nounwind
declare noundef i32 @sprintf(ptr noalias nocapture noundef writeonly, ptr nocapture noundef readonly, ...) #1

; Function Attrs: nofree nounwind
declare noundef i32 @__isoc99_sscanf(ptr nocapture noundef readonly, ptr nocapture noundef readonly, ...) #1

; Function Attrs: nounwind uwtable
define dso_local void @__RV_global_init_code() local_unnamed_addr #0 {
entry:
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 1, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 1, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  store ptr %call.i, ptr @__RV_function_sa, align 8, !tbaa !9
  %call.i4 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i5 = icmp eq ptr %call.i4, null
  br i1 %cmp.i5, label %__RV_stat_node_create.exit8, label %if.end.i6

if.end.i6:                                        ; preds = %__RV_stat_node_create.exit
  store i32 2, ptr %call.i4, align 8, !tbaa !13
  %count2.i7 = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i4, i64 0, i32 1
  store i64 1, ptr %count2.i7, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit8

__RV_stat_node_create.exit8:                      ; preds = %__RV_stat_node_create.exit, %if.end.i6
  store ptr %call.i4, ptr @__RV_global_sa, align 8, !tbaa !9
  %call.i9 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i10 = icmp eq ptr %call.i9, null
  br i1 %cmp.i10, label %__RV_stat_node_create.exit13, label %if.end.i11

if.end.i11:                                       ; preds = %__RV_stat_node_create.exit8
  store i32 3, ptr %call.i9, align 8, !tbaa !13
  %count2.i12 = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i9, i64 0, i32 1
  store i64 1, ptr %count2.i12, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit13

__RV_stat_node_create.exit13:                     ; preds = %__RV_stat_node_create.exit8, %if.end.i11
  store ptr %call.i9, ptr @__RV_static_sa, align 8, !tbaa !9
  %call.i14 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i15 = icmp eq ptr %call.i14, null
  br i1 %cmp.i15, label %__RV_stat_node_create.exit18, label %if.end.i16

if.end.i16:                                       ; preds = %__RV_stat_node_create.exit13
  store i32 6, ptr %call.i14, align 8, !tbaa !13
  %count2.i17 = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i14, i64 0, i32 1
  store i64 1, ptr %count2.i17, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit18

__RV_stat_node_create.exit18:                     ; preds = %__RV_stat_node_create.exit13, %if.end.i16
  store ptr %call.i14, ptr @__RV_library_sa, align 8, !tbaa !9
  %0 = load ptr, ptr @stdin, align 8, !tbaa !9
  %add.ptr.i = getelementptr inbounds %struct._IO_FILE, ptr %0, i64 1
  %call.i19 = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stdin, ptr noundef %call.i9, ptr noundef %0, ptr noundef nonnull %add.ptr.i)
  %1 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %2 = load ptr, ptr @stdout, align 8, !tbaa !9
  %add.ptr1.i = getelementptr inbounds %struct._IO_FILE, ptr %2, i64 1
  %call2.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stdout, ptr noundef %1, ptr noundef %2, ptr noundef nonnull %add.ptr1.i)
  %3 = load ptr, ptr @__RV_static_sa, align 8, !tbaa !9
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %add.ptr3.i = getelementptr inbounds %struct._IO_FILE, ptr %4, i64 1
  %call4.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull @stderr, ptr noundef %3, ptr noundef %4, ptr noundef nonnull %add.ptr3.i)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @vulnerable_function(ptr noundef %input) #0 {
entry:
  %is_string.i = alloca [2 x i8], align 2
  %_RV_pmd_input_96948244575032 = alloca %struct.__RV_pmd, align 8
  %_RV_pmd_96948244577168 = alloca %struct.__RV_pmd, align 8
  %buffer = alloca [10 x i8], align 1
  %call.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i = icmp eq ptr %call.i, null
  br i1 %cmp.i, label %__RV_stat_node_create.exit, label %if.end.i

if.end.i:                                         ; preds = %entry
  store i32 5, ptr %call.i, align 8, !tbaa !13
  %count2.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  store i64 1, ptr %count2.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit

__RV_stat_node_create.exit:                       ; preds = %entry, %if.end.i
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %_RV_pmd_input_96948244575032) #38
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %_RV_pmd_input_96948244575032, i8 0, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %_RV_pmd_96948244577168) #38
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %_RV_pmd_96948244577168, i8 0, i64 32, i1 false)
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i.i, label %if.then.i.i.i.i, label %entry.if.end.i_crit_edge.i.i

entry.if.end.i_crit_edge.i.i:                     ; preds = %__RV_stat_node_create.exit
  %capacity.i.phi.trans.insert.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i.i = load i64, ptr %capacity.i.phi.trans.insert.i.i, align 8, !tbaa !38
  %.pre9.i.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i.i, -1
  br label %if.end.i.i.i

if.then.i.i.i.i:                                  ; preds = %__RV_stat_node_create.exit
  %call.i.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i.i = icmp eq ptr %call.i.i.i.i.i, null
  br i1 %cmp.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, label %if.end.i.i.i.i.i

if.end.i.i.i.i.i:                                 ; preds = %if.then.i.i.i.i
  %calloc.i.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i.i, ptr %call.i.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i.i = icmp eq ptr %calloc.i.i.i.i, null
  br i1 %cmp3.i.i.i.i.i, label %if.then4.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

if.then4.i.i.i.i.i:                               ; preds = %if.end.i.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i:    ; preds = %if.then4.i.i.i.i.i, %if.then.i.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %if.end.i.i.i.i.i
  %capacity8.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %entry.if.end.i_crit_edge.i.i
  %2 = phi ptr [ %calloc.i.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %.pre9.i.i, %entry.if.end.i_crit_edge.i.i ]
  %sub.i.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %1, %entry.if.end.i_crit_edge.i.i ]
  %and.i.i.i.i = and i64 %sub.i.i.i.i, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)), i64 7), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)), i64 4)), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)))
  %add.ptr.i.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i.i
  %cur.015.i.i.i.i = load ptr, ptr %add.ptr.i.i.i, align 8, !tbaa !9
  %cmp16.i.i.i.i = icmp eq ptr %cur.015.i.i.i.i, null
  br i1 %cmp16.i.i.i.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %if.end.i.preheader.i.i.i

if.end.i.preheader.i.i.i:                         ; preds = %if.end.i.i.i
  %func1.i13.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i.i, i64 0, i32 2
  %3 = load ptr, ptr %func1.i13.i.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i.i = icmp ult ptr %3, @vulnerable_function
  br i1 %cmp2.not.i14.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

while.cond.i.i.i.i:                               ; preds = %if.end.i.preheader.i.i.i, %if.end.i.i.i.i
  %cur.017.i15.i.i.i = phi ptr [ %cur.0.i.i.i.i, %if.end.i.i.i.i ], [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ]
  %next.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i.i, i64 0, i32 3
  %cur.0.i.i.i.i = load ptr, ptr %next.i.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i.i = icmp eq ptr %cur.0.i.i.i.i, null
  br i1 %cmp.i.i2.i.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %while.cond.i.i.i.i
  %func1.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i.i, i64 0, i32 2
  %4 = load ptr, ptr %func1.i.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i.i = icmp ult ptr %4, @vulnerable_function
  br i1 %cmp2.not.i.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %if.end.i.i.i.i, %if.end.i.preheader.i.i.i
  %5 = phi ptr [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ], [ %cur.0.i.i.i.i, %if.end.i.i.i.i ]
  %.lcssa.i.i.i = phi ptr [ %3, %if.end.i.preheader.i.i.i ], [ %4, %if.end.i.i.i.i ]
  %cmp5.i.not.i.i.i = icmp eq ptr %.lcssa.i.i.i, @vulnerable_function
  br i1 %cmp5.i.not.i.i.i, label %lor.lhs.false.i.i, label %__RV_fmd_tbl_lookup_fpmd.exit

lor.lhs.false.i.i:                                ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %6 = load ptr, ptr %5, align 8, !tbaa !23
  %cmp1.i.i = icmp eq ptr %6, null
  br i1 %cmp1.i.i, label %__RV_fmd_tbl_lookup_fpmd.exit, label %lor.lhs.false2.i.i

lor.lhs.false2.i.i:                               ; preds = %lor.lhs.false.i.i
  %capacity.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %5, i64 0, i32 1
  %7 = load i8, ptr %capacity.i.i, align 8, !tbaa !25
  %cmp4.not.i.i.not = icmp eq i8 %7, 0
  %spec.select = select i1 %cmp4.not.i.i.not, ptr null, ptr %6
  br label %__RV_fmd_tbl_lookup_fpmd.exit

__RV_fmd_tbl_lookup_fpmd.exit:                    ; preds = %while.cond.i.i.i.i, %lor.lhs.false2.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, %if.end.i.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %lor.lhs.false.i.i
  %retval.0.i.i = phi ptr [ null, %lor.lhs.false.i.i ], [ null, %if.end.i.i.i ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i ], [ %spec.select, %lor.lhs.false2.i.i ], [ null, %while.cond.i.i.i.i ]
  %call2 = call ptr @__RV_pmd_cp_fmd_pmd(ptr noundef nonnull %_RV_pmd_input_96948244575032, ptr noundef %retval.0.i.i)
  call void @llvm.lifetime.start.p0(i64 10, ptr nonnull %buffer) #38
  %add.ptr = getelementptr inbounds i8, ptr %buffer, i64 10
  %call.i.i = call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i.i, label %__RV_pmd_create.exit, label %__RV_pmd_init_null.exit.i.i

__RV_pmd_init_null.exit.i.i:                      ; preds = %__RV_fmd_tbl_lookup_fpmd.exit
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call.i.i, i8 0, i64 24, i1 false)
  %pmdflag.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i, i64 0, i32 3
  store i8 2, ptr %pmdflag.i.i.i, align 8, !tbaa !14
  br label %__RV_pmd_create.exit

__RV_pmd_create.exit:                             ; preds = %__RV_fmd_tbl_lookup_fpmd.exit, %__RV_pmd_init_null.exit.i.i
  %call1.i = call ptr @__RV_pmd_set(ptr noundef %call.i.i, ptr noundef %call.i, i32 noundef 5, ptr noundef nonnull %buffer, ptr noundef nonnull %add.ptr)
  %call6 = call ptr @_RV_strcpy(ptr noundef nonnull %_RV_pmd_96948244577168, ptr noundef %call.i.i, ptr noundef nonnull %_RV_pmd_input_96948244575032, ptr noundef nonnull %buffer, ptr noundef %input, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.26, i32 noundef 8, i32 noundef 12, ptr noundef nonnull @.str.27, i32 noundef 8, i32 noundef 20, ptr noundef nonnull @.str.28)
  %8 = load ptr, ptr @__RV_global_sa, align 8, !tbaa !9
  %call.i.i18 = call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i19 = icmp eq ptr %call.i.i18, null
  br i1 %cmp.i.i19, label %__RV_pmd_create.exit23, label %__RV_pmd_init_null.exit.i.i20

__RV_pmd_init_null.exit.i.i20:                    ; preds = %__RV_pmd_create.exit
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call.i.i18, i8 0, i64 24, i1 false)
  %pmdflag.i.i.i21 = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i18, i64 0, i32 3
  store i8 2, ptr %pmdflag.i.i.i21, align 8, !tbaa !14
  br label %__RV_pmd_create.exit23

__RV_pmd_create.exit23:                           ; preds = %__RV_pmd_create.exit, %__RV_pmd_init_null.exit.i.i20
  %call1.i22 = call ptr @__RV_pmd_set(ptr noundef %call.i.i18, ptr noundef %8, i32 noundef 2, ptr noundef nonnull @.str.29, ptr noundef nonnull getelementptr inbounds ([12 x i8], ptr @.str.29, i64 1, i64 0))
  %call.i.i24 = call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i25 = icmp eq ptr %call.i.i24, null
  br i1 %cmp.i.i25, label %__RV_pmd_create.exit29, label %__RV_pmd_init_null.exit.i.i26

__RV_pmd_init_null.exit.i.i26:                    ; preds = %__RV_pmd_create.exit23
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call.i.i24, i8 0, i64 24, i1 false)
  %pmdflag.i.i.i27 = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 3
  store i8 2, ptr %pmdflag.i.i.i27, align 8, !tbaa !14
  br label %__RV_pmd_create.exit29

__RV_pmd_create.exit29:                           ; preds = %__RV_pmd_create.exit23, %__RV_pmd_init_null.exit.i.i26
  %call1.i28 = call ptr @__RV_pmd_set(ptr noundef %call.i.i24, ptr noundef %call.i, i32 noundef 5, ptr noundef nonnull %buffer, ptr noundef nonnull %add.ptr)
  call void @llvm.lifetime.start.p0(i64 2, ptr nonnull %is_string.i) #38
  store i16 0, ptr %is_string.i, align 2
  br label %while.cond.i.outer.outer

while.cond.i.outer.outer:                         ; preds = %__RV_pmd_create.exit29, %do.end.i
  %p.0.i.ph.ph = phi ptr [ @.str.29, %__RV_pmd_create.exit29 ], [ %incdec.ptr63.i, %do.end.i ]
  %fmt_cnt.0.i.ph.ph = phi i8 [ 0, %__RV_pmd_create.exit29 ], [ %inc64.i, %do.end.i ]
  %i.0.i.ph.ph = phi i8 [ 1, %__RV_pmd_create.exit29 ], [ %i.1.i, %do.end.i ]
  br label %while.cond.i.outer

while.cond.i.outer:                               ; preds = %while.cond.i.outer.outer, %if.then22.i
  %p.0.i.ph = phi ptr [ %add.ptr23.i, %if.then22.i ], [ %p.0.i.ph.ph, %while.cond.i.outer.outer ]
  %fmt_cnt.0.i.ph = phi i8 [ %add.i, %if.then22.i ], [ %fmt_cnt.0.i.ph.ph, %while.cond.i.outer.outer ]
  br label %while.cond.i

while.cond.i:                                     ; preds = %while.cond.i.backedge, %while.cond.i.outer
  %p.0.i = phi ptr [ %p.0.i.ph, %while.cond.i.outer ], [ %p.0.i.be, %while.cond.i.backedge ]
  %9 = load i8, ptr %p.0.i, align 1, !tbaa !45
  switch i8 %9, label %if.else65.i [
    i8 0, label %while.end.i
    i8 37, label %land.lhs.true.i
  ]

land.lhs.true.i:                                  ; preds = %while.cond.i
  %add.ptr.i = getelementptr inbounds i8, ptr %p.0.i, i64 1
  %10 = load i8, ptr %add.ptr.i, align 1, !tbaa !45
  switch i8 %10, label %do.body.i.preheader [
    i8 37, label %if.then.i
    i8 42, label %land.lhs.true17.i
  ]

do.body.i.preheader:                              ; preds = %land.lhs.true17.i, %land.lhs.true.i
  br label %do.body.i

if.then.i:                                        ; preds = %land.lhs.true.i
  %add.ptr8.i = getelementptr inbounds i8, ptr %p.0.i, i64 2
  br label %while.cond.i.backedge

land.lhs.true17.i:                                ; preds = %land.lhs.true.i
  %add.ptr18.i = getelementptr inbounds i8, ptr %p.0.i, i64 2
  %11 = load i8, ptr %add.ptr18.i, align 1, !tbaa !45
  %cmp20.i = icmp eq i8 %11, 100
  br i1 %cmp20.i, label %if.then22.i, label %do.body.i.preheader

if.then22.i:                                      ; preds = %land.lhs.true17.i
  %add.ptr23.i = getelementptr inbounds i8, ptr %p.0.i, i64 3
  %add.i = add i8 %fmt_cnt.0.i.ph, 2
  br label %while.cond.i.outer, !llvm.loop !72

do.body.i:                                        ; preds = %do.body.i.preheader, %do.cond.i
  %12 = phi i8 [ %.pre.i, %do.cond.i ], [ %10, %do.body.i.preheader ]
  %p.1.i = phi ptr [ %incdec.ptr.i, %do.cond.i ], [ %p.0.i, %do.body.i.preheader ]
  %incdec.ptr.i = getelementptr inbounds i8, ptr %p.1.i, i64 1
  %13 = add i8 %12, -48
  %or.cond123.i = icmp ult i8 %13, 10
  br i1 %or.cond123.i, label %do.cond.i, label %if.end.i30

if.end.i30:                                       ; preds = %do.body.i
  switch i8 %12, label %do.end.i [
    i8 46, label %do.cond.i
    i8 42, label %do.cond.i
    i8 115, label %do.end.i.loopexit
    i8 91, label %do.end.i.loopexit
  ]

do.cond.i:                                        ; preds = %if.end.i30, %if.end.i30, %do.body.i
  %incdec.ptr.phi.trans.insert.i = getelementptr inbounds i8, ptr %p.1.i, i64 2
  %.pre.i = load i8, ptr %incdec.ptr.phi.trans.insert.i, align 1, !tbaa !45
  br label %do.body.i

do.end.i.loopexit:                                ; preds = %if.end.i30, %if.end.i30
  br label %do.end.i

do.end.i:                                         ; preds = %if.end.i30, %do.end.i.loopexit
  %.sink.i = phi i8 [ 1, %do.end.i.loopexit ], [ 0, %if.end.i30 ]
  %idxprom61.i = zext i8 %i.0.i.ph.ph to i64
  %arrayidx62.i = getelementptr inbounds [2 x i8], ptr %is_string.i, i64 0, i64 %idxprom61.i
  store i8 %.sink.i, ptr %arrayidx62.i, align 1, !tbaa !45
  %i.1.i = add i8 %i.0.i.ph.ph, 1
  %incdec.ptr63.i = getelementptr inbounds i8, ptr %p.1.i, i64 2
  %inc64.i = add i8 %fmt_cnt.0.i.ph, 1
  br label %while.cond.i.outer.outer, !llvm.loop !72

if.else65.i:                                      ; preds = %while.cond.i
  %incdec.ptr66.i = getelementptr inbounds i8, ptr %p.0.i, i64 1
  br label %while.cond.i.backedge

while.cond.i.backedge:                            ; preds = %if.else65.i, %if.then.i
  %p.0.i.be = phi ptr [ %add.ptr8.i, %if.then.i ], [ %incdec.ptr66.i, %if.else65.i ]
  br label %while.cond.i, !llvm.loop !72

while.end.i:                                      ; preds = %while.cond.i
  %cmp71.i = icmp ugt i8 %fmt_cnt.0.i.ph, 1
  br i1 %cmp71.i, label %if.then73.i, label %if.end76.i

if.then73.i:                                      ; preds = %while.end.i
  %conv70.i = zext i8 %fmt_cnt.0.i.ph to i32
  %14 = load ptr, ptr @stderr, align 8, !tbaa !9
  %15 = call i64 @fwrite(ptr nonnull @.str.34, i64 58, i64 1, ptr %14) #37
  %16 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call75.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef nonnull @.str.35, i32 noundef %conv70.i) #37
  br label %if.end76.i

if.end76.i:                                       ; preds = %if.then73.i, %while.end.i
  %sub.ptr.lhs.cast.i = ptrtoint ptr %p.0.i to i64
  %add77.i = add i64 %sub.ptr.lhs.cast.i, add (i64 sub (i64 0, i64 ptrtoint (ptr @.str.29 to i64)), i64 1)
  %call78.i = call ptr @__RV_check_dpv(ptr noundef %call.i.i18, ptr noundef nonnull @.str.29, i64 noundef %add77.i, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.36, i32 noundef 9, i32 noundef 12, ptr noundef nonnull @.str.37)
  %arrayidx79.i = getelementptr inbounds [2 x i8], ptr %is_string.i, i64 0, i64 1
  %17 = load i8, ptr %arrayidx79.i, align 1, !tbaa !45
  %cmp81.i = icmp eq i8 %17, 1
  br i1 %cmp81.i, label %land.rhs.i.preheader.i, label %if.end90.i

land.rhs.i.preheader.i:                           ; preds = %if.end76.i
  %18 = load i8, ptr %buffer, align 1, !tbaa !45
  %cmp.not.i8.i = icmp eq i8 %18, 0
  br i1 %cmp.not.i8.i, label %__RV_sstrlen.exit.i, label %while.body.i.i

while.body.i.i:                                   ; preds = %land.rhs.i.preheader.i, %while.body.i.i
  %str.addr.06.i10.i = phi ptr [ %incdec.ptr.i.i, %while.body.i.i ], [ %buffer, %land.rhs.i.preheader.i ]
  %length.07.i9.i = phi i32 [ %inc.i.i, %while.body.i.i ], [ 0, %land.rhs.i.preheader.i ]
  %inc.i.i = add nuw nsw i32 %length.07.i9.i, 1
  %incdec.ptr.i.i = getelementptr inbounds i8, ptr %str.addr.06.i10.i, i64 1
  %19 = load i8, ptr %incdec.ptr.i.i, align 1, !tbaa !45
  %cmp.not.i.i = icmp eq i8 %19, 0
  br i1 %cmp.not.i.i, label %__RV_sstrlen.exit.loopexit.i, label %while.body.i.i

__RV_sstrlen.exit.loopexit.i:                     ; preds = %while.body.i.i
  %20 = add nuw nsw i32 %length.07.i9.i, 2
  %21 = zext i32 %20 to i64
  br label %__RV_sstrlen.exit.i

__RV_sstrlen.exit.i:                              ; preds = %__RV_sstrlen.exit.loopexit.i, %land.rhs.i.preheader.i
  %length.07.i.lcssa.i = phi i64 [ 1, %land.rhs.i.preheader.i ], [ %21, %__RV_sstrlen.exit.loopexit.i ]
  %call89.i = call ptr @__RV_check_dpv(ptr noundef %call.i.i24, ptr noundef nonnull %buffer, i64 noundef %length.07.i.lcssa.i, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.36, i32 noundef 9, i32 noundef 28, ptr noundef nonnull @.str.27)
  br label %if.end90.i

if.end90.i:                                       ; preds = %__RV_sstrlen.exit.i, %if.end76.i
  %call91.i = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.29, ptr noundef nonnull %buffer)
  br i1 %cmp.i.i19, label %__RV_pmd_free_null_ptr.exit.i, label %if.end.i.i32

if.end.i.i32:                                     ; preds = %if.end90.i
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i18, i64 0, i32 3
  %22 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp1.i.i33 = icmp eq i8 %22, 2
  br i1 %cmp1.i.i33, label %if.end.i.i.i.i34, label %__RV_pmd_free_null_ptr.exit.i

if.end.i.i.i.i34:                                 ; preds = %if.end.i.i32
  %snda.i.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i18, i64 0, i32 2
  %23 = load ptr, ptr %snda.i.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i.i35 = icmp eq ptr %23, null
  br i1 %cmp.i.i.i.i.i35, label %__RV_pmd_free.exit.i.i, label %if.end.i.i.i.i.i36

if.end.i.i.i.i.i36:                               ; preds = %if.end.i.i.i.i34
  %count.i.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %23, i64 0, i32 1
  %24 = load i64, ptr %count.i.i.i.i.i, align 8, !tbaa !11
  switch i64 %24, label %if.else.i.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i
  ]

if.else.i.i.i.i.i:                                ; preds = %if.end.i.i.i.i.i36
  %dec.i.i.i.i.i = add i64 %24, -1
  store i64 %dec.i.i.i.i.i, ptr %count.i.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i.i

__RV_stat_node_dec.exit.i.i.i.i:                  ; preds = %if.end.i.i.i.i.i36
  %25 = load i32, ptr %23, align 8, !tbaa !13
  %cmp7.i.not.i.i.i.i = icmp eq i32 %25, 4
  call void @free(ptr noundef nonnull %23) #38
  br i1 %cmp7.i.not.i.i.i.i, label %if.then4.i.i.i.i, label %__RV_pmd_free.exit.i.i

if.then4.i.i.i.i:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i.i
  %26 = load ptr, ptr @stderr, align 8, !tbaa !9
  %27 = load ptr, ptr %call.i.i18, align 8, !tbaa !17
  %bound.i.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i18, i64 0, i32 1
  %28 = load ptr, ptr %bound.i.i.i.i, align 8, !tbaa !18
  %call5.i.i.i.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef nonnull @.str.6, ptr noundef %27, ptr noundef %28) #37
  %29 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i.i = add i64 %29, 1
  store i64 %inc.i.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i.i

__RV_pmd_free.exit.i.i:                           ; preds = %if.then4.i.i.i.i, %__RV_stat_node_dec.exit.i.i.i.i, %if.else.i.i.i.i.i, %if.end.i.i.i.i.i36, %if.end.i.i.i.i34
  call void @free(ptr noundef nonnull %call.i.i18) #38
  br label %__RV_pmd_free_null_ptr.exit.i

__RV_pmd_free_null_ptr.exit.i:                    ; preds = %__RV_pmd_free.exit.i.i, %if.end.i.i32, %if.end90.i
  br i1 %cmp.i.i25, label %_RV_printf_96948244577552.exit, label %if.end.i125.i

if.end.i125.i:                                    ; preds = %__RV_pmd_free_null_ptr.exit.i
  %pmdflag.i126.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 3
  %30 = load i8, ptr %pmdflag.i126.i, align 8, !tbaa !14
  %cmp1.i127.i = icmp eq i8 %30, 2
  br i1 %cmp1.i127.i, label %if.end.i.i.i128.i, label %_RV_printf_96948244577552.exit

if.end.i.i.i128.i:                                ; preds = %if.end.i125.i
  %snda.i.i.i129.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 2
  %31 = load ptr, ptr %snda.i.i.i129.i, align 8, !tbaa !16
  %cmp.i.i.i.i130.i = icmp eq ptr %31, null
  br i1 %cmp.i.i.i.i130.i, label %__RV_pmd_free.exit.i135.i, label %if.end.i.i.i.i131.i

if.end.i.i.i.i131.i:                              ; preds = %if.end.i.i.i128.i
  %count.i.i.i.i132.i = getelementptr inbounds %struct.__RV_stat_node, ptr %31, i64 0, i32 1
  %32 = load i64, ptr %count.i.i.i.i132.i, align 8, !tbaa !11
  switch i64 %32, label %if.else.i.i.i.i140.i [
    i64 0, label %__RV_pmd_free.exit.i135.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i133.i
  ]

if.else.i.i.i.i140.i:                             ; preds = %if.end.i.i.i.i131.i
  %dec.i.i.i.i141.i = add i64 %32, -1
  store i64 %dec.i.i.i.i141.i, ptr %count.i.i.i.i132.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i135.i

__RV_stat_node_dec.exit.i.i.i133.i:               ; preds = %if.end.i.i.i.i131.i
  %33 = load i32, ptr %31, align 8, !tbaa !13
  %cmp7.i.not.i.i.i134.i = icmp eq i32 %33, 4
  call void @free(ptr noundef nonnull %31) #38
  br i1 %cmp7.i.not.i.i.i134.i, label %if.then4.i.i.i136.i, label %__RV_pmd_free.exit.i135.i

if.then4.i.i.i136.i:                              ; preds = %__RV_stat_node_dec.exit.i.i.i133.i
  %34 = load ptr, ptr @stderr, align 8, !tbaa !9
  %35 = load ptr, ptr %call.i.i24, align 8, !tbaa !17
  %bound.i.i.i137.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 1
  %36 = load ptr, ptr %bound.i.i.i137.i, align 8, !tbaa !18
  %call5.i.i.i138.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %34, ptr noundef nonnull @.str.6, ptr noundef %35, ptr noundef %36) #37
  %37 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i139.i = add i64 %37, 1
  store i64 %inc.i.i.i139.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i135.i

__RV_pmd_free.exit.i135.i:                        ; preds = %if.then4.i.i.i136.i, %__RV_stat_node_dec.exit.i.i.i133.i, %if.else.i.i.i.i140.i, %if.end.i.i.i.i131.i, %if.end.i.i.i128.i
  call void @free(ptr noundef nonnull %call.i.i24) #38
  br label %_RV_printf_96948244577552.exit

_RV_printf_96948244577552.exit:                   ; preds = %__RV_pmd_free_null_ptr.exit.i, %if.end.i125.i, %__RV_pmd_free.exit.i135.i
  call void @llvm.lifetime.end.p0(i64 2, ptr nonnull %is_string.i) #38
  %snda.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_input_96948244575032, i64 0, i32 2
  %38 = load ptr, ptr %snda.i.i, align 8, !tbaa !16
  %cmp.i.i.i = icmp eq ptr %38, null
  br i1 %cmp.i.i.i, label %__RV_pmd_dc_snda.exit.i, label %if.end.i.i.i38

if.end.i.i.i38:                                   ; preds = %_RV_printf_96948244577552.exit
  %count.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %38, i64 0, i32 1
  %39 = load i64, ptr %count.i.i.i, align 8, !tbaa !11
  switch i64 %39, label %if.else.i.i.i [
    i64 0, label %__RV_pmd_dc_snda.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i
  ]

if.else.i.i.i:                                    ; preds = %if.end.i.i.i38
  %dec.i.i.i = add i64 %39, -1
  store i64 %dec.i.i.i, ptr %count.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i

__RV_stat_node_dec.exit.i.i:                      ; preds = %if.end.i.i.i38
  %40 = load i32, ptr %38, align 8, !tbaa !13
  %cmp7.i.not.i.i = icmp eq i32 %40, 4
  call void @free(ptr noundef nonnull %38) #38
  br i1 %cmp7.i.not.i.i, label %if.then4.i.i, label %__RV_pmd_dc_snda.exit.i

if.then4.i.i:                                     ; preds = %__RV_stat_node_dec.exit.i.i
  %41 = load ptr, ptr @stderr, align 8, !tbaa !9
  %42 = load ptr, ptr %_RV_pmd_input_96948244575032, align 8, !tbaa !17
  %bound.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_input_96948244575032, i64 0, i32 1
  %43 = load ptr, ptr %bound.i.i, align 8, !tbaa !18
  %call5.i.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %41, ptr noundef nonnull @.str.6, ptr noundef %42, ptr noundef %43) #37
  %44 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i39 = add i64 %44, 1
  store i64 %inc.i.i39, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i

__RV_pmd_dc_snda.exit.i:                          ; preds = %if.then4.i.i, %__RV_stat_node_dec.exit.i.i, %if.else.i.i.i, %if.end.i.i.i38, %_RV_printf_96948244577552.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_input_96948244575032, i64 0, i32 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %_RV_pmd_input_96948244575032, i8 0, i64 24, i1 false)
  %45 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %45, 0
  br i1 %cmp1.i, label %if.then3.i, label %__RV_pmd_set_null.exit

if.then3.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i
  store i8 1, ptr %pmdflag.i, align 8, !tbaa !14
  br label %__RV_pmd_set_null.exit

__RV_pmd_set_null.exit:                           ; preds = %__RV_pmd_dc_snda.exit.i, %if.then3.i
  %snda.i.i41 = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_96948244577168, i64 0, i32 2
  %46 = load ptr, ptr %snda.i.i41, align 8, !tbaa !16
  %cmp.i.i.i42 = icmp eq ptr %46, null
  br i1 %cmp.i.i.i42, label %__RV_pmd_dc_snda.exit.i47, label %if.end.i.i.i43

if.end.i.i.i43:                                   ; preds = %__RV_pmd_set_null.exit
  %count.i.i.i44 = getelementptr inbounds %struct.__RV_stat_node, ptr %46, i64 0, i32 1
  %47 = load i64, ptr %count.i.i.i44, align 8, !tbaa !11
  switch i64 %47, label %if.else.i.i.i55 [
    i64 0, label %__RV_pmd_dc_snda.exit.i47
    i64 1, label %__RV_stat_node_dec.exit.i.i45
  ]

if.else.i.i.i55:                                  ; preds = %if.end.i.i.i43
  %dec.i.i.i56 = add i64 %47, -1
  store i64 %dec.i.i.i56, ptr %count.i.i.i44, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i47

__RV_stat_node_dec.exit.i.i45:                    ; preds = %if.end.i.i.i43
  %48 = load i32, ptr %46, align 8, !tbaa !13
  %cmp7.i.not.i.i46 = icmp eq i32 %48, 4
  call void @free(ptr noundef nonnull %46) #38
  br i1 %cmp7.i.not.i.i46, label %if.then4.i.i51, label %__RV_pmd_dc_snda.exit.i47

if.then4.i.i51:                                   ; preds = %__RV_stat_node_dec.exit.i.i45
  %49 = load ptr, ptr @stderr, align 8, !tbaa !9
  %50 = load ptr, ptr %_RV_pmd_96948244577168, align 8, !tbaa !17
  %bound.i.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_96948244577168, i64 0, i32 1
  %51 = load ptr, ptr %bound.i.i52, align 8, !tbaa !18
  %call5.i.i53 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef nonnull @.str.6, ptr noundef %50, ptr noundef %51) #37
  %52 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i54 = add i64 %52, 1
  store i64 %inc.i.i54, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i47

__RV_pmd_dc_snda.exit.i47:                        ; preds = %if.then4.i.i51, %__RV_stat_node_dec.exit.i.i45, %if.else.i.i.i55, %if.end.i.i.i43, %__RV_pmd_set_null.exit
  store i32 0, ptr %call.i, align 8, !tbaa !13
  %count.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i, i64 0, i32 1
  %53 = load i64, ptr %count.i, align 8, !tbaa !11
  switch i64 %53, label %if.else.i [
    i64 0, label %__RV_stat_node_dec.exit
    i64 1, label %if.then6.i
  ]

if.then6.i:                                       ; preds = %__RV_pmd_dc_snda.exit.i47
  call void @free(ptr noundef nonnull %call.i) #38
  br label %__RV_stat_node_dec.exit

if.else.i:                                        ; preds = %__RV_pmd_dc_snda.exit.i47
  %dec.i = add i64 %53, -1
  store i64 %dec.i, ptr %count.i, align 8, !tbaa !11
  br label %__RV_stat_node_dec.exit

__RV_stat_node_dec.exit:                          ; preds = %__RV_pmd_dc_snda.exit.i47, %if.then6.i, %if.else.i
  call void @llvm.lifetime.end.p0(i64 10, ptr nonnull %buffer) #38
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %_RV_pmd_96948244577168) #38
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %_RV_pmd_input_96948244575032) #38
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @_RV_vulnerable_function(ptr noundef %p1_pmd, ptr noundef %p1) local_unnamed_addr #0 {
entry:
  %call = tail call ptr @__RV_fmd_tbl_create(ptr noundef nonnull @vulnerable_function, i8 noundef zeroext 1)
  %0 = load ptr, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i.i = icmp eq ptr %0, null
  br i1 %cmp.i.i.i.i, label %if.then.i.i.i.i, label %entry.if.end.i_crit_edge.i.i

entry.if.end.i_crit_edge.i.i:                     ; preds = %entry
  %capacity.i.phi.trans.insert.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %0, i64 0, i32 1
  %.pre.i.i = load i64, ptr %capacity.i.phi.trans.insert.i.i, align 8, !tbaa !38
  %.pre9.i.i = load ptr, ptr %0, align 8, !tbaa !36
  %1 = add i64 %.pre.i.i, -1
  br label %if.end.i.i.i

if.then.i.i.i.i:                                  ; preds = %entry
  %call.i.i.i.i.i = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i.i.i.i = icmp eq ptr %call.i.i.i.i.i, null
  br i1 %cmp.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, label %if.end.i.i.i.i.i

if.end.i.i.i.i.i:                                 ; preds = %if.then.i.i.i.i
  %calloc.i.i.i.i = tail call dereferenceable_or_null(8192) ptr @calloc(i64 1, i64 8192)
  store ptr %calloc.i.i.i.i, ptr %call.i.i.i.i.i, align 8, !tbaa !36
  %cmp3.i.i.i.i.i = icmp eq ptr %calloc.i.i.i.i, null
  br i1 %cmp3.i.i.i.i.i, label %if.then4.i.i.i.i.i, label %__RV_hashtbl_get_hashtbl_fmd.exit.i.i

if.then4.i.i.i.i.i:                               ; preds = %if.end.i.i.i.i.i
  tail call void @free(ptr noundef nonnull %call.i.i.i.i.i) #38
  br label %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i

__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i:    ; preds = %if.then4.i.i.i.i.i, %if.then.i.i.i.i
  store ptr null, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %__RV_fmd_tbl_update_pmd.exit

__RV_hashtbl_get_hashtbl_fmd.exit.i.i:            ; preds = %if.end.i.i.i.i.i
  %capacity8.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 1
  store i64 1024, ptr %capacity8.i.i.i.i.i, align 8, !tbaa !38
  %size.i.i.i.i.i = getelementptr inbounds %struct.__RV_hashtbl, ptr %call.i.i.i.i.i, i64 0, i32 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %size.i.i.i.i.i, i8 0, i64 16, i1 false)
  store ptr %call.i.i.i.i.i, ptr @__RV_hashtbl_get_hashtbl_ref_fmd.tbl, align 8, !tbaa !9
  br label %if.end.i.i.i

if.end.i.i.i:                                     ; preds = %__RV_hashtbl_get_hashtbl_fmd.exit.i.i, %entry.if.end.i_crit_edge.i.i
  %2 = phi ptr [ %calloc.i.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %.pre9.i.i, %entry.if.end.i_crit_edge.i.i ]
  %sub.i.i.i.i = phi i64 [ 1023, %__RV_hashtbl_get_hashtbl_fmd.exit.i.i ], [ %1, %entry.if.end.i_crit_edge.i.i ]
  %and.i.i.i.i = and i64 %sub.i.i.i.i, xor (i64 xor (i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)), i64 7), i64 lshr (i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)), i64 4)), i64 xor (i64 xor (i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 20), i64 lshr (i64 ptrtoint (ptr @vulnerable_function to i64), i64 12)), i64 ptrtoint (ptr @vulnerable_function to i64)))
  %add.ptr.i.i.i = getelementptr inbounds ptr, ptr %2, i64 %and.i.i.i.i
  %cur.015.i.i.i.i = load ptr, ptr %add.ptr.i.i.i, align 8, !tbaa !9
  %cmp16.i.i.i.i = icmp eq ptr %cur.015.i.i.i.i, null
  br i1 %cmp16.i.i.i.i, label %__RV_fmd_tbl_update_pmd.exit, label %if.end.i.preheader.i.i.i

if.end.i.preheader.i.i.i:                         ; preds = %if.end.i.i.i
  %func1.i13.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.015.i.i.i.i, i64 0, i32 2
  %3 = load ptr, ptr %func1.i13.i.i.i, align 8, !tbaa !26
  %cmp2.not.i14.i.i.i = icmp ult ptr %3, @vulnerable_function
  br i1 %cmp2.not.i14.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

while.cond.i.i.i.i:                               ; preds = %if.end.i.preheader.i.i.i, %if.end.i.i.i.i
  %cur.017.i15.i.i.i = phi ptr [ %cur.0.i.i.i.i, %if.end.i.i.i.i ], [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ]
  %next.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.017.i15.i.i.i, i64 0, i32 3
  %cur.0.i.i.i.i = load ptr, ptr %next.i.i.i.i, align 8, !tbaa !9
  %cmp.i.i2.i.i = icmp eq ptr %cur.0.i.i.i.i, null
  br i1 %cmp.i.i2.i.i, label %__RV_fmd_tbl_update_pmd.exit, label %if.end.i.i.i.i

if.end.i.i.i.i:                                   ; preds = %while.cond.i.i.i.i
  %func1.i.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %cur.0.i.i.i.i, i64 0, i32 2
  %4 = load ptr, ptr %func1.i.i.i.i, align 8, !tbaa !26
  %cmp2.not.i.i.i.i = icmp ult ptr %4, @vulnerable_function
  br i1 %cmp2.not.i.i.i.i, label %while.cond.i.i.i.i, label %__RV_list_find_fmd_ref.exit.i.i.i

__RV_list_find_fmd_ref.exit.i.i.i:                ; preds = %if.end.i.i.i.i, %if.end.i.preheader.i.i.i
  %5 = phi ptr [ %cur.015.i.i.i.i, %if.end.i.preheader.i.i.i ], [ %cur.0.i.i.i.i, %if.end.i.i.i.i ]
  %.lcssa.i.i.i = phi ptr [ %3, %if.end.i.preheader.i.i.i ], [ %4, %if.end.i.i.i.i ]
  %cmp5.i.not.i.i.i = icmp eq ptr %.lcssa.i.i.i, @vulnerable_function
  br i1 %cmp5.i.not.i.i.i, label %lor.lhs.false.i.i.i, label %__RV_fmd_tbl_update_pmd.exit

lor.lhs.false.i.i.i:                              ; preds = %__RV_list_find_fmd_ref.exit.i.i.i
  %6 = load ptr, ptr %5, align 8, !tbaa !23
  %cmp1.i.i.i = icmp eq ptr %6, null
  br i1 %cmp1.i.i.i, label %__RV_fmd_tbl_update_pmd.exit, label %lor.lhs.false2.i.i.i

lor.lhs.false2.i.i.i:                             ; preds = %lor.lhs.false.i.i.i
  %capacity.i.i.i = getelementptr inbounds %struct.__RV_fmd, ptr %5, i64 0, i32 1
  %7 = load i8, ptr %capacity.i.i.i, align 8, !tbaa !25
  %cmp4.not.i.i.i.not = icmp eq i8 %7, 0
  %spec.select = select i1 %cmp4.not.i.i.i.not, ptr null, ptr %6
  br label %__RV_fmd_tbl_update_pmd.exit

__RV_fmd_tbl_update_pmd.exit:                     ; preds = %while.cond.i.i.i.i, %lor.lhs.false2.i.i.i, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i, %if.end.i.i.i, %__RV_list_find_fmd_ref.exit.i.i.i, %lor.lhs.false.i.i.i
  %retval.0.i.i2.i = phi ptr [ null, %lor.lhs.false.i.i.i ], [ null, %if.end.i.i.i ], [ null, %__RV_list_find_fmd_ref.exit.i.i.i ], [ null, %__RV_hashtbl_get_hashtbl_fmd.exit.thread4.i.i ], [ %spec.select, %lor.lhs.false2.i.i.i ], [ null, %while.cond.i.i.i.i ]
  tail call void @__RV_fmd_pmd_cp_pmd(ptr noundef %retval.0.i.i2.i, ptr noundef %p1_pmd)
  tail call void @vulnerable_function(ptr noundef %p1)
  tail call void @__RV_fmd_tbl_remove(ptr noundef nonnull @vulnerable_function)
  %cmp.i = icmp eq ptr %p1_pmd, null
  br i1 %cmp.i, label %__RV_pmd_free_null_ptr.exit, label %if.end.i

if.end.i:                                         ; preds = %__RV_fmd_tbl_update_pmd.exit
  %pmdflag.i = getelementptr inbounds %struct.__RV_pmd, ptr %p1_pmd, i64 0, i32 3
  %8 = load i8, ptr %pmdflag.i, align 8, !tbaa !14
  %cmp1.i = icmp eq i8 %8, 2
  br i1 %cmp1.i, label %if.end.i.i.i3, label %__RV_pmd_free_null_ptr.exit

if.end.i.i.i3:                                    ; preds = %if.end.i
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %p1_pmd, i64 0, i32 2
  %9 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i4 = icmp eq ptr %9, null
  br i1 %cmp.i.i.i.i4, label %__RV_pmd_free.exit.i, label %if.end.i.i.i.i5

if.end.i.i.i.i5:                                  ; preds = %if.end.i.i.i3
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %9, i64 0, i32 1
  %10 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %10, label %if.else.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i:                                  ; preds = %if.end.i.i.i.i5
  %dec.i.i.i.i = add i64 %10, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i5
  %11 = load i32, ptr %9, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %11, 4
  tail call void @free(ptr noundef nonnull %9) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_free.exit.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %12 = load ptr, ptr @stderr, align 8, !tbaa !9
  %13 = load ptr, ptr %p1_pmd, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %p1_pmd, i64 0, i32 1
  %14 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef nonnull @.str.6, ptr noundef %13, ptr noundef %14) #37
  %15 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %15, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i

__RV_pmd_free.exit.i:                             ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i, %if.end.i.i.i.i5, %if.end.i.i.i3
  tail call void @free(ptr noundef nonnull %p1_pmd) #38
  br label %__RV_pmd_free_null_ptr.exit

__RV_pmd_free_null_ptr.exit:                      ; preds = %__RV_fmd_tbl_update_pmd.exit, %if.end.i, %__RV_pmd_free.exit.i
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @_RV_main(i32 noundef %argc, ptr noundef %argv) local_unnamed_addr #0 {
__RV_stat_node_create.exit:
  %is_string.i = alloca [2 x i8], align 2
  %_RV_pmd_argv_96948244577968 = alloca %struct.__RV_pmd, align 8
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %_RV_pmd_argv_96948244577968) #38
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %_RV_pmd_argv_96948244577968, i8 0, i64 32, i1 false)
  %call.i.i = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #39
  %cmp.i.i = icmp eq ptr %call.i.i, null
  br i1 %cmp.i.i, label %__RV_stat_node_create.exit.i, label %if.end.i.i

if.end.i.i:                                       ; preds = %__RV_stat_node_create.exit
  store i32 5, ptr %call.i.i, align 8, !tbaa !13
  %count2.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %call.i.i, i64 0, i32 1
  store i64 0, ptr %count2.i.i, align 8, !tbaa !11
  br label %__RV_stat_node_create.exit.i

__RV_stat_node_create.exit.i:                     ; preds = %if.end.i.i, %__RV_stat_node_create.exit
  %cmp28.i = icmp sgt i32 %argc, 0
  br i1 %cmp28.i, label %for.body.preheader.i, label %__RV_pmd_var_update_argv.exit.thread

__RV_pmd_var_update_argv.exit.thread:             ; preds = %__RV_stat_node_create.exit.i
  %idx.ext10.i69 = sext i32 %argc to i64
  %add.ptr11.i70 = getelementptr inbounds ptr, ptr %argv, i64 %idx.ext10.i69
  %call12.i71 = call ptr @__RV_pmd_set(ptr noundef nonnull %_RV_pmd_argv_96948244577968, ptr noundef %call.i.i, i32 noundef 0, ptr noundef %argv, ptr noundef %add.ptr11.i70)
  br label %if.then

for.body.preheader.i:                             ; preds = %__RV_stat_node_create.exit.i
  %wide.trip.count.i = zext i32 %argc to i64
  br label %for.body.i

for.body.i:                                       ; preds = %__RV_sstrlen.exit.i, %for.body.preheader.i
  %indvars.iv.i = phi i64 [ 0, %for.body.preheader.i ], [ %indvars.iv.next.i, %__RV_sstrlen.exit.i ]
  %add.ptr.i = getelementptr inbounds ptr, ptr %argv, i64 %indvars.iv.i
  %0 = load ptr, ptr %add.ptr.i, align 8, !tbaa !9
  %tobool.not5.i.i = icmp eq ptr %0, null
  br i1 %tobool.not5.i.i, label %__RV_sstrlen.exit.i, label %land.rhs.i.preheader.i

land.rhs.i.preheader.i:                           ; preds = %for.body.i
  %1 = load i8, ptr %0, align 1, !tbaa !45
  %cmp.not.i25.i = icmp eq i8 %1, 0
  br i1 %cmp.not.i25.i, label %__RV_sstrlen.exit.i, label %while.body.i.i

while.body.i.i:                                   ; preds = %land.rhs.i.preheader.i, %while.body.i.i
  %str.addr.06.i27.i = phi ptr [ %incdec.ptr.i.i, %while.body.i.i ], [ %0, %land.rhs.i.preheader.i ]
  %length.07.i26.i = phi i32 [ %inc.i.i, %while.body.i.i ], [ 0, %land.rhs.i.preheader.i ]
  %inc.i.i = add nuw nsw i32 %length.07.i26.i, 1
  %incdec.ptr.i.i = getelementptr inbounds i8, ptr %str.addr.06.i27.i, i64 1
  %2 = load i8, ptr %incdec.ptr.i.i, align 1, !tbaa !45
  %cmp.not.i.i = icmp eq i8 %2, 0
  br i1 %cmp.not.i.i, label %__RV_sstrlen.exit.i, label %while.body.i.i

__RV_sstrlen.exit.i:                              ; preds = %while.body.i.i, %land.rhs.i.preheader.i, %for.body.i
  %length.0.lcssa.i.i = phi i32 [ 0, %for.body.i ], [ 0, %land.rhs.i.preheader.i ], [ %inc.i.i, %while.body.i.i ]
  %idx.ext6.i = zext i32 %length.0.lcssa.i.i to i64
  %add.ptr7.i = getelementptr inbounds i8, ptr %0, i64 %idx.ext6.i
  %add.ptr8.i = getelementptr inbounds i8, ptr %add.ptr7.i, i64 1
  %call9.i = tail call ptr @__RV_pmd_tbl_update_sa(ptr noundef nonnull %add.ptr.i, ptr noundef %call.i.i, ptr noundef %0, ptr noundef nonnull %add.ptr8.i)
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %wide.trip.count.i
  br i1 %exitcond.not.i, label %__RV_pmd_var_update_argv.exit, label %for.body.i, !llvm.loop !49

__RV_pmd_var_update_argv.exit:                    ; preds = %__RV_sstrlen.exit.i
  %idx.ext10.i = sext i32 %argc to i64
  %add.ptr11.i = getelementptr inbounds ptr, ptr %argv, i64 %idx.ext10.i
  %call12.i = call ptr @__RV_pmd_set(ptr noundef nonnull %_RV_pmd_argv_96948244577968, ptr noundef %call.i.i, i32 noundef 0, ptr noundef %argv, ptr noundef nonnull %add.ptr11.i)
  %cmp = icmp slt i32 %argc, 2
  br i1 %cmp, label %if.then, label %if.end8

if.then:                                          ; preds = %__RV_pmd_var_update_argv.exit.thread, %__RV_pmd_var_update_argv.exit
  %idx.ext10.i74 = phi i64 [ %idx.ext10.i69, %__RV_pmd_var_update_argv.exit.thread ], [ %idx.ext10.i, %__RV_pmd_var_update_argv.exit ]
  %3 = load ptr, ptr @__RV_global_sa, align 8, !tbaa !9
  %call.i.i24 = call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32) #39
  %cmp.i.i25 = icmp eq ptr %call.i.i24, null
  br i1 %cmp.i.i25, label %__RV_pmd_create.exit, label %__RV_pmd_init_null.exit.i.i

__RV_pmd_init_null.exit.i.i:                      ; preds = %if.then
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %call.i.i24, i8 0, i64 24, i1 false)
  %pmdflag.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 3
  store i8 2, ptr %pmdflag.i.i.i, align 8, !tbaa !14
  br label %__RV_pmd_create.exit

__RV_pmd_create.exit:                             ; preds = %if.then, %__RV_pmd_init_null.exit.i.i
  %call1.i = call ptr @__RV_pmd_set(ptr noundef %call.i.i24, ptr noundef %3, i32 noundef 2, ptr noundef nonnull @.str.30, ptr noundef nonnull getelementptr inbounds ([26 x i8], ptr @.str.30, i64 1, i64 0))
  %4 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i = icmp eq ptr %4, null
  br i1 %cmp.i.i.i, label %if.then.i.i.i, label %__RV_trie_get_trie_pmd.exit.i

if.then.i.i.i:                                    ; preds = %__RV_pmd_create.exit
  %call.i.i.i.i = call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i = icmp eq ptr %call.i.i.i.i, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i, label %if.else.i.i.i.i, label %__RV_trie_create.exit.i.i.i

if.else.i.i.i.i:                                  ; preds = %if.then.i.i.i
  call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i:                      ; preds = %if.then.i.i.i
  store ptr %call.i.i.i.i, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i

__RV_trie_get_trie_pmd.exit.i:                    ; preds = %__RV_trie_create.exit.i.i.i, %__RV_pmd_create.exit
  %5 = phi ptr [ %4, %__RV_pmd_create.exit ], [ %call.i.i.i.i, %__RV_trie_create.exit.i.i.i ]
  %6 = ptrtoint ptr %argv to i64
  %shr.i.i.i = lshr i64 %6, 25
  %and.i.i.i = and i64 %shr.i.i.i, 8388607
  %arrayidx.i.i = getelementptr inbounds ptr, ptr %5, i64 %and.i.i.i
  %7 = load ptr, ptr %arrayidx.i.i, align 8, !tbaa !9
  %cmp.i.i26 = icmp eq ptr %7, null
  br i1 %cmp.i.i26, label %__RV_pmd_tbl_lookup.exit, label %if.end.i.i27

if.end.i.i27:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i
  %shr1.i.i.i = lshr i64 %6, 3
  %and2.i.i.i = and i64 %shr1.i.i.i, 4194303
  %pmdflag.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %7, i64 %and2.i.i.i, i32 3
  %8 = load i8, ptr %pmdflag.i.i, align 8, !tbaa !14
  %cmp2.i.i = icmp eq i8 %8, 0
  %arrayidx1.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %7, i64 %and2.i.i.i
  %spec.select.i.i = select i1 %cmp2.i.i, ptr null, ptr %arrayidx1.i.i
  br label %__RV_pmd_tbl_lookup.exit

__RV_pmd_tbl_lookup.exit:                         ; preds = %__RV_trie_get_trie_pmd.exit.i, %if.end.i.i27
  %retval.0.i.i = phi ptr [ null, %__RV_trie_get_trie_pmd.exit.i ], [ %spec.select.i.i, %if.end.i.i27 ]
  %call.i28 = call ptr @__RV_check_dpv(ptr noundef nonnull %_RV_pmd_argv_96948244577968, ptr noundef %argv, i64 noundef 8, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.31, i32 noundef 14, i32 noundef 51, ptr noundef nonnull @.str.32)
  %9 = load ptr, ptr %argv, align 8, !tbaa !9
  call void @llvm.lifetime.start.p0(i64 2, ptr nonnull %is_string.i) #38
  store i16 0, ptr %is_string.i, align 2
  br label %while.cond.i.outer.outer

while.cond.i.outer.outer:                         ; preds = %__RV_pmd_tbl_lookup.exit, %do.end.i
  %p.0.i.ph.ph = phi ptr [ @.str.30, %__RV_pmd_tbl_lookup.exit ], [ %incdec.ptr63.i, %do.end.i ]
  %fmt_cnt.0.i.ph.ph = phi i8 [ 0, %__RV_pmd_tbl_lookup.exit ], [ %inc64.i, %do.end.i ]
  %i.0.i.ph.ph = phi i8 [ 1, %__RV_pmd_tbl_lookup.exit ], [ %i.1.i, %do.end.i ]
  br label %while.cond.i.outer

while.cond.i.outer:                               ; preds = %while.cond.i.outer.outer, %if.then22.i
  %p.0.i.ph = phi ptr [ %add.ptr23.i, %if.then22.i ], [ %p.0.i.ph.ph, %while.cond.i.outer.outer ]
  %fmt_cnt.0.i.ph = phi i8 [ %add.i, %if.then22.i ], [ %fmt_cnt.0.i.ph.ph, %while.cond.i.outer.outer ]
  br label %while.cond.i

while.cond.i:                                     ; preds = %while.cond.i.backedge, %while.cond.i.outer
  %p.0.i = phi ptr [ %p.0.i.ph, %while.cond.i.outer ], [ %p.0.i.be, %while.cond.i.backedge ]
  %10 = load i8, ptr %p.0.i, align 1, !tbaa !45
  switch i8 %10, label %if.else65.i [
    i8 0, label %while.end.i
    i8 37, label %land.lhs.true.i
  ]

land.lhs.true.i:                                  ; preds = %while.cond.i
  %add.ptr.i29 = getelementptr inbounds i8, ptr %p.0.i, i64 1
  %11 = load i8, ptr %add.ptr.i29, align 1, !tbaa !45
  switch i8 %11, label %do.body.i.preheader [
    i8 37, label %if.then.i
    i8 42, label %land.lhs.true17.i
  ]

do.body.i.preheader:                              ; preds = %land.lhs.true17.i, %land.lhs.true.i
  br label %do.body.i

if.then.i:                                        ; preds = %land.lhs.true.i
  %add.ptr8.i31 = getelementptr inbounds i8, ptr %p.0.i, i64 2
  br label %while.cond.i.backedge

land.lhs.true17.i:                                ; preds = %land.lhs.true.i
  %add.ptr18.i = getelementptr inbounds i8, ptr %p.0.i, i64 2
  %12 = load i8, ptr %add.ptr18.i, align 1, !tbaa !45
  %cmp20.i = icmp eq i8 %12, 100
  br i1 %cmp20.i, label %if.then22.i, label %do.body.i.preheader

if.then22.i:                                      ; preds = %land.lhs.true17.i
  %add.ptr23.i = getelementptr inbounds i8, ptr %p.0.i, i64 3
  %add.i = add i8 %fmt_cnt.0.i.ph, 2
  br label %while.cond.i.outer, !llvm.loop !73

do.body.i:                                        ; preds = %do.body.i.preheader, %do.cond.i
  %13 = phi i8 [ %.pre.i, %do.cond.i ], [ %11, %do.body.i.preheader ]
  %p.1.i = phi ptr [ %incdec.ptr.i, %do.cond.i ], [ %p.0.i, %do.body.i.preheader ]
  %incdec.ptr.i = getelementptr inbounds i8, ptr %p.1.i, i64 1
  %14 = add i8 %13, -48
  %or.cond123.i = icmp ult i8 %14, 10
  br i1 %or.cond123.i, label %do.cond.i, label %if.end.i30

if.end.i30:                                       ; preds = %do.body.i
  switch i8 %13, label %do.end.i [
    i8 46, label %do.cond.i
    i8 42, label %do.cond.i
    i8 115, label %do.end.i.loopexit
    i8 91, label %do.end.i.loopexit
  ]

do.cond.i:                                        ; preds = %if.end.i30, %if.end.i30, %do.body.i
  %incdec.ptr.phi.trans.insert.i = getelementptr inbounds i8, ptr %p.1.i, i64 2
  %.pre.i = load i8, ptr %incdec.ptr.phi.trans.insert.i, align 1, !tbaa !45
  br label %do.body.i

do.end.i.loopexit:                                ; preds = %if.end.i30, %if.end.i30
  br label %do.end.i

do.end.i:                                         ; preds = %if.end.i30, %do.end.i.loopexit
  %.sink.i = phi i8 [ 1, %do.end.i.loopexit ], [ 0, %if.end.i30 ]
  %idxprom61.i = zext i8 %i.0.i.ph.ph to i64
  %arrayidx62.i = getelementptr inbounds [2 x i8], ptr %is_string.i, i64 0, i64 %idxprom61.i
  store i8 %.sink.i, ptr %arrayidx62.i, align 1, !tbaa !45
  %i.1.i = add i8 %i.0.i.ph.ph, 1
  %incdec.ptr63.i = getelementptr inbounds i8, ptr %p.1.i, i64 2
  %inc64.i = add i8 %fmt_cnt.0.i.ph, 1
  br label %while.cond.i.outer.outer, !llvm.loop !73

if.else65.i:                                      ; preds = %while.cond.i
  %incdec.ptr66.i = getelementptr inbounds i8, ptr %p.0.i, i64 1
  br label %while.cond.i.backedge

while.cond.i.backedge:                            ; preds = %if.else65.i, %if.then.i
  %p.0.i.be = phi ptr [ %add.ptr8.i31, %if.then.i ], [ %incdec.ptr66.i, %if.else65.i ]
  br label %while.cond.i, !llvm.loop !73

while.end.i:                                      ; preds = %while.cond.i
  %cmp71.i = icmp ugt i8 %fmt_cnt.0.i.ph, 1
  br i1 %cmp71.i, label %if.then73.i, label %if.end76.i

if.then73.i:                                      ; preds = %while.end.i
  %conv70.i = zext i8 %fmt_cnt.0.i.ph to i32
  %15 = load ptr, ptr @stderr, align 8, !tbaa !9
  %16 = call i64 @fwrite(ptr nonnull @.str.34, i64 58, i64 1, ptr %15) #37
  %17 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call75.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %17, ptr noundef nonnull @.str.38, i32 noundef %conv70.i) #37
  br label %if.end76.i

if.end76.i:                                       ; preds = %if.then73.i, %while.end.i
  %sub.ptr.lhs.cast.i = ptrtoint ptr %p.0.i to i64
  %add77.i = add i64 %sub.ptr.lhs.cast.i, add (i64 sub (i64 0, i64 ptrtoint (ptr @.str.30 to i64)), i64 1)
  %call78.i = call ptr @__RV_check_dpv(ptr noundef %call.i.i24, ptr noundef nonnull @.str.30, i64 noundef %add77.i, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.36, i32 noundef 14, i32 noundef 16, ptr noundef nonnull @.str.39)
  %arrayidx79.i = getelementptr inbounds [2 x i8], ptr %is_string.i, i64 0, i64 1
  %18 = load i8, ptr %arrayidx79.i, align 1, !tbaa !45
  %cmp81.i = icmp eq i8 %18, 1
  %tobool84.i = icmp ne ptr %9, null
  %or.cond.i = and i1 %tobool84.i, %cmp81.i
  br i1 %or.cond.i, label %land.rhs.i.preheader.i35, label %if.end90.i

land.rhs.i.preheader.i35:                         ; preds = %if.end76.i
  %19 = load i8, ptr %9, align 1, !tbaa !45
  %cmp.not.i8.i = icmp eq i8 %19, 0
  br i1 %cmp.not.i8.i, label %__RV_sstrlen.exit.i40, label %while.body.i.i36

while.body.i.i36:                                 ; preds = %land.rhs.i.preheader.i35, %while.body.i.i36
  %str.addr.06.i10.i = phi ptr [ %incdec.ptr.i.i38, %while.body.i.i36 ], [ %9, %land.rhs.i.preheader.i35 ]
  %length.07.i9.i = phi i32 [ %inc.i.i37, %while.body.i.i36 ], [ 0, %land.rhs.i.preheader.i35 ]
  %inc.i.i37 = add nuw nsw i32 %length.07.i9.i, 1
  %incdec.ptr.i.i38 = getelementptr inbounds i8, ptr %str.addr.06.i10.i, i64 1
  %20 = load i8, ptr %incdec.ptr.i.i38, align 1, !tbaa !45
  %cmp.not.i.i39 = icmp eq i8 %20, 0
  br i1 %cmp.not.i.i39, label %__RV_sstrlen.exit.loopexit.i, label %while.body.i.i36

__RV_sstrlen.exit.loopexit.i:                     ; preds = %while.body.i.i36
  %21 = add nuw nsw i32 %length.07.i9.i, 2
  %22 = zext i32 %21 to i64
  br label %__RV_sstrlen.exit.i40

__RV_sstrlen.exit.i40:                            ; preds = %__RV_sstrlen.exit.loopexit.i, %land.rhs.i.preheader.i35
  %length.07.i.lcssa.i = phi i64 [ 1, %land.rhs.i.preheader.i35 ], [ %22, %__RV_sstrlen.exit.loopexit.i ]
  %call89.i = call ptr @__RV_check_dpv(ptr noundef %retval.0.i.i, ptr noundef nonnull %9, i64 noundef %length.07.i.lcssa.i, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.36, i32 noundef 14, i32 noundef 46, ptr noundef nonnull @.str.32)
  br label %if.end90.i

if.end90.i:                                       ; preds = %__RV_sstrlen.exit.i40, %if.end76.i
  %call91.i = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.30, ptr noundef %9)
  br i1 %cmp.i.i25, label %__RV_pmd_free_null_ptr.exit.i, label %if.end.i.i33

if.end.i.i33:                                     ; preds = %if.end90.i
  %pmdflag.i.i34 = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 3
  %23 = load i8, ptr %pmdflag.i.i34, align 8, !tbaa !14
  %cmp1.i.i = icmp eq i8 %23, 2
  br i1 %cmp1.i.i, label %if.end.i.i.i.i, label %__RV_pmd_free_null_ptr.exit.i

if.end.i.i.i.i:                                   ; preds = %if.end.i.i33
  %snda.i.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 2
  %24 = load ptr, ptr %snda.i.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i.i = icmp eq ptr %24, null
  br i1 %cmp.i.i.i.i.i, label %__RV_pmd_free.exit.i.i, label %if.end.i.i.i.i.i

if.end.i.i.i.i.i:                                 ; preds = %if.end.i.i.i.i
  %count.i.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %24, i64 0, i32 1
  %25 = load i64, ptr %count.i.i.i.i.i, align 8, !tbaa !11
  switch i64 %25, label %if.else.i.i.i.i.i [
    i64 0, label %__RV_pmd_free.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i.i
  ]

if.else.i.i.i.i.i:                                ; preds = %if.end.i.i.i.i.i
  %dec.i.i.i.i.i = add i64 %25, -1
  store i64 %dec.i.i.i.i.i, ptr %count.i.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i.i

__RV_stat_node_dec.exit.i.i.i.i:                  ; preds = %if.end.i.i.i.i.i
  %26 = load i32, ptr %24, align 8, !tbaa !13
  %cmp7.i.not.i.i.i.i = icmp eq i32 %26, 4
  call void @free(ptr noundef nonnull %24) #38
  br i1 %cmp7.i.not.i.i.i.i, label %if.then4.i.i.i.i, label %__RV_pmd_free.exit.i.i

if.then4.i.i.i.i:                                 ; preds = %__RV_stat_node_dec.exit.i.i.i.i
  %27 = load ptr, ptr @stderr, align 8, !tbaa !9
  %28 = load ptr, ptr %call.i.i24, align 8, !tbaa !17
  %bound.i.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %call.i.i24, i64 0, i32 1
  %29 = load ptr, ptr %bound.i.i.i.i, align 8, !tbaa !18
  %call5.i.i.i.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %27, ptr noundef nonnull @.str.6, ptr noundef %28, ptr noundef %29) #37
  %30 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i.i = add i64 %30, 1
  store i64 %inc.i.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i.i

__RV_pmd_free.exit.i.i:                           ; preds = %if.then4.i.i.i.i, %__RV_stat_node_dec.exit.i.i.i.i, %if.else.i.i.i.i.i, %if.end.i.i.i.i.i, %if.end.i.i.i.i
  call void @free(ptr noundef nonnull %call.i.i24) #38
  br label %__RV_pmd_free_null_ptr.exit.i

__RV_pmd_free_null_ptr.exit.i:                    ; preds = %__RV_pmd_free.exit.i.i, %if.end.i.i33, %if.end90.i
  %cmp.i124.i = icmp eq ptr %retval.0.i.i, null
  br i1 %cmp.i124.i, label %_RV_printf_96948244578872.exit, label %if.end.i125.i

if.end.i125.i:                                    ; preds = %__RV_pmd_free_null_ptr.exit.i
  %pmdflag.i126.i = getelementptr inbounds %struct.__RV_pmd, ptr %retval.0.i.i, i64 0, i32 3
  %31 = load i8, ptr %pmdflag.i126.i, align 8, !tbaa !14
  %cmp1.i127.i = icmp eq i8 %31, 2
  br i1 %cmp1.i127.i, label %if.end.i.i.i128.i, label %_RV_printf_96948244578872.exit

if.end.i.i.i128.i:                                ; preds = %if.end.i125.i
  %snda.i.i.i129.i = getelementptr inbounds %struct.__RV_pmd, ptr %retval.0.i.i, i64 0, i32 2
  %32 = load ptr, ptr %snda.i.i.i129.i, align 8, !tbaa !16
  %cmp.i.i.i.i130.i = icmp eq ptr %32, null
  br i1 %cmp.i.i.i.i130.i, label %__RV_pmd_free.exit.i135.i, label %if.end.i.i.i.i131.i

if.end.i.i.i.i131.i:                              ; preds = %if.end.i.i.i128.i
  %count.i.i.i.i132.i = getelementptr inbounds %struct.__RV_stat_node, ptr %32, i64 0, i32 1
  %33 = load i64, ptr %count.i.i.i.i132.i, align 8, !tbaa !11
  switch i64 %33, label %if.else.i.i.i.i140.i [
    i64 0, label %__RV_pmd_free.exit.i135.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i133.i
  ]

if.else.i.i.i.i140.i:                             ; preds = %if.end.i.i.i.i131.i
  %dec.i.i.i.i141.i = add i64 %33, -1
  store i64 %dec.i.i.i.i141.i, ptr %count.i.i.i.i132.i, align 8, !tbaa !11
  br label %__RV_pmd_free.exit.i135.i

__RV_stat_node_dec.exit.i.i.i133.i:               ; preds = %if.end.i.i.i.i131.i
  %34 = load i32, ptr %32, align 8, !tbaa !13
  %cmp7.i.not.i.i.i134.i = icmp eq i32 %34, 4
  call void @free(ptr noundef nonnull %32) #38
  br i1 %cmp7.i.not.i.i.i134.i, label %if.then4.i.i.i136.i, label %__RV_pmd_free.exit.i135.i

if.then4.i.i.i136.i:                              ; preds = %__RV_stat_node_dec.exit.i.i.i133.i
  %35 = load ptr, ptr @stderr, align 8, !tbaa !9
  %36 = load ptr, ptr %retval.0.i.i, align 8, !tbaa !17
  %bound.i.i.i137.i = getelementptr inbounds %struct.__RV_pmd, ptr %retval.0.i.i, i64 0, i32 1
  %37 = load ptr, ptr %bound.i.i.i137.i, align 8, !tbaa !18
  %call5.i.i.i138.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %35, ptr noundef nonnull @.str.6, ptr noundef %36, ptr noundef %37) #37
  %38 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i139.i = add i64 %38, 1
  store i64 %inc.i.i.i139.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_free.exit.i135.i

__RV_pmd_free.exit.i135.i:                        ; preds = %if.then4.i.i.i136.i, %__RV_stat_node_dec.exit.i.i.i133.i, %if.else.i.i.i.i140.i, %if.end.i.i.i.i131.i, %if.end.i.i.i128.i
  call void @free(ptr noundef nonnull %retval.0.i.i) #38
  br label %_RV_printf_96948244578872.exit

_RV_printf_96948244578872.exit:                   ; preds = %__RV_pmd_free_null_ptr.exit.i, %if.end.i125.i, %__RV_pmd_free.exit.i135.i
  call void @llvm.lifetime.end.p0(i64 2, ptr nonnull %is_string.i) #38
  br label %_RV_lbl_96948244579440

if.end8:                                          ; preds = %__RV_pmd_var_update_argv.exit
  %arrayidx9 = getelementptr inbounds ptr, ptr %argv, i64 1
  %39 = load ptr, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  %cmp.i.i.i41 = icmp eq ptr %39, null
  br i1 %cmp.i.i.i41, label %if.then.i.i.i55, label %__RV_trie_get_trie_pmd.exit.i42

if.then.i.i.i55:                                  ; preds = %if.end8
  %call.i.i.i.i56 = call ptr @mmap(ptr noundef null, i64 noundef 67108864, i32 noundef 3, i32 noundef 16418, i32 noundef -1, i64 noundef 0) #38
  %cmp.not.i.i.i.i57 = icmp eq ptr %call.i.i.i.i56, inttoptr (i64 -1 to ptr)
  br i1 %cmp.not.i.i.i.i57, label %if.else.i.i.i.i59, label %__RV_trie_create.exit.i.i.i58

if.else.i.i.i.i59:                                ; preds = %if.then.i.i.i55
  call void @__assert_fail(ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, i32 noundef 872, ptr noundef nonnull @__PRETTY_FUNCTION__.__RV_trie_create) #40
  unreachable

__RV_trie_create.exit.i.i.i58:                    ; preds = %if.then.i.i.i55
  store ptr %call.i.i.i.i56, ptr @__RV_trie_get_trie_ref_pmd.tbl, align 8, !tbaa !9
  br label %__RV_trie_get_trie_pmd.exit.i42

__RV_trie_get_trie_pmd.exit.i42:                  ; preds = %__RV_trie_create.exit.i.i.i58, %if.end8
  %40 = phi ptr [ %39, %if.end8 ], [ %call.i.i.i.i56, %__RV_trie_create.exit.i.i.i58 ]
  %41 = ptrtoint ptr %arrayidx9 to i64
  %shr.i.i.i43 = lshr i64 %41, 25
  %and.i.i.i44 = and i64 %shr.i.i.i43, 8388607
  %arrayidx.i.i45 = getelementptr inbounds ptr, ptr %40, i64 %and.i.i.i44
  %42 = load ptr, ptr %arrayidx.i.i45, align 8, !tbaa !9
  %cmp.i.i46 = icmp eq ptr %42, null
  br i1 %cmp.i.i46, label %__RV_pmd_tbl_lookup.exit60, label %if.end.i.i47

if.end.i.i47:                                     ; preds = %__RV_trie_get_trie_pmd.exit.i42
  %shr1.i.i.i48 = lshr i64 %41, 3
  %and2.i.i.i49 = and i64 %shr1.i.i.i48, 4194303
  %pmdflag.i.i50 = getelementptr inbounds %struct.__RV_pmd, ptr %42, i64 %and2.i.i.i49, i32 3
  %43 = load i8, ptr %pmdflag.i.i50, align 8, !tbaa !14
  %cmp2.i.i51 = icmp eq i8 %43, 0
  %arrayidx1.i.i52 = getelementptr inbounds %struct.__RV_pmd, ptr %42, i64 %and2.i.i.i49
  %spec.select.i.i53 = select i1 %cmp2.i.i51, ptr null, ptr %arrayidx1.i.i52
  br label %__RV_pmd_tbl_lookup.exit60

__RV_pmd_tbl_lookup.exit60:                       ; preds = %__RV_trie_get_trie_pmd.exit.i42, %if.end.i.i47
  %retval.0.i.i54 = phi ptr [ null, %__RV_trie_get_trie_pmd.exit.i42 ], [ %spec.select.i.i53, %if.end.i.i47 ]
  %call.i62 = call ptr @__RV_check_dpv(ptr noundef nonnull %_RV_pmd_argv_96948244577968, ptr noundef nonnull %arrayidx9, i64 noundef 8, ptr noundef nonnull @.str.25, ptr noundef nonnull @.str.31, i32 noundef 17, i32 noundef 30, ptr noundef nonnull @.str.33)
  %44 = load ptr, ptr %arrayidx9, align 8, !tbaa !9
  call void @_RV_vulnerable_function(ptr noundef %retval.0.i.i54, ptr noundef %44)
  br label %_RV_lbl_96948244579440

_RV_lbl_96948244579440:                           ; preds = %_RV_printf_96948244578872.exit, %__RV_pmd_tbl_lookup.exit60
  %idx.ext10.i73 = phi i64 [ %idx.ext10.i74, %_RV_printf_96948244578872.exit ], [ %idx.ext10.i, %__RV_pmd_tbl_lookup.exit60 ]
  %_RV_ret_val.0 = phi i32 [ 1, %_RV_printf_96948244578872.exit ], [ 0, %__RV_pmd_tbl_lookup.exit60 ]
  call void @__RV_pmd_tbl_remove_pa(ptr noundef %argv, i64 noundef %idx.ext10.i73)
  %snda.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_argv_96948244577968, i64 0, i32 2
  %45 = load ptr, ptr %snda.i.i.i, align 8, !tbaa !16
  %cmp.i.i.i.i = icmp eq ptr %45, null
  br i1 %cmp.i.i.i.i, label %__RV_pmd_dc_snda.exit.i.i, label %if.end.i.i.i.i63

if.end.i.i.i.i63:                                 ; preds = %_RV_lbl_96948244579440
  %count.i.i.i.i = getelementptr inbounds %struct.__RV_stat_node, ptr %45, i64 0, i32 1
  %46 = load i64, ptr %count.i.i.i.i, align 8, !tbaa !11
  switch i64 %46, label %if.else.i.i.i.i66 [
    i64 0, label %__RV_pmd_dc_snda.exit.i.i
    i64 1, label %__RV_stat_node_dec.exit.i.i.i
  ]

if.else.i.i.i.i66:                                ; preds = %if.end.i.i.i.i63
  %dec.i.i.i.i = add i64 %46, -1
  store i64 %dec.i.i.i.i, ptr %count.i.i.i.i, align 8, !tbaa !11
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_stat_node_dec.exit.i.i.i:                    ; preds = %if.end.i.i.i.i63
  %47 = load i32, ptr %45, align 8, !tbaa !13
  %cmp7.i.not.i.i.i = icmp eq i32 %47, 4
  call void @free(ptr noundef nonnull %45) #38
  br i1 %cmp7.i.not.i.i.i, label %if.then4.i.i.i, label %__RV_pmd_dc_snda.exit.i.i

if.then4.i.i.i:                                   ; preds = %__RV_stat_node_dec.exit.i.i.i
  %48 = load ptr, ptr @stderr, align 8, !tbaa !9
  %49 = load ptr, ptr %_RV_pmd_argv_96948244577968, align 8, !tbaa !17
  %bound.i.i.i = getelementptr inbounds %struct.__RV_pmd, ptr %_RV_pmd_argv_96948244577968, i64 0, i32 1
  %50 = load ptr, ptr %bound.i.i.i, align 8, !tbaa !18
  %call5.i.i.i = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %48, ptr noundef nonnull @.str.6, ptr noundef %49, ptr noundef %50) #37
  %51 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %inc.i.i.i = add i64 %51, 1
  store i64 %inc.i.i.i, ptr @__RV_error_count, align 8, !tbaa !5
  br label %__RV_pmd_dc_snda.exit.i.i

__RV_pmd_dc_snda.exit.i.i:                        ; preds = %if.then4.i.i.i, %__RV_stat_node_dec.exit.i.i.i, %if.else.i.i.i.i66, %if.end.i.i.i.i63, %_RV_lbl_96948244579440
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %_RV_pmd_argv_96948244577968) #38
  ret i32 %_RV_ret_val.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 noundef %argc, ptr noundef %argv) local_unnamed_addr #0 {
entry:
  tail call void @__RV_global_init_code()
  %call = tail call i32 @_RV_main(i32 noundef %argc, ptr noundef %argv), !range !74
  tail call void @__RV_global_clear_code()
  %0 = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  %cmp.i = icmp eq i64 %0, 1
  br i1 %cmp.i, label %if.then.i, label %if.end.i

if.then.i:                                        ; preds = %entry
  %1 = load ptr, ptr @stderr, align 8, !tbaa !9
  %2 = tail call i64 @fwrite(ptr nonnull @.str, i64 19, i64 1, ptr %1) #37
  %.pr.i = load i64, ptr @__RV_error_count, align 8, !tbaa !5
  br label %if.end.i

if.end.i:                                         ; preds = %if.then.i, %entry
  %3 = phi i64 [ %.pr.i, %if.then.i ], [ %0, %entry ]
  %cmp1.i = icmp ugt i64 %3, 1
  br i1 %cmp1.i, label %if.then2.i, label %__RV_print_error_count.exit

if.then2.i:                                       ; preds = %if.end.i
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %call3.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str.1, i64 noundef %3) #37
  br label %__RV_print_error_count.exit

__RV_print_error_count.exit:                      ; preds = %if.end.i, %if.then2.i
  ret i32 %call
}

; Function Attrs: nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #36

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { inlinehint mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { inlinehint mustprogress nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { inlinehint mustprogress nofree nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { inlinehint nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #14 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #15 = { mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #16 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #17 = { noreturn nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #18 = { nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #19 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #20 = { inlinehint nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #21 = { inlinehint mustprogress nounwind willreturn memory(readwrite, argmem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #22 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #23 = { inlinehint nounwind memory(readwrite, argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #24 = { nofree nounwind memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #25 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #26 = { mustprogress nofree nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #27 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #28 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #29 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #30 = { mustprogress nofree nosync nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #31 = { mustprogress nofree nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #32 = { mustprogress nofree nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #33 = { mustprogress nofree nounwind willreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #34 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #35 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #36 = { nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #37 = { cold }
attributes #38 = { nounwind }
attributes #39 = { nounwind allocsize(0) }
attributes #40 = { noreturn nounwind }
attributes #41 = { nounwind willreturn memory(read) }
attributes #42 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"clang version 17.0.6"}
!5 = !{!6, !6, i64 0}
!6 = !{!"long", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{!10, !10, i64 0}
!10 = !{!"any pointer", !7, i64 0}
!11 = !{!12, !6, i64 8}
!12 = !{!"", !7, i64 0, !6, i64 8}
!13 = !{!12, !7, i64 0}
!14 = !{!15, !7, i64 24}
!15 = !{!"__RV_pmd", !10, i64 0, !10, i64 8, !10, i64 16, !7, i64 24}
!16 = !{!15, !10, i64 16}
!17 = !{!15, !10, i64 0}
!18 = !{!15, !10, i64 8}
!19 = !{!20, !10, i64 16}
!20 = !{!"", !10, i64 0, !10, i64 8, !10, i64 16}
!21 = !{!20, !10, i64 0}
!22 = !{!20, !10, i64 8}
!23 = !{!24, !10, i64 0}
!24 = !{!"__RV_fmd", !10, i64 0, !7, i64 8, !10, i64 16, !10, i64 24}
!25 = !{!24, !7, i64 8}
!26 = !{!24, !10, i64 16}
!27 = !{!24, !10, i64 24}
!28 = distinct !{!28, !29, !30}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!"llvm.loop.unswitch.partial.disable"}
!31 = distinct !{!31, !29, !30}
!32 = distinct !{!32, !29, !30}
!33 = distinct !{!33, !29, !30}
!34 = distinct !{!34, !29, !30}
!35 = distinct !{!35, !29}
!36 = !{!37, !10, i64 0}
!37 = !{!"", !10, i64 0, !6, i64 8, !6, i64 16, !6, i64 24}
!38 = !{!37, !6, i64 8}
!39 = distinct !{!39, !29}
!40 = distinct !{!40, !29}
!41 = !{!37, !6, i64 16}
!42 = !{!37, !6, i64 24}
!43 = distinct !{!43, !29}
!44 = distinct !{!44, !29}
!45 = !{!7, !7, i64 0}
!46 = distinct !{!46, !29}
!47 = distinct !{!47, !29}
!48 = distinct !{!48, !29}
!49 = distinct !{!49, !29}
!50 = distinct !{!50, !29}
!51 = distinct !{!51, !29}
!52 = distinct !{!52, !29}
!53 = distinct !{!53, !29}
!54 = !{!55}
!55 = distinct !{!55, !56, !"vprintf: %__fmt"}
!56 = distinct !{!56, !"vprintf"}
!57 = distinct !{!57, !29}
!58 = distinct !{!58, !29}
!59 = distinct !{!59, !29}
!60 = distinct !{!60, !29}
!61 = distinct !{!61, !29}
!62 = distinct !{!62, !29}
!63 = !{!64, !64, i64 0}
!64 = !{!"int", !7, i64 0}
!65 = distinct !{!65, !29}
!66 = distinct !{!66, !29}
!67 = distinct !{!67, !29}
!68 = distinct !{!68, !29}
!69 = distinct !{!69, !29}
!70 = distinct !{!70, !29}
!71 = distinct !{!71, !29}
!72 = distinct !{!72, !29}
!73 = distinct !{!73, !29}
!74 = !{i32 0, i32 2}
