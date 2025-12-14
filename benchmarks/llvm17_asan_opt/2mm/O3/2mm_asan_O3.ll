; ModuleID = '/workspace/examples/2mm.c'
source_filename = "/workspace/examples/2mm.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

$asan.module_ctor = comdat any

$asan.module_dtor = comdat any

$.str.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.1.21576b91ab9b15712202e1b4a494877f = comdat any

@stderr = external local_unnamed_addr global ptr, align 8
@.str = internal constant { [11 x i8], [21 x i8] } { [11 x i8] c"Check: %f\0A\00", [21 x i8] zeroinitializer }, comdat($.str.21576b91ab9b15712202e1b4a494877f), align 32
@.str.1 = internal constant { [8 x i8], [24 x i8] } { [8 x i8] c"%0.2lf \00", [24 x i8] zeroinitializer }, comdat($.str.1.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [26 x i8] c"/workspace/examples/2mm.c\00", align 1
@___asan_gen_.3 = private unnamed_addr constant [5 x i8] c".str\00", align 1
@___asan_gen_.4 = private unnamed_addr constant [7 x i8] c".str.1\00", align 1
@__asan_global_.str = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @0 to i64), i64 11, i64 32, i64 ptrtoint (ptr @___asan_gen_.3 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.21576b91ab9b15712202e1b4a494877f), !associated !0
@__asan_global_.str.1 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @1 to i64), i64 8, i64 32, i64 ptrtoint (ptr @___asan_gen_.4 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.1.21576b91ab9b15712202e1b4a494877f), !associated !1
@llvm.compiler.used = appending global [4 x ptr] [ptr @.str, ptr @.str.1, ptr @__asan_global_.str, ptr @__asan_global_.str.1], section "llvm.metadata"
@___asan_globals_registered = common hidden global i64 0
@__start_asan_globals = extern_weak hidden global i64
@__stop_asan_globals = extern_weak hidden global i64
@llvm.used = appending global [2 x ptr] [ptr @asan.module_ctor, ptr @asan.module_dtor], section "llvm.metadata"
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_ctor, ptr @asan.module_ctor }]
@llvm.global_dtors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_dtor, ptr @asan.module_dtor }]

@0 = private alias { [11 x i8], [21 x i8] }, ptr @.str
@1 = private alias { [8 x i8], [24 x i8] }, ptr @.str.1

; Function Attrs: nounwind sanitize_address uwtable
define dso_local i32 @main(i32 noundef %argc, ptr nocapture noundef readonly %argv) local_unnamed_addr #0 {
entry:
  %arrayidx = getelementptr inbounds ptr, ptr %argv, i64 1
  %0 = ptrtoint ptr %arrayidx to i64
  %1 = lshr i64 %0, 3
  %2 = add i64 %1, 2147450880
  %3 = inttoptr i64 %2 to ptr
  %4 = load i8, ptr %3, align 1
  %5 = icmp ne i8 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %entry
  call void @__asan_report_load8(i64 %0) #8
  unreachable

7:                                                ; preds = %entry
  %8 = load ptr, ptr %arrayidx, align 8, !tbaa !7
  %call.i = tail call i64 @strtol(ptr nocapture noundef nonnull %8, ptr noundef null, i32 noundef 10) #9
  %arrayidx1 = getelementptr inbounds ptr, ptr %argv, i64 2
  %9 = ptrtoint ptr %arrayidx1 to i64
  %10 = lshr i64 %9, 3
  %11 = add i64 %10, 2147450880
  %12 = inttoptr i64 %11 to ptr
  %13 = load i8, ptr %12, align 1
  %14 = icmp ne i8 %13, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %7
  call void @__asan_report_load8(i64 %9) #8
  unreachable

16:                                               ; preds = %7
  %17 = load ptr, ptr %arrayidx1, align 8, !tbaa !7
  %call.i86 = tail call i64 @strtol(ptr nocapture noundef nonnull %17, ptr noundef null, i32 noundef 10) #9
  %conv.i87 = trunc i64 %call.i86 to i32
  %arrayidx3 = getelementptr inbounds ptr, ptr %argv, i64 3
  %18 = ptrtoint ptr %arrayidx3 to i64
  %19 = lshr i64 %18, 3
  %20 = add i64 %19, 2147450880
  %21 = inttoptr i64 %20 to ptr
  %22 = load i8, ptr %21, align 1
  %23 = icmp ne i8 %22, 0
  br i1 %23, label %24, label %25

24:                                               ; preds = %16
  call void @__asan_report_load8(i64 %18) #8
  unreachable

25:                                               ; preds = %16
  %26 = load ptr, ptr %arrayidx3, align 8, !tbaa !7
  %call.i88 = tail call i64 @strtol(ptr nocapture noundef nonnull %26, ptr noundef null, i32 noundef 10) #9
  %conv.i89 = trunc i64 %call.i88 to i32
  %arrayidx5 = getelementptr inbounds ptr, ptr %argv, i64 4
  %27 = ptrtoint ptr %arrayidx5 to i64
  %28 = lshr i64 %27, 3
  %29 = add i64 %28, 2147450880
  %30 = inttoptr i64 %29 to ptr
  %31 = load i8, ptr %30, align 1
  %32 = icmp ne i8 %31, 0
  br i1 %32, label %33, label %34

33:                                               ; preds = %25
  call void @__asan_report_load8(i64 %27) #8
  unreachable

34:                                               ; preds = %25
  %35 = load ptr, ptr %arrayidx5, align 8, !tbaa !7
  %call.i90 = tail call i64 @strtol(ptr nocapture noundef nonnull %35, ptr noundef null, i32 noundef 10) #9
  %conv.i91 = trunc i64 %call.i90 to i32
  %arrayidx7 = getelementptr inbounds ptr, ptr %argv, i64 5
  %36 = ptrtoint ptr %arrayidx7 to i64
  %37 = lshr i64 %36, 3
  %38 = add i64 %37, 2147450880
  %39 = inttoptr i64 %38 to ptr
  %40 = load i8, ptr %39, align 1
  %41 = icmp ne i8 %40, 0
  br i1 %41, label %42, label %43

42:                                               ; preds = %34
  call void @__asan_report_load8(i64 %36) #8
  unreachable

43:                                               ; preds = %34
  %44 = load ptr, ptr %arrayidx7, align 8, !tbaa !7
  %call.i92 = tail call i64 @strtol(ptr nocapture noundef nonnull %44, ptr noundef null, i32 noundef 10) #9
  %conv.i93 = trunc i64 %call.i92 to i32
  %mul = shl i64 %call.i86, 32
  %sext = mul i64 %mul, %call.i88
  %mul9 = ashr exact i64 %sext, 29
  %call10 = tail call noalias ptr @malloc(i64 noundef %mul9) #10
  %sext110 = mul i64 %mul, %call.i90
  %mul13 = ashr exact i64 %sext110, 29
  %call14 = tail call noalias ptr @malloc(i64 noundef %mul13) #10
  %mul15 = shl i64 %call.i88, 32
  %sext111 = mul i64 %mul15, %call.i90
  %mul17 = ashr exact i64 %sext111, 29
  %call18 = tail call noalias ptr @malloc(i64 noundef %mul17) #10
  %sext112 = mul i64 %mul15, %call.i92
  %mul21 = ashr exact i64 %sext112, 29
  %call22 = tail call noalias ptr @malloc(i64 noundef %mul21) #10
  %sext113 = mul i64 %mul, %call.i92
  %mul25 = ashr exact i64 %sext113, 29
  %call26 = tail call noalias ptr @malloc(i64 noundef %mul25) #10
  %45 = and i64 %call.i92, 4294967295
  %46 = and i64 %call.i88, 4294967295
  %cmp130.i = icmp sgt i32 %conv.i87, 0
  br i1 %cmp130.i, label %for.cond1.preheader.lr.ph.i, label %for.cond11.preheader.i

for.cond1.preheader.lr.ph.i:                      ; preds = %43
  %cmp2128.i = icmp sgt i32 %conv.i91, 0
  %conv5.i = sitofp i32 %conv.i87 to double
  br i1 %cmp2128.i, label %for.cond1.preheader.us.preheader.i, label %for.cond34.preheader.thread.i

for.cond1.preheader.us.preheader.i:               ; preds = %for.cond1.preheader.lr.ph.i
  %wide.trip.count152.i = and i64 %call.i86, 4294967295
  %wide.trip.count.i = and i64 %call.i90, 4294967295
  %min.iters.check = icmp ult i64 %wide.trip.count.i, 2
  %n.mod.vf = and i64 %call.i90, 1
  %n.vec = sub nsw i64 %wide.trip.count.i, %n.mod.vf
  %broadcast.splatinsert122 = insertelement <2 x double> poison, double %conv5.i, i64 0
  %broadcast.splat123 = shufflevector <2 x double> %broadcast.splatinsert122, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br label %for.cond1.preheader.us.i

for.cond1.preheader.us.i:                         ; preds = %for.cond1.for.inc8_crit_edge.us.i, %for.cond1.preheader.us.preheader.i
  %indvars.iv149.i = phi i64 [ 0, %for.cond1.preheader.us.preheader.i ], [ %indvars.iv.next150.i, %for.cond1.for.inc8_crit_edge.us.i ]
  %47 = trunc i64 %indvars.iv149.i to i32
  %conv.us.i = sitofp i32 %47 to double
  %48 = mul nuw nsw i64 %indvars.iv149.i, %45
  %arrayidx.us.i = getelementptr inbounds double, ptr %call14, i64 %48
  br i1 %min.iters.check, label %for.body3.us.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %for.cond1.preheader.us.i
  %broadcast.splatinsert = insertelement <2 x double> poison, double %conv.us.i, i64 0
  %broadcast.splat = shufflevector <2 x double> %broadcast.splatinsert, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %60, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %60 ]
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next, %60 ]
  %49 = sitofp <2 x i32> %vec.ind to <2 x double>
  %50 = fmul <2 x double> %broadcast.splat, %49
  %51 = fdiv <2 x double> %50, %broadcast.splat123
  %52 = getelementptr inbounds double, ptr %arrayidx.us.i, i64 %index
  %53 = ptrtoint ptr %52 to i64
  %54 = lshr i64 %53, 3
  %55 = add i64 %54, 2147450880
  %56 = inttoptr i64 %55 to ptr
  %57 = load i16, ptr %56, align 1
  %58 = icmp ne i16 %57, 0
  br i1 %58, label %59, label %60

59:                                               ; preds = %vector.body
  call void @__asan_report_store16(i64 %53) #8
  unreachable

60:                                               ; preds = %vector.body
  store <2 x double> %51, ptr %52, align 8, !tbaa !11
  %index.next = add nuw i64 %index, 2
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %61 = icmp eq i64 %index.next, %n.vec
  br i1 %61, label %middle.block, label %vector.body, !llvm.loop !13

middle.block:                                     ; preds = %60
  br i1 %cmp.n, label %for.cond1.for.inc8_crit_edge.us.i, label %for.body3.us.i.preheader

for.body3.us.i.preheader:                         ; preds = %for.cond1.preheader.us.i, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %for.cond1.preheader.us.i ], [ %n.vec, %middle.block ]
  br label %for.body3.us.i

for.body3.us.i:                                   ; preds = %for.body3.us.i.preheader, %70
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %70 ], [ %indvars.iv.i.ph, %for.body3.us.i.preheader ]
  %62 = trunc i64 %indvars.iv.i to i32
  %conv4.us.i = sitofp i32 %62 to double
  %mul.us.i = fmul double %conv.us.i, %conv4.us.i
  %div.us.i = fdiv double %mul.us.i, %conv5.i
  %arrayidx7.us.i = getelementptr inbounds double, ptr %arrayidx.us.i, i64 %indvars.iv.i
  %63 = ptrtoint ptr %arrayidx7.us.i to i64
  %64 = lshr i64 %63, 3
  %65 = add i64 %64, 2147450880
  %66 = inttoptr i64 %65 to ptr
  %67 = load i8, ptr %66, align 1
  %68 = icmp ne i8 %67, 0
  br i1 %68, label %69, label %70

69:                                               ; preds = %for.body3.us.i
  call void @__asan_report_store8(i64 %63) #8
  unreachable

70:                                               ; preds = %for.body3.us.i
  store double %div.us.i, ptr %arrayidx7.us.i, align 8, !tbaa !11
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %wide.trip.count.i
  br i1 %exitcond.not.i, label %for.cond1.for.inc8_crit_edge.us.i, label %for.body3.us.i, !llvm.loop !17

for.cond1.for.inc8_crit_edge.us.i:                ; preds = %70, %middle.block
  %indvars.iv.next150.i = add nuw nsw i64 %indvars.iv149.i, 1
  %exitcond153.not.i = icmp eq i64 %indvars.iv.next150.i, %wide.trip.count152.i
  br i1 %exitcond153.not.i, label %for.cond11.preheader.i, label %for.cond1.preheader.us.i, !llvm.loop !18

for.cond11.preheader.i:                           ; preds = %for.cond1.for.inc8_crit_edge.us.i, %43
  %cmp12134.i = icmp sgt i32 %conv.i91, 0
  br i1 %cmp12134.i, label %for.cond15.preheader.lr.ph.i, label %for.cond34.preheader.i

for.cond15.preheader.lr.ph.i:                     ; preds = %for.cond11.preheader.i
  %cmp16132.i = icmp sgt i32 %conv.i89, 0
  %conv22.i = sitofp i32 %conv.i89 to double
  br i1 %cmp16132.i, label %for.cond15.preheader.us.preheader.i, label %for.cond34.preheader.i

for.cond15.preheader.us.preheader.i:              ; preds = %for.cond15.preheader.lr.ph.i
  %wide.trip.count162.i = and i64 %call.i90, 4294967295
  %min.iters.check126 = icmp ult i64 %46, 2
  %n.mod.vf128 = and i64 %call.i88, 1
  %n.vec129 = sub nsw i64 %46, %n.mod.vf128
  %broadcast.splatinsert138 = insertelement <2 x double> poison, double %conv22.i, i64 0
  %broadcast.splat139 = shufflevector <2 x double> %broadcast.splatinsert138, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n131 = icmp eq i64 %n.mod.vf128, 0
  br label %for.cond15.preheader.us.i

for.cond15.preheader.us.i:                        ; preds = %for.cond15.for.inc31_crit_edge.us.i, %for.cond15.preheader.us.preheader.i
  %indvars.iv159.i = phi i64 [ 0, %for.cond15.preheader.us.preheader.i ], [ %indvars.iv.next160.i, %for.cond15.for.inc31_crit_edge.us.i ]
  %71 = trunc i64 %indvars.iv159.i to i32
  %conv19.us.i = sitofp i32 %71 to double
  %72 = mul nuw nsw i64 %indvars.iv159.i, %46
  %arrayidx25.us.i = getelementptr inbounds double, ptr %call18, i64 %72
  br i1 %min.iters.check126, label %for.body18.us.i.preheader, label %vector.ph127

vector.ph127:                                     ; preds = %for.cond15.preheader.us.i
  %broadcast.splatinsert136 = insertelement <2 x double> poison, double %conv19.us.i, i64 0
  %broadcast.splat137 = shufflevector <2 x double> %broadcast.splatinsert136, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body132

vector.body132:                                   ; preds = %86, %vector.ph127
  %index133 = phi i64 [ 0, %vector.ph127 ], [ %index.next140, %86 ]
  %vec.ind134 = phi <2 x i64> [ <i64 0, i64 1>, %vector.ph127 ], [ %vec.ind.next135, %86 ]
  %73 = trunc <2 x i64> %vec.ind134 to <2 x i32>
  %74 = add <2 x i32> %73, <i32 1, i32 1>
  %75 = sitofp <2 x i32> %74 to <2 x double>
  %76 = fmul <2 x double> %broadcast.splat137, %75
  %77 = fdiv <2 x double> %76, %broadcast.splat139
  %78 = getelementptr inbounds double, ptr %arrayidx25.us.i, i64 %index133
  %79 = ptrtoint ptr %78 to i64
  %80 = lshr i64 %79, 3
  %81 = add i64 %80, 2147450880
  %82 = inttoptr i64 %81 to ptr
  %83 = load i16, ptr %82, align 1
  %84 = icmp ne i16 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %vector.body132
  call void @__asan_report_store16(i64 %79) #8
  unreachable

86:                                               ; preds = %vector.body132
  store <2 x double> %77, ptr %78, align 8, !tbaa !11
  %index.next140 = add nuw i64 %index133, 2
  %vec.ind.next135 = add <2 x i64> %vec.ind134, <i64 2, i64 2>
  %87 = icmp eq i64 %index.next140, %n.vec129
  br i1 %87, label %middle.block124, label %vector.body132, !llvm.loop !19

middle.block124:                                  ; preds = %86
  br i1 %cmp.n131, label %for.cond15.for.inc31_crit_edge.us.i, label %for.body18.us.i.preheader

for.body18.us.i.preheader:                        ; preds = %for.cond15.preheader.us.i, %middle.block124
  %indvars.iv154.i.ph = phi i64 [ 0, %for.cond15.preheader.us.i ], [ %n.vec129, %middle.block124 ]
  br label %for.body18.us.i

for.body18.us.i:                                  ; preds = %for.body18.us.i.preheader, %96
  %indvars.iv154.i = phi i64 [ %indvars.iv.next155.i, %96 ], [ %indvars.iv154.i.ph, %for.body18.us.i.preheader ]
  %indvars.iv.next155.i = add nuw nsw i64 %indvars.iv154.i, 1
  %88 = trunc i64 %indvars.iv.next155.i to i32
  %conv20.us.i = sitofp i32 %88 to double
  %mul21.us.i = fmul double %conv19.us.i, %conv20.us.i
  %div23.us.i = fdiv double %mul21.us.i, %conv22.i
  %arrayidx27.us.i = getelementptr inbounds double, ptr %arrayidx25.us.i, i64 %indvars.iv154.i
  %89 = ptrtoint ptr %arrayidx27.us.i to i64
  %90 = lshr i64 %89, 3
  %91 = add i64 %90, 2147450880
  %92 = inttoptr i64 %91 to ptr
  %93 = load i8, ptr %92, align 1
  %94 = icmp ne i8 %93, 0
  br i1 %94, label %95, label %96

95:                                               ; preds = %for.body18.us.i
  call void @__asan_report_store8(i64 %89) #8
  unreachable

96:                                               ; preds = %for.body18.us.i
  store double %div23.us.i, ptr %arrayidx27.us.i, align 8, !tbaa !11
  %exitcond158.not.i = icmp eq i64 %indvars.iv.next155.i, %46
  br i1 %exitcond158.not.i, label %for.cond15.for.inc31_crit_edge.us.i, label %for.body18.us.i, !llvm.loop !20

for.cond15.for.inc31_crit_edge.us.i:              ; preds = %96, %middle.block124
  %indvars.iv.next160.i = add nuw nsw i64 %indvars.iv159.i, 1
  %exitcond163.not.i = icmp eq i64 %indvars.iv.next160.i, %wide.trip.count162.i
  br i1 %exitcond163.not.i, label %for.cond34.preheader.i, label %for.cond15.preheader.us.i, !llvm.loop !21

for.cond34.preheader.i:                           ; preds = %for.cond15.for.inc31_crit_edge.us.i, %for.cond15.preheader.lr.ph.i, %for.cond11.preheader.i
  %cmp35138.i = icmp sgt i32 %conv.i93, 0
  br i1 %cmp35138.i, label %for.cond38.preheader.lr.ph.i, label %init_array.exit

for.cond34.preheader.thread.i:                    ; preds = %for.cond1.preheader.lr.ph.i
  %cmp35138192.i = icmp sgt i32 %conv.i93, 0
  br i1 %cmp35138192.i, label %for.cond38.preheader.lr.ph.thread.i, label %for.cond1.preheader.lr.ph.i94

for.cond38.preheader.lr.ph.i:                     ; preds = %for.cond34.preheader.i
  %cmp39136.i = icmp sgt i32 %conv.i89, 0
  br i1 %cmp39136.i, label %for.cond38.preheader.us.preheader.i, label %for.cond58.preheader.thread188.i

for.cond38.preheader.lr.ph.thread.i:              ; preds = %for.cond34.preheader.thread.i
  %cmp39136195.i = icmp sgt i32 %conv.i89, 0
  br i1 %cmp39136195.i, label %for.cond38.preheader.us.preheader.i, label %for.cond62.preheader.us.preheader.i

for.cond38.preheader.us.preheader.i:              ; preds = %for.cond38.preheader.lr.ph.thread.i, %for.cond38.preheader.lr.ph.i
  %conv46198.i = sitofp i32 %conv.i93 to double
  %min.iters.check143 = icmp ult i64 %46, 2
  %n.mod.vf145 = and i64 %call.i88, 1
  %n.vec146 = sub nsw i64 %46, %n.mod.vf145
  %broadcast.splatinsert155 = insertelement <2 x double> poison, double %conv46198.i, i64 0
  %broadcast.splat156 = shufflevector <2 x double> %broadcast.splatinsert155, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n148 = icmp eq i64 %n.mod.vf145, 0
  br label %for.cond38.preheader.us.i

for.cond38.preheader.us.i:                        ; preds = %for.cond38.for.inc55_crit_edge.us.i, %for.cond38.preheader.us.preheader.i
  %indvars.iv170.i = phi i64 [ 0, %for.cond38.preheader.us.preheader.i ], [ %indvars.iv.next171.i, %for.cond38.for.inc55_crit_edge.us.i ]
  %97 = trunc i64 %indvars.iv170.i to i32
  %conv42.us.i = sitofp i32 %97 to double
  %98 = mul nuw nsw i64 %indvars.iv170.i, %46
  %arrayidx49.us.i = getelementptr inbounds double, ptr %call22, i64 %98
  br i1 %min.iters.check143, label %for.body41.us.i.preheader, label %vector.ph144

vector.ph144:                                     ; preds = %for.cond38.preheader.us.i
  %broadcast.splatinsert153 = insertelement <2 x double> poison, double %conv42.us.i, i64 0
  %broadcast.splat154 = shufflevector <2 x double> %broadcast.splatinsert153, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body149

vector.body149:                                   ; preds = %111, %vector.ph144
  %index150 = phi i64 [ 0, %vector.ph144 ], [ %index.next157, %111 ]
  %vec.ind151 = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph144 ], [ %vec.ind.next152, %111 ]
  %99 = add <2 x i32> %vec.ind151, <i32 3, i32 3>
  %100 = sitofp <2 x i32> %99 to <2 x double>
  %101 = fmul <2 x double> %broadcast.splat154, %100
  %102 = fdiv <2 x double> %101, %broadcast.splat156
  %103 = getelementptr inbounds double, ptr %arrayidx49.us.i, i64 %index150
  %104 = ptrtoint ptr %103 to i64
  %105 = lshr i64 %104, 3
  %106 = add i64 %105, 2147450880
  %107 = inttoptr i64 %106 to ptr
  %108 = load i16, ptr %107, align 1
  %109 = icmp ne i16 %108, 0
  br i1 %109, label %110, label %111

110:                                              ; preds = %vector.body149
  call void @__asan_report_store16(i64 %104) #8
  unreachable

111:                                              ; preds = %vector.body149
  store <2 x double> %102, ptr %103, align 8, !tbaa !11
  %index.next157 = add nuw i64 %index150, 2
  %vec.ind.next152 = add <2 x i32> %vec.ind151, <i32 2, i32 2>
  %112 = icmp eq i64 %index.next157, %n.vec146
  br i1 %112, label %middle.block141, label %vector.body149, !llvm.loop !22

middle.block141:                                  ; preds = %111
  br i1 %cmp.n148, label %for.cond38.for.inc55_crit_edge.us.i, label %for.body41.us.i.preheader

for.body41.us.i.preheader:                        ; preds = %for.cond38.preheader.us.i, %middle.block141
  %indvars.iv164.i.ph = phi i64 [ 0, %for.cond38.preheader.us.i ], [ %n.vec146, %middle.block141 ]
  br label %for.body41.us.i

for.body41.us.i:                                  ; preds = %for.body41.us.i.preheader, %122
  %indvars.iv164.i = phi i64 [ %indvars.iv.next165.i, %122 ], [ %indvars.iv164.i.ph, %for.body41.us.i.preheader ]
  %113 = trunc i64 %indvars.iv164.i to i32
  %114 = add i32 %113, 3
  %conv44.us.i = sitofp i32 %114 to double
  %mul45.us.i = fmul double %conv42.us.i, %conv44.us.i
  %div47.us.i = fdiv double %mul45.us.i, %conv46198.i
  %arrayidx51.us.i = getelementptr inbounds double, ptr %arrayidx49.us.i, i64 %indvars.iv164.i
  %115 = ptrtoint ptr %arrayidx51.us.i to i64
  %116 = lshr i64 %115, 3
  %117 = add i64 %116, 2147450880
  %118 = inttoptr i64 %117 to ptr
  %119 = load i8, ptr %118, align 1
  %120 = icmp ne i8 %119, 0
  br i1 %120, label %121, label %122

121:                                              ; preds = %for.body41.us.i
  call void @__asan_report_store8(i64 %115) #8
  unreachable

122:                                              ; preds = %for.body41.us.i
  store double %div47.us.i, ptr %arrayidx51.us.i, align 8, !tbaa !11
  %indvars.iv.next165.i = add nuw nsw i64 %indvars.iv164.i, 1
  %exitcond169.not.i = icmp eq i64 %indvars.iv.next165.i, %46
  br i1 %exitcond169.not.i, label %for.cond38.for.inc55_crit_edge.us.i, label %for.body41.us.i, !llvm.loop !23

for.cond38.for.inc55_crit_edge.us.i:              ; preds = %122, %middle.block141
  %indvars.iv.next171.i = add nuw nsw i64 %indvars.iv170.i, 1
  %exitcond174.not.i = icmp eq i64 %indvars.iv.next171.i, %45
  br i1 %exitcond174.not.i, label %for.cond58.preheader.i, label %for.cond38.preheader.us.i, !llvm.loop !24

for.cond58.preheader.i:                           ; preds = %for.cond38.for.inc55_crit_edge.us.i
  br i1 %cmp130.i, label %for.cond62.preheader.us.preheader.i, label %kernel_2mm.exit

for.cond58.preheader.thread188.i:                 ; preds = %for.cond38.preheader.lr.ph.i
  br i1 %cmp130.i, label %for.cond62.preheader.us.preheader.i, label %kernel_2mm.exit

for.cond62.preheader.us.preheader.i:              ; preds = %for.cond58.preheader.thread188.i, %for.cond58.preheader.i, %for.cond38.preheader.lr.ph.thread.i
  %conv70.i = sitofp i32 %conv.i91 to double
  %wide.trip.count184.i = and i64 %call.i86, 4294967295
  %min.iters.check160 = icmp ult i64 %45, 2
  %n.mod.vf162 = and i64 %call.i92, 1
  %n.vec163 = sub nsw i64 %45, %n.mod.vf162
  %broadcast.splatinsert172 = insertelement <2 x double> poison, double %conv70.i, i64 0
  %broadcast.splat173 = shufflevector <2 x double> %broadcast.splatinsert172, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n165 = icmp eq i64 %n.mod.vf162, 0
  br label %for.cond62.preheader.us.i

for.cond62.preheader.us.i:                        ; preds = %for.cond62.for.inc79_crit_edge.us.i, %for.cond62.preheader.us.preheader.i
  %indvars.iv181.i = phi i64 [ 0, %for.cond62.preheader.us.preheader.i ], [ %indvars.iv.next182.i, %for.cond62.for.inc79_crit_edge.us.i ]
  %123 = trunc i64 %indvars.iv181.i to i32
  %conv66.us.i = sitofp i32 %123 to double
  %124 = mul nuw nsw i64 %indvars.iv181.i, %45
  %arrayidx73.us.i = getelementptr inbounds double, ptr %call26, i64 %124
  br i1 %min.iters.check160, label %for.body65.us.i.preheader, label %vector.ph161

vector.ph161:                                     ; preds = %for.cond62.preheader.us.i
  %broadcast.splatinsert170 = insertelement <2 x double> poison, double %conv66.us.i, i64 0
  %broadcast.splat171 = shufflevector <2 x double> %broadcast.splatinsert170, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body166

vector.body166:                                   ; preds = %137, %vector.ph161
  %index167 = phi i64 [ 0, %vector.ph161 ], [ %index.next174, %137 ]
  %vec.ind168 = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph161 ], [ %vec.ind.next169, %137 ]
  %125 = add <2 x i32> %vec.ind168, <i32 2, i32 2>
  %126 = sitofp <2 x i32> %125 to <2 x double>
  %127 = fmul <2 x double> %broadcast.splat171, %126
  %128 = fdiv <2 x double> %127, %broadcast.splat173
  %129 = getelementptr inbounds double, ptr %arrayidx73.us.i, i64 %index167
  %130 = ptrtoint ptr %129 to i64
  %131 = lshr i64 %130, 3
  %132 = add i64 %131, 2147450880
  %133 = inttoptr i64 %132 to ptr
  %134 = load i16, ptr %133, align 1
  %135 = icmp ne i16 %134, 0
  br i1 %135, label %136, label %137

136:                                              ; preds = %vector.body166
  call void @__asan_report_store16(i64 %130) #8
  unreachable

137:                                              ; preds = %vector.body166
  store <2 x double> %128, ptr %129, align 8, !tbaa !11
  %index.next174 = add nuw i64 %index167, 2
  %vec.ind.next169 = add <2 x i32> %vec.ind168, <i32 2, i32 2>
  %138 = icmp eq i64 %index.next174, %n.vec163
  br i1 %138, label %middle.block158, label %vector.body166, !llvm.loop !25

middle.block158:                                  ; preds = %137
  br i1 %cmp.n165, label %for.cond62.for.inc79_crit_edge.us.i, label %for.body65.us.i.preheader

for.body65.us.i.preheader:                        ; preds = %for.cond62.preheader.us.i, %middle.block158
  %indvars.iv175.i.ph = phi i64 [ 0, %for.cond62.preheader.us.i ], [ %n.vec163, %middle.block158 ]
  br label %for.body65.us.i

for.body65.us.i:                                  ; preds = %for.body65.us.i.preheader, %148
  %indvars.iv175.i = phi i64 [ %indvars.iv.next176.i, %148 ], [ %indvars.iv175.i.ph, %for.body65.us.i.preheader ]
  %139 = trunc i64 %indvars.iv175.i to i32
  %140 = add i32 %139, 2
  %conv68.us.i = sitofp i32 %140 to double
  %mul69.us.i = fmul double %conv66.us.i, %conv68.us.i
  %div71.us.i = fdiv double %mul69.us.i, %conv70.i
  %arrayidx75.us.i = getelementptr inbounds double, ptr %arrayidx73.us.i, i64 %indvars.iv175.i
  %141 = ptrtoint ptr %arrayidx75.us.i to i64
  %142 = lshr i64 %141, 3
  %143 = add i64 %142, 2147450880
  %144 = inttoptr i64 %143 to ptr
  %145 = load i8, ptr %144, align 1
  %146 = icmp ne i8 %145, 0
  br i1 %146, label %147, label %148

147:                                              ; preds = %for.body65.us.i
  call void @__asan_report_store8(i64 %141) #8
  unreachable

148:                                              ; preds = %for.body65.us.i
  store double %div71.us.i, ptr %arrayidx75.us.i, align 8, !tbaa !11
  %indvars.iv.next176.i = add nuw nsw i64 %indvars.iv175.i, 1
  %exitcond180.not.i = icmp eq i64 %indvars.iv.next176.i, %45
  br i1 %exitcond180.not.i, label %for.cond62.for.inc79_crit_edge.us.i, label %for.body65.us.i, !llvm.loop !26

for.cond62.for.inc79_crit_edge.us.i:              ; preds = %148, %middle.block158
  %indvars.iv.next182.i = add nuw nsw i64 %indvars.iv181.i, 1
  %exitcond185.not.i = icmp eq i64 %indvars.iv.next182.i, %wide.trip.count184.i
  br i1 %exitcond185.not.i, label %init_array.exit, label %for.cond62.preheader.us.i, !llvm.loop !27

init_array.exit:                                  ; preds = %for.cond62.for.inc79_crit_edge.us.i, %for.cond34.preheader.i
  br i1 %cmp130.i, label %for.cond1.preheader.lr.ph.i94, label %kernel_2mm.exit

for.cond1.preheader.lr.ph.i94:                    ; preds = %for.cond34.preheader.thread.i, %init_array.exit
  %149 = and i64 %call.i90, 4294967295
  %cmp2106.i = icmp sgt i32 %conv.i89, 0
  br i1 %cmp2106.i, label %for.cond1.preheader.lr.ph.split.us.i, label %for.cond31.preheader.lr.ph.i

for.cond1.preheader.lr.ph.split.us.i:             ; preds = %for.cond1.preheader.lr.ph.i94
  %cmp7104.i = icmp sgt i32 %conv.i91, 0
  %wide.trip.count150.i = and i64 %call.i86, 4294967295
  br i1 %cmp7104.i, label %for.cond1.preheader.us.us.i.preheader, label %for.cond1.preheader.us.preheader.i95

for.cond1.preheader.us.us.i.preheader:            ; preds = %for.cond1.preheader.lr.ph.split.us.i
  %xtraiter = and i64 %call.i90, 1
  %150 = icmp eq i64 %149, 1
  %unroll_iter = sub nsw i64 %149, %xtraiter
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond1.preheader.us.us.i

for.cond1.preheader.us.preheader.i95:             ; preds = %for.cond1.preheader.lr.ph.split.us.i
  %151 = shl nuw nsw i64 %wide.trip.count150.i, 3
  %152 = mul i64 %151, %46
  %153 = call ptr @__asan_memset(ptr %call10, i32 0, i64 %152)
  br label %for.cond31.preheader.lr.ph.i

for.cond1.preheader.us.us.i:                      ; preds = %for.cond1.preheader.us.us.i.preheader, %for.cond1.for.inc25_crit_edge.split.us.us.us.i
  %indvars.iv147.i = phi i64 [ %indvars.iv.next148.i, %for.cond1.for.inc25_crit_edge.split.us.us.us.i ], [ 0, %for.cond1.preheader.us.us.i.preheader ]
  %154 = mul nuw nsw i64 %indvars.iv147.i, %46
  %arrayidx.us.us.i = getelementptr inbounds double, ptr %call10, i64 %154
  %155 = mul nuw nsw i64 %indvars.iv147.i, %149
  %arrayidx10.us.us.i = getelementptr inbounds double, ptr %call14, i64 %155
  br label %for.body3.us.us.us.i

for.body3.us.us.us.i:                             ; preds = %224, %for.cond1.preheader.us.us.i
  %indvars.iv142.i = phi i64 [ %indvars.iv.next143.i, %224 ], [ 0, %for.cond1.preheader.us.us.i ]
  %arrayidx5.us.us.us.i = getelementptr inbounds double, ptr %arrayidx.us.us.i, i64 %indvars.iv142.i
  %invariant.gep.us.us.us.i = getelementptr inbounds double, ptr %call18, i64 %indvars.iv142.i
  br i1 %150, label %for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa, label %for.body8.us.us.us.i

for.body8.us.us.us.i:                             ; preds = %for.body3.us.us.us.i, %194
  %indvars.iv.i96 = phi i64 [ %indvars.iv.next.i97.1, %194 ], [ 0, %for.body3.us.us.us.i ]
  %156 = phi double [ %196, %194 ], [ 0.000000e+00, %for.body3.us.us.us.i ]
  %niter = phi i64 [ %niter.next.1, %194 ], [ 0, %for.body3.us.us.us.i ]
  %arrayidx12.us.us.us.i = getelementptr inbounds double, ptr %arrayidx10.us.us.i, i64 %indvars.iv.i96
  %157 = ptrtoint ptr %arrayidx12.us.us.us.i to i64
  %158 = lshr i64 %157, 3
  %159 = add i64 %158, 2147450880
  %160 = inttoptr i64 %159 to ptr
  %161 = load i8, ptr %160, align 1
  %162 = icmp ne i8 %161, 0
  br i1 %162, label %163, label %164

163:                                              ; preds = %for.body8.us.us.us.i
  call void @__asan_report_load8(i64 %157) #8
  unreachable

164:                                              ; preds = %for.body8.us.us.us.i
  %165 = load double, ptr %arrayidx12.us.us.us.i, align 8, !tbaa !11
  %mul.us.us.us.i = fmul double %165, 3.241200e+04
  %166 = mul nuw nsw i64 %indvars.iv.i96, %46
  %gep.us.us.us.i = getelementptr inbounds double, ptr %invariant.gep.us.us.us.i, i64 %166
  %167 = ptrtoint ptr %gep.us.us.us.i to i64
  %168 = lshr i64 %167, 3
  %169 = add i64 %168, 2147450880
  %170 = inttoptr i64 %169 to ptr
  %171 = load i8, ptr %170, align 1
  %172 = icmp ne i8 %171, 0
  br i1 %172, label %173, label %174

173:                                              ; preds = %164
  call void @__asan_report_load8(i64 %167) #8
  unreachable

174:                                              ; preds = %164
  %175 = load double, ptr %gep.us.us.us.i, align 8, !tbaa !11
  %176 = tail call double @llvm.fmuladd.f64(double %mul.us.us.us.i, double %175, double %156)
  %indvars.iv.next.i97 = or i64 %indvars.iv.i96, 1
  %arrayidx12.us.us.us.i.1 = getelementptr inbounds double, ptr %arrayidx10.us.us.i, i64 %indvars.iv.next.i97
  %177 = ptrtoint ptr %arrayidx12.us.us.us.i.1 to i64
  %178 = lshr i64 %177, 3
  %179 = add i64 %178, 2147450880
  %180 = inttoptr i64 %179 to ptr
  %181 = load i8, ptr %180, align 1
  %182 = icmp ne i8 %181, 0
  br i1 %182, label %183, label %184

183:                                              ; preds = %174
  call void @__asan_report_load8(i64 %177) #8
  unreachable

184:                                              ; preds = %174
  %185 = load double, ptr %arrayidx12.us.us.us.i.1, align 8, !tbaa !11
  %mul.us.us.us.i.1 = fmul double %185, 3.241200e+04
  %186 = mul nuw nsw i64 %indvars.iv.next.i97, %46
  %gep.us.us.us.i.1 = getelementptr inbounds double, ptr %invariant.gep.us.us.us.i, i64 %186
  %187 = ptrtoint ptr %gep.us.us.us.i.1 to i64
  %188 = lshr i64 %187, 3
  %189 = add i64 %188, 2147450880
  %190 = inttoptr i64 %189 to ptr
  %191 = load i8, ptr %190, align 1
  %192 = icmp ne i8 %191, 0
  br i1 %192, label %193, label %194

193:                                              ; preds = %184
  call void @__asan_report_load8(i64 %187) #8
  unreachable

194:                                              ; preds = %184
  %195 = load double, ptr %gep.us.us.us.i.1, align 8, !tbaa !11
  %196 = tail call double @llvm.fmuladd.f64(double %mul.us.us.us.i.1, double %195, double %176)
  %indvars.iv.next.i97.1 = add nuw nsw i64 %indvars.iv.i96, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa, label %for.body8.us.us.us.i, !llvm.loop !28

for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa: ; preds = %194, %for.body3.us.us.us.i
  %.lcssa188.ph = phi double [ undef, %for.body3.us.us.us.i ], [ %196, %194 ]
  %indvars.iv.i96.unr = phi i64 [ 0, %for.body3.us.us.us.i ], [ %indvars.iv.next.i97.1, %194 ]
  %.unr = phi double [ 0.000000e+00, %for.body3.us.us.us.i ], [ %196, %194 ]
  br i1 %lcmp.mod.not, label %for.cond6.for.inc22_crit_edge.us.us.us.i, label %for.body8.us.us.us.i.epil

for.body8.us.us.us.i.epil:                        ; preds = %for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa
  %arrayidx12.us.us.us.i.epil = getelementptr inbounds double, ptr %arrayidx10.us.us.i, i64 %indvars.iv.i96.unr
  %197 = ptrtoint ptr %arrayidx12.us.us.us.i.epil to i64
  %198 = lshr i64 %197, 3
  %199 = add i64 %198, 2147450880
  %200 = inttoptr i64 %199 to ptr
  %201 = load i8, ptr %200, align 1
  %202 = icmp ne i8 %201, 0
  br i1 %202, label %203, label %204

203:                                              ; preds = %for.body8.us.us.us.i.epil
  call void @__asan_report_load8(i64 %197) #8
  unreachable

204:                                              ; preds = %for.body8.us.us.us.i.epil
  %205 = load double, ptr %arrayidx12.us.us.us.i.epil, align 8, !tbaa !11
  %mul.us.us.us.i.epil = fmul double %205, 3.241200e+04
  %206 = mul nuw nsw i64 %indvars.iv.i96.unr, %46
  %gep.us.us.us.i.epil = getelementptr inbounds double, ptr %invariant.gep.us.us.us.i, i64 %206
  %207 = ptrtoint ptr %gep.us.us.us.i.epil to i64
  %208 = lshr i64 %207, 3
  %209 = add i64 %208, 2147450880
  %210 = inttoptr i64 %209 to ptr
  %211 = load i8, ptr %210, align 1
  %212 = icmp ne i8 %211, 0
  br i1 %212, label %213, label %214

213:                                              ; preds = %204
  call void @__asan_report_load8(i64 %207) #8
  unreachable

214:                                              ; preds = %204
  %215 = load double, ptr %gep.us.us.us.i.epil, align 8, !tbaa !11
  %216 = tail call double @llvm.fmuladd.f64(double %mul.us.us.us.i.epil, double %215, double %.unr)
  br label %for.cond6.for.inc22_crit_edge.us.us.us.i

for.cond6.for.inc22_crit_edge.us.us.us.i:         ; preds = %for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa, %214
  %.lcssa188 = phi double [ %.lcssa188.ph, %for.cond6.for.inc22_crit_edge.us.us.us.i.unr-lcssa ], [ %216, %214 ]
  %217 = ptrtoint ptr %arrayidx5.us.us.us.i to i64
  %218 = lshr i64 %217, 3
  %219 = add i64 %218, 2147450880
  %220 = inttoptr i64 %219 to ptr
  %221 = load i8, ptr %220, align 1
  %222 = icmp ne i8 %221, 0
  br i1 %222, label %223, label %224

223:                                              ; preds = %for.cond6.for.inc22_crit_edge.us.us.us.i
  call void @__asan_report_store8(i64 %217) #8
  unreachable

224:                                              ; preds = %for.cond6.for.inc22_crit_edge.us.us.us.i
  store double %.lcssa188, ptr %arrayidx5.us.us.us.i, align 8, !tbaa !11
  %indvars.iv.next143.i = add nuw nsw i64 %indvars.iv142.i, 1
  %exitcond146.not.i = icmp eq i64 %indvars.iv.next143.i, %46
  br i1 %exitcond146.not.i, label %for.cond1.for.inc25_crit_edge.split.us.us.us.i, label %for.body3.us.us.us.i, !llvm.loop !29

for.cond1.for.inc25_crit_edge.split.us.us.us.i:   ; preds = %224
  %indvars.iv.next148.i = add nuw nsw i64 %indvars.iv147.i, 1
  %exitcond151.not.i = icmp eq i64 %indvars.iv.next148.i, %wide.trip.count150.i
  br i1 %exitcond151.not.i, label %for.cond28.preheader.i, label %for.cond1.preheader.us.us.i, !llvm.loop !30

for.cond28.preheader.i:                           ; preds = %for.cond1.for.inc25_crit_edge.split.us.us.us.i
  %cmp32120.i = icmp sgt i32 %conv.i93, 0
  br i1 %cmp32120.i, label %for.cond31.preheader.lr.ph.split.us.i, label %kernel_2mm.exit

for.cond31.preheader.lr.ph.i:                     ; preds = %for.cond1.preheader.us.preheader.i95, %for.cond1.preheader.lr.ph.i94
  %cmp32120.old.i = icmp sgt i32 %conv.i93, 0
  br i1 %cmp32120.old.i, label %for.cond31.preheader.lr.ph.i.for.cond31.preheader.lr.ph.split.us.i_crit_edge, label %kernel_2mm.exit

for.cond31.preheader.lr.ph.i.for.cond31.preheader.lr.ph.split.us.i_crit_edge: ; preds = %for.cond31.preheader.lr.ph.i
  %.pre = and i64 %call.i86, 4294967295
  br label %for.cond31.preheader.lr.ph.split.us.i

for.cond31.preheader.lr.ph.split.us.i:            ; preds = %for.cond31.preheader.lr.ph.i.for.cond31.preheader.lr.ph.split.us.i_crit_edge, %for.cond28.preheader.i
  %wide.trip.count175.i.pre-phi = phi i64 [ %.pre, %for.cond31.preheader.lr.ph.i.for.cond31.preheader.lr.ph.split.us.i_crit_edge ], [ %wide.trip.count150.i, %for.cond28.preheader.i ]
  br i1 %cmp2106.i, label %for.cond31.preheader.us.us.i.preheader, label %for.cond31.preheader.us.i.preheader

for.cond31.preheader.us.i.preheader:              ; preds = %for.cond31.preheader.lr.ph.split.us.i
  %min.iters.check177 = icmp ult i64 %45, 4
  %n.mod.vf179 = and i64 %call.i92, 3
  %n.vec180 = sub nsw i64 %45, %n.mod.vf179
  %cmp.n182 = icmp eq i64 %n.mod.vf179, 0
  br label %for.cond31.preheader.us.i

for.cond31.preheader.us.us.i.preheader:           ; preds = %for.cond31.preheader.lr.ph.split.us.i
  %225 = add nsw i64 %46, -1
  %xtraiter190 = and i64 %call.i88, 3
  %226 = icmp ult i64 %225, 3
  %unroll_iter194 = sub nsw i64 %46, %xtraiter190
  %lcmp.mod192.not = icmp eq i64 %xtraiter190, 0
  br label %for.cond31.preheader.us.us.i

for.cond31.preheader.us.us.i:                     ; preds = %for.cond31.preheader.us.us.i.preheader, %for.cond31.for.inc61_crit_edge.split.us.us.us.i
  %indvars.iv172.i = phi i64 [ %indvars.iv.next173.i, %for.cond31.for.inc61_crit_edge.split.us.us.us.i ], [ 0, %for.cond31.preheader.us.us.i.preheader ]
  %227 = mul nuw nsw i64 %indvars.iv172.i, %45
  %arrayidx35.us.us.i = getelementptr inbounds double, ptr %call26, i64 %227
  %228 = mul nuw nsw i64 %indvars.iv172.i, %46
  %arrayidx43.us.us.i = getelementptr inbounds double, ptr %call10, i64 %228
  br label %for.body33.us.us.us.i

for.body33.us.us.us.i:                            ; preds = %347, %for.cond31.preheader.us.us.i
  %indvars.iv167.i = phi i64 [ %indvars.iv.next168.i, %347 ], [ 0, %for.cond31.preheader.us.us.i ]
  %arrayidx37.us.us.us.i = getelementptr inbounds double, ptr %arrayidx35.us.us.i, i64 %indvars.iv167.i
  %229 = ptrtoint ptr %arrayidx37.us.us.us.i to i64
  %230 = lshr i64 %229, 3
  %231 = add i64 %230, 2147450880
  %232 = inttoptr i64 %231 to ptr
  %233 = load i8, ptr %232, align 1
  %234 = icmp ne i8 %233, 0
  br i1 %234, label %235, label %236

235:                                              ; preds = %for.body33.us.us.us.i
  call void @__asan_report_load8(i64 %229) #8
  unreachable

236:                                              ; preds = %for.body33.us.us.us.i
  %237 = load double, ptr %arrayidx37.us.us.us.i, align 8, !tbaa !11
  %mul38.us.us.us.i = fmul double %237, 2.123000e+03
  %invariant.gep.us.us.us133.i = getelementptr inbounds double, ptr %call22, i64 %indvars.iv167.i
  br i1 %226, label %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa, label %for.body41.us.us.us.i

for.body41.us.us.us.i:                            ; preds = %236, %316
  %indvars.iv162.i = phi i64 [ %indvars.iv.next163.i.3, %316 ], [ 0, %236 ]
  %238 = phi double [ %318, %316 ], [ %mul38.us.us.us.i, %236 ]
  %niter195 = phi i64 [ %niter195.next.3, %316 ], [ 0, %236 ]
  %arrayidx45.us.us.us.i = getelementptr inbounds double, ptr %arrayidx43.us.us.i, i64 %indvars.iv162.i
  %239 = ptrtoint ptr %arrayidx45.us.us.us.i to i64
  %240 = lshr i64 %239, 3
  %241 = add i64 %240, 2147450880
  %242 = inttoptr i64 %241 to ptr
  %243 = load i8, ptr %242, align 1
  %244 = icmp ne i8 %243, 0
  br i1 %244, label %245, label %246

245:                                              ; preds = %for.body41.us.us.us.i
  call void @__asan_report_load8(i64 %239) #8
  unreachable

246:                                              ; preds = %for.body41.us.us.us.i
  %247 = load double, ptr %arrayidx45.us.us.us.i, align 8, !tbaa !11
  %248 = mul nuw nsw i64 %indvars.iv162.i, %46
  %gep.us.us.us134.i = getelementptr inbounds double, ptr %invariant.gep.us.us.us133.i, i64 %248
  %249 = ptrtoint ptr %gep.us.us.us134.i to i64
  %250 = lshr i64 %249, 3
  %251 = add i64 %250, 2147450880
  %252 = inttoptr i64 %251 to ptr
  %253 = load i8, ptr %252, align 1
  %254 = icmp ne i8 %253, 0
  br i1 %254, label %255, label %256

255:                                              ; preds = %246
  call void @__asan_report_load8(i64 %249) #8
  unreachable

256:                                              ; preds = %246
  %257 = load double, ptr %gep.us.us.us134.i, align 8, !tbaa !11
  %258 = tail call double @llvm.fmuladd.f64(double %247, double %257, double %238)
  %indvars.iv.next163.i = or i64 %indvars.iv162.i, 1
  %arrayidx45.us.us.us.i.1 = getelementptr inbounds double, ptr %arrayidx43.us.us.i, i64 %indvars.iv.next163.i
  %259 = ptrtoint ptr %arrayidx45.us.us.us.i.1 to i64
  %260 = lshr i64 %259, 3
  %261 = add i64 %260, 2147450880
  %262 = inttoptr i64 %261 to ptr
  %263 = load i8, ptr %262, align 1
  %264 = icmp ne i8 %263, 0
  br i1 %264, label %265, label %266

265:                                              ; preds = %256
  call void @__asan_report_load8(i64 %259) #8
  unreachable

266:                                              ; preds = %256
  %267 = load double, ptr %arrayidx45.us.us.us.i.1, align 8, !tbaa !11
  %268 = mul nuw nsw i64 %indvars.iv.next163.i, %46
  %gep.us.us.us134.i.1 = getelementptr inbounds double, ptr %invariant.gep.us.us.us133.i, i64 %268
  %269 = ptrtoint ptr %gep.us.us.us134.i.1 to i64
  %270 = lshr i64 %269, 3
  %271 = add i64 %270, 2147450880
  %272 = inttoptr i64 %271 to ptr
  %273 = load i8, ptr %272, align 1
  %274 = icmp ne i8 %273, 0
  br i1 %274, label %275, label %276

275:                                              ; preds = %266
  call void @__asan_report_load8(i64 %269) #8
  unreachable

276:                                              ; preds = %266
  %277 = load double, ptr %gep.us.us.us134.i.1, align 8, !tbaa !11
  %278 = tail call double @llvm.fmuladd.f64(double %267, double %277, double %258)
  %indvars.iv.next163.i.1 = or i64 %indvars.iv162.i, 2
  %arrayidx45.us.us.us.i.2 = getelementptr inbounds double, ptr %arrayidx43.us.us.i, i64 %indvars.iv.next163.i.1
  %279 = ptrtoint ptr %arrayidx45.us.us.us.i.2 to i64
  %280 = lshr i64 %279, 3
  %281 = add i64 %280, 2147450880
  %282 = inttoptr i64 %281 to ptr
  %283 = load i8, ptr %282, align 1
  %284 = icmp ne i8 %283, 0
  br i1 %284, label %285, label %286

285:                                              ; preds = %276
  call void @__asan_report_load8(i64 %279) #8
  unreachable

286:                                              ; preds = %276
  %287 = load double, ptr %arrayidx45.us.us.us.i.2, align 8, !tbaa !11
  %288 = mul nuw nsw i64 %indvars.iv.next163.i.1, %46
  %gep.us.us.us134.i.2 = getelementptr inbounds double, ptr %invariant.gep.us.us.us133.i, i64 %288
  %289 = ptrtoint ptr %gep.us.us.us134.i.2 to i64
  %290 = lshr i64 %289, 3
  %291 = add i64 %290, 2147450880
  %292 = inttoptr i64 %291 to ptr
  %293 = load i8, ptr %292, align 1
  %294 = icmp ne i8 %293, 0
  br i1 %294, label %295, label %296

295:                                              ; preds = %286
  call void @__asan_report_load8(i64 %289) #8
  unreachable

296:                                              ; preds = %286
  %297 = load double, ptr %gep.us.us.us134.i.2, align 8, !tbaa !11
  %298 = tail call double @llvm.fmuladd.f64(double %287, double %297, double %278)
  %indvars.iv.next163.i.2 = or i64 %indvars.iv162.i, 3
  %arrayidx45.us.us.us.i.3 = getelementptr inbounds double, ptr %arrayidx43.us.us.i, i64 %indvars.iv.next163.i.2
  %299 = ptrtoint ptr %arrayidx45.us.us.us.i.3 to i64
  %300 = lshr i64 %299, 3
  %301 = add i64 %300, 2147450880
  %302 = inttoptr i64 %301 to ptr
  %303 = load i8, ptr %302, align 1
  %304 = icmp ne i8 %303, 0
  br i1 %304, label %305, label %306

305:                                              ; preds = %296
  call void @__asan_report_load8(i64 %299) #8
  unreachable

306:                                              ; preds = %296
  %307 = load double, ptr %arrayidx45.us.us.us.i.3, align 8, !tbaa !11
  %308 = mul nuw nsw i64 %indvars.iv.next163.i.2, %46
  %gep.us.us.us134.i.3 = getelementptr inbounds double, ptr %invariant.gep.us.us.us133.i, i64 %308
  %309 = ptrtoint ptr %gep.us.us.us134.i.3 to i64
  %310 = lshr i64 %309, 3
  %311 = add i64 %310, 2147450880
  %312 = inttoptr i64 %311 to ptr
  %313 = load i8, ptr %312, align 1
  %314 = icmp ne i8 %313, 0
  br i1 %314, label %315, label %316

315:                                              ; preds = %306
  call void @__asan_report_load8(i64 %309) #8
  unreachable

316:                                              ; preds = %306
  %317 = load double, ptr %gep.us.us.us134.i.3, align 8, !tbaa !11
  %318 = tail call double @llvm.fmuladd.f64(double %307, double %317, double %298)
  %indvars.iv.next163.i.3 = add nuw nsw i64 %indvars.iv162.i, 4
  %niter195.next.3 = add i64 %niter195, 4
  %niter195.ncmp.3 = icmp eq i64 %niter195.next.3, %unroll_iter194
  br i1 %niter195.ncmp.3, label %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa, label %for.body41.us.us.us.i, !llvm.loop !31

for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa: ; preds = %316, %236
  %.lcssa.ph = phi double [ undef, %236 ], [ %318, %316 ]
  %indvars.iv162.i.unr = phi i64 [ 0, %236 ], [ %indvars.iv.next163.i.3, %316 ]
  %.unr191 = phi double [ %mul38.us.us.us.i, %236 ], [ %318, %316 ]
  br i1 %lcmp.mod192.not, label %for.cond39.for.inc58_crit_edge.us.us.us.i, label %for.body41.us.us.us.i.epil

for.body41.us.us.us.i.epil:                       ; preds = %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa, %337
  %indvars.iv162.i.epil = phi i64 [ %indvars.iv.next163.i.epil, %337 ], [ %indvars.iv162.i.unr, %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa ]
  %319 = phi double [ %339, %337 ], [ %.unr191, %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.next, %337 ], [ 0, %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa ]
  %arrayidx45.us.us.us.i.epil = getelementptr inbounds double, ptr %arrayidx43.us.us.i, i64 %indvars.iv162.i.epil
  %320 = ptrtoint ptr %arrayidx45.us.us.us.i.epil to i64
  %321 = lshr i64 %320, 3
  %322 = add i64 %321, 2147450880
  %323 = inttoptr i64 %322 to ptr
  %324 = load i8, ptr %323, align 1
  %325 = icmp ne i8 %324, 0
  br i1 %325, label %326, label %327

326:                                              ; preds = %for.body41.us.us.us.i.epil
  call void @__asan_report_load8(i64 %320) #8
  unreachable

327:                                              ; preds = %for.body41.us.us.us.i.epil
  %328 = load double, ptr %arrayidx45.us.us.us.i.epil, align 8, !tbaa !11
  %329 = mul nuw nsw i64 %indvars.iv162.i.epil, %46
  %gep.us.us.us134.i.epil = getelementptr inbounds double, ptr %invariant.gep.us.us.us133.i, i64 %329
  %330 = ptrtoint ptr %gep.us.us.us134.i.epil to i64
  %331 = lshr i64 %330, 3
  %332 = add i64 %331, 2147450880
  %333 = inttoptr i64 %332 to ptr
  %334 = load i8, ptr %333, align 1
  %335 = icmp ne i8 %334, 0
  br i1 %335, label %336, label %337

336:                                              ; preds = %327
  call void @__asan_report_load8(i64 %330) #8
  unreachable

337:                                              ; preds = %327
  %338 = load double, ptr %gep.us.us.us134.i.epil, align 8, !tbaa !11
  %339 = tail call double @llvm.fmuladd.f64(double %328, double %338, double %319)
  %indvars.iv.next163.i.epil = add nuw nsw i64 %indvars.iv162.i.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter190
  br i1 %epil.iter.cmp.not, label %for.cond39.for.inc58_crit_edge.us.us.us.i, label %for.body41.us.us.us.i.epil, !llvm.loop !32

for.cond39.for.inc58_crit_edge.us.us.us.i:        ; preds = %337, %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa
  %.lcssa = phi double [ %.lcssa.ph, %for.cond39.for.inc58_crit_edge.us.us.us.i.unr-lcssa ], [ %339, %337 ]
  %340 = ptrtoint ptr %arrayidx37.us.us.us.i to i64
  %341 = lshr i64 %340, 3
  %342 = add i64 %341, 2147450880
  %343 = inttoptr i64 %342 to ptr
  %344 = load i8, ptr %343, align 1
  %345 = icmp ne i8 %344, 0
  br i1 %345, label %346, label %347

346:                                              ; preds = %for.cond39.for.inc58_crit_edge.us.us.us.i
  call void @__asan_report_store8(i64 %340) #8
  unreachable

347:                                              ; preds = %for.cond39.for.inc58_crit_edge.us.us.us.i
  store double %.lcssa, ptr %arrayidx37.us.us.us.i, align 8, !tbaa !11
  %indvars.iv.next168.i = add nuw nsw i64 %indvars.iv167.i, 1
  %exitcond171.not.i = icmp eq i64 %indvars.iv.next168.i, %45
  br i1 %exitcond171.not.i, label %for.cond31.for.inc61_crit_edge.split.us.us.us.i, label %for.body33.us.us.us.i, !llvm.loop !34

for.cond31.for.inc61_crit_edge.split.us.us.us.i:  ; preds = %347
  %indvars.iv.next173.i = add nuw nsw i64 %indvars.iv172.i, 1
  %exitcond176.not.i = icmp eq i64 %indvars.iv.next173.i, %wide.trip.count175.i.pre-phi
  br i1 %exitcond176.not.i, label %kernel_2mm.exit, label %for.cond31.preheader.us.us.i, !llvm.loop !35

for.cond31.preheader.us.i:                        ; preds = %for.cond31.preheader.us.i.preheader, %for.cond31.for.inc61_crit_edge.split.us131.i
  %indvars.iv157.i = phi i64 [ %indvars.iv.next158.i, %for.cond31.for.inc61_crit_edge.split.us131.i ], [ 0, %for.cond31.preheader.us.i.preheader ]
  %348 = mul nuw nsw i64 %indvars.iv157.i, %45
  %arrayidx35.us.i = getelementptr inbounds double, ptr %call26, i64 %348
  br i1 %min.iters.check177, label %for.body33.us124.i.preheader, label %vector.body183

vector.body183:                                   ; preds = %for.cond31.preheader.us.i, %366
  %index184 = phi i64 [ %index.next186, %366 ], [ 0, %for.cond31.preheader.us.i ]
  %349 = getelementptr inbounds double, ptr %arrayidx35.us.i, i64 %index184
  %350 = ptrtoint ptr %349 to i64
  %351 = lshr i64 %350, 3
  %352 = add i64 %351, 2147450880
  %353 = inttoptr i64 %352 to ptr
  %354 = load i16, ptr %353, align 1
  %355 = icmp ne i16 %354, 0
  br i1 %355, label %356, label %357

356:                                              ; preds = %vector.body183
  call void @__asan_report_load16(i64 %350) #8
  unreachable

357:                                              ; preds = %vector.body183
  %wide.load = load <2 x double>, ptr %349, align 8, !tbaa !11
  %358 = getelementptr inbounds double, ptr %349, i64 2
  %359 = ptrtoint ptr %358 to i64
  %360 = lshr i64 %359, 3
  %361 = add i64 %360, 2147450880
  %362 = inttoptr i64 %361 to ptr
  %363 = load i16, ptr %362, align 1
  %364 = icmp ne i16 %363, 0
  br i1 %364, label %365, label %366

365:                                              ; preds = %357
  call void @__asan_report_load16(i64 %359) #8
  unreachable

366:                                              ; preds = %357
  %wide.load185 = load <2 x double>, ptr %358, align 8, !tbaa !11
  %367 = fmul <2 x double> %wide.load, <double 2.123000e+03, double 2.123000e+03>
  %368 = fmul <2 x double> %wide.load185, <double 2.123000e+03, double 2.123000e+03>
  store <2 x double> %367, ptr %349, align 8, !tbaa !11
  store <2 x double> %368, ptr %358, align 8, !tbaa !11
  %index.next186 = add nuw i64 %index184, 4
  %369 = icmp eq i64 %index.next186, %n.vec180
  br i1 %369, label %middle.block175, label %vector.body183, !llvm.loop !36

middle.block175:                                  ; preds = %366
  br i1 %cmp.n182, label %for.cond31.for.inc61_crit_edge.split.us131.i, label %for.body33.us124.i.preheader

for.body33.us124.i.preheader:                     ; preds = %for.cond31.preheader.us.i, %middle.block175
  %indvars.iv152.i.ph = phi i64 [ 0, %for.cond31.preheader.us.i ], [ %n.vec180, %middle.block175 ]
  br label %for.body33.us124.i

for.body33.us124.i:                               ; preds = %for.body33.us124.i.preheader, %377
  %indvars.iv152.i = phi i64 [ %indvars.iv.next153.i, %377 ], [ %indvars.iv152.i.ph, %for.body33.us124.i.preheader ]
  %arrayidx37.us127.i = getelementptr inbounds double, ptr %arrayidx35.us.i, i64 %indvars.iv152.i
  %370 = ptrtoint ptr %arrayidx37.us127.i to i64
  %371 = lshr i64 %370, 3
  %372 = add i64 %371, 2147450880
  %373 = inttoptr i64 %372 to ptr
  %374 = load i8, ptr %373, align 1
  %375 = icmp ne i8 %374, 0
  br i1 %375, label %376, label %377

376:                                              ; preds = %for.body33.us124.i
  call void @__asan_report_load8(i64 %370) #8
  unreachable

377:                                              ; preds = %for.body33.us124.i
  %378 = load double, ptr %arrayidx37.us127.i, align 8, !tbaa !11
  %mul38.us128.i = fmul double %378, 2.123000e+03
  store double %mul38.us128.i, ptr %arrayidx37.us127.i, align 8, !tbaa !11
  %indvars.iv.next153.i = add nuw nsw i64 %indvars.iv152.i, 1
  %exitcond156.not.i = icmp eq i64 %indvars.iv.next153.i, %45
  br i1 %exitcond156.not.i, label %for.cond31.for.inc61_crit_edge.split.us131.i, label %for.body33.us124.i, !llvm.loop !37

for.cond31.for.inc61_crit_edge.split.us131.i:     ; preds = %377, %middle.block175
  %indvars.iv.next158.i = add nuw nsw i64 %indvars.iv157.i, 1
  %exitcond161.not.i = icmp eq i64 %indvars.iv.next158.i, %wide.trip.count175.i.pre-phi
  br i1 %exitcond161.not.i, label %kernel_2mm.exit, label %for.cond31.preheader.us.i, !llvm.loop !35

kernel_2mm.exit:                                  ; preds = %for.cond31.for.inc61_crit_edge.split.us131.i, %for.cond31.for.inc61_crit_edge.split.us.us.us.i, %for.cond58.preheader.thread188.i, %for.cond58.preheader.i, %init_array.exit, %for.cond28.preheader.i, %for.cond31.preheader.lr.ph.i
  %379 = and i64 %call.i, 4294967295
  %cmp = icmp eq i64 %379, 1
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %kernel_2mm.exit
  %cmp222.i = icmp sgt i32 %conv.i93, 0
  %or.cond.i99 = and i1 %cmp130.i, %cmp222.i
  br i1 %or.cond.i99, label %for.cond1.preheader.us.preheader.i100, label %print_array.exit

for.cond1.preheader.us.preheader.i100:            ; preds = %if.then
  %wide.trip.count31.i = and i64 %call.i86, 4294967295
  br label %for.cond1.preheader.us.i101

for.cond1.preheader.us.i101:                      ; preds = %for.cond1.for.inc8_crit_edge.us.i108, %for.cond1.preheader.us.preheader.i100
  %indvars.iv28.i = phi i64 [ 0, %for.cond1.preheader.us.preheader.i100 ], [ %indvars.iv.next29.i, %for.cond1.for.inc8_crit_edge.us.i108 ]
  %380 = mul nuw nsw i64 %indvars.iv28.i, %45
  %arrayidx.us.i102 = getelementptr inbounds double, ptr %call26, i64 %380
  %381 = trunc i64 %indvars.iv28.i to i32
  %mul.us.i103 = mul nsw i32 %381, %conv.i87
  br label %for.body3.us.i104

for.body3.us.i104:                                ; preds = %for.inc.us.i, %for.cond1.preheader.us.i101
  %indvars.iv.i105 = phi i64 [ 0, %for.cond1.preheader.us.i101 ], [ %indvars.iv.next.i106, %for.inc.us.i ]
  %382 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %383 = icmp ne i8 %382, 0
  br i1 %383, label %384, label %385

384:                                              ; preds = %for.body3.us.i104
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

385:                                              ; preds = %for.body3.us.i104
  %386 = load ptr, ptr @stderr, align 8, !tbaa !7
  %arrayidx5.us.i = getelementptr inbounds double, ptr %arrayidx.us.i102, i64 %indvars.iv.i105
  %387 = ptrtoint ptr %arrayidx5.us.i to i64
  %388 = lshr i64 %387, 3
  %389 = add i64 %388, 2147450880
  %390 = inttoptr i64 %389 to ptr
  %391 = load i8, ptr %390, align 1
  %392 = icmp ne i8 %391, 0
  br i1 %392, label %393, label %394

393:                                              ; preds = %385
  call void @__asan_report_load8(i64 %387) #8
  unreachable

394:                                              ; preds = %385
  %395 = load double, ptr %arrayidx5.us.i, align 8, !tbaa !11
  %call.us.i = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %386, ptr noundef nonnull @.str.1, double noundef %395) #11
  %396 = trunc i64 %indvars.iv.i105 to i32
  %add.us.i = add nsw i32 %mul.us.i103, %396
  %rem.us.i = srem i32 %add.us.i, 20
  %cmp6.us.i = icmp eq i32 %rem.us.i, 0
  br i1 %cmp6.us.i, label %if.then.us.i, label %for.inc.us.i

if.then.us.i:                                     ; preds = %394
  %397 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %398 = icmp ne i8 %397, 0
  br i1 %398, label %399, label %400

399:                                              ; preds = %if.then.us.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

400:                                              ; preds = %if.then.us.i
  %401 = load ptr, ptr @stderr, align 8, !tbaa !7
  %fputc21.us.i = tail call i32 @fputc(i32 10, ptr %401)
  br label %for.inc.us.i

for.inc.us.i:                                     ; preds = %400, %394
  %indvars.iv.next.i106 = add nuw nsw i64 %indvars.iv.i105, 1
  %exitcond.not.i107 = icmp eq i64 %indvars.iv.next.i106, %45
  br i1 %exitcond.not.i107, label %for.cond1.for.inc8_crit_edge.us.i108, label %for.body3.us.i104, !llvm.loop !38

for.cond1.for.inc8_crit_edge.us.i108:             ; preds = %for.inc.us.i
  %indvars.iv.next29.i = add nuw nsw i64 %indvars.iv28.i, 1
  %exitcond32.not.i = icmp eq i64 %indvars.iv.next29.i, %wide.trip.count31.i
  br i1 %exitcond32.not.i, label %print_array.exit, label %for.cond1.preheader.us.i101, !llvm.loop !39

print_array.exit:                                 ; preds = %for.cond1.for.inc8_crit_edge.us.i108, %if.then
  %402 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %403 = icmp ne i8 %402, 0
  br i1 %403, label %404, label %405

404:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

405:                                              ; preds = %print_array.exit
  %406 = load ptr, ptr @stderr, align 8, !tbaa !7
  %fputc.i = tail call i32 @fputc(i32 10, ptr %406)
  br label %if.end

if.end:                                           ; preds = %405, %kernel_2mm.exit
  %407 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %408 = icmp ne i8 %407, 0
  br i1 %408, label %409, label %410

409:                                              ; preds = %if.end
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

410:                                              ; preds = %if.end
  %411 = load ptr, ptr @stderr, align 8, !tbaa !7
  %div = sdiv i32 %conv.i87, 2
  %idxprom = sext i32 %div to i64
  %412 = mul nsw i64 %45, %idxprom
  %arrayidx28 = getelementptr inbounds double, ptr %call26, i64 %412
  %div29 = sdiv i32 %conv.i93, 2
  %idxprom30 = sext i32 %div29 to i64
  %arrayidx31 = getelementptr inbounds double, ptr %arrayidx28, i64 %idxprom30
  %413 = ptrtoint ptr %arrayidx31 to i64
  %414 = lshr i64 %413, 3
  %415 = add i64 %414, 2147450880
  %416 = inttoptr i64 %415 to ptr
  %417 = load i8, ptr %416, align 1
  %418 = icmp ne i8 %417, 0
  br i1 %418, label %419, label %420

419:                                              ; preds = %410
  call void @__asan_report_load8(i64 %413) #8
  unreachable

420:                                              ; preds = %410
  %421 = load double, ptr %arrayidx31, align 8, !tbaa !11
  %call32 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %411, ptr noundef nonnull @.str, double noundef %421) #11
  tail call void @free(ptr noundef %call10) #9
  tail call void @free(ptr noundef %call14) #9
  tail call void @free(ptr noundef %call18) #9
  tail call void @free(ptr noundef %call22) #9
  tail call void @free(ptr noundef %call26) #9
  ret i32 0
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr nocapture noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn
declare i64 @strtol(ptr noundef readonly, ptr nocapture noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #5

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) local_unnamed_addr #6

declare void @__asan_report_load8(i64)

declare void @__asan_report_load16(i64)

declare void @__asan_report_store8(i64)

declare void @__asan_report_store16(i64)

declare ptr @__asan_memset(ptr, i32, i64)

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
attributes #1 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind uwtable }
attributes #8 = { nomerge }
attributes #9 = { nounwind }
attributes #10 = { nounwind allocsize(0) }
attributes #11 = { cold }

!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{ptr @.str}
!1 = !{ptr @.str.1}
!2 = !{i32 1, !"wchar_size", i32 4}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{i32 7, !"PIE Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{!"clang version 17.0.6"}
!7 = !{!8, !8, i64 0}
!8 = !{!"any pointer", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{!12, !12, i64 0}
!12 = !{!"double", !9, i64 0}
!13 = distinct !{!13, !14, !15, !16}
!14 = !{!"llvm.loop.mustprogress"}
!15 = !{!"llvm.loop.isvectorized", i32 1}
!16 = !{!"llvm.loop.unroll.runtime.disable"}
!17 = distinct !{!17, !14, !16, !15}
!18 = distinct !{!18, !14}
!19 = distinct !{!19, !14, !15, !16}
!20 = distinct !{!20, !14, !16, !15}
!21 = distinct !{!21, !14}
!22 = distinct !{!22, !14, !15, !16}
!23 = distinct !{!23, !14, !16, !15}
!24 = distinct !{!24, !14}
!25 = distinct !{!25, !14, !15, !16}
!26 = distinct !{!26, !14, !16, !15}
!27 = distinct !{!27, !14}
!28 = distinct !{!28, !14}
!29 = distinct !{!29, !14}
!30 = distinct !{!30, !14}
!31 = distinct !{!31, !14}
!32 = distinct !{!32, !33}
!33 = !{!"llvm.loop.unroll.disable"}
!34 = distinct !{!34, !14}
!35 = distinct !{!35, !14}
!36 = distinct !{!36, !14, !15, !16}
!37 = distinct !{!37, !14, !16, !15}
!38 = distinct !{!38, !14}
!39 = distinct !{!39, !14}
