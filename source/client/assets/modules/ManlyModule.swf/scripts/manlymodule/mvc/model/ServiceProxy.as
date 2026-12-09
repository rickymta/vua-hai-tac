package manlymodule.mvc.model
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.user.mediator.HeroListOFriendsPanelMediator;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "manlymodule.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_HAKIINFO,this._infoRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_TRIAL,this._trialRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_ALLGOLDTRIAL,this._allGoldTrialRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_ADDPROPERTY,this._addPropertyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_CONVERT,this._convertRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAKI_ALLTRIAL,this._allBellyTrialRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REFRESH_HERO_DEVFRUIT_INFO,this._refreshDevInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLE_MANLY_TASK,this._reRoleTaskRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MANLY_SENCE_LEVEL_UP,this.reLevelUpSence);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MANLY_BACK_INFO,this.reBackManlyInfo);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_HAKIINFO,this._infoRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_TRIAL,this._trialRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_ALLGOLDTRIAL,this._allGoldTrialRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_ADDPROPERTY,this._addPropertyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_CONVERT,this._convertRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAKI_ALLTRIAL,this._allBellyTrialRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REFRESH_HERO_DEVFRUIT_INFO,this._refreshDevInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ROLE_MANLY_TASK,this._reRoleTaskRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MANLY_SENCE_LEVEL_UP,this.reLevelUpSence);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MANLY_BACK_INFO,this.reBackManlyInfo);
      }
      
      public function info() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_HAKIINFO,new SocketCallback(NetConst.RE_HAKI_HAKIINFO));
      }
      
      private function _infoRE(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data) && !(param1.data is String))
         {
            this._dataProxy.info(param1.data);
         }
      }
      
      public function trial(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_TRIAL,new SocketCallback(NetConst.RE_HAKI_TRIAL,[param1,param2]),param1);
      }
      
      private function _trialRE(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data) && !(param1.data is String))
         {
            this._dataProxy.trial(param1.data,param1.callbackParames[0],param1.callbackParames[1]);
         }
      }
      
      public function allGoldTrial(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_ALLGOLDTRIAL,new SocketCallback(NetConst.RE_HAKI_ALLGOLDTRIAL,[param1,param2]),param2);
      }
      
      private function _allGoldTrialRE(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(Boolean(param1.data) && !(param1.data is String))
         {
            _loc2_ = int(param1.callbackParames[1]);
            if(_loc2_ == 10)
            {
               this._dataProxy.trial(param1.data,3,param1.callbackParames[0],_loc2_);
            }
            else
            {
               this._dataProxy.trial(param1.data,4,param1.callbackParames[0],_loc2_);
            }
         }
      }
      
      public function addProperty(param1:int, param2:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_ADDPROPERTY,new SocketCallback(NetConst.RE_HAKI_ADDPROPERTY,[param1]),param1,param2);
      }
      
      private function _addPropertyRE(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            if(MainData.getInstance().tavernData.hasHero(_loc2_))
            {
               MainData.getInstance().tavernData.getHeroInfo(_loc2_).hakiInfo = param1.data;
            }
            else if(MainData.getInstance().groupData.hasHeroByHtid(_loc2_))
            {
               MainData.getInstance().groupData.indexHeroByHtid(_loc2_).hakiInfo = param1.data;
            }
            sendNotification(NoticeConst.REFRESH_ADDPRO_HERO,_loc2_);
            this._dataProxy.addProperty();
         }
      }
      
      public function convert(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_CONVERT,new SocketCallback(NetConst.RE_HAKI_CONVERT,[param1,param3,param2]),param2);
      }
      
      private function _convertRE(param1:SocketDataEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc8_:Item = null;
         var _loc9_:HeroDetailData = null;
         if(param1.error == "ok")
         {
            _loc2_ = uint(param1.callbackParames[0]);
            _loc3_ = uint(param1.callbackParames[1]);
            _loc4_ = uint(param1.callbackParames[2]);
            if(_loc4_ == MainData.getInstance().groupData.roleModle.htid)
            {
               _loc5_ = param1.data.baginfo;
               MainData.getInstance().groupData.roleModle.territoryLv = int(param1.data.master_haki_id);
               for(_loc6_ in _loc5_)
               {
                  if(_loc5_[_loc6_].item_template_id)
                  {
                     _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
                     MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
                  }
                  else
                  {
                     _loc8_ = ItemFactory.creatItem(_loc5_[_loc6_]);
                     MainData.getInstance().bagData.setGridItem(_loc6_,_loc8_);
                  }
               }
               sendNotification(NoticeConst.MANLY_HERO_SUC,_loc4_);
               MainData.getInstance().manlyData.refreshManlyArr();
               sendNotification(NoticeConst.ROLE_MANLY_REFRESH_FIGHT);
            }
            else
            {
               _loc9_ = MainData.getInstance().groupData.indexHeroByid(_loc2_);
               if(_loc9_)
               {
                  _loc9_.soulTransferTo(_loc3_);
               }
               if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(_loc3_))
               {
                  sendNotification(NoticeConst.MANLYTWO_HERO_SUC_TWO,_loc3_);
               }
               else
               {
                  sendNotification(NoticeConst.MANLY_HERO_SUC,_loc3_);
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("ManlyModuleTxt.28"),
                  "textFormat":TextFormatLib.greenBig_14px
               });
               this.refreshHeroDevInfo(_loc2_);
            }
         }
      }
      
      private function refreshHeroDevInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REFRESH_HERO_DEVFRUIT_INFO,new SocketCallback(NetConst.RE_REFRESH_HERO_DEVFRUIT_INFO,[param1]));
      }
      
      private function _refreshDevInfo(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:HeroListOFriendsPanelMediator = null;
         var _loc6_:HeroDetailData = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data != null)
         {
            MainData.getInstance().groupData.removeHeroByid(_loc2_);
            _loc3_ = param1.data;
            for(_loc4_ in _loc3_)
            {
               _loc6_ = new HeroDetailData(_loc3_[_loc4_]);
               if(_loc6_.hid == _loc2_)
               {
                  MainData.getInstance().groupData.addHero(_loc6_);
                  _loc6_.refreshData();
               }
            }
            _loc5_ = AppFacade.instance.retrieveMediator(HeroListOFriendsPanelMediator.NAME) as HeroListOFriendsPanelMediator;
            if((Boolean(_loc5_)) && _loc5_.pageInfoADT.selectedHid == _loc2_)
            {
               sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,MainData.getInstance().groupData.idList[MainData.getInstance().groupData.idList.length - 1]);
            }
            sendNotification(HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT);
         }
      }
      
      public function allBellyTrial(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAKI_ALLTRIAL,new SocketCallback(NetConst.RE_HAKI_ALLTRIAL,[param1,param2]),param1);
      }
      
      private function _allBellyTrialRE(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(Boolean(param1.data) && !(param1.data is String))
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            this._dataProxy.trial(param1.data,5,_loc3_,_loc2_);
         }
      }
      
      public function levelUpManlySence() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MANLY_SENCE_LEVEL_UP,new SocketCallback(NetConst.RE_MANLY_SENCE_LEVEL_UP));
      }
      
      public function reLevelUpSence(param1:SocketDataEvent) : void
      {
         if(param1.data != null)
         {
            if(param1.data == "ok")
            {
               MainData.getInstance().manlyData.manlyLv = 1;
               sendNotification(NoticeConst.MANLY_SENCE_LV_UP);
            }
         }
      }
      
      public function roleTaskSend() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLE_MANLY_TASK,new SocketCallback(NetConst.RE_ROLE_MANLY_TASK));
      }
      
      private function _reRoleTaskRE(param1:SocketDataEvent) : void
      {
         if(!param1.data)
         {
         }
      }
      
      public function backManlyInfo(param1:int, param2:Object) : void
      {
         var _loc3_:Object = param2.obj;
         var _loc4_:int = int(param2.gold);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MANLY_BACK_INFO,new SocketCallback(NetConst.RE_MANLY_BACK_INFO,[param1,_loc4_]),param1,_loc3_);
      }
      
      public function reBackManlyInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = Globalization.getString("manlyBack.4") + "\n";
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            if(MainData.getInstance().tavernData.hasHero(_loc2_))
            {
               MainData.getInstance().tavernData.getHeroInfo(_loc2_).hakiInfo = param1.data.heroinfo;
            }
            else if(MainData.getInstance().groupData.hasHeroByHtid(_loc2_))
            {
               MainData.getInstance().groupData.indexHeroByHtid(_loc2_).hakiInfo = param1.data.heroinfo;
            }
            _loc5_ = param1.data.baginfo;
            for(_loc6_ in _loc5_)
            {
               if(_loc5_[_loc6_])
               {
                  _loc10_ = ItemFactory.creatItem(_loc5_[_loc6_]);
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc10_);
               }
            }
            sendNotification(NoticeConst.MANLY_BACK_REFRESH_MODEL,_loc2_);
            _loc7_ = int(param1.data.returninfo.attack);
            _loc8_ = int(param1.data.returninfo.defense);
            _loc9_ = int(param1.data.returninfo.hp);
            if(_loc7_ != 0)
            {
               _loc4_ += Globalization.getString("ManlyModule.2") + "+" + _loc7_ + "\n";
            }
            if(_loc8_ != 0)
            {
               _loc4_ += Globalization.getString("ManlyModule.3") + "+" + _loc8_ + "\n";
            }
            if(_loc9_ != 0)
            {
               _loc4_ += Globalization.getString("ManlyModule.4") + "+" + _loc9_ + "\n";
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc4_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            this._dataProxy.dataVO.attackChange += param1.data.returninfo.attack;
            this._dataProxy.dataVO.defenseChange += param1.data.returninfo.defense;
            this._dataProxy.dataVO.hpChange += param1.data.returninfo.hp;
            this._dataProxy.addProperty();
            sendNotification(NoticeConst.REFRESH_PRO_VALUE);
            sendNotification(NoticeConst.MANLY_BACK_SUCCESS);
         }
      }
   }
}

