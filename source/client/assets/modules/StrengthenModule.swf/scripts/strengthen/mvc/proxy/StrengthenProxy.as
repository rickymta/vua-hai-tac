package strengthen.mvc.proxy
{
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.strengthen.StrengthenManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import strengthen.mvc.view.mc.FruitCompsitionWin;
   import strengthen.mvc.view.mc.FruitCompsitionWindow;
   import util.Globalization;
   
   public class StrengthenProxy extends Proxy
   {
      
      public static const NAME:String = "StrengthenProxy";
      
      public var elementNum:int;
      
      private var _devilFruit:DevilFruit;
      
      private var _tarDevilFruit:DevilFruit;
      
      private var flag:Boolean;
      
      private var nowLevel:int;
      
      private var playHero:HeroData;
      
      private var curFruit:DevilFruit;
      
      private var curLevel:int;
      
      public function StrengthenProxy()
      {
         super(NAME);
      }
      
      public function setReinforceCD(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            if(MainData.getInstance().strengthenCD.hasOwnProperty(_loc2_))
            {
               MainData.getInstance().strengthenCD[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      public function resetCDTime() : void
      {
         MainData.getInstance().strengthenCD.reinforce_freeze = 0;
         MainData.getInstance().strengthenCD.reinforce_time = 0;
      }
      
      public function setReinforceProbability(param1:Object) : void
      {
         this.setReinforceCD(param1);
         sendNotification(NoticeConst.SC_GETREINFORCE_PROBABILITY);
      }
      
      public function strengthen(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_REINFORCE,this.onGetData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_REINFORCE,new SocketCallback(NetConst.RE_FORGE_REINFORCE,[param2,param1]),param2,param1);
      }
      
      private function onGetData(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[1]);
         var _loc3_:int = int(param1.callbackParames[0]);
         var _loc4_:Equipment = Equipment(ItemManager.getInstance().getItemInstanceByID(_loc3_));
         if(param1.data)
         {
            if(!param1.data.hasOwnProperty("reinforce_success"))
            {
               sendNotification(NoticeConst.SC_STRENGTHEN,_loc4_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.68"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               return;
            }
            if(param1.data.reinforce_success)
            {
               StrengthenProxy(facade.retrieveProxy(StrengthenProxy.NAME)).setReinforceCD(param1.data);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - StrengthenManager.getStrengthenParams(_loc4_).needBely;
               if(MainData.getInstance().groupData.roleModle.level > _loc4_.reinforce_level)
               {
                  _loc4_.reinforce_level += 1;
               }
               sendNotification(NoticeConst.SC_STRENGTHEN,_loc4_);
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_success",
                  "module":ModuleName.module_Strengthen
               });
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"ParticleMC",
                  "module":ModuleName.module_Strengthen
               });
            }
            else if(!param1.data.reinforce_success)
            {
               StrengthenProxy(facade.retrieveProxy(StrengthenProxy.NAME)).setReinforceCD(param1.data);
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - StrengthenManager.getStrengthenParams(_loc4_).needBely;
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_fail",
                  "module":ModuleName.module_Strengthen
               });
            }
         }
      }
      
      public function getReinforceProbability() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_GETREINFORCE_PROBABILITY,this.onGetReinforceProbabilityData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_GETREINFORCE_PROBABILITY,new SocketCallback(NetConst.RE_FORGE_GETREINFORCE_PROBABILITY));
      }
      
      private function onGetReinforceProbabilityData(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.setReinforceProbability(param1.data);
         }
      }
      
      public function setMaxRate() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_OPENMAXRATE,this.onGetMaxRateData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_OPENMAXRATE,new SocketCallback(NetConst.RE_FORGE_OPENMAXRATE));
      }
      
      private function onGetMaxRateData(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data)
         {
            MainData.getInstance().strengthenData.is_max_probability = 1;
            _loc2_ = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenMaxStrengthenRateNeedGold());
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_GETREINFORCE_PROBABILITY);
         }
      }
      
      public function getReinforceCD() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_GETREINFORCECD,this.onGetReinforceCDData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_GETREINFORCECD,new SocketCallback(NetConst.RE_FORGE_GETREINFORCECD));
      }
      
      private function onGetReinforceCDData(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.setReinforceCD(param1.data);
         }
      }
      
      public function tranferEquip(param1:int, param2:int, param3:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_TRANSFER,this.transferHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_TRANSFER,new SocketCallback(NetConst.RE_FORGE_TRANSFER),param1,param2,param3);
      }
      
      private function transferHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1.data.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Strengthen.69")});
            return;
         }
         var _loc2_:Array = [];
         for(_loc3_ in param1.data)
         {
            _loc2_.push(_loc3_);
            ItemManager.getInstance().getItemInstanceByID(_loc3_).data = param1.data[_loc3_];
         }
         _loc4_ = int(MainData.getInstance().forgeTransferInfo.transfer_time);
         _loc5_ = int(MainData.getInstance().forgeTransferInfo.transfer_inc_gold);
         _loc6_ = int(MainData.getInstance().forgeTransferInfo.transfer_max_gold);
         _loc7_ = _loc4_ * _loc5_;
         _loc7_ = _loc7_ > _loc6_ ? _loc6_ : _loc7_;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc7_;
         MainData.getInstance().forgeTransferInfo.transfer_time = MainData.getInstance().forgeTransferInfo.transfer_time + 1;
         sendNotification(NoticeConst.SC_TRANFER_EQUIPMENT,_loc2_);
      }
      
      public function treasureStrengHandler(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_STRENGTH,this.onTreasureStrengthBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_STRENGTH,new SocketCallback(NetConst.RE_TREASURE_STRENGTH,[param1]),param1,param2);
      }
      
      private function onTreasureStrengthBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_STRENGTH,this.onTreasureStrengthBack);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:TreasureItem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
         if(param1.data.ret == "ok")
         {
            if(Boolean(param1.data.reinforce_success))
            {
               if(_loc3_.strengthLevelMax > _loc3_.reinforce_level)
               {
                  _loc3_.reinforce_level = int(param1.data.rein_lvl);
               }
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_success",
                  "module":ModuleName.module_Strengthen
               });
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"ParticleMC",
                  "module":ModuleName.module_Strengthen
               });
            }
            else
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_fail",
                  "module":ModuleName.module_Strengthen
               });
            }
            this.elementNum -= int(param1.data.elecost);
            sendNotification(NoticeConst.SC_TREASURE_STRENGTH,_loc3_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function treasureBornHandler(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_JEWELRY_REBORN,this.onTreasureBornHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_JEWELRY_REBORN,new SocketCallback(NetConst.RE_JEWELRY_REBORN,[param1]),param1);
      }
      
      private function onTreasureBornHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_JEWELRY_REBORN,this.onTreasureBornHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:TreasureItem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
         if(param1.data.success)
         {
            _loc4_ = param1.data.item_text;
            _loc3_.reinforce_level = _loc4_.reinforce_level;
            _loc3_.seal = _loc4_.seal;
            _loc3_.seal_general_fixed = _loc4_.seal_general_fixed;
            if(_loc3_.reinforce_level < 0)
            {
               _loc3_.reinforce_level = 0;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureReborn.7"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"ParticleMC",
               "module":ModuleName.module_Strengthen,
               "curY":60
            });
            this.elementNum += int(param1.data.elementsStone);
            sendNotification(NoticeConst.SC_TREASURE_REBORN,_loc3_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureReborn.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getTreasureStrengInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_STRENGTH_INFO,this.onTreasureStrengthInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_STRENGTH_INFO,new SocketCallback(NetConst.RE_TREASURE_STRENGTH_INFO));
      }
      
      private function onTreasureStrengthInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_STRENGTH_INFO,this.onTreasureStrengthInfo);
         this.elementNum = int(param1.data);
         sendNotification(NoticeConst.SC_TREASURE_STRENGTH_INFO);
      }
      
      public function partnerDressHandler(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_PARTNERDRESSREINFORCE,this.partnerDressStrengthInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_PARTNERDRESSREINFORCE,new SocketCallback(NetConst.RE_FORGE_PARTNERDRESSREINFORCE,[param1,param2]),param1);
      }
      
      private function partnerDressStrengthInfo(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:PartnerDress = null;
         var _loc6_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_PARTNERDRESSREINFORCE,this.partnerDressStrengthInfo);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         for(_loc4_ in param1.data.baginfo)
         {
            _loc6_ = ItemFactory.creatItem(param1.data.baginfo[_loc4_]);
            MainData.getInstance().bagData.getBagByGridIndex(_loc4_).addGrid(_loc4_,_loc6_);
         }
         _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as PartnerDress;
         if(param1.data.success)
         {
            if(Boolean(param1.data.success))
            {
               if(_loc3_ > _loc5_.reinforce_level)
               {
                  _loc5_.reinforce_level = param1.data.level;
               }
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_success",
                  "module":ModuleName.module_Strengthen
               });
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"ParticleMC",
                  "module":ModuleName.module_Strengthen
               });
            }
            else
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_fail",
                  "module":ModuleName.module_Strengthen
               });
            }
            MainData.getInstance().userData.belly_num = param1.data.curbelly;
            sendNotification(NoticeConst.SC_STRENGTHEN_PARTNERDRESS,{"it":_loc5_});
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function fashionStrengthHandler(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FASHION_STRENGTH,this.onFashionStrengthInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FASHION_STRENGTH,new SocketCallback(NetConst.RE_FASHION_STRENGTH,[param1,param2]),param1);
      }
      
      private function onFashionStrengthInfo(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:FashionDress = null;
         var _loc6_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FASHION_STRENGTH,this.onFashionStrengthInfo);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         for(_loc4_ in param1.data.baginfo)
         {
            _loc6_ = ItemFactory.creatItem(param1.data.baginfo[_loc4_]);
            MainData.getInstance().bagData.getBagByGridIndex(_loc4_).addGrid(_loc4_,_loc6_);
         }
         _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as FashionDress;
         if(param1.data.success)
         {
            if(Boolean(param1.data.success))
            {
               if(_loc3_ > _loc5_._reinforce_level)
               {
                  _loc5_._reinforce_level = param1.data.level;
               }
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_success",
                  "module":ModuleName.module_Strengthen
               });
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"ParticleMC",
                  "module":ModuleName.module_Strengthen
               });
            }
            else
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"reinforce_fail",
                  "module":ModuleName.module_Strengthen
               });
            }
            MainData.getInstance().userData.belly_num = param1.data.curbelly;
            sendNotification(NoticeConst.SC_STRENGTHEN_FASHION,{"it":_loc5_});
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function mergeFruit(param1:Object) : void
      {
         this.flag = param1[2] ? true : false;
         if(this.flag)
         {
            this.playHero = MainData.getInstance().groupData.indexHeroByid(param1[2]);
         }
         this._devilFruit = ItemManager.getInstance().getItemInstanceByID(param1[0]) as DevilFruit;
         this._tarDevilFruit = ItemManager.getInstance().getItemInstanceByID(param1[1]) as DevilFruit;
         this.nowLevel = this._devilFruit.level;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FRUIT_MERGE,this.onFruitMerge);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FRUIT_MERGE,new SocketCallback(NetConst.RE_FRUIT_MERGE,[param1[1]]),param1[0],param1[1]);
      }
      
      public function onFruitMerge(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         if(param1.data.fuse_success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            this._devilFruit.exp += this._tarDevilFruit.exp + this._tarDevilFruit.mergeAddExp();
            _loc3_ = param1.data.baginfo;
            for(_loc4_ in _loc3_)
            {
               _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
            }
            sendNotification(NoticeConst.SC_FRUIT_MERGE,[1,_loc2_,this.flag]);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.135"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            if(this.flag && this._devilFruit.level > this.nowLevel)
            {
               sendNotification(NoticeConst.SC_FRUIT_OPERATE,this.playHero);
            }
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("Strengthen.129"));
         }
      }
      
      public function spiltDevilFusion(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAIMONAPPLE_SPLIT,this.spiltDevilFusionHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAIMONAPPLE_SPLIT,new SocketCallback(NetConst.RE_DAIMONAPPLE_SPLIT,[param1]),param1);
      }
      
      private function spiltDevilFusionHandler(param1:SocketDataEvent) : void
      {
         var id:int = 0;
         var tarFruit:DevilFruit = null;
         var xml:XML = null;
         var item:IBasicInterface = null;
         var item1:IBasicInterface = null;
         var win:FruitCompsitionWin = null;
         var key:* = undefined;
         var itemBag:Item = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAIMONAPPLE_SPLIT,this.spiltDevilFusionHandler);
         if(e.error == "ok")
         {
            id = int(e.callbackParames[0]);
            tarFruit = ItemManager.getInstance().getItemInstanceByID(id) as DevilFruit;
            xml = XmlManager.daimonapple_split.elements().(@fuseApple == tarFruit.template.id)[0];
            if(e.data.hasOwnProperty("bag"))
            {
               for(key in e.data.bag)
               {
                  itemBag = ItemFactory.creatItem(e.data.bag[key]);
                  MainData.getInstance().bagData.setGridItem(key,itemBag);
               }
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@goldCost);
            sendNotification(NoticeConst.SC_FUSIONDEVILFRUITSPLIT);
            item = ItemManager.getInstance().getItemTemplate(xml.@apple1);
            item1 = ItemManager.getInstance().getItemTemplate(xml.@apple2);
            win = new FruitCompsitionWin();
            PopUpCenter.addPopUp(FruitCompsitionWin.NAME,win,true,true,[int(xml.@apple1),int(xml.@apple2)]);
         }
      }
      
      private function getNum(param1:DevilFruit) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < param1.evo_level)
         {
            _loc2_ += int(Template_DevilFruit(param1.template).fine_cost_materal[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function appleFusion(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAIMONAPPLE_COMPOSITE,this.appleFusionHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAIMONAPPLE_COMPOSITE,new SocketCallback(NetConst.RE_DAIMONAPPLE_COMPOSITE,[param1]),param1[0],param1[1],param1[2]);
      }
      
      private function appleFusionHandler(param1:SocketDataEvent) : void
      {
         var arr:Array = null;
         var xml:XML = null;
         var item:IBasicInterface = null;
         var win:FruitCompsitionWindow = null;
         var tips:String = null;
         var tarFruit:DevilFruit = null;
         var tarFruit1:DevilFruit = null;
         var tarFruit2:DevilFruit = null;
         var key:* = undefined;
         var itemBag:Item = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAIMONAPPLE_COMPOSITE,this.appleFusionHandler);
         if(e.error == "ok")
         {
            arr = e.callbackParames[0];
            if(e.data.hasOwnProperty("bag"))
            {
               for(key in e.data.bag)
               {
                  itemBag = ItemFactory.creatItem(e.data.bag[key]);
                  MainData.getInstance().bagData.setGridItem(key,itemBag);
               }
            }
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - arr[3];
            sendNotification(NoticeConst.SC_FUSIONDEVILFRUIT,arr[2]);
            xml = XmlManager.daimonapple_fuse.elements().(@id == int(arr[2]))[0];
            item = ItemManager.getInstance().getItemTemplate(xml.@fuseApple);
            win = new FruitCompsitionWindow();
            PopUpCenter.addPopUp(FruitCompsitionWindow.NAME,win,true,true,[int(e.data.item.item_id)]);
            tips = Globalization.getString("expeditionWorld.108");
            tarFruit = ItemManager.getInstance().getItemInstanceByID(arr[0]) as DevilFruit;
            tarFruit1 = ItemManager.getInstance().getItemInstanceByID(arr[1]) as DevilFruit;
            tarFruit2 = ItemManager.getInstance().getItemInstanceByID(e.data.item.item_id) as DevilFruit;
            if(tarFruit.exp + tarFruit1.exp - tarFruit2.exp > 0)
            {
               tips += "\n" + Globalization.getString("expeditionWorld.109") + String(tarFruit.exp + tarFruit1.exp - tarFruit2.exp);
            }
            if(this.getNum(tarFruit) + this.getNum(tarFruit1) - this.getNum(tarFruit2) > 0)
            {
               tips += "\n" + Globalization.getString("expeditionWorld.110") + String(this.getNum(tarFruit) + this.getNum(tarFruit1) - this.getNum(tarFruit2));
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function appleComposition(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_APPLEFACTORY_COMPOSE,this.onAppleComposition);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_APPLEFACTORY_COMPOSE,new SocketCallback(NetConst.RE_APPLEFACTORY_COMPOSE,[param1]),param1);
      }
      
      private function onAppleComposition(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_APPLEFACTORY_COMPOSE,this.onAppleComposition);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            if(param1.data.hasOwnProperty("baginfo"))
            {
               for(_loc3_ in param1.data.baginfo)
               {
                  _loc4_ = ItemFactory.creatItem(param1.data.baginfo[_loc3_]);
                  MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
               }
            }
            MainData.getInstance().userData.gold_num = param1.data.curgold;
            sendNotification(NoticeConst.SC_COMPOSITIONFRUIT,_loc2_);
         }
      }
      
      public function appleLevelUp(param1:Object) : void
      {
         this.curFruit = ItemManager.getInstance().getItemInstanceByID(param1[0]) as DevilFruit;
         this.curLevel = this.curFruit.level;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_DAIMONAPPLELEVELUPBYEXP,this.onAppleLevelUp);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_DAIMONAPPLELEVELUPBYEXP,new SocketCallback(NetConst.RE_FORGE_DAIMONAPPLELEVELUPBYEXP,[param1]),param1[0]);
      }
      
      private function onAppleLevelUp(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:HeroData = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_DAIMONAPPLELEVELUPBYEXP,this.onAppleLevelUp);
         if(param1.data.levelup_success)
         {
            _loc2_ = param1.callbackParames[0];
            this._devilFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
            this._devilFruit.exp += param1.data.cost_exp;
            if(param1.data.hasOwnProperty("baginfo"))
            {
               for(_loc4_ in param1.data.baginfo)
               {
                  _loc5_ = ItemFactory.creatItem(param1.data.baginfo[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
               }
            }
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_[2]);
            if(Boolean(_loc2_[1]) && this._devilFruit.level > this.curLevel)
            {
               sendNotification(NoticeConst.SC_FRUIT_OPERATE,_loc3_);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.152"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_APPLELEVELUPBYEXP,param1.data);
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("Strengthen.153"));
         }
      }
      
      public function mergeFruitAll(param1:Object) : void
      {
         var _loc2_:DevilFruit = param1[0].slotItem.item as DevilFruit;
         this.flag = param1[1];
         if(param1[2])
         {
            this.playHero = MainData.getInstance().groupData.indexHeroByid(param1[2]);
         }
         this._devilFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_.item_id) as DevilFruit;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_DAIMONAPPLEFUSEALL,this.onFruitMergeAll);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_DAIMONAPPLEFUSEALL,new SocketCallback(NetConst.RE_FORGE_DAIMONAPPLEFUSEALL,[_loc2_]),_loc2_.item_id);
      }
      
      public function onFruitMergeAll(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         if(param1.data.fuse_success)
         {
            this._devilFruit.exp = param1.data.fuse_item;
            _loc2_ = param1.data.bag_modify;
            for(_loc3_ in _loc2_)
            {
               _loc4_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
            }
            sendNotification(NoticeConst.SC_ALL_FRUIT_MERGE,[1,this.flag]);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.135"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            if(this.flag && this._devilFruit.level > this.nowLevel)
            {
               sendNotification(NoticeConst.SC_FRUIT_OPERATE,this.playHero);
            }
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("Strengthen.129"));
         }
      }
      
      public function getFruitTimes() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETDEVILFRUITTIMES,this.onDevilFruitTimes);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETDEVILFRUITTIMES,new SocketCallback(NetConst.RE_GETDEVILFRUITTIMES));
      }
      
      public function onDevilFruitTimes(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_GETFRUITHERITTIMES,param1.data);
      }
      
      public function devilFruitRefine(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_DEMONEVOUP,this.onDevilFruitRefine);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_DEMONEVOUP,new SocketCallback(NetConst.RE_FORGE_DEMONEVOUP,[param1.itemID,param1.heroid]),param1.itemID);
      }
      
      private function onDevilFruitRefine(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:DevilFruit = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_DEMONEVOUP,this.onDevilFruitRefine);
         if(param1.data.gild_success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as DevilFruit;
            _loc4_.evo_level += 1;
            if(_loc3_)
            {
               this.playHero = MainData.getInstance().groupData.indexHeroByid(_loc3_);
               if(this.playHero)
               {
                  sendNotification(NoticeConst.SC_EMOYINZIFRUIT_OPERATE,this.playHero);
               }
            }
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"reinforceFine_success",
               "module":ModuleName.module_Strengthen
            });
            sendNotification(NoticeConst.SC_STRENGTH_FRUIT,{
               "num":param1.data.demon_kernel,
               "obj":_loc4_
            });
         }
      }
      
      public function devilFruitGetNum() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_DEMONEVOPANEL,this.onDevilFruitGetNum);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_DEMONEVOPANEL,new SocketCallback(NetConst.RE_FORGE_DEMONEVOPANEL));
      }
      
      private function onDevilFruitGetNum(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_DEMONEVOPANEL,this.onDevilFruitGetNum);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_GET_FRUIT_STRENTHNUM,param1.data);
         }
      }
      
      public function devilFruitInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_APPLEFACTORY_GETINFO,this.devilFruitGetInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_APPLEFACTORY_GETINFO,new SocketCallback(NetConst.RE_APPLEFACTORY_GETINFO));
      }
      
      private function devilFruitGetInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_APPLEFACTORY_GETINFO,this.devilFruitGetInfo);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_APPLEFRUITFACTORY_GETINFO,param1.data.apple_experience);
         }
      }
      
      public function devilFruitHerit(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEVILFRUITHERIT,this.onDevilFruit);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEVILFRUITHERIT,new SocketCallback(NetConst.RE_DEVILFRUITHERIT,[param1[2],param1[3],param1[4]]),param1[0],param1[1]);
      }
      
      public function onDevilFruit(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         if(param1.data.transfer_success)
         {
            _loc2_ = [];
            _loc2_.push(param1.data.olditeminfo.item_id);
            _loc2_.push(param1.data.newiteminfo.item_id);
            ItemManager.getInstance().getItemInstanceByID(param1.data.olditeminfo.item_id).data = param1.data.olditeminfo;
            ItemManager.getInstance().getItemInstanceByID(param1.data.newiteminfo.item_id).data = param1.data.newiteminfo;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
            if(param1.callbackParames[1] != 0)
            {
               if(param1.callbackParames[2] != 0)
               {
                  sendNotification(NoticeConst.REFRESH_HERO_POWER,[param1.callbackParames[1],param1.callbackParames[2]]);
               }
               else
               {
                  sendNotification(NoticeConst.REFRESH_HERO_POWER,[param1.callbackParames[1]]);
               }
            }
            else if(param1.callbackParames[2] != 0)
            {
               sendNotification(NoticeConst.REFRESH_HERO_POWER,[param1.callbackParames[2]]);
            }
            sendNotification(NoticeConst.SC_DEVILFRUITHERIT,_loc2_);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Strengthen.69")});
      }
   }
}

