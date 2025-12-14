; ModuleID = '/workspace/examples/gemver.c'
source_filename = "/workspace/examples/gemver.c"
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
@.str.2 = internal constant { [11 x i8], [21 x i8] } { [11 x i8] c"Check: %f\0A\00", [21 x i8] zeroinitializer }, comdat($.str.2.21576b91ab9b15712202e1b4a494877f), align 32
@.str.3 = internal constant { [8 x i8], [24 x i8] } { [8 x i8] c"%0.6lf \00", [24 x i8] zeroinitializer }, comdat($.str.3.21576b91ab9b15712202e1b4a494877f), align 32
@___asan_gen_ = private constant [29 x i8] c"/workspace/examples/gemver.c\00", align 1
@___asan_gen_.5 = private unnamed_addr constant [5 x i8] c".str\00", align 1
@___asan_gen_.6 = private unnamed_addr constant [7 x i8] c".str.1\00", align 1
@___asan_gen_.7 = private unnamed_addr constant [7 x i8] c".str.2\00", align 1
@___asan_gen_.8 = private unnamed_addr constant [7 x i8] c".str.3\00", align 1
@__asan_global_.str = private global { i64, i64, i64, i64, i64, i64, i64, i64 } { i64 ptrtoint (ptr @0 to i64), i64 23, i64 64, i64 ptrtoint (ptr @___asan_gen_.5 to i64), i64 ptrtoint (ptr @___asan_gen_ to i64), i64 0, i64 0, i64 -1 }, section "asan_globals", comdat($.str.21576b91ab9b15712202e1b4a494877f), !associated !0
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

@0 = private alias { [23 x i8], [41 x i8] }, ptr @.str
@1 = private alias { [19 x i8], [45 x i8] }, ptr @.str.1
@2 = private alias { [11 x i8], [21 x i8] }, ptr @.str.2
@3 = private alias { [8 x i8], [24 x i8] }, ptr @.str.3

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
  %call.i134 = tail call i64 @strtol(ptr nocapture noundef nonnull %31, ptr noundef null, i32 noundef 10) #11
  %conv.i135 = trunc i64 %call.i134 to i32
  %sext = shl i64 %call.i134, 32
  %conv = ashr exact i64 %sext, 32
  %mul = ashr exact i64 %sext, 29
  %mul6 = mul i64 %mul, %conv
  %call7 = tail call noalias ptr @malloc(i64 noundef %mul6) #12
  %call10 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call13 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call16 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call19 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call22 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call25 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call28 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %call31 = tail call noalias ptr @malloc(i64 noundef %mul) #12
  %32 = insertelement <8 x ptr> poison, ptr %call10, i64 0
  %33 = insertelement <8 x ptr> %32, ptr %call7, i64 1
  %34 = insertelement <8 x ptr> %33, ptr %call13, i64 2
  %35 = insertelement <8 x ptr> %34, ptr %call16, i64 3
  %36 = insertelement <8 x ptr> %35, ptr %call19, i64 4
  %37 = insertelement <8 x ptr> %36, ptr %call22, i64 5
  %38 = insertelement <8 x ptr> %37, ptr %call25, i64 6
  %39 = insertelement <8 x ptr> %38, ptr %call28, i64 7
  %40 = icmp eq <8 x ptr> %39, zeroinitializer
  %tobool46.not = icmp eq ptr %call31, null
  %41 = bitcast <8 x i1> %40 to i8
  %42 = icmp ne i8 %41, 0
  %op.rdx = or i1 %42, %tobool46.not
  br i1 %op.rdx, label %if.then47, label %if.end49

if.then47:                                        ; preds = %30
  %43 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %44 = icmp ne i8 %43, 0
  br i1 %44, label %45, label %46

45:                                               ; preds = %if.then47
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

46:                                               ; preds = %if.then47
  %47 = load ptr, ptr @stderr, align 8, !tbaa !9
  %48 = tail call i64 @fwrite(ptr nonnull @.str.1, i64 18, i64 1, ptr %47) #10
  tail call void @free(ptr noundef %call7) #11
  tail call void @free(ptr noundef %call10) #11
  tail call void @free(ptr noundef %call13) #11
  tail call void @free(ptr noundef %call16) #11
  tail call void @free(ptr noundef %call19) #11
  tail call void @free(ptr noundef %call22) #11
  tail call void @free(ptr noundef %call25) #11
  tail call void @free(ptr noundef %call28) #11
  tail call void @free(ptr noundef %call31) #11
  br label %return

if.end49:                                         ; preds = %30
  %cmp77.i = icmp sgt i32 %conv.i135, 0
  br i1 %cmp77.i, label %for.body.lr.ph.i, label %kernel_gemver.exit.thread

for.body.lr.ph.i:                                 ; preds = %if.end49
  %conv6.i = sitofp i32 %conv.i135 to double
  %49 = and i64 %call.i134, 4294967295
  %50 = shl nuw nsw i64 %49, 3
  %51 = call ptr @__asan_memset(ptr %call25, i32 0, i64 %50)
  %52 = call ptr @__asan_memset(ptr %call22, i32 0, i64 %50)
  %min.iters.check = icmp ult i64 %49, 2
  %n.mod.vf = and i64 %call.i134, 1
  %n.vec = sub nsw i64 %49, %n.mod.vf
  %broadcast.splatinsert150 = insertelement <2 x double> poison, double %conv6.i, i64 0
  %broadcast.splat151 = shufflevector <2 x double> %broadcast.splatinsert150, <2 x double> poison, <2 x i32> zeroinitializer
  %cmp.n = icmp eq i64 %n.mod.vf, 0
  br label %for.body.us.i

for.body.us.i:                                    ; preds = %for.cond32.for.cond.loopexit_crit_edge.us.i, %for.body.lr.ph.i
  %indvars.iv82.i = phi i64 [ %indvars.iv.next83.i, %for.cond32.for.cond.loopexit_crit_edge.us.i ], [ 0, %for.body.lr.ph.i ]
  %53 = trunc i64 %indvars.iv82.i to i32
  %conv.us.i = sitofp i32 %53 to double
  %arrayidx.us.i = getelementptr inbounds double, ptr %call10, i64 %indvars.iv82.i
  %54 = ptrtoint ptr %arrayidx.us.i to i64
  %55 = lshr i64 %54, 3
  %56 = add i64 %55, 2147450880
  %57 = inttoptr i64 %56 to ptr
  %58 = load i8, ptr %57, align 1
  %59 = icmp ne i8 %58, 0
  br i1 %59, label %60, label %61

60:                                               ; preds = %for.body.us.i
  call void @__asan_report_store8(i64 %54) #9
  unreachable

61:                                               ; preds = %for.body.us.i
  store double %conv.us.i, ptr %arrayidx.us.i, align 8, !tbaa !13
  %indvars.iv.next83.i = add nuw nsw i64 %indvars.iv82.i, 1
  %62 = trunc i64 %indvars.iv.next83.i to i32
  %div.us.i = sdiv i32 %62, %conv.i135
  %conv1.us.i = sitofp i32 %div.us.i to double
  %arrayidx3.us.i = getelementptr inbounds double, ptr %call13, i64 %indvars.iv82.i
  %63 = ptrtoint ptr %arrayidx3.us.i to i64
  %64 = lshr i64 %63, 3
  %65 = add i64 %64, 2147450880
  %66 = inttoptr i64 %65 to ptr
  %67 = load i8, ptr %66, align 1
  %68 = icmp ne i8 %67, 0
  br i1 %68, label %69, label %70

69:                                               ; preds = %61
  call void @__asan_report_store8(i64 %63) #9
  unreachable

70:                                               ; preds = %61
  store double %conv1.us.i, ptr %arrayidx3.us.i, align 8, !tbaa !13
  %conv5.us.i = sitofp i32 %62 to double
  %div7.us.i = fdiv double %conv5.us.i, %conv6.i
  %arrayidx9.us.i = getelementptr inbounds double, ptr %call16, i64 %indvars.iv82.i
  %71 = ptrtoint ptr %arrayidx9.us.i to i64
  %72 = lshr i64 %71, 3
  %73 = add i64 %72, 2147450880
  %74 = inttoptr i64 %73 to ptr
  %75 = load i8, ptr %74, align 1
  %76 = icmp ne i8 %75, 0
  br i1 %76, label %77, label %78

77:                                               ; preds = %70
  call void @__asan_report_store8(i64 %71) #9
  unreachable

78:                                               ; preds = %70
  store double %div7.us.i, ptr %arrayidx9.us.i, align 8, !tbaa !13
  %arrayidx15.us.i = getelementptr inbounds double, ptr %call19, i64 %indvars.iv82.i
  %79 = ptrtoint ptr %arrayidx15.us.i to i64
  %80 = lshr i64 %79, 3
  %81 = add i64 %80, 2147450880
  %82 = inttoptr i64 %81 to ptr
  %83 = load i8, ptr %82, align 1
  %84 = icmp ne i8 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %78
  call void @__asan_report_store8(i64 %79) #9
  unreachable

86:                                               ; preds = %78
  store double %div7.us.i, ptr %arrayidx15.us.i, align 8, !tbaa !13
  %87 = add i32 %53, 3
  %conv17.us.i = sitofp i32 %87 to double
  %div19.us.i = fdiv double %conv17.us.i, %conv6.i
  %arrayidx21.us.i = getelementptr inbounds double, ptr %call28, i64 %indvars.iv82.i
  %88 = ptrtoint ptr %arrayidx21.us.i to i64
  %89 = lshr i64 %88, 3
  %90 = add i64 %89, 2147450880
  %91 = inttoptr i64 %90 to ptr
  %92 = load i8, ptr %91, align 1
  %93 = icmp ne i8 %92, 0
  br i1 %93, label %94, label %95

94:                                               ; preds = %86
  call void @__asan_report_store8(i64 %88) #9
  unreachable

95:                                               ; preds = %86
  store double %div19.us.i, ptr %arrayidx21.us.i, align 8, !tbaa !13
  %96 = add i32 %53, 4
  %conv23.us.i = sitofp i32 %96 to double
  %div25.us.i = fdiv double %conv23.us.i, %conv6.i
  %arrayidx27.us.i = getelementptr inbounds double, ptr %call31, i64 %indvars.iv82.i
  %97 = ptrtoint ptr %arrayidx27.us.i to i64
  %98 = lshr i64 %97, 3
  %99 = add i64 %98, 2147450880
  %100 = inttoptr i64 %99 to ptr
  %101 = load i8, ptr %100, align 1
  %102 = icmp ne i8 %101, 0
  br i1 %102, label %103, label %104

103:                                              ; preds = %95
  call void @__asan_report_store8(i64 %97) #9
  unreachable

104:                                              ; preds = %95
  store double %div25.us.i, ptr %arrayidx27.us.i, align 8, !tbaa !13
  %105 = mul nuw nsw i64 %indvars.iv82.i, %49
  br i1 %min.iters.check, label %for.body36.us.i.preheader, label %vector.ph

vector.ph:                                        ; preds = %104
  %broadcast.splatinsert = insertelement <2 x i64> poison, i64 %indvars.iv82.i, i64 0
  %broadcast.splat = shufflevector <2 x i64> %broadcast.splatinsert, <2 x i64> poison, <2 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %119, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %119 ]
  %vec.ind = phi <2 x i64> [ <i64 0, i64 1>, %vector.ph ], [ %vec.ind.next, %119 ]
  %106 = mul nuw nsw <2 x i64> %vec.ind, %broadcast.splat
  %107 = trunc <2 x i64> %106 to <2 x i32>
  %108 = sitofp <2 x i32> %107 to <2 x double>
  %109 = fdiv <2 x double> %108, %broadcast.splat151
  %110 = add nuw nsw i64 %index, %105
  %111 = getelementptr inbounds double, ptr %call7, i64 %110
  %112 = ptrtoint ptr %111 to i64
  %113 = lshr i64 %112, 3
  %114 = add i64 %113, 2147450880
  %115 = inttoptr i64 %114 to ptr
  %116 = load i16, ptr %115, align 1
  %117 = icmp ne i16 %116, 0
  br i1 %117, label %118, label %119

118:                                              ; preds = %vector.body
  call void @__asan_report_store16(i64 %112) #9
  unreachable

119:                                              ; preds = %vector.body
  store <2 x double> %109, ptr %111, align 8, !tbaa !13
  %index.next = add nuw i64 %index, 2
  %vec.ind.next = add <2 x i64> %vec.ind, <i64 2, i64 2>
  %120 = icmp eq i64 %index.next, %n.vec
  br i1 %120, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %119
  br i1 %cmp.n, label %for.cond32.for.cond.loopexit_crit_edge.us.i, label %for.body36.us.i.preheader

for.body36.us.i.preheader:                        ; preds = %104, %middle.block
  %indvars.iv.i.ph = phi i64 [ 0, %104 ], [ %n.vec, %middle.block ]
  br label %for.body36.us.i

for.body36.us.i:                                  ; preds = %for.body36.us.i.preheader, %131
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %131 ], [ %indvars.iv.i.ph, %for.body36.us.i.preheader ]
  %121 = mul nuw nsw i64 %indvars.iv.i, %indvars.iv82.i
  %122 = trunc i64 %121 to i32
  %conv37.us.i = sitofp i32 %122 to double
  %div39.us.i = fdiv double %conv37.us.i, %conv6.i
  %123 = add nuw nsw i64 %indvars.iv.i, %105
  %arrayidx43.us.i = getelementptr inbounds double, ptr %call7, i64 %123
  %124 = ptrtoint ptr %arrayidx43.us.i to i64
  %125 = lshr i64 %124, 3
  %126 = add i64 %125, 2147450880
  %127 = inttoptr i64 %126 to ptr
  %128 = load i8, ptr %127, align 1
  %129 = icmp ne i8 %128, 0
  br i1 %129, label %130, label %131

130:                                              ; preds = %for.body36.us.i
  call void @__asan_report_store8(i64 %124) #9
  unreachable

131:                                              ; preds = %for.body36.us.i
  store double %div39.us.i, ptr %arrayidx43.us.i, align 8, !tbaa !13
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1
  %exitcond.not.i = icmp eq i64 %indvars.iv.next.i, %49
  br i1 %exitcond.not.i, label %for.cond32.for.cond.loopexit_crit_edge.us.i, label %for.body36.us.i, !llvm.loop !19

for.cond32.for.cond.loopexit_crit_edge.us.i:      ; preds = %131, %middle.block
  %exitcond89.not.i = icmp eq i64 %indvars.iv.next83.i, %49
  br i1 %exitcond89.not.i, label %for.cond1.preheader.us.i.preheader, label %for.body.us.i, !llvm.loop !20

for.cond1.preheader.us.i.preheader:               ; preds = %for.cond32.for.cond.loopexit_crit_edge.us.i
  %min.iters.check154 = icmp ult i64 %49, 4
  %n.mod.vf156 = and i64 %call.i134, 3
  %n.vec157 = sub nsw i64 %49, %n.mod.vf156
  %cmp.n159 = icmp eq i64 %n.mod.vf156, 0
  br label %for.cond1.preheader.us.i

for.cond1.preheader.us.i:                         ; preds = %for.cond1.preheader.us.i.preheader, %for.cond1.for.cond.cleanup3_crit_edge.us.i
  %indvars.iv135.i = phi i64 [ %indvars.iv.next136.i, %for.cond1.for.cond.cleanup3_crit_edge.us.i ], [ 0, %for.cond1.preheader.us.i.preheader ]
  %arrayidx.us.i136 = getelementptr inbounds double, ptr %call10, i64 %indvars.iv135.i
  %arrayidx8.us.i = getelementptr inbounds double, ptr %call13, i64 %indvars.iv135.i
  %132 = mul nuw nsw i64 %indvars.iv135.i, %49
  %133 = ptrtoint ptr %arrayidx.us.i136 to i64
  %134 = lshr i64 %133, 3
  %135 = add i64 %134, 2147450880
  %136 = inttoptr i64 %135 to ptr
  %137 = load i8, ptr %136, align 1
  %138 = icmp ne i8 %137, 0
  br i1 %138, label %139, label %140

139:                                              ; preds = %for.cond1.preheader.us.i
  call void @__asan_report_load8(i64 %133) #9
  unreachable

140:                                              ; preds = %for.cond1.preheader.us.i
  %141 = load double, ptr %arrayidx.us.i136, align 8, !tbaa !13
  %142 = ptrtoint ptr %arrayidx8.us.i to i64
  %143 = lshr i64 %142, 3
  %144 = add i64 %143, 2147450880
  %145 = inttoptr i64 %144 to ptr
  %146 = load i8, ptr %145, align 1
  %147 = icmp ne i8 %146, 0
  br i1 %147, label %148, label %149

148:                                              ; preds = %140
  call void @__asan_report_load8(i64 %142) #9
  unreachable

149:                                              ; preds = %140
  %150 = load double, ptr %arrayidx8.us.i, align 8, !tbaa !13
  br i1 %min.iters.check154, label %for.body4.us.i.preheader, label %vector.ph155

vector.ph155:                                     ; preds = %149
  %broadcast.splatinsert165 = insertelement <2 x double> poison, double %150, i64 0
  %broadcast.splat166 = shufflevector <2 x double> %broadcast.splatinsert165, <2 x double> poison, <2 x i32> zeroinitializer
  %broadcast.splatinsert167 = insertelement <2 x double> poison, double %150, i64 0
  %broadcast.splat168 = shufflevector <2 x double> %broadcast.splatinsert167, <2 x double> poison, <2 x i32> zeroinitializer
  %broadcast.splatinsert169 = insertelement <2 x double> poison, double %141, i64 0
  %broadcast.splat170 = shufflevector <2 x double> %broadcast.splatinsert169, <2 x double> poison, <2 x i32> zeroinitializer
  %broadcast.splatinsert171 = insertelement <2 x double> poison, double %141, i64 0
  %broadcast.splat172 = shufflevector <2 x double> %broadcast.splatinsert171, <2 x double> poison, <2 x i32> zeroinitializer
  br label %vector.body160

vector.body160:                                   ; preds = %209, %vector.ph155
  %index161 = phi i64 [ 0, %vector.ph155 ], [ %index.next175, %209 ]
  %151 = getelementptr inbounds double, ptr %call16, i64 %index161
  %152 = ptrtoint ptr %151 to i64
  %153 = lshr i64 %152, 3
  %154 = add i64 %153, 2147450880
  %155 = inttoptr i64 %154 to ptr
  %156 = load i16, ptr %155, align 1
  %157 = icmp ne i16 %156, 0
  br i1 %157, label %158, label %159

158:                                              ; preds = %vector.body160
  call void @__asan_report_load16(i64 %152) #9
  unreachable

159:                                              ; preds = %vector.body160
  %wide.load = load <2 x double>, ptr %151, align 8, !tbaa !13
  %160 = getelementptr inbounds double, ptr %151, i64 2
  %161 = ptrtoint ptr %160 to i64
  %162 = lshr i64 %161, 3
  %163 = add i64 %162, 2147450880
  %164 = inttoptr i64 %163 to ptr
  %165 = load i16, ptr %164, align 1
  %166 = icmp ne i16 %165, 0
  br i1 %166, label %167, label %168

167:                                              ; preds = %159
  call void @__asan_report_load16(i64 %161) #9
  unreachable

168:                                              ; preds = %159
  %wide.load162 = load <2 x double>, ptr %160, align 8, !tbaa !13
  %169 = getelementptr inbounds double, ptr %call19, i64 %index161
  %170 = ptrtoint ptr %169 to i64
  %171 = lshr i64 %170, 3
  %172 = add i64 %171, 2147450880
  %173 = inttoptr i64 %172 to ptr
  %174 = load i16, ptr %173, align 1
  %175 = icmp ne i16 %174, 0
  br i1 %175, label %176, label %177

176:                                              ; preds = %168
  call void @__asan_report_load16(i64 %170) #9
  unreachable

177:                                              ; preds = %168
  %wide.load163 = load <2 x double>, ptr %169, align 8, !tbaa !13
  %178 = getelementptr inbounds double, ptr %169, i64 2
  %179 = ptrtoint ptr %178 to i64
  %180 = lshr i64 %179, 3
  %181 = add i64 %180, 2147450880
  %182 = inttoptr i64 %181 to ptr
  %183 = load i16, ptr %182, align 1
  %184 = icmp ne i16 %183, 0
  br i1 %184, label %185, label %186

185:                                              ; preds = %177
  call void @__asan_report_load16(i64 %179) #9
  unreachable

186:                                              ; preds = %177
  %wide.load164 = load <2 x double>, ptr %178, align 8, !tbaa !13
  %187 = fmul <2 x double> %broadcast.splat166, %wide.load163
  %188 = fmul <2 x double> %broadcast.splat168, %wide.load164
  %189 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %broadcast.splat170, <2 x double> %wide.load, <2 x double> %187)
  %190 = tail call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %broadcast.splat172, <2 x double> %wide.load162, <2 x double> %188)
  %191 = add nuw nsw i64 %index161, %132
  %192 = getelementptr inbounds double, ptr %call7, i64 %191
  %193 = ptrtoint ptr %192 to i64
  %194 = lshr i64 %193, 3
  %195 = add i64 %194, 2147450880
  %196 = inttoptr i64 %195 to ptr
  %197 = load i16, ptr %196, align 1
  %198 = icmp ne i16 %197, 0
  br i1 %198, label %199, label %200

199:                                              ; preds = %186
  call void @__asan_report_load16(i64 %193) #9
  unreachable

200:                                              ; preds = %186
  %wide.load173 = load <2 x double>, ptr %192, align 8, !tbaa !13
  %201 = getelementptr inbounds double, ptr %192, i64 2
  %202 = ptrtoint ptr %201 to i64
  %203 = lshr i64 %202, 3
  %204 = add i64 %203, 2147450880
  %205 = inttoptr i64 %204 to ptr
  %206 = load i16, ptr %205, align 1
  %207 = icmp ne i16 %206, 0
  br i1 %207, label %208, label %209

208:                                              ; preds = %200
  call void @__asan_report_load16(i64 %202) #9
  unreachable

209:                                              ; preds = %200
  %wide.load174 = load <2 x double>, ptr %201, align 8, !tbaa !13
  %210 = fadd <2 x double> %wide.load173, %189
  %211 = fadd <2 x double> %wide.load174, %190
  store <2 x double> %210, ptr %192, align 8, !tbaa !13
  store <2 x double> %211, ptr %201, align 8, !tbaa !13
  %index.next175 = add nuw i64 %index161, 4
  %212 = icmp eq i64 %index.next175, %n.vec157
  br i1 %212, label %middle.block152, label %vector.body160, !llvm.loop !21

middle.block152:                                  ; preds = %209
  br i1 %cmp.n159, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i.preheader

for.body4.us.i.preheader:                         ; preds = %149, %middle.block152
  %indvars.iv.i137.ph = phi i64 [ 0, %149 ], [ %n.vec157, %middle.block152 ]
  br label %for.body4.us.i

for.body4.us.i:                                   ; preds = %for.body4.us.i.preheader, %240
  %indvars.iv.i137 = phi i64 [ %indvars.iv.next.i138, %240 ], [ %indvars.iv.i137.ph, %for.body4.us.i.preheader ]
  %arrayidx6.us.i = getelementptr inbounds double, ptr %call16, i64 %indvars.iv.i137
  %213 = ptrtoint ptr %arrayidx6.us.i to i64
  %214 = lshr i64 %213, 3
  %215 = add i64 %214, 2147450880
  %216 = inttoptr i64 %215 to ptr
  %217 = load i8, ptr %216, align 1
  %218 = icmp ne i8 %217, 0
  br i1 %218, label %219, label %220

219:                                              ; preds = %for.body4.us.i
  call void @__asan_report_load8(i64 %213) #9
  unreachable

220:                                              ; preds = %for.body4.us.i
  %221 = load double, ptr %arrayidx6.us.i, align 8, !tbaa !13
  %arrayidx10.us.i = getelementptr inbounds double, ptr %call19, i64 %indvars.iv.i137
  %222 = ptrtoint ptr %arrayidx10.us.i to i64
  %223 = lshr i64 %222, 3
  %224 = add i64 %223, 2147450880
  %225 = inttoptr i64 %224 to ptr
  %226 = load i8, ptr %225, align 1
  %227 = icmp ne i8 %226, 0
  br i1 %227, label %228, label %229

228:                                              ; preds = %220
  call void @__asan_report_load8(i64 %222) #9
  unreachable

229:                                              ; preds = %220
  %230 = load double, ptr %arrayidx10.us.i, align 8, !tbaa !13
  %mul11.us.i = fmul double %150, %230
  %231 = tail call double @llvm.fmuladd.f64(double %141, double %221, double %mul11.us.i)
  %232 = add nuw nsw i64 %indvars.iv.i137, %132
  %arrayidx13.us.i = getelementptr inbounds double, ptr %call7, i64 %232
  %233 = ptrtoint ptr %arrayidx13.us.i to i64
  %234 = lshr i64 %233, 3
  %235 = add i64 %234, 2147450880
  %236 = inttoptr i64 %235 to ptr
  %237 = load i8, ptr %236, align 1
  %238 = icmp ne i8 %237, 0
  br i1 %238, label %239, label %240

239:                                              ; preds = %229
  call void @__asan_report_load8(i64 %233) #9
  unreachable

240:                                              ; preds = %229
  %241 = load double, ptr %arrayidx13.us.i, align 8, !tbaa !13
  %add14.us.i = fadd double %241, %231
  store double %add14.us.i, ptr %arrayidx13.us.i, align 8, !tbaa !13
  %indvars.iv.next.i138 = add nuw nsw i64 %indvars.iv.i137, 1
  %exitcond.not.i139 = icmp eq i64 %indvars.iv.next.i138, %49
  br i1 %exitcond.not.i139, label %for.cond1.for.cond.cleanup3_crit_edge.us.i, label %for.body4.us.i, !llvm.loop !22

for.cond1.for.cond.cleanup3_crit_edge.us.i:       ; preds = %240, %middle.block152
  %indvars.iv.next136.i = add nuw nsw i64 %indvars.iv135.i, 1
  %exitcond140.not.i = icmp eq i64 %indvars.iv.next136.i, %49
  br i1 %exitcond140.not.i, label %for.cond24.preheader.us.i.preheader, label %for.cond1.preheader.us.i, !llvm.loop !23

for.cond24.preheader.us.i.preheader:              ; preds = %for.cond1.for.cond.cleanup3_crit_edge.us.i
  %242 = add nsw i64 %49, -1
  %xtraiter = and i64 %call.i134, 1
  %243 = icmp eq i64 %242, 0
  %unroll_iter = sub nsw i64 %49, %xtraiter
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond24.preheader.us.i

for.cond24.preheader.us.i:                        ; preds = %for.cond24.preheader.us.i.preheader, %323
  %indvars.iv148.i = phi i64 [ %indvars.iv.next149.i, %323 ], [ 0, %for.cond24.preheader.us.i.preheader ]
  %arrayidx37.us.i = getelementptr inbounds double, ptr %call25, i64 %indvars.iv148.i
  %244 = ptrtoint ptr %arrayidx37.us.i to i64
  %245 = lshr i64 %244, 3
  %246 = add i64 %245, 2147450880
  %247 = inttoptr i64 %246 to ptr
  %248 = load i8, ptr %247, align 1
  %249 = icmp ne i8 %248, 0
  br i1 %249, label %250, label %251

250:                                              ; preds = %for.cond24.preheader.us.i
  call void @__asan_report_load8(i64 %244) #9
  unreachable

251:                                              ; preds = %for.cond24.preheader.us.i
  %arrayidx37.promoted.us.i = load double, ptr %arrayidx37.us.i, align 8, !tbaa !13
  br i1 %243, label %for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa, label %for.body27.us.i

for.body27.us.i:                                  ; preds = %251, %292
  %indvars.iv141.i = phi i64 [ %indvars.iv.next142.i.1, %292 ], [ 0, %251 ]
  %252 = phi double [ %294, %292 ], [ %arrayidx37.promoted.us.i, %251 ]
  %niter = phi i64 [ %niter.next.1, %292 ], [ 0, %251 ]
  %253 = mul nuw nsw i64 %indvars.iv141.i, %49
  %254 = add nuw nsw i64 %253, %indvars.iv148.i
  %arrayidx31.us.i140 = getelementptr inbounds double, ptr %call7, i64 %254
  %255 = ptrtoint ptr %arrayidx31.us.i140 to i64
  %256 = lshr i64 %255, 3
  %257 = add i64 %256, 2147450880
  %258 = inttoptr i64 %257 to ptr
  %259 = load i8, ptr %258, align 1
  %260 = icmp ne i8 %259, 0
  br i1 %260, label %261, label %262

261:                                              ; preds = %for.body27.us.i
  call void @__asan_report_load8(i64 %255) #9
  unreachable

262:                                              ; preds = %for.body27.us.i
  %263 = load double, ptr %arrayidx31.us.i140, align 8, !tbaa !13
  %mul32.us.i = fmul double %263, 1.231300e+04
  %arrayidx34.us.i = getelementptr inbounds double, ptr %call28, i64 %indvars.iv141.i
  %264 = ptrtoint ptr %arrayidx34.us.i to i64
  %265 = lshr i64 %264, 3
  %266 = add i64 %265, 2147450880
  %267 = inttoptr i64 %266 to ptr
  %268 = load i8, ptr %267, align 1
  %269 = icmp ne i8 %268, 0
  br i1 %269, label %270, label %271

270:                                              ; preds = %262
  call void @__asan_report_load8(i64 %264) #9
  unreachable

271:                                              ; preds = %262
  %272 = load double, ptr %arrayidx34.us.i, align 8, !tbaa !13
  %273 = tail call double @llvm.fmuladd.f64(double %mul32.us.i, double %272, double %252)
  %indvars.iv.next142.i = or i64 %indvars.iv141.i, 1
  %274 = mul nuw nsw i64 %indvars.iv.next142.i, %49
  %275 = add nuw nsw i64 %274, %indvars.iv148.i
  %arrayidx31.us.i140.1 = getelementptr inbounds double, ptr %call7, i64 %275
  %276 = ptrtoint ptr %arrayidx31.us.i140.1 to i64
  %277 = lshr i64 %276, 3
  %278 = add i64 %277, 2147450880
  %279 = inttoptr i64 %278 to ptr
  %280 = load i8, ptr %279, align 1
  %281 = icmp ne i8 %280, 0
  br i1 %281, label %282, label %283

282:                                              ; preds = %271
  call void @__asan_report_load8(i64 %276) #9
  unreachable

283:                                              ; preds = %271
  %284 = load double, ptr %arrayidx31.us.i140.1, align 8, !tbaa !13
  %mul32.us.i.1 = fmul double %284, 1.231300e+04
  %arrayidx34.us.i.1 = getelementptr inbounds double, ptr %call28, i64 %indvars.iv.next142.i
  %285 = ptrtoint ptr %arrayidx34.us.i.1 to i64
  %286 = lshr i64 %285, 3
  %287 = add i64 %286, 2147450880
  %288 = inttoptr i64 %287 to ptr
  %289 = load i8, ptr %288, align 1
  %290 = icmp ne i8 %289, 0
  br i1 %290, label %291, label %292

291:                                              ; preds = %283
  call void @__asan_report_load8(i64 %285) #9
  unreachable

292:                                              ; preds = %283
  %293 = load double, ptr %arrayidx34.us.i.1, align 8, !tbaa !13
  %294 = tail call double @llvm.fmuladd.f64(double %mul32.us.i.1, double %293, double %273)
  %indvars.iv.next142.i.1 = add nuw nsw i64 %indvars.iv141.i, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1 = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa, label %for.body27.us.i, !llvm.loop !24

for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa: ; preds = %292, %251
  %.lcssa192.ph = phi double [ undef, %251 ], [ %294, %292 ]
  %indvars.iv141.i.unr = phi i64 [ 0, %251 ], [ %indvars.iv.next142.i.1, %292 ]
  %.unr = phi double [ %arrayidx37.promoted.us.i, %251 ], [ %294, %292 ]
  br i1 %lcmp.mod.not, label %for.cond24.for.cond.cleanup26_crit_edge.us.i, label %for.body27.us.i.epil

for.body27.us.i.epil:                             ; preds = %for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa
  %295 = mul nuw nsw i64 %indvars.iv141.i.unr, %49
  %296 = add nuw nsw i64 %295, %indvars.iv148.i
  %arrayidx31.us.i140.epil = getelementptr inbounds double, ptr %call7, i64 %296
  %297 = ptrtoint ptr %arrayidx31.us.i140.epil to i64
  %298 = lshr i64 %297, 3
  %299 = add i64 %298, 2147450880
  %300 = inttoptr i64 %299 to ptr
  %301 = load i8, ptr %300, align 1
  %302 = icmp ne i8 %301, 0
  br i1 %302, label %303, label %304

303:                                              ; preds = %for.body27.us.i.epil
  call void @__asan_report_load8(i64 %297) #9
  unreachable

304:                                              ; preds = %for.body27.us.i.epil
  %305 = load double, ptr %arrayidx31.us.i140.epil, align 8, !tbaa !13
  %mul32.us.i.epil = fmul double %305, 1.231300e+04
  %arrayidx34.us.i.epil = getelementptr inbounds double, ptr %call28, i64 %indvars.iv141.i.unr
  %306 = ptrtoint ptr %arrayidx34.us.i.epil to i64
  %307 = lshr i64 %306, 3
  %308 = add i64 %307, 2147450880
  %309 = inttoptr i64 %308 to ptr
  %310 = load i8, ptr %309, align 1
  %311 = icmp ne i8 %310, 0
  br i1 %311, label %312, label %313

312:                                              ; preds = %304
  call void @__asan_report_load8(i64 %306) #9
  unreachable

313:                                              ; preds = %304
  %314 = load double, ptr %arrayidx34.us.i.epil, align 8, !tbaa !13
  %315 = tail call double @llvm.fmuladd.f64(double %mul32.us.i.epil, double %314, double %.unr)
  br label %for.cond24.for.cond.cleanup26_crit_edge.us.i

for.cond24.for.cond.cleanup26_crit_edge.us.i:     ; preds = %for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa, %313
  %.lcssa192 = phi double [ %.lcssa192.ph, %for.cond24.for.cond.cleanup26_crit_edge.us.i.unr-lcssa ], [ %315, %313 ]
  %316 = ptrtoint ptr %arrayidx37.us.i to i64
  %317 = lshr i64 %316, 3
  %318 = add i64 %317, 2147450880
  %319 = inttoptr i64 %318 to ptr
  %320 = load i8, ptr %319, align 1
  %321 = icmp ne i8 %320, 0
  br i1 %321, label %322, label %323

322:                                              ; preds = %for.cond24.for.cond.cleanup26_crit_edge.us.i
  call void @__asan_report_store8(i64 %316) #9
  unreachable

323:                                              ; preds = %for.cond24.for.cond.cleanup26_crit_edge.us.i
  store double %.lcssa192, ptr %arrayidx37.us.i, align 8, !tbaa !13
  %indvars.iv.next149.i = add nuw nsw i64 %indvars.iv148.i, 1
  %exitcond152.not.i = icmp eq i64 %indvars.iv.next149.i, %49
  br i1 %exitcond152.not.i, label %for.body48.i.preheader, label %for.cond24.preheader.us.i, !llvm.loop !25

for.body48.i.preheader:                           ; preds = %323
  %min.iters.check178 = icmp ult i64 %49, 4
  br i1 %min.iters.check178, label %for.body48.i.preheader191, label %vector.ph179

vector.ph179:                                     ; preds = %for.body48.i.preheader
  %n.mod.vf180 = and i64 %call.i134, 3
  %n.vec181 = sub nsw i64 %49, %n.mod.vf180
  br label %vector.body184

vector.body184:                                   ; preds = %359, %vector.ph179
  %index185 = phi i64 [ 0, %vector.ph179 ], [ %index.next190, %359 ]
  %324 = getelementptr inbounds double, ptr %call31, i64 %index185
  %325 = ptrtoint ptr %324 to i64
  %326 = lshr i64 %325, 3
  %327 = add i64 %326, 2147450880
  %328 = inttoptr i64 %327 to ptr
  %329 = load i16, ptr %328, align 1
  %330 = icmp ne i16 %329, 0
  br i1 %330, label %331, label %332

331:                                              ; preds = %vector.body184
  call void @__asan_report_load16(i64 %325) #9
  unreachable

332:                                              ; preds = %vector.body184
  %wide.load186 = load <2 x double>, ptr %324, align 8, !tbaa !13
  %333 = getelementptr inbounds double, ptr %324, i64 2
  %334 = ptrtoint ptr %333 to i64
  %335 = lshr i64 %334, 3
  %336 = add i64 %335, 2147450880
  %337 = inttoptr i64 %336 to ptr
  %338 = load i16, ptr %337, align 1
  %339 = icmp ne i16 %338, 0
  br i1 %339, label %340, label %341

340:                                              ; preds = %332
  call void @__asan_report_load16(i64 %334) #9
  unreachable

341:                                              ; preds = %332
  %wide.load187 = load <2 x double>, ptr %333, align 8, !tbaa !13
  %342 = getelementptr inbounds double, ptr %call25, i64 %index185
  %343 = ptrtoint ptr %342 to i64
  %344 = lshr i64 %343, 3
  %345 = add i64 %344, 2147450880
  %346 = inttoptr i64 %345 to ptr
  %347 = load i16, ptr %346, align 1
  %348 = icmp ne i16 %347, 0
  br i1 %348, label %349, label %350

349:                                              ; preds = %341
  call void @__asan_report_load16(i64 %343) #9
  unreachable

350:                                              ; preds = %341
  %wide.load188 = load <2 x double>, ptr %342, align 8, !tbaa !13
  %351 = getelementptr inbounds double, ptr %342, i64 2
  %352 = ptrtoint ptr %351 to i64
  %353 = lshr i64 %352, 3
  %354 = add i64 %353, 2147450880
  %355 = inttoptr i64 %354 to ptr
  %356 = load i16, ptr %355, align 1
  %357 = icmp ne i16 %356, 0
  br i1 %357, label %358, label %359

358:                                              ; preds = %350
  call void @__asan_report_load16(i64 %352) #9
  unreachable

359:                                              ; preds = %350
  %wide.load189 = load <2 x double>, ptr %351, align 8, !tbaa !13
  %360 = fadd <2 x double> %wide.load186, %wide.load188
  %361 = fadd <2 x double> %wide.load187, %wide.load189
  store <2 x double> %360, ptr %342, align 8, !tbaa !13
  store <2 x double> %361, ptr %351, align 8, !tbaa !13
  %index.next190 = add nuw i64 %index185, 4
  %362 = icmp eq i64 %index.next190, %n.vec181
  br i1 %362, label %middle.block176, label %vector.body184, !llvm.loop !26

middle.block176:                                  ; preds = %359
  %cmp.n183 = icmp eq i64 %n.mod.vf180, 0
  br i1 %cmp.n183, label %for.cond63.preheader.us.i.preheader, label %for.body48.i.preheader191

for.body48.i.preheader191:                        ; preds = %for.body48.i.preheader, %middle.block176
  %indvars.iv153.i.ph = phi i64 [ 0, %for.body48.i.preheader ], [ %n.vec181, %middle.block176 ]
  br label %for.body48.i

for.cond63.preheader.us.i.preheader:              ; preds = %458, %middle.block176
  %xtraiter194 = and i64 %call.i134, 1
  %363 = icmp eq i64 %242, 0
  %unroll_iter198 = sub nsw i64 %49, %xtraiter194
  %lcmp.mod196.not = icmp eq i64 %xtraiter194, 0
  br label %for.cond63.preheader.us.i

for.cond63.preheader.us.i:                        ; preds = %for.cond63.preheader.us.i.preheader, %441
  %indvars.iv164.i = phi i64 [ %indvars.iv.next165.i, %441 ], [ 0, %for.cond63.preheader.us.i.preheader ]
  %364 = mul nuw nsw i64 %indvars.iv164.i, %49
  %arrayidx76.us.i = getelementptr inbounds double, ptr %call22, i64 %indvars.iv164.i
  %365 = ptrtoint ptr %arrayidx76.us.i to i64
  %366 = lshr i64 %365, 3
  %367 = add i64 %366, 2147450880
  %368 = inttoptr i64 %367 to ptr
  %369 = load i8, ptr %368, align 1
  %370 = icmp ne i8 %369, 0
  br i1 %370, label %371, label %372

371:                                              ; preds = %for.cond63.preheader.us.i
  call void @__asan_report_load8(i64 %365) #9
  unreachable

372:                                              ; preds = %for.cond63.preheader.us.i
  %arrayidx76.promoted.us.i = load double, ptr %arrayidx76.us.i, align 8, !tbaa !13
  br i1 %363, label %for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa, label %for.body66.us.i

for.body66.us.i:                                  ; preds = %372, %411
  %indvars.iv158.i = phi i64 [ %indvars.iv.next159.i.1, %411 ], [ 0, %372 ]
  %373 = phi double [ %413, %411 ], [ %arrayidx76.promoted.us.i, %372 ]
  %niter199 = phi i64 [ %niter199.next.1, %411 ], [ 0, %372 ]
  %374 = add nuw nsw i64 %indvars.iv158.i, %364
  %arrayidx70.us.i = getelementptr inbounds double, ptr %call7, i64 %374
  %375 = ptrtoint ptr %arrayidx70.us.i to i64
  %376 = lshr i64 %375, 3
  %377 = add i64 %376, 2147450880
  %378 = inttoptr i64 %377 to ptr
  %379 = load i8, ptr %378, align 1
  %380 = icmp ne i8 %379, 0
  br i1 %380, label %381, label %382

381:                                              ; preds = %for.body66.us.i
  call void @__asan_report_load8(i64 %375) #9
  unreachable

382:                                              ; preds = %for.body66.us.i
  %383 = load double, ptr %arrayidx70.us.i, align 8, !tbaa !13
  %mul71.us.i = fmul double %383, 4.353200e+04
  %arrayidx73.us.i = getelementptr inbounds double, ptr %call25, i64 %indvars.iv158.i
  %384 = ptrtoint ptr %arrayidx73.us.i to i64
  %385 = lshr i64 %384, 3
  %386 = add i64 %385, 2147450880
  %387 = inttoptr i64 %386 to ptr
  %388 = load i8, ptr %387, align 1
  %389 = icmp ne i8 %388, 0
  br i1 %389, label %390, label %391

390:                                              ; preds = %382
  call void @__asan_report_load8(i64 %384) #9
  unreachable

391:                                              ; preds = %382
  %392 = load double, ptr %arrayidx73.us.i, align 8, !tbaa !13
  %393 = tail call double @llvm.fmuladd.f64(double %mul71.us.i, double %392, double %373)
  %indvars.iv.next159.i = or i64 %indvars.iv158.i, 1
  %394 = add nuw nsw i64 %indvars.iv.next159.i, %364
  %arrayidx70.us.i.1 = getelementptr inbounds double, ptr %call7, i64 %394
  %395 = ptrtoint ptr %arrayidx70.us.i.1 to i64
  %396 = lshr i64 %395, 3
  %397 = add i64 %396, 2147450880
  %398 = inttoptr i64 %397 to ptr
  %399 = load i8, ptr %398, align 1
  %400 = icmp ne i8 %399, 0
  br i1 %400, label %401, label %402

401:                                              ; preds = %391
  call void @__asan_report_load8(i64 %395) #9
  unreachable

402:                                              ; preds = %391
  %403 = load double, ptr %arrayidx70.us.i.1, align 8, !tbaa !13
  %mul71.us.i.1 = fmul double %403, 4.353200e+04
  %arrayidx73.us.i.1 = getelementptr inbounds double, ptr %call25, i64 %indvars.iv.next159.i
  %404 = ptrtoint ptr %arrayidx73.us.i.1 to i64
  %405 = lshr i64 %404, 3
  %406 = add i64 %405, 2147450880
  %407 = inttoptr i64 %406 to ptr
  %408 = load i8, ptr %407, align 1
  %409 = icmp ne i8 %408, 0
  br i1 %409, label %410, label %411

410:                                              ; preds = %402
  call void @__asan_report_load8(i64 %404) #9
  unreachable

411:                                              ; preds = %402
  %412 = load double, ptr %arrayidx73.us.i.1, align 8, !tbaa !13
  %413 = tail call double @llvm.fmuladd.f64(double %mul71.us.i.1, double %412, double %393)
  %indvars.iv.next159.i.1 = add nuw nsw i64 %indvars.iv158.i, 2
  %niter199.next.1 = add i64 %niter199, 2
  %niter199.ncmp.1 = icmp eq i64 %niter199.next.1, %unroll_iter198
  br i1 %niter199.ncmp.1, label %for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa, label %for.body66.us.i, !llvm.loop !27

for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa: ; preds = %411, %372
  %.lcssa.ph = phi double [ undef, %372 ], [ %413, %411 ]
  %indvars.iv158.i.unr = phi i64 [ 0, %372 ], [ %indvars.iv.next159.i.1, %411 ]
  %.unr195 = phi double [ %arrayidx76.promoted.us.i, %372 ], [ %413, %411 ]
  br i1 %lcmp.mod196.not, label %for.cond63.for.cond.cleanup65_crit_edge.us.i, label %for.body66.us.i.epil

for.body66.us.i.epil:                             ; preds = %for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa
  %414 = add nuw nsw i64 %indvars.iv158.i.unr, %364
  %arrayidx70.us.i.epil = getelementptr inbounds double, ptr %call7, i64 %414
  %415 = ptrtoint ptr %arrayidx70.us.i.epil to i64
  %416 = lshr i64 %415, 3
  %417 = add i64 %416, 2147450880
  %418 = inttoptr i64 %417 to ptr
  %419 = load i8, ptr %418, align 1
  %420 = icmp ne i8 %419, 0
  br i1 %420, label %421, label %422

421:                                              ; preds = %for.body66.us.i.epil
  call void @__asan_report_load8(i64 %415) #9
  unreachable

422:                                              ; preds = %for.body66.us.i.epil
  %423 = load double, ptr %arrayidx70.us.i.epil, align 8, !tbaa !13
  %mul71.us.i.epil = fmul double %423, 4.353200e+04
  %arrayidx73.us.i.epil = getelementptr inbounds double, ptr %call25, i64 %indvars.iv158.i.unr
  %424 = ptrtoint ptr %arrayidx73.us.i.epil to i64
  %425 = lshr i64 %424, 3
  %426 = add i64 %425, 2147450880
  %427 = inttoptr i64 %426 to ptr
  %428 = load i8, ptr %427, align 1
  %429 = icmp ne i8 %428, 0
  br i1 %429, label %430, label %431

430:                                              ; preds = %422
  call void @__asan_report_load8(i64 %424) #9
  unreachable

431:                                              ; preds = %422
  %432 = load double, ptr %arrayidx73.us.i.epil, align 8, !tbaa !13
  %433 = tail call double @llvm.fmuladd.f64(double %mul71.us.i.epil, double %432, double %.unr195)
  br label %for.cond63.for.cond.cleanup65_crit_edge.us.i

for.cond63.for.cond.cleanup65_crit_edge.us.i:     ; preds = %for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa, %431
  %.lcssa = phi double [ %.lcssa.ph, %for.cond63.for.cond.cleanup65_crit_edge.us.i.unr-lcssa ], [ %433, %431 ]
  %434 = ptrtoint ptr %arrayidx76.us.i to i64
  %435 = lshr i64 %434, 3
  %436 = add i64 %435, 2147450880
  %437 = inttoptr i64 %436 to ptr
  %438 = load i8, ptr %437, align 1
  %439 = icmp ne i8 %438, 0
  br i1 %439, label %440, label %441

440:                                              ; preds = %for.cond63.for.cond.cleanup65_crit_edge.us.i
  call void @__asan_report_store8(i64 %434) #9
  unreachable

441:                                              ; preds = %for.cond63.for.cond.cleanup65_crit_edge.us.i
  store double %.lcssa, ptr %arrayidx76.us.i, align 8, !tbaa !13
  %indvars.iv.next165.i = add nuw nsw i64 %indvars.iv164.i, 1
  %exitcond169.not.i = icmp eq i64 %indvars.iv.next165.i, %49
  br i1 %exitcond169.not.i, label %kernel_gemver.exit, label %for.cond63.preheader.us.i, !llvm.loop !28

for.body48.i:                                     ; preds = %for.body48.i.preheader191, %458
  %indvars.iv153.i = phi i64 [ %indvars.iv.next154.i, %458 ], [ %indvars.iv153.i.ph, %for.body48.i.preheader191 ]
  %arrayidx50.i = getelementptr inbounds double, ptr %call31, i64 %indvars.iv153.i
  %442 = ptrtoint ptr %arrayidx50.i to i64
  %443 = lshr i64 %442, 3
  %444 = add i64 %443, 2147450880
  %445 = inttoptr i64 %444 to ptr
  %446 = load i8, ptr %445, align 1
  %447 = icmp ne i8 %446, 0
  br i1 %447, label %448, label %449

448:                                              ; preds = %for.body48.i
  call void @__asan_report_load8(i64 %442) #9
  unreachable

449:                                              ; preds = %for.body48.i
  %450 = load double, ptr %arrayidx50.i, align 8, !tbaa !13
  %arrayidx52.i = getelementptr inbounds double, ptr %call25, i64 %indvars.iv153.i
  %451 = ptrtoint ptr %arrayidx52.i to i64
  %452 = lshr i64 %451, 3
  %453 = add i64 %452, 2147450880
  %454 = inttoptr i64 %453 to ptr
  %455 = load i8, ptr %454, align 1
  %456 = icmp ne i8 %455, 0
  br i1 %456, label %457, label %458

457:                                              ; preds = %449
  call void @__asan_report_load8(i64 %451) #9
  unreachable

458:                                              ; preds = %449
  %459 = load double, ptr %arrayidx52.i, align 8, !tbaa !13
  %add53.i = fadd double %450, %459
  store double %add53.i, ptr %arrayidx52.i, align 8, !tbaa !13
  %indvars.iv.next154.i = add nuw nsw i64 %indvars.iv153.i, 1
  %exitcond157.not.i = icmp eq i64 %indvars.iv.next154.i, %49
  br i1 %exitcond157.not.i, label %for.cond63.preheader.us.i.preheader, label %for.body48.i, !llvm.loop !29

kernel_gemver.exit:                               ; preds = %441
  %460 = and i64 %call.i, 4294967295
  %cmp50 = icmp eq i64 %460, 1
  br i1 %cmp50, label %if.then52, label %if.else

kernel_gemver.exit.thread:                        ; preds = %if.end49
  %461 = and i64 %call.i, 4294967295
  %cmp50147 = icmp eq i64 %461, 1
  br i1 %cmp50147, label %print_array.exit, label %if.end59

if.then52:                                        ; preds = %kernel_gemver.exit
  br i1 %cmp77.i, label %for.body.preheader.i, label %print_array.exit

for.body.preheader.i:                             ; preds = %if.then52
  %wide.trip.count.i = and i64 %call.i134, 4294967295
  br label %for.body.i

for.body.i:                                       ; preds = %for.inc.i, %for.body.preheader.i
  %indvars.iv.i141 = phi i64 [ 0, %for.body.preheader.i ], [ %indvars.iv.next.i143, %for.inc.i ]
  %462 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %463 = icmp ne i8 %462, 0
  br i1 %463, label %464, label %465

464:                                              ; preds = %for.body.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

465:                                              ; preds = %for.body.i
  %466 = load ptr, ptr @stderr, align 8, !tbaa !9
  %arrayidx.i = getelementptr inbounds double, ptr %call22, i64 %indvars.iv.i141
  %467 = ptrtoint ptr %arrayidx.i to i64
  %468 = lshr i64 %467, 3
  %469 = add i64 %468, 2147450880
  %470 = inttoptr i64 %469 to ptr
  %471 = load i8, ptr %470, align 1
  %472 = icmp ne i8 %471, 0
  br i1 %472, label %473, label %474

473:                                              ; preds = %465
  call void @__asan_report_load8(i64 %467) #9
  unreachable

474:                                              ; preds = %465
  %475 = load double, ptr %arrayidx.i, align 8, !tbaa !13
  %call.i142 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %466, ptr noundef nonnull @.str.3, double noundef %475) #10
  %476 = trunc i64 %indvars.iv.i141 to i32
  %rem.i = urem i32 %476, 20
  %cmp1.i = icmp eq i32 %rem.i, 0
  br i1 %cmp1.i, label %if.then.i, label %for.inc.i

if.then.i:                                        ; preds = %474
  %477 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %478 = icmp ne i8 %477, 0
  br i1 %478, label %479, label %480

479:                                              ; preds = %if.then.i
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

480:                                              ; preds = %if.then.i
  %481 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc7.i = tail call i32 @fputc(i32 10, ptr %481)
  br label %for.inc.i

for.inc.i:                                        ; preds = %480, %474
  %indvars.iv.next.i143 = add nuw nsw i64 %indvars.iv.i141, 1
  %exitcond.not.i144 = icmp eq i64 %indvars.iv.next.i143, %wide.trip.count.i
  br i1 %exitcond.not.i144, label %print_array.exit, label %for.body.i, !llvm.loop !30

print_array.exit:                                 ; preds = %for.inc.i, %kernel_gemver.exit.thread, %if.then52
  %482 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %483 = icmp ne i8 %482, 0
  br i1 %483, label %484, label %485

484:                                              ; preds = %print_array.exit
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

485:                                              ; preds = %print_array.exit
  %486 = load ptr, ptr @stderr, align 8, !tbaa !9
  %fputc.i = tail call i32 @fputc(i32 10, ptr %486)
  br label %if.end59

if.else:                                          ; preds = %kernel_gemver.exit
  br i1 %cmp77.i, label %if.then55, label %if.end59

if.then55:                                        ; preds = %if.else
  %487 = load i8, ptr inttoptr (i64 add (i64 lshr (i64 ptrtoint (ptr @stderr to i64), i64 3), i64 2147450880) to ptr), align 1
  %488 = icmp ne i8 %487, 0
  br i1 %488, label %489, label %490

489:                                              ; preds = %if.then55
  call void @__asan_report_load8(i64 ptrtoint (ptr @stderr to i64)) #9
  unreachable

490:                                              ; preds = %if.then55
  %491 = load ptr, ptr @stderr, align 8, !tbaa !9
  %div126 = lshr i64 %call.i134, 1
  %idxprom = and i64 %div126, 2147483647
  %arrayidx56 = getelementptr inbounds double, ptr %call22, i64 %idxprom
  %492 = ptrtoint ptr %arrayidx56 to i64
  %493 = lshr i64 %492, 3
  %494 = add i64 %493, 2147450880
  %495 = inttoptr i64 %494 to ptr
  %496 = load i8, ptr %495, align 1
  %497 = icmp ne i8 %496, 0
  br i1 %497, label %498, label %499

498:                                              ; preds = %490
  call void @__asan_report_load8(i64 %492) #9
  unreachable

499:                                              ; preds = %490
  %500 = load double, ptr %arrayidx56, align 8, !tbaa !13
  %call57 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %491, ptr noundef nonnull @.str.2, double noundef %500) #10
  br label %if.end59

if.end59:                                         ; preds = %kernel_gemver.exit.thread, %if.else, %499, %485
  tail call void @free(ptr noundef %call7) #11
  tail call void @free(ptr noundef %call10) #11
  tail call void @free(ptr noundef %call13) #11
  tail call void @free(ptr noundef %call16) #11
  tail call void @free(ptr noundef %call19) #11
  tail call void @free(ptr noundef nonnull %call22) #11
  tail call void @free(ptr noundef %call25) #11
  tail call void @free(ptr noundef %call28) #11
  tail call void @free(ptr noundef %call31) #11
  br label %return

return:                                           ; preds = %46, %if.end59, %12
  %retval.1 = phi i32 [ 1, %12 ], [ 0, %if.end59 ], [ 1, %46 ]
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
!19 = distinct !{!19, !16, !18, !17}
!20 = distinct !{!20, !16}
!21 = distinct !{!21, !16, !17, !18}
!22 = distinct !{!22, !16, !18, !17}
!23 = distinct !{!23, !16}
!24 = distinct !{!24, !16}
!25 = distinct !{!25, !16}
!26 = distinct !{!26, !16, !17, !18}
!27 = distinct !{!27, !16}
!28 = distinct !{!28, !16}
!29 = distinct !{!29, !16, !18, !17}
!30 = distinct !{!30, !16}
