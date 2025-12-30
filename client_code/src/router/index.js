import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import newsList from '@/views/pages/news/list'
import forumList from '@/views/pages/forum/list'
import systemintroList from '@/views/pages/systemintro/list'
import systemintroDetail from '@/views/pages/systemintro/formModel'
import systemintroAdd from '@/views/pages/systemintro/formAdd'
import syslogList from '@/views/pages/syslog/list'
import syslogDetail from '@/views/pages/syslog/formModel'
import syslogAdd from '@/views/pages/syslog/formAdd'
import huiyuanList from '@/views/pages/huiyuan/list'
import huiyuanDetail from '@/views/pages/huiyuan/formModel'
import huiyuanAdd from '@/views/pages/huiyuan/formAdd'
import huiyuanRegister from '@/views/pages/huiyuan/register'
import huiyuanCenter from '@/views/pages/huiyuan/center'
import qiuchangleixingList from '@/views/pages/qiuchangleixing/list'
import qiuchangleixingDetail from '@/views/pages/qiuchangleixing/formModel'
import qiuchangleixingAdd from '@/views/pages/qiuchangleixing/formAdd'
import yumaoqiuchangdiList from '@/views/pages/yumaoqiuchangdi/list'
import yumaoqiuchangdiDetail from '@/views/pages/yumaoqiuchangdi/formModel'
import yumaoqiuchangdiAdd from '@/views/pages/yumaoqiuchangdi/formAdd'
import storeupList from '@/views/pages/storeup/list'
import yuyuexinxiList from '@/views/pages/yuyuexinxi/list'
import yuyuexinxiDetail from '@/views/pages/yuyuexinxi/formModel'
import yuyuexinxiAdd from '@/views/pages/yuyuexinxi/formAdd'
import huodongleixingList from '@/views/pages/huodongleixing/list'
import huodongleixingDetail from '@/views/pages/huodongleixing/formModel'
import huodongleixingAdd from '@/views/pages/huodongleixing/formAdd'
import saishihuodongList from '@/views/pages/saishihuodong/list'
import saishihuodongDetail from '@/views/pages/saishihuodong/formModel'
import saishihuodongAdd from '@/views/pages/saishihuodong/formAdd'
import quxiaoyuyueList from '@/views/pages/quxiaoyuyue/list'
import quxiaoyuyueDetail from '@/views/pages/quxiaoyuyue/formModel'
import quxiaoyuyueAdd from '@/views/pages/quxiaoyuyue/formAdd'
import baomingxinxiList from '@/views/pages/baomingxinxi/list'
import baomingxinxiDetail from '@/views/pages/baomingxinxi/formModel'
import baomingxinxiAdd from '@/views/pages/baomingxinxi/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'forumList',
			component: forumList
		}
		, {
			path: 'systemintroList',
			component: systemintroList
		}, {
			path: 'systemintroDetail',
			component: systemintroDetail
		}, {
			path: 'systemintroAdd',
			component: systemintroAdd
		}
		, {
			path: 'syslogList',
			component: syslogList
		}, {
			path: 'syslogDetail',
			component: syslogDetail
		}, {
			path: 'syslogAdd',
			component: syslogAdd
		}
		, {
			path: 'huiyuanList',
			component: huiyuanList
		}, {
			path: 'huiyuanDetail',
			component: huiyuanDetail
		}, {
			path: 'huiyuanAdd',
			component: huiyuanAdd
		}
		, {
			path: 'huiyuanCenter',
			component: huiyuanCenter
		}
		, {
			path: 'qiuchangleixingList',
			component: qiuchangleixingList
		}, {
			path: 'qiuchangleixingDetail',
			component: qiuchangleixingDetail
		}, {
			path: 'qiuchangleixingAdd',
			component: qiuchangleixingAdd
		}
		, {
			path: 'yumaoqiuchangdiList',
			component: yumaoqiuchangdiList
		}, {
			path: 'yumaoqiuchangdiDetail',
			component: yumaoqiuchangdiDetail
		}, {
			path: 'yumaoqiuchangdiAdd',
			component: yumaoqiuchangdiAdd
		}
        , {
            path: 'storeupList',
            component: storeupList
        }
		, {
			path: 'yuyuexinxiList',
			component: yuyuexinxiList
		}, {
			path: 'yuyuexinxiDetail',
			component: yuyuexinxiDetail
		}, {
			path: 'yuyuexinxiAdd',
			component: yuyuexinxiAdd
		}
		, {
			path: 'huodongleixingList',
			component: huodongleixingList
		}, {
			path: 'huodongleixingDetail',
			component: huodongleixingDetail
		}, {
			path: 'huodongleixingAdd',
			component: huodongleixingAdd
		}
		, {
			path: 'saishihuodongList',
			component: saishihuodongList
		}, {
			path: 'saishihuodongDetail',
			component: saishihuodongDetail
		}, {
			path: 'saishihuodongAdd',
			component: saishihuodongAdd
		}
		, {
			path: 'quxiaoyuyueList',
			component: quxiaoyuyueList
		}, {
			path: 'quxiaoyuyueDetail',
			component: quxiaoyuyueDetail
		}, {
			path: 'quxiaoyuyueAdd',
			component: quxiaoyuyueAdd
		}
		, {
			path: 'baomingxinxiList',
			component: baomingxinxiList
		}, {
			path: 'baomingxinxiDetail',
			component: baomingxinxiDetail
		}, {
			path: 'baomingxinxiAdd',
			component: baomingxinxiAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/huiyuanRegister',
		component: huiyuanRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
