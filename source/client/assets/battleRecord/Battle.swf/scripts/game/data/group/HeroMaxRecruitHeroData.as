package game.data.group
{
   import game.Environment;
   import game.data.BindableData;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public final class HeroMaxRecruitHeroData extends BindableData
   {
      
      public var maxRecruitHeroNum:uint = 10;
      
      public function HeroMaxRecruitHeroData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_MAX_RECRUIT_HERO_NUM;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.maxRecruitHeroNum = uint(param1);
         MainData.getInstance().groupData.maxHeroNum = this.maxRecruitHeroNum;
      }
      
      public function getMaxRecruitHeroNum() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_MAX_RECRUIT_HERO_NUM,this.handleGetMaxHeroNumCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MAX_RECRUIT_HERO_NUM,new SocketCallback(NetConst.CS_HERO_MASTER_TRANSFER));
      }
      
      public function extendMaxRecruitHeroNum(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_OPEN_HERO_POS,this.handleExtendMaxHeroNumCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_HERO_POS,new SocketCallback(NetConst.CS_OPEN_HERO_POS,[param1]),param1);
      }
      
      private function handleGetMaxHeroNumCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GET_MAX_RECRUIT_HERO_NUM,this.handleGetMaxHeroNumCallBack);
         if(param1.error == "ok")
         {
            this.maxRecruitHeroNum = uint(param1.data);
            MainData.getInstance().groupData.maxHeroNum = this.maxRecruitHeroNum;
            AppFacade.instance.sendNotification(NoticeConst.MAX_RECRUIT_HERO_NUM_GET_SUCCESS);
         }
      }
      
      private function handleExtendMaxHeroNumCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:uint = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_OPEN_HERO_POS,this.handleExtendMaxHeroNumCallBack);
         if(Boolean(param1.error == "ok" && param1.callbackParames as Array) && Boolean((param1.callbackParames as Array)[0] >= 0) && MainData.getInstance().userData.gold_num - _loc3_ >= 0)
         {
            _loc2_ = int((param1.callbackParames as Array)[0]);
            _loc3_ = Environment.OPEN_RECRUIT_HERO_PRICE * (_loc2_ + 1);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            ++this.maxRecruitHeroNum;
            MainData.getInstance().groupData.maxHeroNum = this.maxRecruitHeroNum;
            AppFacade.instance.sendNotification(NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.98"),
               "textFormat":TextFormatLib.red_12px
            });
         }
      }
   }
}

