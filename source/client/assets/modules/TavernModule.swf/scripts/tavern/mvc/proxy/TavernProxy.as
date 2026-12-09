package tavern.mvc.proxy
{
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.spirit.SpiritData;
   import game.items.framework.items.ItemFactory;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.pretigeHero.PrestigeHerosManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import tavern.mvc.view.TavernDialogHeroWin;
   import util.Globalization;
   
   public class TavernProxy extends Proxy
   {
      
      public static const NAME:String = "TavernProxy";
      
      public function TavernProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function getRecruitHerosList() : Array
      {
         return MainData.getInstance().tavernData.recruitHerosList;
      }
      
      public function addHeroID2RecruitList(param1:int) : void
      {
         MainData.getInstance().tavernData.addHeroID2RecruitList(param1);
      }
      
      public function addHero2RecruitList(param1:HeroData) : void
      {
         MainData.getInstance().tavernData.addHero2RecruitList(param1);
      }
      
      public function removeHero(param1:int) : HeroDetailData
      {
         return MainData.getInstance().tavernData.removeHero(param1);
      }
      
      public function recruitHero(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_RECRUIT,this.recruitHero_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_RECRUIT,new SocketCallback(NetConst.RE_HERO_RECRUIT,[param1]),param1);
      }
      
      private function recruitHero_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_RECRUIT,this.recruitHero_Handler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).removeHero(_loc2_);
            _loc3_ = new HeroDetailData(param1.data,null,true);
            _loc3_.status = 2;
            if(_loc3_.hid == 0)
            {
               _loc3_.curHp = _loc3_.maxHp;
            }
            GuideManager.getInstance().nextStep(Step.PUB,2);
            MainData.getInstance().groupData.addHero(_loc3_);
            facade.sendNotification(NoticeConst.SC_FRESHRECRUITHERO);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - HeroDataUtil.indexHeroRecruitPriceById(_loc2_);
         }
      }
      
      public function addPrestigeHero(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_ADDPRESTIGEHERO,this.addPrestigeHero_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_ADDPRESTIGEHERO,new SocketCallback(NetConst.RE_HERO_ADDPRESTIGEHERO,[param1]),param1);
      }
      
      public function fireHero(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_FIREHERO,this.fireHero_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_FIREHERO,new SocketCallback(NetConst.RE_HERO_FIREHERO,[param1]),param1);
      }
      
      private function fireHero_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:HeroDetailData = null;
         var _loc4_:* = undefined;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:SpiritData = null;
         var _loc8_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_FIREHERO,this.fireHero_Handler);
         if(param1.data == "bag_full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.15"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().groupData.indexHeroByHtid(_loc2_);
            if(Boolean(_loc3_.elveInfo) && _loc3_.elveInfo.elveid != 0)
            {
               _loc3_.elveInfo.elveid = 0;
               _loc5_ = MainData.getInstance().spiritGroupData.getForestSpiritList();
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  _loc7_ = _loc5_[_loc6_];
                  if(_loc7_.owner == _loc3_.hid)
                  {
                     _loc7_.owner = 0;
                     break;
                  }
                  _loc6_++;
               }
            }
            _loc3_.removeAllEquip();
            MainData.getInstance().groupData.removeHero(_loc3_);
            TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).addHero2RecruitList(_loc3_);
            facade.sendNotification(NoticeConst.SC_FRESHRECRUITHERO);
            facade.sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
            if(MainData.getInstance().ownFormationsData.available)
            {
               _loc8_ = int(MainData.getInstance().userData.cur_formation);
               if(MainData.getInstance().ownFormationsData.getFormationDataByID(_loc8_).hasHeroByID(_loc3_.hid))
               {
                  MainData.getInstance().ownFormationsData.heroLeaveTeam(_loc3_.hid);
                  sendNotification(NoticeConst.SC_FORMATION_UPDATE,_loc8_);
               }
               else
               {
                  MainData.getInstance().ownFormationsData.heroLeaveTeam(_loc3_.hid);
               }
            }
            for(_loc4_ in param1.data.grid)
            {
               MainData.getInstance().bagData.setGridItem(_loc4_,ItemFactory.creatItem(param1.data.grid[_loc4_]));
            }
         }
      }
      
      private function addPrestigeHero_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:TavernDialogHeroWin = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_ADDPRESTIGEHERO,this.addPrestigeHero_Handler);
         if(param1.error == "ok" && param1.data != "fail")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.data);
            TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).addHeroID2RecruitList(_loc2_);
            if(MainData.getInstance().tavernData.recuritedHero == _loc2_)
            {
               MainData.getInstance().tavernData.recuritedHero = 0;
            }
            sendNotification(NoticeConst.SC_ACTIVETHERO);
            _loc4_ = new TavernDialogHeroWin();
            _loc4_.setData(PrestigeHerosManager.getHerosByHeroTempID(_loc2_));
            _loc4_.x = (Core.stgW - _loc4_.width) / 2;
            _loc4_.y = (Core.stgH - _loc4_.height) / 2;
            Core.mainView["popContainer"].addChild(_loc4_);
            GuideManager.getInstance().nextStep(Step.PUB,5);
         }
      }
   }
}

