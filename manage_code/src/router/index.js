	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import discussyumaoqiuchangdi from '@/views/discussyumaoqiuchangdi/list'
	import huiyuan from '@/views/huiyuan/list'
	import yuyuexinxi from '@/views/yuyuexinxi/list'
	import syslog from '@/views/syslog/list'
	import storeup from '@/views/storeup/list'
	import forum from '@/views/forum/list'
	import quxiaoyuyue from '@/views/quxiaoyuyue/list'
	import saishihuodong from '@/views/saishihuodong/list'
	import systemintro from '@/views/systemintro/list'
	import baomingxinxi from '@/views/baomingxinxi/list'
	import yumaoqiuchangdi from '@/views/yumaoqiuchangdi/list'
	import qiuchangleixing from '@/views/qiuchangleixing/list'
	import huodongleixing from '@/views/huodongleixing/list'
	import usersCenter from '@/views/users/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/usersCenter',
			name: '管理员个人中心',
			component: usersCenter
		}
		,{
			path: '/news',
			name: '新闻资讯',
			component: news
		}
		,{
			path: '/discussyumaoqiuchangdi',
			name: '羽毛球场地评论-评论',
			component: discussyumaoqiuchangdi
		}
		,{
			path: '/huiyuan',
			name: '会员',
			component: huiyuan
		}
		,{
			path: '/yuyuexinxi',
			name: '预约信息',
			component: yuyuexinxi
		}
		,{
			path: '/syslog',
			name: '操作日志',
			component: syslog
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/quxiaoyuyue',
			name: '取消预约',
			component: quxiaoyuyue
		}
		,{
			path: '/saishihuodong',
			name: '赛事活动',
			component: saishihuodong
		}
		,{
			path: '/systemintro',
			name: '网站介绍',
			component: systemintro
		}
		,{
			path: '/baomingxinxi',
			name: '报名信息',
			component: baomingxinxi
		}
		,{
			path: '/yumaoqiuchangdi',
			name: '羽毛球场地',
			component: yumaoqiuchangdi
		}
		,{
			path: '/qiuchangleixing',
			name: '球场类型',
			component: qiuchangleixing
		}
		,{
			path: '/huodongleixing',
			name: '活动类型',
			component: huodongleixing
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
