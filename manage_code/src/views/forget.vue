<template>
	<div>
		<div class="forget_view">
			<el-form :model="forgetForm" class="forget_box">
				<div class="forget_title">基于Django的羽毛球服务管理系统设计与实现{{pageType==1?'找回密码':pageType==2?'输入密保':'重置密码'}}</div>
				<div class="tab_line">
					<div class="line"></div>
					<div class="num_line">
						<div class="line_number" :class="pageType==1?'line_number1':'',pageType>1?'line_number2':''"><div class="number" v-if="pageType<2">1</div><el-icon v-else><Check /></el-icon></div>
						<div class="line_number" :class="pageType==2?'line_number1':'',pageType>2?'line_number2':''"><div class="number" v-if="pageType<3">2</div><el-icon v-else><Check /></el-icon></div>
						<div class="line_number" :class="pageType==3?'line_number1':''"><div class="number">3</div></div>
					</div>
				</div>
			</el-form>
		</div>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
        onMounted,
	} from 'vue';
    import { useRoute } from 'vue-router'
    const route = useRoute()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
    onMounted(()=>{
    })
	const pageType = ref(1)
	const forgetForm = ref({})
	const userForm = ref({})
	//返回登录
	const close = () => {
		context?.$router.push({
			path: "/login"
		});
	}
</script>

<style lang="scss" scoped>
	.forget_view {
        background-image: url("http://clfile.zggen.cn/20240921/47d280dfd5d4499cae6c3df02f3e0b8e.webp")!important;
		// 表单盒子
		.forget_box {
			// 标题
			.forget_title {
			}
			// tab
			// 盒子
			.tab_line{
				padding: 30px 0;
				flex-direction: column;
				display: flex;
				width: 100%;
				align-items: center;
				// 中间线
				.line{
				background: #ccc;
				width: 80%;
				height: 2px;
				}
				// item盒子
				.num_line{
					margin: -20px 0 0;
					display: flex;
					width: 80%;
					justify-content: space-between;
					align-items: center;
					height: 40px;
					// 默认样式
					.line_number{
						border: 4px solid #ddd;
						border-radius: 50%;
						color: #aaa;
						background: #fff;
						display: flex;
						width: 40px;
						font-size: 18px;
						justify-content: center;
						align-items: center;
						height: 40px;
					}
					// 选中样式
					.line_number1{
						color: var(--theme);
						font-size: 22px;
						border-color: var(--theme);
					}
					// 完成样式
					.line_number2{
						color: rgba(0, 170, 0, 1.0);
						border-color: rgba(0, 170, 0, 1.0);
					}
				}
			}
			// item
			.list_item {
				// label
				.item_label {
				}
				// 输入框
				:deep(.list_inp) {
				}
				//下拉框样式
				:deep(.list_sel) {
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
						}
					}
				}
			}
			// 按钮盒子
			.list_btn {
				// 获取密保
				:deep(.el-button--success) {
				}
				// 获取密保悬浮
				:deep(.el-button--success:hover) {
				}
				// 确认密保
				:deep(.el-button--primary) {
				}
				// 确认密保悬浮
				:deep(.el-button--primary:hover) {
				}
				// 重置密码
				:deep(.el-button--warning) {
				}
				// 重置密码悬浮
				:deep(.el-button--warning:hover) {
				}
				.r-login {
				}
			}
		}
	}

	
</style>
<style>
.forget_view {
    min-height: 100vh;
    position: relative;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    background-image: url(http://clfile.zggen.cn/20240724/b0645dd6c97b41a799e314b57fba5f08.png);
    background-position: center center;
    background-size: 100% 100% !important;
    background-repeat: no-repeat;
    background-attachment: fixed;
    background-origin: initial;
    background-clip: initial;
    background-color: initial;
}


.forget_view .forget_box{
    margin: 15vh 0;
    background: #FFFFFF;
    border-radius: 0px 0px 0px 0px;
    border: 5px solid var(--theme);
    position: relative;
    padding: 50px 80px 30px;
    width: 630px;
}


.forget_view .forget_title{
   width: 100%;
   float: left;
   line-height: 46px;
   font-size:24px;
   font-weight: 600;
   letter-spacing: 2px;
   color:var(--theme);
   position: relative;
   margin-bottom:20px;
}


.forget_view .list_item{  display: flex; align-items: center;  width: 100%; justify-content: flex-start; margin: 10px 0px;  }
.forget_view .list_item .item_label { margin-right:10px; white-space: nowrap;  font-size: 16px; }
.forget_view .list_item .item_label i {  font-size:24px; color:#999;  }
.forget_view .list_item .list_inp{ width:100%; border:none; border-bottom:1px solid #ddd; height:40px; line-height:40px; font-size: 16px;  }
.forget_view .list_item .el-select{  width:100%; border-bottom:1px solid #ddd; height:40px; line-height:40px; font-size: 16px;  color:#999;  }
.forget_view .list_item .el-select .el-input__inner{ font-size: 16px;  color:#999;  }

.forget_view .list_type{ margin-bottom:20px;  }


.forget_view .list_btn{  text-align:center;  }

.forget_view .list_btn .get_btn{ width: 100%; height: 50px; line-height: 46px; background: #fff; border: 3px solid #ccc; font-weight: 600; font-size: 20px; color: #999; margin-bottom:20px; padding:0;  margin-top:20px; color: var(--theme); border-color: var(--theme);} 

.forget_view .list_btn .valid_btn{ width: 100%; height: 50px; line-height: 46px; background: #fff; border: 3px solid #ccc; font-weight: 600; font-size: 20px; color: #999; margin-bottom:20px; padding:0;  margin-top:20px; } 
.forget_view .list_btn .valid_btn:hover { color: var(--theme); border-color: var(--theme); } 

.forget_view .list_btn .update_btn{ width: 100%; height: 50px; line-height: 46px; background: #fff; border: 3px solid #ccc; font-weight: 600; font-size: 20px; color: #999; margin-bottom:20px; padding:0;  margin-top:20px; } 
.forget_view .list_btn .update_btn:hover { color: var(--theme); border-color: var(--theme); } 

.forget_view .list_btn .r-login{  font-size: 16px; color: #999;  } 
.forget_view .list_btn .r-login:hover{ cursor:pointer; color: var(--theme);  } 
.forget_view .el-select,.forget_view .el-input {
  border: none;
}

</style>