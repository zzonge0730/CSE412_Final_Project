; ModuleID = '/workspace/examples/jacobi-2d.c'
source_filename = "/workspace/examples/jacobi-2d.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

$asan.module_ctor = comdat any

$asan.module_dtor = comdat any

$.str.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.1.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.2.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.3.21576b91ab9b15712202e1b4a494877f = comdat any

@stderr = external local_unnamed_addr global ptr, align 8
@.str = internal constant { [30 x i8], [34 x i8] } { [30 x i8] c"Usage: %s dump_code tsteps n\0A\00", [34 x i8] zeroinitializer }, comdat($.str.21576b91ab9b15712202e1b4a494877f), align 32
@.str.1 = internal constant { [19 x i8], [45 x i8] } { [19 x i8] c"Allocation failed\0A\00", [45 x i8] zeroinitializer }, comdat($.str.1.21576b91ab9b15712202e1b4a494877f), align 32
@.str.2 = internal constant { [11 x i8], [21 x i8] } { [11 x i8] c"Check: %f\0A\00", [21 x i8] zeroinitializer }, comdat($.str.2.21576b91ab9b15712202e1b4a494877f), align 32
@.str.3 = internal constant { [8 x i8], [24 x i8] } { [8 x i8] c"%0.6lf \00", [24 x i8] zeroinitializer }, comdat($.str.3.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [32 x i8] c"/workspace/examples/jacobi-2d.c\00", align 1
@___asan_gen_.5 = private unnamed_addr constant [5 x i8] c".str\00", align 1
@___asan_gen_.6 = private unnamed_addr constant [7 x i8] c".str.1\00", align 1
@___asan_gen_.7 = private unnamed_addr constant [7 x i8] c".str.2\00", align 1
@___asan_gen_.8 = private unnamed_addr constant [7 x i8] c".str.3\00", align 1
@__asan_global_.str = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @0 to i64), i64 30, i64 64, i64 ptrtoint (ptr @___asan_gen_.5 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.21576b91ab9b15712202e1b4a494877f), !associated !0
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

@0 = private alias { [30 x i8], [34 x i8] }, ptr @.str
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
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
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
  call void @__asan_report_load8(i64 %5) #9
  unreachable

12:                                               ; preds = %3
  %13 = load ptr, ptr %argv, align 8, !tbaa !9
  %call = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef nonnull @.str, ptr noundef %13) #10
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
  call void @__asan_report_load8(i64 %14) #9
  unreachable

21:                                               ; preds = %if.end
  %22 = load ptr, ptr %arrayidx1, align 8, !tbaa !9
  %call.i = tail call i64 @strtol(ptr nocapture noundef nonnull %22, ptr noundef null, i32 noundef 10) #11
  %arrayidx3 = getelementptr inbounds ptr, ptr %argv, i64 2
  %23 = ptrtoint ptr %arrayidx3 to i64
  %24 = lshr i64 %23, 3
  %25 = add i64 %24, 2147450880
  %26 = inttoptr i64 %25 to ptr
  %27 = load i8, ptr %26, align 1
  %28 = icmp ne i8 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %21
  call void @__asan_report_load8(i64 %23) #9
  unreachable

30:                                               ; preds = %21
  %31 = load ptr, ptr %arrayidx3, align 8, !tbaa !9
  %call.i59 = tail call i64 @strtol(ptr nocapture noundef nonnull %31, ptr noundef null, i32 noundef 10) #11
  %conv.i60 = trunc i64 %call.i59 to i32
  %arrayidx5 = getelementptr inbounds ptr, ptr %argv, i64 3
  %32 = ptrtoint ptr %arrayidx5 to i64
  %33 = lshr i64 %32, 3
  %34 = add i64 %33, 2147450880
  %35 = inttoptr i64 %34 to ptr
  %36 = load i8, ptr %35, align 1
  %37 = icmp ne i8 %36, 0
  br i1 %37, label %38, label %39

38:                                               ; preds = %30
  call void @__asan_report_load8(i64 %32) #9
  unreachable

39:                                               ; preds = %30
  %40 = load ptr, ptr %arrayidx5, align 8, !tbaa !9
  %call.i61 = tail call i64 @strtol(ptr nocapture noundef nonnull %40, ptr noundef null, i32 noundef 10) #11
  %conv.i62 = trunc i64 %call.i61 to i32
  %sext = shl i64 %call.i61, 32
  %conv = ashr exact i64 %sext, 32
  %mul = ashr exact i64 %sext, 29
  %mul8 = mul i64 %mul, %conv
  %call9 = tail call noalias ptr @malloc(i64 noundef %mul8) #12
  %call14 = tail call noalias ptr @malloc(i64 noundef %mul8) #12
  %tobool.not = icmp eq ptr %call9, null
  %tobool15.not = icmp eq ptr %call14, null
  %or.cond = or i1 %tobool.not, %tobool15.not
  br i1 %or.cond, label %if.then16, label %if.end18

if.then16:                                        ; preds = %39
  %41 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %42 = icmp ne i8 %41, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %if.then16
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

44:                                               ; preds = %if.then16
  %45 = load ptr, ptr @stderr, align 8, !tbaa !9
  %46 = tail call i64 @fwrite(ptr nonnull @.str.1, i64 18, i64 1, ptr %45) #10
  tail call void @free(ptr noundef %call9) #11
  tail call void @free(ptr noundef %call14) #11
  br label %return

if.end18:                                         ; preds = %39
  %cmp38.i = icmp sgt i32 %conv.i62, 0
  br i1 %cmp38.i, label %for.cond1.preheader.lr.ph.i, label %kernel_jacobi_2d_imper.exit.thread

for.cond1.preheader.lr.ph.i:                      ; preds = %if.end18
  %conv6.i = sitofp i32 %conv.i62 to double
  %47 = and i64 %call.i61, 4294967295
  %min.iters.check = icmp ult i64 %47, 2
  %n.mod.vf = and i64 %call.i61, 1
  %n.vec = sub nsw i64 %47, %n.mod.vf
  %broadcast.splatinsert81 = insertelement <2 x double> poison, double %conv6.i, i64 0
  %broadcast.splat82 = shufflevector <2 x double> %broadcast.splatinsert81, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br label %for.cond1.preheader.us.i

for.cond1.preheader.us.i:                         ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i, %for.cond1.preheader.lr.ph.i
  %indvars.iv44.i = phi i64 [ %indvars.iv.next45.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i ], [ 0, %for.cond1.preheader.lr.ph.i ]
  %48 = trunc i64 %indvars.iv44.i to i32
  %conv.us.i = sitofp i32 %48 to double
  %49 = mul nuw nsw i64 %indvars.iv44.i, %47
  br i1 %min.iters.check, label %for.body4.us.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %for.cond1.preheader.us.i
  %broadcast.splatinsert = insertelement <2 x double> poison, double %conv.us.i, i64 0
  %broadcast.splat = shufflevector <2 x double> %broadcast.splatinsert, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %76, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %76 ]
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next, %76 ]
  %50 = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %51 = sitofp <2 x i32> %50 to <2 x double>
  %52 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %broadcast.splat, <2 x double> %51, <2 x double> <double 2.000000e+00, double 2.000000e+00>)
  %53 = fdiv <2 x double> %52, %broadcast.splat82
  %54 = add nuw nsw i64 %index, %49
  %55 = getelementptr inbounds double, ptr %call9, i64 %54
  %56 = ptrtoint ptr %55 to i64
  %57 = lshr i64 %56, 3
  %58 = add i64 %57, 2147450880
  %59 = inttoptr i64 %58 to ptr
  %60 = load i16, ptr %59, align 1
  %61 = icmp ne i16 %60, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %vector.body
  call void @__asan_report_store16(i64 %56) #9
  unreachable

63:                                               ; preds = %vector.body
  store <2 x double> %53, ptr %55, align 8, !tbaa !13
  %64 = add <2 x i32> %vec.ind, <i32 3, i32 3>
  %65 = sitofp <2 x i32> %64 to <2 x double>
  %66 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %broadcast.splat, <2 x double> %65, <2 x double> <double 3.000000e+00, double 3.000000e+00>)
  %67 = fdiv <2 x double> %66, %broadcast.splat82
  %68 = getelementptr inbounds double, ptr %call14, i64 %54
  %69 = ptrtoint ptr %68 to i64
  %70 = lshr i64 %69, 3
  %71 = add i64 %70, 2147450880
  %72 = inttoptr i64 %71 to ptr
  %73 = load i16, ptr %72, align 1
  %74 = icmp ne i16 %73, 0
  br i1 %74, label %75, label %76

75:                                               ; preds = %63
  call void @__asan_report_store16(i64 %69) #9
  unreachable

76:                                               ; preds = %63
  store <2 x double> %67, ptr %68, align 8, !tbaa !13
  %index.next = add nuw i64 %index, 2
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %77 = icmp eq i64 %index.next, %n.vec
  br i1 %77, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %76
  br i1 %cmp.n, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i.preheader

for.body4.us.i.preheader:                         ; preds = %for.cond1.preheader.us.i, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %for.cond1.preheader.us.i ], [ %n.vec, %middle.block ]
  br label %for.body4.us.i

for.body4.us.i:                                   ; preds = %for.body4.us.i.preheader, %99
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %99 ], [ %indvars.iv.i.ph, %for.body4.us.i.preheader ]
  %78 = trunc i64 %indvars.iv.i to i32
  %79 = add i32 %78, 2
  %conv5.us.i = sitofp i32 %79 to double
  %80 = tail call double @llvm.fmuladd.f64(double %conv.us.i, double %conv5.us.i, double 2.000000e+00)
  %div.us.i = fdiv double %80, %conv6.i
  %81 = add nuw nsw i64 %indvars.iv.i, %49
  %arrayidx.us.i = getelementptr inbounds double, ptr %call9, i64 %81
  %82 = ptrtoint ptr %arrayidx.us.i to i64
  %83 = lshr i64 %82, 3
  %84 = add i64 %83, 2147450880
  %85 = inttoptr i64 %84 to ptr
  %86 = load i8, ptr %85, align 1
  %87 = icmp ne i8 %86, 0
  br i1 %87, label %88, label %89

88:                                               ; preds = %for.body4.us.i
  call void @__asan_report_store8(i64 %82) #9
  unreachable

89:                                               ; preds = %for.body4.us.i
  store double %div.us.i, ptr %arrayidx.us.i, align 8, !tbaa !13
  %90 = add i32 %78, 3
  %conv10.us.i = sitofp i32 %90 to double
  %91 = tail call double @llvm.fmuladd.f64(double %conv.us.i, double %conv10.us.i, double 3.000000e+00)
  %div13.us.i = fdiv double %91, %conv6.i
  %arrayidx17.us.i = getelementptr inbounds double, ptr %call14, i64 %81
  %92 = ptrtoint ptr %arrayidx17.us.i to i64
  %93 = lshr i64 %92, 3
  %94 = add i64 %93, 2147450880
  %95 = inttoptr i64 %94 to ptr
  %96 = load i8, ptr %95, align 1
  %97 = icmp ne i8 %96, 0
  br i1 %97, label %98, label %99

98:                                               ; preds = %89
  call void @__asan_report_store8(i64 %92) #9
  unreachable

99:                                               ; preds = %89
  store double %div13.us.i, ptr %arrayidx17.us.i, align 8, !tbaa !13
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %47
  br i1 %exitcond.not.i, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i, !llvm.loop !19

for.cond1.for.cond.cleanup3_crit_edge.us.i:       ; preds = %99, %middle.block
  %indvars.iv.next45.i = add nuw nsw i64 %indvars.iv44.i, 1
  %exitcond49.not.i = icmp eq i64 %indvars.iv.next45.i, %47
  br i1 %exitcond49.not.i, label %init_array.exit, label %for.cond1.preheader.us.i, !llvm.loop !20

init_array.exit:                                  ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i
  %cmp117.i = icmp sgt i32 %conv.i60, 0
  %cmp2111.i = icmp sgt i32 %conv.i62, 2
  %or.cond74 = and i1 %cmp117.i, %cmp2111.i
  br i1 %or.cond74, label %for.cond1.preheader.us.us.preheader.i, label %kernel_jacobi_2d_imper.exit

for.cond1.preheader.us.us.preheader.i:            ; preds = %init_array.exit
  %sub.i = add i64 %call.i61, 4294967295
  %100 = and i64 %call.i61, 4294967295
  %wide.trip.count153.i = and i64 %sub.i, 4294967295
  %101 = shl nuw nsw i64 %100, 3
  %102 = add nuw nsw i64 %101, 8
  %103 = shl nuw nsw i64 %wide.trip.count153.i, 3
  %104 = add nsw i64 %103, -8
  %105 = add nsw i64 %wide.trip.count153.i, -2
  %106 = add nsw i64 %wide.trip.count153.i, -1
  %min.iters.check87 = icmp ult i64 %106, 2
  %107 = trunc i64 %105 to i32
  %108 = icmp ugt i64 %105, 4294967295
  %n.vec90 = and i64 %106, -2
  %ind.end = or i64 %106, 1
  %cmp.n92 = icmp eq i64 %106, %n.vec90
  %xtraiter = and i64 %106, 1
  %109 = icmp eq i64 %105, 0
  %unroll_iter = and i64 %106, -2
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond1.preheader.us.us.i

for.cond1.preheader.us.us.i:                      ; preds = %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i, %for.cond1.preheader.us.us.preheader.i
  %t.0118.us.us.i = phi i32 [ %inc69.us.us.i, %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i ], [ 0, %for.cond1.preheader.us.us.preheader.i ]
  br label %for.cond5.preheader.us.us.us.i

for.cond5.preheader.us.us.us.i:                   ; preds = %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i, %for.cond1.preheader.us.us.i
  %indvar83 = phi i32 [ %indvar.next84, %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i ], [ 0, %for.cond1.preheader.us.us.i ]
  %indvars.iv146.i = phi i64 [ %indvars.iv.next147.i, %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i ], [ 1, %for.cond1.preheader.us.us.i ]
  %110 = mul nuw nsw i64 %indvars.iv146.i, %100
  %sub11.us.us.us.i = add nuw i64 %110, 4294967295
  %indvars.iv.next147.i = add nuw nsw i64 %indvars.iv146.i, 1
  %111 = mul nuw nsw i64 %indvars.iv.next147.i, %100
  %112 = add nsw i64 %indvars.iv146.i, -1
  %113 = mul nuw nsw i64 %112, %100
  br i1 %min.iters.check87, label %for.body9.us.us.us.i.preheader, label %vector.scevcheck

vector.scevcheck:                                 ; preds = %for.cond5.preheader.us.us.us.i
  %114 = add i32 %indvar83, 1
  %115 = mul i32 %114, %conv.i62
  %116 = add i32 %115, %107
  %117 = icmp slt i32 %116, %115
  %118 = or i1 %117, %108
  br i1 %118, label %for.body9.us.us.us.i.preheader, label %vector.body93

vector.body93:                                    ; preds = %vector.scevcheck, %185
  %index94 = phi i64 [ %index.next99, %185 ], [ 0, %vector.scevcheck ]
  %offset.idx = or i64 %index94, 1
  %119 = add nuw nsw i64 %offset.idx, %110
  %120 = getelementptr inbounds double, ptr %call9, i64 %119
  %121 = ptrtoint ptr %120 to i64
  %122 = lshr i64 %121, 3
  %123 = add i64 %122, 2147450880
  %124 = inttoptr i64 %123 to ptr
  %125 = load i16, ptr %124, align 1
  %126 = icmp ne i16 %125, 0
  br i1 %126, label %127, label %128

127:                                              ; preds = %vector.body93
  call void @__asan_report_load16(i64 %121) #9
  unreachable

128:                                              ; preds = %vector.body93
  %wide.load = load <2 x double>, ptr %120, align 8, !tbaa !13
  %129 = add i64 %sub11.us.us.us.i, %offset.idx
  %130 = shl i64 %129, 32
  %131 = ashr exact i64 %130, 32
  %132 = getelementptr inbounds double, ptr %call9, i64 %131
  %133 = ptrtoint ptr %132 to i64
  %134 = lshr i64 %133, 3
  %135 = add i64 %134, 2147450880
  %136 = inttoptr i64 %135 to ptr
  %137 = load i16, ptr %136, align 1
  %138 = icmp ne i16 %137, 0
  br i1 %138, label %139, label %140

139:                                              ; preds = %128
  call void @__asan_report_load16(i64 %133) #9
  unreachable

140:                                              ; preds = %128
  %wide.load95 = load <2 x double>, ptr %132, align 8, !tbaa !13
  %141 = fadd <2 x double> %wide.load, %wide.load95
  %142 = add i64 %index94, 2
  %143 = add nuw nsw i64 %142, %110
  %144 = getelementptr inbounds double, ptr %call9, i64 %143
  %145 = ptrtoint ptr %144 to i64
  %146 = lshr i64 %145, 3
  %147 = add i64 %146, 2147450880
  %148 = inttoptr i64 %147 to ptr
  %149 = load i16, ptr %148, align 1
  %150 = icmp ne i16 %149, 0
  br i1 %150, label %151, label %152

151:                                              ; preds = %140
  call void @__asan_report_load16(i64 %145) #9
  unreachable

152:                                              ; preds = %140
  %wide.load96 = load <2 x double>, ptr %144, align 8, !tbaa !13
  %153 = fadd <2 x double> %141, %wide.load96
  %154 = add nuw nsw i64 %offset.idx, %111
  %155 = getelementptr inbounds double, ptr %call9, i64 %154
  %156 = ptrtoint ptr %155 to i64
  %157 = lshr i64 %156, 3
  %158 = add i64 %157, 2147450880
  %159 = inttoptr i64 %158 to ptr
  %160 = load i16, ptr %159, align 1
  %161 = icmp ne i16 %160, 0
  br i1 %161, label %162, label %163

162:                                              ; preds = %152
  call void @__asan_report_load16(i64 %156) #9
  unreachable

163:                                              ; preds = %152
  %wide.load97 = load <2 x double>, ptr %155, align 8, !tbaa !13
  %164 = fadd <2 x double> %153, %wide.load97
  %165 = add nuw nsw i64 %offset.idx, %113
  %166 = getelementptr inbounds double, ptr %call9, i64 %165
  %167 = ptrtoint ptr %166 to i64
  %168 = lshr i64 %167, 3
  %169 = add i64 %168, 2147450880
  %170 = inttoptr i64 %169 to ptr
  %171 = load i16, ptr %170, align 1
  %172 = icmp ne i16 %171, 0
  br i1 %172, label %173, label %174

173:                                              ; preds = %163
  call void @__asan_report_load16(i64 %167) #9
  unreachable

174:                                              ; preds = %163
  %wide.load98 = load <2 x double>, ptr %166, align 8, !tbaa !13
  %175 = fadd <2 x double> %164, %wide.load98
  %176 = fmul <2 x double> %175, <double 2.000000e-01, double 2.000000e-01>
  %177 = getelementptr inbounds double, ptr %call14, i64 %119
  %178 = ptrtoint ptr %177 to i64
  %179 = lshr i64 %178, 3
  %180 = add i64 %179, 2147450880
  %181 = inttoptr i64 %180 to ptr
  %182 = load i16, ptr %181, align 1
  %183 = icmp ne i16 %182, 0
  br i1 %183, label %184, label %185

184:                                              ; preds = %174
  call void @__asan_report_store16(i64 %178) #9
  unreachable

185:                                              ; preds = %174
  store <2 x double> %176, ptr %177, align 8, !tbaa !13
  %index.next99 = add nuw i64 %index94, 2
  %186 = icmp eq i64 %index.next99, %n.vec90
  br i1 %186, label %middle.block85, label %vector.body93, !llvm.loop !21

middle.block85:                                   ; preds = %185
  br i1 %cmp.n92, label %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i, label %for.body9.us.us.us.i.preheader

for.body9.us.us.us.i.preheader:                   ; preds = %vector.scevcheck, %for.cond5.preheader.us.us.us.i, %middle.block85
  %indvars.iv.i64.ph = phi i64 [ 1, %vector.scevcheck ], [ 1, %for.cond5.preheader.us.us.us.i ], [ %ind.end, %middle.block85 ]
  br label %for.body9.us.us.us.i

for.body9.us.us.us.i:                             ; preds = %for.body9.us.us.us.i.preheader, %243
  %indvars.iv.i64 = phi i64 [ %indvars.iv.next.i65, %243 ], [ %indvars.iv.i64.ph, %for.body9.us.us.us.i.preheader ]
  %187 = add nuw nsw i64 %indvars.iv.i64, %110
  %arrayidx.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %187
  %188 = ptrtoint ptr %arrayidx.us.us.us.i to i64
  %189 = lshr i64 %188, 3
  %190 = add i64 %189, 2147450880
  %191 = inttoptr i64 %190 to ptr
  %192 = load i8, ptr %191, align 1
  %193 = icmp ne i8 %192, 0
  br i1 %193, label %194, label %195

194:                                              ; preds = %for.body9.us.us.us.i
  call void @__asan_report_load8(i64 %188) #9
  unreachable

195:                                              ; preds = %for.body9.us.us.us.i
  %196 = load double, ptr %arrayidx.us.us.us.i, align 8, !tbaa !13
  %add12.us.us.us.i = add i64 %sub11.us.us.us.i, %indvars.iv.i64
  %sext.i = shl i64 %add12.us.us.us.i, 32
  %idxprom13.us.us.us.i = ashr exact i64 %sext.i, 32
  %arrayidx14.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %idxprom13.us.us.us.i
  %197 = ptrtoint ptr %arrayidx14.us.us.us.i to i64
  %198 = lshr i64 %197, 3
  %199 = add i64 %198, 2147450880
  %200 = inttoptr i64 %199 to ptr
  %201 = load i8, ptr %200, align 1
  %202 = icmp ne i8 %201, 0
  br i1 %202, label %203, label %204

203:                                              ; preds = %195
  call void @__asan_report_load8(i64 %197) #9
  unreachable

204:                                              ; preds = %195
  %205 = load double, ptr %arrayidx14.us.us.us.i, align 8, !tbaa !13
  %add15.us.us.us.i = fadd double %196, %205
  %indvars.iv.next.i65 = add nuw nsw i64 %indvars.iv.i64, 1
  %206 = add nuw nsw i64 %indvars.iv.next.i65, %110
  %arrayidx20.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %206
  %207 = ptrtoint ptr %arrayidx20.us.us.us.i to i64
  %208 = lshr i64 %207, 3
  %209 = add i64 %208, 2147450880
  %210 = inttoptr i64 %209 to ptr
  %211 = load i8, ptr %210, align 1
  %212 = icmp ne i8 %211, 0
  br i1 %212, label %213, label %214

213:                                              ; preds = %204
  call void @__asan_report_load8(i64 %207) #9
  unreachable

214:                                              ; preds = %204
  %215 = load double, ptr %arrayidx20.us.us.us.i, align 8, !tbaa !13
  %add21.us.us.us.i = fadd double %add15.us.us.us.i, %215
  %216 = add nuw nsw i64 %indvars.iv.i64, %111
  %arrayidx26.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %216
  %217 = ptrtoint ptr %arrayidx26.us.us.us.i to i64
  %218 = lshr i64 %217, 3
  %219 = add i64 %218, 2147450880
  %220 = inttoptr i64 %219 to ptr
  %221 = load i8, ptr %220, align 1
  %222 = icmp ne i8 %221, 0
  br i1 %222, label %223, label %224

223:                                              ; preds = %214
  call void @__asan_report_load8(i64 %217) #9
  unreachable

224:                                              ; preds = %214
  %225 = load double, ptr %arrayidx26.us.us.us.i, align 8, !tbaa !13
  %add27.us.us.us.i = fadd double %add21.us.us.us.i, %225
  %226 = add nuw nsw i64 %indvars.iv.i64, %113
  %arrayidx32.us.us.us.i = getelementptr inbounds double, ptr %call9, i64 %226
  %227 = ptrtoint ptr %arrayidx32.us.us.us.i to i64
  %228 = lshr i64 %227, 3
  %229 = add i64 %228, 2147450880
  %230 = inttoptr i64 %229 to ptr
  %231 = load i8, ptr %230, align 1
  %232 = icmp ne i8 %231, 0
  br i1 %232, label %233, label %234

233:                                              ; preds = %224
  call void @__asan_report_load8(i64 %227) #9
  unreachable

234:                                              ; preds = %224
  %235 = load double, ptr %arrayidx32.us.us.us.i, align 8, !tbaa !13
  %add33.us.us.us.i = fadd double %add27.us.us.us.i, %235
  %mul34.us.us.us.i = fmul double %add33.us.us.us.i, 2.000000e-01
  %arrayidx38.us.us.us.i = getelementptr inbounds double, ptr %call14, i64 %187
  %236 = ptrtoint ptr %arrayidx38.us.us.us.i to i64
  %237 = lshr i64 %236, 3
  %238 = add i64 %237, 2147450880
  %239 = inttoptr i64 %238 to ptr
  %240 = load i8, ptr %239, align 1
  %241 = icmp ne i8 %240, 0
  br i1 %241, label %242, label %243

242:                                              ; preds = %234
  call void @__asan_report_store8(i64 %236) #9
  unreachable

243:                                              ; preds = %234
  store double %mul34.us.us.us.i, ptr %arrayidx38.us.us.us.i, align 8, !tbaa !13
  %exitcond.not.i66 = icmp eq i64 %indvars.iv.next.i65, %wide.trip.count153.i
  br i1 %exitcond.not.i66, label %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i, label %for.body9.us.us.us.i, !llvm.loop !22

for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i: ; preds = %243, %middle.block85
  %exitcond154.not.i = icmp eq i64 %indvars.iv.next147.i, %wide.trip.count153.i
  %indvar.next84 = add i32 %indvar83, 1
  br i1 %exitcond154.not.i, label %for.cond49.preheader.us.us.us.i.preheader, label %for.cond5.preheader.us.us.us.i, !llvm.loop !23

for.cond49.preheader.us.us.us.i.preheader:        ; preds = %for.cond5.for.cond.cleanup8_crit_edge.us.us.us.i
  br i1 %109, label %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i.unr-lcssa, label %for.cond49.preheader.us.us.us.i

for.cond49.preheader.us.us.us.i:                  ; preds = %for.cond49.preheader.us.us.us.i.preheader, %for.cond49.preheader.us.us.us.i
  %indvar = phi i64 [ %indvar.next.1, %for.cond49.preheader.us.us.us.i ], [ 0, %for.cond49.preheader.us.us.us.i.preheader ]
  %niter = phi i64 [ %niter.next.1, %for.cond49.preheader.us.us.us.i ], [ 0, %for.cond49.preheader.us.us.us.i.preheader ]
  %244 = mul i64 %101, %indvar
  %245 = add i64 %102, %244
  %scevgep = getelementptr i8, ptr %call9, i64 %245
  %scevgep75 = getelementptr i8, ptr %call14, i64 %245
  %246 = call ptr @__asan_memcpy(ptr %scevgep, ptr %scevgep75, i64 %104)
  %indvar.next = or i64 %indvar, 1
  %247 = mul i64 %101, %indvar.next
  %248 = add i64 %102, %247
  %scevgep.1 = getelementptr i8, ptr %call9, i64 %248
  %scevgep75.1 = getelementptr i8, ptr %call14, i64 %248
  %249 = call ptr @__asan_memcpy(ptr %scevgep.1, ptr %scevgep75.1, i64 %104)
  %indvar.next.1 = add nuw i64 %indvar, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i.unr-lcssa, label %for.cond49.preheader.us.us.us.i, !llvm.loop !24

for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i.unr-lcssa: ; preds = %for.cond49.preheader.us.us.us.i, %for.cond49.preheader.us.us.us.i.preheader
  %indvar.unr = phi i64 [ 0, %for.cond49.preheader.us.us.us.i.preheader ], [ %indvar.next.1, %for.cond49.preheader.us.us.us.i ]
  br i1 %lcmp.mod.not, label %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i, label %for.cond49.preheader.us.us.us.i.epil

for.cond49.preheader.us.us.us.i.epil:             ; preds = %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i.unr-lcssa
  %250 = mul i64 %101, %indvar.unr
  %251 = add i64 %102, %250
  %scevgep.epil = getelementptr i8, ptr %call9, i64 %251
  %scevgep75.epil = getelementptr i8, ptr %call14, i64 %251
  %252 = call ptr @__asan_memcpy(ptr %scevgep.epil, ptr %scevgep75.epil, i64 %104)
  br label %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i

for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i: ; preds = %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i.unr-lcssa, %for.cond49.preheader.us.us.us.i.epil
  %inc69.us.us.i = add nuw nsw i32 %t.0118.us.us.i, 1
  %exitcond168.not.i = icmp eq i32 %inc69.us.us.i, %conv.i60
  br i1 %exitcond168.not.i, label %kernel_jacobi_2d_imper.exit, label %for.cond1.preheader.us.us.i, !llvm.loop !25

kernel_jacobi_2d_imper.exit:                      ; preds = %for.cond43.for.cond.cleanup46_crit_edge.split.us.us.us.i, %init_array.exit
  %253 = and i64 %call.i, 4294967295
  %cmp19 = icmp eq i64 %253, 1
  br i1 %cmp19, label %if.then21, label %if.else

kernel_jacobi_2d_imper.exit.thread:               ; preds = %if.end18
  %254 = and i64 %call.i, 4294967295
  %cmp1979 = icmp eq i64 %254, 1
  br i1 %cmp1979, label %print_array.exit, label %if.end29

if.then21:                                        ; preds = %kernel_jacobi_2d_imper.exit
  br i1 %cmp38.i, label %for.cond1.preheader.us.preheader.i, label %print_array.exit

for.cond1.preheader.us.preheader.i:               ; preds = %if.then21
  %255 = and i64 %call.i61, 4294967295
  br label %for.cond1.preheader.us.i67

for.cond1.preheader.us.i67:                       ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i73, %for.cond1.preheader.us.preheader.i
  %indvars.iv29.i = phi i64 [ 0, %for.cond1.preheader.us.preheader.i ], [ %indvars.iv.next30.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i73 ]
  %256 = mul nuw nsw i64 %indvars.iv29.i, %255
  br label %for.body4.us.i68

for.body4.us.i68:                                 ; preds = %for.inc.us.i, %for.cond1.preheader.us.i67
  %indvars.iv.i69 = phi i64 [ 0, %for.cond1.preheader.us.i67 ], [ %indvars.iv.next.i71, %for.inc.us.i ]
  %257 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %258 = icmp ne i8 %257, 0
  br i1 %258, label %259, label %260

259:                                              ; preds = %for.body4.us.i68
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

260:                                              ; preds = %for.body4.us.i68
  %261 = load ptr, ptr @stderr, align 8, !tbaa !9
  %262 = add nuw nsw i64 %indvars.iv.i69, %256
  %arrayidx.us.i70 = getelementptr inbounds double, ptr %call9, i64 %262
  %263 = ptrtoint ptr %arrayidx.us.i70 to i64
  %264 = lshr i64 %263, 3
  %265 = add i64 %264, 2147450880
  %266 = inttoptr i64 %265 to ptr
  %267 = load i8, ptr %266, align 1
  %268 = icmp ne i8 %267, 0
  br i1 %268, label %269, label %270

269:                                              ; preds = %260
  call void @__asan_report_load8(i64 %263) #9
  unreachable

270:                                              ; preds = %260
  %271 = load double, ptr %arrayidx.us.i70, align 8, !tbaa !13
  %call.us.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %261, ptr noundef nonnull @.str.3, double noundef %271) #10
  %272 = trunc i64 %262 to i32
  %rem.us.i = srem i32 %272, 20
  %cmp7.us.i = icmp eq i32 %rem.us.i, 0
  br i1 %cmp7.us.i, label %if.then.us.i, label %for.inc.us.i

if.then.us.i:                                     ; preds = %270
  %273 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %274 = icmp ne i8 %273, 0
  br i1 %274, label %275, label %276

275:                                              ; preds = %if.then.us.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

276:                                              ; preds = %if.then.us.i
  %277 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc22.us.i = tail call i32 @fputc(i32 10, ptr %277)
  br label %for.inc.us.i

for.inc.us.i:                                     ; preds = %276, %270
  %indvars.iv.next.i71 = add nuw nsw i64 %indvars.iv.i69, 1
  %exitcond.not.i72 = icmp eq i64 %indvars.iv.next.i71, %255
  br i1 %exitcond.not.i72, label %for.cond1.for.cond.cleanup3_crit_edge.us.i73, label %for.body4.us.i68, !llvm.loop !26

for.cond1.for.cond.cleanup3_crit_edge.us.i73:     ; preds = %for.inc.us.i
  %indvars.iv.next30.i = add nuw nsw i64 %indvars.iv29.i, 1
  %exitcond34.not.i = icmp eq i64 %indvars.iv.next30.i, %255
  br i1 %exitcond34.not.i, label %print_array.exit, label %for.cond1.preheader.us.i67, !llvm.loop !27

print_array.exit:                                 ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i73, %kernel_jacobi_2d_imper.exit.thread, %if.then21
  %278 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %279 = icmp ne i8 %278, 0
  br i1 %279, label %280, label %281

280:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

281:                                              ; preds = %print_array.exit
  %282 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc.i = tail call i32 @fputc(i32 10, ptr %282)
  br label %if.end29

if.else:                                          ; preds = %kernel_jacobi_2d_imper.exit
  %cmp22 = icmp sgt i32 %conv.i62, 1
  br i1 %cmp22, label %if.then24, label %if.end29

if.then24:                                        ; preds = %if.else
  %div57 = lshr i32 %conv.i62, 1
  %283 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %284 = icmp ne i8 %283, 0
  br i1 %284, label %285, label %286

285:                                              ; preds = %if.then24
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

286:                                              ; preds = %if.then24
  %287 = load ptr, ptr @stderr, align 8, !tbaa !9
  %div5758 = add nuw i32 %conv.i62, 1
  %add = mul i32 %div57, %div5758
  %idxprom = sext i32 %add to i64
  %arrayidx26 = getelementptr inbounds double, ptr %call9, i64 %idxprom
  %288 = ptrtoint ptr %arrayidx26 to i64
  %289 = lshr i64 %288, 3
  %290 = add i64 %289, 2147450880
  %291 = inttoptr i64 %290 to ptr
  %292 = load i8, ptr %291, align 1
  %293 = icmp ne i8 %292, 0
  br i1 %293, label %294, label %295

294:                                              ; preds = %286
  call void @__asan_report_load8(i64 %288) #9
  unreachable

295:                                              ; preds = %286
  %296 = load double, ptr %arrayidx26, align 8, !tbaa !13
  %call27 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %287, ptr noundef nonnull @.str.2, double noundef %296) #10
  br label %if.end29

if.end29:                                         ; preds = %kernel_jacobi_2d_imper.exit.thread, %if.else, %295, %281
  tail call void @free(ptr noundef nonnull %call9) #11
  tail call void @free(ptr noundef %call14) #11
  br label %return

return:                                           ; preds = %44, %if.end29, %12
  %retval.1 = phi i32 [ 1, %12 ], [ 0, %if.end29 ], [ 1, %44 ]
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

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fmuladd.v2f64(<2 x double>, <2 x double>, <2 x double>) #7

declare void @__asan_report_load8(i64)

declare void @__asan_report_load16(i64)

declare void @__asan_report_store8(i64)

declare void @__asan_report_store16(i64)

declare ptr @__asan_memcpy(ptr, ptr, i64)

declare void @__asan_register_elf_globals(i64, i64, i64)

declare void @__asan_unregister_elf_globals(i64, i64, i64)

declare void @__asan_init()

; Function Attrs: nounwind uwtable
define internal void @asan.module_ctor() #8 comdat {
  call void @__asan_init()
  call void @__asan_version_mismatch_check_v8()
  call void @__asan_register_elf_globals(i64 ptrtoint (ptr @___asan_globals_registered to i64), i64 ptrtoint (ptr @__start_asan_globals to i64), i64 ptrtoint (ptr @__stop_asan_globals to i64))
  ret void
}

declare void @__asan_version_mismatch_check_v8()

; Function Attrs: nounwind uwtable
define internal void @asan.module_dtor() #8 comdat {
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
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind uwtable }
attributes #9 = { nomerge }
attributes #10 = { cold }
attributes #11 = { nounwind }
attributes #12 = { nounwind allocsize(0) }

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
!22 = distinct !{!22, !16, !17}
!23 = distinct !{!23, !16}
!24 = distinct !{!24, !16}
!25 = distinct !{!25, !16}
!26 = distinct !{!26, !16}
!27 = distinct !{!27, !16}
