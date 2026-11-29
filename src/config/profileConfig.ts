import type { ProfileConfig } from "../types/profileConfig";

export const profileConfig: ProfileConfig = {
	avatar: "/assets/avatar.webp",
	name: "Linden Li",
	bio: "这是一个简介。",
	// 社交链接：url 以 "copy:" 开头时渲染成"点击复制"按钮（适合邮箱、微信号）
	// TODO 把下面四个占位值换成你自己的账号
	links: [
		{
			name: "GitHub",
			url: "https://github.com/your-username",
			icon: "fa7-brands:github",
		},
		{
			name: "Bilibili",
			url: "https://space.bilibili.com/your-uid",
			icon: "simple-icons:bilibili",
		},
		{
			name: "邮箱",
			url: "copy:you@example.com",
			icon: "material-symbols:mail",
		},
		{
			name: "微信",
			url: "copy:your-wechat-id",
			icon: "simple-icons:wechat",
		},
	],
};
