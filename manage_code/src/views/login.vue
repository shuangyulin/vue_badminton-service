<template>
	<div>
		<div class="login_view">
			<div class="outTitle_view">
				<div class="outTilte">基于Django的羽毛球服务管理系统设计与实现登录</div>
			</div>
			<el-form :model="loginForm" class="login_form">
				<div class="tabView" v-if="userList.length>1">
					<div class="tab" :style="{'width':`calc(100% / ${userList.length})`}"
						:class="loginForm.role==item.roleName?'tabActive':''" v-for="(item,index) in userList"
						:key="index" @click="tabClick(item.roleName)">{{item.roleName}}</div>
				</div>
				<div class="list_item" v-if="loginType==1">
					<div class="list_label">
						账号：
					</div>
					<input class="list_inp" v-model="loginForm.username" placeholder="请输入账号" name="username" />
				</div>
				<div class="list_item" v-if="loginType==1">
					<div class="list_label">
						密码：
					</div>
					<input class="list_inp" v-model="loginForm.password" type="password" placeholder="请输入密码" @keydown.enter.native="handleLogin"  />
				</div>
				<div class="btn_view">
					<el-button class="login" v-if="loginType==1" type="success" @click="handleLogin">登录</el-button>
				</div>
			</el-form>
		</div>
		<Vcode :show="isShow" @success="success" @close="close" @fail='fail'></Vcode>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
		onMounted,
	} from "vue";
	import { useStore } from 'vuex'
	const store = useStore()
	const userList = ref([])
	const menus = ref([])
	const loginForm = ref({
		role: '',
		username: '',
		password: ''
	})
	const tableName = ref('')
	const loginType = ref(1)
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//登录用户tab切换
	const tabClick = (role) => {
		loginForm.value.role = role
		
	}
	const handleLogin = () => {
		if (!loginForm.value.username) {
			context?.$toolUtil.message('请输入用户名', 'error')
			
			return;
		}
		if (!loginForm.value.password) {
			context?.$toolUtil.message('请输入密码', 'error')
			return;
		}
		if (userList.value.length > 1) {
			if (!loginForm.value.role) {
				context?.$toolUtil.message('请选择角色', 'error')
				verifySlider.value.reset()
				return;
			}
			for (let i = 0; i < menus.value.length; i++) {
				if (menus.value[i].roleName == loginForm.value.role) {
					tableName.value = menus.value[i].pathName||menus.value[i].tableName;
				}
			}
		} else {
			tableName.value = userList.value[0].pathName||userList.value[0].tableName;
			loginForm.value.role = userList.value[0].roleName;
		}
		login()
	}
	const login = () => {
		context?.$http({
			url: `${tableName.value}/login?username=${loginForm.value.username}&password=${loginForm.value.password}`,
			method: 'post'
		}).then(res => {
			context?.$toolUtil.storageSet("Token", res.data.token);
			context?.$toolUtil.storageSet("role", loginForm.value.role);
			context?.$toolUtil.storageSet("sessionTable", tableName.value);
			context?.$toolUtil.storageSet("adminName", loginForm.value.username);
			store.dispatch('user/getSession')	//vuex中获取用户信息并保存
			context?.$router.push('/')
		}, err => {
		})
	}
	//获取菜单
	const getMenu=()=> {
      let params = {
        page: 1,
        limit: 1,
        sort: 'id',
      }

      context?.$http({
        url: "menu/list",
        method: "get",
        params: params
      }).then(res => {
          menus.value = JSON.parse(res.data.data.list[0].menujson)
          for (let i = 0; i < menus.value.length; i++) {
            if (menus.value[i].hasBackLogin=='是') {
              userList.value.push(menus.value[i])
            }
          }
			loginForm.value.role = userList.value[0].roleName
          context?.$toolUtil.storageSet("menus", JSON.stringify(menus.value));
      })
    }
	//初始化
	const init = () => {
		getMenu();
	}
	onMounted(()=>{
		init()
		

	})
</script>

<style lang="scss" scoped>
	.login_view {
        background-image: url("http://clfile.zggen.cn/20240921/47d280dfd5d4499cae6c3df02f3e0b8e.webp")!important;
		// 标题盒子
		.outTitle_view {
			.outTilte {
			}
		}
		// 表单盒子
		.login_form {
		}
		// item盒子
		.list_item {
			// label
			.list_label {
			}
			// 输入框
			.list_inp {
			}
		}
		// 用户类型样式
		.tabView{
			// 默认样式
			.tab{
			}
			// 选中样式
			.tabActive{
			}
		}
		// 按钮盒子
		.btn_view {
			// 登录
			.login {
			}
		}
	}

</style>
<style>
.login_view {
    min-height: 100vh;
    position: relative;
    display:flex;
    flex-wrap:wrap;
    align-items:center;
    justify-content:center;
    align-content: center;
    padding-top: 0;
    background-position: center center;
    background-size: 100% 100% !important;
    background-repeat: no-repeat;
    background-attachment: fixed;
    background-origin: initial;
    background-clip: initial;
    background-color: initial;
}
.login_view form.el-form.login_form {
    background: #fff;
    border-radius: 0px 0px 0px 0px;
    border: 5px solid var(--theme);
    position: relative;
    width: 630px;
    padding-bottom:20px;
}
.login_view .list_item:nth-child(2) {
    margin-top: 60px;
}

.login_view .list_item {
    background: #F4F4F4;
    border-radius: 5px 5px 5px 5px;
    border: 1px solid #EAEAEA;
    margin: 0 80px 30px;
    display: flex;
    padding: 10px;
    width: 460px;
}

.login_view .outTitle_view{
    width: 100%;
    margin: 0 0 30px;
}
.login_view .outTitle_view .outTilte{
    font-weight: 500;
    font-size: 24px;
    color: #fff;
    line-height: 40px;
    text-align: center;
    text-shadow: #000 3px 4px 5px;
}

.login_view .tabView {
    background: var(--theme);
    display: flex;
    line-height: 50px;
    text-align: center;
    margin-bottom: 50px;
}

.login_view .tab:before {
    content: '';
    position: absolute;
    left: -2px;
    top: 6px;
    background: linear-gradient( 180deg, rgba(255,255,255,0) 0%, #FFFFFF 41%, rgba(216,216,216,0) 100%, rgba(255,255,255,0) 100%);
    width: 2px;
    height: 36px;
}

.login_view .tab {
    position: relative;
    cursor: pointer;
    color: #fff;
}

.login_view .tab:first-child::before {
    display: none;
}

.login_view .tab.tabActive {
    background: #fff;
    color: var(--theme);
}

.login_view .list_label {
    background: var(--theme);
    color: #fff;
    text-align: center;
    line-height: 40px;
    width: 92px;
    border-radius: 5px 5px 5px 5px;
}

.login_view input.list_inp {
    margin-left: 10px;
    border: none;
    background: #F4F4F4;
    width: 300px;
}

.login_view .btn_view {
    display: flex;
    flex-wrap: wrap;
    margin: 70px 80px 0;
    row-gap: 20px;
    font-size: 18px;
    justify-content: center;
}

.login_view .el-button.login {
    width: 100%;
    background: var(--theme);
    box-shadow: 0px 4px 10px 0px #1186A4;
    border: none;
    height: 50px;
    line-height: 50px;
    padding: 0;
}

.login_view .el-button.forget {width: 100%;color: #9E9E9E;border: none;}

.login_view .el-button {
    font-size: 18px;
}

.login_view .el-button.register {
    color: #000;
    background: none;
    border: none;
}

.login_view .face {
    line-height: 40px;
    text-align: right;
    margin-right: 44px;
    font-size: 18px;
    position: relative;
    cursor: pointer;
}

.login_view .face:after {
    position: absolute;
    content: '';
    width: 0;
    height: 0;
    background: var(--theme);
    border-top: 10px solid #fff;
    border-bottom: 10px solid #fff;
    border-left: 10px solid var(--theme);
    top: 10px;
    margin-left: 10px;
}


</style>