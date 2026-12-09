package expeditionWord.proxy
{
   import expeditionWord.view.ExpeditionGoldPrizeWin;
   import expeditionWord.view.ExpeditionPrizeWin;
   import expeditionWord.view.ExpeditionWordBuffWin;
   import expeditionWord.view.ExpeditionWordSureWin;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.expeditionWorld.ExpeditionWorldManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.openModule;
   
   public class ExpeditionWordProxy extends Proxy
   {
      
      public static const NAME:String = "ExpeditionWordProxy";
      
      private var heroArr:Object = {};
      
      public var winGold:ExpeditionGoldPrizeWin;
      
      public var buffWin:ExpeditionWordBuffWin;
      
      private var curLevel:int;
      
      public function ExpeditionWordProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getMonsterInfo(param1:Object, param2:int = 0) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETBATTLEINFO,this.getMonsterInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETBATTLEINFO,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETBATTLEINFO,[param1]),param1,param2);
      }
      
      private function getMonsterInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ExpeditionWordSureWin = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETBATTLEINFO,this.getMonsterInfoHandler);
         if(param1.data.success == "prize")
         {
            this.curLevel = param1.callbackParames[0];
            _loc2_ = new ExpeditionWordSureWin();
            PopUpCenter.addPopUp(ExpeditionWordSureWin.NAME,_loc2_,true,true,{
               "level":this.curLevel,
               "stars":param1.data.stars,
               "point":param1.data.point,
               "okfun":this.getStar,
               "noFun":this.getFormatInfo,
               "retry":param1.data.retry
            });
         }
         if(param1.data.success == "ok")
         {
            _loc3_ = int(param1.callbackParames[0]);
            openModule(ModuleName.EXPEDITIONWORDMONSTER,true,{
               "data":param1.data,
               "bigLevel":_loc3_
            },true,true);
         }
      }
      
      private function getFormatInfo() : void
      {
         this.getMonsterInfo(this.curLevel,1);
      }
      
      public function changeFormatHeros(param1:Object) : void
      {
         this.heroArr = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION,this.changFormatHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_CHANGEFROMATION,new SocketCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION),param1);
      }
      
      private function changFormatHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION,this.changFormatHandler);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.SC_CHANGFORMATHEROS,this.heroArr);
         }
      }
      
      public function startPk(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_DOBATTLE,this.startPkHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_DOBATTLE,new SocketCallback(NetConst.RE_BURNINGCRUSADE_DOBATTLE),param1);
      }
      
      private function startPkHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleModuleParams = null;
         var _loc3_:Boolean = false;
         var _loc4_:ModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_DOBATTLE,this.startPkHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.data.client;
            _loc2_.isChallenged = true;
            _loc3_ = Boolean(ExpeditionWorldManager.canSkipMovie);
            if(_loc3_)
            {
               _loc4_ = new ModuleParams(ModuleName.module_battle_result,ModuleParams.act_Open,_loc2_);
               _loc4_.isCenter = true;
               _loc4_.isModel = false;
               sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
               sendNotification(NoticeConst.BATTLE_PLAY_END);
            }
            else
            {
               sendNotification(NoticeConst.ENTER_BATTLE,param1.data.client);
            }
         }
      }
      
      public function getStar() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETPRIZE,this.getStarHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETPRIZE,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETPRIZE));
      }
      
      private function getStarHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETPRIZE,this.getStarHandler);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.SC_WORLD_BATTLE_GETREWARD,param1.data);
         }
      }
      
      public function buyTimesBox(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASUREMULTI,this.buyTimesBoxHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_BUYTREASUREMULTI,new SocketCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASUREMULTI,[param1]),param1.time);
      }
      
      public function buyTimesBoxHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASUREMULTI,this.buyTimesBoxHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0].gold);
            _loc3_ = int(param1.callbackParames[0].time);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            if(this.winGold)
            {
               this.winGold.updateDatas(param1.data,_loc3_);
               if(param1.data.hasOwnProperty("bagInfo"))
               {
                  for(_loc4_ in param1.data.bagInfo)
                  {
                     _loc5_ = ItemFactory.creatItem(param1.data.bagInfo[_loc4_]);
                     MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
                  }
               }
            }
         }
      }
      
      public function buyBox(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASURE,this.buyBoxHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_BUYTREASURE,new SocketCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASURE,[param1]));
      }
      
      private function buyBoxHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_BUYTREASURE,this.buyBoxHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            if(this.winGold)
            {
               this.winGold.updateData(param1.data);
               if(param1.data.hasOwnProperty("bagInfo"))
               {
                  for(_loc3_ in param1.data.bagInfo)
                  {
                     _loc4_ = ItemFactory.creatItem(param1.data.bagInfo[_loc3_]);
                     MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
                  }
               }
            }
         }
      }
      
      public function ishasBuff() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETBUFFERSHOP,this.ishasBuffHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETBUFFERSHOP,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETBUFFERSHOP));
      }
      
      private function ishasBuffHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETBUFFERSHOP,this.ishasBuffHandler);
         if(param1.data.success == "over")
         {
            sendNotification(NoticeConst.SC_STRONG_WORLD_RETURN);
            return;
         }
         if(param1.data.hasOwnProperty("passnum"))
         {
            sendNotification(NoticeConst.SC_STRONG_WORLD_RETURN,param1.data);
            return;
         }
         if(param1.data.success)
         {
            this.buffWin = new ExpeditionWordBuffWin();
            this.buffWin.setData(param1.data);
            PopUpCenter.addPopUp(ExpeditionWordBuffWin.NAME,this.buffWin,true,true);
         }
      }
      
      public function addBuff(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_ADDBUFFERS,this.addBuffHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_ADDBUFFERS,new SocketCallback(NetConst.RE_BURNINGCRUSADE_ADDBUFFERS,[param1.buffid[0],param1.hero]),param1.buffid[0],param1.hero);
      }
      
      private function addBuffHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_ADDBUFFERS,this.addBuffHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[1]);
            _loc3_ = int(param1.callbackParames[0]);
            this.buffWin && this.buffWin.updateData(param1.data,_loc2_,_loc3_);
            sendNotification(NoticeConst.SC_STRONG_WORLD_ADDBUFF,param1.data);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.1"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function updateBuff(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_REFRESHBUDDER,this.updateBuffHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_REFRESHBUDDER,new SocketCallback(NetConst.RE_BURNINGCRUSADE_REFRESHBUDDER,[param1]));
      }
      
      private function updateBuffHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_REFRESHBUDDER,this.updateBuffHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            this.buffWin && this.buffWin.updateBuffData(param1.data);
         }
      }
      
      public function reFreshList() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGGRUSADE_REFRESHRANK,this.reFreshListHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGGRUSADE_REFRESHRANK,new SocketCallback(NetConst.RE_BURNINGGRUSADE_REFRESHRANK));
      }
      
      private function reFreshListHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGGRUSADE_REFRESHRANK,this.reFreshListHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_STRENGTH_WORLD_REFRESHLIST,param1.data);
         }
      }
      
      public function tuichu() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GOTONEXTMISSION,this.tuichuHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GOTONEXTMISSION,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GOTONEXTMISSION));
      }
      
      private function tuichuHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GOTONEXTMISSION,this.tuichuHandler);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.SC_STRONG_WORLD_RETURN,param1.data);
         }
      }
      
      public function jionGold() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETTREASURE,this.jionGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETTREASURE,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETTREASURE),data);
      }
      
      private function jionGoldHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ExpeditionPrizeWin = null;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETTREASURE,this.jionGoldHandler);
         if(param1.data.success == "ok")
         {
            if(param1.data.first)
            {
               _loc2_ = new ExpeditionPrizeWin();
               _loc2_.setData(param1.data.items);
               PopUpCenter.addPopUp(ExpeditionPrizeWin.NAME,_loc2_,true,true);
               if(param1.data.hasOwnProperty("bagInfo"))
               {
                  for(_loc3_ in param1.data.bagInfo)
                  {
                     _loc4_ = ItemFactory.creatItem(param1.data.bagInfo[_loc3_]);
                     MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
                  }
               }
            }
            else
            {
               this.winGold = new ExpeditionGoldPrizeWin();
               this.winGold.setGoldData(param1.data);
               PopUpCenter.addPopUp(ExpeditionGoldPrizeWin.NAME,this.winGold,true,true);
            }
         }
         if(param1.data.success == "buffer")
         {
            this.ishasBuff();
         }
      }
   }
}

