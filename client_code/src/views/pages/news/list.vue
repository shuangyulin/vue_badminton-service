<template>
	<div class="list-page news-page" :style='{}'>
        <div class="breadcrumb-wrapper" style="width: 100%;">
            <div class="bread_view">
                <el-breadcrumb separator="" class="breadcrumb">
                    <el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
                    <el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
                </el-breadcrumb>
            </div>
        </div>
		<el-form inline :model="searchQuery" class="list_search">
			<div class="search_view">
				<div class="search_label">
					标题：
				</div>
				<div class="search_box">
					<el-input class="search_inp" v-model="searchQuery.title" placeholder="标题" clearable></el-input>
				</div>
			</div>
			<div class="search_btn_view">
				<el-button class="search_btn" type="primary" @click="searchClick">搜索</el-button>
			</div>
		</el-form>
		<div class="news_list_four">
			<div class="news_left">
				<template v-for="(item,index) in list" :key="index">
					<div class="four_left_item animation_box" v-if="index>=Number(2)" @click.stop="newsDetail(item.id)">
						<div class="time_box">
							<div class="date">{{item.addtime.split(' ')[0].split('-')[1]}}-{{item.addtime.split(' ')[0].split('-')[2]}}</div>
							<div class="year">{{item.addtime.split(' ')[0].split('-')[0]}}</div>
						</div>
						<div class="content">
							<div class="news_title"><span>{{item.title}}</span></div>
							<div class="news_text">{{item.introduction}}</div>
						</div>
					</div>
				</template>
			</div>
			<div class="news_right">
				<template v-for="(item,index) in list" :key="index">
					<div class="four_right_item animation_box" v-if="index<Number(2)" @click.stop="newsDetail(item.id)">
						<div class="img_box">
							<img :src="item.picture?$config.url + item.picture.split(',')[0] :''" alt="">
						</div>
						<div class="content">
							<div class="news_title"><span>{{item.title}}</span></div>
						</div>
					</div>
				</template>
			</div>
		</div>
		<el-pagination
			background 
			:layout="layouts.join(',')"
			:total="total" 
			:page-size="listQuery.limit"
            v-model:current-page="listQuery.page"
			prev-text="上一页"
			next-text="下一页"
			:hide-on-single-page="false"
			:style='{}'
			@size-change="sizeChange"
			@current-change="currentChange"/>
		
		
		<formModel ref="formModelRef"></formModel>
	</div>
</template>

<script setup>
	import moment from 'moment'
	import formModel from './formModel'
	import {
		ref,
		nextTick,
		getCurrentInstance
	} from 'vue';
	import {
		ElMessageBox
	} from 'element-plus'
	import {
		useRoute,
		useRouter
	} from 'vue-router'
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//基础信息
	const tableName = 'news'
	const formName = '新闻资讯'
	const router = useRouter()
	const route = useRoute()
	//基础信息
    const breadList = ref([{
        name: formName
    }])
	//权限验证
	const btnAuth = (e, a) => {
		return context?.$toolUtil.isAuth(e, a)
	}
	const list = ref([])
	const listLoading = ref(false)
	const listQuery = ref({
		page: 1,
		limit: 20,
		sort: 'addtime',
		order: 'desc'
	})
	const searchQuery = ref({})
	//分页
	const layouts = ref(["total","prev","pager","next","sizes","jumper"])
	const total = ref(0)
	const sizeChange = (size) => {
		listQuery.value.limit = size
		getList()
	}
	const currentChange = (page) => {
		listQuery.value.page = page
		getList()
	}
	//分页
	const searchClick = () => {
		listQuery.value.page = 1
		getList()
	}
	const getList = () => {
		listLoading.value = true
		let params = JSON.parse(JSON.stringify(listQuery.value))
		if (searchQuery.value.title && searchQuery.value.title != '') {
			params['title'] = `%${searchQuery.value.title}%`
		}
		context?.$http({
			url: `news/list`,
			method: 'get',
			params: params
		}).then(res => {
			listLoading.value = false
			list.value = res.data.data.list
			total.value = res.data.data.total
		})
	}
	//判断是否从个人中心跳转
	const centerType = ref(false)
	//返回
	const backClick = () => {
		router.push(`/index/${context?.$toolUtil.storageGet('frontSessionTable')}Center`)
	}
	const init = () => {
		if (route.query.centerType) {
			centerType.value = true
		}
		getList()
        nextTick(()=>{
            if(route.query.id){
                newsDetail(route.query.id)
            }
        })
	}
	//定义弹窗
	const formModelRef = ref(null)
	const newsDetail = (id = null) => {
		if (id) {
			formModelRef.value.init(id)
		}
	}
	init()
</script>

<style lang="scss" scoped>
	// 返回盒子
	.back_view {
		// 返回按钮
		.back_btn {
		}
		// 返回按钮-悬浮
		.back_btn:hover {
		}
	}
	//搜索
	.list_search {
		.search_view {
			.search_label {
			}
			.search_box {
				// 输入框
				:deep(.search_inp) {

				}
			}
		}
		.search_btn_view {
			// 搜索按钮
			.search_btn {
			}
			// 搜索按钮-悬浮
			.search_btn:hover {
			}
		}
	}
	.news_list_four {
		.news_left {
			.four_left_item{
				.time_box {
					.year{
					}
					.date{
					}
				}
			}
			.content{
				.news_title{
				}
				.news_text{
				}
			}
			
		}
		.news_right {
			.four_right_item {
				.img_box {
					img {
					}
				}
				.content {
					.news_title {
					}
				}
			}
		}
	}
	// animation
	.animation_box {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
		z-index: initial;
	}
	.animation_box:hover {
	}
	.animation_box img {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
		z-index: initial;
	}
	.animation_box img:hover {
	}
	// animation
	// 分页器
	.el-pagination {
		// 总页码
		:deep(.el-pagination__total) {
		}
		// 上一页
		:deep(.btn-prev) {
		}
		// 下一页
		:deep(.btn-next) {
		}
		// 上一页禁用
		:deep(.btn-prev:disabled) {
		}
		// 下一页禁用
		:deep(.btn-next:disabled) {
		}
		// 页码
		:deep(.el-pager) {
			// 数字
			.number {
			}
			// 数字悬浮
			.number:hover {
			}
			// 选中
			.number.is-active {
			}
		}
		// sizes
		:deep(.el-pagination__sizes) {
			.el-select {
				//去掉默认样式
				.select-trigger{
					height: 100%;
					.el-input{
						height: 100%;

					}
				}
			}
		}
		// 跳页
		:deep(.el-pagination__jump) {
			// 输入框
			.el-input {

			}
		}
	}
</style>
<style>

.news-page {
    padding: 20px calc(50% - 700px);
    width: 100%;
    position: relative;
    display: flex;
    flex-wrap: wrap;
}

.news-page .list_search{
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 20px auto;
    background: none;
    width: 100%;
    background: #fff;
    height: 60px;
    border: 1px solid var(--theme);
}
.news-page .list_search.el-form .search_view .search_box .search_inp {
    border: none;
}
.news-page .list_search .search_view{
    display: flex;
    align-items: center;
    justify-content: center;
    font-size:16px;
    
    flex: 1;
}
.news-page .list_search .search_view .search_label{
    white-space:nowrap;
    padding-left: 20px;
}
.news-page .list_search .search_view .search_box .el-input .el-input__inner{
    border:1px solid #ddd;
    padding:0 10px;
    height:38px;
    line-height:38px;
    background: #fff;
    border: none;
}
.news-page .list_search .search_btn_view{
    margin-left:10px;
}
.news-page .list_search.el-form .search_btn_view .search_btn{
    background:var(--theme);
    border:0px solid var(--theme);
    height: 60px;
    border-radius: 0;
    width: 120px;
    font-size: 18px;
}
.news-page .list_search .search_btn_view .search_btn:hover{
    opacity: 0.8;
}


.news-page .categorys{
    font-size:16px;
    background: var(--theme);
    padding: 10px 20px;
    display: flex;
    width: 100%;
    display: none;
}

.news-page .categorys .category{
    width: 120px;
    padding: 10px;
    margin: 8px;
    box-sizing: border-box;
    cursor: pointer;
    border-radius: 30px;
    color: #fff;
    text-align: center;
}


.news-page .news_detail{
    width: 100%;
}
.news-page .news_detail .news_detail_title{
    font-size: 24px;
    font-weight: bold;
    color: rgb(0, 0, 0);
}
.news-page .news_detail .news_detail_time{
    text-align: right;
    font-size: 16px;
    color: rgb(153, 153, 153);
    padding: 20px 0px 0px;
}
.news-page .news_detail .news_detail_content{
    margin-top:20px;
    text-align: left;
    font-size: 16px;
    line-height:1.8;
}


.news-page .news_top {
    display: flex;
    column-gap: 30px;
}


.news-page .five_top_item {flex: 1;border-radius: 8px;top: 0;position: relative;transition: top 0.3s;cursor: pointer;background: rgba(248, 246, 240, 1);}

.news-page .img_box {
    width: 100%;
    height: 460px;
}

.news-page img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.news-page .five_top_item .news_title {
    font-size: 18px;
    line-height: 30px;
}

.news-page .five_top_item .content {
    width: 100%;
    padding: 20px;
}

.news-page .news_text {display: -webkit-box;-webkit-line-clamp: 2;-webkit-box-orient: vertical;overflow: hidden;text-overflow: ellipsis;}

.news-page .news_bottom {
    margin-top: 30px;
}

.news-page .categorys .category.active,.news-page .categorys .category:hover {
    background: rgba(255, 207, 198, 1) !important;
    color: var(--theme) !important;
    box-shadow: 0px 0 0px 0px #BA6A5D, 0px 0 0px 0px #BA6A5D, inset 0px 0px 9px 0px #5E423D;
}

.news-page .six_item {
    width: 100%;
    display: flex;
    margin: 0px 0px 10px;
    border-width: 1px;
    border-style: solid;
    border-color: rgba(239, 236, 227, 1);
    border-image: initial;
    padding: 14px 0px;
    background: rgba(239, 236, 227, 1);
    cursor: pointer;
}

.news-page .time_box {
    width: 160px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    color: rgba(54, 49, 53, 1);
    background: var(--theme);
    height: 60px;
}

.news-page .year {color: #fff;}

.news-page .date {
    font-size: 30px;
    font-weight: 700;
    display: none;
}

.news-page .content {
    width: 100%;
    margin: 0;
    padding: 20px;
}

.news-page .news_title {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

.news-page .news_text {
    padding: 16px 0px 0px;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
    -webkit-line-clamp: 2;
    color: rgba(132, 132, 132, 1);
}

.news-page .six_item:hover {
    border: 1px solid var(--theme);
}

.news-page .six_item:hover .time_box {
    background: var(--theme);
    color: #fff;
}

.news-page .six_item:hover .content {
    color: var(--theme);
}


.news-page .search_box {
    flex: 1;
}

.hot_title {
    width: 100%;
    text-align: left;
    margin: 30px auto;
    font-size: 24px;
    color: #3092ac;
    min-height: 50px;
    line-height: 50px;
    position: relative;
}

.hot_title:after {
    position: absolute;
    content: '';
    width: 210px;
    height: 17px;
    background: linear-gradient(271deg, rgba(216, 216, 216, 0) 0%, RGBA(190, 223, 220, 1) 60%, #5BBCB4 100%);
    border-radius: 10px 10px 10px 10px;
    bottom: -14px;
    left: 0;
}

img.el-image__inner {
    width: 125px;
    height: 126px;
}

.hot_list {
    display: flex;
    gap: 20px 13px;
    flex-wrap: wrap;
}

.hot {
    width: 340px;
    height: 156px;
    display: flex;
    align-items: center;
    border: 5px solid var(--theme);
    padding: 10px;
}

.hot_img_view {
    margin-right: 10px;
}

.hot_text {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

.hot_content {
    width: 0;
    flex: 1;
}

.hot_view {
    padding: 30px 0;
}

.news_list_four {
    display: flex;
    column-gap: 20px;
}

.news_right {
    width: 520px;
    flex-shrink: 0;
}

.four_left_item {
    background: rgba(243, 245, 247, 1);
    display: flex;
    height: 109px;
}

.news_left {
    display: flex;
    flex-direction: column;
    row-gap: 20px;
}
</style>