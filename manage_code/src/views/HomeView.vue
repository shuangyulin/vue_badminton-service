<template>
	<div class="home_view">
		<div class="projectTitle">欢迎使用 {{projectName}}</div>
		<div class="card_list">
		</div>
	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance
	} from 'vue';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	const init=()=>{
	}
	init()
</script>
<style lang="scss" scoped>
	// 首页盒子
	.home_view {
	}
	.home_view .projectTitle{
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
	
	// 总数盒子
	.count_list{
		// 总数card
		.card_view {
			// card头部
			.el-card__header {
				// 头部盒子
				.index_card_head {
					// 标题
					.card_head_title {
					}
					// 按钮盒子
					.card_head_right {
						// 按钮
						.el-icon {
						}
					}
				}
			}
			// body
			.el-card__body {
				// body盒子
				.count_item{
					// 总数标题
					.count_title{
					}
					// 总数数字
					.count_num{
					}
				}
			}
		}
	}

	// 统计图盒子
	.card_list {
		// 统计图card
		.card_view {
			// 头部
			.el-card__header {
				// 头部盒子
				.index_card_head {
					// 标题
					.card_head_title {
					}
					// 按钮盒子
					.card_head_right {
						// 按钮
						.el-icon{
						}
					}
				}
			}
			// body
			.el-card__body {
				// body盒子
				.card_item{
				}
			}
		}
	}
</style>
<style>
.home_view .projectTitle {
    display: none;
}

.home_view .el-card__header {display: none;}

.home_view .count_list {
    display: flex;
    column-gap: 30px;
    order: 1;
    flex: 1;
}

.home_view {
    padding: 20px;
    display: flex;
    flex-wrap: wrap;
    row-gap: 30px;
    column-gap: 30px;
}

.home_view .count_list .card_view {
    flex: 1;
    height: 100px;
}

.home_view .count_title {
    font-weight: 400;
    font-size: 14px;
    order: 1;
    color: #969696;
}

.home_view .count_num {font-size: 30px;color: #000000;}

.home_view .count_item {
    display: flex;
    flex-direction: column;
}

.home_view .card_list {
    order: 3;
    display: grid;
    grid-template-columns: 1fr 1fr;
    column-gap: 30px;
    row-gap: 30px;
    position: relative;
    width: 100%;
}

.count_list .el-card:nth-child(4n+1) .el-card__body:after {
    content: '';
    width: 50px;
    height: 50px;
    position: absolute;
    right: 26px;
    top: 26px;
    background-image: url(http://clfile.zggen.cn/20240921/0483c336d5dc4fd2b62e62771a511e9a.webp);
    background-size: 100% 100%;
}
.count_list .el-card:nth-child(4n+2) .el-card__body:after {
    content: '';
    width: 50px;
    height: 50px;
    position: absolute;
    right: 26px;
    top: 26px;
    background-image: url(http://clfile.zggen.cn/20240921/ed5402695f084f8592af6329b8f71ac6.webp);
    background-size: 100% 100%;
}
.count_list .el-card:nth-child(4n+3) .el-card__body:after {
    content: '';
    width: 50px;
    height: 50px;
    position: absolute;
    right: 26px;
    top: 26px;
    background-image: url(http://clfile.zggen.cn/20240921/ecff31b1659b443aa5d45c5aa74fd1da.webp);
    background-size: 100% 100%;
}
.count_list .el-card:nth-child(4n+4) .el-card__body:after {
    content: '';
    width: 50px;
    height: 50px;
    position: absolute;
    right: 26px;
    top: 26px;
    background-image: url(http://clfile.zggen.cn/20240921/d89a778e4e8b4835b04c9eaa900a3622.webp);
    background-size: 100% 100%;
}
.count_list .el-card__body {
    position: relative;
}
.home-calendar{
  border: 0px solid rgb(238, 238, 238);
  box-shadow: rgba(0, 0, 0, 0.1) 0px 0px 0px;
  margin: 0px auto 30px;
  border-radius: 0px;
  color: rgb(102, 102, 102);
  background: none;
  width: calc(100% - 310px);
  font-size: inherit;
  height: auto;
}
.home-calendar .header{
  padding: 17px 40px;
  border-color: rgba(126, 96, 16, 0.1);
  flex-wrap: wrap;
  background: linear-gradient(90deg, rgb(203, 237, 255) 0%, rgb(132, 251, 255) 50%, rgb(184, 223, 166) 100%);
  border-width: 0px 0px 1px;
  display: flex;
  width: 100%;
  border-style: solid;
  justify-content: space-between;
  height: auto;
}
.home-calendar .header .btn{
  cursor: pointer;
  border: 0px solid rgb(153, 153, 153);
  padding: 0px 0px 0px 12px;
  align-items: center;
  color: rgb(102, 102, 102);
  border-radius: 4px;
  display: flex;
  width: auto;
  font-size: inherit;
  justify-content: center;
}
.home-calendar .header .title{
  padding: 0px 10px;
  font-size: 24px;
  align-items: center;
  justify-content: center;
  display: flex;
  color: rgb(51, 51, 51);
}
.home-calendar table{
  width: 100%;
  padding: 0px 0px 20px;
  height: auto;
}
.home-calendar tbody,thead{
  width: 100%;
}
.home-calendar tr{
  width: 100%;
  align-items: center;
  justify-content: center;
  display: flex;
}
.home-calendar th{
  align-items: center;
  flex: 1;
  display: flex;
  line-height: 50px;
  justify-content: center;
}
.home-calendar td{
  cursor: pointer;
  padding: 6px 12px 12px;
  flex: 1;
  display: flex;
  justify-content: center;
  text-align: center;
}
.home-calendar {
    order: 2;
    width: 100%;
    margin: 0;
    height: 435px;
    background: #fff;
    padding: 20px;
}
.home-calendar .header {
    background: linear-gradient( 135deg, #31E0FF 0%, #6CACFF 100%);
    border-radius: 10px 10px 10px 10px;
}

.home-calendar .header * {
    color: #fff!important;
}

.home-calendar table {
    font-size: 12px;
    line-height: 12px;
}
</style>
