package mvc.proxys
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.templates.*;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mvc.module.Crystal;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CrystalProxy extends Proxy
   {
      
      public static const NAME:String = "CrystalProxy";
      
      private var crystal:Crystal;
      
      private var isUpdate:Boolean;
      
      public function CrystalProxy()
      {
         super(NAME);
      }
      
      public function getCrystal() : Crystal
      {
         return this.crystal;
      }
      
      public function getIsUpdate() : Boolean
      {
         return this.isUpdate;
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CRYSTAL_GETINFO,this.getInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_GETINFO,new SocketCallback(NetConst.CS_CRYSTAL_GETINFO));
      }
      
      private function getInfoResult(param1:SocketDataEvent) : void
      {
         this.isUpdate = false;
         this.crystal = new Crystal();
         this.crystal.crystal_id = param1.data.crystal_id;
         this.crystal.crystal_lv = param1.data.crystal_lv;
         this.crystal.crystal_satus = param1.data.crystal_satus;
         this.crystal.last_crystal_times = param1.data.last_crystal_times;
         AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_SETINFO,this.crystal);
      }
      
      public function allGoldFinish() : void
      {
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("battleFight.9"),this.crystal.last_crystal_times),function():void
         {
            var _loc1_:int = 0;
            var _loc2_:int = 0;
            if(crystal.last_crystal_times >= 1)
            {
               _loc1_ = int(XmlManager.crystalXML.crystal.@fastGold);
               _loc2_ = _loc1_ * crystal.last_crystal_times;
               if(_loc2_ <= MainData.getInstance().userData.gold_num)
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_CRYSTAL_ONCLICKLVUP,allGoldFinishResult);
                  BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_ONCLICKLVUP,new SocketCallback(NetConst.RE_CRYSTAL_ONCLICKLVUP,[_loc2_]),1);
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("crystal.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px,
                     "runTime":2
                  });
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("crystal.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "runTime":2
               });
            }
         },null,0,true);
      }
      
      private function allGoldFinishResult(param1:SocketDataEvent) : void
      {
         var _loc17_:Object = null;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:Object = null;
         var _loc21_:* = undefined;
         var _loc22_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CRYSTAL_ONCLICKLVUP,this.allGoldFinishResult);
         this.isUpdate = false;
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         if(param1.data.hasOwnProperty("costExperience"))
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(param1.data.costExperience);
         }
         var _loc2_:String = Globalization.getString("crystal.24");
         var _loc3_:Array = param1.data.info;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = int(MainData.getInstance().bagData.userBag.numItems(120015));
         var _loc15_:int = 0;
         while(_loc15_ < _loc3_.length)
         {
            _loc17_ = _loc3_[_loc15_].other;
            if(_loc17_.belly != 0)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc17_.belly;
               _loc4_ += _loc17_.belly;
            }
            if(_loc17_.experience != 0)
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc17_.experience;
               _loc5_ += _loc17_.experience;
            }
            if(_loc17_.exp != 0)
            {
               _loc18_ = int((_loc3_[_loc15_].hero as Array).length);
               _loc19_ = 0;
               while(_loc19_ < _loc18_)
               {
                  HeroDetailData(MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[_loc15_].hero[_loc19_])).addExp(_loc17_.exp);
                  _loc19_++;
               }
               _loc6_ += _loc17_.exp;
            }
            if(_loc17_.prestige != 0)
            {
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc17_.prestige;
               _loc7_ += _loc17_.prestige;
            }
            if(_loc17_.element_stone != 0)
            {
               _loc8_ += _loc17_.element_stone;
            }
            if(_loc17_.enery_stone != "")
            {
               _loc9_ += _loc17_.enery_stone;
            }
            if(_loc17_.star_stone != "")
            {
               _loc10_ += _loc17_.star_stone;
            }
            if(_loc17_.honour != "")
            {
               _loc11_ += _loc17_.honour;
            }
            if(_loc17_.blue_soul != "")
            {
               _loc12_ += _loc17_.blue_soul;
               MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + _loc17_.blue_soul;
            }
            if(_loc17_.purple_soul != "")
            {
               _loc13_ += _loc17_.purple_soul;
               MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + _loc17_.purple_soul;
            }
            if(_loc3_[_loc15_].bag)
            {
               _loc20_ = _loc3_[_loc15_].bag;
               for(_loc21_ in _loc20_)
               {
                  _loc22_ = ItemFactory.creatItem(_loc20_[_loc21_]);
                  MainData.getInstance().bagData.setGridItem(int(_loc21_),_loc22_);
               }
            }
            _loc15_++;
         }
         var _loc16_:int = int(MainData.getInstance().bagData.userBag.numItems(120015));
         if(_loc16_ - _loc14_ != 0)
         {
            _loc2_ += ItemManager.getInstance().getItemTemplate(String(120015)).namespace1::name + "x" + String(_loc16_ - _loc14_) + "\n";
         }
         if(_loc4_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.6") + String(_loc4_) + "\n";
         }
         if(_loc5_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.7") + String(_loc5_) + "\n";
         }
         if(_loc6_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.8") + String(_loc6_) + "\n";
         }
         if(_loc7_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.9") + String(_loc7_) + "\n";
         }
         if(_loc8_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.10") + String(_loc8_) + "\n";
         }
         if(_loc9_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.11") + String(_loc9_) + "\n";
         }
         if(_loc10_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.12") + String(_loc10_) + "\n";
         }
         if(_loc11_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.13") + String(_loc11_) + "\n";
         }
         if(_loc12_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.14") + String(_loc12_) + "\n";
         }
         if(_loc13_ != 0)
         {
            _loc2_ += Globalization.getString("crystal.15") + String(_loc13_) + "\n";
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":2,
            "point":new Point(Core.stgW / 2 - 60,Core.stgH / 2 - 160)
         });
         this.crystal.crystal_id = 0;
         this.crystal.crystal_lv = 0;
         this.crystal.crystal_satus = 0;
         this.crystal.last_crystal_times = 0;
         AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_SETINFO,this.crystal);
      }
      
      public function allYueliFinish() : void
      {
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("battleFight.8"),this.crystal.last_crystal_times),function():void
         {
            var _loc1_:Array = null;
            var _loc2_:int = 0;
            var _loc3_:int = 0;
            var _loc4_:int = 0;
            var _loc5_:int = 0;
            if(crystal.last_crystal_times >= 1)
            {
               _loc1_ = String(XmlManager.crystalXML.crystal.@experienceRank).split(",");
               _loc2_ = int(XmlManager.crystalXML.crystal.@maxRank);
               _loc3_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc2_ - 1)
               {
                  _loc3_ += int(String(_loc1_[_loc4_]).split("|")[0]);
                  _loc4_++;
               }
               _loc5_ = _loc3_ * crystal.last_crystal_times;
               if(_loc5_ <= MainData.getInstance().userData.experience_num)
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_CRYSTAL_ONCLICKLVUP,allGoldFinishResult);
                  BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_ONCLICKLVUP,new SocketCallback(NetConst.RE_CRYSTAL_ONCLICKLVUP,[0]),0);
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("crystal.2"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px,
                     "runTime":2
                  });
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("crystal.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "runTime":2
               });
            }
         },null,0,true);
      }
      
      public function create() : void
      {
         if(this.crystal.last_crystal_times >= 1)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_CRYSTAL_CREATE,this.createResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_CREATE,new SocketCallback(NetConst.CS_CRYSTAL_CREATE));
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      private function createResult(param1:SocketDataEvent) : void
      {
         this.isUpdate = false;
         if(param1.data != "err")
         {
            this.crystal.crystal_id = int(param1.data);
            this.crystal.crystal_lv = 1;
            this.crystal.crystal_satus = 0;
            --this.crystal.last_crystal_times;
         }
         AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_SETCREATEINFO);
      }
      
      public function upgrade(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CRYSTAL_UPGRADE,this.upgradeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_UPGRADE,new SocketCallback(NetConst.CS_CRYSTAL_UPGRADE,[param1,param2]),param1);
      }
      
      private function upgradeResult(param1:SocketDataEvent) : void
      {
         if(param1.data.result == "ok")
         {
            this.crystal.crystal_lv += 1;
            if(this.crystal.crystal_lv == int(XmlManager.crystalXML.crystal.@maxRank))
            {
               this.crystal.crystal_satus = 1;
            }
            else
            {
               this.crystal.crystal_satus = 0;
            }
            if(param1.callbackParames[0] == 0)
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(param1.callbackParames[1]);
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.callbackParames[1]);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":2
            });
            AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_UPGRADE);
            this.isUpdate = true;
         }
         else
         {
            if(param1.callbackParames[0] == 0)
            {
               this.isUpdate = false;
               this.crystal.crystal_satus = 3;
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(param1.callbackParames[1]);
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.callbackParames[1]);
               this.crystal.crystal_satus = 2;
               this.isUpdate = true;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_UPGRADE_FAIL);
         }
      }
      
      public function upgradeByGoldToMax(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CRYSTAL_UPGRADE_BYGOLD,this.upgradeByGoldToMaxResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_UPGRADE_BYGOLD,new SocketCallback(NetConst.CS_CRYSTAL_UPGRADE_BYGOLD,[param1]));
      }
      
      private function upgradeByGoldToMaxResult(param1:SocketDataEvent) : void
      {
         this.isUpdate = true;
         if(param1.data == "ok")
         {
            this.crystal.crystal_lv = int(XmlManager.crystalXML.crystal.@maxRank);
            this.crystal.crystal_satus = 1;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         }
         else
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("crystal.4"),
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":2
         });
         AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_UPGRADE);
      }
      
      public function crystalRecast(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_UNGILD,this.crystalRecastHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_UNGILD,new SocketCallback(NetConst.RE_FORGE_UNGILD,[param1]),param1);
      }
      
      private function crystalRecastHandler(param1:SocketDataEvent) : void
      {
         var itemID:int = 0;
         var item:Item = null;
         var xml:XML = null;
         var key:String = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_UNGILD,this.crystalRecastHandler);
         if(e.data.ungild_success)
         {
            itemID = int(e.callbackParames[0]);
            item = ItemManager.getInstance().getItemInstanceByID(itemID);
            xml = XmlManager.getXml("equipGildCost").elements().(@id == Template_Equipment(item.template).gildingId)[0];
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@regild_goldcost);
            for(key in e.data.baginfo)
            {
               item = ItemFactory.creatItem(e.data.baginfo[key]);
               MainData.getInstance().bagData.setGridItem(int(key),item);
            }
            sendNotification(NoticeConst.SC_CRYSTALEQUIPPANEL);
         }
      }
      
      public function harvest() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CRYSTAL_HARVEST,this.harvestResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CRYSTAL_HARVEST,new SocketCallback(NetConst.CS_CRYSTAL_HARVEST));
      }
      
      private function harvestResult(param1:SocketDataEvent) : void
      {
         var tipsTxt:String;
         var xml:XML;
         var base:int = 0;
         var crystalids:int = 0;
         var exp:int = 0;
         var len:int = 0;
         var i:int = 0;
         var bagInfo:Object = null;
         var key:* = undefined;
         var item:Item = null;
         var event:SocketDataEvent = param1;
         this.isUpdate = false;
         if(event.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            return;
         }
         tipsTxt = Globalization.getString("crystal.24");
         xml = XmlManager.crystal_rewardXML.crystal_reward.(@id == crystal.crystal_id)[0];
         base = Math.pow(int(XmlManager.crystalXML.crystal.@successPower) / 10000,this.crystal.crystal_lv - 1);
         if(this.crystal.crystal_satus == 3)
         {
            base = base * int(XmlManager.crystalXML.crystal.@experienceLosePower) / 10000;
         }
         else if(this.crystal.crystal_satus == 2)
         {
            base = base * int(XmlManager.crystalXML.crystal.@goldLosePower) / 10000;
         }
         if(xml.@item != "")
         {
            crystalids = int(String(XmlManager.crystal_rewardXML.crystal_reward[0].@item).split("|")[0]);
            tipsTxt += ItemManager.getInstance().getItemTemplate("" + crystalids).namespace1::name + "x" + base * int(String(xml.@item).split("|")[1]) + "\n";
         }
         if(xml.@belly != "")
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + base * int(xml.@belly);
            tipsTxt += Globalization.getString("crystal.6") + base * int(xml.@belly) + "\n";
         }
         if(xml.@experience != "")
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + base * int(xml.@experience);
            tipsTxt += Globalization.getString("crystal.7") + base * int(xml.@experience) + "\n";
         }
         if(xml.@exp != "")
         {
            exp = base * int(xml.@exp) * HeroDetailData(MainData.getInstance().groupData.roleModle).level;
            len = int((event.data.hero as Array).length);
            i = 0;
            while(i < len)
            {
               HeroDetailData(MainData.getInstance().groupData.getHeroDataByHeroID(event.data.hero[i])).addExp(exp);
               i++;
            }
            tipsTxt += Globalization.getString("crystal.8") + exp + "\n";
         }
         if(xml.@prestige != "")
         {
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + base * int(xml.@prestige);
            tipsTxt += Globalization.getString("crystal.9") + base * int(xml.@prestige) + "\n";
         }
         if(xml.@jewelryElement != "")
         {
            tipsTxt += Globalization.getString("crystal.10") + base * int(xml.@jewelryElement) + "\n";
         }
         if(xml.@jewelryEnery != "")
         {
            tipsTxt += Globalization.getString("crystal.11") + base * int(xml.@jewelryEnery) + "\n";
         }
         if(xml.@starstone != "")
         {
            tipsTxt += Globalization.getString("crystal.12") + base * int(xml.@starstone) + "\n";
         }
         if(xml.@honour != "")
         {
            tipsTxt += Globalization.getString("crystal.13") + base * int(xml.@honour) + "\n";
         }
         if(xml.@blueSoul != "")
         {
            tipsTxt += Globalization.getString("crystal.14") + base * int(xml.@blueSoul) + "\n";
            MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + base * int(xml.@blueSoul);
         }
         if(xml.@purpleSoul != "")
         {
            tipsTxt += Globalization.getString("crystal.15") + base * int(xml.@purpleSoul) + "\n";
            MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + base * int(xml.@purpleSoul);
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":tipsTxt,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":2,
            "point":new Point(Core.stgW / 2 - 60,Core.stgH / 2 - 80)
         });
         if(event.data.bag)
         {
            bagInfo = event.data.bag;
            for(key in bagInfo)
            {
               item = ItemFactory.creatItem(bagInfo[key]);
               MainData.getInstance().bagData.setGridItem(int(key),item);
            }
         }
         this.crystal.crystal_id = 0;
         this.crystal.crystal_lv = 0;
         this.crystal.crystal_satus = 0;
         AppFacade.instance.sendNotification(NoticeConst.SC_CRYSTAL_SETINFO,this.crystal);
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";
