; ModuleID = '/workspace/examples/mvt.c'
source_filename = "/workspace/examples/mvt.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

$asan.module_ctor = comdat any

$asan.module_dtor = comdat any

$.str.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.1.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.2.21576b91ab9b15712202e1b4a494877f = comdat any

$.str.3.21576b91ab9b15712202e1b4a494877f = comdat any

@stderr = external local_unnamed_addr global ptr, align 8
@.str = internal constant { [23 x i8], [41 x i8] } { [23 x i8] c"Usage: %s dump_code n\0A\00", [41 x i8] zeroinitializer }, comdat($.str.21576b91ab9b15712202e1b4a494877f), align 32
@.str.1 = internal constant { [19 x i8], [45 x i8] } { [19 x i8] c"Allocation failed\0A\00", [45 x i8] zeroinitializer }, comdat($.str.1.21576b91ab9b15712202e1b4a494877f), align 32
@.str.2 = internal constant { [14 x i8], [18 x i8] } { [14 x i8] c"Check: %f %f\0A\00", [18 x i8] zeroinitializer }, comdat($.str.2.21576b91ab9b15712202e1b4a494877f), align 32
@.str.3 = internal constant { [15 x i8], [17 x i8] } { [15 x i8] c"%0.6lf %0.6lf \00", [17 x i8] zeroinitializer }, comdat($.str.3.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [26 x i8] c"/workspace/examples/mvt.c\00", align 1
@___asan_gen_.5 = private unnamed_addr constant [5 x i8] c".str\00", align 1
@___asan_gen_.6 = private unnamed_addr constant [7 x i8] c".str.1\00", align 1
@___asan_gen_.7 = private unnamed_addr constant [7 x i8] c".str.2\00", align 1
@___asan_gen_.8 = private unnamed_addr constant [7 x i8] c".str.3\00", align 1
@__asan_global_.str = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @0 to i64), i64 23, i64 64, i64 ptrtoint (ptr @___asan_gen_.5 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.21576b91ab9b15712202e1b4a494877f), !associated !0
@__asan_global_.str.1 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @1 to i64), i64 19, i64 64, i64 ptrtoint (ptr @___asan_gen_.6 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.1.21576b91ab9b15712202e1b4a494877f), !associated !1
@__asan_global_.str.2 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @2 to i64), i64 14, i64 32, i64 ptrtoint (ptr @___asan_gen_.7 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.2.21576b91ab9b15712202e1b4a494877f), !associated !2
@__asan_global_.str.3 = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @3 to i64), i64 15, i64 32, i64 ptrtoint (ptr @___asan_gen_.8 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.3.21576b91ab9b15712202e1b4a494877f), !associated !3
@llvm.compiler.used = appending global [8 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @__asan_global_.str, ptr @__asan_global_.str.1, ptr @__asan_global_.str.2, ptr @__asan_global_.str.3], section "llvm.metadata"
@___asan_globals_registered = common hidden global i64 0
@__start_asan_globals = extern_weak hidden global i64
@__stop_asan_globals = extern_weak hidden global i64
@llvm.used = appending global [2 x ptr] [ptr @asan.module_ctor, ptr @asan.module_dtor], section "llvm.metadata"
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_ctor, ptr @asan.module_ctor }]
@llvm.global_dtors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 1, ptr @asan.module_dtor, ptr @asan.module_dtor }]

@0 = private alias { [23 x i8], [41 x i8] }, ptr @.str
@1 = private alias { [19 x i8], [45 x i8] }, ptr @.str.1
@2 = private alias { [14 x i8], [18 x i8] }, ptr @.str.2
@3 = private alias { [15 x i8], [17 x i8] }, ptr @.str.3

; Function Attrs: nounwind sanitize_address uwtable
define dso_local i32 @main(i32 noundef %argc, ptr nocapture noundef readonly %argv) local_unnamed_addr #0 {
entry:
  %cmp = icmp slt i32 %argc, 3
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
  %call.i90 = tail call i64 @strtol(ptr nocapture noundef nonnull %31, ptr noundef null, i32 noundef 10) #10
  %conv.i91 = trunc i64 %call.i90 to i32
  %sext = shl i64 %call.i90, 32
  %conv = ashr exact i64 %sext, 32
  %mul = ashr exact i64 %sext, 29
  %mul6 = mul i64 %mul, %conv
  %call7 = tail call noalias ptr @malloc(i64 noundef %mul6) #11
  %call10 = tail call noalias ptr @malloc(i64 noundef %mul) #11
  %call13 = tail call noalias ptr @malloc(i64 noundef %mul) #11
  %call16 = tail call noalias ptr @malloc(i64 noundef %mul) #11
  %call19 = tail call noalias ptr @malloc(i64 noundef %mul) #11
  %32 = insertelement <4 x ptr> poison, ptr %call10, i64 0
  %33 = insertelement <4 x ptr> %32, ptr %call7, i64 1
  %34 = insertelement <4 x ptr> %33, ptr %call13, i64 2
  %35 = insertelement <4 x ptr> %34, ptr %call16, i64 3
  %36 = icmp eq <4 x ptr> %35, zeroinitializer
  %tobool26.not = icmp eq ptr %call19, null
  %37 = bitcast <4 x i1> %36 to i4
  %38 = icmp ne i4 %37, 0
  %op.rdx = or i1 %38, %tobool26.not
  br i1 %op.rdx, label %if.then27, label %if.end29

if.then27:                                        ; preds = %30
  %39 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %40 = icmp ne i8 %39, 0
  br i1 %40, label %41, label %42

41:                                               ; preds = %if.then27
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

42:                                               ; preds = %if.then27
  %43 = load ptr, ptr @stderr, align 8, !tbaa !9
  %44 = tail call i64 @fwrite(ptr nonnull @.str.1, i64 18, i64 1, ptr %43) #9
  tail call void @free(ptr noundef %call7) #10
  tail call void @free(ptr noundef %call10) #10
  tail call void @free(ptr noundef %call13) #10
  tail call void @free(ptr noundef %call16) #10
  tail call void @free(ptr noundef %call19) #10
  br label %return

if.end29:                                         ; preds = %30
  %cmp58.i = icmp sgt i32 %conv.i91, 0
  br i1 %cmp58.i, label %for.body.lr.ph.i, label %kernel_mvt.exit.thread

for.body.lr.ph.i:                                 ; preds = %if.end29
  %conv1.i = sitofp i32 %conv.i91 to double
  %45 = and i64 %call.i90, 4294967295
  %min.iters.check = icmp ult i64 %45, 2
  %n.mod.vf = and i64 %call.i90, 1
  %n.vec = sub nsw i64 %45, %n.mod.vf
  %broadcast.splatinsert108 = insertelement <2 x double> poison, double %conv1.i, i64 0
  %broadcast.splat109 = shufflevector <2 x double> %broadcast.splatinsert108, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br label %for.body.us.i

for.body.us.i:                                    ; preds = %for.cond19.for.cond.cleanup22_crit_edge.us.i, %for.body.lr.ph.i
  %indvars.iv62.i = phi i64 [ %indvars.iv.next63.i, %for.cond19.for.cond.cleanup22_crit_edge.us.i ], [ 0, %for.body.lr.ph.i ]
  %46 = trunc i64 %indvars.iv62.i to i32
  %conv.us.i = sitofp i32 %46 to double
  %div.us.i = fdiv double %conv.us.i, %conv1.i
  %arrayidx.us.i = getelementptr inbounds double, ptr %call10, i64 %indvars.iv62.i
  %47 = ptrtoint ptr %arrayidx.us.i to i64
  %48 = lshr i64 %47, 3
  %49 = add i64 %48, 2147450880
  %50 = inttoptr i64 %49 to ptr
  %51 = load i8, ptr %50, align 1
  %52 = icmp ne i8 %51, 0
  br i1 %52, label %53, label %54

53:                                               ; preds = %for.body.us.i
  call void @__asan_report_store8(i64 %47) #8
  unreachable

54:                                               ; preds = %for.body.us.i
  store double %div.us.i, ptr %arrayidx.us.i, align 8, !tbaa !13
  %add.us.i = fadd double %conv.us.i, 1.000000e+00
  %div4.us.i = fdiv double %add.us.i, %conv1.i
  %arrayidx6.us.i = getelementptr inbounds double, ptr %call13, i64 %indvars.iv62.i
  %55 = ptrtoint ptr %arrayidx6.us.i to i64
  %56 = lshr i64 %55, 3
  %57 = add i64 %56, 2147450880
  %58 = inttoptr i64 %57 to ptr
  %59 = load i8, ptr %58, align 1
  %60 = icmp ne i8 %59, 0
  br i1 %60, label %61, label %62

61:                                               ; preds = %54
  call void @__asan_report_store8(i64 %55) #8
  unreachable

62:                                               ; preds = %54
  store double %div4.us.i, ptr %arrayidx6.us.i, align 8, !tbaa !13
  %add8.us.i = fadd double %conv.us.i, 3.000000e+00
  %div10.us.i = fdiv double %add8.us.i, %conv1.i
  %arrayidx12.us.i = getelementptr inbounds double, ptr %call16, i64 %indvars.iv62.i
  %63 = ptrtoint ptr %arrayidx12.us.i to i64
  %64 = lshr i64 %63, 3
  %65 = add i64 %64, 2147450880
  %66 = inttoptr i64 %65 to ptr
  %67 = load i8, ptr %66, align 1
  %68 = icmp ne i8 %67, 0
  br i1 %68, label %69, label %70

69:                                               ; preds = %62
  call void @__asan_report_store8(i64 %63) #8
  unreachable

70:                                               ; preds = %62
  store double %div10.us.i, ptr %arrayidx12.us.i, align 8, !tbaa !13
  %add14.us.i = fadd double %conv.us.i, 4.000000e+00
  %div16.us.i = fdiv double %add14.us.i, %conv1.i
  %arrayidx18.us.i = getelementptr inbounds double, ptr %call19, i64 %indvars.iv62.i
  %71 = ptrtoint ptr %arrayidx18.us.i to i64
  %72 = lshr i64 %71, 3
  %73 = add i64 %72, 2147450880
  %74 = inttoptr i64 %73 to ptr
  %75 = load i8, ptr %74, align 1
  %76 = icmp ne i8 %75, 0
  br i1 %76, label %77, label %78

77:                                               ; preds = %70
  call void @__asan_report_store8(i64 %71) #8
  unreachable

78:                                               ; preds = %70
  store double %div16.us.i, ptr %arrayidx18.us.i, align 8, !tbaa !13
  %79 = mul nuw nsw i64 %indvars.iv62.i, %45
  br i1 %min.iters.check, label %for.body23.us.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %78
  %broadcast.splatinsert = insertelement <2 x double> poison, double %conv.us.i, i64 0
  %broadcast.splat = shufflevector <2 x double> %broadcast.splatinsert, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %92, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %92 ]
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next, %92 ]
  %80 = sitofp <2 x i32> %vec.ind to <2 x double>
  %81 = fmul <2 x double> %broadcast.splat, %80
  %82 = fdiv <2 x double> %81, %broadcast.splat109
  %83 = add nuw nsw i64 %index, %79
  %84 = getelementptr inbounds double, ptr %call7, i64 %83
  %85 = ptrtoint ptr %84 to i64
  %86 = lshr i64 %85, 3
  %87 = add i64 %86, 2147450880
  %88 = inttoptr i64 %87 to ptr
  %89 = load i16, ptr %88, align 1
  %90 = icmp ne i16 %89, 0
  br i1 %90, label %91, label %92

91:                                               ; preds = %vector.body
  call void @__asan_report_store16(i64 %85) #8
  unreachable

92:                                               ; preds = %vector.body
  store <2 x double> %82, ptr %84, align 8, !tbaa !13
  %index.next = add nuw i64 %index, 2
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %93 = icmp eq i64 %index.next, %n.vec
  br i1 %93, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %92
  br i1 %cmp.n, label %for.cond19.for.cond.cleanup22_crit_edge.us.i, label %for.body23.us.i.preheader

for.body23.us.i.preheader:                        ; preds = %78, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %78 ], [ %n.vec, %middle.block ]
  br label %for.body23.us.i

for.body23.us.i:                                  ; preds = %for.body23.us.i.preheader, %103
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %103 ], [ %indvars.iv.i.ph, %for.body23.us.i.preheader ]
  %94 = trunc i64 %indvars.iv.i to i32
  %conv25.us.i = sitofp i32 %94 to double
  %mul.us.i = fmul double %conv.us.i, %conv25.us.i
  %div27.us.i = fdiv double %mul.us.i, %conv1.i
  %95 = add nuw nsw i64 %indvars.iv.i, %79
  %arrayidx31.us.i = getelementptr inbounds double, ptr %call7, i64 %95
  %96 = ptrtoint ptr %arrayidx31.us.i to i64
  %97 = lshr i64 %96, 3
  %98 = add i64 %97, 2147450880
  %99 = inttoptr i64 %98 to ptr
  %100 = load i8, ptr %99, align 1
  %101 = icmp ne i8 %100, 0
  br i1 %101, label %102, label %103

102:                                              ; preds = %for.body23.us.i
  call void @__asan_report_store8(i64 %96) #8
  unreachable

103:                                              ; preds = %for.body23.us.i
  store double %div27.us.i, ptr %arrayidx31.us.i, align 8, !tbaa !13
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %45
  br i1 %exitcond.not.i, label %for.cond19.for.cond.cleanup22_crit_edge.us.i, label %for.body23.us.i, !llvm.loop !19

for.cond19.for.cond.cleanup22_crit_edge.us.i:     ; preds = %103, %middle.block
  %indvars.iv.next63.i = add nuw nsw i64 %indvars.iv62.i, 1
  %exitcond67.not.i = icmp eq i64 %indvars.iv.next63.i, %45
  br i1 %exitcond67.not.i, label %for.cond1.preheader.us.i.preheader, label %for.body.us.i, !llvm.loop !20

for.cond1.preheader.us.i.preheader:               ; preds = %for.cond19.for.cond.cleanup22_crit_edge.us.i
  %104 = add nsw i64 %45, -1
  %xtraiter = and i64 %call.i90, 3
  %105 = icmp ult i64 %104, 3
  %unroll_iter = sub nsw i64 %45, %xtraiter
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond1.preheader.us.i

for.cond1.preheader.us.i:                         ; preds = %for.cond1.preheader.us.i.preheader, %224
  %indvars.iv66.i = phi i64 [ %indvars.iv.next67.i, %224 ], [ 0, %for.cond1.preheader.us.i.preheader ]
  %106 = mul nuw nsw i64 %indvars.iv66.i, %45
  %arrayidx9.us.i = getelementptr inbounds double, ptr %call10, i64 %indvars.iv66.i
  %107 = ptrtoint ptr %arrayidx9.us.i to i64
  %108 = lshr i64 %107, 3
  %109 = add i64 %108, 2147450880
  %110 = inttoptr i64 %109 to ptr
  %111 = load i8, ptr %110, align 1
  %112 = icmp ne i8 %111, 0
  br i1 %112, label %113, label %114

113:                                              ; preds = %for.cond1.preheader.us.i
  call void @__asan_report_load8(i64 %107) #8
  unreachable

114:                                              ; preds = %for.cond1.preheader.us.i
  %arrayidx9.promoted.us.i = load double, ptr %arrayidx9.us.i, align 8, !tbaa !13
  br i1 %105, label %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa, label %for.body4.us.i

for.body4.us.i:                                   ; preds = %114, %193
  %indvars.iv.i93 = phi i64 [ %indvars.iv.next.i96.3, %193 ], [ 0, %114 ]
  %115 = phi double [ %195, %193 ], [ %arrayidx9.promoted.us.i, %114 ]
  %niter = phi i64 [ %niter.next.3, %193 ], [ 0, %114 ]
  %116 = add nuw nsw i64 %indvars.iv.i93, %106
  %arrayidx.us.i94 = getelementptr inbounds double, ptr %call7, i64 %116
  %117 = ptrtoint ptr %arrayidx.us.i94 to i64
  %118 = lshr i64 %117, 3
  %119 = add i64 %118, 2147450880
  %120 = inttoptr i64 %119 to ptr
  %121 = load i8, ptr %120, align 1
  %122 = icmp ne i8 %121, 0
  br i1 %122, label %123, label %124

123:                                              ; preds = %for.body4.us.i
  call void @__asan_report_load8(i64 %117) #8
  unreachable

124:                                              ; preds = %for.body4.us.i
  %125 = load double, ptr %arrayidx.us.i94, align 8, !tbaa !13
  %arrayidx6.us.i95 = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.i93
  %126 = ptrtoint ptr %arrayidx6.us.i95 to i64
  %127 = lshr i64 %126, 3
  %128 = add i64 %127, 2147450880
  %129 = inttoptr i64 %128 to ptr
  %130 = load i8, ptr %129, align 1
  %131 = icmp ne i8 %130, 0
  br i1 %131, label %132, label %133

132:                                              ; preds = %124
  call void @__asan_report_load8(i64 %126) #8
  unreachable

133:                                              ; preds = %124
  %134 = load double, ptr %arrayidx6.us.i95, align 8, !tbaa !13
  %135 = tail call double @llvm.fmuladd.f64(double %125, double %134, double %115)
  %indvars.iv.next.i96 = or i64 %indvars.iv.i93, 1
  %136 = add nuw nsw i64 %indvars.iv.next.i96, %106
  %arrayidx.us.i94.1 = getelementptr inbounds double, ptr %call7, i64 %136
  %137 = ptrtoint ptr %arrayidx.us.i94.1 to i64
  %138 = lshr i64 %137, 3
  %139 = add i64 %138, 2147450880
  %140 = inttoptr i64 %139 to ptr
  %141 = load i8, ptr %140, align 1
  %142 = icmp ne i8 %141, 0
  br i1 %142, label %143, label %144

143:                                              ; preds = %133
  call void @__asan_report_load8(i64 %137) #8
  unreachable

144:                                              ; preds = %133
  %145 = load double, ptr %arrayidx.us.i94.1, align 8, !tbaa !13
  %arrayidx6.us.i95.1 = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.next.i96
  %146 = ptrtoint ptr %arrayidx6.us.i95.1 to i64
  %147 = lshr i64 %146, 3
  %148 = add i64 %147, 2147450880
  %149 = inttoptr i64 %148 to ptr
  %150 = load i8, ptr %149, align 1
  %151 = icmp ne i8 %150, 0
  br i1 %151, label %152, label %153

152:                                              ; preds = %144
  call void @__asan_report_load8(i64 %146) #8
  unreachable

153:                                              ; preds = %144
  %154 = load double, ptr %arrayidx6.us.i95.1, align 8, !tbaa !13
  %155 = tail call double @llvm.fmuladd.f64(double %145, double %154, double %135)
  %indvars.iv.next.i96.1 = or i64 %indvars.iv.i93, 2
  %156 = add nuw nsw i64 %indvars.iv.next.i96.1, %106
  %arrayidx.us.i94.2 = getelementptr inbounds double, ptr %call7, i64 %156
  %157 = ptrtoint ptr %arrayidx.us.i94.2 to i64
  %158 = lshr i64 %157, 3
  %159 = add i64 %158, 2147450880
  %160 = inttoptr i64 %159 to ptr
  %161 = load i8, ptr %160, align 1
  %162 = icmp ne i8 %161, 0
  br i1 %162, label %163, label %164

163:                                              ; preds = %153
  call void @__asan_report_load8(i64 %157) #8
  unreachable

164:                                              ; preds = %153
  %165 = load double, ptr %arrayidx.us.i94.2, align 8, !tbaa !13
  %arrayidx6.us.i95.2 = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.next.i96.1
  %166 = ptrtoint ptr %arrayidx6.us.i95.2 to i64
  %167 = lshr i64 %166, 3
  %168 = add i64 %167, 2147450880
  %169 = inttoptr i64 %168 to ptr
  %170 = load i8, ptr %169, align 1
  %171 = icmp ne i8 %170, 0
  br i1 %171, label %172, label %173

172:                                              ; preds = %164
  call void @__asan_report_load8(i64 %166) #8
  unreachable

173:                                              ; preds = %164
  %174 = load double, ptr %arrayidx6.us.i95.2, align 8, !tbaa !13
  %175 = tail call double @llvm.fmuladd.f64(double %165, double %174, double %155)
  %indvars.iv.next.i96.2 = or i64 %indvars.iv.i93, 3
  %176 = add nuw nsw i64 %indvars.iv.next.i96.2, %106
  %arrayidx.us.i94.3 = getelementptr inbounds double, ptr %call7, i64 %176
  %177 = ptrtoint ptr %arrayidx.us.i94.3 to i64
  %178 = lshr i64 %177, 3
  %179 = add i64 %178, 2147450880
  %180 = inttoptr i64 %179 to ptr
  %181 = load i8, ptr %180, align 1
  %182 = icmp ne i8 %181, 0
  br i1 %182, label %183, label %184

183:                                              ; preds = %173
  call void @__asan_report_load8(i64 %177) #8
  unreachable

184:                                              ; preds = %173
  %185 = load double, ptr %arrayidx.us.i94.3, align 8, !tbaa !13
  %arrayidx6.us.i95.3 = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.next.i96.2
  %186 = ptrtoint ptr %arrayidx6.us.i95.3 to i64
  %187 = lshr i64 %186, 3
  %188 = add i64 %187, 2147450880
  %189 = inttoptr i64 %188 to ptr
  %190 = load i8, ptr %189, align 1
  %191 = icmp ne i8 %190, 0
  br i1 %191, label %192, label %193

192:                                              ; preds = %184
  call void @__asan_report_load8(i64 %186) #8
  unreachable

193:                                              ; preds = %184
  %194 = load double, ptr %arrayidx6.us.i95.3, align 8, !tbaa !13
  %195 = tail call double @llvm.fmuladd.f64(double %185, double %194, double %175)
  %indvars.iv.next.i96.3 = add nuw nsw i64 %indvars.iv.i93, 4
  %niter.next.3 = add i64 %niter, 4
  %niter.ncmp.3 = icmp eq i64 %niter.next.3, %unroll_iter
  br i1 %niter.ncmp.3, label %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa, label %for.body4.us.i, !llvm.loop !21

for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa: ; preds = %193, %114
  %.lcssa110.ph = phi double [ undef, %114 ], [ %195, %193 ]
  %indvars.iv.i93.unr = phi i64 [ 0, %114 ], [ %indvars.iv.next.i96.3, %193 ]
  %.unr = phi double [ %arrayidx9.promoted.us.i, %114 ], [ %195, %193 ]
  br i1 %lcmp.mod.not, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i.epil

for.body4.us.i.epil:                              ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa, %214
  %indvars.iv.i93.epil = phi i64 [ %indvars.iv.next.i96.epil, %214 ], [ %indvars.iv.i93.unr, %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa ]
  %196 = phi double [ %216, %214 ], [ %.unr, %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.next, %214 ], [ 0, %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa ]
  %197 = add nuw nsw i64 %indvars.iv.i93.epil, %106
  %arrayidx.us.i94.epil = getelementptr inbounds double, ptr %call7, i64 %197
  %198 = ptrtoint ptr %arrayidx.us.i94.epil to i64
  %199 = lshr i64 %198, 3
  %200 = add i64 %199, 2147450880
  %201 = inttoptr i64 %200 to ptr
  %202 = load i8, ptr %201, align 1
  %203 = icmp ne i8 %202, 0
  br i1 %203, label %204, label %205

204:                                              ; preds = %for.body4.us.i.epil
  call void @__asan_report_load8(i64 %198) #8
  unreachable

205:                                              ; preds = %for.body4.us.i.epil
  %206 = load double, ptr %arrayidx.us.i94.epil, align 8, !tbaa !13
  %arrayidx6.us.i95.epil = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.i93.epil
  %207 = ptrtoint ptr %arrayidx6.us.i95.epil to i64
  %208 = lshr i64 %207, 3
  %209 = add i64 %208, 2147450880
  %210 = inttoptr i64 %209 to ptr
  %211 = load i8, ptr %210, align 1
  %212 = icmp ne i8 %211, 0
  br i1 %212, label %213, label %214

213:                                              ; preds = %205
  call void @__asan_report_load8(i64 %207) #8
  unreachable

214:                                              ; preds = %205
  %215 = load double, ptr %arrayidx6.us.i95.epil, align 8, !tbaa !13
  %216 = tail call double @llvm.fmuladd.f64(double %206, double %215, double %196)
  %indvars.iv.next.i96.epil = add nuw nsw i64 %indvars.iv.i93.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i.epil, !llvm.loop !22

for.cond1.for.cond.cleanup3_crit_edge.us.i:       ; preds = %214, %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa
  %.lcssa110 = phi double [ %.lcssa110.ph, %for.cond1.for.cond.cleanup3_crit_edge.us.i.unr-lcssa ], [ %216, %214 ]
  %217 = ptrtoint ptr %arrayidx9.us.i to i64
  %218 = lshr i64 %217, 3
  %219 = add i64 %218, 2147450880
  %220 = inttoptr i64 %219 to ptr
  %221 = load i8, ptr %220, align 1
  %222 = icmp ne i8 %221, 0
  br i1 %222, label %223, label %224

223:                                              ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i
  call void @__asan_report_store8(i64 %217) #8
  unreachable

224:                                              ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i
  store double %.lcssa110, ptr %arrayidx9.us.i, align 8, !tbaa !13
  %indvars.iv.next67.i = add nuw nsw i64 %indvars.iv66.i, 1
  %exitcond71.not.i = icmp eq i64 %indvars.iv.next67.i, %45
  br i1 %exitcond71.not.i, label %for.cond19.preheader.us.i.preheader, label %for.cond1.preheader.us.i, !llvm.loop !24

for.cond19.preheader.us.i.preheader:              ; preds = %224
  %xtraiter112 = and i64 %call.i90, 1
  %225 = icmp eq i64 %104, 0
  %unroll_iter117 = sub nsw i64 %45, %xtraiter112
  %lcmp.mod115.not = icmp eq i64 %xtraiter112, 0
  br label %for.cond19.preheader.us.i

for.cond19.preheader.us.i:                        ; preds = %for.cond19.preheader.us.i.preheader, %305
  %indvars.iv79.i = phi i64 [ %indvars.iv.next80.i, %305 ], [ 0, %for.cond19.preheader.us.i.preheader ]
  %arrayidx31.us.i98 = getelementptr inbounds double, ptr %call13, i64 %indvars.iv79.i
  %226 = ptrtoint ptr %arrayidx31.us.i98 to i64
  %227 = lshr i64 %226, 3
  %228 = add i64 %227, 2147450880
  %229 = inttoptr i64 %228 to ptr
  %230 = load i8, ptr %229, align 1
  %231 = icmp ne i8 %230, 0
  br i1 %231, label %232, label %233

232:                                              ; preds = %for.cond19.preheader.us.i
  call void @__asan_report_load8(i64 %226) #8
  unreachable

233:                                              ; preds = %for.cond19.preheader.us.i
  %arrayidx31.promoted.us.i = load double, ptr %arrayidx31.us.i98, align 8, !tbaa !13
  br i1 %225, label %for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa, label %for.body22.us.i

for.body22.us.i:                                  ; preds = %233, %274
  %indvars.iv72.i = phi i64 [ %indvars.iv.next73.i.1, %274 ], [ 0, %233 ]
  %234 = phi double [ %276, %274 ], [ %arrayidx31.promoted.us.i, %233 ]
  %niter118 = phi i64 [ %niter118.next.1, %274 ], [ 0, %233 ]
  %235 = mul nuw nsw i64 %indvars.iv72.i, %45
  %236 = add nuw nsw i64 %235, %indvars.iv79.i
  %arrayidx26.us.i = getelementptr inbounds double, ptr %call7, i64 %236
  %237 = ptrtoint ptr %arrayidx26.us.i to i64
  %238 = lshr i64 %237, 3
  %239 = add i64 %238, 2147450880
  %240 = inttoptr i64 %239 to ptr
  %241 = load i8, ptr %240, align 1
  %242 = icmp ne i8 %241, 0
  br i1 %242, label %243, label %244

243:                                              ; preds = %for.body22.us.i
  call void @__asan_report_load8(i64 %237) #8
  unreachable

244:                                              ; preds = %for.body22.us.i
  %245 = load double, ptr %arrayidx26.us.i, align 8, !tbaa !13
  %arrayidx28.us.i = getelementptr inbounds double, ptr %call19, i64 %indvars.iv72.i
  %246 = ptrtoint ptr %arrayidx28.us.i to i64
  %247 = lshr i64 %246, 3
  %248 = add i64 %247, 2147450880
  %249 = inttoptr i64 %248 to ptr
  %250 = load i8, ptr %249, align 1
  %251 = icmp ne i8 %250, 0
  br i1 %251, label %252, label %253

252:                                              ; preds = %244
  call void @__asan_report_load8(i64 %246) #8
  unreachable

253:                                              ; preds = %244
  %254 = load double, ptr %arrayidx28.us.i, align 8, !tbaa !13
  %255 = tail call double @llvm.fmuladd.f64(double %245, double %254, double %234)
  %indvars.iv.next73.i = or i64 %indvars.iv72.i, 1
  %256 = mul nuw nsw i64 %indvars.iv.next73.i, %45
  %257 = add nuw nsw i64 %256, %indvars.iv79.i
  %arrayidx26.us.i.1 = getelementptr inbounds double, ptr %call7, i64 %257
  %258 = ptrtoint ptr %arrayidx26.us.i.1 to i64
  %259 = lshr i64 %258, 3
  %260 = add i64 %259, 2147450880
  %261 = inttoptr i64 %260 to ptr
  %262 = load i8, ptr %261, align 1
  %263 = icmp ne i8 %262, 0
  br i1 %263, label %264, label %265

264:                                              ; preds = %253
  call void @__asan_report_load8(i64 %258) #8
  unreachable

265:                                              ; preds = %253
  %266 = load double, ptr %arrayidx26.us.i.1, align 8, !tbaa !13
  %arrayidx28.us.i.1 = getelementptr inbounds double, ptr %call19, i64 %indvars.iv.next73.i
  %267 = ptrtoint ptr %arrayidx28.us.i.1 to i64
  %268 = lshr i64 %267, 3
  %269 = add i64 %268, 2147450880
  %270 = inttoptr i64 %269 to ptr
  %271 = load i8, ptr %270, align 1
  %272 = icmp ne i8 %271, 0
  br i1 %272, label %273, label %274

273:                                              ; preds = %265
  call void @__asan_report_load8(i64 %267) #8
  unreachable

274:                                              ; preds = %265
  %275 = load double, ptr %arrayidx28.us.i.1, align 8, !tbaa !13
  %276 = tail call double @llvm.fmuladd.f64(double %266, double %275, double %255)
  %indvars.iv.next73.i.1 = add nuw nsw i64 %indvars.iv72.i, 2
  %niter118.next.1 = add i64 %niter118, 2
  %niter118.ncmp.1 = icmp eq i64 %niter118.next.1, %unroll_iter117
  br i1 %niter118.ncmp.1, label %for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa, label %for.body22.us.i, !llvm.loop !25

for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa: ; preds = %274, %233
  %.lcssa.ph = phi double [ undef, %233 ], [ %276, %274 ]
  %indvars.iv72.i.unr = phi i64 [ 0, %233 ], [ %indvars.iv.next73.i.1, %274 ]
  %.unr114 = phi double [ %arrayidx31.promoted.us.i, %233 ], [ %276, %274 ]
  br i1 %lcmp.mod115.not, label %for.cond19.for.cond.cleanup21_crit_edge.us.i, label %for.body22.us.i.epil

for.body22.us.i.epil:                             ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa
  %277 = mul nuw nsw i64 %indvars.iv72.i.unr, %45
  %278 = add nuw nsw i64 %277, %indvars.iv79.i
  %arrayidx26.us.i.epil = getelementptr inbounds double, ptr %call7, i64 %278
  %279 = ptrtoint ptr %arrayidx26.us.i.epil to i64
  %280 = lshr i64 %279, 3
  %281 = add i64 %280, 2147450880
  %282 = inttoptr i64 %281 to ptr
  %283 = load i8, ptr %282, align 1
  %284 = icmp ne i8 %283, 0
  br i1 %284, label %285, label %286

285:                                              ; preds = %for.body22.us.i.epil
  call void @__asan_report_load8(i64 %279) #8
  unreachable

286:                                              ; preds = %for.body22.us.i.epil
  %287 = load double, ptr %arrayidx26.us.i.epil, align 8, !tbaa !13
  %arrayidx28.us.i.epil = getelementptr inbounds double, ptr %call19, i64 %indvars.iv72.i.unr
  %288 = ptrtoint ptr %arrayidx28.us.i.epil to i64
  %289 = lshr i64 %288, 3
  %290 = add i64 %289, 2147450880
  %291 = inttoptr i64 %290 to ptr
  %292 = load i8, ptr %291, align 1
  %293 = icmp ne i8 %292, 0
  br i1 %293, label %294, label %295

294:                                              ; preds = %286
  call void @__asan_report_load8(i64 %288) #8
  unreachable

295:                                              ; preds = %286
  %296 = load double, ptr %arrayidx28.us.i.epil, align 8, !tbaa !13
  %297 = tail call double @llvm.fmuladd.f64(double %287, double %296, double %.unr114)
  br label %for.cond19.for.cond.cleanup21_crit_edge.us.i

for.cond19.for.cond.cleanup21_crit_edge.us.i:     ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa, %295
  %.lcssa = phi double [ %.lcssa.ph, %for.cond19.for.cond.cleanup21_crit_edge.us.i.unr-lcssa ], [ %297, %295 ]
  %298 = ptrtoint ptr %arrayidx31.us.i98 to i64
  %299 = lshr i64 %298, 3
  %300 = add i64 %299, 2147450880
  %301 = inttoptr i64 %300 to ptr
  %302 = load i8, ptr %301, align 1
  %303 = icmp ne i8 %302, 0
  br i1 %303, label %304, label %305

304:                                              ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.i
  call void @__asan_report_store8(i64 %298) #8
  unreachable

305:                                              ; preds = %for.cond19.for.cond.cleanup21_crit_edge.us.i
  store double %.lcssa, ptr %arrayidx31.us.i98, align 8, !tbaa !13
  %indvars.iv.next80.i = add nuw nsw i64 %indvars.iv79.i, 1
  %exitcond83.not.i = icmp eq i64 %indvars.iv.next80.i, %45
  br i1 %exitcond83.not.i, label %kernel_mvt.exit, label %for.cond19.preheader.us.i, !llvm.loop !26

kernel_mvt.exit:                                  ; preds = %305
  %306 = and i64 %call.i, 4294967295
  %cmp30 = icmp eq i64 %306, 1
  br i1 %cmp30, label %if.then32, label %if.else

kernel_mvt.exit.thread:                           ; preds = %if.end29
  %307 = and i64 %call.i, 4294967295
  %cmp30105 = icmp eq i64 %307, 1
  br i1 %cmp30105, label %print_array.exit, label %if.end42

if.then32:                                        ; preds = %kernel_mvt.exit
  br i1 %cmp58.i, label %for.body.preheader.i, label %print_array.exit

for.body.preheader.i:                             ; preds = %if.then32
  %wide.trip.count.i = and i64 %call.i90, 4294967295
  br label %for.body.i

for.body.i:                                       ; preds = %for.inc.i, %for.body.preheader.i
  %indvars.iv.i99 = phi i64 [ 0, %for.body.preheader.i ], [ %indvars.iv.next.i101, %for.inc.i ]
  %308 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %309 = icmp ne i8 %308, 0
  br i1 %309, label %310, label %311

310:                                              ; preds = %for.body.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

311:                                              ; preds = %for.body.i
  %312 = load ptr, ptr @stderr, align 8, !tbaa !9
  %arrayidx.i = getelementptr inbounds double, ptr %call10, i64 %indvars.iv.i99
  %313 = ptrtoint ptr %arrayidx.i to i64
  %314 = lshr i64 %313, 3
  %315 = add i64 %314, 2147450880
  %316 = inttoptr i64 %315 to ptr
  %317 = load i8, ptr %316, align 1
  %318 = icmp ne i8 %317, 0
  br i1 %318, label %319, label %320

319:                                              ; preds = %311
  call void @__asan_report_load8(i64 %313) #8
  unreachable

320:                                              ; preds = %311
  %321 = load double, ptr %arrayidx.i, align 8, !tbaa !13
  %arrayidx2.i = getelementptr inbounds double, ptr %call13, i64 %indvars.iv.i99
  %322 = ptrtoint ptr %arrayidx2.i to i64
  %323 = lshr i64 %322, 3
  %324 = add i64 %323, 2147450880
  %325 = inttoptr i64 %324 to ptr
  %326 = load i8, ptr %325, align 1
  %327 = icmp ne i8 %326, 0
  br i1 %327, label %328, label %329

328:                                              ; preds = %320
  call void @__asan_report_load8(i64 %322) #8
  unreachable

329:                                              ; preds = %320
  %330 = load double, ptr %arrayidx2.i, align 8, !tbaa !13
  %call.i100 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %312, ptr noundef nonnull @.str.3, double noundef %321, double noundef %330) #9
  %331 = trunc i64 %indvars.iv.i99 to i32
  %rem.i = urem i32 %331, 20
  %cmp3.i = icmp eq i32 %rem.i, 0
  br i1 %cmp3.i, label %if.then.i, label %for.inc.i

if.then.i:                                        ; preds = %329
  %332 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %333 = icmp ne i8 %332, 0
  br i1 %333, label %334, label %335

334:                                              ; preds = %if.then.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

335:                                              ; preds = %if.then.i
  %336 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc10.i = tail call i32 @fputc(i32 10, ptr %336)
  br label %for.inc.i

for.inc.i:                                        ; preds = %335, %329
  %indvars.iv.next.i101 = add nuw nsw i64 %indvars.iv.i99, 1
  %exitcond.not.i102 = icmp eq i64 %indvars.iv.next.i101, %wide.trip.count.i
  br i1 %exitcond.not.i102, label %print_array.exit, label %for.body.i, !llvm.loop !27

print_array.exit:                                 ; preds = %for.inc.i, %kernel_mvt.exit.thread, %if.then32
  %337 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %338 = icmp ne i8 %337, 0
  br i1 %338, label %339, label %340

339:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

340:                                              ; preds = %print_array.exit
  %341 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc.i = tail call i32 @fputc(i32 10, ptr %341)
  br label %if.end42

if.else:                                          ; preds = %kernel_mvt.exit
  br i1 %cmp58.i, label %if.then35, label %if.end42

if.then35:                                        ; preds = %if.else
  %342 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %343 = icmp ne i8 %342, 0
  br i1 %343, label %344, label %345

344:                                              ; preds = %if.then35
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #8
  unreachable

345:                                              ; preds = %if.then35
  %346 = load ptr, ptr @stderr, align 8, !tbaa !9
  %div86 = lshr i64 %call.i90, 1
  %idxprom = and i64 %div86, 2147483647
  %arrayidx36 = getelementptr inbounds double, ptr %call10, i64 %idxprom
  %347 = ptrtoint ptr %arrayidx36 to i64
  %348 = lshr i64 %347, 3
  %349 = add i64 %348, 2147450880
  %350 = inttoptr i64 %349 to ptr
  %351 = load i8, ptr %350, align 1
  %352 = icmp ne i8 %351, 0
  br i1 %352, label %353, label %354

353:                                              ; preds = %345
  call void @__asan_report_load8(i64 %347) #8
  unreachable

354:                                              ; preds = %345
  %355 = load double, ptr %arrayidx36, align 8, !tbaa !13
  %arrayidx39 = getelementptr inbounds double, ptr %call13, i64 %idxprom
  %356 = ptrtoint ptr %arrayidx39 to i64
  %357 = lshr i64 %356, 3
  %358 = add i64 %357, 2147450880
  %359 = inttoptr i64 %358 to ptr
  %360 = load i8, ptr %359, align 1
  %361 = icmp ne i8 %360, 0
  br i1 %361, label %362, label %363

362:                                              ; preds = %354
  call void @__asan_report_load8(i64 %356) #8
  unreachable

363:                                              ; preds = %354
  %364 = load double, ptr %arrayidx39, align 8, !tbaa !13
  %call40 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %346, ptr noundef nonnull @.str.2, double noundef %355, double noundef %364) #9
  br label %if.end42

if.end42:                                         ; preds = %kernel_mvt.exit.thread, %if.else, %363, %340
  tail call void @free(ptr noundef %call7) #10
  tail call void @free(ptr noundef %call10) #10
  tail call void @free(ptr noundef nonnull %call13) #10
  tail call void @free(ptr noundef %call16) #10
  tail call void @free(ptr noundef %call19) #10
  br label %return

return:                                           ; preds = %42, %if.end42, %12
  %retval.1 = phi i32 [ 1, %12 ], [ 0, %if.end42 ], [ 1, %42 ]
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
!21 = distinct !{!21, !16}
!22 = distinct !{!22, !23}
!23 = !{!"llvm.loop.unroll.disable"}
!24 = distinct !{!24, !16}
!25 = distinct !{!25, !16}
!26 = distinct !{!26, !16}
!27 = distinct !{!27, !16}
