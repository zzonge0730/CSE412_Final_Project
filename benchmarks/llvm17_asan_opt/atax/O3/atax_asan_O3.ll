; ModuleID = '/workspace/examples/atax.c'
source_filename = "/workspace/examples/atax.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

$asan.module_ctor = comdat any

$asan.module_dtor = comdat any

$.str.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.1.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.2.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.3.21576b91ab9b15712202e1b4a494877f = comdat any

@stderr = external local_unnamed_addr global ptr, align 8
@.str = internal constant { [27 x i8], [37 x i8] } { [27 x i8] c"Usage: %s dump_code nx ny\0A\00", [37 x i8] zeroinitializer }, comdat($.str.21576b91ab9b15712202e1b4a494877f), align 32
@.str.1 = internal constant { [19 x i8], [45 x i8] } { [19 x i8] c"Allocation failed\0A\00", [45 x i8] zeroinitializer }, comdat($.str.1.21576b91ab9b15712202e1b4a494877f), align 32
@.str.2 = internal constant { [11 x i8], [21 x i8] } { [11 x i8] c"Check: %f\0A\00", [21 x i8] zeroinitializer }, comdat($.str.2.21576b91ab9b15712202e1b4a494877f), align 32
@.str.3 = internal constant { [8 x i8], [24 x i8] } { [8 x i8] c"%0.6lf \00", [24 x i8] zeroinitializer }, comdat($.str.3.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [27 x i8] c"/workspace/examples/atax.c\00", align 1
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
  %conv.i = trunc i64 %call.i to i32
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
  %call.i75 = tail call i64 @strtol(ptr nocapture noundef nonnull %31, ptr noundef null, i32 noundef 10) #11
  %conv.i76 = trunc i64 %call.i75 to i32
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
  %call.i77 = tail call i64 @strtol(ptr nocapture noundef nonnull %40, ptr noundef null, i32 noundef 10) #11
  %sext = shl i64 %call.i75, 32
  %mul = ashr exact i64 %sext, 29
  %sext94 = shl i64 %call.i77, 32
  %conv7 = ashr exact i64 %sext94, 32
  %mul8 = mul i64 %conv7, %mul
  %call9 = tail call noalias ptr @malloc(i64 noundef %mul8) #12
  %mul11 = ashr exact i64 %sext94, 29
  %call12 = tail call noalias ptr @malloc(i64 noundef %mul11) #12
  %call15 = tail call noalias ptr @malloc(i64 noundef %mul11) #12
  %tobool.not = icmp eq ptr %call9, null
  %tobool19.not = icmp eq ptr %call12, null
  %or.cond = or i1 %tobool.not, %tobool19.not
  %tobool21.not = icmp eq ptr %call15, null
  %or.cond73 = or i1 %or.cond, %tobool21.not
  br i1 %or.cond73, label %if.then24, label %if.end26

if.then24:                                        ; preds = %39
  %41 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %42 = icmp ne i8 %41, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %if.then24
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

44:                                               ; preds = %if.then24
  %45 = load ptr, ptr @stderr, align 8, !tbaa !9
  %46 = tail call i64 @fwrite(ptr nonnull @.str.1, i64 18, i64 1, ptr %45) #10
  tail call void @free(ptr noundef %call9) #11
  tail call void @free(ptr noundef %call12) #11
  tail call void @free(ptr noundef %call15) #11
  br label %return

if.end26:                                         ; preds = %39
  %conv.i78 = trunc i64 %call.i77 to i32
  %cmp38.i = icmp sgt i32 %conv.i78, 0
  br i1 %cmp38.i, label %for.body.preheader.i, label %kernel_atax.exit.thread95

for.body.preheader.i:                             ; preds = %if.end26
  %wide.trip.count.i = and i64 %call.i77, 4294967295
  %min.iters.check = icmp ult i64 %wide.trip.count.i, 4
  br i1 %min.iters.check, label %for.body.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %for.body.preheader.i
  %n.mod.vf = and i64 %call.i77, 3
  %n.vec = sub nsw i64 %wide.trip.count.i, %n.mod.vf
  br label %vector.body

vector.body:                                      ; preds = %68, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %68 ]
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next, %68 ]
  %step.add = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %47 = sitofp <2 x i32> %vec.ind to <2 x double>
  %48 = sitofp <2 x i32> %step.add to <2 x double>
  %49 = fmul <2 x double> %47, <double 0x400921FB54442D18, double 0x400921FB54442D18>
  %50 = fmul <2 x double> %48, <double 0x400921FB54442D18, double 0x400921FB54442D18>
  %51 = getelementptr inbounds double, ptr %call12, i64 %index
  %52 = ptrtoint ptr %51 to i64
  %53 = lshr i64 %52, 3
  %54 = add i64 %53, 2147450880
  %55 = inttoptr i64 %54 to ptr
  %56 = load i16, ptr %55, align 1
  %57 = icmp ne i16 %56, 0
  br i1 %57, label %58, label %59

58:                                               ; preds = %vector.body
  call void @__asan_report_store16(i64 %52) #9
  unreachable

59:                                               ; preds = %vector.body
  store <2 x double> %49, ptr %51, align 8, !tbaa !13
  %60 = getelementptr inbounds double, ptr %51, i64 2
  %61 = ptrtoint ptr %60 to i64
  %62 = lshr i64 %61, 3
  %63 = add i64 %62, 2147450880
  %64 = inttoptr i64 %63 to ptr
  %65 = load i16, ptr %64, align 1
  %66 = icmp ne i16 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %59
  call void @__asan_report_store16(i64 %61) #9
  unreachable

68:                                               ; preds = %59
  store <2 x double> %50, ptr %60, align 8, !tbaa !13
  %index.next = add nuw i64 %index, 4
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 4, i32 4>
  %69 = icmp eq i64 %index.next, %n.vec
  br i1 %69, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %68
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br i1 %cmp.n, label %for.cond2.preheader.i, label %for.body.i.preheader

for.body.i.preheader:                             ; preds = %for.body.preheader.i, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %for.body.preheader.i ], [ %n.vec, %middle.block ]
  br label %for.body.i

for.cond2.preheader.i:                            ; preds = %108, %middle.block
  %cmp342.i = icmp sgt i32 %conv.i76, 0
  br i1 %cmp342.i, label %for.cond7.preheader.us.preheader.i, label %for.cond2.preheader.i80.thread

for.cond2.preheader.i80.thread:                   ; preds = %for.cond2.preheader.i
  %70 = shl nuw nsw i64 %wide.trip.count.i, 3
  %71 = call ptr @__asan_memset(ptr %call15, i32 0, i64 %70)
  br label %kernel_atax.exit.thread

for.cond7.preheader.us.preheader.i:               ; preds = %for.cond2.preheader.i
  %conv15.i = sitofp i32 %conv.i76 to double
  %wide.trip.count56.i = and i64 %call.i75, 4294967295
  %min.iters.check100 = icmp ult i64 %wide.trip.count.i, 2
  %n.mod.vf102 = and i64 %call.i77, 1
  %n.vec103 = sub nsw i64 %wide.trip.count.i, %n.mod.vf102
  %broadcast.splatinsert111 = insertelement <2 x double> poison, double %conv15.i, i64 0
  %broadcast.splat112 = shufflevector <2 x double> %broadcast.splatinsert111, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n105 = icmp eq i64 %n.mod.vf102, 0
  br label %for.cond7.preheader.us.i

for.cond7.preheader.us.i:                         ; preds = %for.cond7.for.cond.cleanup10_crit_edge.us.i, %for.cond7.preheader.us.preheader.i
  %indvars.iv52.i = phi i64 [ 0, %for.cond7.preheader.us.preheader.i ], [ %indvars.iv.next53.i, %for.cond7.for.cond.cleanup10_crit_edge.us.i ]
  %72 = trunc i64 %indvars.iv52.i to i32
  %conv12.us.i = sitofp i32 %72 to double
  %73 = mul nuw nsw i64 %indvars.iv52.i, %wide.trip.count.i
  br i1 %min.iters.check100, label %for.body11.us.i.preheader, label %vector.ph101

vector.ph101:                                     ; preds = %for.cond7.preheader.us.i
  %broadcast.splatinsert = insertelement <2 x double> poison, double %conv12.us.i, i64 0
  %broadcast.splat = shufflevector <2 x double> %broadcast.splatinsert, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body106

vector.body106:                                   ; preds = %88, %vector.ph101
  %index107 = phi i64 [ 0, %vector.ph101 ], [ %index.next113, %88 ]
  %vec.ind108 = phi <2 x i64> [ <i64 0, i64 1>, %vector.ph101 ], [ %vec.ind.next110, %88 ]
  %74 = trunc <2 x i64> %vec.ind108 to <2 x i32>
  %75 = add <2 x i32> %74, <i32 1, i32 1>
  %76 = sitofp <2 x i32> %75 to <2 x double>
  %77 = fmul <2 x double> %broadcast.splat, %76
  %78 = fdiv <2 x double> %77, %broadcast.splat112
  %79 = add nuw nsw i64 %index107, %73
  %80 = getelementptr inbounds double, ptr %call9, i64 %79
  %81 = ptrtoint ptr %80 to i64
  %82 = lshr i64 %81, 3
  %83 = add i64 %82, 2147450880
  %84 = inttoptr i64 %83 to ptr
  %85 = load i16, ptr %84, align 1
  %86 = icmp ne i16 %85, 0
  br i1 %86, label %87, label %88

87:                                               ; preds = %vector.body106
  call void @__asan_report_store16(i64 %81) #9
  unreachable

88:                                               ; preds = %vector.body106
  store <2 x double> %78, ptr %80, align 8, !tbaa !13
  %index.next113 = add nuw i64 %index107, 2
  %vec.ind.next110 = add <2 x i64> %vec.ind108, <i64 2, i64 2>
  %89 = icmp eq i64 %index.next113, %n.vec103
  br i1 %89, label %middle.block98, label %vector.body106, !llvm.loop !19

middle.block98:                                   ; preds = %88
  br i1 %cmp.n105, label %for.cond7.for.cond.cleanup10_crit_edge.us.i, label %for.body11.us.i.preheader

for.body11.us.i.preheader:                        ; preds = %for.cond7.preheader.us.i, %middle.block98
  %indvars.iv46.i.ph = phi i64 [ 0, %for.cond7.preheader.us.i ], [ %n.vec103, %middle.block98 ]
  br label %for.body11.us.i

for.body11.us.i:                                  ; preds = %for.body11.us.i.preheader, %99
  %indvars.iv46.i = phi i64 [ %indvars.iv.next47.i, %99 ], [ %indvars.iv46.i.ph, %for.body11.us.i.preheader ]
  %indvars.iv.next47.i = add nuw nsw i64 %indvars.iv46.i, 1
  %90 = trunc i64 %indvars.iv.next47.i to i32
  %conv13.us.i = sitofp i32 %90 to double
  %mul14.us.i = fmul double %conv12.us.i, %conv13.us.i
  %div.us.i = fdiv double %mul14.us.i, %conv15.i
  %91 = add nuw nsw i64 %indvars.iv46.i, %73
  %arrayidx19.us.i = getelementptr inbounds double, ptr %call9, i64 %91
  %92 = ptrtoint ptr %arrayidx19.us.i to i64
  %93 = lshr i64 %92, 3
  %94 = add i64 %93, 2147450880
  %95 = inttoptr i64 %94 to ptr
  %96 = load i8, ptr %95, align 1
  %97 = icmp ne i8 %96, 0
  br i1 %97, label %98, label %99

98:                                               ; preds = %for.body11.us.i
  call void @__asan_report_store8(i64 %92) #9
  unreachable

99:                                               ; preds = %for.body11.us.i
  store double %div.us.i, ptr %arrayidx19.us.i, align 8, !tbaa !13
  %exitcond51.not.i = icmp eq i64 %indvars.iv.next47.i, %wide.trip.count.i
  br i1 %exitcond51.not.i, label %for.cond7.for.cond.cleanup10_crit_edge.us.i, label %for.body11.us.i, !llvm.loop !20

for.cond7.for.cond.cleanup10_crit_edge.us.i:      ; preds = %99, %middle.block98
  %indvars.iv.next53.i = add nuw nsw i64 %indvars.iv52.i, 1
  %exitcond57.not.i = icmp eq i64 %indvars.iv.next53.i, %wide.trip.count56.i
  br i1 %exitcond57.not.i, label %for.cond2.preheader.i80, label %for.cond7.preheader.us.i, !llvm.loop !21

for.body.i:                                       ; preds = %for.body.i.preheader, %108
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %108 ], [ %indvars.iv.i.ph, %for.body.i.preheader ]
  %100 = trunc i64 %indvars.iv.i to i32
  %conv.i79 = sitofp i32 %100 to double
  %mul.i = fmul double %conv.i79, 0x400921FB54442D18
  %arrayidx.i = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.i
  %101 = ptrtoint ptr %arrayidx.i to i64
  %102 = lshr i64 %101, 3
  %103 = add i64 %102, 2147450880
  %104 = inttoptr i64 %103 to ptr
  %105 = load i8, ptr %104, align 1
  %106 = icmp ne i8 %105, 0
  br i1 %106, label %107, label %108

107:                                              ; preds = %for.body.i
  call void @__asan_report_store8(i64 %101) #9
  unreachable

108:                                              ; preds = %for.body.i
  store double %mul.i, ptr %arrayidx.i, align 8, !tbaa !13
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %wide.trip.count.i
  br i1 %exitcond.not.i, label %for.cond2.preheader.i, label %for.body.i, !llvm.loop !22

for.cond2.preheader.i80:                          ; preds = %for.cond7.for.cond.cleanup10_crit_edge.us.i
  %109 = shl nuw nsw i64 %wide.trip.count.i, 3
  %110 = call ptr @__asan_memset(ptr %call15, i32 0, i64 %109)
  br i1 %cmp342.i, label %for.body5.us.us.preheader.i, label %kernel_atax.exit.thread

for.body5.us.us.preheader.i:                      ; preds = %for.cond2.preheader.i80
  %wide.trip.count107.i = and i64 %call.i75, 4294967295
  %111 = add nsw i64 %wide.trip.count.i, -1
  %xtraiter = and i64 %call.i77, 3
  %112 = icmp ult i64 %111, 3
  %unroll_iter = sub nsw i64 %wide.trip.count.i, %xtraiter
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  %min.iters.check116 = icmp ult i64 %wide.trip.count.i, 4
  %n.mod.vf118 = and i64 %call.i77, 3
  %n.vec119 = sub nsw i64 %wide.trip.count.i, %n.mod.vf118
  %cmp.n121 = icmp eq i64 %n.mod.vf118, 0
  br label %for.body5.us.us.i

for.body5.us.us.i:                                ; preds = %for.cond23.for.cond.cleanup25_crit_edge.us.us.i, %for.body5.us.us.preheader.i
  %indvars.iv102.i = phi i64 [ 0, %for.body5.us.us.preheader.i ], [ %indvars.iv.next103.i, %for.cond23.for.cond.cleanup25_crit_edge.us.us.i ]
  %113 = mul nsw i64 %indvars.iv102.i, %conv7
  br i1 %112, label %for.body26.us.us.i.preheader.unr-lcssa, label %for.body11.us.us.i

for.body26.us.us.i:                               ; preds = %for.body26.us.us.i.preheader132, %141
  %indvars.iv96.i = phi i64 [ %indvars.iv.next97.i, %141 ], [ %indvars.iv96.i.ph, %for.body26.us.us.i.preheader132 ]
  %114 = add nsw i64 %indvars.iv96.i, %113
  %arrayidx30.us.us.i = getelementptr inbounds double, ptr %call9, i64 %114
  %115 = ptrtoint ptr %arrayidx30.us.us.i to i64
  %116 = lshr i64 %115, 3
  %117 = add i64 %116, 2147450880
  %118 = inttoptr i64 %117 to ptr
  %119 = load i8, ptr %118, align 1
  %120 = icmp ne i8 %119, 0
  br i1 %120, label %121, label %122

121:                                              ; preds = %for.body26.us.us.i
  call void @__asan_report_load8(i64 %115) #9
  unreachable

122:                                              ; preds = %for.body26.us.us.i
  %123 = load double, ptr %arrayidx30.us.us.i, align 8, !tbaa !13
  %arrayidx35.us.us.i = getelementptr inbounds double, ptr %call15, i64 %indvars.iv96.i
  %124 = ptrtoint ptr %arrayidx35.us.us.i to i64
  %125 = lshr i64 %124, 3
  %126 = add i64 %125, 2147450880
  %127 = inttoptr i64 %126 to ptr
  %128 = load i8, ptr %127, align 1
  %129 = icmp ne i8 %128, 0
  br i1 %129, label %130, label %131

130:                                              ; preds = %122
  call void @__asan_report_load8(i64 %124) #9
  unreachable

131:                                              ; preds = %122
  %132 = load double, ptr %arrayidx35.us.us.i, align 8, !tbaa !13
  %133 = tail call double @llvm.fmuladd.f64(double %123, double %.lcssa, double %132)
  %134 = ptrtoint ptr %arrayidx35.us.us.i to i64
  %135 = lshr i64 %134, 3
  %136 = add i64 %135, 2147450880
  %137 = inttoptr i64 %136 to ptr
  %138 = load i8, ptr %137, align 1
  %139 = icmp ne i8 %138, 0
  br i1 %139, label %140, label %141

140:                                              ; preds = %131
  call void @__asan_report_store8(i64 %134) #9
  unreachable

141:                                              ; preds = %131
  store double %133, ptr %arrayidx35.us.us.i, align 8, !tbaa !13
  %indvars.iv.next97.i = add nuw nsw i64 %indvars.iv96.i, 1
  %exitcond101.not.i = icmp eq i64 %indvars.iv.next97.i, %wide.trip.count.i
  br i1 %exitcond101.not.i, label %for.cond23.for.cond.cleanup25_crit_edge.us.us.i, label %for.body26.us.us.i, !llvm.loop !23

for.body11.us.us.i:                               ; preds = %for.body5.us.us.i, %220
  %indvars.iv.i82 = phi i64 [ %indvars.iv.next.i83.3, %220 ], [ 0, %for.body5.us.us.i ]
  %142 = phi double [ %222, %220 ], [ 0.000000e+00, %for.body5.us.us.i ]
  %niter = phi i64 [ %niter.next.3, %220 ], [ 0, %for.body5.us.us.i ]
  %143 = add nsw i64 %indvars.iv.i82, %113
  %arrayidx13.us.us.i = getelementptr inbounds double, ptr %call9, i64 %143
  %144 = ptrtoint ptr %arrayidx13.us.us.i to i64
  %145 = lshr i64 %144, 3
  %146 = add i64 %145, 2147450880
  %147 = inttoptr i64 %146 to ptr
  %148 = load i8, ptr %147, align 1
  %149 = icmp ne i8 %148, 0
  br i1 %149, label %150, label %151

150:                                              ; preds = %for.body11.us.us.i
  call void @__asan_report_load8(i64 %144) #9
  unreachable

151:                                              ; preds = %for.body11.us.us.i
  %152 = load double, ptr %arrayidx13.us.us.i, align 8, !tbaa !13
  %arrayidx15.us.us.i = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.i82
  %153 = ptrtoint ptr %arrayidx15.us.us.i to i64
  %154 = lshr i64 %153, 3
  %155 = add i64 %154, 2147450880
  %156 = inttoptr i64 %155 to ptr
  %157 = load i8, ptr %156, align 1
  %158 = icmp ne i8 %157, 0
  br i1 %158, label %159, label %160

159:                                              ; preds = %151
  call void @__asan_report_load8(i64 %153) #9
  unreachable

160:                                              ; preds = %151
  %161 = load double, ptr %arrayidx15.us.us.i, align 8, !tbaa !13
  %162 = tail call double @llvm.fmuladd.f64(double %152, double %161, double %142)
  %indvars.iv.next.i83 = or i64 %indvars.iv.i82, 1
  %163 = add nsw i64 %indvars.iv.next.i83, %113
  %arrayidx13.us.us.i.1 = getelementptr inbounds double, ptr %call9, i64 %163
  %164 = ptrtoint ptr %arrayidx13.us.us.i.1 to i64
  %165 = lshr i64 %164, 3
  %166 = add i64 %165, 2147450880
  %167 = inttoptr i64 %166 to ptr
  %168 = load i8, ptr %167, align 1
  %169 = icmp ne i8 %168, 0
  br i1 %169, label %170, label %171

170:                                              ; preds = %160
  call void @__asan_report_load8(i64 %164) #9
  unreachable

171:                                              ; preds = %160
  %172 = load double, ptr %arrayidx13.us.us.i.1, align 8, !tbaa !13
  %arrayidx15.us.us.i.1 = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.next.i83
  %173 = ptrtoint ptr %arrayidx15.us.us.i.1 to i64
  %174 = lshr i64 %173, 3
  %175 = add i64 %174, 2147450880
  %176 = inttoptr i64 %175 to ptr
  %177 = load i8, ptr %176, align 1
  %178 = icmp ne i8 %177, 0
  br i1 %178, label %179, label %180

179:                                              ; preds = %171
  call void @__asan_report_load8(i64 %173) #9
  unreachable

180:                                              ; preds = %171
  %181 = load double, ptr %arrayidx15.us.us.i.1, align 8, !tbaa !13
  %182 = tail call double @llvm.fmuladd.f64(double %172, double %181, double %162)
  %indvars.iv.next.i83.1 = or i64 %indvars.iv.i82, 2
  %183 = add nsw i64 %indvars.iv.next.i83.1, %113
  %arrayidx13.us.us.i.2 = getelementptr inbounds double, ptr %call9, i64 %183
  %184 = ptrtoint ptr %arrayidx13.us.us.i.2 to i64
  %185 = lshr i64 %184, 3
  %186 = add i64 %185, 2147450880
  %187 = inttoptr i64 %186 to ptr
  %188 = load i8, ptr %187, align 1
  %189 = icmp ne i8 %188, 0
  br i1 %189, label %190, label %191

190:                                              ; preds = %180
  call void @__asan_report_load8(i64 %184) #9
  unreachable

191:                                              ; preds = %180
  %192 = load double, ptr %arrayidx13.us.us.i.2, align 8, !tbaa !13
  %arrayidx15.us.us.i.2 = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.next.i83.1
  %193 = ptrtoint ptr %arrayidx15.us.us.i.2 to i64
  %194 = lshr i64 %193, 3
  %195 = add i64 %194, 2147450880
  %196 = inttoptr i64 %195 to ptr
  %197 = load i8, ptr %196, align 1
  %198 = icmp ne i8 %197, 0
  br i1 %198, label %199, label %200

199:                                              ; preds = %191
  call void @__asan_report_load8(i64 %193) #9
  unreachable

200:                                              ; preds = %191
  %201 = load double, ptr %arrayidx15.us.us.i.2, align 8, !tbaa !13
  %202 = tail call double @llvm.fmuladd.f64(double %192, double %201, double %182)
  %indvars.iv.next.i83.2 = or i64 %indvars.iv.i82, 3
  %203 = add nsw i64 %indvars.iv.next.i83.2, %113
  %arrayidx13.us.us.i.3 = getelementptr inbounds double, ptr %call9, i64 %203
  %204 = ptrtoint ptr %arrayidx13.us.us.i.3 to i64
  %205 = lshr i64 %204, 3
  %206 = add i64 %205, 2147450880
  %207 = inttoptr i64 %206 to ptr
  %208 = load i8, ptr %207, align 1
  %209 = icmp ne i8 %208, 0
  br i1 %209, label %210, label %211

210:                                              ; preds = %200
  call void @__asan_report_load8(i64 %204) #9
  unreachable

211:                                              ; preds = %200
  %212 = load double, ptr %arrayidx13.us.us.i.3, align 8, !tbaa !13
  %arrayidx15.us.us.i.3 = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.next.i83.2
  %213 = ptrtoint ptr %arrayidx15.us.us.i.3 to i64
  %214 = lshr i64 %213, 3
  %215 = add i64 %214, 2147450880
  %216 = inttoptr i64 %215 to ptr
  %217 = load i8, ptr %216, align 1
  %218 = icmp ne i8 %217, 0
  br i1 %218, label %219, label %220

219:                                              ; preds = %211
  call void @__asan_report_load8(i64 %213) #9
  unreachable

220:                                              ; preds = %211
  %221 = load double, ptr %arrayidx15.us.us.i.3, align 8, !tbaa !13
  %222 = tail call double @llvm.fmuladd.f64(double %212, double %221, double %202)
  %indvars.iv.next.i83.3 = add nuw nsw i64 %indvars.iv.i82, 4
  %niter.next.3 = add i64 %niter, 4
  %niter.ncmp.3 = icmp eq i64 %niter.next.3, %unroll_iter
  br i1 %niter.ncmp.3, label %for.body26.us.us.i.preheader.unr-lcssa, label %for.body11.us.us.i, !llvm.loop !24

for.body26.us.us.i.preheader.unr-lcssa:           ; preds = %220, %for.body5.us.us.i
  %.lcssa.ph = phi double [ undef, %for.body5.us.us.i ], [ %222, %220 ]
  %indvars.iv.i82.unr = phi i64 [ 0, %for.body5.us.us.i ], [ %indvars.iv.next.i83.3, %220 ]
  %.unr = phi double [ 0.000000e+00, %for.body5.us.us.i ], [ %222, %220 ]
  br i1 %lcmp.mod.not, label %for.body26.us.us.i.preheader, label %for.body11.us.us.i.epil

for.body11.us.us.i.epil:                          ; preds = %for.body26.us.us.i.preheader.unr-lcssa, %241
  %indvars.iv.i82.epil = phi i64 [ %indvars.iv.next.i83.epil, %241 ], [ %indvars.iv.i82.unr, %for.body26.us.us.i.preheader.unr-lcssa ]
  %223 = phi double [ %243, %241 ], [ %.unr, %for.body26.us.us.i.preheader.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.next, %241 ], [ 0, %for.body26.us.us.i.preheader.unr-lcssa ]
  %224 = add nsw i64 %indvars.iv.i82.epil, %113
  %arrayidx13.us.us.i.epil = getelementptr inbounds double, ptr %call9, i64 %224
  %225 = ptrtoint ptr %arrayidx13.us.us.i.epil to i64
  %226 = lshr i64 %225, 3
  %227 = add i64 %226, 2147450880
  %228 = inttoptr i64 %227 to ptr
  %229 = load i8, ptr %228, align 1
  %230 = icmp ne i8 %229, 0
  br i1 %230, label %231, label %232

231:                                              ; preds = %for.body11.us.us.i.epil
  call void @__asan_report_load8(i64 %225) #9
  unreachable

232:                                              ; preds = %for.body11.us.us.i.epil
  %233 = load double, ptr %arrayidx13.us.us.i.epil, align 8, !tbaa !13
  %arrayidx15.us.us.i.epil = getelementptr inbounds double, ptr %call12, i64 %indvars.iv.i82.epil
  %234 = ptrtoint ptr %arrayidx15.us.us.i.epil to i64
  %235 = lshr i64 %234, 3
  %236 = add i64 %235, 2147450880
  %237 = inttoptr i64 %236 to ptr
  %238 = load i8, ptr %237, align 1
  %239 = icmp ne i8 %238, 0
  br i1 %239, label %240, label %241

240:                                              ; preds = %232
  call void @__asan_report_load8(i64 %234) #9
  unreachable

241:                                              ; preds = %232
  %242 = load double, ptr %arrayidx15.us.us.i.epil, align 8, !tbaa !13
  %243 = tail call double @llvm.fmuladd.f64(double %233, double %242, double %223)
  %indvars.iv.next.i83.epil = add nuw nsw i64 %indvars.iv.i82.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %for.body26.us.us.i.preheader, label %for.body11.us.us.i.epil, !llvm.loop !25

for.body26.us.us.i.preheader:                     ; preds = %241, %for.body26.us.us.i.preheader.unr-lcssa
  %.lcssa = phi double [ %.lcssa.ph, %for.body26.us.us.i.preheader.unr-lcssa ], [ %243, %241 ]
  br i1 %min.iters.check116, label %for.body26.us.us.i.preheader132, label %vector.ph117

vector.ph117:                                     ; preds = %for.body26.us.us.i.preheader
  %broadcast.splatinsert127 = insertelement <2 x double> poison, double %.lcssa, i64 0
  %broadcast.splat128 = shufflevector <2 x double> %broadcast.splatinsert127, <2 x double> poison, <2 x i32> zeroinitializer
  %broadcast.splatinsert129 = insertelement <2 x double> poison, double %.lcssa, i64 0
  %broadcast.splat130 = shufflevector <2 x double> %broadcast.splatinsert129, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body122

vector.body122:                                   ; preds = %298, %vector.ph117
  %index123 = phi i64 [ 0, %vector.ph117 ], [ %index.next131, %298 ]
  %244 = add nsw i64 %index123, %113
  %245 = getelementptr inbounds double, ptr %call9, i64 %244
  %246 = ptrtoint ptr %245 to i64
  %247 = lshr i64 %246, 3
  %248 = add i64 %247, 2147450880
  %249 = inttoptr i64 %248 to ptr
  %250 = load i16, ptr %249, align 1
  %251 = icmp ne i16 %250, 0
  br i1 %251, label %252, label %253

252:                                              ; preds = %vector.body122
  call void @__asan_report_load16(i64 %246) #9
  unreachable

253:                                              ; preds = %vector.body122
  %wide.load = load <2 x double>, ptr %245, align 8, !tbaa !13
  %254 = getelementptr inbounds double, ptr %245, i64 2
  %255 = ptrtoint ptr %254 to i64
  %256 = lshr i64 %255, 3
  %257 = add i64 %256, 2147450880
  %258 = inttoptr i64 %257 to ptr
  %259 = load i16, ptr %258, align 1
  %260 = icmp ne i16 %259, 0
  br i1 %260, label %261, label %262

261:                                              ; preds = %253
  call void @__asan_report_load16(i64 %255) #9
  unreachable

262:                                              ; preds = %253
  %wide.load124 = load <2 x double>, ptr %254, align 8, !tbaa !13
  %263 = getelementptr inbounds double, ptr %call15, i64 %index123
  %264 = ptrtoint ptr %263 to i64
  %265 = lshr i64 %264, 3
  %266 = add i64 %265, 2147450880
  %267 = inttoptr i64 %266 to ptr
  %268 = load i16, ptr %267, align 1
  %269 = icmp ne i16 %268, 0
  br i1 %269, label %270, label %271

270:                                              ; preds = %262
  call void @__asan_report_load16(i64 %264) #9
  unreachable

271:                                              ; preds = %262
  %wide.load125 = load <2 x double>, ptr %263, align 8, !tbaa !13
  %272 = getelementptr inbounds double, ptr %263, i64 2
  %273 = ptrtoint ptr %272 to i64
  %274 = lshr i64 %273, 3
  %275 = add i64 %274, 2147450880
  %276 = inttoptr i64 %275 to ptr
  %277 = load i16, ptr %276, align 1
  %278 = icmp ne i16 %277, 0
  br i1 %278, label %279, label %280

279:                                              ; preds = %271
  call void @__asan_report_load16(i64 %273) #9
  unreachable

280:                                              ; preds = %271
  %wide.load126 = load <2 x double>, ptr %272, align 8, !tbaa !13
  %281 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %wide.load, <2 x double> %broadcast.splat128, <2 x double> %wide.load125)
  %282 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %wide.load124, <2 x double> %broadcast.splat130, <2 x double> %wide.load126)
  %283 = ptrtoint ptr %263 to i64
  %284 = lshr i64 %283, 3
  %285 = add i64 %284, 2147450880
  %286 = inttoptr i64 %285 to ptr
  %287 = load i16, ptr %286, align 1
  %288 = icmp ne i16 %287, 0
  br i1 %288, label %289, label %290

289:                                              ; preds = %280
  call void @__asan_report_store16(i64 %283) #9
  unreachable

290:                                              ; preds = %280
  store <2 x double> %281, ptr %263, align 8, !tbaa !13
  %291 = ptrtoint ptr %272 to i64
  %292 = lshr i64 %291, 3
  %293 = add i64 %292, 2147450880
  %294 = inttoptr i64 %293 to ptr
  %295 = load i16, ptr %294, align 1
  %296 = icmp ne i16 %295, 0
  br i1 %296, label %297, label %298

297:                                              ; preds = %290
  call void @__asan_report_store16(i64 %291) #9
  unreachable

298:                                              ; preds = %290
  store <2 x double> %282, ptr %272, align 8, !tbaa !13
  %index.next131 = add nuw i64 %index123, 4
  %299 = icmp eq i64 %index.next131, %n.vec119
  br i1 %299, label %middle.block114, label %vector.body122, !llvm.loop !27

middle.block114:                                  ; preds = %298
  br i1 %cmp.n121, label %for.cond23.for.cond.cleanup25_crit_edge.us.us.i, label %for.body26.us.us.i.preheader132

for.body26.us.us.i.preheader132:                  ; preds = %for.body26.us.us.i.preheader, %middle.block114
  %indvars.iv96.i.ph = phi i64 [ 0, %for.body26.us.us.i.preheader ], [ %n.vec119, %middle.block114 ]
  br label %for.body26.us.us.i

for.cond23.for.cond.cleanup25_crit_edge.us.us.i:  ; preds = %141, %middle.block114
  %indvars.iv.next103.i = add nuw nsw i64 %indvars.iv102.i, 1
  %exitcond108.not.i = icmp eq i64 %indvars.iv.next103.i, %wide.trip.count107.i
  br i1 %exitcond108.not.i, label %kernel_atax.exit, label %for.body5.us.us.i, !llvm.loop !28

kernel_atax.exit:                                 ; preds = %for.cond23.for.cond.cleanup25_crit_edge.us.us.i
  %cmp27 = icmp eq i32 %conv.i, 1
  br i1 %cmp27, label %if.then29, label %if.else

kernel_atax.exit.thread95:                        ; preds = %if.end26
  %cmp2796 = icmp eq i32 %conv.i, 1
  br i1 %cmp2796, label %print_array.exit, label %if.end36

kernel_atax.exit.thread:                          ; preds = %for.cond2.preheader.i80.thread, %for.cond2.preheader.i80
  %cmp2793 = icmp eq i32 %conv.i, 1
  br i1 %cmp2793, label %for.body.preheader.i85, label %if.then32

if.then29:                                        ; preds = %kernel_atax.exit
  br i1 %cmp38.i, label %if.then29.for.body.preheader.i85_crit_edge, label %print_array.exit

if.then29.for.body.preheader.i85_crit_edge:       ; preds = %if.then29
  %.pre = and i64 %call.i77, 4294967295
  br label %for.body.preheader.i85

for.body.preheader.i85:                           ; preds = %if.then29.for.body.preheader.i85_crit_edge, %kernel_atax.exit.thread
  %wide.trip.count.i86.pre-phi = phi i64 [ %.pre, %if.then29.for.body.preheader.i85_crit_edge ], [ %wide.trip.count.i, %kernel_atax.exit.thread ]
  br label %for.body.i87

for.body.i87:                                     ; preds = %for.inc.i, %for.body.preheader.i85
  %indvars.iv.i88 = phi i64 [ 0, %for.body.preheader.i85 ], [ %indvars.iv.next.i91, %for.inc.i ]
  %300 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %301 = icmp ne i8 %300, 0
  br i1 %301, label %302, label %303

302:                                              ; preds = %for.body.i87
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

303:                                              ; preds = %for.body.i87
  %304 = load ptr, ptr @stderr, align 8, !tbaa !9
  %arrayidx.i89 = getelementptr inbounds double, ptr %call15, i64 %indvars.iv.i88
  %305 = ptrtoint ptr %arrayidx.i89 to i64
  %306 = lshr i64 %305, 3
  %307 = add i64 %306, 2147450880
  %308 = inttoptr i64 %307 to ptr
  %309 = load i8, ptr %308, align 1
  %310 = icmp ne i8 %309, 0
  br i1 %310, label %311, label %312

311:                                              ; preds = %303
  call void @__asan_report_load8(i64 %305) #9
  unreachable

312:                                              ; preds = %303
  %313 = load double, ptr %arrayidx.i89, align 8, !tbaa !13
  %call.i90 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %304, ptr noundef nonnull @.str.3, double noundef %313) #10
  %314 = trunc i64 %indvars.iv.i88 to i32
  %rem.i = urem i32 %314, 20
  %cmp1.i = icmp eq i32 %rem.i, 0
  br i1 %cmp1.i, label %if.then.i, label %for.inc.i

if.then.i:                                        ; preds = %312
  %315 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %316 = icmp ne i8 %315, 0
  br i1 %316, label %317, label %318

317:                                              ; preds = %if.then.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

318:                                              ; preds = %if.then.i
  %319 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc7.i = tail call i32 @fputc(i32 10, ptr %319)
  br label %for.inc.i

for.inc.i:                                        ; preds = %318, %312
  %indvars.iv.next.i91 = add nuw nsw i64 %indvars.iv.i88, 1
  %exitcond.not.i92 = icmp eq i64 %indvars.iv.next.i91, %wide.trip.count.i86.pre-phi
  br i1 %exitcond.not.i92, label %print_array.exit, label %for.body.i87, !llvm.loop !29

print_array.exit:                                 ; preds = %for.inc.i, %kernel_atax.exit.thread95, %if.then29
  %320 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %321 = icmp ne i8 %320, 0
  br i1 %321, label %322, label %323

322:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

323:                                              ; preds = %print_array.exit
  %324 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc.i = tail call i32 @fputc(i32 10, ptr %324)
  br label %if.end36

if.else:                                          ; preds = %kernel_atax.exit
  br i1 %cmp38.i, label %if.then32, label %if.end36

if.then32:                                        ; preds = %kernel_atax.exit.thread, %if.else
  %325 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %326 = icmp ne i8 %325, 0
  br i1 %326, label %327, label %328

327:                                              ; preds = %if.then32
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

328:                                              ; preds = %if.then32
  %329 = load ptr, ptr @stderr, align 8, !tbaa !9
  %div72 = lshr i64 %call.i77, 1
  %idxprom = and i64 %div72, 2147483647
  %arrayidx33 = getelementptr inbounds double, ptr %call15, i64 %idxprom
  %330 = ptrtoint ptr %arrayidx33 to i64
  %331 = lshr i64 %330, 3
  %332 = add i64 %331, 2147450880
  %333 = inttoptr i64 %332 to ptr
  %334 = load i8, ptr %333, align 1
  %335 = icmp ne i8 %334, 0
  br i1 %335, label %336, label %337

336:                                              ; preds = %328
  call void @__asan_report_load8(i64 %330) #9
  unreachable

337:                                              ; preds = %328
  %338 = load double, ptr %arrayidx33, align 8, !tbaa !13
  %call34 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %329, ptr noundef nonnull @.str.2, double noundef %338) #10
  br label %if.end36

if.end36:                                         ; preds = %kernel_atax.exit.thread95, %if.else, %337, %323
  tail call void @free(ptr noundef %call9) #11
  tail call void @free(ptr noundef %call12) #11
  tail call void @free(ptr noundef nonnull %call15) #11
  br label %return

return:                                           ; preds = %44, %if.end36, %12
  %retval.1 = phi i32 [ 1, %12 ], [ 0, %if.end36 ], [ 1, %44 ]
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

declare ptr @__asan_memset(ptr, i32, i64)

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
!19 = distinct !{!19, !16, !17, !18}
!20 = distinct !{!20, !16, !18, !17}
!21 = distinct !{!21, !16}
!22 = distinct !{!22, !16, !18, !17}
!23 = distinct !{!23, !16, !18, !17}
!24 = distinct !{!24, !16}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.unroll.disable"}
!27 = distinct !{!27, !16, !17, !18}
!28 = distinct !{!28, !16}
!29 = distinct !{!29, !16}
