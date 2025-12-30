<template>
	<div>
		<div class="register_view">
			<el-form :model="registerForm" class="register_form">
				<div class="title_view">{{projectName}}注册</div>
				<div class="list_item">
					<div class="list_label">账号：</div>
					<input class="list_inp"
					 v-model="registerForm.zhanghao" 
					 placeholder="请输入账号"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">密码：</div>
					<input class="list_inp"
					 v-model="registerForm.mima" 
					 placeholder="请输入密码"
					 type="password"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">确认密码：</div>
					<input class="list_inp" v-model="registerForm.mima2" type="password" placeholder="请输入确认密码" />
				</div>
				<div class="list_item">
					<div class="list_label">姓名：</div>
					<input class="list_inp"
					 v-model="registerForm.xingming" 
					 placeholder="请输入姓名"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">头像：</div>
					<div class="list_file_list">
						<uploads
							action="file/upload" 
							tip="请上传头像"
							style="width: 100%;text-align: left;"
							:fileUrls="registerForm.touxiang?registerForm.touxiang:''" 
							@change="touxiangUploadSuccess">
						</uploads>
					</div>
				</div>
				<div class="list_item">
					<div class="list_label">性别：</div>
					<el-select 
						class="list_sel" 
						v-model="registerForm.xingbie" 
						placeholder="请选择性别"
						>
						<el-option v-for="item in huiyuanxingbieLists" :label="item" :value="item"></el-option>
					</el-select>
				</div>
				<div class="list_item">
					<div class="list_label">年龄：</div>
					<input class="list_inp"
					 v-model="registerForm.nianling" 
					 placeholder="请输入年龄"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">手机：</div>
					<input class="list_inp"
					 v-model="registerForm.shouji" 
					 placeholder="请输入手机"
					 type="text"
					 />
				</div>
				<div class="list_btn">
					<el-button class="register" type="success" @click="handleRegister">注册</el-button>
					<div class="r-login" @click="close">已有账号，直接登录</div>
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
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context?.$project.projectName
	//获取注册类型
	import { useRoute } from 'vue-router';
	const route = useRoute()
	const tableName = ref('huiyuan')

	//公共方法
	const getUUID=()=> {
		return new Date().getTime();
	}
	
	const registerForm = ref({
        xingbie: '',
	})
	const huiyuanxingbieLists = ref([])
	const init=()=>{
		huiyuanxingbieLists.value = "男,女".split(',')
	}
    const touxiangUploadSuccess=(fileUrls)=> {
        registerForm.value.touxiang = fileUrls;
    }
	// 多级联动参数
	//注册按钮
	const handleRegister = () => {
		let url = tableName.value +"/register";
		if((!registerForm.value.zhanghao)){
			context?.$toolUtil.message(`账号不能为空`,'error')
			return false
		}
		if((!registerForm.value.mima)){
			context?.$toolUtil.message(`密码不能为空`,'error')
			return false
		}
		if(registerForm.value.mima!=registerForm.value.mima2){
			context?.$toolUtil.message('两次密码输入不一致','error')
			return false
		}
		if((!registerForm.value.xingming)){
			context?.$toolUtil.message(`姓名不能为空`,'error')
			return false
		}
		if(registerForm.value.touxiang!=null){
			registerForm.value.touxiang = registerForm.value.touxiang.replace(new RegExp(context?.$config.url,"g"),"");
		}
		if(registerForm.value.nianling&&(!context?.$toolUtil.isIntNumer(registerForm.value.nianling))){
			context?.$toolUtil.message(`年龄应输入整数`,'error')
			return false
		}
		if(registerForm.value.shouji&&(!context?.$toolUtil.isMobile(registerForm.value.shouji))){
			context?.$toolUtil.message(`手机应输入手机格式`,'error')
			return false
		}
		context?.$http({
			url:url,
			method:'post',
			data:registerForm.value
		}).then(res=>{
			context?.$toolUtil.message('注册成功','success', obj=>{
				context?.$router.push({
					path: "/login"
				});
			})
		})
	}
	//返回登录
	const close = () => {
		context?.$router.push({
			path: "/login"
		});
	}
	init()
	onMounted(()=>{

	})
</script>
<style lang="scss" scoped>
	.register_view {
        background-image: url("http://clfile.zggen.cn/20250109/e33c61a13e27401ea8fcc891c4353dc7.webp")!important;
		// 表单盒子
		.register_form {
		}
		// 标题样式
		.title_view {
		}
		// item盒子
		.list_item {
			// label
			.list_label {
			}
			// 输入框
			:deep(.list_inp) {

			}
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
		//图片上传样式
		.list_file_list  {
			//提示语
			:deep(.el-upload__tip){
			}
			//外部盒子
			:deep(.el-upload--picture-card){
				//图标
				.el-icon{
				}
			}
			:deep(.el-upload-list__item) {
			}
		}
		//按钮盒子
		.list_btn {
			//注册按钮
			.register {
			}
			//注册按钮悬浮样式
			.register:hover {
			}
			//已有账号
			.r-login {
			}
		}
	}
</style>
<style>

.register_view {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: url(http://clfile.zggen.cn/20250109/d006b0cea9944cabb64a11a8d986b1d8.webp) no-repeat left center / 50% 100%,#5BBCB430;
    padding:0 0 0 50%;
}


.register_view .register_form{
    width: 30vw;
    display: flex;
    flex-wrap: wrap;
    background-position: right;
    color: #000;
    justify-content: center;
    border-radius: 0;
    background: none;
    position: relative;
    padding: 20px 0;
    align-items: center;
    align-content: center;
}


.register_view .outTitle_view{
    display: flex;
    align-items: center;
    padding: 0px 0px 20px;
    margin:0 50% 0 0;
}
.register_view .outTitle_view .outTilte {
	font-size:22px;
	font-weight:600;
	text-align:center;
	background:-webkit-linear-gradient(left,#147B96,#7aa8c9 25%,#147B96 50%,#7aa8c9 75%,#147B96);
	color:transparent;
	-webkit-background-clip:text;
	background-size:200% 100%;
	animation:masked-animation 1s infinite linear;
}


.register_view .register_form .list_item{
    width: 100%;
    margin: 0 0 10px;
    background: none;
    padding: 0px;
    
    border-radius: 6px;
    position: relative;
    z-index: 1;
    min-height: 40px;
}

.register_view .register_form .list_item .list_label{
    width: 100px;
    font-size: 16px;
    color: #000;
    line-height: 40px;
}
.register_view .register_form .list_item .list_inp{
    border-bottom: 0;
    padding: 0px 10px;
    color:#999;
    font-size: 16px;
    border: 0px solid rgba(199, 199, 199, 1);
    background: #fff;
    width: 100%;
    line-height: 40px;
    border-radius: 10px;
}
.register_view .register_form .list_item .list_date{
    line-height: 40px;
    border: 0px solid rgba(199, 199, 199, 1);
    box-sizing: border-box;
    color:#999;
    font-size: 16px;
    border-radius: 10px;
    background: #fff;
    width: 100%;
}
.register_view .register_form .list_item .list_sel{
    line-height: 40px;
    border: 0px solid rgba(199, 199, 199, 1);
    box-sizing: border-box;
    width: calc(100% - 120px);
    padding: 0px 10px;
    color:#999;
    font-size: 16px;
    border-radius: 10px;
    background: #fff;
    width: 100%;
}


.register_view .register_form .list_item .list_file_list{
    width: calc(100% - 120px);
}

.register_view .register_form .list_item .el-upload--picture-card{
    background-color: rgb(255, 255, 255);
    width: 100px;
    height: 60px;
    line-height: 60px;
    text-align: center;
    border: 1px solid rgb(221, 221, 221);
    border-radius: 0px;
    cursor: pointer;
}

.register_view .register_form .list_item .el-upload--picture-card .el-icon{
    font-size: 22px;
    color: rgb(153, 153, 153);
}

.register_view .register_form .list_item .el-upload__tip{
    font-size: 16px;
    color: rgb(153, 153, 153);
    margin: 7px 0px 0px;
    display: flex;
    align-items: center;
    justify-content: flex-start;
}


.register_view .register_form .list_item .el-upload-dragger{
    background-color: rgb(255, 255, 255);
    border: 1px solid rgb(221, 221, 221);
    box-sizing: border-box;
    width: 400px;
    height: auto;
    text-align: center;
    cursor: pointer;
    overflow: hidden;
    padding: 30px 10px;
    border-radius: 10px;
}

.register_view .register_form .list_item .el-upload-dragger .el-icon--upload{
    font-size: 60px;
    color: var(--theme);
    line-height: 40px;
    margin: 0px;
}

.register_view .register_form .list_item .el-upload-dragger .el-upload__text{
    font-size: 16px;
    color: rgb(153, 153, 153);
    margin: 5px 0px 0px;
}

.register_view .register_form .list_item .el-upload-dragger .el-upload__text em{
    color: var(--theme);
}


.register_view .register_form .list_item .list_radio{
    display: flex;
    width: calc(100% - 120px);
    align-items: center;
    flex-wrap: wrap;
}

.register_view .register_form .list_item .list_radio .el-radio{
    width: auto;
    margin: 0px 20px 0px 0px;
    display: flex;
    align-items: center;
}

.register_view .register_form .list_item .list_radio .el-radio .el-radio__inner{
    border-color: rgb(153, 153, 153);
    background: rgb(255, 255, 255);
}

.register_view .register_form .list_item .list_radio .el-radio.is-checked .el-radio__inner{
    border-color: var(--theme);
    background: var(--theme);
}

.register_view .register_form .list_item .list_radio .el-radio .el-radio__label{
    color: #999;
    font-size: 16px;
}

.register_view .register_form .list_item .list_radio .el-radio.is-checked .el-radio__label{
    color: var(--theme);
}


.register_view .register_form .list_item .list_checkbox{
    display: flex;
    width: calc(100% - 120px);
    flex-wrap: wrap;
    align-items: center;
}

.register_view .register_form .list_item .list_checkbox .el-checkbox{
    width: auto;
    margin: 0px 15px 0px 0px;
    display: flex;
    justify-content: center;
    align-items: center;
}

.register_view .register_form .list_item .list_checkbox .el-checkbox .el-checkbox__inner{
    border-color: #999;
    background: rgb(255, 255, 255);
}

.register_view .register_form .list_item .list_checkbox .el-checkbox.is-checked .el-checkbox__inner{
    border-color: var(--theme);
    background: var(--theme);
}

.register_view .register_form .list_item .list_checkbox .el-checkbox .el-checkbox__label{
    color: #999;
    font-size: 16px;
}

.register_view .register_form .list_item .list_checkbox .el-checkbox.is-checked .el-checkbox__label{
    color: #999;
}


.register_view .register_form .list_code{
    display: flex;
    align-items: center;
    width: 100%;
    justify-content: center;
    margin: 0;
    padding: 10px;
    background: none;
    border-radius: 6px;
    
    position: relative;
    margin-bottom: 20px;
    z-index: 1;
    flex-wrap: wrap;
}
.register_view .register_form .list_code .list_code_label{
    width: 120px;
    font-size: 16px;
    flex-shrink: 0;
    color: var(--theme);
    width: 100%;
    line-height: 30px;
}
.register_view .register_form .list_code .list_code_item{
    display: flex;
    align-items: center;
    border: 0px solid rgba(199, 199, 199, 1);
    overflow: hidden;
    background:#fff;
    border-radius: 10px;
    width: 100%;
}
.register_view .register_form .list_code .list_code_item .list_code_inp{
    height: 40px;
    line-height: 40px;
    border:none;
    border-bottom: none;
    padding: 0px 10px;
    width: calc(100% - 110px);
    font-size: 16px;
    border-right: 0px;
    flex: 1;
    background: #fff;
}
.register_view .register_form .list_code .list_code_btn{
    padding:0px;
    width: 120px;
    height: 40px;
    line-height: 40px;
    text-align: center;
    border: none;
    background: var(--theme);
    color: rgb(255, 255, 255);
    font-size: 14px;
    margin-left:10px;
    border-radius: 0;
    border-radius: 10px;
}


.register_view .register_form .list_btn{
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    justify-content: center;
    width: 100%;
    margin: 10px 0px 0px;
    padding: 0;
    bottom: 0;
}

.register_view .register_form .list_btn .register{
    margin: 0;
    padding: 0px 10px;
    width: 100%;
    height: 44px;
    font-size: 16px;
    color: rgb(255, 255, 255);
    border: 0px;
    background: var(--theme);
    cursor: pointer;
    min-width:120px;
    border-radius: 0;
}

.register_view .register_form .list_btn .r-login{
    width: 100%;
    cursor: pointer;
    padding: 10px 0px 0px;
    color: rgba(94, 94, 94, 1);
    font-size: 16px;
    text-align: center;
    margin-top: 10px;
}
.register_view .register_form .list_btn .r-login:hover{
    text-decoration:underline;
}


.register_view .title_view {
    color: #fff;
    font-size: 18px;
    margin-bottom: 20px;
    background: var(--theme);
    line-height: 60px;
    width: 100%;
    text-align: center;
    border-radius: 10px;
}

.register_view i {
    line-height: 30px!important;
}

.register_view .upload-demo {
    display: inline-block;
    width: auto!important;
}
</style>