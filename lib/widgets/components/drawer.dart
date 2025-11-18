import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(161, 32, 32, 32),

      child: ListView(
        children: [
          ListTile(
            title: Text("ホーム", style: TextStyle(color: Colors.white)),
            leading: Icon(Icons.home_rounded, color: Colors.white),
            onTap: () => context.go('/'),
          ),
          ExpansionTile(
            title: Text("インベントリー", style: TextStyle(color: Colors.white)),
            leading: Icon(Icons.inventory, color: Colors.white),
            collapsedIconColor: Colors.white,
            children: [
              ListTile(
                title: Text("インベントリー", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.inventory_2_outlined),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("全てのアイテム", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.photo_album_rounded),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("カテゴリ", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.category),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("消耗品", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.local_drink),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("道具", style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.build),
                iconColor: Colors.white,
                onTap: () => context.go('/counter'),
              ),
              ListTile(
                title: Text("レアアイテム", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.stars),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("お気に入り", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.favorite),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text(
                  "最近追加されたアイテム",
                  style: TextStyle(color: Colors.white70),
                ),
                leading: Icon(Icons.history),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("スキャナー", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.qr_code_scanner),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("統計", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.stairs_outlined),
                iconColor: Colors.white70,
              ),
            ],
          ),
          ExpansionTile(
            title: Text("カード", style: TextStyle(color: Colors.white)),
            leading: Icon(Icons.view_carousel_outlined, color: Colors.white),
            collapsedIconColor: Colors.white,
            children: [
              ListTile(
                title: Text(
                  "マイコレクション",
                  style: TextStyle(color: Colors.white70),
                ),
                leading: Icon(Icons.collections_bookmark),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("レアリティ順", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.grade),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("シリーズ別", style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.apps),
                iconColor: Colors.white,
                onTap: () => context.go('/players'),
              ),
              ListTile(
                title: Text("カードを追加", style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.add_circle_outline),
                iconColor: Colors.white,
                onTap: () => context.go('/settings'),
              ),
              ListTile(
                title: Text("重複カード", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.copy_all),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("トレード", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.swap_horiz),
                iconColor: Colors.white70,
              ),
            ],
          ),
          ExpansionTile(
            title: Text("設定", style: TextStyle(color: Colors.white)),
            leading: Icon(Icons.settings, color: Colors.white),
            collapsedIconColor: Colors.white,
            children: [
              ListTile(
                title: Text("表示", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.display_settings),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("テーマ", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.palette),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("通知", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.notifications_active),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("バックアップ", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.cloud_upload),
                iconColor: Colors.white70,
              ),
            ],
          ),
          ExpansionTile(
            title: Text("アカウント", style: TextStyle(color: Colors.white)),
            leading: Icon(Icons.account_circle, color: Colors.white),
            collapsedIconColor: Colors.white,
            children: [
              ListTile(
                title: Text("プロフィール", style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.person),
                iconColor: Colors.white,
                onTap: () => context.go('/profile'),
              ),
              ListTile(
                title: Text("実績", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.emoji_events),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("フレンド", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.share),
                iconColor: Colors.white70,
              ),
              ListTile(
                title: Text("ドキ", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.sync),
                iconColor: Colors.white70,
              ),
              ExpansionTile(
                title: Text("セキュリティ", style: TextStyle(color: Colors.white70)),
                leading: Icon(Icons.lock),
                iconColor: Colors.white70,
                collapsedIconColor: Colors.white70,
                children: [
                  ListTile(
                    title: Text(
                      "二段階認証",
                      style: TextStyle(color: Colors.white70),
                    ),
                    leading: Icon(Icons.security),
                    iconColor: Colors.white70,
                  ),
                  ListTile(
                    title: Text("メール", style: TextStyle(color: Colors.white70)),
                    leading: Icon(Icons.email),
                    iconColor: Colors.white70,
                  ),
                  ListTile(
                    title: Text(
                      "パスヲード",
                      style: TextStyle(color: Colors.white70),
                    ),
                    leading: Icon(Icons.password),
                    iconColor: Colors.white70,
                  ),
                ],
              ),
              ListTile(
                title: Text("ログオウト", style: TextStyle(color: Colors.redAccent)),
                leading: Icon(Icons.logout),
                iconColor: Colors.redAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
