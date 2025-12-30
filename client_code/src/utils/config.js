const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '羽毛球场地管理',
					icon: '',
					child:[

						{
							name:'羽毛球场地',
                            url:'/index/yumaoqiuchangdiList'

						},
					]
				},
				{
					name: '新闻资讯管理',
					icon: '',
					child:[

						{
							name:'新闻资讯',
                            url:'/index/newsList'

						},
					]
				},
				{
					name: '志愿活动管理',
					icon: '',
					child:[

						{
							name:'赛事活动',
                            url:'/index/saishihuodongList'

						},
					]
				},
				{
					name: '论坛交流',
					icon: '',
					child:[

						{
							name:'球友圈',
                            url:'/index/forumList'

						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: `基于Django的羽毛球服务管理系统设计与实现`
        } 
    }
}
export default config
