; ModuleID = '/workspace/examples/syrk.c'
source_filename = "/workspace/examples/syrk.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

$asan.module_ctor = comdat any

$asan.module_dtor = comdat any

$.str.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.1.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.2.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.3.21576b91ab9b15712202e1b4a494877f = comdat any

@stderr = external local_unnamed_addr global ptr, align 8
@.str = internal constant { [27 x i8], [37 x i8] } { [27 x i8] c"Usage: %s dump_code ni nj\0A\00", [37 x i8] zeroinitializer }, comdat($.str.21576b91ab9b15712202e1b4a494877f), align 32
@.str.1 = internal constant { [19 x i8], [45 x i8] } { [19 x i8] c"Allocation failed\0A\00", [45 x i8] zeroinitializer }, comdat($.str.1.21576b91ab9b15712202e1b4a494877f), align 32
@.str.2 = internal constant { [11 x i8], [21 x i8] } { [11 x i8] c"Check: %f\0A\00", [21 x i8] zeroinitializer }, comdat($.str.2.21576b91ab9b15712202e1b4a494877f), align 32
@.str.3 = internal constant { [8 x i8], [24 x i8] } { [8 x i8] c"%0.6lf \00", [24 x i8] zeroinitializer }, comdat($.str.3.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [27 x i8] c"/workspace/examples/syrk.c\00", align 1
@___asan_gen_.5 = private unnamed_addr constant [5 x i8] c".str\00", align 1
@___asan_gen_.6 = private unnamed_addr constant [7 x i8] c".str.1\00", align 1
@___asan_gen_.7 = private unnamed_addr constant [7 x i8] c".str.2\00", align 1
@___asan_gen_.8 = private unnamed_addr constant [7 x i8] c".str.3\00", align 1
@__asan_global_.str = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @0 to i64), i64 27, i64 64, i64 ptrtoint (ptr @___asan_gen_.5 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.21576b91ab9b15712202e1b4a494877f), !associated !0
@__asan_global_.str.1 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @1 to i64), i64 19, i64 64, i64 ptrtoint (ptr @___asan_gen_.6 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.1.21576b91ab9b15712202e1b4a494877f), !associated !1
@__asan_global_.str.2 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @2 to i64), i64 11, i64 32, i64 ptrtoint (ptr @___asan_gen_.7 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.2.21576b91ab9b15712202e1b4a494877f), !associated !2
@__asan_global_.str.3 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @3 to i64), i64 8, i64 32, i64 ptrtoint (ptr @___asan_gen_.8 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.3.21576b91ab9b15712202e1b4a494877f), !associated !3
@llvm.compiler.used = appending global [8 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @__asan_global_.str, ptr @__asan_global_.str.1, ptr @__asan_global_.str.2, ptr @__asan_global_.str.3], section "llvm.metadata"
@___asan_globals_registered = common hidden global i64 0
@__start_asan_globals = extern_weak hidden global i64
@__stop_asan_globals = extern_weak hidden global i64
@llvm.used = appending global [2 x ptr] [ptr @asan.module_ctor, ptr @asan.module_dtor], section "llvm.metadata"
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_ctor, ptr @asan.module_ctor }]
@llvm.global_dtors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_dtor, ptr @asan.module_dtor }]

@0 = private alias { [27 x i8], [37 x i8] }, ptr @.str
@1 = private alias { [19 x i8], [45 x i8] }, ptr @.str.1
@2 = private alias { [11 x i8], [21 x i8] }, ptr @.str.2
@3 = private alias { [8 x i8], [24 x i8] }, ptr @.str.3

; Function Attrs: nounwind sanitize_address uwtable
define dso_local i32 @main(i32 noundef %argc, ptr nocapture noundef readonly %argv) local_unnamed_addr #0 {
entry:
  %cmp = icmp slt i32 %argc, 4
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %0 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %1 = icmp ne i8 %0, 0
  br i1 %1, label %2, label %3

2:                                                ; preds = %if.then
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

3:                                                ; preds = %if.then
  %4 = load ptr, ptr @stderr, align 8, !tbaa !9
  %5 = ptrtoint ptr %argv to i64
  %6 = lshr i64 %5, 3
  %7 = add i64 %6, 2147450880
  %8 = inttoptr i64 %7 to ptr
  %9 = load i8, ptr %8, align 1
  %10 = icmp ne i8 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @__asan_report_load8(i64 %5) #8
  unreachable

12:                                               ; preds = %3
  %13 = load ptr, ptr %argv, align 8, !tbaa !9
  %call = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str, ptr noundef %13) #9
  br label %return

if.end:                                           ; preds = %entry
  %arrayidx1 = getelementptr inbounds ptr, ptr %argv, i64 1
  %14 = ptrtoint ptr %arrayidx1 to i64
  %15 = lshr i64 %14, 3
  %16 = add i64 %15, 2147450880
  %17 = inttoptr i64 %16 to ptr
  %18 = load i8, ptr %17, align 1
  %19 = icmp ne i8 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %if.end
  call void @__asan_report_load8(i64 %14) #8
  unreachable

21:                                               ; preds = %if.end
  %22 = load ptr, ptr %arrayidx1, align 8, !tbaa !9
  %call.i = tail call i64 @strtol(ptr nocapture noundef nonnull %22, ptr noundef null, i32 noundef 10) #10
  %arrayidx3 = getelementptr inbounds ptr, ptr %argv, i64 2
  %23 = ptrtoint ptr %arrayidx3 to i64
  %24 = lshr i64 %23, 3
  %25 = add i64 %24, 2147450880
  %26 = inttoptr i64 %25 to ptr
  %27 = load i8, ptr %26, align 1
  %28 = icmp ne i8 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %21
  call void @__asan_report_load8(i64 %23) #8
  unreachable

30:                                               ; preds = %21
  %31 = load ptr, ptr %arrayidx3, align 8, !tbaa !9
  %call.i63 = tail call i64 @strtol(ptr nocapture noundef nonnull %31, ptr noundef null, i32 noundef 10) #10
  %conv.i64 = trunc i64 %call.i63 to i32
  %arrayidx5 = getelementptr inbounds ptr, ptr %argv, i64 3
  %32 = ptrtoint ptr %arrayidx5 to i64
  %33 = lshr i64 %32, 3
  %34 = add i64 %33, 2147450880
  %35 = inttoptr i64 %34 to ptr
  %36 = load i8, ptr %35, align 1
  %37 = icmp ne i8 %36, 0
  br i1 %37, label %38, label %39

38:                                               ; preds = %30
  call void @__asan_report_load8(i64 %32) #8
  unreachable

39:                                               ; preds = %30
  %40 = load ptr, ptr %arrayidx5, align 8, !tbaa !9
  %call.i65 = tail call i64 @strtol(ptr nocapture noundef nonnull %40, ptr noundef null, i32 noundef 10) #10
  %conv.i66 = trunc i64 %call.i65 to i32
  %sext = shl i64 %call.i63, 32
  %conv = ashr exact i64 %sext, 32
  %mul = ashr exact i64 %sext, 29
  %mul8 = mul i64 %mul, %conv
  %call9 = tail call noalias ptr @malloc(i64 noundef %mul8) #11
  %sext83 = shl i64 %call.i65, 32
  %conv12 = ashr exact i64 %sext83, 32
  %mul13 = mul i64 %conv12, %mul
  %call14 = tail call noalias ptr @malloc(i64 noundef %mul13) #11
  %tobool.not = icmp eq ptr %call9, null
  %tobool15.not = icmp eq ptr %call14, null
  %or.cond = or i1 %tobool.not, %tobool15.not
  br i1 %or.cond, label %if.then16, label %if.end18

if.then16:                                        ; preds = %39
  %41 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %42 = icmp ne i8 %41, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %if.then16
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

44:                                               ; preds = %if.then16
  %45 = load ptr, ptr @stderr, align 8, !tbaa !9
  %46 = tail call i64 @fwrite(ptr nonnull @.str.1, i64 18, i64 1, ptr %45) #9
  tail call void @free(ptr noundef %call9) #10
  tail call void @free(ptr noundef %call14) #10
  br label %return

if.end18:                                         ; preds = %39
  %cmp58.i = icmp sgt i32 %conv.i64, 0
  br i1 %cmp58.i, label %for.cond1.preheader.lr.ph.i, label %kernel_syrk.exit.thread

for.cond1.preheader.lr.ph.i:                      ; preds = %if.end18
  %cmp256.i = icmp sgt i32 %conv.i66, 0
  %conv6.i = sitofp i32 %conv.i64 to double
  br i1 %cmp256.i, label %for.cond1.preheader.us.preheader.i, label %for.cond1.preheader.lr.ph.i.for.cond18.preheader.lr.ph.i_crit_edge

for.cond1.preheader.lr.ph.i.for.cond18.preheader.lr.ph.i_crit_edge: ; preds = %for.cond1.preheader.lr.ph.i
  %.pre = and i64 %call.i63, 4294967295
  br label %for.cond18.preheader.lr.ph.i

for.cond1.preheader.us.preheader.i:               ; preds = %for.cond1.preheader.lr.ph.i
  %47 = and i64 %call.i65, 4294967295
  %wide.trip.count71.i = and i64 %call.i63, 4294967295
  %min.iters.check = icmp ult i64 %47, 2
  %n.mod.vf = and i64 %call.i65, 1
  %n.vec = sub nsw i64 %47, %n.mod.vf
  %broadcast.splatinsert85 = insertelement <2 x double> poison, double %conv6.i, i64 0
  %broadcast.splat86 = shufflevector <2 x double> %broadcast.splatinsert85, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br label %for.cond1.preheader.us.i

for.cond1.preheader.us.i:                         ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i, %for.cond1.preheader.us.preheader.i
  %indvars.iv67.i = phi i64 [ 0, %for.cond1.preheader.us.preheader.i ], [ %indvars.iv.next68.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i ]
  %48 = trunc i64 %indvars.iv67.i to i32
  %conv.us.i = sitofp i32 %48 to double
  %49 = mul nuw nsw i64 %indvars.iv67.i, %47
  br i1 %min.iters.check, label %for.body4.us.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %for.cond1.preheader.us.i
  %broadcast.splatinsert = insertelement <2 x double> poison, double %conv.us.i, i64 0
  %broadcast.splat = shufflevector <2 x double> %broadcast.splatinsert, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %62, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %62 ]
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next, %62 ]
  %50 = sitofp <2 x i32> %vec.ind to <2 x double>
  %51 = fmul <2 x double> %broadcast.splat, %50
  %52 = fdiv <2 x double> %51, %broadcast.splat86
  %53 = add nuw nsw i64 %index, %49
  %54 = getelementptr inbounds double, ptr %call14, i64 %53
  %55 = ptrtoint ptr %54 to i64
  %56 = lshr i64 %55, 3
  %57 = add i64 %56, 2147450880
  %58 = inttoptr i64 %57 to ptr
  %59 = load i16, ptr %58, align 1
  %60 = icmp ne i16 %59, 0
  br i1 %60, label %61, label %62

61:                                               ; preds = %vector.body
  call void @__asan_report_store16(i64 %55) #8
  unreachable

62:                                               ; preds = %vector.body
  store <2 x double> %52, ptr %54, align 8, !tbaa !13
  %index.next = add nuw i64 %index, 2
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %63 = icmp eq i64 %index.next, %n.vec
  br i1 %63, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %62
  br i1 %cmp.n, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i.preheader

for.body4.us.i.preheader:                         ; preds = %for.cond1.preheader.us.i, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %for.cond1.preheader.us.i ], [ %n.vec, %middle.block ]
  br label %for.body4.us.i

for.body4.us.i:                                   ; preds = %for.body4.us.i.preheader, %73
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %73 ], [ %indvars.iv.i.ph, %for.body4.us.i.preheader ]
  %64 = trunc i64 %indvars.iv.i to i32
  %conv5.us.i = sitofp i32 %64 to double
  %mul.us.i = fmul double %conv.us.i, %conv5.us.i
  %div.us.i = fdiv double %mul.us.i, %conv6.i
  %65 = add nuw nsw i64 %indvars.iv.i, %49
  %arrayidx.us.i = getelementptr inbounds double, ptr %call14, i64 %65
  %66 = ptrtoint ptr %arrayidx.us.i to i64
  %67 = lshr i64 %66, 3
  %68 = add i64 %67, 2147450880
  %69 = inttoptr i64 %68 to ptr
  %70 = load i8, ptr %69, align 1
  %71 = icmp ne i8 %70, 0
  br i1 %71, label %72, label %73

72:                                               ; preds = %for.body4.us.i
  call void @__asan_report_store8(i64 %66) #8
  unreachable

73:                                               ; preds = %for.body4.us.i
  store double %div.us.i, ptr %arrayidx.us.i, align 8, !tbaa !13
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %47
  br i1 %exitcond.not.i, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i, !llvm.loop !19

for.cond1.for.cond.cleanup3_crit_edge.us.i:       ; preds = %73, %middle.block
  %indvars.iv.next68.i = add nuw nsw i64 %indvars.iv67.i, 1
  %exitcond72.not.i = icmp eq i64 %indvars.iv.next68.i, %wide.trip.count71.i
  br i1 %exitcond72.not.i, label %for.cond18.preheader.lr.ph.i, label %for.cond1.preheader.us.i, !llvm.loop !20

for.cond18.preheader.lr.ph.i:                     ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i, %for.cond1.preheader.lr.ph.i.for.cond18.preheader.lr.ph.i_crit_edge
  %.pre-phi = phi i64 [ %.pre, %for.cond1.preheader.lr.ph.i.for.cond18.preheader.lr.ph.i_crit_edge ], [ %wide.trip.count71.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i ]
  %min.iters.check89 = icmp ult i64 %.pre-phi, 2
  %n.vec92 = and i64 %.pre-phi, 4294967294
  %broadcast.splatinsert101 = insertelement <2 x double> poison, double %conv6.i, i64 0
  %broadcast.splat102 = shufflevector <2 x double> %broadcast.splatinsert101, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n94 = icmp eq i64 %.pre-phi, %n.vec92
  br label %for.cond18.preheader.us.i

for.cond18.preheader.us.i:                        ; preds = %for.cond18.for.cond.cleanup21_crit_edge.us.i, %for.cond18.preheader.lr.ph.i
  %indvars.iv79.i = phi i64 [ %indvars.iv.next80.i, %for.cond18.for.cond.cleanup21_crit_edge.us.i ], [ 0, %for.cond18.preheader.lr.ph.i ]
  %74 = trunc i64 %indvars.iv79.i to i32
  %conv23.us.i = sitofp i32 %74 to double
  %75 = mul nuw nsw i64 %indvars.iv79.i, %.pre-phi
  br i1 %min.iters.check89, label %for.body22.us.i.preheader, label %vector.ph90

vector.ph90:                                      ; preds = %for.cond18.preheader.us.i
  %broadcast.splatinsert99 = insertelement <2 x double> poison, double %conv23.us.i, i64 0
  %broadcast.splat100 = shufflevector <2 x double> %broadcast.splatinsert99, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body95

vector.body95:                                    ; preds = %88, %vector.ph90
  %index96 = phi i64 [ 0, %vector.ph90 ], [ %index.next103, %88 ]
  %vec.ind97 = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph90 ], [ %vec.ind.next98, %88 ]
  %76 = sitofp <2 x i32> %vec.ind97 to <2 x double>
  %77 = fmul <2 x double> %broadcast.splat100, %76
  %78 = fdiv <2 x double> %77, %broadcast.splat102
  %79 = add nuw nsw i64 %index96, %75
  %80 = getelementptr inbounds double, ptr %call9, i64 %79
  %81 = ptrtoint ptr %80 to i64
  %82 = lshr i64 %81, 3
  %83 = add i64 %82, 2147450880
  %84 = inttoptr i64 %83 to ptr
  %85 = load i16, ptr %84, align 1
  %86 = icmp ne i16 %85, 0
  br i1 %86, label %87, label %88

87:                                               ; preds = %vector.body95
  call void @__asan_report_store16(i64 %81) #8
  unreachable

88:                                               ; preds = %vector.body95
  store <2 x double> %78, ptr %80, align 8, !tbaa !13
  %index.next103 = add nuw i64 %index96, 2
  %vec.ind.next98 = add <2 x i32> %vec.ind97, <i32 2, i32 2>
  %89 = icmp eq i64 %index.next103, %n.vec92
  br i1 %89, label %middle.block87, label %vector.body95, !llvm.loop !21

middle.block87:                                   ; preds = %88
  br i1 %cmp.n94, label %for.cond18.for.cond.cleanup21_crit_edge.us.i, label %for.body22.us.i.preheader

for.body22.us.i.preheader:                        ; preds = %for.cond18.preheader.us.i, %middle.block87
  %indvars.iv73.i.ph = phi i64 [ 0, %for.cond18.preheader.us.i ], [ %n.vec92, %middle.block87 ]
  br label %for.body22.us.i

for.body22.us.i:                                  ; preds = %for.body22.us.i.preheader, %99
  %indvars.iv73.i = phi i64 [ %indvars.iv.next74.i, %99 ], [ %indvars.iv73.i.ph, %for.body22.us.i.preheader ]
  %90 = trunc i64 %indvars.iv73.i to i32
  %conv24.us.i = sitofp i32 %90 to double
  %mul25.us.i = fmul double %conv23.us.i, %conv24.us.i
  %div27.us.i = fdiv double %mul25.us.i, %conv6.i
  %91 = add nuw nsw i64 %indvars.iv73.i, %75
  %arrayidx31.us.i = getelementptr inbounds double, ptr %call9, i64 %91
  %92 = ptrtoint ptr %arrayidx31.us.i to i64
  %93 = lshr i64 %92, 3
  %94 = add i64 %93, 2147450880
  %95 = inttoptr i64 %94 to ptr
  %96 = load i8, ptr %95, align 1
  %97 = icmp ne i8 %96, 0
  br i1 %97, label %98, label %99

98:                                               ; preds = %for.body22.us.i
  call void @__asan_report_store8(i64 %92) #8
  unreachable

99:                                               ; preds = %for.body22.us.i
  store double %div27.us.i, ptr %arrayidx31.us.i, align 8, !tbaa !13
  %indvars.iv.next74.i = add nuw nsw i64 %indvars.iv73.i, 1
  %exitcond78.not.i = icmp eq i64 %indvars.iv.next74.i, %.pre-phi
  br i1 %exitcond78.not.i, label %for.cond18.for.cond.cleanup21_crit_edge.us.i, label %for.body22.us.i, !llvm.loop !22

for.cond18.for.cond.cleanup21_crit_edge.us.i:     ; preds = %99, %middle.block87
  %indvars.iv.next80.i = add nuw nsw i64 %indvars.iv79.i, 1
  %exitcond84.not.i = icmp eq i64 %indvars.iv.next80.i, %.pre-phi
  br i1 %exitcond84.not.i, label %for.cond1.preheader.us.i68.preheader, label %for.cond18.preheader.us.i, !llvm.loop !23

for.cond1.preheader.us.i68.preheader:             ; preds = %for.cond18.for.cond.cleanup21_crit_edge.us.i
  %min.iters.check106 = icmp ult i64 %.pre-phi, 4
  %n.vec109 = and i64 %.pre-phi, 4294967292
  %cmp.n111 = icmp eq i64 %.pre-phi, %n.vec109
  br label %for.cond1.preheader.us.i68

for.cond1.preheader.us.i68:                       ; preds = %for.cond1.preheader.us.i68.preheader, %for.cond1.for.cond.cleanup3_crit_edge.us.i74
  %indvars.iv87.i = phi i64 [ %indvars.iv.next88.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i74 ], [ 0, %for.cond1.preheader.us.i68.preheader ]
  %100 = mul nuw nsw i64 %indvars.iv87.i, %.pre-phi
  br i1 %min.iters.check106, label %for.body4.us.i69.preheader, label %vector.body112

vector.body112:                                   ; preds = %for.cond1.preheader.us.i68, %119
  %index113 = phi i64 [ %index.next115, %119 ], [ 0, %for.cond1.preheader.us.i68 ]
  %101 = add nuw nsw i64 %index113, %100
  %102 = getelementptr inbounds double, ptr %call9, i64 %101
  %103 = ptrtoint ptr %102 to i64
  %104 = lshr i64 %103, 3
  %105 = add i64 %104, 2147450880
  %106 = inttoptr i64 %105 to ptr
  %107 = load i16, ptr %106, align 1
  %108 = icmp ne i16 %107, 0
  br i1 %108, label %109, label %110

109:                                              ; preds = %vector.body112
  call void @__asan_report_load16(i64 %103) #8
  unreachable

110:                                              ; preds = %vector.body112
  %wide.load = load <2 x double>, ptr %102, align 8, !tbaa !13
  %111 = getelementptr inbounds double, ptr %102, i64 2
  %112 = ptrtoint ptr %111 to i64
  %113 = lshr i64 %112, 3
  %114 = add i64 %113, 2147450880
  %115 = inttoptr i64 %114 to ptr
  %116 = load i16, ptr %115, align 1
  %117 = icmp ne i16 %116, 0
  br i1 %117, label %118, label %119

118:                                              ; preds = %110
  call void @__asan_report_load16(i64 %112) #8
  unreachable

119:                                              ; preds = %110
  %wide.load114 = load <2 x double>, ptr %111, align 8, !tbaa !13
  %120 = fmul <2 x double> %wide.load, <double 2.123000e+03, double 2.123000e+03>
  %121 = fmul <2 x double> %wide.load114, <double 2.123000e+03, double 2.123000e+03>
  store <2 x double> %120, ptr %102, align 8, !tbaa !13
  store <2 x double> %121, ptr %111, align 8, !tbaa !13
  %index.next115 = add nuw i64 %index113, 4
  %122 = icmp eq i64 %index.next115, %n.vec109
  br i1 %122, label %middle.block104, label %vector.body112, !llvm.loop !24

middle.block104:                                  ; preds = %119
  br i1 %cmp.n111, label %for.cond1.for.cond.cleanup3_crit_edge.us.i74, label %for.body4.us.i69.preheader

for.body4.us.i69.preheader:                       ; preds = %for.cond1.preheader.us.i68, %middle.block104
  %indvars.iv.i70.ph = phi i64 [ 0, %for.cond1.preheader.us.i68 ], [ %n.vec109, %middle.block104 ]
  br label %for.body4.us.i69

for.body4.us.i69:                                 ; preds = %for.body4.us.i69.preheader, %131
  %indvars.iv.i70 = phi i64 [ %indvars.iv.next.i72, %131 ], [ %indvars.iv.i70.ph, %for.body4.us.i69.preheader ]
  %123 = add nuw nsw i64 %indvars.iv.i70, %100
  %arrayidx.us.i71 = getelementptr inbounds double, ptr %call9, i64 %123
  %124 = ptrtoint ptr %arrayidx.us.i71 to i64
  %125 = lshr i64 %124, 3
  %126 = add i64 %125, 2147450880
  %127 = inttoptr i64 %126 to ptr
  %128 = load i8, ptr %127, align 1
  %129 = icmp ne i8 %128, 0
  br i1 %129, label %130, label %131

130:                                              ; preds = %for.body4.us.i69
  call void @__asan_report_load8(i64 %124) #8
  unreachable

131:                                              ; preds = %for.body4.us.i69
  %132 = load double, ptr %arrayidx.us.i71, align 8, !tbaa !13
  %mul5.us.i = fmul double %132, 2.123000e+03
  store double %mul5.us.i, ptr %arrayidx.us.i71, align 8, !tbaa !13
  %indvars.iv.next.i72 = add nuw nsw i64 %indvars.iv.i70, 1
  %exitcond.not.i73 = icmp eq i64 %indvars.iv.next.i72, %.pre-phi
  br i1 %exitcond.not.i73, label %for.cond1.for.cond.cleanup3_crit_edge.us.i74, label %for.body4.us.i69, !llvm.loop !25

for.cond1.for.cond.cleanup3_crit_edge.us.i74:     ; preds = %131, %middle.block104
  %indvars.iv.next88.i = add nuw nsw i64 %indvars.iv87.i, 1
  %exitcond92.not.i = icmp eq i64 %indvars.iv.next88.i, %.pre-phi
  br i1 %exitcond92.not.i, label %for.cond10.preheader.i, label %for.cond1.preheader.us.i68, !llvm.loop !26

for.cond10.preheader.i:                           ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i74
  br i1 %cmp256.i, label %for.cond15.preheader.us.us.preheader.i, label %kernel_syrk.exit

for.cond15.preheader.us.us.preheader.i:           ; preds = %for.cond10.preheader.i
  %133 = and i64 %call.i65, 4294967295
  %xtraiter = and i64 %call.i65, 1
  %134 = icmp eq i64 %133, 1
  %unroll_iter = sub nsw i64 %133, %xtraiter
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond15.preheader.us.us.i

for.cond15.preheader.us.us.i:                     ; preds = %for.cond15.for.cond.cleanup17_crit_edge.split.us.us.us.i, %for.cond15.preheader.us.us.preheader.i
  %indvars.iv107.i = phi i64 [ 0, %for.cond15.preheader.us.us.preheader.i ], [ %indvars.iv.next108.i, %for.cond15.for.cond.cleanup17_crit_edge.split.us.us.us.i ]
  %135 = mul nuw nsw i64 %indvars.iv107.i, %133
  %136 = mul nuw nsw i64 %indvars.iv107.i, %.pre-phi
  br label %for.cond19.preheader.us.us.us.i

for.cond19.preheader.us.us.us.i:                  ; preds = %218, %for.cond15.preheader.us.us.i
  %indvars.iv100.i = phi i64 [ %indvars.iv.next101.i, %218 ], [ 0, %for.cond15.preheader.us.us.i ]
  %137 = mul nuw nsw i64 %indvars.iv100.i, %133
  %138 = add nuw nsw i64 %indvars.iv100.i, %136
  %arrayidx36.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %138
  %139 = ptrtoint ptr %arrayidx36.us.us.us.i to i64
  %140 = lshr i64 %139, 3
  %141 = add i64 %140, 2147450880
  %142 = inttoptr i64 %141 to ptr
  %143 = load i8, ptr %142, align 1
  %144 = icmp ne i8 %143, 0
  br i1 %144, label %145, label %146

145:                                              ; preds = %for.cond19.preheader.us.us.us.i
  call void @__asan_report_load8(i64 %139) #8
  unreachable

146:                                              ; preds = %for.cond19.preheader.us.us.us.i
  %arrayidx36.promoted.us.us.us.i = load double, ptr %arrayidx36.us.us.us.i, align 8, !tbaa !13
  br i1 %134, label %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa, label %for.body22.us.us.us.i

for.body22.us.us.us.i:                            ; preds = %146, %187
  %indvars.iv93.i = phi i64 [ %indvars.iv.next94.i.1, %187 ], [ 0, %146 ]
  %147 = phi double [ %189, %187 ], [ %arrayidx36.promoted.us.us.us.i, %146 ]
  %niter = phi i64 [ %niter.next.1, %187 ], [ 0, %146 ]
  %148 = add nuw nsw i64 %indvars.iv93.i, %135
  %arrayidx26.us.us.us.i = getelementptr inbounds double, ptr %call14, i64 %148
  %149 = ptrtoint ptr %arrayidx26.us.us.us.i to i64
  %150 = lshr i64 %149, 3
  %151 = add i64 %150, 2147450880
  %152 = inttoptr i64 %151 to ptr
  %153 = load i8, ptr %152, align 1
  %154 = icmp ne i8 %153, 0
  br i1 %154, label %155, label %156

155:                                              ; preds = %for.body22.us.us.us.i
  call void @__asan_report_load8(i64 %149) #8
  unreachable

156:                                              ; preds = %for.body22.us.us.us.i
  %157 = load double, ptr %arrayidx26.us.us.us.i, align 8, !tbaa !13
  %mul27.us.us.us.i = fmul double %157, 3.241200e+04
  %158 = add nuw nsw i64 %indvars.iv93.i, %137
  %arrayidx31.us.us.us.i = getelementptr inbounds double, ptr %call14, i64 %158
  %159 = ptrtoint ptr %arrayidx31.us.us.us.i to i64
  %160 = lshr i64 %159, 3
  %161 = add i64 %160, 2147450880
  %162 = inttoptr i64 %161 to ptr
  %163 = load i8, ptr %162, align 1
  %164 = icmp ne i8 %163, 0
  br i1 %164, label %165, label %166

165:                                              ; preds = %156
  call void @__asan_report_load8(i64 %159) #8
  unreachable

166:                                              ; preds = %156
  %167 = load double, ptr %arrayidx31.us.us.us.i, align 8, !tbaa !13
  %168 = tail call double @llvm.fmuladd.f64(double %mul27.us.us.us.i, double %167, double %147)
  %indvars.iv.next94.i = or i64 %indvars.iv93.i, 1
  %169 = add nuw nsw i64 %indvars.iv.next94.i, %135
  %arrayidx26.us.us.us.i.1 = getelementptr inbounds double, ptr %call14, i64 %169
  %170 = ptrtoint ptr %arrayidx26.us.us.us.i.1 to i64
  %171 = lshr i64 %170, 3
  %172 = add i64 %171, 2147450880
  %173 = inttoptr i64 %172 to ptr
  %174 = load i8, ptr %173, align 1
  %175 = icmp ne i8 %174, 0
  br i1 %175, label %176, label %177

176:                                              ; preds = %166
  call void @__asan_report_load8(i64 %170) #8
  unreachable

177:                                              ; preds = %166
  %178 = load double, ptr %arrayidx26.us.us.us.i.1, align 8, !tbaa !13
  %mul27.us.us.us.i.1 = fmul double %178, 3.241200e+04
  %179 = add nuw nsw i64 %indvars.iv.next94.i, %137
  %arrayidx31.us.us.us.i.1 = getelementptr inbounds double, ptr %call14, i64 %179
  %180 = ptrtoint ptr %arrayidx31.us.us.us.i.1 to i64
  %181 = lshr i64 %180, 3
  %182 = add i64 %181, 2147450880
  %183 = inttoptr i64 %182 to ptr
  %184 = load i8, ptr %183, align 1
  %185 = icmp ne i8 %184, 0
  br i1 %185, label %186, label %187

186:                                              ; preds = %177
  call void @__asan_report_load8(i64 %180) #8
  unreachable

187:                                              ; preds = %177
  %188 = load double, ptr %arrayidx31.us.us.us.i.1, align 8, !tbaa !13
  %189 = tail call double @llvm.fmuladd.f64(double %mul27.us.us.us.i.1, double %188, double %168)
  %indvars.iv.next94.i.1 = add nuw nsw i64 %indvars.iv93.i, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa, label %for.body22.us.us.us.i, !llvm.loop !27

for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa: ; preds = %187, %146
  %.lcssa.ph = phi double [ undef, %146 ], [ %189, %187 ]
  %indvars.iv93.i.unr = phi i64 [ 0, %146 ], [ %indvars.iv.next94.i.1, %187 ]
  %.unr = phi double [ %arrayidx36.promoted.us.us.us.i, %146 ], [ %189, %187 ]
  br i1 %lcmp.mod.not, label %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i, label %for.body22.us.us.us.i.epil

for.body22.us.us.us.i.epil:                       ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa
  %190 = add nuw nsw i64 %indvars.iv93.i.unr, %135
  %arrayidx26.us.us.us.i.epil = getelementptr inbounds double, ptr %call14, i64 %190
  %191 = ptrtoint ptr %arrayidx26.us.us.us.i.epil to i64
  %192 = lshr i64 %191, 3
  %193 = add i64 %192, 2147450880
  %194 = inttoptr i64 %193 to ptr
  %195 = load i8, ptr %194, align 1
  %196 = icmp ne i8 %195, 0
  br i1 %196, label %197, label %198

197:                                              ; preds = %for.body22.us.us.us.i.epil
  call void @__asan_report_load8(i64 %191) #8
  unreachable

198:                                              ; preds = %for.body22.us.us.us.i.epil
  %199 = load double, ptr %arrayidx26.us.us.us.i.epil, align 8, !tbaa !13
  %mul27.us.us.us.i.epil = fmul double %199, 3.241200e+04
  %200 = add nuw nsw i64 %indvars.iv93.i.unr, %137
  %arrayidx31.us.us.us.i.epil = getelementptr inbounds double, ptr %call14, i64 %200
  %201 = ptrtoint ptr %arrayidx31.us.us.us.i.epil to i64
  %202 = lshr i64 %201, 3
  %203 = add i64 %202, 2147450880
  %204 = inttoptr i64 %203 to ptr
  %205 = load i8, ptr %204, align 1
  %206 = icmp ne i8 %205, 0
  br i1 %206, label %207, label %208

207:                                              ; preds = %198
  call void @__asan_report_load8(i64 %201) #8
  unreachable

208:                                              ; preds = %198
  %209 = load double, ptr %arrayidx31.us.us.us.i.epil, align 8, !tbaa !13
  %210 = tail call double @llvm.fmuladd.f64(double %mul27.us.us.us.i.epil, double %209, double %.unr)
  br label %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i

for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i: ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa, %208
  %.lcssa = phi double [ %.lcssa.ph, %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i.unr-lcssa ], [ %210, %208 ]
  %211 = ptrtoint ptr %arrayidx36.us.us.us.i to i64
  %212 = lshr i64 %211, 3
  %213 = add i64 %212, 2147450880
  %214 = inttoptr i64 %213 to ptr
  %215 = load i8, ptr %214, align 1
  %216 = icmp ne i8 %215, 0
  br i1 %216, label %217, label %218

217:                                              ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i
  call void @__asan_report_store8(i64 %211) #8
  unreachable

218:                                              ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.us.us.i
  store double %.lcssa, ptr %arrayidx36.us.us.us.i, align 8, !tbaa !13
  %indvars.iv.next101.i = add nuw nsw i64 %indvars.iv100.i, 1
  %exitcond106.not.i = icmp eq i64 %indvars.iv.next101.i, %.pre-phi
  br i1 %exitcond106.not.i, label %for.cond15.for.cond.cleanup17_crit_edge.split.us.us.us.i, label %for.cond19.preheader.us.us.us.i, !llvm.loop !28

for.cond15.for.cond.cleanup17_crit_edge.split.us.us.us.i: ; preds = %218
  %indvars.iv.next108.i = add nuw nsw i64 %indvars.iv107.i, 1
  %exitcond113.not.i = icmp eq i64 %indvars.iv.next108.i, %.pre-phi
  br i1 %exitcond113.not.i, label %kernel_syrk.exit, label %for.cond15.preheader.us.us.i, !llvm.loop !29

kernel_syrk.exit:                                 ; preds = %for.cond15.for.cond.cleanup17_crit_edge.split.us.us.us.i, %for.cond10.preheader.i
  %219 = and i64 %call.i, 4294967295
  %cmp19 = icmp eq i64 %219, 1
  br i1 %cmp19, label %if.then21, label %if.else

kernel_syrk.exit.thread:                          ; preds = %if.end18
  %220 = and i64 %call.i, 4294967295
  %cmp1984 = icmp eq i64 %220, 1
  br i1 %cmp1984, label %print_array.exit, label %if.end30

if.then21:                                        ; preds = %kernel_syrk.exit
  br i1 %cmp58.i, label %for.cond1.preheader.us.preheader.i75, label %print_array.exit

for.cond1.preheader.us.preheader.i75:             ; preds = %if.then21
  %221 = and i64 %call.i63, 4294967295
  br label %for.cond1.preheader.us.i76

for.cond1.preheader.us.i76:                       ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i82, %for.cond1.preheader.us.preheader.i75
  %indvars.iv29.i = phi i64 [ 0, %for.cond1.preheader.us.preheader.i75 ], [ %indvars.iv.next30.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i82 ]
  %222 = mul nuw nsw i64 %indvars.iv29.i, %221
  br label %for.body4.us.i77

for.body4.us.i77:                                 ; preds = %for.inc.us.i, %for.cond1.preheader.us.i76
  %indvars.iv.i78 = phi i64 [ 0, %for.cond1.preheader.us.i76 ], [ %indvars.iv.next.i80, %for.inc.us.i ]
  %223 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %224 = icmp ne i8 %223, 0
  br i1 %224, label %225, label %226

225:                                              ; preds = %for.body4.us.i77
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

226:                                              ; preds = %for.body4.us.i77
  %227 = load ptr, ptr @stderr, align 8, !tbaa !9
  %228 = add nuw nsw i64 %indvars.iv.i78, %222
  %arrayidx.us.i79 = getelementptr inbounds double, ptr %call9, i64 %228
  %229 = ptrtoint ptr %arrayidx.us.i79 to i64
  %230 = lshr i64 %229, 3
  %231 = add i64 %230, 2147450880
  %232 = inttoptr i64 %231 to ptr
  %233 = load i8, ptr %232, align 1
  %234 = icmp ne i8 %233, 0
  br i1 %234, label %235, label %236

235:                                              ; preds = %226
  call void @__asan_report_load8(i64 %229) #8
  unreachable

236:                                              ; preds = %226
  %237 = load double, ptr %arrayidx.us.i79, align 8, !tbaa !13
  %call.us.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %227, ptr noundef nonnull @.str.3, double noundef %237) #9
  %238 = trunc i64 %228 to i32
  %rem.us.i = srem i32 %238, 20
  %cmp7.us.i = icmp eq i32 %rem.us.i, 0
  br i1 %cmp7.us.i, label %if.then.us.i, label %for.inc.us.i

if.then.us.i:                                     ; preds = %236
  %239 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %240 = icmp ne i8 %239, 0
  br i1 %240, label %241, label %242

241:                                              ; preds = %if.then.us.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

242:                                              ; preds = %if.then.us.i
  %243 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc22.us.i = tail call i32 @fputc(i32 10, ptr %243)
  br label %for.inc.us.i

for.inc.us.i:                                     ; preds = %242, %236
  %indvars.iv.next.i80 = add nuw nsw i64 %indvars.iv.i78, 1
  %exitcond.not.i81 = icmp eq i64 %indvars.iv.next.i80, %221
  br i1 %exitcond.not.i81, label %for.cond1.for.cond.cleanup3_crit_edge.us.i82, label %for.body4.us.i77, !llvm.loop !30

for.cond1.for.cond.cleanup3_crit_edge.us.i82:     ; preds = %for.inc.us.i
  %indvars.iv.next30.i = add nuw nsw i64 %indvars.iv29.i, 1
  %exitcond34.not.i = icmp eq i64 %indvars.iv.next30.i, %221
  br i1 %exitcond34.not.i, label %print_array.exit, label %for.cond1.preheader.us.i76, !llvm.loop !31

print_array.exit:                                 ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i82, %kernel_syrk.exit.thread, %if.then21
  %244 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %245 = icmp ne i8 %244, 0
  br i1 %245, label %246, label %247

246:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

247:                                              ; preds = %print_array.exit
  %248 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc.i = tail call i32 @fputc(i32 10, ptr %248)
  br label %if.end30

if.else:                                          ; preds = %kernel_syrk.exit
  br i1 %cmp58.i, label %if.then24, label %if.end30

if.then24:                                        ; preds = %if.else
  %249 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %250 = icmp ne i8 %249, 0
  br i1 %250, label %251, label %252

251:                                              ; preds = %if.then24
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

252:                                              ; preds = %if.then24
  %253 = load ptr, ptr @stderr, align 8, !tbaa !9
  %div61 = lshr i32 %conv.i64, 1
  %div6162 = add nuw i32 %conv.i64, 1
  %add = mul i32 %div61, %div6162
  %idxprom = sext i32 %add to i64
  %arrayidx27 = getelementptr inbounds double, ptr %call9, i64 %idxprom
  %254 = ptrtoint ptr %arrayidx27 to i64
  %255 = lshr i64 %254, 3
  %256 = add i64 %255, 2147450880
  %257 = inttoptr i64 %256 to ptr
  %258 = load i8, ptr %257, align 1
  %259 = icmp ne i8 %258, 0
  br i1 %259, label %260, label %261

260:                                              ; preds = %252
  call void @__asan_report_load8(i64 %254) #8
  unreachable

261:                                              ; preds = %252
  %262 = load double, ptr %arrayidx27, align 8, !tbaa !13
  %call28 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %253, ptr noundef nonnull @.str.2, double noundef %262) #9
  br label %if.end30

if.end30:                                         ; preds = %kernel_syrk.exit.thread, %if.else, %261, %247
  tail call void @free(ptr noundef nonnull %call9) #10
  tail call void @free(ptr noundef %call14) #10
  br label %return

return:                                           ; preds = %44, %if.end30, %12
  %retval.1 = phi i32 [ 1, %12 ], [ 0, %if.end30 ], [ 1, %44 ]
  ret i32 %retval.1
}

; Function Attrs: nofree nounwind
declare noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr nocapture noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr nocapture noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #5

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr nocapture noundef, i64 noundef, i64 noundef, ptr nocapture noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) local_unnamed_addr #6

declare void @__asan_report_load8(i64)

declare void @__asan_report_load16(i64)

declare void @__asan_report_store8(i64)

declare void @__asan_report_store16(i64)

declare void @__asan_register_elf_globals(i64, i64, i64)

declare void @__asan_unregister_elf_globals(i64, i64, i64)

declare void @__asan_init()

; Function Attrs: nounwind uwtable
define internal void @asan.module_ctor() #7 comdat {
  call void @__asan_init()
  call void @__asan_version_mismatch_check_v8()
  call void @__asan_register_elf_globals(i64 ptrtoint (ptr @___asan_globals_registered to i64), i64 ptrtoint (ptr @__start_asan_globals to i64), i64 ptrtoint (ptr @__stop_asan_globals to i64))
  ret void
}

declare void @__asan_version_mismatch_check_v8()

; Function Attrs: nounwind uwtable
define internal void @asan.module_dtor() #7 comdat {
  call void @__asan_unregister_elf_globals(i64 ptrtoint (ptr @___asan_globals_registered to i64), i64 ptrtoint (ptr @__start_asan_globals to i64), i64 ptrtoint (ptr @__stop_asan_globals to i64))
  ret void
}

attributes #0 = { nounwind sanitize_address uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind uwtable }
attributes #8 = { nomerge }
attributes #9 = { cold }
attributes #10 = { nounwind }
attributes #11 = { nounwind allocsize(0) }

!llvm.module.flags = !{!4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = !{ptr @.str}
!1 = !{ptr @.str.1}
!2 = !{ptr @.str.2}
!3 = !{ptr @.str.3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{!"clang version 17.0.6"}
!9 = !{!10, !10, i64 0}
!10 = !{!"any pointer", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{!14, !14, i64 0}
!14 = !{!"double", !11, i64 0}
!15 = distinct !{!15, !16, !17, !18}
!16 = !{!"llvm.loop.mustprogress"}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = !{!"llvm.loop.unroll.runtime.disable"}
!19 = distinct !{!19, !16, !18, !17}
!20 = distinct !{!20, !16}
!21 = distinct !{!21, !16, !17, !18}
!22 = distinct !{!22, !16, !18, !17}
!23 = distinct !{!23, !16}
!24 = distinct !{!24, !16, !17, !18}
!25 = distinct !{!25, !16, !18, !17}
!26 = distinct !{!26, !16}
!27 = distinct !{!27, !16}
!28 = distinct !{!28, !16}
!29 = distinct !{!29, !16}
!30 = distinct !{!30, !16}
!31 = distinct !{!31, !16}
