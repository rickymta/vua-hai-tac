package game.modules.user.model
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.ItemFactory;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HeroNatureSkillProxy extends Proxy
   {
      
      public static const NAME:String = "HeroNatureSkillProxy";
      
      public function HeroNatureSkillProxy(param1:Object = null)
      {
         super(NAME);
      }
      
      public function getFailTimes(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_GETTALNETSKILLINFO,this.getFailTimesHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_GETTALNETSKILLINFO,new SocketCallback(NetConst.RE_HERO_GETTALNETSKILLINFO),param1);
      }
      
      private function getFailTimesHandler(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_HERO_NATURE_SKILL_TIMES,param1.data);
         }
      }
      
      public function heroUp(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_TALNETSKILLLEVELUP,this.heroUpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_TALNETSKILLLEVELUP,new SocketCallback(NetConst.RE_HERO_TALNETSKILLLEVELUP,[param1]),param1);
      }
      
      private function heroUpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:HeroDetailData = null;
         var _loc4_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_TALNETSKILLLEVELUP,this.heroUpHandler);
         if(param1.data.isSuccess == 1)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_);
            _loc3_.skillLevel = param1.data.newlevel;
            for(_loc4_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc4_),ItemFactory.creatItem(param1.data.bagInfo[_loc4_]));
            }
            sendNotification(NoticeConst.SC_HERO_NATURE_SKILL_UP,param1.data);
            sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,_loc2_);
            sendNotification(NoticeConst.SC_EMOYINZIFRUIT_OPERATE,_loc3_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"Nâng cấp thành công",
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_);
            _loc3_.skillLevel = param1.data.newlevel;
            for(_loc4_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc4_),ItemFactory.creatItem(param1.data.bagInfo[_loc4_]));
            }
            sendNotification(NoticeConst.SC_HERO_NATURE_SKILL_UP,param1.data);
            sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,_loc2_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"Nâng cấp thất bại",
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

