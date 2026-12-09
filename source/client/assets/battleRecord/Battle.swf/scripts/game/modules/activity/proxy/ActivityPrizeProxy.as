package game.modules.activity.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ActivityPrizeProxy extends Proxy
   {
      
      public static const NAME:String = "activity.proxy.ActivityPrizeProxy";
      
      private var _treeGrown:Number;
      
      private var _myRank:int;
      
      private var _myUnionRank:int;
      
      private var _isGetMyRank:Boolean;
      
      private var _isGetMyUnionRank:Boolean;
      
      public function ActivityPrizeProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      private function addPrize(param1:int, param2:Object) : void
      {
         var prizeXml:XML = null;
         var lv:int = 0;
         var rewardStr:String = null;
         var getItemArr:Array = null;
         var itemStr:String = null;
         var key:* = undefined;
         var tempId:int = 0;
         var num:int = 0;
         var itemColorName:String = null;
         var item:game.items.framework.items.Item = null;
         var prizeId:int = param1;
         var bagInfo:Object = param2;
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         lv = MainData.getInstance().groupData.roleModle.level;
         rewardStr = Globalization.getString("equipment.11");
         if(int(prizeXml.@reward_belly) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.5"),lv * int(prizeXml.@reward_belly)) + "\n";
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + lv * int(prizeXml.@reward_belly);
         }
         if(int(prizeXml.@reward_experience) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.6"),lv * int(prizeXml.@reward_experience)) + "\n";
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + lv * int(prizeXml.@reward_experience);
         }
         if(int(prizeXml.@reward_gold) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.7"),int(prizeXml.@reward_gold)) + "\n";
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(prizeXml.@reward_gold);
         }
         if(int(prizeXml.@reward_prestige) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.11"),int(prizeXml.@reward_prestige)) + "\n";
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(prizeXml.@reward_prestige);
         }
         if(int(prizeXml.@reward_execution) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.8"),int(prizeXml.@reward_execution)) + "\n";
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(prizeXml.@reward_execution);
         }
         if(int(prizeXml.@reward_soul) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("activity.64"),int(prizeXml.@reward_soul)) + "\n";
            MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + int(prizeXml.@reward_soul);
         }
         if(int(prizeXml.@reward_honour) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("activity.65"),int(prizeXml.@reward_honour)) + "\n";
         }
         if(prizeXml.@reward_items != "")
         {
            getItemArr = prizeXml.@reward_items.split(",");
            for each(itemStr in getItemArr)
            {
               tempId = int(itemStr.split("|")[0]);
               num = int(itemStr.split("|")[1]);
               itemColorName = MessageReceive.getItemColorName(tempId);
               rewardStr += StringUtil.substitute(Globalization.getString("ServiceChallenge.80"),itemColorName,num) + "\n";
            }
            ;
            for(key in bagInfo)
            {
               item = ItemFactory.creatItem(bagInfo[key]);
               MainData.getInstance().bagData.getBagByGridIndex(key).addGrid(key,item);
            }
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":rewardStr,
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      public function get treeGrown() : Number
      {
         return this._treeGrown;
      }
      
      public function get myRank() : int
      {
         return this._myRank;
      }
      
      public function get myUnionRank() : int
      {
         return this._myUnionRank;
      }
      
      public function get isGetMyRank() : Boolean
      {
         return this._isGetMyRank;
      }
      
      public function get isGetMyUnionRank() : Boolean
      {
         return this._isGetMyUnionRank;
      }
      
      public function getWorldTreePrizeInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_RANK_INFO,this.getMyRankBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_RANK_INFO,new SocketCallback(NetConst.RE_WORLD_TREE_RANK_INFO));
      }
      
      private function getMyRankBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_RANK_INFO,this.getMyRankBack);
         if(param1.data != "err")
         {
            this._treeGrown = param1.data.tree_exp;
            _loc2_ = param1.data.guild;
            this._myUnionRank = int(_loc2_.rank.rank);
            _loc3_ = param1.data.user;
            this._myRank = int(_loc3_.rank.rank);
            sendNotification(NoticeConst.SC_WORLD_PRIZE_INFO);
         }
      }
      
      public function getTeamChallengePrize(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_TEAM_CHALLENGE_PRIZE,this.getTeamChallengePrizeBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_TEAM_CHALLENGE_PRIZE,new SocketCallback(NetConst.RE_GET_TEAM_CHALLENGE_PRIZE,[param1]),param1);
      }
      
      private function getTeamChallengePrizeBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_TEAM_CHALLENGE_PRIZE,this.getTeamChallengePrizeBack);
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data != "err")
         {
            MainData.getInstance().teamChallengeData.isGetArenaPrize = true;
            this.addPrize(_loc2_,param1.data);
            sendNotification(NoticeConst.SC_TEAM_CHALLENGE_GETPRIZE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

