package game.modules.union.proxys
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class UnionProxy extends Proxy
   {
      
      public static const NAME:String = "UnionProxy";
      
      private var _unionName:String;
      
      private var gold:int;
      
      private var unionName:String;
      
      public function UnionProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_JOINUNION,this.getJoinUnion);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_SETJOB,this.setJob);
      }
      
      private function setJob(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get jon error !");
         }
         this.sendNotification(NoticeConst.UNION_SET_JOB,param1.data);
      }
      
      private function getJoinUnion(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get JoinUnion error !");
         }
         MainData.getInstance().userData.guild_id = int(param1.data.guildId);
         MainData.getInstance().userData.guild_name = param1.data.guildName;
         this.sendNotification(NoticeConst.JOINUNION);
      }
      
      public function getUnionList(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_WORLDUNION_LIST,this.getUnionListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WORLDUNION_LIST,new SocketCallback(NetConst.CS_GET_WORLDUNION_LIST),param1[0],param1[1]);
      }
      
      private function getUnionListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get world error !");
         }
         this.sendNotification(NoticeConst.SET_UNIONLIST,param1.data);
      }
      
      public function getApplyUnionList() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_PERSONAL_APPLYLIST,this.getUnionApplyListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PERSONAL_APPLYLIST,new SocketCallback(NetConst.CS_GET_PERSONAL_APPLYLIST));
      }
      
      private function getUnionApplyListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get apply list error !");
         }
         this.sendNotification(NoticeConst.SET_UNIONAPPLYLIST,param1.data);
      }
      
      public function getUinonInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_UNION_INFO_BYID,this.getUnionInfoByIDResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_UNION_INFO_BYID,new SocketCallback(NetConst.CS_GET_UNION_INFO_BYID),param1);
      }
      
      private function getUnionInfoByIDResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get union info error !");
         }
         this.sendNotification(NoticeConst.SET_UNION_INFO_BYID,param1.data);
      }
      
      public function createUnion(param1:String) : void
      {
         this._unionName = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CREATE_UNION,this.createUnionResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CREATE_UNION,new SocketCallback(NetConst.CS_CREATE_UNION),param1,Globalization.getString("union.141"),Globalization.getString("union.141"));
      }
      
      private function createUnionResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("create union error !");
         }
         if(param1.data.err == "ok")
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - param1.data.cost;
            MainData.getInstance().userData.guild_id = int(param1.data.guildId);
            MainData.getInstance().userData.guild_name = this._unionName;
            this.sendNotification(NoticeConst.CREATE_UNION_RESULT);
         }
         else if(param1.data.err == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.chuangjiancuowu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.err == "harmony")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.chuangjianminganci,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.err == "exceed")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.chuangjianshangxian,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.err == "used")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beishiyong,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.err == "lack_money")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.youxibibuzu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function applyUnion(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_APPLY_UNION,this.applyUnionResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_APPLY_UNION,new SocketCallback(NetConst.CS_APPLY_UNION),param1);
      }
      
      private function applyUnionResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Number = NaN;
         if(param1.error != "ok")
         {
            throw new Error("apply union error !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.shenqingchenggong,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.UNION_APPLY_RESULT);
         }
         else if(param1.data == "exceed")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.shenqingchaoguoshangxian,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "diff_group")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.butongzhiyingshenqing,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data != "0")
         {
            _loc2_ = Number(param1.data);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("union.156"),int(_loc2_ / 60 % 60),int(_loc2_ % 60)),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function unApplyUnion(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNAPPLY_UNION,this.unApplyUnionResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNAPPLY_UNION,new SocketCallback(NetConst.CS_UNAPPLY_UNION),param1);
      }
      
      private function unApplyUnionResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("unapply union error !");
         }
         this.getApplyUnionList();
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.quxiaoshenqingchenggong,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      public function applyList(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_APPLY_LIST,this.applyListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_APPLY_LIST,new SocketCallback(NetConst.CS_APPLY_LIST),param1[0],param1[1]);
      }
      
      private function applyListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get apply list error !");
         }
         this.sendNotification(NoticeConst.SET_APPLY_List,param1.data);
      }
      
      public function getUnionInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_INFO,this.getUnionInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_INFO,new SocketCallback(NetConst.CS_UNION_INFO));
      }
      
      private function getUnionInfoResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get union error !");
         }
         facade.retrieveProxy(GuildInfoProxy.NAME).setData(param1.data);
         this.sendNotification(NoticeConst.SET_UNIONINFO,param1.data);
      }
      
      public function updatePost(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_UPDATEPOST,this.updatePostResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_UPDATEPOST,new SocketCallback(NetConst.CS_UNION_UPDATEPOST),param1);
      }
      
      private function updatePostResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("update post error !");
         }
         this.getUnionInfo();
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.xiugaigonggao,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      public function updateSlogan(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_UPDATESLOGAN,this.updateSloganResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_UPDATESLOGAN,new SocketCallback(NetConst.CS_UNION_UPDATESLOGAN),param1);
      }
      
      private function updateSloganResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("update slogan error !");
         }
         this.getUnionInfo();
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.xiugaixuanyan,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      public function agree(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_AGREE,this.agreeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_AGREE,new SocketCallback(NetConst.CS_UNION_AGREE),param1);
      }
      
      private function agreeResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("agres error !");
         }
         if(param1.data == "ok")
         {
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
         }
         else if(param1.data == "exceed")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.renshuchaoguoshangxian,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "dispatched")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.yijingchuli,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         this.sendNotification(NoticeConst.UNION_UPDATEREQUEST);
      }
      
      public function refuse(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_REFUSE,this.refuseResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_REFUSE,new SocketCallback(NetConst.CS_UNION_REFUSE),param1);
      }
      
      private function refuseResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("refuse error !");
         }
         if(param1.data != "ok")
         {
            if(param1.data == "dispatched")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.yijingchuli,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
         this.sendNotification(NoticeConst.UNION_UPDATEREQUEST);
      }
      
      public function getUnionMember(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_GETMEMBERARENALIST,this.getMemberListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_GETMEMBERARENALIST,new SocketCallback(NetConst.CS_UNION_GETMEMBERARENALIST),param1[0],param1[1]);
      }
      
      private function getMemberListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get member list error !");
         }
         this.sendNotification(NoticeConst.SET_UNION_MEMBERLIST,param1.data);
         this.sendNotification(NoticeConst.SET_MAILUNIONMEMBER,param1.data);
      }
      
      public function buyMemberNum(param1:int) : void
      {
         this.gold = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_BUYMEMBERNUM,this.buyMemberNumResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_BUYMEMBERNUM,new SocketCallback(NetConst.CS_UNION_BUYMEMBERNUM),param1);
      }
      
      private function buyMemberNumResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("购买公会人数上限错误 !");
         }
         if(param1.data == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.gold;
            this.sendNotification(NoticeConst.SET_BUYMEMBERNUM);
         }
         else if(param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.goumaishangxian,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "no_gold")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.jinbibuzu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function buyEmblem(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_BUYEMBLEM,this.bugEmblemResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_BUYEMBLEM,new SocketCallback(NetConst.CS_UNION_BUYEMBLEM),param1);
      }
      
      private function bugEmblemResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("购买公会会徽错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.huihuigoumai,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.GET_UNIONINFO);
         }
         else if(param1.data == "bought")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.yijinggoumai,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "lack_reward_point")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.jifenbuzu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function setDefaultEmblem(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_SET_DEFAULT_EMBLEM,this.setDefaultEmblemResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_SET_DEFAULT_EMBLEM,new SocketCallback(NetConst.CS_UNION_SET_DEFAULT_EMBLEM),param1);
      }
      
      private function setDefaultEmblemResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("设置公会默认会徽错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.shezhihuihui,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.GET_UNIONINFO);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.shezhihuihuishibai,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function kickMember(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_KICKMEMBER,this.kickMemberResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_KICKMEMBER,new SocketCallback(NetConst.CS_UNION_KICKMEMBER),param1);
      }
      
      private function kickMemberResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("踢出会员失败错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.tichuchengyuan,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.tichuchengyuanshibai,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function transferLeader(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_TRANSPRESIDENT,this.transferLeaderResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_TRANSPRESIDENT,new SocketCallback(NetConst.CS_UNION_TRANSPRESIDENT),param1[0],param1[1]);
      }
      
      private function transferLeaderResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("会长转让错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
            this.getUnionInfo();
            sendNotification(NoticeConst.UNION_SET_JOB,[0]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.zhuanranghuizhangchenggong,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         else if(param1.data == "no_member")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.bushichengyuan,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "err_passwd")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.153"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.zhuanrangshibai,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function setlViceLeader(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_SETVICEPRESIDENT,this.setViceLeaderLeaderResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_SETVICEPRESIDENT,new SocketCallback(NetConst.CS_UNION_SETVICEPRESIDENT),param1);
      }
      
      private function setViceLeaderLeaderResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("设置副会长错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fuhuizhangchenggong,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
         }
         else if(param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fuhuizhangman,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "no_member")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.bushichengyuan,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fuhuizhangcuowu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function cancelViceLeader(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_UNSETVICEPRESIDENT,this.cancelViceLeaderResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_UNSETVICEPRESIDENT,new SocketCallback(NetConst.CS_UNION_UNSETVICEPRESIDENT),param1);
      }
      
      private function cancelViceLeaderResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("取消副会长错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fuhuizhangquxiao,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fuhuizhangquxiaocuowu,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function quit(param1:String) : void
      {
         this.unionName = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_QUIT,this.quitResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_QUIT,new SocketCallback(NetConst.CS_UNION_QUIT));
      }
      
      private function quitResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("退出公会错误 !");
         }
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.tuichugonghuichenggong,this.unionName),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            MainData.getInstance().userData.guild_id = 0;
            MainData.getInstance().userData.guild_name = "";
            this.sendNotification(NoticeConst.UNION_QUIT_RESULT,false);
            this.sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.tuichugonghuishibai,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function getUnionByName(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNION_GETGUILDBYNAME,this.getUnionByNameResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_GETGUILDBYNAME,new SocketCallback(NetConst.CS_UNION_GETGUILDBYNAME),param1[0],param1[1],param1[2]);
      }
      
      private function getUnionByNameResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("搜索公会错误 !");
         }
         this.sendNotification(NoticeConst.SET_UNIONLIST,param1.data);
      }
      
      public function quitUnionByLeader(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_DISMISS,this.quitUnionByLeaderResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DISMISS,new SocketCallback(NetConst.CS_DISMISS),param1);
      }
      
      private function quitUnionByLeaderResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("会长退出工会 错误!");
         }
         if(param1.data == "ok")
         {
            MainData.getInstance().userData.guild_id = 0;
            MainData.getInstance().userData.guild_name = "";
            this.sendNotification(NoticeConst.QUIT_BYLEADER,param1.data);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.135"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         else if(param1.data == "member")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.136"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "err_passwd")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.153"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function resetPassword(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_MODIFYPASSWD,this.resetPasswordResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MODIFYPASSWD,new SocketCallback(NetConst.CS_MODIFYPASSWD),param1[0],param1[1]);
      }
      
      public function resetPasswordResult(param1:SocketDataEvent) : void
      {
         if(param1.data == true)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.154"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.155"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function impeach() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_IMPEACH,this.impeachResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_IMPEACH,new SocketCallback(NetConst.CS_IMPEACH));
      }
      
      public function impeachResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("弹劾会长错误!");
         }
         if(param1.data == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - 100;
            sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
            this.sendNotification(NoticeConst.UNION_UPDATEMEMBER);
            this.getUnionInfo();
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.137"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         else if(param1.data == "time")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.138"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "gold")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.139"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "self")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.140"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data == "guildwar")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.157"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function changeUnionName(param1:int, param2:String, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNION_CHANGE_NAME,this.changeUnionNameBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_CHANGE_NAME,new SocketCallback(NetConst.RE_UNION_CHANGE_NAME,[param2,param3,param1]),param2,param1);
      }
      
      private function changeUnionNameBack(param1:SocketDataEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:* = undefined;
         var _loc7_:game.items.framework.items.Item = null;
         var _loc2_:String = param1.callbackParames[0];
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:int = int(param1.callbackParames[2]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_USERNAME,this.changeUnionNameBack);
         if(param1.data != "err")
         {
            if(param1.data == "duplication")
            {
               _loc5_ = Globalization.getString("unionNamechange.13");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(param1.data == "invalid_char")
            {
               _loc5_ = Globalization.getString("unionNamechange.14");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(param1.data == "guildwarTime")
            {
               _loc5_ = Globalization.getString("unionNamechange.10");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            MainData.getInstance().guildData.name = _loc2_;
            if(_loc4_ == 1)
            {
               for(_loc6_ in param1.data)
               {
                  _loc7_ = ItemFactory.creatItem(param1.data[_loc6_]);
                  MainData.getInstance().bagData.getBagByGridIndex(_loc6_).addGrid(_loc6_,_loc7_);
               }
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            }
            sendNotification(NoticeConst.SC_UNION_NAME_CHANGE,_loc2_);
            _loc5_ = Globalization.getString("unionNamechange.1");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            _loc5_ = Globalization.getString("changeName.18");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

