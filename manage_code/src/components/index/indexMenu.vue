<template>
	<div class="menu_wrapper">
		<el-scrollbar wrap-class="scrollbar-wrapper" class="menu_scrollbar">
			<el-menu :default-openeds="[]" :unique-opened="true" default-active="0" class="menu_view"
				:collapse="collapse">
				<el-menu-item class="first-item" :index="0" @click="menuHandler('')">
					<i class="iconfont icon-zhuye2" v-if="collapse?false:true"></i>
					<template #title>
						<span>首页</span>
					</template>
				</el-menu-item>
                <template v-for=" (item,index) in menuList.backMenu">
                    <el-sub-menu   class="first-item" :index="index+2+''">
                        <template #title>
                            <i class="iconfont" :class="item.fontClass" v-if="collapse?false:true"></i>
                            <span>{{ item.menu }}</span>
                        </template>
                        <el-menu-item class="second-item" v-for=" (child,sort) in item.child" :key="sort"
                            :index="(index+2)+'-'+sort"
                            @click="menuHandler(child.classname||child.tableName,child.menuJump)">{{ child.menu }}
                        </el-menu-item>
                    </el-sub-menu>
                </template>
			</el-menu>
		</el-scrollbar>
	</div>
</template>

<script setup>
	import menu from '@/utils/menu'
	import {
		ref,
		toRefs,
		getCurrentInstance,
		nextTick
	} from 'vue';
	import { useStore } from 'vuex'
	const store = useStore()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//props
	const props = defineProps({
		collapse: Boolean
	})
	const {
		collapse
	} = toRefs(props)
	//data
	const menuList = ref([])
	const role = ref('')
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	const init = () => {
		const menus = menu.list()
		if (menus) {
			menuList.value = menus
		}
		role.value = context?.$toolUtil.storageGet('role')

		for (let i = 0; i < menuList.value.length; i++) {
			if (menuList.value[i].roleName == role.value) {
				menuList.value = menuList.value[i];
				break;
			}
		}
	}
	const menuHandler = (name,menuJump) => {
        if(name == 'center'){
            context.$router.push(`/${role.value}Center`)
        }else if(name == 'storeup'){
            context.$router.push(`/storeup?type=${menuJump}`)
        }else if(name == 'exampaper' && menuJump == '12'){
            context.$router.push('/exampaperlist')
        }else if(name == 'examrecord' && menuJump == '22'){
            context.$router.push('/examfailrecord')
        }else{
            context.$router.push(`/${name}${menuJump?'?menuJump='+menuJump:''}`)
        }
	}
	init()
</script>

<style lang="scss" scoped>
	// 总盒子
	:deep(.menu_scrollbar) {

		// 菜单盒子-展开样式
		.menu_view {

			// 无二级菜单
			.el-menu-item {
				.iconfont {
				}
			}

			// 无二级悬浮
			.el-menu-item:hover {
				color: var(--theme);
			}

			// 无二级选中
			.el-menu-item.is-active {
				color: var(--theme);
			}

			// 有二级盒子
			.el-sub-menu {

				// 有二级item
				.el-sub-menu__title {
					.iconfont {
					}
					.el-sub-menu__icon-arrow{
					}
				}

				// 有二级item悬浮
				.el-sub-menu__title:hover {
					color: var(--theme);
				}
			}
			//二级选中
			.is-active {
				.el-sub-menu__title {
					color: var(--theme);
				}
			}
			// 二级盒子
			.el-menu--inline {
				// 二级菜单
				.second-item {
				}
				// 二级悬浮
				.second-item:hover {
				}
				// 二级选中
				.is-active.second-item {
				}
			}
		}
		// 菜单盒子-关闭样式
		.el-menu--collapse {

			// 无二级菜单
			.el-menu-item {
			}

			// 无二级悬浮
			.el-menu-item:hover {
			}

			// 无二级选中
			.el-menu-item.is-active {
			}

			// 有二级盒子
			.el-sub-menu {

				// 有二级item
				.el-sub-menu__title {
					.el-sub-menu__icon-arrow{
					}
				}

				// 有二级item悬浮
				.el-sub-menu__title:hover {
				}
			}
			//二级选中
			.is-active {
				.el-sub-menu__title {
				}
			}
			// 二级盒子
			.el-menu--inline {
				// 二级菜单
				.second-item {
				}
				// 二级悬浮
				.second-item:hover {
				}
				// 二级选中
				.is-active.second-item {
				}
			}
		}
	}
</style>
<style lang="scss">
	.el-menu-item .el-menu-tooltip__trigger {
		padding: 0;
	}
	.el-popper{
		.el-menu--popup-container {
			.el-menu--popup{
				// 二级菜单
				.second-item {
				}
				// 二级悬浮
				.second-item:hover {
				}
				// 二级选中
				.is-active.second-item {
				}
			}
		}
	}
</style>
<style>
.main-container {
    margin-left: 190px;
    background: #EAEAEA;
    margin-top: 85px;
    padding: 1px;
    min-height: calc(100vh - 85px);
}
.menu_wrapper {
    width: 190px;
    position: fixed;
    top: 85px;
    left: 0;
    height: calc(100vh - 85px);
    padding: 20px 18px;
    background: #fff;
}

.menu_wrapper .first-item {
    width: 153px;
    line-height: 50px;
    background: #FFFFFF;
    border-radius: 10px 10px 10px 10px;
    border: 1px solid #D8D8D8;
    min-height: 50px;
    margin-bottom: 30px;
    padding: 0 12px;
    position: relative;
    overflow: hidden;
}

.menu_wrapper .first-item.is-active {
    color: var(--theme);
}

.menu_wrapper .first-item i {
    color: inherit !important;
    font-size: 20px;
}

.menu_wrapper .menu_view.el-menu {
    border: none;
}

.menu_wrapper i.el-sub-menu__icon-arrow {
    position: absolute;
    right: -10px;
    top: 45%;
    color: inherit !important;
}

.menu_wrapper .el-sub-menu__title:hover {
    background: none;
}

.menu_wrapper ul.el-menu--inline {
    width: calc(100% + 24px);
    left: -12px;
    position: relative;
    background: #D8D8D8;
    padding: 1px;
}

.menu_wrapper .el-menu-item.second-item {
    box-sizing: border-box;
    padding: 0 10px !important;
    min-width: auto;
    border-radius: 10px;
    margin: 10px;
    line-height: 40px;
    height: 40px;
    justify-content: center;
}

.menu_wrapper .el-menu-item.second-item.is-active {
    background: var(--theme);
    color: #fff !important;
}
.el-scrollbar__bar.is-vertical {
    display: none;
}

.el-sub-menu__title {
    padding-left: 0 !important;
}
</style>