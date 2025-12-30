<template>
	<div class="edit_view" :style='{}'>
        <div class="breadcrumb-wrapper" style="width: 100%;">
            <div class="bread_view">
                <el-breadcrumb separator="" class="breadcrumb">
                    <el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
                    <el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
                </el-breadcrumb>
            </div>
        </div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="12">
					<el-form-item label="场馆编号" prop="changguanbianhao">
						<el-input class="list_inp" v-model="form.changguanbianhao" placeholder="请输入场馆编号" readonly></el-input>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="场馆名称" prop="changguanmingcheng">
						<el-input class="list_inp"
                                  v-model="form.changguanmingcheng"
                                  placeholder="场馆名称"
                                  type="text"
							      :readonly="!isAdd||disabledForm.changguanmingcheng?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="球场类型" prop="qiuchangleixing">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.qiuchangleixing?true:false"
							v-model="form.qiuchangleixing" 
							placeholder="请选择球场类型"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in qiuchangleixingLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="场馆图片" prop="changguantupian">
						<uploads
							:disabled="!isAdd||disabledForm.changguantupian?true:false"
							action="file/upload" 
							tip="请上传场馆图片"
							style="width: 100%;text-align: left;"
							:fileUrls="form.changguantupian?form.changguantupian:''" 
							@change="changguantupianUploadSuccess">
						</uploads>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="可约时间" prop="keyueshijian">
						<el-input class="list_inp"
                                  v-model="form.keyueshijian"
                                  placeholder="可约时间"
                                  type="text"
							      :readonly="!isAdd||disabledForm.keyueshijian?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="场地费用/元" prop="changdifeiyong">
						<el-input class="list_inp"
                                  v-model.number="form.changdifeiyong"
                                  placeholder="场地费用/元"
                                  type="text"
							      :readonly="!isAdd||disabledForm.changdifeiyong?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="场馆容量" prop="changguanrongliang">
						<el-input class="list_inp"
                                  v-model="form.changguanrongliang"
                                  placeholder="场馆容量"
                                  type="text"
							      :readonly="!isAdd||disabledForm.changguanrongliang?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="场馆位置" prop="changguanweizhi">
						<el-input class="list_inp"
                                  v-model="form.changguanweizhi"
                                  placeholder="场馆位置"
                                  type="text"
							      :readonly="!isAdd||disabledForm.changguanweizhi?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="是否开放" prop="shifoukaifang">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.shifoukaifang?true:false"
							v-model="form.shifoukaifang" 
							placeholder="请选择是否开放"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in shifoukaifangLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="场馆设备" prop="changguanshebei">
						<el-input v-model="form.changguanshebei" placeholder="场馆设备" type="textarea"
						:readonly="!isAdd||disabledForm.changguanshebei?true:false"
						/>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="场馆详情" prop="changguanxiangqing">
						<editor class="list_editor" :value="form.changguanxiangqing" placeholder="请输入场馆详情" :readonly="!isAdd||disabledForm.changguanxiangqing?true:false"
							@change="(e)=>editorChange(e,'changguanxiangqing')"></editor>
					</el-form-item>
				</el-col>
			</el-row>
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm"
                           @click="save"
                           type="success"
				>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
    import moment from "moment";
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'yumaoqiuchangdi'
	const formName = '羽毛球场地'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
		changguanbianhao: getUUID(),
		changguanmingcheng: '',
		qiuchangleixing: '',
		changguantupian: '',
		keyueshijian: '',
		changguanshebei: '',
		changdifeiyong: 0,
		changguanrongliang: '',
		changguanweizhi: '',
		shifoukaifang: '未开发',
		changguanxiangqing: '',
		storeupNumber: 0,
		discussNumber: 0,
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	const disabledForm = ref({
		changguanbianhao : false,
		changguanmingcheng : false,
		qiuchangleixing : false,
		changguantupian : false,
		keyueshijian : false,
		changguanshebei : false,
		changdifeiyong : false,
		changguanrongliang : false,
		changguanweizhi : false,
		shifoukaifang : false,
		changguanxiangqing : false,
		storeupNumber : false,
		discussNumber : false,
	})
	const isAdd = ref(false)
	//表单验证
	const rules = ref({
		changguanbianhao: [
		],
		changguanmingcheng: [
		],
		qiuchangleixing: [
		],
		changguantupian: [
		],
		keyueshijian: [
		],
		changguanshebei: [
		],
		changdifeiyong: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		changguanrongliang: [
		],
		changguanweizhi: [
		],
		shifoukaifang: [
		],
		changguanxiangqing: [
		],
		storeupNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		discussNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
	})
	//球场类型列表
	const qiuchangleixingLists = ref([])
	//场馆图片上传回调
	const changguantupianUploadSuccess=(e)=>{
		form.value.changguantupian = e
	}
	//是否开放列表
	const shifoukaifangLists = ref([])
	//methods

	//methods
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			res.data.data.changguanxiangqing = res.data.data.changguanxiangqing.replace(reg,'../../../cl869373194/file');
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			// getInfo()
			for(let x in row){
				if(x=='changguanbianhao'){
					form.value.changguanbianhao = row[x];
					disabledForm.value.changguanbianhao = true;
					continue;
				}
				if(x=='changguanmingcheng'){
					form.value.changguanmingcheng = row[x];
					disabledForm.value.changguanmingcheng = true;
					continue;
				}
				if(x=='qiuchangleixing'){
					form.value.qiuchangleixing = row[x];
					disabledForm.value.qiuchangleixing = true;
					continue;
				}
				if(x=='changguantupian'){
					form.value.changguantupian = row[x];
					disabledForm.value.changguantupian = true;
					continue;
				}
				if(x=='keyueshijian'){
					form.value.keyueshijian = row[x];
					disabledForm.value.keyueshijian = true;
					continue;
				}
				if(x=='changguanshebei'){
					form.value.changguanshebei = row[x];
					disabledForm.value.changguanshebei = true;
					continue;
				}
				if(x=='changdifeiyong'){
					form.value.changdifeiyong = row[x];
					disabledForm.value.changdifeiyong = true;
					continue;
				}
				if(x=='changguanrongliang'){
					form.value.changguanrongliang = row[x];
					disabledForm.value.changguanrongliang = true;
					continue;
				}
				if(x=='changguanweizhi'){
					form.value.changguanweizhi = row[x];
					disabledForm.value.changguanweizhi = true;
					continue;
				}
				if(x=='shifoukaifang'){
					form.value.shifoukaifang = row[x];
					disabledForm.value.shifoukaifang = true;
					continue;
				}
				if(x=='changguanxiangqing'){
					form.value.changguanxiangqing = row[x];
					disabledForm.value.changguanxiangqing = true;
					continue;
				}
				if(x=='storeupNumber'){
					form.value.storeupNumber = row[x];
					disabledForm.value.storeupNumber = true;
					continue;
				}
				if(x=='discussNumber'){
					form.value.discussNumber = row[x];
					disabledForm.value.discussNumber = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.shifoukaifang='未开发'
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(context?.$toolUtil.storageGet("frontRole")!="管理员") {
				disabledForm.value.shifoukaifang = true;
			}
            if (localStorage.getItem('autoSave')) {
                localStorage.removeItem('autoSave')
                save()
            }
		})
		context?.$http({
			url: `option/qiuchangleixing/qiuchangleixing`,
			method: 'get'
		}).then(res=>{
			qiuchangleixingLists.value = res.data.data
		})
		shifoukaifangLists.value = "已开放,未开放".split(',')
	}
	//初始化
	//取消
	const backClick = () => {
		history.back()
	}
	//富文本数据回调
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save=()=>{
		if(form.value.changguantupian!=null) {
			form.value.changguantupian = form.value.changguantupian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
                                context?.$toolUtil.message(`操作成功`,'success')
                                history.back()
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
                        context?.$toolUtil.message(`操作成功`,'success')
                        history.back()
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
        if(type.value == 'cross'){
            context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: row
            }).then(res=>{})
        }
	}
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
    onUnmounted(()=>{
        Object.keys(localStorage).map(item=>{
            if(item.startsWith('cross')){
                localStorage.removeItem(item)
            }
        })
    })
</script>
<style lang="scss" scoped>
	// 面包屑盒子
	.bread_view {
		:deep(.breadcrumb) {
			.el-breadcrumb__separator {
			}
			.first_breadcrumb {
				.el-breadcrumb__inner {
				}
			}
			.second_breadcrumb {
				.el-breadcrumb__inner {
				}
			}
		}
	}
	// 表单
	.add_form{
		// form item
		:deep(.el-form-item) {
			//label
			.el-form-item__label {
			}
			// 内容盒子
			.el-form-item__content {
				// 输入框
				.list_inp {

				}
				// 下拉框
				.list_sel {
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
						}
					}
				}
				// 富文本
				.list_editor {
				}
				// 长文本
				.el-textarea__inner {
				}
				//图片上传样式
				.el-upload-list  {
					//提示语
					.el-upload__tip {
					}
					//外部盒子
					.el-upload--picture-card {
						//图标
						.el-icon{
						}
					}
					.el-upload-list__item {
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		.formModel_cancel {
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
		}
		.formModel_confirm:hover {
		}
	}
</style>
<style>
.edit_view {
    margin: 20px auto;
    width: 1400px;
    position: relative;
    background: rgb(255, 255, 255);
    font-size:16px;
    color:#666;
}
.edit_view .add_form{
    width: 100%;
    padding: 30px;
    border:1px solid #eee;
}
.edit_view .add_form .el-form-item{
    margin: 0px 0px 20px;
    display: flex;
}
.edit_view .add_form .el-form-item .el-form-item__label{
    width: 150px;
    background: none;
    text-align: right;
    display: block;
    font-size: 16px;
    color: rgb(51, 51, 51);
    font-weight: 500;
}
.edit_view .add_form .el-form-item .el-form-item__content{
    display: flex;
    justify-content: flex-start;
    align-items: center;
    flex-wrap: wrap;
    width: calc(100% - 120px);
}
.edit_view .add_form .el-form-item .el-form-item__content .list_inp{
    height: 36px;
    line-height: 36px;
    border: 1px solid rgba(226, 227, 229, 1);
    padding: 0px 10px;
    width: 100%;
    box-sizing: border-box;
    background: rgb(255, 255, 255);
    font-size: 16px;
}

.edit_view .add_form .el-form-item .el-form-item__content .list_sel{
    line-height: 36px;
    
    box-sizing: border-box;
    width: calc(100% - 120px);
    padding: 0px 10px;
    border-radius: 0px;
    background: rgb(255, 255, 255);
    font-size: 16px;
}





.edit_view .add_form .el-form-item .el-form-item__content .el-textarea{border: 1px solid rgba(226, 227, 229, 1);}
.edit_view .add_form .el-form-item .el-form-item__content .el-textarea .el-textarea__inner{
    width: 100%;
    min-height: 150px;
    padding: 12px;
    border: 1px solid rgba(255, 255, 255, 1);
    border-radius: 0px;
    color: #666;
    font-size: 16px;
}


.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card{
    background-color: rgb(255, 255, 255);
    width: 100px;
    height: 90px;
    line-height: 100px;
    text-align: center;
    
    border-radius: 0px;
    cursor: pointer;
}

.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card .el-icon{
    font-size: 32px;
    color: #999;
}

.edit_view .add_form .el-form-item .el-form-item__content .img-uploader .el-upload__tip{
    font-size: 15px;
    color: #666;
    margin: 0;
}


.edit_view .add_form .el-form-item .el-form-item__content .list_editor{
    width: 100%;
    height: auto;
    margin: 0px;
    padding: 0px;
    border-radius: 0px;
    border-width: 0px;
    border-style: solid;
    border-color: var(--theme);
    background-color: rgb(255, 255, 255);
}

</style>