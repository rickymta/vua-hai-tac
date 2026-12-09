package game.modules.user.model
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HeroPreciouseInheritProxy extends Proxy
   {
      
      public static const NAME:String = "HeroPreciouseInheritProxy";
      
      public function HeroPreciouseInheritProxy()
      {
         super(NAME);
      }
      
      public function sendInheritToServer(param1:RequestInheritPreciouseADT) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERITAGE_GOODWILL,new SocketCallback(NetConst.CS_HERITAGE_GOODWILL,[param1]),param1.from,param1.to,param1.type);
      }
      
      private function handleInherit(param1:SocketDataEvent) : void
      {
         var _loc2_:RequestInheritPreciouseADT = null;
         var _loc3_:HeroDetailData = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:AutoLoadSwfAnimationADT = null;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         if(param1.data.ret == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            if(!_loc2_)
            {
               throw new Error("handleInherit error::bug id : 2012-9-4 15:42:12");
            }
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_.from);
            _loc3_.changeHeritage(true);
            _loc4_ = MainData.getInstance().groupData.indexHeroByid(_loc2_.to);
            _loc4_.addExpToGoodWill(_loc2_.inheritExp,false);
            ++MainData.getInstance().userData.goodwillInheritUsedTime;
            if(_loc2_.type == 1)
            {
               var _loc10_:int = 0;
               var _loc11_:* = param1.data.res.grid;
               for(_loc9_ in _loc11_)
               {
                  _loc8_ = int(_loc9_);
                  _loc7_ = param1.data.res.grid[_loc9_];
               }
               _loc6_ = ItemFactory.creatItem(_loc7_);
               MainData.getInstance().bagData.userBag.addGrid(_loc8_,_loc6_);
               if(_loc8_ != _loc2_.itemGid)
               {
                  MainData.getInstance().bagData.userBag.addGrid(_loc2_.itemGid,null);
               }
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.goldCost;
            }
            _loc5_ = new AutoLoadSwfAnimationADT();
            _loc5_.className = "preciouseInheritSuccessAnimation";
            _loc5_.swfPath = "swfs/groupHero/preciouseInheritSuccess.swf";
            _loc5_.stagePostion = new Point(Core.stgW / 2,Core.stgH / 2);
            sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc5_);
            if(!MainData.getInstance().groupData.hasHeroCanPreciouseInherit)
            {
               this.sendNotification(NoticeConst.CLOSE_PRECISOUE_INHERIT_WINDOW);
            }
            this.sendNotification(NoticeConst.PRECIOUSE_INHERIT_SUCCESS,_loc2_);
         }
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERITAGE_GOODWILL,this.handleInherit);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERITAGE_GOODWILL,this.handleInherit);
      }
   }
}

